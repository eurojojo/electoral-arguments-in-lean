# Loyal voters and the 2016 referendum

In the areas where only the no campaign passed the canvassing threshold, 22.2 per cent of the people called to vote voted no. In the reference areas the figure was 19.3 per cent. Those are votes per person called, so staying at home can affect the comparison. The groups are rows 2 and 0 of Table 8 in the study of the Dutch referendum on the EU–Ukraine Association Agreement. The table uses a 15 per cent canvassing threshold. [Smits 2018, *On Microtargeting and Loyal Voters: The Case of the Dutch 2016 Referendum*, Table 8](https://www.researchgate.net/publication/325857820_On_Microtargeting_and_Loyal_Voters_-_The_Case_of_the_Dutch_2016_Referendum)

What does that difference buy? Apply the reference no-vote rate to the number of people called to vote in row 2. The observed no count exceeds that expectation. Dividing the 21,799 addresses recorded as reached by the excess gives the paper's figure of **one excess no vote per 6.7 addresses**, against a benchmark of one per 15. [Smits 2018, pp. 23–24](https://www.researchgate.net/publication/325857820_On_Microtargeting_and_Loyal_Voters_-_The_Case_of_the_Dutch_2016_Referendum)

## What the proof adds

The published percentages are rounded. Lean checks that the two reported turnout rates follow from the published ballot and population counts. For the no vote, more than one pair of underlying counts fits the printed rates. Every compatible pair gives a ratio strictly between six and seven recorded addresses per excess no vote. The comparison with 15 survives the rounding. Reproducing the precise published ratio requires the unrounded no-vote counts. [Table 8 checks in Lean](../ElectoralArguments/Referendum2018.lean)

But how different could the groups have been to begin with? Suppose the canvassed areas would have had a higher no-vote rate anyway. The useful question is how much higher that rate could have been while the comparison still cleared the benchmark. The published percentages imply an observed gap of more than 2.8 percentage points. At one vote per 15 addresses, the benchmark corresponds to about 1.27 percentage points of the people called to vote in the canvassed group. **If the no-vote rate in that group without canvassing would have been at most 1.5 percentage points above the reference rate, the remaining difference still clears the benchmark.** The proof uses the published counts and rounding bounds. The table supplies no direct observation of the same area's no-vote rate without canvassing, so the 1.5-point premise would need independent support. [Selection bound in Lean](../ElectoralArguments/Referendum2018.lean)

Were they the same voters?

Even a positive campaign effect on the no vote can come from different histories. One person could switch from yes to no, or they could stay home while somebody who would have stayed home votes no. Lean constructs both histories with identical totals for yes, no, blank, invalid and abstention. The distinction matters for voter loyalty. An area comparison can tell us where the campaign and a higher no-vote rate occurred together. An account of who changed their choice requires evidence about individual choices. [Individual histories in Lean](../ElectoralArguments/Referendum2018.lean)

## Proof assumptions and axioms

The finite checks of the turnout figures and of the two alternative ratios in Table 8 have empty axiom reports. The turnout identity, the two statements about individual histories and the conditional 1.5-point bound use `propext` and `Quot.sound`. The general six-to-seven address bound and the decomposition of the gap into selection and a campaign effect also depend on `Classical.choice`. The proofs introduce no additional axioms about voter behaviour. [Axiom checks](../Verify.lean)

The benchmark theorem assumes that without the campaign, the no-vote rate in the canvassed areas would have been at most 1.5 percentage points above the reference rate. Judging whether that hypothesis is plausible calls for evidence beyond the observed Table 8 comparison. [Referendum proofs](../ElectoralArguments/Referendum2018.lean)

## What a revision could clarify

Give the unrounded no-vote counts beside the displayed rates. State how large a difference in the two groups' voting propensities would alter the benchmark comparison. That keeps the original geographic observation visible and gives a later study a specific assumption to investigate.
