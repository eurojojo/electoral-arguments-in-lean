import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Data.Real.Archimedean
import Mathlib.Data.Real.Sqrt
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

/-- The gap to the formula's peak is a squared deviation from the peak
ratio, divided by the combined historic count. -/
theorem neighbourhood_peak_gap {x y : ℝ} (h : 0 < x + y) :
    (4 - 2 * Real.sqrt 2) * x - neighbourhoodEstimate x y =
      (x + y - Real.sqrt 2 * x) ^ 2 / (x + y) := by
  have hs : Real.sqrt (2 : ℝ) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  calc
    _ = ((x + y) ^ 2 - 2 * Real.sqrt 2 * x * (x + y) + 2 * x ^ 2) / (x + y) := by
      unfold neighbourhoodEstimate
      field_simp
      ring
    _ = _ := by
      congr 1
      nlinarith only [congrArg (fun z : ℝ => z * x ^ 2) hs]

/-- At factor one the peak occurs exactly when the PVV count is
`(√2 - 1)` times the Leefbaar count, provided the combined count is positive. -/
theorem neighbourhood_peak {x y : ℝ} (h : 0 < x + y) :
    neighbourhoodEstimate x y ≤ (4 - 2 * Real.sqrt 2) * x ∧
    (neighbourhoodEstimate x y = (4 - 2 * Real.sqrt 2) * x ↔
      y = (Real.sqrt 2 - 1) * x) := by
  have gap := neighbourhood_peak_gap h
  constructor
  · rw [← sub_nonneg, gap]
    exact div_nonneg (sq_nonneg _) h.le
  · constructor
    · intro heq
      have hz : (x + y - Real.sqrt 2 * x) ^ 2 / (x + y) = 0 := by
        rw [← gap, heq, sub_self]
      have hsq := (div_eq_iff h.ne').mp hz
      have hdiff : x + y - Real.sqrt 2 * x = 0 := by simpa using hsq
      linarith
    · intro hy
      have hz : x + y - Real.sqrt 2 * x = 0 := by rw [hy]; ring
      rw [hz] at gap
      simpa using (sub_eq_zero.mp (by simpa using gap)).symm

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
