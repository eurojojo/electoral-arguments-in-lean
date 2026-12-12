# Electoral Arguments in Lean

A party can lose votes and still be strongest in the same neighbourhoods. That observation starts Joost Smits's research into electoral geography. A map shows where a party draws support. A regression asks whether that pattern persists across elections. Ordering polling stations by one party's support and reading other parties along the same ordering reveals shared and opposing strongholds. The logical mechanism brings those relationships into a force-directed network. [Smits 2022, section VI and figure 7](https://www.researchgate.net/publication/362177287_On_the_History_and_Future_of_the_Theory_of_Social_Cleavages)

## Why Lean?

Lean is a language for stating and proving mathematical claims. Its kernel checks that a formal proof establishes the exact statement written in Lean. In electoral research, this lets us make a step in the reasoning inspectable. For instance, we can ask exactly when a simplified geographical forecast is closer to the result than the running total. [Lean Language Reference](https://lean-lang.org/doc/reference/latest/)

The force of a proof comes from its statement and its premises. A kernel check can establish a calculation from stated inputs or a conclusion from a model assumption. Whether the statement captures the paper's argument, the inputs match the recorded votes, or the assumption holds in an election calls for separate scrutiny. [Validating a Lean proof](https://lean-lang.org/doc/reference/latest/ValidatingProofs/)

### Recent examples in mathematics

On 20 November 2026, Levent Alpöge announced a proof of the Riemann hypothesis developed with Claude and published it in Lean. The Lean FRO and Mathlib Initiative verified that the theorem proved was the independently specified statement already in Mathlib. Several independently implemented checkers accepted the exported proof, and an axiom audit found only Lean's three standard axioms. The verification could be reproduced while mathematicians worked on explaining the argument. As of 12 December 2026, the Clay Mathematics Institute still listed the prize problem as active. [Alpöge's announcement](https://alpo.ge/remark.pdf) · [Lean FRO and Mathlib verification](https://leanprover-community.github.io/blog/posts/riemann-hypothesis/) · [Independent checks at MIT](https://math.mit.edu/~drew/grh/) · [Clay Mathematics Institute](https://www.claymath.org/millennium/riemann-hypothesis/)

In September 2026, OpenAI also published a Lean formalisation alongside its result on finite-time blow-up for the Navier–Stokes equations with a smooth external force. The formal statement gives readers a precise account of the conditions on the fluid and the force under which the result is claimed. [Navier–Stokes announcement and formal proof](https://openai.com/index/navier-stokes-solution/)

Lean can also help assemble a formal account of a known theorem. The 2026 formalisation of Fermat's Last Theorem broke the argument into intermediate results. These could be checked individually and reused as the proof grew. A final comparison confirmed that the assembled proof matched Mathlib's statement of Fermat's theorem. The argument follows a published exposition of Wiles's proof. [Formalising Fermat's Last Theorem](https://www.anthropic.com/research/formalizing-fermats-last-theorem)

## From maps to electoral patterns

The level of comparison matters. A within-party analysis tracks one party's geography over time. A between-party comparison asks which parties are strong in the same places. A within-case reporting-order experiment holds the electorate and its result fixed and changes which stations report first. These comparisons help explain how a neighbourhood effect can matter for forecasting even when individual choices remain unknown. [Smits 2022, section VI](https://www.researchgate.net/publication/362177287_On_the_History_and_Future_of_the_Theory_of_Social_Cleavages) · [Smits 2026, sections 7–8](https://www.researchgate.net/publication/408993287_On_the_Neighbourhood_Effect_and_the_Geographical_Origin_of_Votes_as_Predictive_Information)

This is also a question about frozen cleavages. Which patterns can persist as voters change their choices and parties compete for support? Smits (2022, section VII) treats an election as a snapshot of a dynamic system and uses the Lorenz attractor to explore how persistent structure could coexist with irregular trajectories. The Lean model states a return rule explicitly and shows why a trajectory observed at its reference point tells us little about what would happen after a disturbance. [Smits 2022, section VII](https://www.researchgate.net/publication/362177287_On_the_History_and_Future_of_the_Theory_of_Social_Cleavages) · [Dynamics in Lean](ElectoralArguments/Dynamics.lean)

In the *game of elections*, electoral rules turn votes into seats. The Herfindahl–Hirschman index measures how concentrated either distribution is. Squaring the shares gives large parties more influence on the index. The reciprocal is the **Laakso Index**, which gives the effective number of equal-sized parties. The 2026 paper varies concentration while retaining ten party labels, then considers a five-party allocation. Lean calculates both indices for all three published scenarios. [Naming and formula](papers/lansingerland-2026.md#concentration-and-h6) · [Smits 2017](https://www.researchgate.net/publication/324007893_On_the_fragmentation_constant_and_the_influence_of_electoral_system_and_socio-political_factors_-_The_case_of_local_and_regional_elections_in_the_Netherlands_and_Belgium) · [Smits 2026, H6](https://www.researchgate.net/publication/408993287_On_the_Neighbourhood_Effect_and_the_Geographical_Origin_of_Votes_as_Predictive_Information)

## The papers and their claims

Two of the papers start by asking what an observed count should be compared with. On election night in Lansingerland the comparison is with what those particular stations usually deliver. In the referendum it is with the no-vote rate in the reference areas, applied to the number of people called to vote in the canvassed areas. The remaining Lansingerland votes eventually arrive and let us check the forecast. At the referendum we observe the canvassed areas once, under the conditions that actually prevailed. To assess a campaign effect we still need an expectation for those areas without the campaign.

- **Lansingerland, 2026.** The ordinary count was closer after six stations. The historical-geography forecast was closer after twelve and sixteen. The proof gives the exact condition under which a common swing improves the simplified forecast and explains how an unchanged ordering of strongholds can still lead to overcorrection. [Election night](papers/lansingerland-2026.md#what-the-proof-adds)
- **The EU–Ukraine referendum, 2018 paper.** The aggregate comparison gives 6.7 recorded addresses per excess no vote against a benchmark of 15. The proof asks how much of the difference could be due to the choice of areas while that benchmark would still be cleared. [The referendum](papers/referendum-2018.md#what-the-proof-adds)
- **Rotterdam, 2015.** The question was what two parties could draw on together if they appeared on the same municipal ballot. The proof locates the peak of that potential in the formula and shows when an interpretation in terms of overlapping voters becomes untenable. Leefbaar's eventual 11 seats fell within its range, while the PVV's one seat fell below its range. [Electoral potential in Rotterdam](papers/rotterdam-2015.md#what-the-proof-adds)

For Smits's wider work, see his [research and publications](https://www.joostsmits.nl/academia/research.html).

## Verify the proofs

Run these commands from the repository root with the Lean and Mathlib versions pinned in `lean-toolchain` and `lake-manifest.json`.

```sh
lake --fail-level=warning build
lake env lean -DwarningAsError=true -t 0 Verify.lean
```

[Verify.lean](Verify.lean) uses `#print axioms` to check the axiom dependencies of each theorem, including dependencies inherited from the lemmas it uses. The reports for this repository list only Lean's standard axioms or no axioms. The standard axioms appearing here are `propext` for identifying logically equivalent propositions, `Classical.choice` for choosing an element whose existence has been established and `Quot.sound` for equating related representatives in a quotient. The report also exposes admitted proofs through `sorryAx`. None of the checked theorems reports it. [Lean on axioms and computation](https://lean-lang.org/theorem_proving_in_lean4/Axioms-and-Computation/) · [Validating a Lean proof](https://lean-lang.org/doc/reference/latest/ValidatingProofs/)

The paper notes give the dependencies of the proofs as written and the empirical or modelling premises that still need to be justified. A theorem can have explicit hypotheses even when its axiom report is empty. [Lansingerland](papers/lansingerland-2026.md#proof-assumptions-and-axioms) · [Referendum](papers/referendum-2018.md#proof-assumptions-and-axioms) · [Rotterdam](papers/rotterdam-2015.md#proof-assumptions-and-axioms)
