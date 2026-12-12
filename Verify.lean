import ElectoralArguments

/-!
Run `lake env lean -DwarningAsError=true -t 0 Verify.lean`.
Each check compares Lean's axiom report with the expected dependencies.
-/

/-- info: 'ElectoralArguments.Concentration.transfer_increases_concentration' depends on axioms: [propext,
 Classical.choice,
 Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Concentration.transfer_increases_concentration

/-- info: 'ElectoralArguments.Concentration.h6_concentration' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Concentration.h6_concentration

/-- info: 'ElectoralArguments.Concentration.h6_laakso_index' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Concentration.h6_laakso_index

/-- info: 'ElectoralArguments.Dynamics.trajectory_closed_form' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Dynamics.trajectory_closed_form

/-- info: 'ElectoralArguments.Dynamics.converges_under_contraction' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Dynamics.converges_under_contraction

/-- info: 'ElectoralArguments.Dynamics.same_observations_at_reference' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Dynamics.same_observations_at_reference

/-- info: 'ElectoralArguments.Dynamics.deviation_persists_without_contraction' depends on axioms: [propext,
 Classical.choice,
 Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Dynamics.deviation_persists_without_contraction

/-- info: 'ElectoralArguments.Forecast.forecast_error_decomposition' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Forecast.forecast_error_decomposition

/-- info: 'ElectoralArguments.Forecast.running_total_error' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Forecast.running_total_error

/-- info: 'ElectoralArguments.Forecast.swing_forecast_error' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Forecast.swing_forecast_error

/-- info: 'ElectoralArguments.Forecast.swing_error_bound' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Forecast.swing_error_bound

/-- info: 'ElectoralArguments.Forecast.swing_beats_running_total' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Forecast.swing_beats_running_total

/-- info: 'ElectoralArguments.Forecast.swing_improvement_iff' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Forecast.swing_improvement_iff

/-- info: 'ElectoralArguments.Forecast.swing_improvement_under_affine_fit' depends on axioms: [propext,
 Classical.choice,
 Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Forecast.swing_improvement_under_affine_fit

/-- info: 'ElectoralArguments.Forecast.weighted_swing_in_range' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Forecast.weighted_swing_in_range

/-- info: 'ElectoralArguments.Forecast.swing_gap_in_range' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Forecast.swing_gap_in_range

/-- info: 'ElectoralArguments.Forecast.perfect_fit_forecast_example' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Forecast.perfect_fit_forecast_example

/-- info: 'ElectoralArguments.Geography.rank_order_under_positive_slope' depends on axioms: [propext,
 Classical.choice,
 Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Geography.rank_order_under_positive_slope

/-- info: 'ElectoralArguments.Geography.standardised_profile_under_positive_scale' depends on axioms: [propext,
 Classical.choice,
 Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Geography.standardised_profile_under_positive_scale

/-- info: 'ElectoralArguments.Geography.rank_order_with_bounded_residuals' depends on axioms: [propext,
 Classical.choice,
 Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Geography.rank_order_with_bounded_residuals

/-- info: 'ElectoralArguments.Geography.local_deviation_breaks_exact_fit' depends on axioms: [propext,
 Classical.choice,
 Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Geography.local_deviation_breaks_exact_fit

/-- info: 'ElectoralArguments.Geography.profile_distance_from_correlation' depends on axioms: [propext,
 Classical.choice,
 Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Geography.profile_distance_from_correlation

/-- info: 'ElectoralArguments.Geography.change_in_network_relation' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Geography.change_in_network_relation

/-- info: 'ElectoralArguments.Geography.network_sign_preserved' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Geography.network_sign_preserved

/-- info: 'ElectoralArguments.Neighbourhood.distance_weighted_swing_bound' depends on axioms: [propext,
 Classical.choice,
 Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Neighbourhood.distance_weighted_swing_bound

/-- info: 'ElectoralArguments.Referendum2018.share_of_people_called' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Referendum2018.share_of_people_called

/-- info: 'ElectoralArguments.Referendum2018.selection_and_campaign' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Referendum2018.selection_and_campaign

/-- info: 'ElectoralArguments.Referendum2018.minimum_switches' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Referendum2018.minimum_switches

/-- info: 'ElectoralArguments.Referendum2018.switches_not_identified' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Referendum2018.switches_not_identified

/-- info: 'ElectoralArguments.Referendum2018.table8_turnout' does not depend on any axioms -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Referendum2018.table8_turnout

/-- info: 'ElectoralArguments.Referendum2018.table8_rounding_allows_multiple_ratios' does not depend on any axioms -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Referendum2018.table8_rounding_allows_multiple_ratios

/-- info: 'ElectoralArguments.Referendum2018.table8_ratio_between_six_and_seven' depends on axioms: [propext,
 Classical.choice,
 Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Referendum2018.table8_ratio_between_six_and_seven

/-- info: 'ElectoralArguments.Referendum2018.table8_benchmark_with_bounded_selection' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Referendum2018.table8_benchmark_with_bounded_selection

/-- info: 'ElectoralArguments.Referendum2018.table8_two_campaign_scenarios' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Referendum2018.table8_two_campaign_scenarios

/-- info: 'ElectoralArguments.Referendum2018.table8_benchmark_at_154' depends on axioms: [propext, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Referendum2018.table8_benchmark_at_154

/-- info: 'ElectoralArguments.Referendum2018.table8_benchmark_can_fail_at_155' does not depend on any axioms -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Referendum2018.table8_benchmark_can_fail_at_155

/-- info: 'ElectoralArguments.Rotterdam2015.change_from_leefbaar' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Rotterdam2015.change_from_leefbaar

/-- info: 'ElectoralArguments.Rotterdam2015.implied_overlap' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Rotterdam2015.implied_overlap

/-- info: 'ElectoralArguments.Rotterdam2015.overlap_within_margins' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Rotterdam2015.overlap_within_margins

/-- info: 'ElectoralArguments.Rotterdam2015.estimate_without_leefbaar' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Rotterdam2015.estimate_without_leefbaar

/-- info: 'ElectoralArguments.Rotterdam2015.neighbourhood_peak_gap' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Rotterdam2015.neighbourhood_peak_gap

/-- info: 'ElectoralArguments.Rotterdam2015.neighbourhood_peak' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Rotterdam2015.neighbourhood_peak

/-- info: 'ElectoralArguments.Rotterdam2015.ceiling_from_rounded_figures' depends on axioms: [propext,
 Classical.choice,
 Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Rotterdam2015.ceiling_from_rounded_figures

/-- info: 'ElectoralArguments.Rotterdam2015.seat_ranges' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Rotterdam2015.seat_ranges

/-- info: 'ElectoralArguments.Rotterdam2015.potential_ceiling' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs (whitespace := lax) in
#print axioms ElectoralArguments.Rotterdam2015.potential_ceiling
