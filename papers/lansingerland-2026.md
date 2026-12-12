# Geographic information on election night

Six polling stations had reported in Lansingerland. At that point the ordinary running total was closer to the final result than the forecast that used past elections. After twelve stations the order was reversed, and the geographical forecast was still closer at sixteen. The forecast used earlier results from 2018 and 2022 to estimate what each station might report. A return from a stronghold could therefore be read in light of what had been expected there. [Smits 2026, *On the Neighbourhood Effect and the Geographical Origin of Votes as Predictive Information: Election-Night Forecasting with Non-Representative Polling Station Results*, Table 2](https://www.researchgate.net/publication/408993287_On_the_Neighbourhood_Effect_and_the_Geographical_Origin_of_Votes_as_Predictive_Information)

That sequence is one path through the count. The paper keeps the same results and changes the order to see how much the forecasts spread at the same stage. It then builds a model municipality with 100 stations, where geographical stability, the distribution of support across parties, and municipality-wide shifts can be varied. The published comparisons use Jensen–Shannon distance, total variation distance and maximum decimal-seat error. [Smits 2026, sections 7–8](https://www.researchgate.net/publication/408993287_On_the_Neighbourhood_Effect_and_the_Geographical_Origin_of_Votes_as_Predictive_Information)

## What the proof adds

Suppose the first stations are historically strong for a party. The running total can start high simply because of where those stations are. If the party has lost ground in precisely those strongholds, that loss can make the running total surprisingly close to the final result. Correcting for geography can pull those two contributions apart and leave a larger error.

Lean pins down the comparison for one party with fixed vote weights. Let $B$ be the gap in historical shares between reported and unreported stations, and $S$ the gap in their mean swings, in the same order. With vote weight $q>0$ still to report, the signed errors of the running total and of the simplified geographical forecast are $q(B+S)$ and $qS$. **The geographical forecast is closer exactly when $B(B+2S)>0$.** When both gaps point in the same direction and $B$ is non-zero, the correction helps. If they point in opposite directions, a swing gap larger than half the historical gap favours the running total, with a tie at exactly half. The amount still to count scales both errors. Which stations remain can change which forecast is closer. [Exact comparison in Lean](../ElectoralArguments/Forecast.lean)

There is a consequence for the logical mechanism. A positive slope can preserve the order of every stronghold, with $R^2=1$, and still make the geographical correction the worse forecast. If current shares follow a common straight line in historical shares, the dividing line in this model is a **slope of one half**, provided the two groups have different historical means. A flatter positive slope preserves the map but leaves too much of the old contrast in the forecast. With three equally weighted stations going from historical shares of 20, 40 and 60 per cent to 35, 40 and 45 per cent, the slope is one quarter. If they report in that order, the forecast updates from 55 to 47.5 to 40 per cent. [Slope and forecast example in Lean](../ElectoralArguments/Forecast.lean) · [Rank preservation in Lean](../ElectoralArguments/Geography.lean)

The paper also compares the 2026 Rotterdam results with the 2022 returns mapped onto the same 327 polling locations. Leefbaar Rotterdam's Spearman rank correlation is 0.946 and the SP's is 0.395. The ordering of local support persisted much more strongly for some parties than for others. Those figures measure rank stability across elections. The election-night forecast comparison is based on the Lansingerland returns. [Smits 2026, Table 12](https://www.researchgate.net/publication/408993287_On_the_Neighbourhood_Effect_and_the_Geographical_Origin_of_Votes_as_Predictive_Information)

The algebra also shows where an election-night check can help. The historical gap is available once the reporting stations are known. The swing gap involves results still to arrive. An independently justified bound $D$ on its size gives a sufficient rule: a historical gap greater than $2D$ guarantees improvement. With a fixed $D$, the absolute error of the geographical forecast is bounded by $qD$. This is a falling ceiling on the simplified forecast's error, even though its actual error can rise from one step to the next. With changing projections of station turnout, the more general decomposition identifies a separate error from the station weights. Explaining the change between six and twelve stations in the actual count would require evaluating these terms for the forecasts at those stages. [Error bounds and decomposition in Lean](../ElectoralArguments/Forecast.lean)

The paper tests whether the historical geography of votes helps on election night. A separate Lean result concerns an estimator that weights stations by distance. Its bound requires an assumption about how much station swings can differ at each distance and leaves room for differences even at the same location. Evidence for that assumption, or for a causal effect of neighbours on one another, is a further empirical question. [Smits 2026, section 7](https://www.researchgate.net/publication/408993287_On_the_Neighbourhood_Effect_and_the_Geographical_Origin_of_Votes_as_Predictive_Information) · [Distance bound in Lean](../ElectoralArguments/Neighbourhood.lean)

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

## Proof assumptions and axioms

The forecast, geography, distance-weighting and concentration proofs use only the standard Lean axioms `propext`, `Classical.choice` and `Quot.sound`, including dependencies from the library. They introduce no additional axioms about voting or forecasting. [Axiom checks](../Verify.lean)

The exact comparison between the two forecasts assumes fixed vote weights and a common-swing correction. The slope of one half is the dividing line under a common affine fit with different historical means for the reported and unreported stations. The distance-bound result takes a relationship between swing differences and distance as a premise. The forecasts' performance in Lansingerland comes from the paper's comparison with the actual results. [Forecast proof](../ElectoralArguments/Forecast.lean) · [Smits 2026, section 7](https://www.researchgate.net/publication/408993287_On_the_Neighbourhood_Effect_and_the_Geographical_Origin_of_Votes_as_Predictive_Information)

## What a revision could clarify

Report both indices alongside the three allocations and specify whether a concentration measure uses votes or seats. This makes the fixed-party-count comparison visible. Report the fitted slope alongside the geographical fit. A high correlation can coexist with a much flatter pattern, and the slope changes what a common-swing correction buys. A forecast evaluated over different reporting orders can then show how often the historical gap and swing gap reinforce one another or offset one another.
