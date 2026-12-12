import Std

namespace ElectoralArguments.Referendum2018

/-- A non-negative ratio with a strictly positive denominator. Cross-multiplication
    compares exact values even when the fractions have different denominators. -/
structure Ratio where
  numerator : Nat
  denominator : Nat
  positive : 0 < denominator

def Ratio.same (a b : Ratio) : Prop :=
  a.numerator * b.denominator = b.numerator * a.denominator

def Ratio.multiply (a b : Ratio) : Ratio :=
  ⟨a.numerator * b.numerator, a.denominator * b.denominator, Nat.mul_pos a.positive b.positive⟩

/-- The four ballot totals and a count of those who stayed at home.
    The algebraic turnout identity takes the number called to vote separately. -/
structure Totals where
  yes : Nat
  no : Nat
  blank : Nat
  invalid : Nat
  abstain : Nat
  deriving DecidableEq, Repr

def Totals.ballotsCast (u : Totals) : Nat :=
  u.yes + u.no + u.blank + u.invalid

inductive Answer where
  | yes | no

/-- Multiply turnout by the share choosing an answer among all ballots cast.
    The ballot total cancels, leaving votes for that answer per person called.
    The two denominators must be positive. Blank and invalid ballots count towards turnout. -/
theorem share_of_people_called (u : Totals) (h : 0 < u.ballotsCast)
    (called : Nat) (calledPositive : 0 < called)
    (answer : Answer) :
    let votes := match answer with | .yes => u.yes | .no => u.no
    let turnout : Ratio := ⟨u.ballotsCast, called, calledPositive⟩
    let choice : Ratio := ⟨votes, u.ballotsCast, h⟩
    (turnout.multiply choice).same ⟨votes, called, calledPositive⟩ := by
  dsimp [Ratio.multiply, Ratio.same]
  ac_rfl

/-- Express the three outcome rates as integers on the same exact scale.
    The rate `untreated` is what the campaign group would have had without the campaign.
    Add and subtract that rate to split the observed contrast into a campaign effect
    and a selection difference. An upper bound on selection gives a lower bound on the effect. -/
theorem selection_and_campaign (treated untreated reference margin : Int)
    (selectionBound : untreated - reference ≤ margin) :
    treated - reference = (treated - untreated) + (untreated - reference) ∧
    (treated - reference) - margin ≤ treated - untreated := by
  omega

/-- A person's choice can be recorded at each of two times or under two conditions.
    Each list entry pairs the choices of one person in the same population. -/
inductive Choice where
  | yes | no | blank | invalid | abstain
  deriving DecidableEq, BEq, Repr

abbrev Histories := List (Choice × Choice)

def countChoices (choices : List Choice) : Totals :=
  ⟨choices.count .yes, choices.count .no, choices.count .blank,
   choices.count .invalid, choices.count .abstain⟩

def margins (ts : Histories) : Totals × Totals :=
  (countChoices (ts.map Prod.fst), countChoices (ts.map Prod.snd))

def yesToNo (ts : Histories) : Nat :=
  ts.count (.yes, .no)

def firstYes (ts : Histories) : Nat :=
  ts.countP (fun step => step.1 == .yes)

def lastNo (ts : Histories) : Nat :=
  ts.countP (fun step => step.2 == .no)

/-- Among those choosing no at the second observation, at most N minus the first
    yes count could have started with any choice other than yes. The rest must
    have switched from yes to no. Natural-number subtraction makes the bound zero
    when the two counts sum to less than N. -/
theorem minimum_switches (ts : Histories) :
    firstYes ts + lastNo ts - ts.length ≤ yesToNo ts := by
  induction ts with
  | nil => decide
  | cons step rest ih =>
    obtain ⟨before, after⟩ := step
    cases before <;> cases after <;>
      simp (config := { decide := true })
        [firstYes, lastNo, yesToNo, List.countP_cons, List.count_cons]
        at ih ⊢ <;> omega

/-- The same first and second totals permit two histories. One yes voter can
    switch to no while the other person stays at home both times. Alternatively,
    the first voter can stay at home while the second turns out to vote no.
    Both histories have the same five category totals at each observation. -/
theorem switches_not_identified :
    ¬ ∃ estimate : (Totals × Totals) → Nat, ∀ ts : Histories,
      estimate (margins ts) = yesToNo ts := by
  intro ⟨estimate, correct⟩
  let withSwitch : Histories := [(.yes, .no), (.abstain, .abstain)]
  let withoutSwitch : Histories := [(.yes, .abstain), (.abstain, .no)]
  have same : margins withSwitch = margins withoutSwitch := by decide
  have one : estimate (margins withSwitch) = 1 := correct withSwitch
  have zero : estimate (margins withoutSwitch) = 0 := correct withoutSwitch
  rw [same] at one
  omega

/-- Round a non-negative fraction to one decimal place, with ties rounded up.
    The argument `tenths` is ten times the displayed value. The inequalities
    include the lower midpoint and exclude the upper midpoint. -/
def rounds_to_tenth (numerator denominator tenths : Nat) : Prop :=
  0 < denominator ∧
  (2 * tenths) * denominator ≤ 20 * numerator + denominator ∧
  20 * numerator + denominator < (2 * tenths + 2) * denominator

/-- Reproduce the displayed turnout rates for rows 2 and 0 of Table 8.
    Cross-multiply the four published counts to bound their difference strictly
    between 3.95 and 3.96 percentage points without rounding the inputs. -/
theorem table8_turnout :
    let turnout2 := 41150
    let called2 := 114676
    let turnout0 := 4079903
    let called0 := 12778218
    let gap := turnout2 * called0 - turnout0 * called2
    let denominator := called2 * called0
    rounds_to_tenth (100 * turnout2) called2 359 ∧
    rounds_to_tenth (100 * turnout0) called0 319 ∧
    395 * denominator < 10000 * gap ∧ 10000 * gap < 396 * denominator := by
  dsimp [rounds_to_tenth]
  decide

/-- Match the displayed no vote rates and a proposed value for the '1 in ...' column.
    Keep the published numbers called and the row 2 address count fixed. Subtract
    the expected no votes at the reference rate from the observed no votes in row 2,
    then divide the address count by this positive difference. -/
def matches_table8 (no2 no0 addressesPerExcessVoteInTenths : Nat) : Prop :=
  let called2 := 114676
  let called0 := 12778218
  let gap := no2 * called0 - no0 * called2
  no2 ≤ 41150 ∧ no0 ≤ 4079903 ∧
  rounds_to_tenth (100 * no2) called2 222 ∧
  rounds_to_tenth (100 * no0) called0 193 ∧
  rounds_to_tenth (21799 * called0) gap addressesPerExcessVoteInTenths

/-- Two hypothetical pairs of no vote counts reproduce the printed percentages
    and yield different rounded address ratios. Both are compatible with the
    printed counts of ballots, addresses and people called to vote. -/
theorem table8_rounding_allows_multiple_ratios :
    matches_table8 25406 2466196 67 ∧ matches_table8 25510 2466196 65 := by
  dsimp [matches_table8, rounds_to_tenth]
  decide

/-- For every pair of whole no vote counts compatible with the printed
    percentages, the address ratio is strictly between 6 and 7. The strict
    upper inequality also forces the difference in votes to be positive.
    This compares an area-level ratio with the benchmark of 15 addresses. -/
theorem table8_ratio_between_six_and_seven (no2 no0 : Nat)
    (rij2 : rounds_to_tenth (100 * no2) 114676 222)
    (rij0 : rounds_to_tenth (100 * no0) 12778218 193) :
    let gap := no2 * 12778218 - no0 * 114676
    6 * gap < 21799 * 12778218 ∧ 21799 * 12778218 < 7 * gap := by
  unfold rounds_to_tenth at rij2 rij0
  dsimp
  omega

/-- With the printed Table 8 rates, at most 1.5 percentage points of selection
above the reference rate suffices to beat the benchmark of 15 recorded addresses
per additional no vote. `untreated` is the row 2 count without canvassing. -/
theorem table8_benchmark_with_bounded_selection (no2 no0 untreated : Nat)
    (row2 : rounds_to_tenth (100 * no2) 114676 222)
    (row0 : rounds_to_tenth (100 * no0) 12778218 193)
    (selectionBound :
      200 * untreated * 12778218 ≤ 200 * no0 * 114676 + 3 * 114676 * 12778218) :
    21799 < 15 * (no2 - untreated) := by
  unfold rounds_to_tenth at row2 row0
  omega

/-- The no-vote rate without canvassing is at most `limit` hundredths of
a percentage point above the reference rate. -/
def table8_selection_at_most (limit no0 untreated : Nat) : Prop :=
  10000 * untreated * 12778218 ≤
    10000 * no0 * 114676 + limit * 114676 * 12778218

/-- Each pair of observed counts compatible with Table 8 admits both
scenarios. The same counts are used throughout. The counterfactual rates
exceed the reference rate by at most two percentage points. -/
theorem table8_two_campaign_scenarios {no2 no0 : Nat}
    (observed : matches_table8 no2 no0 67) :
    (∃ untreated, no0 * 114676 ≤ untreated * 12778218 ∧
      table8_selection_at_most 200 no0 untreated ∧ no2 - untreated = 2000 ∧
      21799 < 15 * (no2 - untreated) ∧ rounds_to_tenth 21799 (no2 - untreated) 109) ∧
    (∃ untreated, no0 * 114676 ≤ untreated * 12778218 ∧
      table8_selection_at_most 200 no0 untreated ∧ no2 - untreated = 1300 ∧
      15 * (no2 - untreated) ≤ 21799 ∧ rounds_to_tenth 21799 (no2 - untreated) 168) := by
  obtain ⟨_, _, row2, row0, _⟩ := observed
  dsimp [rounds_to_tenth] at row2 row0
  refine ⟨⟨no2 - 2000, ?_⟩, ⟨no2 - 1300, ?_⟩⟩
  all_goals simp only [table8_selection_at_most, rounds_to_tenth]
  all_goals omega

/-- Using the published ratio as well as the rounded rates, a selection
difference of at most 1.54 percentage points still guarantees the benchmark. -/
theorem table8_benchmark_at_154 {no2 no0 untreated : Nat}
    (observed : matches_table8 no2 no0 67)
    (selection : table8_selection_at_most 154 no0 untreated) :
    21799 < 15 * (no2 - untreated) := by
  obtain ⟨_, _, _, _, ratio⟩ := observed
  dsimp [rounds_to_tenth] at ratio
  unfold table8_selection_at_most at selection
  omega

/-- A hypothetical pair of observed counts compatible with the printed
figures for which a 1.55-point cap allows the benchmark to be missed. -/
theorem table8_benchmark_can_fail_at_155 :
    let no2 := 25407
    let no0 := 2471216
    let untreated := 23954
    matches_table8 no2 no0 67 ∧ no0 * 114676 ≤ untreated * 12778218 ∧
    table8_selection_at_most 155 no0 untreated ∧ no2 - untreated = 1453 ∧
    15 * (no2 - untreated) ≤ 21799 := by
  dsimp [matches_table8, rounds_to_tenth, table8_selection_at_most]
  decide

end ElectoralArguments.Referendum2018
