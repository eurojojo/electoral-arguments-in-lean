# Geographic information on election night

In Lansingerland's 2026 municipal election, the first returns came from a subset of polling stations. Which stations had reported mattered because the parties drew support from different places. Smits used comparable returns from 2018 and 2022 to establish a historical profile and updated the forecast as the 2026 votes arrived. The paper was prepared for the June Politicologenetmaal, and this analysis follows the July publication. [Smits 2026, *On the Neighbourhood Effect and the Geographical Origin of Votes as Predictive Information: Election-Night Forecasting with Non-Representative Polling Station Results*](https://www.researchgate.net/publication/408993287_On_the_Neighbourhood_Effect_and_the_Geographical_Origin_of_Votes_as_Predictive_Information)

## Three steps in the paper

1. **The actual election night.** At the reported steps in Table 2, the running total was closer after six stations. The geographical forecast was closer after twelve and sixteen.
2. **Other orders within Lansingerland.** H4 keeps the station results and the final total fixed and changes the reporting order. The spread across orders shows how much information can differ at the same stage of counting.
3. **A model municipality.** Section 8 uses 100 stations and varies geographical stability, the distribution of support across parties, and municipality-wide shifts.

The live forecast uses historical expectations at each station. As returns arrive, the observed deviations from those expectations update the forecast for the stations still to report. The paper evaluates that approach against the final result using Jensen–Shannon distance, total variation distance and maximum decimal-seat error. [Smits 2026, sections 7–8](https://www.researchgate.net/publication/408993287_On_the_Neighbourhood_Effect_and_the_Geographical_Origin_of_Votes_as_Predictive_Information)

## What the proof adds

| Claim | Lean declaration | Consequence |
| --- | --- | --- |
| The municipal forecast error can be decomposed. | `forecast_error_decomposition` | Share error is confined to unreported stations, while the weight term captures the difference between projected and actual vote volumes. |
| A common swing can improve on the running total under a quantitative condition. | `swing_forecast_error`, `swing_error_bound`, `swing_beats_running_total` | With fixed vote weights, the signed error equals the fraction of total vote weight still to report times the difference in mean swing between reported and unreported stations. With a fixed bound on that difference, the error ceiling falls as vote weight is reported. The actual error depends on which stations have reported. |
| Perfect historical rank and linear fit can coexist with an early error. | `perfect_fit_forecast_example` | Take three equally weighted stations with historical shares of 20, 40 and 60 per cent and current shares of 35, 40 and 45 per cent. As they report in that order, the forecast updates from 55 to 47.5 to the final result of 40 per cent. |
| An additional model weights swing estimates by proximity. | `distance_weighted_swing_bound` | If the difference in swing from the target is bounded by a distance term plus a residual margin, the weighted estimate inherits that bound. The margin can matter even at zero distance. |
| Geographical persistence can constrain changes in relations between parties. | `profile_distance_from_correlation`, `change_in_network_relation`, `network_sign_preserved` | Within-party persistence bounds movement of normalised profiles. Their movements bound the change in each between-party correlation. |

[Forecast](../ElectoralArguments/Forecast.lean) · [Neighbourhood](../ElectoralArguments/Neighbourhood.lean) · [Geography](../ElectoralArguments/Geography.lean)

The election-night comparison in the paper tests whether the historical geography of votes improves the live forecast. Establishing that swings vary with distance, or that proximity causes voters to influence each other, requires separate evidence. [Smits 2026, section 7](https://www.researchgate.net/publication/408993287_On_the_Neighbourhood_Effect_and_the_Geographical_Origin_of_Votes_as_Predictive_Information)

## Concentration and H6

The Herfindahl–Hirschman index (HH) is the sum of squared shares on the zero-to-one scale. Its reciprocal is the effective number of parties, commonly called the Laakso–Taagepera index. We use **Laakso Index** to credit Markku Laakso's Finnish-language publication in *Politiikka* (1977), which predates the joint publication with Rein Taagepera (1979). [Smits 2021, p. 7 n. 6](https://www.researchgate.net/publication/354023573_Verkiezingen_vergeleken_-_De_uitslagen_van_de_Tweede_Kamerverkiezingen_van_2021_vergeleken_met_eerdere_verkiezingen) · [Smits 2022, eq. 7.15](https://www.researchgate.net/publication/362177287_On_the_History_and_Future_of_the_Theory_of_Social_Cleavages)

For party shares $s_i$ expressed as proportions,

$$
\mathrm{Laakso\ Index} = \frac{1}{\mathrm{HH}} = \frac{1}{\sum_i s_i^2}.
$$

The table uses seat shares for the three published H6 allocations, each of 39 seats. Lean checks both the HH and Laakso Index values as exact fractions.

| H6 allocation | Party count | HH | Laakso Index |
| --- | ---: | ---: | ---: |
| Baseline | 10 | 193/1521 ≈ 0.127 | 1521/193 ≈ 7.88 |
| Concentrated at the top | 10 | 233/1521 ≈ 0.153 | 1521/233 ≈ 6.53 |
| Five-party scenario | 5 | 359/1521 ≈ 0.236 | 1521/359 ≈ 4.24 |

The first two scenarios have the same number of parties but differ in concentration. A positive transfer of share from a smaller party to a larger one raises HH and lowers the Laakso Index. The three simulations provide limited evidence for an additional concentration effect on forecasting. Lean establishes the ordering of the allocations by concentration. The simulated errors supply evidence about forecast performance. [Smits 2026, H6 and figures 11–13](https://www.researchgate.net/publication/408993287_On_the_Neighbourhood_Effect_and_the_Geographical_Origin_of_Votes_as_Predictive_Information) · [Concentration in Lean](../ElectoralArguments/Concentration.lean)

## What a revision could clarify

Report both indices alongside the three allocations and specify whether a concentration measure uses votes or seats. This makes the fixed-party-count comparison visible. When discussing improvement during the count, distinguish the falling ceiling in the simplified model from the realised errors and their spread across reporting orders. The guarantee for the simplified forecast applies when votes remain unreported and the difference in historical shares between the two groups exceeds twice the assumed bound on their difference in mean swing. Using the guarantee on election night requires a defensible swing bound before the remaining stations report.
