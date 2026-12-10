import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∃ n : ℕ, ∃ G : SimpleGraph (Fin n),
    let Edge := {e : Fin n × Fin n // e.1 < e.2 ∧ G.Adj e.1 e.2}
    letI : Fintype Edge := Fintype.ofFinite Edge
    let uniform : Edge → ℝ := fun _ => 1
    let validWeight : (Edge → ℝ) → Prop := fun w =>
      (∀ e : Edge, 0 ≤ w e) ∧ ∑ e : Edge, w e = (Fintype.card Edge : ℝ)
    let laplacian : (Edge → ℝ) → Matrix (Fin n) (Fin n) ℝ := fun w =>
      Matrix.of (fun row col =>
        ∑ e : Edge, w e *
          ((if row = e.val.1 then 1 else 0) - (if row = e.val.2 then 1 else 0)) *
          ((if col = e.val.1 then 1 else 0) - (if col = e.val.2 then 1 else 0)))
    let eigenvalue : (Edge → ℝ) → Fin n → ℝ := fun w i =>
      let h : (laplacian w).IsHermitian := by
        apply Matrix.IsHermitian.ext
        intro row col
        simp only [laplacian, Matrix.of_apply, star_trivial]
        apply Finset.sum_congr rfl
        intro e he
        ring
      h.eigenvalues₀ (Fin.cast (Fintype.card_fin n).symm i.rev)
    let smallestSum : (Edge → ℝ) → ℕ → ℝ := fun w k =>
      ∑ i : Fin n, if 0 < i.val ∧ i.val ≤ k then eigenvalue w i else 0
    let largestSum : (Edge → ℝ) → ℕ → ℝ := fun w k =>
      ∑ i : Fin n, if n ≤ i.val + k then eigenvalue w i else 0
    let conformallyRigid : ℕ → Prop := fun k =>
      1 ≤ k ∧ k < n ∧
        ∀ (w u : Edge → ℝ), validWeight w → validWeight u →
          smallestSum w k ≤ smallestSum uniform k ∧
            largestSum uniform k ≤ largestSum u k
    G.Connected ∧ (∃ a : Fin n, ∃ b : Fin n, G.Adj a b) ∧
      conformallyRigid 2 ∧ ¬ conformallyRigid 1
