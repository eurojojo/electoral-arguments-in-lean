# Loyal voters and the 2016 referendum

Smits (2018) asks what the geography of the Dutch referendum on the EU–Ukraine Association Agreement can tell us about the location of voter groups and the interpretation of campaign-area results. Table 8 compares people called to vote in different kinds of areas on the same polling day. Row 2 contains areas in which only the no campaign exceeded the recorded canvassing threshold. Row 0 is the reference group. [Smits 2018, *On Microtargeting and Loyal Voters: The Case of the Dutch 2016 Referendum*, Table 8](https://www.researchgate.net/publication/325857820_On_Microtargeting_and_Loyal_Voters_-_The_Case_of_the_Dutch_2016_Referendum)

## What Lean checks

| Claim | Lean declaration | Result |
| --- | --- | --- |
| The denominator converts turnout and ballot shares into votes per person called. | `share_of_people_called` | The number of ballots cancels when the ballot categories in both rates agree. Blank and invalid ballots are included in ballots cast. |
| The two published turnout rates follow from the counts. | `table8_turnout` | They round to 31.9 and 35.9 per cent. The difference computed before rounding is between 3.95 and 3.96 percentage points. |
| The rounded no-vote percentages constrain the address ratio. | `table8_rounding_allows_multiple_ratios`, `table8_ratio_between_six_and_seven` | The displayed 19.3 and 22.2 per cent allow more than one exact ratio. With the published totals, the ratio lies strictly between six and seven recorded addresses per excess no vote. |
| Aggregate totals can allow different individual histories. | `minimum_switches`, `switches_not_identified` | A fixed population observed twice can force a lower bound. Identical margins can also arise from a yes voter switching to no or from a different person turning out. |
| Selection and campaign effects contribute to the observed gap. | `selection_and_campaign` | A justified upper bound on the selection difference would give a lower bound on the campaign contribution. |

An excess no vote is the arithmetic difference from the count expected at the reference rate. The individual-history statements concern the same people observed twice. Applying them to a campaign would require data linking the relevant choices. [Referendum proofs](../ElectoralArguments/Referendum2018.lean)

## What a revision could clarify

The original paper explicitly treats the observed contrast as a combination of voter propensity and campaign effect. Lean shows exactly where an assumption about the untreated campaign areas would enter a causal calculation. A revision could present the area-level contrast on its own first, give the unrounded counts alongside the percentages used in Table 8, and reserve statements about conversion for evidence that distinguishes changing one's choice from turning out. Separating those mechanisms preserves the geographical finding about the observed groups.
