# Reconciliation: geometry, predictive state and applications

**Editorial integration, 2026-10-20. Not a new approval carrier or whole-theory ratification.**

**Status note — 2026-10-21:** the statements below that the standalone finite sandwich
is not yet declared or remains a research interface are historical. The supplied
[FiniteSandwich.lean](proofs/lean/Obelisk/FiniteSandwich.lean) now contains the finite-set
bound and both sandwich declarations; see the [registered assumptions and limits](proofs/CLAIM-MAP.md#finite-sandwich).
This corrects delivery status only, adds no theory approval, and is not a fresh Lean build.

Will authorized this reconciliation in [#hermes 1562095663074779287](https://discord.com/channels/1544765860248555600/1544765940355567696/1562095663074779287), following the context/dependency pass. The task is to make the record agree with the work actually delivered, not to adopt open proposals, launch new research, or replace preserved evidence. The latest approval governing each claim remains authoritative. [CURRENT-POSITION](CURRENT-POSITION.md), [RULES](formalization/RULES.md), [APPROVALS](APPROVALS.jsonl) and the generated [claims register](CLAIMS.jsonl) retain their distinct roles.

## 1. One model, different dependencies

A is fixed within an invocation. The cone and selected primitive pairs remain the reference framework. A reference configuration is an agent's target pattern, not A; a time-averaged envelope is a statistical baseline, not automatically either of those references.

The full state is predictively sufficient without being required to be minimal. Configuration and trace are named projections, not an exhaustive decomposition. Configuration is the present expression arrangement. A predictive-state carrier, a set of dynamically reachable configurations and the geometric region enclosing a configuration are different objects.

```text
full state --configuration projection--> current expressions
   |                                       |             |
   |                                       |             +--> pairing / dual interior --> interior share
   |                                       +--> declared drawing --> exterior gap
   |                                                                   |
   +--> transition law --> next state --> next configuration             |
                                                                       v
                                          endpoint gaps + normalization --> L3
                                          fixed A, L1, supplied L2, evidence --> verdict / V
```

Trace acts through the transition law. It can change the endpoints eventually observed; it does not directly alter the official fixed-configuration measurement. A common pair of endpoint configurations gives common L3 only with common measurement and normalization. Equality of the complete reading also requires the same supplied L2 and State Law conditions. Interior share remains a separate diagnostic, not L3, V or compatibility.

These distinctions connect TC-016, TC-017 and TC-018 without imposing a universal kernel, target-update law, drawing rule, normalization or measurement method. Observation and estimation remain distinct from the underlying state. Latent does not mean unmeasurable, and a forecast is not an observed endpoint.

## 2. The geometric chain and what can be recovered

The proof-module import chain is `Geometry/StateLaw → Residual → Interior → CircleSegment → Lipschitz → RelDeparture`. Aperture branches from Lipschitz; Arrangement, DiminishingReturns, RelDepartureRecovery and Boundary import RelDeparture. Exact hypotheses and declarations are in the [claim map](proofs/CLAIM-MAP.md).

CircleSegment computes the actual interior share of a singleton below height 1 with positive departure. Lipschitz supplies the canonical share F, its zero-departure value, and the sharp forward sensitivity bound. RelDeparture connects an admissible singleton at any height below 1, including zero departure, to F(d/(1−h)). This is a geometric reduction, not an empirical estimator.

Recovery is limited. The strict-monotonicity result recovers relative departure from a singleton share; known equal heights then recover equal absolute departures. It neither recovers direction nor assigns height from evidence. Arrangement demonstrates why singleton shares do not determine a pair's joint share. DiminishingReturns supplies monotonicity, submodularity and marginal bounds; the finite sandwich is described as a corollary, not a separately declared theorem. Configuration-wide relative-departure stability is still not delivered by these modules.

Boundary adds two separate results: a height-1 expression with positive departure has share 1/2, and F tends to 1/2 as relative departure tends to infinity. Its conjunction theorem does not prove continuity through A. A height-1 off-axis point is not the reserved apex; since 2026-10-22 it is also not an occupant of A's space (TC-020, W-020: "sliding straight out would constitute another A altogether"), so Boundary's height-1 results describe non-occupant points and no cell claim rests on them. The below-top quotient formula cannot simply be instantiated at height 1; Lean's total division makes that expression F(0), not the top-height share. Recovery below the top therefore must not be advertised as recovery at the top. The archived G4 top-pair result remains outside this integration.

Aperture establishes self-duality exactly at slope 1 for the positive-slope round cones under the given Euclidean pairing. Its other results establish a radius-scaled image equality and an algebraic circle-segment formula identity. They do not compute a new cone's interior measure or prove self-duality under a rescaled pairing. This correction narrows the descriptions, not the valid theorem statements or proofs. The mathematical self-duality result also does not by itself settle the empirical meaning of the angles.

Proof, integration and adoption remain separate. W-015 records the original instruction to acknowledge CircleSegment/Lipschitz as proved while leaving adoption unruled. The current reconciliation carries that correction into RULES E4; the old carrier row is retired, not overwritten. The circle-segment proof row now carries its own theorem statement as unapproved, rather than inheriting an approved historical statement saying it was unproved. Boundary is registered by the added-files route with the same adoption boundary. The preserved root import and historical proof manifest are unchanged.

## 3. Predictive state and the probability bridge

StateKernel is a relational scaffold over an abstract state type with configuration and trace projections. StateProbability adds measurable projections, a probability kernel and a process-level Markov condition. Its `SufficientProcess` bundle requires that condition; declaring a kernel does not prove it.

The finite examples now have specified process laws. One example preserves Markov behavior under its projection. In the four-cycle example, the hidden law has the stated uniform initial marginal, is Markov, and pushes forward to the observed configuration law; no configuration-only Markov kernel satisfies the stated property for that observed law. This is stronger than merely showing non-lumpability, but narrower than proving that every configuration projection loses the property.

C-035's empirical questions remain: does trace improve prediction beyond configuration, and does earlier history still improve prediction after the selected trace is supplied? A failed test does not uniquely identify memory; omitted state, changing laws, observation error and temporal resolution remain alternatives. The Markov property alone neither causes relaxation to a reference nor explains the reset seen in an earlier demonstration.

## 4. What the control and nested drafts add—and do not add

The five files in [formalization/draft](formalization/draft/) are separately elaborated drafts. None imports another draft. Compilation is not evidence of a typed composition that the source does not contain.

**Controller.** The sensor, observation-to-action map and effector family factor a supplied closed-loop kernel. Identical observations give identical control parameters. Identical next-state measures follow only under the explicit state-independent-effector hypothesis. The contrapositive does not establish a general integral/adaptive-controller separation. The structure does not supply `IsMarkovKernel`, a probability path law or a bridge to `SufficientProcess`; its arbitrary distance is not the exterior-gap measurement. The toy regulation result and one-step predicate are not multi-step recovery or a universal control law.

**L2.lean.** The filename and namespace are retained for provenance, but the content is a candidate finite-unit/region state architecture, not the theory's supplied scalar L2. Its product coordinates, couplings, tolerances and invariant are application data. Reference discrepancy is not proved to be radial departure from A's cone. Reusing d/(1−h) supplies neither a `Place` map nor the below-top geometric domain. Its normalized unit/region diagnostics are not `WindowData.L3` or State Law verdicts.

**Nested.** The general schema assumes the aggregation bound and tolerance compatibility needed for its conclusion. The weighted-sum specialization proves a finite inequality under nonnegative weights, total weight at most 1 and a common nonnegative tolerance. The expansive/gain-two examples show failure when the corresponding bound is dropped. This is not a network ISS theorem, a general necessity theorem, a recursive recovery law or an agency criterion. No cone-specialization bridge is implemented by the module. The literature map identifies possible antecedents; it does not establish those bridges or originality.

Generator.lean and Axes.lean were proposed in the discussion but are not delivered modules in this edition. Their absence is recorded, not silently converted into a new research order.

## 5. Application dynamics, observed coverage and Gaussian objects

The retained-response experiment authorized by S54 separates visible departure, retained response, target and discrepancy. Its adaptive-target comparator and equivalent realization expose a real limitation: rebound or the same visible trajectory need not identify the mechanism or establish that a desired target changed.

The separate presentation engine still uses its declared relaxation/decaying-response law. It is not the proposed nested-loop/coupling engine. The latest baseline spec remains an application proposal; a separately authorized isolated builder need not wait for all historical reconciliation, but this reconciliation does not itself launch that build or approve its numerical choices.

The C-036 correction is preserved: a steady regime concerns small change in L3 between comparable windows, not necessarily zero L3, coincident endpoints or zero gap. The later theory-session correction is also retained: an empty configuration does not imply L1=0 under the State Law. C-037's strict positive-departure floor is a candidate's choice, not a consequence of C-036 or a ban on theory-admissible surface expressions. Phase-locking remains a candidate organizational signal, not proof of agency.

The baseline proposal now compares endpoint gaps on common observed coverage. Missing observations are not zero departure. Across successive windows, comparison of L3 changes also requires comparable domains and calibration; pairwise overlap alone does not automatically make different windows comparable. Empty common coverage cannot be treated as an observed zero. These remain application-contract obligations, not a new general instrument. The spec's grid, positive floor and apex drawing boundary are synthetic choices, not a restriction on Boundary's top-height off-axis points (which, after TC-020 W-020, are not occupants in any case).

Three Gaussian constructions must stay distinct:

1. A fixed illustrative scaffold or envelope.
2. A spatial density comparison, describing concentration rather than the same boundary.
3. C-039's temporal average of evolving envelopes, describing a scale-dependent baseline.

The envelope-assault synthesis supplies scoped analytical/synthetic evidence against substituting density for the worked shadow measurement or treating their disagreement as a dominance detector. Its deletion certificate concerns the exterior shadow, not the interior-share marginal. TC-018 supersedes its pending trace-power question without adopting its whole architecture.

C-039's gap decomposition separates gap of the averaged surface, pulsation and excursion. A temporal mean is not automatically an attractor. Centered filtering uses observations outside the endpoints and can use future observations; it remains a diagnostic beside official L3. Its exact decomposition, exploratory filtering results and unproved phase/window-independence claims must not be blended. C-038's asymmetry-fragility test remains negative/inconclusive at its tested scope; no universal early-warning guarantee is adopted.

## 6. Axis meanings and the measurement boundary

Material/constitutive, local/global and input/output remain the selected primitive pairs. The newer type/token, section-scope and pullback/pushforward interpretations are proposals. A pole-pair involution or sign-cube encoding would establish formal combinatorial structure, not by itself those meanings or an empirical placement rule.

Predictive equivalence does not automatically supply a Peircean symbol, referent or convention. A global section is not automatically a causal state. The literature's minimal causal states are not a replacement for S54's sufficient-but-not-necessarily-minimal state. These bridges remain substantive questions rather than settled correspondences.

The new geometry gives conditional calculations, sensitivity guarantees and limited inversion **after** the inputs have meaning. It does not identify A, assign coordinates from raw observations, estimate L2 or identify trace/target mechanisms. The reconciliation preserves these interfaces without inventing their answers.

## 7. Source bindings and what this edition changes

- **S54:** native session `20261019_093033_7f655f`, row 231573, checked with its preceding proposal. It authorizes bounded state/reference/observation clarification and separately labelled app testing, not universal prototype equations.
- **W-014:** founder selection [1561820486030065664](https://discord.com/channels/1544765860248555600/1561797946716979323/1561820486030065664) against [Bundle 1, 1561800193647706225](https://discord.com/channels/1544765860248555600/1561797946716979323/1561800193647706225). The approval's timestamp and proposal locator are corrected from the original Discord read; the selected scope is unchanged.
- **W-015:** [proof-status instruction 1561967899755684011](https://discord.com/channels/1544765860248555600/1560220104065552394/1561967899755684011), indexed now as a verbatim first-paragraph excerpt. Registration/status correction is not theorem adoption. Extending the correction to the stale live RULES sentence follows the current reconciliation authorization.
- **External configuration proofs:** [1562020938336178249](https://discord.com/channels/1544765860248555600/1560221129350582282/1562020938336178249) establishes Will's authorization of the Perplexity/Fable work; it does not ratify every assistant interpretation.
- **Letta:** supplied in [1562028385851543603](https://discord.com/channels/1544765860248555600/1544765940355567696/1562028385851543603). The [visible export](sources/reconciliation-20261020/letta-visible.jsonl) and [source manifest](sources/reconciliation-20261020/SOURCE-MAP.json) preserve scope, completion and original identifiers. System prompts, hidden reasoning and approval plumbing are excluded from the visible extract; the original export is retained separately, unchanged. (archived: Archives/obelisk-provenance-transcripts/, see theory/sources/README-ARCHIVED-TRANSCRIPTS.md)
- **Later corrections:** [theory-session report 1562034338789331025](https://discord.com/channels/1544765860248555600/1560221129350582282/1562034338789331025) precedes this editing pass. Its C-036 and common-coverage corrections were read and preserved, not redone or overwritten.

This edition corrects descriptions and status, registers completed evidence and connects the records. It changes no Lean definition, theorem statement, hypothesis or proof term; edits to Lean files are comments only. It does not alter CURRENT-POSITION's settled definitions, the State Law, A, coordinates, dynamics or empirical claims. Historical source snapshots and original manifests remain unchanged.

## 8. Verification, publication and remaining work

The executable checks are `claims_register.py check`, `check_proofs.py`, the documentation/research checks and their tests. Lean reproduction is `PATH="$HOME/.elan/bin:$PATH" sh theory/proofs/reproduce.sh` from the Obelisk root; draft elaboration commands are in [LEAN.md](formalization/LEAN.md). Receipts for this local reconciliation are retained at `~/.hermes/head/obelisk-reconciliation-20261020/`; no historical receipt is claimed to cover changed bytes.

Publication remains separate. PR 228 is an earlier safety snapshot, not a current coherent merge target. The edition-binding review — external historical source-workspace path (canonicle `oversight/records/findings/audits/2026-10-20-obelisk-reconciliation/REVIEW.md`, not in this repository) restores exact original members and binds the reconciled live successors without changing historical manifests or weakening membership checks. This repairs the inherited local integrity failures; it is not a merge or new scientific acceptance. The local wiki successor is checked against the reconciled register; PR 230 itself is unchanged. The viewer worktree and parked China material remain separate. No commits, pushes, merges, new research or application release are authorized by this document.

The remaining research interfaces are explicit: empirical placement/L2 measurement, general target/trace mechanisms, composed controller-process dynamics, recursive competence/agency, axis-semantics bridges, the standalone finite sandwich and configuration stability, and the archived top-pair integration. They do not prevent recording the completed work accurately. Finishing this bounded reconciliation is not a claim that every historical source or prior obligation has been exhaustively adjudicated.
