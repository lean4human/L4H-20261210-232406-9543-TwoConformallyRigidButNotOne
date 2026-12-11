-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.SpectralGraph.TotalConformalRigidityTwoNotOne

open D5.S3.Combinatorics.SpectralGraph.TotalConformalRigidityTwoNotOne in
theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim, KConformallyRigid, ValidWeight,
    smallestSum, largestSum, eigenvalue, uniform] using
    D5.S3.Combinatorics.SpectralGraph.TotalConformalRigidityTwoNotOne.result
