import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace ElectoralArguments.Forecast

section Municipality

variable {Station : Type*} [Fintype Station]

/-- Municipal share of one party under the given polling-station weights. -/
def municipalShare (weight share : Station → ℝ) : ℝ :=
  ∑ i, weight i * share i

/-- The municipal forecast error has a share contribution from unreported stations and a weight contribution. -/
theorem forecast_error_decomposition
    (unreported : Finset Station)
    (forecastWeight actualWeight forecastShare actualShare : Station → ℝ)
    (reported : ∀ i, i ∉ unreported → forecastShare i = actualShare i) :
    municipalShare forecastWeight forecastShare - municipalShare actualWeight actualShare =
      (∑ i ∈ unreported, forecastWeight i * (forecastShare i - actualShare i)) +
      ∑ i, (forecastWeight i - actualWeight i) * actualShare i := by
  classical
  have restricted :
      (∑ i ∈ unreported, forecastWeight i * (forecastShare i - actualShare i)) =
      ∑ i, forecastWeight i * (forecastShare i - actualShare i) := by
    apply Finset.sum_subset (Finset.subset_univ _)
    intro i _ hi
    rw [reported i hi, sub_self, mul_zero]
  rw [restricted]
  unfold municipalShare
  rw [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  ring

end Municipality

section UniformSwing

/-- Final share from the reported and unreported groups. -/
def finalShare (q reportedBase unreportedBase reportedSwing unreportedSwing : ℝ) : ℝ :=
  (1 - q) * (reportedBase + reportedSwing) + q * (unreportedBase + unreportedSwing)

/-- Use the running total as a forecast. -/
def runningTotal (reportedBase reportedSwing : ℝ) : ℝ := reportedBase + reportedSwing

/-- Apply the reported mean swing uniformly in this simplified model. -/
def swingForecast (q reportedBase unreportedBase reportedSwing : ℝ) : ℝ :=
  (1 - q) * reportedBase + q * unreportedBase + reportedSwing

theorem running_total_error (q reportedBase unreportedBase reportedSwing unreportedSwing : ℝ) :
    runningTotal reportedBase reportedSwing - finalShare q reportedBase unreportedBase reportedSwing unreportedSwing =
      q * ((reportedBase - unreportedBase) + (reportedSwing - unreportedSwing)) := by
  unfold runningTotal finalShare
  ring

theorem swing_forecast_error (q reportedBase unreportedBase reportedSwing unreportedSwing : ℝ) :
    swingForecast q reportedBase unreportedBase reportedSwing -
        finalShare q reportedBase unreportedBase reportedSwing unreportedSwing =
      q * (reportedSwing - unreportedSwing) := by
  unfold swingForecast finalShare
  ring

theorem swing_error_bound {q reportedBase unreportedBase reportedSwing unreportedSwing D : ℝ}
    (hq : 0 ≤ q) (hD : |reportedSwing - unreportedSwing| ≤ D) :
    |swingForecast q reportedBase unreportedBase reportedSwing -
        finalShare q reportedBase unreportedBase reportedSwing unreportedSwing| ≤ q * D := by
  rw [swing_forecast_error, abs_mul, abs_of_nonneg hq]
  exact mul_le_mul_of_nonneg_left hD hq

theorem swing_beats_running_total {q reportedBase unreportedBase reportedSwing unreportedSwing D : ℝ}
    (hq : 0 < q) (hD : |reportedSwing - unreportedSwing| ≤ D)
    (hBaseline : 2 * D < |reportedBase - unreportedBase|) :
    |swingForecast q reportedBase unreportedBase reportedSwing -
        finalShare q reportedBase unreportedBase reportedSwing unreportedSwing| <
      |runningTotal reportedBase reportedSwing - finalShare q reportedBase unreportedBase reportedSwing unreportedSwing| := by
  rw [swing_forecast_error, running_total_error, abs_mul, abs_mul, abs_of_pos hq]
  apply mul_lt_mul_of_pos_left _ hq
  have hrewrite : reportedBase - unreportedBase =
      ((reportedBase - unreportedBase) + (reportedSwing - unreportedSwing)) + -(reportedSwing - unreportedSwing) := by ring
  have htriangle : |reportedBase - unreportedBase| ≤
      |(reportedBase - unreportedBase) + (reportedSwing - unreportedSwing)| + |reportedSwing - unreportedSwing| := by
    calc
      |reportedBase - unreportedBase| =
          |((reportedBase - unreportedBase) + (reportedSwing - unreportedSwing)) + -(reportedSwing - unreportedSwing)| :=
        congrArg abs hrewrite
      _ ≤ _ := by simpa only [abs_neg] using
        abs_add_le ((reportedBase - unreportedBase) + (reportedSwing - unreportedSwing)) (-(reportedSwing - unreportedSwing))
  linarith

/-- At a stage with positive unreported vote weight, the geographical correction
improves on the running total precisely when the historical gap times the
historical gap plus twice the swing gap is positive. -/
theorem swing_improvement_iff {q reportedBase unreportedBase reportedSwing unreportedSwing : ℝ}
    (hq : 0 < q) :
    |swingForecast q reportedBase unreportedBase reportedSwing -
        finalShare q reportedBase unreportedBase reportedSwing unreportedSwing| <
      |runningTotal reportedBase reportedSwing -
        finalShare q reportedBase unreportedBase reportedSwing unreportedSwing| ↔
    0 < (reportedBase - unreportedBase) *
      ((reportedBase - unreportedBase) + 2 * (reportedSwing - unreportedSwing)) := by
  rw [swing_forecast_error, running_total_error, abs_mul, abs_mul, abs_of_pos hq,
    mul_lt_mul_left hq, ← sq_lt_sq]
  constructor <;> intro h <;> nlinarith only [h]

/-- If historical shares map to current shares with a common affine slope,
a common swing improves the forecast exactly above slope one half, provided
the two groups have different historical means and votes remain unreported. -/
theorem swing_improvement_under_affine_fit
    {q reportedBase unreportedBase reportedSwing unreportedSwing intercept slope : ℝ}
    (hq : 0 < q) (hGap : reportedBase ≠ unreportedBase)
    (hReported : reportedSwing = intercept + (slope - 1) * reportedBase)
    (hUnreported : unreportedSwing = intercept + (slope - 1) * unreportedBase) :
    |swingForecast q reportedBase unreportedBase reportedSwing -
        finalShare q reportedBase unreportedBase reportedSwing unreportedSwing| <
      |runningTotal reportedBase reportedSwing -
        finalShare q reportedBase unreportedBase reportedSwing unreportedSwing| ↔
    1 / 2 < slope := by
  rw [swing_improvement_iff hq, hReported, hUnreported]
  have factorisation :
      (reportedBase - unreportedBase) *
        ((reportedBase - unreportedBase) +
          2 * ((intercept + (slope - 1) * reportedBase) -
            (intercept + (slope - 1) * unreportedBase))) =
      (reportedBase - unreportedBase) ^ 2 * (2 * slope - 1) := by ring
  rw [factorisation, mul_pos_iff_of_pos_left (sq_pos_of_ne_zero (sub_ne_zero.mpr hGap))]
  constructor <;> intro h <;> linarith only [h]

/-- A vote-weighted mean lies between the smallest and largest swings. -/
theorem weighted_swing_in_range {Station : Type*} (stations : Finset Station)
    (weight swing : Station → ℝ) (low high : ℝ)
    (hWeight : ∀ i ∈ stations, 0 ≤ weight i)
    (hSum : ∑ i ∈ stations, weight i = 1)
    (hSwing : ∀ i ∈ stations, low ≤ swing i ∧ swing i ≤ high) :
    low ≤ (∑ i ∈ stations, weight i * swing i) ∧
    (∑ i ∈ stations, weight i * swing i) ≤ high := by
  constructor
  · calc
      low = ∑ i ∈ stations, weight i * low := by rw [← Finset.sum_mul, hSum, one_mul]
      _ ≤ _ := Finset.sum_le_sum fun i hi =>
        mul_le_mul_of_nonneg_left (hSwing i hi).1 (hWeight i hi)
  · calc
      _ ≤ ∑ i ∈ stations, weight i * high := Finset.sum_le_sum fun i hi =>
        mul_le_mul_of_nonneg_left (hSwing i hi).2 (hWeight i hi)
      _ = high := by rw [← Finset.sum_mul, hSum, one_mul]

theorem swing_gap_in_range {a b low high : ℝ}
    (ha : low ≤ a ∧ a ≤ high) (hb : low ≤ b ∧ b ≤ high) : |a - b| ≤ high - low := by
  exact abs_le.mpr ⟨by linarith [ha.1, hb.2], by linarith [ha.2, hb.1]⟩

/-- The historical and current shares lie on a rising line. The nonconstant current shares give R² equal to one. The example uses the reported swing at each successive count. -/
theorem perfect_fit_forecast_example :
    (35 : ℝ) = 30 + 20 / 4 ∧ (40 : ℝ) = 30 + 40 / 4 ∧ (45 : ℝ) = 30 + 60 / 4 ∧
    (1 - (((35 : ℝ) - (30 + 20 / 4)) ^ 2 + (40 - (30 + 40 / 4)) ^ 2 +
        (45 - (30 + 60 / 4)) ^ 2) / ((35 - 40) ^ 2 + (40 - 40) ^ 2 + (45 - 40) ^ 2)) = 1 ∧
    runningTotal 20 15 = 35 ∧ finalShare (2 / 3) 20 50 15 (-15 / 2) = 40 ∧
    swingForecast (2 / 3) 20 50 15 = 55 ∧
    swingForecast (1 / 3) 30 60 (15 / 2) = 47.5 ∧
    swingForecast 0 40 0 0 = 40 := by
  norm_num [runningTotal, finalShare, swingForecast]

end UniformSwing

end ElectoralArguments.Forecast
