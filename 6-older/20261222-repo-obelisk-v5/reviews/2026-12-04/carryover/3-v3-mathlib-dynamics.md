# Audit: v3 Mathlib library (14 modules) against v5

Source root, abbreviated `M/` below: `/Users/will/Developer/obelisk-v3/lean/Mathlib/ObeliskMathlib/`. v5 root, abbreviated `v5/`: `/Users/will/Developer/obelisk-v5/`. Read only; nothing built or changed.

## 1. What this body of work is

Fourteen modules, about 6,700 lines, 404 theorems and lemmas, no `sorry`. Every file opens with `import Mathlib`. The uncommitted 265-line tail of `TheoremR1AndAdjoint.lean` has a compiled `.olean` stamped one minute after the source (Nov 24, 18:18 and 18:19), so the working copy built then; I did not rebuild it.

Most of it is finite-dimensional matrix algebra for four chosen models:
- a contact law (the "polar bridge": footprint operator `B`, its polar factor `Q`, a block generator);
- a state model (Gaussian coherent mixture);
- an observer (proximal, Kalman-type update);
- a stationary Lyapunov acquisition law, with its scalar certificates.

In those files Mathlib supplies complex matrices, positive semidefiniteness and inner-product spaces, and much of the content sits in hypotheses (polar data assumed, derivative assumed, resolvent assumed).

A small minority is model-free. About a dozen statements say what any reading can or cannot recover. Almost all of these use only ring or order facts and would go into Lean core.

v5 holds none of the 404 statements. It holds partial equivalents of five:
- the kernel and Cayley form of "hidden stays hidden" (`v5/Obelisk/Bridges/SetpointSignal.lean`);
- a gain-cancelling bracket (`v5/Obelisk/Bridges/BandIdentity.lean`);
- band inversion as a brute-force check for n ≤ 8 (`v5/arena/interval_read.py`);
- the "factors through the hidden space" rank argument, written by hand in `v5/arena/fold_memory/README.md`;
- two prose links in `v5/first-open-question.md` §3.

## 2. Table

Grades: **LM** = Lean with Mathlib; **LM (core content)** = compiled with Mathlib but the statement needs only ring, order or iteration facts. Codes as in the brief.

| # | Item | Source | What it states | Grade | In v5? | Code | Why it bears load, or not |
|---|---|---|---|---|---|---|---|
| 1 | Commuting dynamics keep an invariant reading blind | `M/GapSelection.lean:31,44,51`; `M/FourChannels.lean:124` | If one step commutes with a symmetry and the reading is unchanged by it, the reading after any number of steps is the same for a state and its image. | LM (core content) | Partly: instant only (`v5/Obelisk/Laws/FiniteTransport.lean` `symmetric_reading_mirror_exchange`) | L, easy (Nat induction, no ring) | `v5/OPEN.md` "Proof boundaries" says a transfer theorem holds only at the instant; this is the missing hypothesis that extends it to all later ticks. |
| 2 | Odd part never reaches a symmetric sensor (R4) | `M/ReciprocalObserver.lean:232-291` | With an involution commuting with the generator, the odd part stays odd at every stage and every sensor row it fixes reads zero on it. | LM (real matrices) | Partly: kernel form (`SetpointSignal.lean` `linear_setpoint_signals_of_kernel`) | L, easy | Gives a checkable sufficient condition for SetpointSignal's kernel-invariance hypothesis. Read against `ring_partner_weights_differ`: later transport can reveal a mirror transfer only where it fails to commute with the partner map. |
| 3 | Mirror law, sign blindness, odd orders vanish | `M/GapSelection.lean:86,94` (algebra); `:100-243` (derivatives) | A response kept by a symmetry cannot see the sign of a reversed disturbance; odd-order derivatives vanish; order-k rule by eigenvalue product. | LM; `:86,94` core content, rest needs calculus | No | L for `:86,94`; R for the rest | Nothing in v5 uses derivatives yet. |
| 4 | Four channels of two commuting involutions | `M/FourChannels.lean:41-120,133,253-311` | Two commuting involutions split any state into four sectors that a commuting linear rule never mixes; a nonlinear rule can make the third from two. | LM | No | R | v5 has two commuting involutions (mirror, half-turn); no v5 statement rests on the split. |
| 5 | Surface-value readout cannot see a mirror-odd field | `M/FourChannels.lean:420,434` | A field odd under the weighted mirror is zero on the interface, so any readout using only surface values ignores it. | LM (rpow weight); any weight equal to 1 on Γ gives the same content | No (v5 has `swap p = p` on Γ₀, `v5/Obelisk/Geometry.lean:141`) | L, trivial | Bears on "how the two fields touch" and "what a cell reads": value contact at Γ is blind to the odd sector whatever the weight. Depends on the open contact choice. |
| 6 | Hidden stays hidden in continuous time | `M/FourChannels.lean:444` | If a readout misses a subspace the generator preserves, it misses it at every time. | LM, Mathlib essential (matrix exponential) | Partly (ticks and Cayley step) | M | Core-only loses only continuous time. |
| 7 | Half-density weight repairs the mirror norm | `M/FourChannels.lean:385,394` | Volume factors at a point and its partner multiply to 1; weighting the copy by √(D/r) preserves the square integral. | `:385` core content; `:394` Mathlib essential (integral, rests on `MirrorMeasure`) | Partly: negative half only, by link (`v5/first-open-question.md` §2) | L for `:385`; C for the weight law | Positive counterpart of a v5 "ruled out" bullet; names the one exponent that makes a copy norm-preserving. |
| 8 | Minimal hidden dimension (R1) | `M/TheoremR1AndAdjoint.lean:25,63`; `M/Acquisition.lean:1642,1649` | For a linear involution on expressed ⊕ hidden with expressed block Q, I − Q² factors through the hidden space, so its rank is at most dim H, and that dimension is attained. | LM, rank needs Mathlib | Partly: same argument by hand in `v5/arena/fold_memory/README.md`, plus exact ranks | M (core keeps `1 − Q² = UV` and attainment, loses "≤ dim H") | The fold-memory rank bound uses this step. Depends on taking the return as the same involution with no reset. |
| 9 | Recovery forces injectivity; fibre bound | `M/MediatedAcquisition.lean:327,333` | If a decoder recovers x from (kept, remainder), that pair map is injective, and each fibre of the kept part has at most as many points as the remainder has values. | LM (`:327` core content) | Partly: in words, `v5/first-open-question.md` §3 | L (`:327` trivial; `:333` moderate) | Formal criterion behind §3's recovery sentence. |
| 10 | Endpoint cocycles are flat | `M/MediatedAcquisition.lean:301,308,320` | Invertible transport that composes by endpoints is a coboundary; closed loops give the identity. | LM (group axioms only) | No (prose, `v5/reviews/2026-12-04/fork-inventory.md` item 19) | O | Rules out path memory from endpoint-determined transport; `v5/research-map.md` lists holonomy as a lead. |
| 11 | Mirror commutes with apex contraction | `M/MediatedAcquisition.lean:290,294` | Φ∘T_c = T_c∘Φ, and conjugating T_c by Φ gives T_c, not its inverse. | LM (core content) | No (`contract` at `v5/Obelisk/Obstructions.lean:266`, no commutation) | L, trivial | Immediate consequence of v5's own definitions. |
| 12 | Log chart (s, ℓ) | `M/MediatedAcquisition.lean:254-287` | Contraction shifts s; the mirror negates ℓ. | LM, needs `Real.log` | No | R | Multiplicative core form (r and D exchanged) says the same. |
| 13 | Five-setting reconstruction | `M/MediatedAcquisition.lean:78-109` | Five drive settings and a blank recover both linear and all three quadratic response coefficients at two endpoints. | LM (core content) | No | C | Smallest active protocol at two setpoints; assumes a quadratic readout with settable gains. |
| 14 | Gain-free cross-ratio; pooling failure | `M/MediatedAcquisition.lean:114,122,129,138` | The endpoint-resolved cross-ratio of a 2×2 block is independent of unknown gains; pooling the arms first gives 16/25 where the truth is 1. | LM (core content, rationals) | Partly (`BandIdentity.lean` `remixed_bracket`) | L, trivial | Answers the calibration half of the open question; exact instance of "both labelled arms" versus "their mean". |
| 15 | Hidden site reverses an observed loop sign | `M/MediatedAcquisition.lean:203,217,224,244` | Eliminating one unseen site gives the Schur complement; in an explicit positive-definite example the three-site loop sign flips. | LM (core content, exact LDLᵀ) | No | O (or A as exact witness) | Limits exterior-only inference; same family as v5's "perfect readings outside". |
| 16 | Gibbs inverse versus Lyapunov; Sylvester quotient | `M/MediatedAcquisition.lean:347-523`; `M/Acquisition.lean:1671` | With a Hamiltonian part, the inverse covariance equals the coupling only if H commutes with K⁻¹; a quotient still recovers K when the covariance is diagonal. | LM, Mathlib essential | Partly: link, `v5/first-open-question.md` §3 | O | Depends on the open clock and noise. |
| 17 | Sign table, two-site inverse, Robbins, no-click mean, port-design scalars, mixture merging | `M/MediatedAcquisition.lean:145-191`; `M/NonGaussianPorts.lean:64-135,200-365` | Scalar steps of Gibbs, Poisson and Gaussian-filter models. | LM | No | X | Model bookkeeping; `zeta_schedules` (`:222`) is at most a lead. |
| 18 | Polar bridge: paired states stay paired | `M/PolarBridge.lean:59,123,132` | With B = QS, the block generator satisfies K W = W S, also for a learned H. | LM; polar data assumed, exponential not formalized | No (cited in `v5/reviews/2026-12-04/literature.md`) | C | A complete candidate for the contact; depends on contact, clock and amplitude-valued fields. |
| 19 | Field-level swap R and its algebra | `M/PolarBridge.lean:151-238` | R² is a projector, R³ = R, N = √2·R obeys Ising fusion, and three operator families commute with R. | LM | No | R | See §5: R is not an involution in general. |
| 20 | Pairing defect; gated cell writes nothing | `M/PolarBridge.lean:245,268` | Distance from pairing is 1 − 2Re⟨a, Q†x⟩; a cell with zero gate is in the kernel of the swap. | LM | No | C | Gating rests on R-026 (see §4). |
| 21 | Write-back, proximal minimizer, contraction (R1–R3) | `M/ReciprocalObserver.lean:63,121,151,167,195` | The correction returns through the observed footprints; the update is the unique minimizer and contracts for every step size. | LM, Mathlib essential except `:63` | Partly: one sentence, `v5/first-open-question.md` §3 | C | Depends on reciprocal quadratic contact. |
| 22 | Kept quadrature (R2) | `M/ReciprocalObserver.lean:73,78` | A real return operator sees only the real part and leaves the imaginary part unchanged. | LM (core content on pairs) | No | C | Recoverability statement inside the candidate. |
| 23 | Port silence | `M/CoherentMixture.lean:147,164,171,191`; `M/NonGaussianPorts.lean:98` | Zero intensity at a port forces zero mean overlap and zero covariance there, and tapping it changes nothing. | LM (PSD); a real Gram version is core-provable | No | C | "A silent cell neither informs nor is disturbed"; rests on R-026. |
| 24 | Coherent write identity | `M/CoherentMixture.lean:226,239` | A displacement changes total intensity by 2Re⟨m,f⟩ + ‖f‖², of either sign. | LM | Partly (`BandIdentity.lean` `strip_power_switch`) | C | Amplitude writes can remove intensity. |
| 25 | Joseph form, vacuum floor, tap contraction | `M/CoherentMixture.lean:76-115,268-302` | Posterior covariance stays PSD; the tap is a contraction. | LM | No | X | Standard filter facts. |
| 26 | Parity cube | `M/NonGaussianPorts.lean:140-194,312-329` | The two parity classes of sign triples agree on every flip-even statistic and all pair products; only an odd order-3 reading separates them. | LM (core content, decidable) | No | R | Next rung above v5's pair result; nothing in v5 needs three cells yet. |
| 27 | Moving frame | `M/TransportAndInstruments.lean:136-206` | Adding a connection term keeps states paired while Q changes. | LM; derivative assumed | No | R | Only matters if candidate 18 is adopted. |
| 28 | Kraus and channel lifts, post-state | `M/TransportAndInstruments.lean:211-361` | Operations conjugated by an isometry act the same on the code. | LM | No | X | True of any isometric encoding. |
| 29 | Balanced η/2 split | `M/TransportAndInstruments.lean:369-401` | Interior and exterior blocks of W(ηρ)W† each have trace (η/2)Tr ρ. | LM | No | C | The equality is built into W = (1/√2)[Q; I]. See §5. |
| 30 | Parseval readout, cell effects, classical channel | `M/TransportAndInstruments.lean:410-511` | Effects from a Parseval frame are PSD and sum to the identity. | LM | Linked (`v5/first-open-question.md` §3) | C | One candidate answer to "what a cell reads". |
| 31 | Field transfer with erasure record | `M/TransportAndInstruments.lean:523-597` | Re-expanding in a new basis is a contraction; kept plus erased trace equals the original. | LM | No | R | Housekeeping for candidate 18. |
| 32 | Equal marginals, opposite relation (Alice/Bob) | `M/ReferentialComputation.lean:62-297`; scalar core `:141` | Two mixtures with zero mean and identical intensity at each port have opposite cross-terms; a sum/difference port reads zero on one of them; no linear first-moment readout can. | LM; scalar identities are core content | Partly (`v5/Obelisk/Pairs.lean`, table analogue) | L for scalars; C for the dual-port instrument | Amplitude twin of "endpoint totals lose the pairing", and it names the reading that recovers it. |
| 33 | Co-moving readout cancels the law | `M/ReferentialComputation.lean:152-170` | If readout and state are moved by the same unitary, every inner product is unchanged. | LM | No | O | A co-moving reading cannot tell which law ran. |
| 34 | Fixed-port interference, rule rotation, pullback | `M/ReferentialComputation.lean:301-368` | With a weight compiled from the same map, one fixed port reads α(σx + c). | LM | No | X | The weight is computed from the map under test. |
| 35 | Interval telescoping | `M/ShannonCells.lean:18-154` | The second difference of an interval function, summed over cells in a window, equals singles minus the block. | LM (core content) | Partly (`v5/arena/interval_read.py`, n ≤ 8; `BandIdentity.lean` `switch_middle`) | L, moderate | Makes "all bands recover every pair mass" (`v5/OPEN.md`) a theorem at every size. |
| 36 | Gram blindness of winding | `M/ChiralScattering.lean:50,60` | Three footprint operators built from a unitary shift have the same overlap matrix. | LM | Partly: lead (`v5/research-map.md`) | O | Overlap data cannot fix handedness. |
| 37 | Index, scattering, reflection | `M/ChiralScattering.lean:87,138,168,239-292,370` | Tr Γ(1−Π) = dim interior − number of cells; S is unitary; τS is Hermitian; reflection squares to 1 at zero transmission. | LM | No | R | Port model with an assumed resolvent. |
| 38 | Taper sum, apex zero mode | `M/ChiralScattering.lean:303-365` | Ring deficits telescope; an explicit vector is annihilated by the chain's adjoint. | LM | No | R | Conflicts with primitive 3 (§5). |
| 39 | Acquisition scalar certificates | `M/Acquisition.lean:41-1640,1685-1750` | Polynomial and limit steps behind the overhead bounds 1+η², η²+2 and c∞ = (3+2√2)/4. | LM; operator-to-scalar reductions are hand proofs in the notes | No | R (one line), otherwise X | Meaning lives in `theory/acquisition/`; depends on a stationary Lyapunov law, isotropic noise and homodyne ports. |
| 40 | Adjoint-Lyapunov identity; acquisition derivative positive | `M/TheoremR1AndAdjoint.lean:132,225` (uncommitted from `:180`) | Given three Lyapunov equations, Tr(T C′) = s·Tr(Y²) + 2Tr(YKYC), which is positive. | LM; the three equations are hypotheses | No | R | Model-specific. |
| 41 | Anchored gauge, middle-factor defect | `M/TheoremR1AndAdjoint.lean:262-445` (uncommitted) | Scalar and operator steps of two acquisition notes. | LM | No | X | Sub-lemmas of item 39's programme. |
| 42 | Hysteresis regulator | `M/HysteresisRegulator.lean:18-80` | A two-variable linear regulator has one equilibrium and stable roots. | LM | No | X | Generic control fact. |

## 3. Carry first

1. **Items 1–2, blindness under commuting dynamics.** Without them every v5 mirror-blindness theorem stops at the instant of transfer, and "subsequent transport can reveal its effect" has no stated condition.
2. **Item 5, surface values cannot see the mirror-odd sector.** Without it v5 cannot say what a value-contact cell is structurally unable to read at Γ.
3. **Item 8, minimal hidden dimension.** The fold-memory rank bound currently rests on a README paragraph.
4. **Item 9, recovery forces injectivity.** The §3 recovery criterion is prose with an outside link.
5. **Item 14, gain-free cross-ratio and pooling failure.** Without it v5 has no statement of which two-endpoint statistic survives unknown gains.
6. **Item 35, interval inversion at every size.** The joint band reading stays a brute-force check at n ≤ 8.
7. **Item 11, mirror commutes with contraction.** A one-line consequence of v5's own definitions that is absent.
8. **Item 32, equal marginals with opposite relation.** v5 has the table form of the pairing loss but no amplitude form and no named recovering port.
9. **Item 10, cocycle flatness.** Without it the holonomy lead can be re-proposed with endpoint-only transport.
10. **Item 15, hidden-site sign reversal.** Without it an exterior loop sign can be mistaken for an interior fact.

## 4. Needs Will

- **R-026.** Do silent, unactivated cells neither write nor get disturbed in v5? Items 20 and 23 are consequences of that ruling.
- **Same map out and back.** Is the return through the surface the same linear involution with no reset of the interior? If yes, item 8 is a v5 memory bound; if open, it is a property of one candidate.
- **Joint port.** May a cell form a sum/difference reading across its two setpoints, or only read each one? Items 14 and 32 turn on this.
- **Amplitudes.** Do the fields carry complex amplitudes with a norm-preserving clock? Items 18–22 and 27–31 are one such candidate.
- **Half-density weight.** Is √(D/r) the transfer weight across the mirror, or one candidate among several?
- **Mathlib side package.** May v5 keep a second Lean package for items 6, 7 (integral), 8 (rank) and 16?
- **Apex channel.** May the apex carry an interior-only mode (item 38)?

## 5. Contradictions and tensions with v5

**Apex.** `v5/README.md`, primitive 3: "The apex designates $A$ and is a limit point of both domains; it belongs to neither field domain." `M/ChiralScattering.lean:311-312`: "coupling `R` exterior rings into `R` interior rings plus the interior-only apex channel `Fin.last R`". The v3 zero mode needs that extra interior site.

**Equal split versus volume.** `v5/first-open-question.md` §2: "An unweighted copy therefore fails to preserve the $L^2$ norm in general." `M/TransportAndInstruments.lean:397`: "`Tr Ω = η Tr ρ`, split evenly between interior and exterior." These agree only because v3 assumes `Q†Q = 1`, which presupposes the weighted copy.

**Is the mirror an involution on fields?** `v5/Obelisk/Hierarchy.lean:10`: "adds a partner map that exchanges the two depths and undoes itself." `M/PolarBridge.lean:160-164` proves `R³ = R` and `R² = Π`, and `M/ChiralScattering.lean:87` gives a kernel of signed dimension `card T − card m`. v5's hosts put interior and exterior sites in bijection; v3's field swap undoes itself only on the active subspace. This is a tension that turns on the open interior-profile choice, not a contradiction.

**Inside v3, not v5.** `theory/DEAD_ENDS.md` row `fixed-sensor-symmetry-blindness` says "Theorem R4, hand proof; not Lean-checked", but `M/ReciprocalObserver.lean:279` proves it. Carry the Lean grade.

I found no statement in these modules that makes a v5 theorem false.
