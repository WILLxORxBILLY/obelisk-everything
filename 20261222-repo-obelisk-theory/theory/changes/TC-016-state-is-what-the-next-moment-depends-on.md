# TC-016 State is what the next moment depends on; configuration and trace are named parts

```text
id: TC-016
status: applied
from: [C-035]
touches: [CURRENT-POSITION.md S47, CURRENT-POSITION.md S32, CURRENT-POSITION.md open work, proofs/upstream/SIGNATURE.md Σ-F6 Σ-F7, CONNECTED-RESEARCH.md]
level: core
ruling: Will 1561143982019444737 "A for sure" (option A)
```

Drafted by Hermes, #obelisk-theory, session 20261016_075811_556571f8, 2026-10-17. Theory at origin/main 1d62e719.

## Context

Will, on the Claude Design simulations (session message m1167, no Discord id stored), verbatim:

> one thing i'm noticing is that there's very little sort of residual effect in the model when there is disruption the baseline just defaults back to the cone. this doesnt map cleanly to reality and it's where i think there's room for conceptual innovation. markovian spaces comes to mind

Will (m1188, no Discord id stored), verbatim:

> on the markov stuff: yes, but we have to start delineating between state and position. position has no inherent memory configuration, it is simply constrained by timespace. state is different, yes? are we talking about markov kernels here?

Will, #obelisk-theory 1561093403909820429, verbatim:

> okay i think markov and hoffman should be considered first class considerations for the theory (primary sources? idk the proper language here). the theory should also adopt "configuration" or consider adopting it as a fist class word.
>
> should state mean configuration? i think configuration is a first order determinant of state, same with trace, but it isnt exhaustive. i know those two things aren't exhaustive. idk how to make the model and theory reflect that yet

Approved text today (definition): "A state is the set of expressions present at its moment" (CURRENT-POSITION S47). Σ-F6 reads `stateAt` as "the configuration of a space at a time" (S28's word); Σ-F7: "The state space, residual space and residual volume are fixed by this set. Agents, L1 and L2 are not part of a state." With state equal to the snapshot, any dynamics on states keep no memory of earlier moments; that is one source of the reset Will observed. The governing dynamics are open work (CURRENT-POSITION, open-work list).

## Routing evidence

- Application, not premises: coral reefs stay flipped after stress returns to earlier levels (Ecology 2010, doi 10.1890/10-0378.1); gut communities regain richness but not composition after antibiotics (Anthony et al. 2022, doi 10.1016/j.celrep.2022.110649); Florence: devotion to the Friar outlasts the 1498 execution, and the Virgin's image is brought in at the 1496, 1512 and 1529 crises (Landucci, ed. Del Badia 1883, pp. 139, 178, 322, 368).
- Mathematics (conditional results from the literature): a Markov kernel acts on the state it is given; a function of a Markov process is generally not Markov (Rosenblatt 1959; Geiger and Temmel, REFERENCES 63). The causal state, histories grouped by the future they predict, is the minimal sufficient description (Shalizi and Crutchfield 2001, REFERENCES 84). Hoffman and Prakash build agents from Markov kernels on measurable spaces (REFERENCES 60).
- Already in CONNECTED-RESEARCH: "The Markov property concerns sufficiency of the specified current state. It does not mean that the system has no retained memory."

## New prediction

predicts: in windows where configuration and trace are both read, histories that agree on both but differ earlier will still differ in the next change (a nonzero remainder). If configuration plus trace absorb the whole effect of earlier history, the remainder is empty for that application. See C-035 for the test and its limits.

## Options

At most three. The first is the recommendation.

- **A.** State is defined by its role: the state at a moment is what the next moment depends on, so that given the state, earlier history adds nothing. Configuration (the expressions present at the moment, each at its position) and trace (what earlier moments leave behind) are named, readable parts of the state. The rest is a named remainder, marked unknown. The governing dynamics are a kernel on states; configurations and positions are read off the state.
- **B.** State = configuration + trace, with a list that may be extended.
- **C.** State stays = configuration; the memory goes into the kernel (history-dependent dynamics).

## Recommendation

A. It keeps A, the cone and the configuration-based geometry, makes "not exhaustive" part of the definition, and makes the remainder testable.

## Will's ruling (verbatim)

Will, #obelisk-theory 1561143982019444737, in answer to the options above:

> A for sure

## Consequences

Each needs the carrier writer; Hermes does not write the approval carriers.

1. CURRENT-POSITION S47: "state" takes the role definition of option A. Today's S47 set ("the set of expressions present at its moment") is the configuration.
2. "Configuration" becomes a first-class term with that meaning. Σ-F6 and Σ-F7 already use it; their prose moves from "state" to "configuration" ("Agents, L1 and L2 are not part of a configuration").
3. State space, residual space, residual volume and L3 stay fixed by the configuration (G21) until Will rules otherwise. Open question for Will: may the trace shape the state space (residue visible in L3), or only the next configuration?
4. Open question for Will: may the trace hold agents' reference states (G21 now says agents are not part of a state)? Option C of TC-003 (slow drift) becomes a special case if yes.
5. S32 roots: Will's words ask that Markov processes and Hoffman be "first class considerations". Proposed carrier text: add "Markov processes and kernels" and "Hoffman's conscious-agent theory" to the S32 list of theoretical roots. Ontology stays separate from the probability mathematics, as CONNECTED-RESEARCH already states.
6. Governing dynamics (open work): a kernel on states. Its form is not chosen. A is fixed by Will; neither the kernel nor the trace selects, fits or moves A.
7. Formal record (observation, not proved): `config : State → Set Expression` and `stateSpace` survive as stated if State gains parts and `config` becomes a projection. No Lean statement is known to need change; to be checked by build before any `proved` claim.

## Subsequent incorporation and clarification

The original proposal and consequences above retain their historical wording. The bounded state/reference/observation clarification was authorized by Will in the CLI source bound by S54 and applied in [TC-017](TC-017-state-reference-observation-clarification.md). The live signature is `theory/formalization/SIGNATURE.md`; `theory/proofs/upstream/` remains frozen evidence. Predictive sufficiency does not impose minimality; a current-position reset or Markov property alone does not force return to a baseline. Configuration-based geometry remains selected at the existing scope; no trace mechanism, target-update law or trace-sensitive geometry is adopted.

## Application (2026-10-19)

Applied to the carriers in Hermes CLI session 20261019_093033_7f655f on Will's "yes, 1" (same session): CURRENT-POSITION line 31 (state as what the next moment depends on; configuration and trace as named, non-exhaustive parts), line 227 (S32 roots: "Markov processes and kernels, Hoffman's conscious-agent theory"), SIGNATURE Σ-F7 (configuration projection). Consequence 3 is answered by TC-018 (trace enters the transition law only; Will, thread 1561797946716979323, message 1561820486030065664). Consequence 4 (reference states in the trace) stays open per TC-018. Consequence 7: Lean alignment exists only as drafts in `formalization/draft/`, outside the preserved project. Not committed.
