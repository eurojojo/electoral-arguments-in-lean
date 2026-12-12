# Loyal voters and the 2016 referendum

Smits (2018) asks what the geography of the Dutch referendum on the EU–Ukraine Association Agreement can tell us about the location of voter groups and the interpretation of campaign-area results. Table 8 compares people called to vote in different kinds of areas on the same polling day. Row 2 contains areas in which only the no campaign exceeded the 15 per cent canvassing threshold. Row 0 contains the reference areas, where no campaign exceeded that threshold. [Smits 2018, *On Microtargeting and Loyal Voters: The Case of the Dutch 2016 Referendum*, Table 8](https://www.researchgate.net/publication/325857820_On_Microtargeting_and_Loyal_Voters_-_The_Case_of_the_Dutch_2016_Referendum)

## The reported comparison

The no vote was 22.2 per cent of people called to vote in row 2 and 19.3 per cent in row 0, a difference of 2.9 percentage points using the displayed rates. Table 8 reports one excess no vote per 6.7 addresses recorded as reached, against a benchmark of one per 15.

The comparison applies the reference group's no-vote rate to the number of people called to vote in row 2. Subtracting that expected count from the observed no count gives the number of excess no votes. The ratio divides the 21,799 recorded addresses by that difference. [Smits 2018, Table 8 and pp. 23–24](https://www.researchgate.net/publication/325857820_On_Microtargeting_and_Loyal_Voters_-_The_Case_of_the_Dutch_2016_Referendum)

## What Lean checks

| Claim | Lean declaration | Result |
| --- | --- | --- |
| The denominator converts turnout and ballot shares into votes per person called. | `share_of_people_called` | The number of ballots cancels when the ballot categories in both rates agree. Blank and invalid ballots are included in ballots cast. |
| The two published turnout rates follow from the counts. | `table8_turnout` | They round to 31.9 and 35.9 per cent. The difference computed before rounding is between 3.95 and 3.96 percentage points. |
| The rounded no-vote percentages constrain the address ratio. | `table8_rounding_allows_multiple_ratios`, `table8_ratio_between_six_and_seven` | The displayed rates allow several ratios. With the published totals, every compatible ratio lies strictly between six and seven recorded addresses per excess no vote, below the benchmark of 15. Recovering the reported 6.7 requires the unrounded no-vote counts. |
| Aggregate totals can allow different individual histories. | `minimum_switches`, `switches_not_identified` | A fixed population observed twice can force a lower bound. Identical margins can also arise from a yes voter switching to no or from a different person turning out. |
| The observed gap can be written as a campaign contribution plus a selection difference. | `selection_and_campaign` | A justified upper bound on the selection difference would give a lower bound on the campaign contribution. The two components are unknown from the comparison. |

The two rows describe different sets of areas on the same polling day. The individual-history statements concern the same people observed twice. Measuring conversion in the campaign would require evidence about individual choices. [Referendum proofs](../ElectoralArguments/Referendum2018.lean)

## What a revision could clarify

The original paper explicitly treats the observed contrast as a combination of voter propensity and campaign effect. Lean shows exactly where an assumption about the untreated campaign areas would enter a causal calculation. A revision could present the area-level contrast on its own first, give the unrounded counts alongside the percentages used in Table 8, and reserve statements about conversion for evidence that distinguishes changing one's choice from turning out. Separating those mechanisms preserves the geographical finding about the observed groups.
