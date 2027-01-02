# C-035 Markov on state, not on configuration

```text
id: C-035
status: open
aliases: [residue-after-disruption]
claim-map: []
lean: []
assumptions: [TC-016 option A (Will 1561143982019444737); a kernel on states; configuration is a function of state]
```

Filed by Hermes, #obelisk-theory, session 20261016_075811_556571f8, 2026-10-17, from TC-016.

## Statement

Conjecture. Let the governing dynamics be a Markov kernel K on states (TC-016 option A: the state is what the next moment depends on), and let config read the configuration off the state. Then:

1. (Conditional result from the literature, not proved here.) The configuration process is in general not Markov. For a finite chain, strong lumpability with respect to config is the condition for a common aggregate Markov law for every initial distribution; a particular initial distribution can admit a weaker result (Rosenblatt 1959; Geiger and Temmel, REFERENCES 63).
2. (Conjecture.) In applications where disruption leaves residue, it is not: two windows with the same configuration but different histories differ in their next change. Residue appears in positions without positions storing it.
3. (Conjecture.) Adding the trace removes part of that difference. What history still predicts, given configuration and trace, measures the unnamed remainder of the state.

predicts: in Florence 1490–1530, windows after the 1498 execution and the 1512 Medici return will not be predicted by their configuration alone as well as by configuration plus history; adding a trace narrows but does not close the gap.

## Why it matters for tests

It identifies information a configuration-only dynamics may omit; a Markov property alone does not cause relaxation to a reference or explain the reset. The chosen transition law determines that behavior. It says where memory may live without touching the cone. The test is a Markov-order test on readable windows: compare prediction of the next configuration from (configuration), (configuration, trace) and (configuration, trace, earlier history).

Limits (CONNECTED-RESEARCH): a failed Markov test does not uniquely diagnose retained memory. Omitted state, changing laws, observation error and temporal resolution remain alternative explanations. A forecast is not an observed L3 endpoint; Unsigned windows stay Unsigned.

## Proof status and limits

The general result in part 1 is not formalized here. The later [StateProbability draft](../formalization/draft/StateProbability.lean) proves bounded process-level preservation and loss examples: the four-cycle example specifies its uniform initial law, proves the observed law is its configuration pushforward, and proves no configuration-only Markov kernel fits that observed law. This does not prove all projections lose the Markov property or establish parts 2 and 3, which remain empirical and application-bound; the lab registers any hypothesis. Trace contents and target-update laws remain application/open choices. The bounded clarification in TC-017 preserves configuration-based geometry and distinguishes a target's role from its historical provenance; a target outside a chosen trace component can still be inside the full state. History-dependent response does not identify target change or a particular trace mechanism. A is fixed by Will; no kernel selects, fits or moves it.
