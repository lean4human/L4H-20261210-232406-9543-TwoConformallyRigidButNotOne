# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Two-conformally rigid graphs that are not one-conformally rigid

## Original statement

    Are there graphs that are 2-conformally rigid but not 1-conformally rigid?

## Source or original work

    Henrique Assumpção, Gabriel Coutinho and Chris Godsil. Total Conformal Rigidity in Graphs. arXiv:2605.08508v2 (2026). DOI 10.48550/arXiv.2605.08508. Section 9, printed page 20, first paragraph, second question. The graph and weighting conventions appear in Section 1, pages 1–3, equation (1) and Definition 1.2.

## Definitions and assumptions

    Let $G=(V,E)$ be a finite simple connected undirected graph with $n=|V|$ and at least one edge. Count each undirected edge once. An admissible weighting belongs to the closed simplex
    
    $$
    \Delta_E=\left\{w\in\mathbb{R}^{E}: w_e\ge 0\ \text{for every }e\in E,\quad \sum_{e\in E}w_e=|E|\right\}.
    $$
    
    For each $a\in V$, let $e_a$ be the standard basis vector at $a$. Use the unnormalized weighted Laplacian
    
    $$
    L(w)=\sum_{\{a,b\}\in E}w_{\{a,b\}}(e_a-e_b)(e_a-e_b)^{\mathsf T}.
    $$
    
    Write its eigenvalues in increasing order as $0=\lambda_1(w)\le\cdots\le\lambda_n(w)$, with multiplicity. Discard the first zero when taking the smallest nontrivial eigenvalues and retain any further zeros. For $1\le k<n$, set
    
    $$
    s_k(w)=\sum_{i=2}^{k+1}\lambda_i(w),\qquad S_k(w)=\sum_{i=n-k+1}^{n}\lambda_i(w).
    $$
    
    Let $\mathbf 1$ be the all-ones weighting. The graph is $k$-conformally rigid if for all $w,u\in\Delta_E$,
    
    $$
    s_k(w)\le s_k(\mathbf 1),\qquad S_k(\mathbf 1)\le S_k(u).
    $$
