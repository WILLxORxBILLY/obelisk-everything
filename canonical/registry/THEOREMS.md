# Reviewed claims and source reports

Each entry gives the hypothesis before the conclusion. The source link fixes the commit. See [replay instructions](../REPLAY.md) for status meanings and the exact test scope. Dependencies include mathematical context and comparisons, so a link alone never transfers proof status.

## P01

**otherness, D2, D3** · primitive · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/Blueprint.md) · 03

Admit binary comparisons on named ports and a probe family.

Profiles record probe answers. In this binary model other is disagreement (XOR), change is conjunction (AND). The supplied family determines what can be distinguished.

Depends on input.

## P02

**charge, F18** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d5d8ba304395a97e989f7692ed746ac99ab48193/algorithm-20261223/checks/lean/Chain.lean) · Comparison.B_T and T_invol

Alternating symmetric binary pairing B on the additive profile space, supplied axis a.

T_a x = x+B(a,x)a is involutive and pulls question u back to u+B(u,a)a. Choosing to perform it is extra input.

Depends on [P01](#p01).

## F15

**D4, covers** · lean-chain · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d5d8ba304395a97e989f7692ed746ac99ab48193/algorithm-20261223/checks/lean/Chain.lean) · recovery_iff_constant_on_fibres

Functions W:X→Y and q:X→Z, decoder only on the image.

A decoder exists iff W(x)=W(y) implies q(x)=q(y). The existence proof uses choice.

Depends on [P01](#p01).

## F16

**force** · definition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d5d8ba304395a97e989f7692ed746ac99ab48193/algorithm-20261223/ALGORITHM.md) · 1.2

Binary target and fixed fibre, complete existence tests for both answers.

Only true, only false, both and neither give Is, Isn't, free and infeasible. Timeout is unknown.

Depends on [F15](#f15).

## F17

**derive, proof_or_collision** · lean-dictionary · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/ForceDictionary.lean) · evalCovers_sound_complete and deriveFormula_sound_complete

N finite cases, k Boolean reads, Boolean target.

Return a formula correct on all admitted rows or two ordered indices with equal reads and different target. No search-time bound follows.

Depends on [F15](#f15), [F16](#f16).

## F24

**frozen-supplement** · retired-rule · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d5d8ba304395a97e989f7692ed746ac99ab48193/algorithm-20261223/ALGORITHM.md) · 1.4

Nonempty finite cases, W retained, arbitrary supplement computed from case.

Minimum alphabet is max over attained fibres of number of target values. Distinct targets need different labels, reused across fibres. This measure survived in covers after deletion from the register.

Depends on [F15](#f15).

## F22

**continuation-closure** · lean-chain · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d5d8ba304395a97e989f7692ed746ac99ab48193/algorithm-20261223/checks/lean/Chain.lean) · same_futures_step

Deterministic total step and outputs equal after every finite word.

Successors under a common letter have equal futures by prepending that letter. With partial actions add enabledness to the record.

Depends on [F15](#f15).

## N32

**Fundamental** · lean-dictionary · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/ForceDictionary.lean) · dict_exact_32_unique_tokens

Fixed ForceDictionary edition.

The dictionary has exactly 32 distinct tokens. This does not assert parser completeness or semantics of every emitter.

Depends on [P01](#p01), [F17](#f17).

## N04

**SovereignQuotients** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl) · profiles and turn(A), replay.py fixture

Case order 0,A,B,A+B. Keep r_a, ask change(r_a,r_b), allow turn(A).

Cases 2 and 3 collide. One more bit r_b suffices. Current answer alone merges 0 and 2 despite successor disagreement. Closure is 0012 with transition 021.

Depends on [N32](#n32), [F22](#f22), [F24](#f24), [P02](#p02).

## R33

**recovered-judgments** · finite-recovered · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d5d8ba304395a97e989f7692ed746ac99ab48193/algorithm-20261223/checks/transcript_obl.py) · PROGRAMS 1–9

Archived extraction, declarations completed in 5 and 6, model wrappers 1,5,6,8.

33 judgments accepted, all individual reversals rejected. These are program fragments with distinct provenance.

Depends on [N32](#n32).

## O01

**balance, blindness** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/sources/worktree/pnp-resume-01a29159/orthogonality/README.md) · 1

Fair opposite-target pair and sign record v.

v perpendicular to (1,1) resolves the pair. Perpendicular to (1,−1) is blindness. The entropies of the reading and residual target exchange roles.

Depends on [F15](#f15).

## F09

**compression-defect** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md) · 2, G00581

Orthogonal P in declared inner-product model, self-adjoint involution T.

P−(PTP)²=L*L with L=(I−P)TP by inserting I=P+(I−P). Rank counts independent leaks, trace counts their squared norms.

Depends on [O01](#o01).

## F10

**quarter-turn** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md) · 2, G00569 and G00564

Binary signed multiplication and record projection on the minimal invariant carrier, positive attained weights.

Conditional entropy one iff every conditional sign mean vanishes iff PTP=0 iff J=2P−I anticommutes with T there. Then (JT)²=−I.

Depends on [F09](#f09).

## G01

**cone, cylinder** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md) · 2, G00568 and G00570

Common binary experiment, fixed mean d, variance split U+V=1−d², r²=d²+U.

Reported simultaneous optimum U=V with constant absolute bias gives r²=(1+d²)/2. d=0 is a limit in the positive cell. No evolution law follows.

Depends on [F10](#f10).

## G02

**critical-binary-exponential** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/sources/worktree/consciousness/critical/README.md) · 1 onward

Nondegenerate binary pairing, one query j, supplied turn menu, full charge domain.

Let L_h span queries pulled back along all words of length at most h. Records are cosets of its annihilator, hence 2^rank(L_h) states. On restricted inputs count occupied cosets.

Depends on [P02](#p02), [F22](#f22).

## G03

**five-velocities** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-drive-obelisk/obelisk-v6-wt/minimum-recovery/gravity/README.md) · Claim and assumptions, Compass.lean

Smooth four-dimensional spacetime, known Lorentzian form, marked geodesic frames, boosts, proper time and exact angular derivatives.

Four central velocities give at most rank 17. The specified five give 19. Relative volume acceleration completes 20. Other protocols and calibration remain separate.

Depends on [F15](#f15).

## K01

**P-orthogonal-NP** · open-equivalence · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/sources/worktree/pnp-resume-01a29159/context/README.md) · 1

Fixed NP-complete language, all polynomial-time binary tests, opposite labels.

P≠NP iff an infinite sequence of opposite pairs eventually agrees for each fixed test. No one fixed pair evades all equality tests. Neither direction establishes separation.

Depends on [O01](#o01).

## K02

**F11, Walsh** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md) · 3

One common fibre containing all k-bit targets. Pick one representative per target and weight equally.

The 2^k Walsh characters are orthogonal by cancellation. k bits of answer entropy coexist with 2^k−1 nonconstant directions. Constructing such fibres efficiently is separate.

Depends on [K01](#k01).

## K03

**M8, M9, M11** · corrected · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d5d8ba304395a97e989f7692ed746ac99ab48193/algorithm-20261223/joint-closure/LEDGER.md) · M5 and M8–M11

Four marked Majoranas, literal real-coefficient controls and routing in the stated chart.

The antiunitary invariant obstructs full unitary density. The source corrects the numerical claim to USp(8), with SU(8) after adding the non-real control phase.

Depends on [P02](#p02).

## K04

**positive-receipt** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8b5b4bdb234542f75713589fe2141f1613ded792/new/positive-receipt-certificate/README.md) · Exact theorem

Unknown nondegenerate alternating law in disclosed dimension 2t, t≥1. Sound labelled pair answers.

Minimum certificate size 2t(t−1) can be attained with positive answers alone. The certificate does not identify where to query an unknown law.

Depends on [F15](#f15).

## K05

**unlabelled-inverse** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/UNLABELLED-ROLLBACK-20270101.md) · General constructive theorem

Layered residual graph of fixed-length admissible words, inverse receives no action label.

Each incoming labelled history must remain distinct for rollback. Starting with one root copy, sum predecessor multiplicities over incoming labelled edges.

Depends on [F22](#f22).

## C01

**Core-I** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/PROOF.md) · 1–2

Even m distinct cases in a full binary cube summing to zero. B is parity of overlap of evaluated linear reads.

If rank B=2s>0 then m≥2s+2 since the even-weight space has a one-dimensional radical. Half the even weight modulo two polarizes to B.

Depends on [P01](#p01).

## C02

**Core-II** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/MOVING-ATLAS-THEOREM.md) · 1

Invertible grade update F and spanning query set with evaluations retained.

The transported case must be F inverse transpose applied to the old case. A static chart need not realize the motion.

Depends on [C01](#c01), [F15](#f15).

## C03

**Core-III** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/STATE-GEOMETRY-THEOREM.md) · 1

Ten-case rank-eight construction, signed representation and five anticommuting symmetric involutions.

The traceless part of I+ΣxᵢGᵢ squares to Σxᵢ² I. Positivity gives the unit ball in these coordinates.

Depends on [C01](#c01).

## C04

**Core-IV** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/QUATERNIONIC-CONTINUUM.md) · common source theorem

Normalized joint quaternionic matrix A with left and right actions.

AA* and A*A have equal singular-value squares, hence equal local radii and spectral entropies. Arbitrary independent radii need a different model.

Depends on [C03](#c03).

## C05

**Core-V** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/CONE-QUATERNION-CORRESPONDENCE.md) · 1–3

Declared split bracket and same-source five-axis lift.

Two folds can share the counted variance split. Distinct-factor pure marginals must still obey equal radii. A split commutator is not Hamilton quaternion multiplication.

Depends on [C04](#c04), [G01](#g01).

## C06

**Core-VI** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/HOPF-CONE-AND-MEASURE.md) · 2–3

Fixed depth d with absolute value below one, two complex coordinates of squared norms U,V.

At U=V=(1−d²)/2 phases form a Clifford torus in the fixed-depth sphere. An area or volume reading requires the chosen measure.

Depends on [C05](#c05).

## C07

**Core-VII** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/MATCHING-CONTINUUM-THEOREM.md) · 5

Matching family and specified locator readout.

The reported generic four fixed or three adaptive reads rise to eight or seven at flatness.

Depends on [C03](#c03).

## C08

**Core-VIII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/NATIVE-PHASE-CONTROL.md) · 1

Faithful unital real representation of the full M16(R) action with multiplicity k.

Commuting J²=−I needs even k by determinants on the multiplicity space. Two copies suffice via the standard two-dimensional rotation.

Depends on [C03](#c03).

## C09

**Core-IX** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/PROTECTED-ADDRESS-PHASE.md) · 1–3

Protected coherent address operation, clean mixer and paid address phase.

The source obtains a shared half-angle up to scalar. Exact controlled use must preserve relative scalar information.

Depends on [C08](#c08).

## C10

**Core-X** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/TRIPLE-COPY-ENTROPY-AND-NATIVE-COMPLEX-SECTOR.md) · 1

Normalized real rank-one input and the specified triple-copy channel.

Return fidelity attains one on the 4,320 stabilizer rays and one sixth on the 61,440 flat rays.

Depends on [C03](#c03).

## C11

**Core-XI** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/PHASE-LOSS-AND-HIGHER-ORDER-RESOURCE.md) · 1

Pure rays on an orbit of the designated complex structure.

The range of the triple-copy fidelity is at most 1/4 and the chart variance range at most 2/27, both sharp in the source.

Depends on [C10](#c10).

## C12

**Core-XII** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/PARITY-DESCENT-AND-COHERENT-RECOVERY.md) · 1

Odd-share parity encoding and the stated parity-and-difference permutation.

Paired difference labels are uniform independently of the logical input. Their XOR controls residual conjugation. Dropping the labels changes the channel.

Depends on [C11](#c11).

## C13

**Core-XIII, v3-L3** · definition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/L2-L3-STATE-LAW-AND-NATIVE-INTERFACE.md) · 1–2

v3 nonzero excitation, finite capacity, normalized state ρ, Hamiltonian pinching E, natural-log entropy.

D=L2 κ_conn (exp(−Sρ)−exp(−S(Eρ))). This version of L3 replaces the older departure wording only in the v3 scope.

Depends on [C12](#c12).

## C14

**Core-XIV** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/LOCALITY-DYNAMISM-AND-MASK-PRESERVATION.md) · 1

Odd-share masked family, continuous flow preserving every encoded state within that family, Hamiltonian sum of proper-subset terms.

The induced logical flow is stationary. Nontrivial exact all-input motion needs interaction order n.

Depends on [C12](#c12), [C13](#c13).

## C15

**Core-XV** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/PARITY-GAUGE-DYNAMISM-AND-F09-RETURN.md) · 3

Orthogonal conditional expectation P and unitary conjugation T on operator space, reverse T*.

P−PT*PTP=((I−P)TP)*((I−P)TP). Keeping the gauge permits exact return. Independent reset can lose it.

Depends on [C12](#c12), [F09](#f09).

## C16

**Core-XVI** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/NATIVE-MIDPOINT-AND-QUATERNIONIC-REFERENCE.md) · 2–4

Common seven actors, calibrated midpoint and installed parity interface.

The calibrated midpoint supplies the common SU(8) resource. The hidden gauge read additionally requires the reference switch and causal access.

Depends on [C08](#c08), [C15](#c15).

## C17

**Core-XVII, Markov-expression** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/PORT-WIRING-FUSION-MARKOV-EXPRESSION.md) · 1–3

Connected wired components with paired grades and admitted signed two-edge operations.

Single-grade parity can miss the sign of iHK for anticommuting pair operators H,K. A continuation-sufficient state must retain this distinction if that read is admitted.

Depends on [C15](#c15), [F22](#f22).

## C18

**Core-XVIII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/NONINVERTIBLE-FUSION-INDIVISIBLE-STOCHASTIC-REPAIR.md) · 1–3

Graph incidence map over q labels with n vertices, c components, target laws constant on and disjoint across kernel cosets.

Component constants form a kernel of size q^c. The sharp number of records is q^(n−c). Assigning stochastic weights is an extra step.

Depends on [C17](#c17).

## C19

**Core-XIX** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/CHARGED-PORT-CRITICAL-EXPONENTIAL-AND-LOOSE-THREADS.md) · 2–3

Full V^n on a path, n≥3, nondegenerate binary dimension b>2, complete charged triple menu, first-edge pair question.

For h≥1 continuation width is b(min(n,2h+2)−1). Two paired axes individually have zero total charge. Their overlapping sum has charge B(a,b).

Depends on [C17](#c17), [G02](#g02).

## C20

**Core-XX** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/MINIMUM-SHARED-CHARGED-EXECUTION.md) · 2–3, CoreXX-E/U

Three-share E/U original 16 paired axes plus the specified 17th resource.

62 unsigned judgments per chart pass and their inversions fail. Signed simultaneous controllability uses additional phase and menu hypotheses.

Depends on [C19](#c19).

## C21

**Core-XXI** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/PHYSICAL-NULLITY-OPTIMAL-PORT-CONTINUATION.md) · 3

Specified 15 additional independent queries and worst-chart fresh Majorana resource tariff.

Cost-six rank including the root is 11. Five more directions need cost ten. The attaining menu has maximum ten and sum 110.

Depends on [C20](#c20).

## C22

**Core-XXII** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/ALL-SIZE-ONE-EXTRA-PORT-CONTROL.md) · Exact statement

Connected graph n≥3, native eight-dimensional E/U space, spanning tree and designated additional type.

Full nonradical grade reach from one nonradical seed costs exactly 8(n−1)+1 transvection axes. Even n retains a radical.

Depends on [C20](#c20).

## C23

**Core-XXIII** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/AFFINE-CLOSURE-CONTROL-AND-FUSION-COHERENCE.md) · 1–3, CoreXXIII-E/U

Three-share paired menu in both supplied fixtures.

124 unsigned judgments pass and reverse. The separate affine-hull obstruction concerns the paired-axis stock, not every charged library.

Depends on [C22](#c22).

## C24

**Core-XXIV** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/ANOMALOUS-BOUNDARY-MEMORY-AND-FUSION-CONTROL.md) · 1

Pointed category on binary W of dimension d, marked cubic class f, invisible difference space K and transitive module boundary.

Minimum label bits are d−max dim H over H≤K with f restricted to H zero. Sufficiency requires a trivializing cochain.

Depends on [C18](#c18), [C23](#c23).

## C25

**Core-XXV** · finite-signed · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/FIXED-FUSION-CLASS-CHARGED-COMPILER.md) · 1–4, core25-replay.py

Fixed three-share hyperbolic Q, nonzero s, transvection using its polarization.

Preservation iff Q(s)=1. Signed reference checks both charts, 65,536 reports each and deletion controls. Catalogue price 112 and 203 pulses use different units from C21.

Depends on [C24](#c24), [P02](#p02).

## C26

**Core-XXVI** · finite-phase · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/CHARGED-FUSION-TENSORATOR-AND-PHASE-RANK.md) · Theorems 1–3 and core26-replay.js

Fixed trilinear pointed representative, charged axis, prescribed bilinear quarter-phase cost.

Source derives one necessary and sufficient quarter term with sign corrections and a cyclic square lift. Replay matches 16 fixture pairs including 8,192 cyclic tests. This is not a proof of all mixed relations.

Depends on [C25](#c25).

## C27

**Core-XXVII** · finite-phase · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/PAIRWISE-FUSION-RELATIONS-AND-COMMON-COHERENCE.md) · 2–3 and core27-replay.js

Sixteen shared axes, fixed XXVI gauges, one sign-bilinear correction per axis.

Both charts admit separate pairwise corrections. The joint system is inconsistent. The 31-row witness sums to zero coefficients with right hand side one.

Depends on [C26](#c26).

## C28

**Core-XXVIII** · finite-phase · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a68eac0473dd6715c744348f68b1054e232ae2d/new/joint-acquisition-frontier/core-concordance-v1/GLOBAL-FUSION-CONTROL-MOD-FOUR-NONSPLITTING.md) · 2–4 and core28-gl4-nonsplit.js

Hyperbolic pointed representative, all center actions queried, binary dimension d=16.

The full mod-four reduction kernel has dimension 120 by the alternating-matrix count. The GL4 obstruction has 1,152 equations and rank 177. Satisfying the finite triangle tests separately does not split the full extension.

Depends on [C27](#c27).

## A01

**origin-92** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2ca07ef42f89d12b61b8af5af20c4e00071cd2f2/new/relational-origin/REPORT-92.md) · 1 onward

The specified ring update, two mobile residents and one genuine effective encounter.

A source/recipient distinction survives in the recipient charge. This does not force a first encounter.

Depends on [P02](#p02), [F22](#f22).

## A02

**observer-51** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/662c4b6e30e31974e1766960a2b4c6a441590793/new/observer-composition/REPORT-51.md) · First activation

Original eight, isolated versus interleaved six-hit menus.

Isolated hits cannot activate the next comparison in the stated test. Permitting participation during the hits changes that conclusion.

Depends on [A01](#a01), [F22](#f22).

## A03

**integration-33** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fd44c34b816b7dfa847ea76ec5c3bc73621f473e/new/integration/START-HERE.md) · report 33 and its ledger

Two-write reversible service with exact readability of three independent Pauli labels, allowing history rotations.

The reported minimum message dimension is 64 under this contract. Dropping label readability changes the optimization.

Depends on [F22](#f22).

## A04

**master-continuity** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a085b0c66472f2112be9d40102f97460487f888/new/master-unification/continuity/BRIDGE.md) · The theorem

Fixed apparatus, private settings, specified three-slot fidelity F and terminal acceptance p.

F ≤ p ≤ F + 7(1−F)/8. Authentication or source continuity cannot be inferred if settings leak.

Depends on [F15](#f15).

## A05

**toy-sign** · external-comparison · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/framework-20261223/related/PUSEY.md) · Second pass

Additive order trace invariant under all supplied turns in the cited comparison model.

Compare the silent toy trace with the signed trace B. Bare comparison without the frame is insufficient evidence for choosing the signed lift.

Depends on [P02](#p02).

## A06

**fusion-P** · separate-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0c0c137e090be673b9cca1691ba179ede3be5e34/new/nonabelian-fusion/AUDIT.md) · P

Pure projective image of the Fibonacci vacuum block, ordered leaves and positive meridians, 6≤n≤9.

The reported nine-strand inclusion index is six. This is a different category from the binary pointed model. No transport of this number is asserted.

Depends on [C24](#c24).

## A07

**source-occurrence** · open · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a0a80728065ef2151a393eac58058e13713649eb/new/self-enactment/README.md) · opening argument

Only the static comparison table and a possible turn are given.

A history that never performs the turn agrees with the same static inputs. Supply an occurrence law and an enabled selector or prove what excludes the idle history.

Depends on [A01](#a01), [F16](#f16).

## A08

**attachment-52** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a14ff3aa40fd28aabfecf6d5cff0d50abea5e1c2/new/entropy-geometric-frontier-20261228/attach52/Twins.md) · Which cut and which evidence

Stationary stock in box 141, truthful synchronous pair, result and anonymous inventory readings.

The exhibited four monitor histories agree on this record. Recovering their attachment needs at least four labels. Requiring nonconsuming operand access changes the test.

Depends on [F15](#f15), [A02](#a02).

## A09

**coherence-split** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7e2f3f98dc3aed90596c6a89b8a0b370cf7772ec/new/master-unification/continuity/SPLIT.md) · A larger target at the very same cuts

Wide acceptance contract with Fw=1, sector overlaps γ of unit environment vectors, q the mean square modulus and μ the modulus of their mean.

1−μ²=(q−μ²)+(1−q). The first term is nonnegative by variance, the second by the unit-vector bound. Retained dispersion and escaped information can have identical total loss.

Depends on [F09](#f09), [A04](#a04).

## A10

**integration-34** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8b15558e3a2680d13c81c2112f41331775192503/new/integration/report-34/01-reduction.md) · Theorem 1

Minimum memory for the two-write service, arbitrary legal turns before terminal choice and the stated equal sender marginal.

The source reduces the feasible dimension and retained spectrum to a real product writer with one fixed hidden unitary. Identification of individual dilation histories is separate.

Depends on [A03](#a03).

## A11

**origin-94** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1341f7d01993b01c73d01491c5ea9a05e861c14a/new/relational-origin/REPORT-94.md) · 1

Typed stationary set, arbitrary panel width, original moving residents, one permitted hot actor, relaxed circuit protection.

One write is necessary and sufficient for the specified marker reading. It changes the stationary span, so the earlier preservation contract cannot be silently imported.

Depends on [A01](#a01), [A08](#a08).

## A12

**act-identity** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5add7d8382f3ba05258cd45b32a51bba06229a16/new/act-identity/README.md) · The identification works both ways

Binary profile space with radical removed and all turn maps given extensionally.

For nonzero a the image of T_a−I is the line generated by a. Over the binary field it has only one nonzero member. This identifies the map with its axis without proving a particular execution.

Depends on [P02](#p02), [A07](#a07).

## A13

**hidden-30.30** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7c944a8bb8e11ae4d4ab4a17a51bafb594ae4ed/new/hidden-return/30/UNTAGGED.md) · Theorem and finite reduction

Same instrument for both requests and same turns, no stage or history input, specified two-release service.

The source bounds persistent levels between 70 and 100. Both bounds round to seven qubits. The allowed discarded work and readout contract matter.

Depends on [F22](#f22).

## A14

**passive-staircase** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e396dbb7f2ceeb8781844b784f6ce11c5b0c2769/new/track-t/passive/PRIMES.md) · Computer-assisted theorem

Unmodified Cone3D host and odd prime n, pooled passive observations through order k.

Source gives rank min(n+k(n−1), n(n+1)). At k=n+1 one dimension remains. This concerns the host's pooled row family only.

Depends on [G02](#g02).

## C29

**Core-XXIX** · finite-phase · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fcf59cb36c79e69486425dff05246885fcd4ebca/new/joint-acquisition-frontier/core-concordance-v1/ATTAINABLE-JOINT-FUSION-MEMORY-238.md) · 2–5, core29-replay.js and center.py

Specified 16-axis pair-and-triangle-repaired lifts, common chronological words, full center-action questions, fixed grade pair.

Source proves a joint kernel of 119+119 bits via the norm constraint and joint action. Replay recovers both ranks and both loop witnesses. Each grade-only read collides with the identity. Native tests verify the omitted-bit parity decoder in two slices.

Depends on [C28](#c28), [C26](#c26).

## U01

**accessible-center** · open · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fcf59cb36c79e69486425dff05246885fcd4ebca/new/joint-acquisition-frontier/core-concordance-v1/ATTAINABLE-JOINT-FUSION-MEMORY-238.md) · 6

Actual observation menu and resource costs, persistent source, specified inverse interface.

Which of the 238 coordinates can that menu acquire and reuse? Derive the minimum accessible record and exhibit irreversible loss under any proposed coarsening. A basis question must be implemented or declared unavailable.

Depends on [C29](#c29), [C17](#c17), [K05](#k05), [A02](#a02).
