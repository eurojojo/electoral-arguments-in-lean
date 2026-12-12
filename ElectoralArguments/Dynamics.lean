import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open Filter
open scoped Topology

namespace ElectoralArguments.Dynamics

/-- An explicit evolution rule for one component of a party profile or a network relation. -/
def profileTrajectory (reference factor start : ℝ) : ℕ → ℝ
  | 0 => start
  | n + 1 => reference + factor * (profileTrajectory reference factor start n - reference)

theorem trajectory_closed_form (reference factor start : ℝ) (n : ℕ) :
    profileTrajectory reference factor start n = reference + factor ^ n * (start - reference) := by
  induction n with
  | zero => simp [profileTrajectory]
  | succ n ih =>
    rw [profileTrajectory, ih, pow_succ]
    ring

theorem converges_under_contraction {reference factor start : ℝ}
    (h0 : 0 ≤ factor) (h1 : factor < 1) :
    Tendsto (profileTrajectory reference factor start) atTop (𝓝 reference) := by
  have power : Tendsto (fun n : ℕ => factor ^ n) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one h0 h1
  have limit : Tendsto
      (fun n : ℕ => reference + factor ^ n * (start - reference)) atTop (𝓝 reference) := by
    simpa only [zero_mul, add_zero] using
      (tendsto_const_nhds (x := reference)).add (power.mul_const (start - reference))
  exact limit.congr (fun n => (trajectory_closed_form reference factor start n).symm)

/-- A trajectory starting at the reference remains there for every factor. The same observations are compatible with both dynamics. -/
theorem same_observations_at_reference (reference factor : ℝ) (n : ℕ) :
    profileTrajectory reference factor reference n = reference := by
  simp [trajectory_closed_form]

/-- With factor one, a deviation from the reference also remains fixed. -/
theorem deviation_persists_without_contraction (reference start : ℝ) (n : ℕ) :
    profileTrajectory reference 1 start n = start := by
  rw [trajectory_closed_form]
  simp

end ElectoralArguments.Dynamics
