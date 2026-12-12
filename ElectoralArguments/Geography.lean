import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace ElectoralArguments.Geography

/-- A rising affine transformation preserves the ordering of locations. -/
theorem rank_order_under_positive_slope (a x y : ℝ) {b : ℝ} (hb : 0 < b) :
    x < y ↔ a + b * x < a + b * y := by
  constructor
  · intro h
    exact add_lt_add_left (mul_lt_mul_of_pos_left h hb) a
  · intro h
    by_contra hxy
    have hyx : y ≤ x := le_of_not_gt hxy
    exact (not_lt_of_ge (add_le_add_left (mul_le_mul_of_nonneg_left hyx hb.le) a)) h

/-- A positive affine transformation rescales the mean and spread. Standardising leaves each station's score unchanged. -/
theorem standardised_profile_under_positive_scale (a x mean scale : ℝ) {b : ℝ}
    (hb : 0 < b) :
    (a + b * x - (a + b * mean)) / (b * scale) = (x - mean) / scale := by
  rw [show a + b * x - (a + b * mean) = b * (x - mean) by ring]
  exact mul_div_mul_left _ _ hb.ne'

/-- A change in residuals preserves the order if it is smaller than the difference predicted by the rising regression line. -/
theorem rank_order_with_bounded_residuals {a b x y rx ry : ℝ}
    (h : rx - ry < b * (y - x)) : a + b * x + rx < a + b * y + ry := by
  nlinarith

/-- Two distinct, unchanged locations fix an exact line. A local change at a third location cannot lie on that same line. -/
theorem local_deviation_breaks_exact_fit {x₁ x₂ x₃ a b e : ℝ}
    (hx : x₁ ≠ x₂) (he : e ≠ 0) :
    ¬ ∃ c d : ℝ, c + d * x₁ = a + b * x₁ ∧ c + d * x₂ = a + b * x₂ ∧
      c + d * x₃ = a + b * x₃ + e := by
  rintro ⟨c, d, h₁, h₂, h₃⟩
  have prod : (d - b) * (x₁ - x₂) = 0 := by nlinarith [h₁, h₂]
  have hd : d = b := sub_eq_zero.mp ((mul_eq_zero.mp prod).resolve_right (sub_ne_zero.mpr hx))
  subst d
  have hc : c = a := by linarith [h₁]
  subst c
  exact he (by linarith [h₃])

section Network

variable {Station : Type*} [Fintype Station]

/-- The inner product is Pearson correlation for centred profiles whose squared values sum to one. -/
def profileRelation (p q : Station → ℝ) : ℝ := ∑ i, p i * q i

def squaredProfileDistance (p q : Station → ℝ) : ℝ := ∑ i, (p i - q i) ^ 2

/-- For unit-norm profiles, signed correlation determines the squared distance between the two maps. -/
theorem profile_distance_from_correlation (p q : Station → ℝ)
    (hp : ∑ i, p i ^ 2 = 1) (hq : ∑ i, q i ^ 2 = 1) :
    squaredProfileDistance p q = 2 * (1 - profileRelation p q) := by
  unfold squaredProfileDistance profileRelation
  calc
    (∑ i, (p i - q i) ^ 2) = ∑ i, (p i ^ 2 + q i ^ 2 - 2 * (p i * q i)) := by
      apply Finset.sum_congr rfl
      intro i _
      ring
    _ = _ := by
      rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, hp, hq]
      ring

/-- The change in a network relation is at most the sum of the changes in the two normalised party profiles. -/
theorem change_in_network_relation (p q p' q' : Station → ℝ) {ep eq : ℝ}
    (hp : ∑ i, p i ^ 2 = 1) (hq' : ∑ i, q' i ^ 2 = 1)
    (hEp : 0 ≤ ep) (hEq : 0 ≤ eq)
    (hP : squaredProfileDistance p' p ≤ ep ^ 2)
    (hQ : squaredProfileDistance q' q ≤ eq ^ 2) :
    |profileRelation p' q' - profileRelation p q| ≤ ep + eq := by
  classical
  have hLeft := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun i => p' i - p i) q'
  rw [hq', mul_one] at hLeft
  have hRight := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun i => q' i - q i) p
  rw [hp, mul_one] at hRight
  have hLeftAbs :
      |profileRelation (fun i => p' i - p i) q'| ≤ ep :=
    abs_le_of_sq_le_sq (hLeft.trans hP) hEp
  have hRightAbs :
      |profileRelation (fun i => q' i - q i) p| ≤ eq :=
    abs_le_of_sq_le_sq (hRight.trans hQ) hEq
  have split :
      profileRelation p' q' - profileRelation p q =
      profileRelation (fun i => p' i - p i) q' + profileRelation (fun i => q' i - q i) p := by
    unfold profileRelation
    rw [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    ring
  rw [split]
  exact (abs_add_le _ _).trans (add_le_add hLeftAbs hRightAbs)

end Network

/-- A network relation retains its sign if the bound on change is smaller than its original distance from zero. -/
theorem network_sign_preserved {previous current bound : ℝ}
    (h : |current - previous| ≤ bound) (margin : bound < |previous|) : 0 < previous * current := by
  have bounds := abs_le.mp h
  by_cases sign : 0 ≤ previous
  · rw [abs_of_nonneg sign] at margin
    exact mul_pos (by linarith [bounds.1, bounds.2]) (by linarith [bounds.1])
  · have neg : previous < 0 := lt_of_not_ge sign
    rw [abs_of_neg neg] at margin
    exact mul_pos_of_neg_of_neg neg (by linarith [bounds.2])

end ElectoralArguments.Geography
