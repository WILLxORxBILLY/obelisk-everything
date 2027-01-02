# TC-018 Trace power: the transition law only

```text
id: TC-018
status: ruled
from: [TC-016, TC-017, C-035]
touches: [CURRENT-POSITION.md §12, formalization/TRACE.md, formalization/SIGNATURE.md, changes/README.md]
level: core
ruling: Will, Discord #hermes thread 1561797946716979323 message 1561820486030065664 ("1"), selecting Bundle 1 presented in message 1561800193647706225 (reply to 1561799954824044675)
```

## Context

TC-016 adopted a predictive state whose named parts are configuration and trace. It left one open follow-up that gates the rest of the revision: whether the trace acts only on the governing transition law, or also on the geometric measurement functional `g`, so that L3 at fixed endpoints depends on the trace.

The distinction matters because four geometric objects had been conflated in earlier discussion: the predictive-state carrier Σ, the reachable configurations C, the drawn envelope `R(θ,h)`, and the measurement `g = ∫∫ ½(R² − c²) dθ dh`. A trace in the transition law acts on Σ → C and changes which endpoints are reached. A trace in the measurement acts on `R` and `g` at a fixed configuration, which would require the record to capture the trace and would reopen the drawing rule.

The envelope assault (12 sessions, `~/.hermes/research-runs/obelisk-envelope-assault-20261019-r2/`) independently found memory to be a transition state "outside the cone and outside `g`", and recommended the hard-max shadow as the only source of `g` and L3. That was a proposal; TC-018 is the ruling on the trace-power question the proposal left open.

## Options

1. Trace in the transition law only. `g` stays configuration-only, L3 read from two configurations, State Law untouched; residue surfaces as prediction error and in the next configuration. (recommended)
2. Trace also in the measurement. Residue directly visible in L3, at the cost of a State Law change and a reopened drawing rule.
3. Reference states outside the state entirely. Leanest, but leaves plasticity and "ought as setpoint" unconnected to the trace.

## Will's ruling (verbatim)

Message 1561820486030065664 in thread 1561797946716979323: `1`.

The numeral selects the first presented option. The option text it selected, as delivered immediately before it:

> **Bundle 1 (my recommendation)** — trace in the kernel only. `g` stays configuration-only, L3 read from two configurations, State Law untouched, residue surfaces as prediction error and in the *next* configuration. Preserves G21, the envelope result, and your dark-matter framing (latent, inferred, not read).

Options 2 and 3 were not chosen.

## Consequences

- **Trace power.** The trace enters the governing transition law only. No trace-sensitive drawing rule is adopted. The current viewer and record use the hard-max shadow; this ruling neither changes that nor selects it as the universal drawing rule, which remains open (§12; S45). The envelope architecture is a separate proposal awaiting a separate ruling.
- **Measurement.** At fixed endpoints, `g` and L3 are functions of configuration alone, so two systems with the same endpoint configurations have the same L3 under a common measurement functional and a common normalization. L3 is one component of a reading: a full reading also carries the supplied L2, and a verdict also carries the State Law's conditions on A, L1 and the presence of evidence. The trace enters none of them, the State Law's two-endpoint form is unchanged, and the record need not capture the trace to yield a verdict.
- **Indirect dependence.** The trace can lead two systems to different endpoints, and through those endpoints to different readings over a window. It never changes a reading computed from a fixed pair of endpoints while the measurement functional, the normalization, the supplied L2 and the State Law's conditions on A, L1 and evidence are held fixed. Holding only the measurement and the normalization fixed is not enough to fix a reading: L2 is supplied and the verdict depends on the State Law's conditions.
- **Residue.** Choosing where the trace acts does not show that an unexplained change identifies it, nor that every difference in it changes the next configuration. Detectability is the application's inference problem, under declared evidence and measurement assumptions, and its test is C-035. It is not a consequence of this ruling.
- **Latency does not mean unmeasurable.** Per TC-017, a latent component may be indirectly estimated under declared measurement assumptions; the ruling selects where the trace acts, not whether it can be estimated.
- **Empirical content.** C-035 remains the falsifiable test and is unchanged: predict the next configuration from configuration alone, then from configuration plus trace, then with earlier history. Where residue matters the trace should improve prediction; that is the conjecture's content, not a result of this ruling.

## Explicitly not ruled by TC-018

- Consequence 4: whether the trace holds agents' reference states (the plastic-setpoint link). Open.
- The response law and any elasticity parameter. Open; application work until ruled.
- Multiscale aggregation, and whether the trace is per-level. Open.
- The envelope architecture, the deletion certificate in the viewer, and the P1 protocol on church/Florence records. Separate proposals awaiting separate rulings.
- The cell / faction / graded-agent / milieu vocabulary, and charge as a latent catalyst. Separate.
- Any coefficient, normalization, kernel form or mechanism.

## Verification boundary

Live prose carriers only. `proofs/upstream/` and `current-source/` remain frozen; no preserved Lean declaration changed. A Lean build continues to verify its existing encoded statements, not this ruling.

The Lean consequence is deliberately not taken here. The formal project still identifies the state with the configuration (`Configurations.config : M → Set Expression` in `Obelisk/Core.lean`), and `Dynamics (M St) := (M → St) → Prop` is declared and never instantiated. Aligning the encoding with TC-016/TC-018 — a state type with a `config` projection, a declared but opaque kernel, and trace left uninterpreted — is a separate reviewable change, not part of this ruling's application. That change now exists as two drafts outside the preserved project, described in `formalization/LEAN.md` §4: `StateKernel.lean`, a relational scaffold (`St → Set St`) with no probability structure, and `StateProbability.lean`, a bounded bridge with a measurable state type, a genuine kernel, and a Markov property stated as a hypothesis about a process law rather than derived from the kernel. The second connects its measurement to the existing State Law through `WindowData.L3`. Neither formalizes predictive sufficiency as a theorem about any real system, and neither is a correction to the preserved encoding: they are bridge proposals.
