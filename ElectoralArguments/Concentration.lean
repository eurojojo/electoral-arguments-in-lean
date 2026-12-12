import Mathlib.Data.Rat.Defs
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace ElectoralArguments.Concentration

/-- Herfindahl–Hirschman concentration on the zero-to-one scale for a
    seat allocation with positive total. -/
def seatConcentration (seats : List Nat) : ℚ :=
  (Nat.cast (seats.map (fun n => n ^ 2)).sum : ℚ) / (seats.sum : ℚ) ^ 2

/-- The Laakso Index gives the effective number of parties for a seat
    allocation with positive total. -/
def laaksoIndex (seats : List Nat) : ℚ :=
  1 / seatConcentration seats

/-- Moving a positive share from a smaller or equal party to a larger one
    increases the sum of squared shares for the two affected parties. -/
theorem transfer_increases_concentration {a b d : ℝ} (h : b ≤ a) (hd : 0 < d) :
    a ^ 2 + b ^ 2 < (a + d) ^ 2 + (b - d) ^ 2 := by
  nlinarith [mul_nonneg hd.le (sub_nonneg.mpr h), mul_pos hd hd]

/-- The three allocations specified for H6 in Smits (2026, section 8).
    Each has 39 seats. The first two allocations both have ten parties. -/
theorem h6_concentration :
    seatConcentration [8, 6, 5, 5, 4, 3, 3, 2, 2, 1] = 193 / 1521 ∧
    seatConcentration [10, 8, 5, 4, 3, 3, 2, 2, 1, 1] = 233 / 1521 ∧
    seatConcentration [13, 10, 7, 5, 4] = 359 / 1521 := by
  norm_num [seatConcentration, List.sum_cons]

/-- The effective numbers of parties in the three published H6 scenarios. -/
theorem h6_laakso_index :
    laaksoIndex [8, 6, 5, 5, 4, 3, 3, 2, 2, 1] = 1521 / 193 ∧
    laaksoIndex [10, 8, 5, 4, 3, 3, 2, 2, 1, 1] = 1521 / 233 ∧
    laaksoIndex [13, 10, 7, 5, 4] = 1521 / 359 := by
  norm_num [laaksoIndex, h6_concentration.1, h6_concentration.2.1, h6_concentration.2.2]

end ElectoralArguments.Concentration
