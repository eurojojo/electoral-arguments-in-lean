# Electoral potential in Rotterdam

About two and a half years before the 2018 municipal election, Smits asked what might happen if the PVV joined the contest. The new information was the announcement of participation. The study could use Leefbaar Rotterdam's support in the 2014 municipal election and the PVV's support in the 2015 provincial election to estimate what the two parties might draw on. Realising that potential depended on what the parties and their competitors did in the intervening years. The paper sets the factor in equation (1.1) to one for its maximum-effect scenario. [Smits 2015, *Aantrekkingskracht van PVV en Leefbaar in Rotterdam: Onderbouwing bij artikel Vers Beton*, section 4](https://www.researchgate.net/publication/324201824_Aantrekkingskracht_van_PVV_en_Leefbaar_in_Rotterdam_-_Onderbouwing_bij_artikel_Vers_Beton)

## What Lean checks

At factor one and a positive denominator, the neighbourhood estimate is $v = 2x - (x^2 + y^2)/(x+y)$, where $x$ is the Leefbaar count and $y$ the PVV count from the earlier elections. Its change from Leefbaar alone is $y(x-y)/(x+y)$. If $v$ is read as the number of distinct people in the two groups, it implies an overlap of $2y^2/(x+y)$.

| Claim | Lean declaration | Result |
| --- | --- | --- |
| The inferred overlap must fit both margins. | `implied_overlap`, `overlap_within_margins` | With a positive PVV count, it fits precisely when that count is at most the Leefbaar count. |
| The formula can give a negative estimate. | `estimate_without_leefbaar` | With zero Leefbaar support and positive PVV support, the estimate is the negative of the PVV count. That input lies outside the formula's interpretation as a count of people. |
| Scaling a non-negative pool by a factor at most one preserves an upper bound. | `potential_ceiling` | Factor one is the full-potential case under that scaling assumption. |
| The historical seat adjustment yields a scenario ceiling of 16. | `ceiling_from_rounded_figures` | Carrying forward the historical difference between 14 seats and the 12.4 proportional estimate gives 16 after rounding the joint 14.4 estimate, even allowing for rounding of both published decimals. |
| The individual bands follow under explicit conditions. | `seat_ranges` | With at least 10 and 4 seats respectively and at most 16 combined, Leefbaar can have 10–12 and the PVV 4–6. |

The paper reports 14.4 proportional seats for both parties combined. The seat calculation in Lean starts with that published figure and checks the move to 16 after carrying over Leefbaar's historical remainder-seat advantage. Reproducing 14.4 itself requires the neighbourhood inputs used to calculate it. The individual minima of 10 and 4 are further inputs to the seat ranges. [Rotterdam proofs](../ElectoralArguments/Rotterdam2015.lean)

## What happened in 2018

Leefbaar Rotterdam finished first with **11 seats**, the midpoint of the **10–12** range published more than two years earlier. The PVV won **one seat**, below its **4–6** scenario range. [Electoral Council, Rotterdam 2018](https://www.verkiezingsuitslagen.nl/verkiezingen/detail/GR20180321/671739)

The PVV's local lead candidate was announced in December 2017. Maurice Meeuwissen took over after the initial candidate was dropped. Contemporary coverage also described a competitive field with several entrants, and the final count shifted a seat from the PVV's provisional tally to DENK. The timing and the competition provide context for the gap between estimated potential and the result. Measuring the contribution of the candidate or the campaign would require evidence that isolates it. [NOS, candidate announcement](https://nos.nl/artikel/2208819-wilders-presenteert-nieuwe-lijsttrekker-rotterdam) · [Stimuleringsfonds voor de Journalistiek, Rotterdam election dossier](https://www.svdj.nl/onderzoek/dossier-rotterdam/) · [NOS, final seat count](https://nos.nl/artikel/2223960-pvv-verliest-zetel-in-rotterdam-denk-krijgt-er-vier)

## What a revision could clarify

Mark the published ranges as a scenario for electoral potential. State the two individual lower bounds and the assumptions behind the historical seat adjustment. If the formula is to represent distinct voters, specify the domain in which its inferred overlap fits both margins and how other neighbourhoods are to be handled. The encouraging Leefbaar result and the PVV shortfall together show why the scenario and its realisation deserve separate attention.
