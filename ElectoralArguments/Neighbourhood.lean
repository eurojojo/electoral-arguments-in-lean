import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace ElectoralArguments.Neighbourhood

/-- A convex distance-weighted swing estimate inherits the assumed distance bound and its residual margin, including at zero distance. -/
theorem distance_weighted_swing_bound {Station : Type*}
    (reported : Finset Station) (weight distance swing : Station → ℝ)
    (target L margin : ℝ)
    (hWeight : ∀ i ∈ reported, 0 ≤ weight i)
    (hSum : ∑ i ∈ reported, weight i = 1)
    (hDifference : ∀ i ∈ reported, |swing i - target| ≤ L * distance i + margin) :
    |(∑ i ∈ reported, weight i * swing i) - target| ≤
      L * (∑ i ∈ reported, weight i * distance i) + margin := by
  have hTarget : (∑ i ∈ reported, weight i * target) = target := by
    rw [← Finset.sum_mul, hSum, one_mul]
  have rewriteSum :
      (∑ i ∈ reported, weight i * swing i) - target =
        ∑ i ∈ reported, weight i * (swing i - target) := by
    simp only [mul_sub, Finset.sum_sub_distrib, hTarget]
  rw [rewriteSum]
  calc
    _ ≤ ∑ i ∈ reported, |weight i * (swing i - target)| :=
      Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i ∈ reported, weight i * (L * distance i + margin) := by
      apply Finset.sum_le_sum
      intro i hi
      rw [abs_mul, abs_of_nonneg (hWeight i hi)]
      exact mul_le_mul_of_nonneg_left (hDifference i hi) (hWeight i hi)
    _ = _ := by
      have distribute (i : Station) :
          weight i * (L * distance i + margin) = L * (weight i * distance i) + margin * weight i := by
        ring
      simp only [distribute, Finset.sum_add_distrib, ← Finset.mul_sum, hSum, mul_one]

end ElectoralArguments.Neighbourhood
