import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Data.Real.Archimedean
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace ElectoralArguments.Rotterdam2015

/-- Equation (1.1) with factor one. The arguments are the earlier
Leefbaar Rotterdam and PVV counts in the same neighbourhood. -/
noncomputable def neighbourhoodEstimate (x y : ℝ) : ℝ := 2 * x - (x ^ 2 + y ^ 2) / (x + y)

/-- The change from Leefbaar Rotterdam alone. -/
theorem change_from_leefbaar {x y : ℝ} (h : x + y ≠ 0) :
    neighbourhoodEstimate x y - x = y * (x - y) / (x + y) := by
  unfold neighbourhoodEstimate
  field_simp
  ring

/-- The intersection size that would be implied by reading the estimate as
the size of the union. -/
theorem implied_overlap {x y : ℝ} (h : x + y ≠ 0) :
    x + y - neighbourhoodEstimate x y = 2 * y ^ 2 / (x + y) := by
  unfold neighbourhoodEstimate
  field_simp
  ring

/-- With a positive PVV count, the implied overlap fits both margins
exactly when the Leefbaar Rotterdam count is at least as large. -/
theorem overlap_within_margins {x y : ℝ} (hx : 0 ≤ x) (hy : 0 < y) :
    (x + y - neighbourhoodEstimate x y ≤ x ∧ x + y - neighbourhoodEstimate x y ≤ y) ↔ y ≤ x := by
  have hs : 0 < x + y := add_pos_of_nonneg_of_pos hx hy
  rw [implied_overlap hs.ne']
  constructor
  · intro hm
    have hp := (div_le_iff₀ hs).mp hm.2
    by_contra! h
    nlinarith [mul_pos hy (sub_pos.mpr h)]
  · intro h
    have hp : 2 * y ^ 2 ≤ y * (x + y) := by
      nlinarith [mul_nonneg hy.le (sub_nonneg.mpr h)]
    have hb := (div_le_iff₀ hs).mpr hp
    exact ⟨hb.trans h, hb⟩

/-- The formula gives a negative estimate when only the PVV input is positive. -/
theorem estimate_without_leefbaar {y : ℝ} (hy : 0 < y) :
    neighbourhoodEstimate 0 y = -y := by
  unfold neighbourhoodEstimate
  simp only [mul_zero, zero_pow (by decide : 2 ≠ 0), zero_add, zero_sub]
  rw [pow_two, mul_div_cancel_right₀ _ hy.ne']

/-- If 14.4 and 12.4 are rounded to one decimal place, carrying forward the
difference between 14 and the latter still gives 16 after rounding to the
nearest seat. -/
theorem ceiling_from_rounded_figures {combined historical : ℝ}
    (hs : 287 / 20 ≤ combined ∧ combined < 289 / 20)
    (hh : 247 / 20 ≤ historical ∧ historical < 249 / 20) :
    ⌊combined + (14 - historical) + 1 / 2⌋ = 16 := by
  rw [Int.floor_eq_iff]
  constructor <;> norm_num <;> linarith [hs.1, hs.2, hh.1, hh.2]

/-- The party ranges follow from the two individual lower bounds and the
combined scenario ceiling. -/
theorem seat_ranges {lr pvv : Nat} (hlr : 10 ≤ lr) (hpvv : 4 ≤ pvv)
    (hCombined : lr + pvv ≤ 16) :
    (10 ≤ lr ∧ lr ≤ 12) ∧ (4 ≤ pvv ∧ pvv ≤ 6) := by omega

/-- A realisation factor of at most one cannot increase a non-negative
    pool of electoral potential. -/
theorem potential_ceiling {pool factor : ℝ} (hPool : 0 ≤ pool) (hFactor : factor ≤ 1) :
    factor * pool ≤ pool := by
  simpa using mul_le_mul_of_nonneg_right hFactor hPool

end ElectoralArguments.Rotterdam2015
