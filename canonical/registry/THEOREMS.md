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

**positive-receipt, positive-law** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8b5b4bdb234542f75713589fe2141f1613ded792/new/positive-receipt-certificate/README.md) · Exact theorem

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

**accessible-center** · partial · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fcf59cb36c79e69486425dff05246885fcd4ebca/new/joint-acquisition-frontier/core-concordance-v1/ATTAINABLE-JOINT-FUSION-MEMORY-238.md) · 6

Actual observation menu and resource costs, persistent source, specified inverse interface.

Which of the 238 coordinates can that menu acquire and reuse? Derive the minimum accessible record and exhibit irreversible loss under any proposed coarsening. A basis question must be implemented or declared unavailable.

Depends on [C29](#c29), [C17](#c17), [K05](#k05), [A02](#a02).

## B16

**moment-decoder** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/50291500b2fd5c5b851a3fc95c6e3e67b2b62267/beal-pickup-20261223/NEW-RESULTS.md) · §1 and final open list

Prime p≥5. Rational entries. Either p nonconstant entries or m entries with 0<m<p(p−1)/2 and p not dividing m. Read ordinary means through degree p−1.

The predicate is length equal to p, not recovery of the other length. Handle zero variance first. For nonzero central moments use the least floored p-valuation divided by order, followed by the two stated valuation and residue tests. This bounded promise does not close the six larger p=7 lengths in the final list.

Depends on [F15](#f15).

## E01

**Ellis-106** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6ab43a8917d5680f745cb47daf99d17d1ead578/framework-20261223/closure/once/README.md) · The answer and one_act_is_each_way_once

The source's stay/go rule on two other directions with signs identified at readout.

Equal single contributions give the grade x+y. Certain motion gives −x, indistinguishable from x to that readout. Replacing a signed read by a grade read is essential here.

Depends on [P02](#p02), [F10](#f10).

## D01

**Finster-fifteen** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b698f8da0821ce64755af8cbe62a53223b62d20f/finster-20261230/FIFTEEN.md) · The answer, record_iff, core_allows_seven

Assume completeness of the place, self-contained readable records and the supplied cell structure.

The three-sided witness becomes possible at three cells. The maximal complete place below that threshold admits five mutually other things, hence four ways per thing. Seven mutually other things obey the bare comparison rule and violate the attempted unconditional bound.

Depends on [P01](#p01), [A05](#a05).

## V01

**edition-map** · separate-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0b49eb63260b413613f7b46c55c70ae35fd457d9/1-obl-language/20261222-repo-obelisk-obl-foundations/EDITIONS.md) · Stage table, Blueprint through unified edition

Translation of a source uses its own edition, primitive inventory and execution rules.

A Blueprint operation, grammar production and implementation receipt are three different evidence objects. The edition map tracks their succession. Resolve a shared word against the pinned dictionary before composing proofs.

Depends on [N32](#n32).

## L01

**Lincoln-midnight-labels** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a384540448dfd77389afc26ca66091394d67d386/new/lincoln-notes/MidnightLabels.lean) · two_labels_do and one_does_not

Cases 0,1,2. Sender knows 0. Recipient has a subset containing 0. In order ask whether the case is 0 and whether it is 1. Send the first unforced answer or stop.

Forcing the first implies the subset is exactly {0} and hence forces the second. So send-first and stop suffice. The subsets {0} and {0,1} need different decisions. Rank two plus one overcounts the required labels here.

Depends on [F24](#f24), [G02](#g02).

## L02

**Lincoln-weight** · retired-rule · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a384540448dfd77389afc26ca66091394d67d386/new/lincoln-notes/README.md) · Weight.lean row

Conservation of count and sum of ways alone versus balance along each link as well.

Summing 1+w preserves the first two totals by linearity. The proposed counterexample to the stronger Pusey premise was withdrawn. A sum identity does not verify the extra link equations.

Depends on [F15](#f15).

## S01

**literal-comparator** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/79bfe904769aec16b5db19f439e9892041f678ad/algorithm-20261223/joint-closure/LEDGER.md) · H, J3–J6

All future commands and observations factor through endpoint grade permutation. Two reachable histories agree there and differ in anchored sign.

Induction on the next command preserves agreement along every word. No such word recovers the sign. A grade-only service may discard it, whereas adding a literal sign test splits that fibre.

Depends on [F22](#f22), [C29](#c29).

## R01

**ring-angle** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a6753514e259667a7bea97df8052f3367abaa8cb/framework-20261223/checks/RingAngle.lean) · only_an_angle, is_a_turn, with_a_mass

The specified real four by four step matrices B1 through B3, a commuting frame M and I=JK.

The stated commutant is a+bI. Orthogonality forces a²+b²=1. Further commutation with mass J forces b=0, leaving ±1. The matrices and the mass condition are separate inputs.

Depends on [P02](#p02).

## R02

**square-holonomy** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a6753514e259667a7bea97df8052f3367abaa8cb/framework-20261223/checks/RingAngle.lean) · round_a_square

Scalar complex links u,v on the integer square lattice. Compare two orders on every test field.

The difference is zero exactly when u(x,y)v(x+1,y)=v(x,y)u(x,y+1). Necessity follows by testing the constant one field, sufficiency by common multiplication. A ratio interpretation also requires nonzero links.

Depends on [R01](#r01).

## V02

**visual-data-contract** · separate-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/211fd31ef3c88f340b6bf17109c31e2c51b58968/deep-pass-20261222/visual-atlas/DATA.md) · Data dictionary, meta.js

A generated atlas page reads the pinned data modules.

The source scripts determine the plotted entries. A build time orders versions only. Importing that time as a dynamical parameter adds an assumption absent from the construction.

Depends on [V01](#v01).

## D02

**trace-selector** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bc00ef2adb48d228e5a8ef9c153ffd9eeef6ac7d/obl-20261223/DERIVATION.md) · §0 table, step 12 and Next.lean

The next act is a deterministic function of trace and is included among required present or future outputs.

Equal futures force the same next act by the empty continuation. Thus the quotient implements that selector. Removing the function premise allows idle and active histories from the same input.

Depends on [F22](#f22), [A07](#a07).

## T01

**Turok-BZ** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/512a5ba60cad6768e015ac127bd125a064c4fcc4/framework-20261223/checks/turok/joint-bill/README.md) · Bill table and cut_check

Two specific truth tables (2762,14) and (2761,25), seven answers, nine turns, XOR free and products charged.

Cut on a linear bit l. On each paired input f=f0 XOR l·D. The supplied subcircuits cost 1+1+6 and 1+4+4 products respectively. These are upper bounds for those tables, with no minimality claim.

Depends on [F17](#f17).

## V03

**program-status** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dfed0f6d37baf3ad25d46d5af52cd9fd939e981f/deep-pass-20261222/second-session/PROGRAMS.md) · How to read this file

A run reports satisfaction for a list of explicit prove or refute requests.

An empty list passes vacuously and certifies no requested fact. Count returned judgments independently of programs and distinguish the requested polarity from the verdict.

Depends on [N32](#n32).

## V04

**December-handoff** · separate-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/FRONTIER.md) · Is the process forced

Keep the December 28 handoff's execution, selection and scheduling premises distinct.

A possible action and its least sufficient record leave open whether it occurs. A deterministic choice rule is another premise. The handoff's P2 has the standing of a working assumption.

Depends on [A07](#a07), [D02](#d02).

## B17

**one-spare-product** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c3ed7036b6bb3d22e1719d94298d2c375dfec43c/new/fork-beal/after/rigid30/Pressure.md) · Theorem and Forms

k independent copies of the historical six cells. Free affine operations, previous-product reuse, sum of odd signs, k+1 products.

The source compresses the raw operand parts to 2k linear readings with arbitrary decoder and changed affine correction. Contraposition gives k+2 products for the stated irreducible layouts with only disclosed readings. A cost-preserving decoder is a separate demand.

Depends on [F24](#f24).

## D03

**Finster-crossing** · open · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2cba0d314083d138e7ad05c415373fe7d77c306d/new/open-exploration-20261228/finster/recovery29/README.md) · Opening and normalized shape law

Independent draws from one Hermitian four-dimensional population, inertia at most two of each sign, mean trace one, κ=7/172.

The normalized crossing L=0.94 corresponds at fixed unit trace to 47/2752. The two split-cost arguments leave the unrestricted iid optimum open. The count law for a finite complete place cannot supply this measure.

Depends on [D01](#d01).

## O02

**joint-parity** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bedf8ac9baff6e9af5736346cb8a198bada58865/new/report-parity/README.md) · Opening AND example

One probability law supported on the opposite-answer gaps 01, 10, 11 for AND. Ask the two coordinates and their XOR.

Each gap makes exactly two questions odd. Expectations sum to two, which excludes three simultaneous halves. Uniform weights give three values of 2/3. Separate balancing laws change the quantifier.

Depends on [O01](#o01), [F15](#f15).

## Q01

**quaternionic-loop** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3687bb54eaa0ff327680ab4bec2ffc8454e1ddfb/new/quaternionic-descent/LOOP.md) · §1 and loop bound

One fixed handle per vertex in a common lab space on the same specimen, L≥3 edges, source grade distribution π.

If each maximum grade weight exceeds cos²(π/(2L)), the selected grades close. Equality can fail even for real rotations. At L=3 the strict threshold is 3/4. This statement alone leaves the central lift unresolved.

Depends on [R02](#r02).

## G04

**apex-matching** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/78cc9c69eaba7d1d61f6d39f283bf2037586ce49/new/apex-intrinsic/README.md) · Verdict and §1

Two endpoint matchings on the cycle of three intersecting projective pairs. Prescribe transport on each regular segment.

A mismatch obstructs global preservation of the star versus triangle distinction. The source exhibits polynomial dynamics with separation smaller than every power of depth. A finite-order separation bound and a through-apex act both require extra premises.

Depends on [G01](#g01).

## K06

**silent-pair** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7d0803f78d890c0866d0a17b9c0162e46bd82922/new/cold-start/Proof.md) · §1.1 and two acquisition contracts

Finite roles with symmetric zero-diagonal binary comparison table. Current-role turns and one fixed scalar tap. Separately permit ordered pair braids.

The first service targets observable futures, with offline size compilation. The stronger service learns the full table with one answer per unordered pair. Replacement between commands can preserve both records, so neither establishes individual continuity.

Depends on [F22](#f22), [K05](#k05).

## K07

**continuation-CT** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7d38eda279c3640ef6e23567fee118f00a62fa43/new/continuation/LEDGER.md) · CT2–CT4 and Proof §1.2

A fixed grade return. Compare command and tap addresses tied to slots with those tied to incoming roles.

The automorphisms used to identify matchings must preserve the service's addressed tests. Token erasure applies to the scalar projected evaluator. Signed, trace and literal-identity tests add observations.

Depends on [K06](#k06), [S01](#s01).

## H01

**first-error** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3d2b077294c46a07552092cd005253d56f445cdb/new/correspondences/16/Proof.md) · Model and proof obligation

Known start, specified deterministic path and prefix, a cut after each opportunity, exact first-error reporting and any required accepted successor class.

Conflicting next answers must have disjoint observation sets at that prefix. Otherwise the shared prefix and observation collide. Conversely decode the answer and required successor on each image and induct. A late distinction cannot repair the missed deadline.

Depends on [F15](#f15), [F22](#f22).

## H02

**deterministic-frame** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/906b027e0ab2a9d23849a20e2f9049f567698cbd/new/deterministic-acquisition/Algorithm.md) · Contract, Theorem 1

One hidden unordered orthonormal basis in a public binary dot chart of rank r. Completed trilinear scalar queries for one fixed product, at most T corruptions including repeats.

The source gives a deterministic uniform polynomial algorithm using O((r²+T)(1+log(2+r)/(1+abs(log((T+1)/r²))))) worst-case calls. The overlap return protects against corrupted prefixes. The bound excludes silence and changing products.

Depends on [F15](#f15).

## H03

**six-bin-calibration** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1de3bbdb966de3ddeae707baa2409192584df6bf/new/dynamical-grounding/README.md) · A calibration that succeeds in the wrong coordinates

Six-bin path law, ten independent launches, tap counts 3,2,3,2. Placement and preparation map unknown. Only differences released.

The reported 100 scalars permit 32 ordered placements. The extra third tap at tick four for launch 02 gives 15/256 and leaves 012 and reflected 432. Candidate 013 gives 1/64. A known preparation promise changes the ambiguity.

Depends on [F15](#f15).

## H04

**aggregate-turn** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Action.md) · §1

Separated binary space, invertible alternating B, elementary basis F. Aggregate by XOR of all site differences on identical copies of x.

Summing v_i times B(v_i,x) gives L=FFᵀB. Right multiplication of F by an orthogonal matrix preserves L. A competing basis must separately meet the positive generation promise. Spanning alone does not establish it.

Depends on [P02](#p02), [F15](#f15).

## X01

**endpoint-amplitude** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a7402301342978c36ee6fc815b5619374eb77fa6/new/paper-frontier/04/README.md) · Opening and dictionary

Centered rectangle endpoint model, side N, matching size j, endpoint-only correlation and the stated low-degree approximation.

The source places the amplitude transition at 1.604301090316496√N. Its conditional circuit argument covers a restricted class. The matching norm estimate alone gives no unrestricted hardness statement.

Depends on [F15](#f15).

## X02

**endpoint-transfer** · open · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8c95d95bc14fc9c6fee22a826e8e57540a87ff93/new/paper-frontier/06/README.md) · Result and claim ledger X7–X8

Same threshold scale, joint zero-outside-minor transfer on centered tensors. Distinguish one circuit from uniform high-degree control.

The reported constant circuit cosine tends to 0.704997… at threshold. The worst-case RMS loss grows as exp((0.55225434…+o(1))N) at the interior peak. Unrestricted hardness above threshold remains open.

Depends on [X01](#x01).

## H05

**rational-folds** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4a31d20d19b1b2e3157da74bcbd092e6478b5cb5/new/field-acquisition/README.md) · Opening and THEOREM

Original six primes, integer ratio height minimized at the peak of the specified strict ten-read construction.

The reported minimum 114841 falls to 449 with arbitrary outside odd primes and inverse leaves. Those extra operations change the feasible set. A least label count does not minimize this height.

Depends on [F24](#f24).

## H06

**signed-deadline** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4345eb0d72ae2cc003f3b0ee25310af34ecaeeeb/new/discovery-expend/RAW.md) · Horizon seven

Ten ternary readings on the stated 4320 signed states, supplied actors and uniform mean turn count. Equality at mean 398/135.

The first four turn populations are 4320,4320,2080,1152. Turns five and six sum to 864 with 576 to 640 paying for five and none for seven. The sum 12736 gives the stated mean. The sixth population is positive even at the largest fifth population.

Depends on [F22](#f22).

## H07

**forced-join** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b1f7e2ec392e21466b259a851f48f22c0c52b80d/new/forced-joins/LEDGER.md) · FJ2, Proof §1.3

Connected component under the ledger's positive recipes and substitution rule, equality of recipes retained.

Preservation or total collapse holds componentwise. A final positive pair rules out a past collapse only with this rule. A positive observation alone cannot forbid replacing a bearer.

Depends on [K06](#k06).

## X03

**Papers-24** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/910f216c6508c1d8d893a1273adf7b690dbf852c/new/paper-frontier/24/README.md) · Delayed acquisition row, Delayed.md

Twelve calls with certain grade, stable bank, singleton test chosen after storage, worst-case error.

The reported coherent optimum is 1/65026 with 255 dimensions required. Immediate classical reporting gives 1/510. Delayed tests and error tolerance make this a different task from exact reconstruction of the residual pair.

Depends on [C29](#c29), [F15](#f15).

## H08

**encounter-refinement** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/59f2bd8cb34dd9e3ff6ac54f28ef6b08d68d2fb8/new/encounter-boundary/Boundary.lean) · historical, route, transfer and signed

Parent ordered signed chart, net action and normalized signed product visible. Compare actor 32 with actors 46,218,41,14,250,212,221 on 96.

The seven-hit path ends at 242 and agrees with the one-turn map on the basis. The signed numerator has coefficients 8 at 0 and 520. Dividing by the six extra square-root-of-two factors recovers the one-turn normalized product. Thus neither action nor this product determines hit count.

Depends on [P02](#p02), [S01](#s01).

## H09

**cube-geometry** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/205315ff8f069cc7f62ba44630e46e5d85cb8e47/new/geometry-identifiability/README.md) · Opening verdict

Five common sites, selected contact network, moving quadratic reader, pure braid and mandatory restored release on eight places.

Three reported geometries agree on the service. Disclosing all one-hop turns including exclusions forces cube shape in the cube instance and leaves eight site sets. Unique isomorphism type need not select labelled residents.

Depends on [H04](#h04).

## M01

**electrical-contract** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/73fd9f6972ea44f7c7232a5bbee6f8a3658020a4/new/multiscale-learning/06/ELECTRICAL.md) · What follows from the copper

Specified Gerber and drill interpretation, healthy shunts and relays, arbitrary two-bit destination throws. Check static connectivity and both read banks.

The stated 25728 cases count control configurations with repeats. Connectivity and a Rust turn table do not certify timing, source faults, a fabricated board or an actual occurrence.

Depends on [P02](#p02).

## H10

**network-squares** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f48b453b4edbb04413d2e150b329df182f49ff0/new/network-holonomy/Bridges.md) · Which end meets and Do the local squares close

Connected graph, fixed root identification, invertible edge identifications and a common endpoint convention.

Transport along a spanning tree fixes every vertex. Each chord must agree with the induced transport. Necessity follows by composition and sufficiency by checking all remaining edges. Three binary flips on a triangle each pass locally and jointly reverse the root.

Depends on [R02](#r02), [Q01](#q01).

## H11

**noisy-frame** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4b1e1e26273c38be3e051f0f6b493ca8972523ed/new/noisy-acquisition/README.md) · Moment of commitment and Results

One committed reusable frame, free scalar choices, T globally damaged responses, randomized acquisition.

The source gives expected O(r²+T) calls. A source allowed to select after seeing operands need not realize a single installed frame. The expectation cannot replace the deterministic worst-case guarantee in H02.

Depends on [H02](#h02).

## H12

**switched-handles** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/150b92eb19b4992ca7ecbb65a1ac513e51357989/new/blueprint-obligation36/cover/COVER.md) · Contract and exact test

Same launch, either shared or independent handles, ordinary turns, visible addressed old and new values, no mirror writes.

Transcripts agree iff every maximal run preceding a switch returns to launch. At a switch the untouched replica is still at launch, so any deviation is observed. A closing run restores the induction invariant. The final unswitched run has no return obligation.

Depends on [P02](#p02), [K05](#k05).

## H13

**five-port-law** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6e20066f17a1100b3145adb66fe0b80022305eda/new/operational-geometry/README.md) · Opening obstruction

Common comparison and production law, live response, exchanged pair and updates that sense and write through the five supplied ports.

The two reported nonisomorphic geometries agree even for nonlinear processing of these readings. A shape selector based on that record would violate F15. The complete locality menu in H09 discloses additional exclusions.

Depends on [H09](#h09).

## H14

**PairFold-taps** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5e321d414edfab3c9485c40e4e714b1594592055/new/paper-frontier/07-walk/README.md) · Decision and proof table

Six bins, four mandatory ticks, three fixed cuts, freely negotiated locations. Maximize the minimum singular value.

The reported optimizer is 023 / 02 / 023 / 23. For installed 012 changing the final 01 to 12 improves conditioning. This objective assumes selectable addresses and cannot infer the hidden calibration in H03.

Depends on [H03](#h03).

## H15

**real-controller** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32f1c7e786895c5ba296b742963f89bc3bff7778/new/paper-frontier/21/README.md) · Opening and Eight.md

Real orthogonal controller for all six charts with one action per transition, inverse reversal and negative square return on every input.

The reported sharp real dimension is eight already requiring more than four on charge zero. The signed construction supplies both charges. A square condition on one state alone would weaken the lower-bound hypothesis.

Depends on [R02](#r02).

## H16

**PairFold-cancellation** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/eab1758a1b502b39b4dc5149404ce096115be01c/new/paper-frontier/08/README.md) · Opening and exponent rule

Fixed atom count, original installed left cuts, exact continuous read count, independent binary trials, waits of order n² permitted.

The reported powers of n in trial cost are twelve for three atoms and sixteen for four. The source stops the explicit cancellation calculation at four. This is a sampling price with a changed deadline.

Depends on [H14](#h14).

## M02

**closed-performer** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8efad42c590300bace8d34329f004fb8d9d4a124/new/correspondences/24/Closed.md) · §1

One repeated linear isometry, preserved sharp inputs a,b, sharp XOR answer, finite private space M of unchanged dimension. No other output.

Each input sector factors as the fixed data and answer times a map U_ab of M. Inner products are preserved within that sector. Equal finite dimensions make each U_ab unitary. No equality across sectors follows. A discarded system breaks this inference.

Depends on [A04](#a04).

## M03

**loaded-turns** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/03e2c2557798a53a9752c952459ec48ace935b97/new/protected-realization/device/CONTINUATION.md) · Raw mode and continuation.py

Specified circuit register allocation, clean auxiliaries, data positions 24 through 27, permitted loaded turns.

The two-branch proposal uses 28 ions. Its continuation reserves a clean additional site at position 28. A reusable circuit must restore its promised inputs. The design supplies no experimental execution record.

Depends on [C25](#c25), [A07](#a07).

## H18

**return-wiring** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6f95c3d986176a3e70dc7fa84e260a01eb521373/new/reuse-rigidity/README.md) · Complementary launches

Two qualified reciprocal phases with the same transfer, fixed XOR wiring and accessible live contributions.

Complementary launch responses can force equal forward and return profiles under the source panel. Individual identity additionally needs persistent unique representatives or an actual identity test. Equal profiles cannot exclude indistinguishable substitutes.

Depends on [H04](#h04), [H12](#h12).

## H19

**simultaneous-residence** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cf2eac38bae8aa5ce4afc9d37e02a7310ed98fb9/new/shared-evidence/Contact.md) · D1

Even rank above four, nonzero w, binary dot product g with characteristic vector u. Require four pairwise B-positive columns in one orthonormal frame summing to w.

Require even w distinct from u and odd p with g(p,w)=B(p,w)=1. On the common kernel of g against u,p,w and B against p,w both restrictions must be nonzero. Pick a outside both radicals, then b pairing to one under both. The other columns are p+w+a, p+w+b and p+w+a+b. Completion uses the nonalternating complement criterion in D1.

Depends on [H04](#h04).

## H20

**site-binding** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/91eb665ace07d58bde5d238b1f445ea17c336891/new/site-binding/Binding.md) · §1

World includes actual connections, permitted substitutions, selected frame, cuts and release policy. Only released R is available.

Apply F15 independently to value, changed occurrence, elementary membership and pinned graph shape. Duplicating a bearer and allowing substitution at equal released values breaks occurrence recovery without changing value recovery. This countermodel requires substitution to be admissible.

Depends on [H13](#h13), [H18](#h18).

## H21

**source-continuity** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3301c195d42ec1182eed06be04000df275b70c92/new/source-continuity/LEDGER.md) · SC1 and SC2

One positive plane with possible bearer assignments. Separately extend by the stated silent pair and synchronized braid.

Two effective implementations can agree on every ordered grade. The extended example has six reachable classes and the three-phase record loses one parity bit. Supplying silent storage changes the admitted cases.

Depends on [H20](#h20).

## H22

**turn-closure** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/01cb11a561de9da01ace41bfe89e7c2062d081c5/new/turn-closure/LEDGER.md) · TC1–TC3

Joint substitution and the ledger's fixed-leaf terms. Prescribe one table and a nonzero coefficient response.

The compiler charges one turn per possible pair for this selector. The general product reconstruction retains the stated ternary affine and duplicate exceptions. Dropping functionality does not remove the joint substitution hypothesis.

Depends on [H07](#h07).

## M04

**integer-passivity** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7b299b75973a481971bf53de8850fd20e050277d/new/vacuum-continuum/selection/PASSIVITY.md) · §1, first equivalence

Even charged path, finite fermion occupation representation, score A=dΓ(H) with no zero modes. No positive gain from any integer insertion or removal.

Homogeneous quadratic gains extend the sign to rational and then real packets. Mode gains E(1−p) and −Ep force positive score modes full and negative modes empty. Commuting tests leave one joint line. Without removal the full state passes, without insertion the empty one passes. Edit resistance is supplied.

Depends on [P02](#p02).

## C30

**Core-XXX** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ea5460784431c84698c8910cd62d141d6bac1727/new/joint-acquisition-frontier/core-concordance-v1/OPTIMAL-CHARGED-CENTER-ACQUISITION.md) · Panel and deletion witnesses

One stable full pair of 119-bit alternating residues. Each common grade returns two full vectors. Use the agreed-sign charged menu with maximum of standalone chart prices.

Fourteen settings suffice. Thirteen leave at least two bits per chart. Of 18304 candidates the tariff-six span has rank twelve, so 92 is optimal with the exhibited panel. This prices selection only.

Depends on [C29](#c29), [U01](#u01).

## C31

**Core-XXXI** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ea5460784431c84698c8910cd62d141d6bac1727/new/joint-acquisition-frontier/core-concordance-v1/COHERENT-SHARED-INPUT-ACQUISITION-8.md) · Common isotropic argument and pair oracle

Exact identification with a coherent shared arbitrary low input, clean XOR into both response registers, known processing free.

Eight queries are necessary and sufficient by simultaneous isotropy and the full-rank character obstruction. The host replay checks small enumerations and the fixed witnesses. Coherent input availability is a premise.

Depends on [C29](#c29), [C30](#c30).

## C32

**Core-XXXII** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ea5460784431c84698c8910cd62d141d6bac1727/new/joint-acquisition-frontier/core-concordance-v1/PHASE-REFERENCE-AND-COHERENT-CENTER-ORACLE.md) · Phase averaging and echo

Fixed unknown independent input phases, one source, forward requests. Separately allow the true adjoint, clean copying of basis responses and fresh work.

Exact identification requires fourteen forward calls. Compute, copy and apply the actual adjoint to clear phases at two invocations per clean call. Repetition can double a nuisance phase.

Depends on [C31](#c31), [F09](#f09).

## C33

**Core-XXXIII** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ea5460784431c84698c8910cd62d141d6bac1727/new/joint-acquisition-frontier/core-concordance-v1/RESTRICTED-NATIVE-MENU-QUERY-COMPLEXITY.md) · Graph obstruction and catalogue bound

Clean coherent vector calls restricted to the sixteen installed basis types. For the separate counting bound allow a larger selectable set.

The obstruction across all four character shifts gives fourteen calls. Forty-three omitted pairs still work. At least 409 input types are necessary for eight calls under the separate menu bound. Sufficiency does not follow from size.

Depends on [C31](#c31), [C32](#c32).

## C34

**Core-XXXIV** · finite-carry · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ea5460784431c84698c8910cd62d141d6bac1727/new/joint-acquisition-frontier/core-concordance-v1/MOD-FOUR-CARRY-NONLINEAR-COMPILER.md) · Carry law and cost proof

Charged axis s in the hyperbolic chart, comparison covector L with support size h equal to that of s. Set e to one for identical supports, zero otherwise. Free binary linear work and one shared product layer.

Minimum h−1−e+floor((h−1)/2) products. Differences span h−1−e dimensions killed on projection by L. The remaining form has twice the stated floor as rank. Elimination attains both parts. Sixteen maps cost 142 products per chart.

Depends on [C29](#c29), [P02](#p02).

## C35

**Core-XXXV** · finite-carry · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ea5460784431c84698c8910cd62d141d6bac1727/new/joint-acquisition-frontier/core-concordance-v1/JOINT-CARRY-AND-NATIVE-PRODUCT.md) · §§1–3 and core36 fixtures

Shared original low input, two independent chart highs, one product layer for both output families. Separately prepare grades (1,2), (192,8) and fresh 48.

Across the sixteen axes the sum of minima is between 241 and 255. Axes 2,3,8,11 meet their lower bounds. Three grade turns write 58 for true and 48 otherwise, restoring both operands. An arbitrary output preload changes that contract.

Depends on [C34](#c34).

## C36

**Core-XXXVI** · finite-signed · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/603536988ea037805b24171f42bbd5e41a85f7bd/new/joint-acquisition-frontier/core-concordance-v1/SIGNED-NATIVE-PRODUCT-AND-TRIT-MEMORY.md) · §§1–4 and core37 fixtures

Ordered skew-word sign convention, signed inverse quarters, calibrated positive grade 1 and addressed operands. Initialize at 48.

Six quarters increment the trit 48,49,58 exactly on a true product. The first write cancels unknown operand signs. After three increments the relative sign change is the XOR of the second and third operand parities. A grade-only record can therefore lose one bit.

Depends on [C35](#c35), [A08](#a08).

## C37

**Core-XXXVII** · finite-signed · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8cb5bec875bb20b30e8f8a2ec1abb307a3e0d5d0/new/joint-acquisition-frontier/core-concordance-v1/NATIVE-SIGN-CLEAN-BOOLEAN-COMPILER.md) · §§1–3 and core38 fixtures

Initialized distinct addressable slots, (48,49) encoding, known signed catalogue from eight productions, true inverses, fixed schedule, scratch and separate one constant.

Three length-three transports are shortest within the 88-grade common supply. NAND costs at most 21 attempts. Clean computation of N gates with m copied outputs costs at most 42N+18m after preparation. Fixed local truth tables give the reverse Boolean simulation.

Depends on [C36](#c36), [K03](#k03).

## C38

**Core-XXXVIII** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8cb5bec875bb20b30e8f8a2ec1abb307a3e0d5d0/new/joint-acquisition-frontier/core-concordance-v1/MINIMAL-CHART-PLACEMENT-AND-COHERENT-HYPERPLANE.md) · Installation and hyperplane theorems

Allow the span of all identical placements plus r independent differing placements modulo it. For coherent sufficiency allow every superposition in that span with clean phase.

The 1920 common placements span rank twelve. For r from zero to three the displayed installations leave 12,6,2,0 joint bits invisible. The third gives the hyperplane orthogonal to 63. A simultaneous isotropic plane containing that covector gives eight clean queries.

Depends on [C30](#c30), [C31](#c31), [C33](#c33), [C37](#c37).

## U02

**signed-occupation** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d458379c3c9c620e3b6c0eec6956df2810012f6e/canonical/MIXED.md) · Proof steps 1–5 and hyperplane construction

Independent stable arbitrary phases by low input, coherent choice of forward, actual adjoint or idle, same pair. Full input or any synthesizable hyperplane.

Fourteen calls are necessary and sufficient for exact identification. Averaging groups terms by signed occupation. Projecting away unmatched inputs bounds the surviving ranks, missing a character below fourteen. On a hyperplane one more covector pairing to one in both inverse forms gives the matching panel.

Depends on [C32](#c32), [C38](#c38).

## U03

**signed-carry-oracle** · finite-signed · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d458379c3c9c620e3b6c0eec6956df2810012f6e/canonical/SLOTS.md) · Transfer table and four-step proof

123 addressed roles, fixed calibrated basis actors, true inverse, encoded low and high inputs, preloaded answers, three prepared temporaries and a prescribed axis.

Both carriers implement clean XOR of both chart outputs with signs restored. Signed R transfer tolerates unknown product sign. Across all sixteen axes the R schedules cost 141426 in E and 148286 in U. No physical inverse or scheduling law is inferred.

Depends on [C34](#c34), [C35](#c35), [C36](#c36), [C37](#c37).

## U04

**persistent-oracle** · open · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d458379c3c9c620e3b6c0eec6956df2810012f6e/canonical/SLOTS.md) · Costs and scope

A live source implementing an unknown chronological lift word. Demand the XXXI oracle on the repaired XXXVIII hyperplane, including relative phases and reusable private state.

Construct or obstruct the calibrated coherent interface from actual source access. A phase on just one input leaves every basis report unchanged. Reusing a symbolic permutation alone cannot rule out this countermodel.

Depends on [U02](#u02), [U03](#u03), [A07](#a07).

## K08

**all-panels** · lean-panel · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c3ed7036b6bb3d22e1719d94298d2c375dfec43c/new/fork-beal/standard/AllPanels.lean) · not_in_P_iff_all_panels and separation_iff_opposite_pair

Binary questions over BitString, reconstructed collision score and the archived ClassP definitions. Add NP-completeness only for the separation equivalence.

Outside P iff every finite panel of P questions admits an opposite-labelled collision. A separating panel supplies finite support and closure. Inside P the singleton panel of the target suffices.

Depends on [K01](#k01), [F15](#f15).

## N05

**certificate-replay** · lean-panel · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6dce6abc1ec704c05616afd2e24ae27e0dc4fa9a/canonical/tools/certify.py) · certify and the pinned panel replay

Locked Rust build with stand-in Space and receipt, reconstructed PanelReplay and re-exported StandardReplay in Lean 4.36.0.

Seven conformance tests pass and the five generated certificates match the archived bytes. Closure also certifies. These claims concern the reconstructed imports and the generated instances.

Depends on [K08](#k08), [N04](#n04).

## N06

**batched-controller** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7678482988278b5fe3caa4ec567aa2c4b29379af/new/blueprint-reciprocal32/native/Controller.obl) · r2542 and final covers query

The explicit 8192-case source, 15 input columns and 2823 total reads built by pointwise XOR and AND. Batch evaluation followed by full-case comparison.

r0 fails to cover r2542. Rows 0 and 28 witness a collision and two answer labels suffice to repair it. Row batches preserve all reads by induction. Global covers must run after reassembly.

Depends on [F15](#f15), [N04](#n04).

## L03

**lasting-meaning** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f2e93d08d3e3d1eb831cec294b1d3391ffa53377/new/what-lasts/README.md) · lasting_iff and no_act_makes_lasting

n formal binary generators and an alternating comparison matrix A. Allow every generator as actor and positive products.

Exactly ker A is fixed by all acts, of dimension n−rank A. A hit product u+v cannot lie there since B(u,u+v)=1. Kernel sums need not be reachable as a single product.

Depends on [P02](#p02).

## I01

**profile-kernel** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4f8f4ffb5fa5bacd963b6026e313eb6ec48e1205/new/integration/Kernel.lean) · Hidden and kernel_iff

Connected spanning seed family admitting a finite exhaustive list. R is the radical and H its translations preserving the positive closure.

A difference d from identity is realized with invisible image iff d is linear, vanishes on R and has image in H. A radical-valued difference need not be a single produced grade.

Depends on [L03](#l03), [F22](#f22).

## I02

**hit-reader** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4f8f4ffb5fa5bacd963b6026e313eb6ec48e1205/new/integration/Readout.lean) · accounting and readout_iff

Connected spanning family with a positive edge. L additive to binary values. Count L of each actor on its hits by XOR.

The count telescopes to L of start XOR L of finish. The action on profiles determines it exactly iff L vanishes on H. The readout equivalence does not require the exhaustive list in I01.

Depends on [I01](#i01).

## I03

**oriented-sum** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4f8f4ffb5fa5bacd963b6026e313eb6ec48e1205/new/integration/Oriented.lean) · transfer and pair

Two finite event lists with equal reports in the oriented model.

Their center differences and leaf differences sum to zero. This equation alone does not fix the two components separately.

Depends on [I02](#i02).

## I04

**star270** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4f8f4ffb5fa5bacd963b6026e313eb6ec48e1205/new/integration/Star.lean) · fails270 and outputs270 with Six.twin

Use the exact star270 list and the two specified words starting the second component test at 1.

All listed first components agree but the second outputs are 35 and 19. Any readout through that list fails on this pair.

Depends on [I03](#i03).

## I05

**active-vacuity** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6dce6abc1ec704c05616afd2e24ae27e0dc4fa9a/canonical/proofs/recheck.json) · ObeliskRepair, original_active_impossible and computed_three_effect_trace

In the original model an active action removes residual even on the universal region. The repaired signed rational model distinguishes inward, outward and pause.

The original active premise is impossible, making the decrease implication vacuous. The repaired witness has measured values 4,2,3,3. The proof on one model cannot license the other's premise.

Depends on [F16](#f16).

## I06

**continuous-gap** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6dce6abc1ec704c05616afd2e24ae27e0dc4fa9a/canonical/proofs/recheck.json) · Certificate, gap_hasDerivAt through gap_integrableOn_Ioi

Real gap q₀ exp(−kt). Assume positive k for the tail and positive q₀ for positivity.

The derivative is −k times gap. The tail tends to zero and is integrable on each right ray. This is an analytic model with a supplied real parameter.

Depends on [I05](#i05).

## I07

**path-deletion** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6dce6abc1ec704c05616afd2e24ae27e0dc4fa9a/canonical/proofs/recheck.json) · Deletion, witness

Symmetric irreflexive comparison, a successful path from p to r with no run from r back to p in the declared service.

An actual step of the given path fails Local. The witness includes the prefix and suffix runs. This is stronger than merely exhibiting some conflict elsewhere.

Depends on [K05](#k05).

## I08

**cyclic-lift** · finite-signed · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6dce6abc1ec704c05616afd2e24ae27e0dc4fa9a/canonical/tools/cyclic.py) · run, compare HelixTail blob 938e5e2c72c5bff648f23d4ee17b5c46efa63bd8 lines 4361–4374

Binary two-site symplectic grades, four signed Pauli generator images, complex unit phases mod four, one generator at a time.

Each of 720 grade maps has a signed lift of the same order from one through six. Of the 11520 sign choices 3735 fail at first grade return. This enumeration makes no simultaneous section claim.

Depends on [C26](#c26), [C27](#c27).

## E02

**Ellis-107** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/277a99cd23dd94c9e199f125dbd52776b8701200/framework-20261223/closure/where/README.md) · The answer and full places

A complete mutually other family in the source's cell model, with the given full-set and representation premises.

Membership records have even support and comparison is the parity of the intersection. Expanding one place to three in a new cell does not supply a unique physical adjacency.

Depends on [E01](#e01), [L03](#l03).

## E03

**Ellis-108** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b9d6e73654e339704e12a6fb5e7161160a8a344e/framework-20261223/closure/far/README.md) · The answer

Fix a family of binary facts evaluated at places. A separation costs one per changed fact.

Hamming distance on the records gives a pseudometric on places. The detour excess is twice the number of coordinates changed on both legs. It is a metric exactly when records separate places. Neither isotropy nor a Euclidean continuum follows.

Depends on [E02](#e02), [O01](#o01).

## D04

**recount** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f3aec957aec1886b4e92fe97a166265b383734a0/framework-20261223/closure/recount/README.md) · one_link and two_places

Finite two-place tables in the cited link search, with the recorded completion limits.

Fourteen of fifteen listed link recounts agree. The 3,3 share search did not finish in that run. Agreement on the other links leaves this one unresolved by this check.

Depends on [D01](#d01), [E02](#e02).

## V05

**shared-i** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b9af7141fe8e0da57514a1e52d1509e8e598dded/obl-20261223/contact/SPAREPAIR.md) · Review and counts

Eleven signed programs, a spare real operator J squaring to minus identity and commuting with the addressed questions.

The source reports 2714 satisfied requests with either global orientation and 55 failures on dropping J. The odd-power sign read absent here can distinguish orientations.

Depends on [N32](#n32), [S01](#s01).

## Q02

**token-budget** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/236c9cc40029cc090cbb85f050a9f84540c22e7e/new/quaternionic-descent/TOKEN.md) · Exact minimax theorem

Arbitrary preparation and effect on a 16-level body and private reference with c classical blocks of dimension k in 1,2,4,8,16. Honest pass at least p. Replacement preserves the reference marginal with mutual information at most b bits.

With N=k min(16,ck) the reported minimax false pass is p times the largest u in [1/N,1] with binary relative entropy D₂(u‖1/N) at most b. For N=1 take u=1. The budget itself needs independent evidence.

Depends on [A07](#a07), [H20](#h20).

## Q03

**hidden-anchor** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b84c4eef7eb3814eacf2364d138c9019d543bf6c/new/quaternionic-descent/ANCHOR.md) · A derived anchor with one port

Installed 16-level carrier, fixed unitary, total participating hidden dimension at most sixteen. Private native grade randomization yields a specified pure visible output with true probability h above 15/16.

The source forces a complement of dimension sixteen and bounds transfer into it within half diamond distance 16(1−h) of a unitary for the same hidden marginal. This test destroys the original visible payload.

Depends on [Q02](#q02).

## H23

**width-penalty** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/64d66c44416c2962a80f2f14241051ec7bfaadcf/new/field-acquisition/PENALTY.md) · §1

Public linear menu and deadlines, same sensor, worst-case placements, pointwise restoration. Compare width r to saturation at 2r−1.

The largest turn increase is r−1 at odd r≥3 and either r−2 or r at even r≥4. Admitting new placements changes the worst case. Padding a known embedding does not realize that penalty.

Depends on [H01](#h01), [P02](#p02).

## H24

**actor-menu** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cdcc8ff7a7a85ff5bc1f87ab6f54ca42ae860526/new/discovery-joint/MENU.md) · Theorem and qualifying triples

Keep the signed discovery service, reader, identity demand and fixed state. Charge a unit per reading or turn, with one new actor also at unit cost.

Exactly nineteen of 112 extra actors reportedly drop the optimum from 25 to 24. All 120 together cannot beat 24. Charging construction of the extra actor changes the comparison.

Depends on [H06](#h06).

## I09

**two-write-message** · open · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4f8f4ffb5fa5bacd963b6026e313eb6ec48e1205/new/integration/report-34/README.md) · Opening and theorem ledger

Two-write service with minimum persistent memory and unrestricted message dimension Q.

Reported bounds are 19≤Q≤64. At Q≤32 each individual slot loses all readable sharp questions. A construction or impossibility at five qubits is still needed.

Depends on [A10](#a10).

## M05

**board-product** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e43d3a56dbab9b3667d4c10c8146d8b6fe0dfe6a/new/multiscale-learning/06/THEOREM.md) · Comparison and paid support

Three grades u,v,w with x=B(u,v), y=B(u,w), t=B(v,w). Turn u on v and use raw B.

Replacing v by v+xu preserves x,y and sends t to t+xy. This writes into a comparison. For later recovery of p=xy and d=t+p all four words are needed. The code (p,d,p+d) repairs a known deletion. Received 100 is consistent with one flip from three codewords.

Depends on [P02](#p02), [M01](#m01), [C35](#c35).

## M06

**six-contacts** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9eca16ac13b479956596329833822e3af921158d/new/correspondences/25/README.md) · Six, Five and Source

Stationary closed hidden qubit, signed pair gates and measurements, fresh paired ancillas, feedback and heralding before touching payload on failure.

The source gives six necessary and sufficient contacts per universally sound trial, success 1/17 independent of memory and at most 70 contacts in expectation by early rejection. This compares a different resource from six signed quarters.

Depends on [M02](#m02), [C36](#c36).

## H25

**triangle-sheets** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/45d3e0b11c94eedf3f4a1bf50b74d235b630e026/new/paper-frontier/22/Sheets.md) · Theorem 22.1

Active charge-zero arena of 1195 commissioned pairs, negative square return as maps, positive finite dimension, reversible linear maps in characteristic other than two.

The reported dimension is divisible by four, with even Jordan block counts for each size and matching negative eigenvalues on linked triangles. Endpoint equality without the map sign allows scalar identities.

Depends on [H15](#h15).

## H26

**four-or-eight** · open · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2d3a0f555d45c6325e09cc6af9446ece7567040a/new/paper-frontier/22/README.md) · Opening, Complex and Alternating

Drop orthogonality but retain the active signed map requirements over the reals.

Eight is achievable and four remains open. Complex orthogonal dimension four is excluded in the source. An unrestricted linear controller need not preserve a positive inner product.

Depends on [H25](#h25), [H15](#h15).

## H27

**odd-grid** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/35c52cc6a1a3683c49d8b24bd98bdab3fa15fbc7/new/track-t/passive/PREFIX.md) · Theorem and §1

Passive grid n=2m+1≥3, order k=n+1−t with 0≤t≤m and sᵢ=(gcd(2i+1,n)−1)/2.

The shortfall from n+k(n−1) is bounded by the sum over 0≤i<m of max(0,sᵢ−t). At primes every sᵢ vanishes, giving the maximal staircase on this range.

Depends on [A14](#a14).

## H28

**tower** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0c413b745298848ec08b7a92a9e7cbf4223b3b13/new/track-t/passive/TOWER.md) · Theorem and tower.py

Same passive grid at n=p^a for fixed odd prime p.

Maximal growth is reported through n+1−t(p) with t independent of a. For 3,5,7,11,13,17,19 the finite certificates use t=2. These constants do not settle every intermediate rank.

Depends on [H27](#h27).

## A15

**first-mover** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/479904b6f2ffff877f056d3c17cc427059ed5bdd/new/act-identity/READERS.md) · Opening diagnostic

Binary diagnostic f additive on actual positive products. A total order has an earliest act with f=1.

This act cannot have two earlier positive parents, since exactly one parent would already read one. Nonempty finite support suffices. Total order alone allows infinite descent.

Depends on [A12](#a12).

## A16

**installed-successor** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7678482988278b5fe3caa4ec567aa2c4b29379af/new/blueprint-installed37/REPORT-37.md) · §1 and construction

Specified dynamic local stations with effective contacts on common or separate residents. Allow arbitrary silent offers.

A unique effective successor on a common resident does not force progress. Indefinite silent offers can follow one hit. Distinguishing separate residents by continuing effective moves therefore requires an engagement premise.

Depends on [A07](#a07), [D02](#d02).

## A17

**whole-change** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f2ed104814e688e6263467f8389e148dd897cde7/new/whole-change/README.md) · The result in three readings

A separated binary profile space and complete linear comparison panel. Ask if a third distinct grade can preserve every comparison on which two endpoints agree.

In the quotient by the endpoint difference the proposed intermediate differs from both. A separating linear functional descends there and pulls back to a probe equal at the endpoints and different in between. The result allows implementations with intermediate states.

Depends on [A12](#a12), [E03](#e03), [C36](#c36).

## N07

**pruned-decoder** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/df013a21a352b3b93d6098cbbb0c1d093335dc01/canonical/proofs/SparseDecoder.lean) · full_empty, prune and correct

Arbitrary finite read list, Boolean answers, a present input row, and every row agreeing on the chosen reads has the same answer.

An empty subtree computes false. Omitting it preserves the original multiplexer function for all inputs. At a covered present row the decoder returns its answer.

Depends on [F17](#f17), [N32](#n32).

## N08

**center-synthesis** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/df013a21a352b3b93d6098cbbb0c1d093335dc01/canonical/tools/sparse.py) · compile_rows, center and controls

The two 120-row center banks, four requested output bits each, 224 read columns. Charge distinct shared XOR and AND gates.

Both compilations use 867 gates each. All twelve native checks passed. A contradictory duplicate row is rejected. The compiler runs externally.

Depends on [N07](#n07), [N04](#n04).

## U05

**common-words** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/198b2e35564876d7e778f97eb365906a791347af/canonical/SYNCHRONIZED.md) · Joint basis and native reconstruction

The actual repaired mod-four lifts, both grade returns, and the shared basis. Read both complete response vectors at the specified fourteen settings.

Common chronological words of length at most 94 span all 238 allowed coordinates. The response equations reconstruct both upper triangles. Every coordinate varies at the identity grade. The native program checks the zero case and this basis.

Depends on [C29](#c29), [C30](#c30), [U02](#u02).

## U06

**compiled-return** · finite-signed · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/198b2e35564876d7e778f97eb365906a791347af/canonical/SYNCHRONIZED.md) · Computing those observations

Given the returning word, signed cells, two zeroed work banks, calibrated references, preloaded answers, query and true inverse.

Alternating work banks and undoing all work after transfer computes both response vectors by XOR while restoring signs. The two seed paths pass full signed simulation in E and U. Knowing the word is extra access.

Depends on [U03](#u03), [U05](#u05).

## I10

**word-recovery** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/198b2e35564876d7e778f97eb365906a791347af/canonical/proofs/extended.json) · Identity 2955ede3472ecd22e72f2222115e3aa35a2460be, comparison and recovery

An additive module over the specified binary field and alternating bilinear B. A finite list of turns acts in written order.

The word preserves B on pairs and its reverse recovers the input. This is an unsigned claim.

Depends on [P02](#p02).

## I11

**orbit-mass** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/198b2e35564876d7e778f97eb365906a791347af/canonical/proofs/extended.json) · Identity, orbit

Nonnegative summable real weights with sum one, invariant under each permitted turn. The starting weight is positive.

The reachable orbit of that start is finite. Dropping positivity on the orbit removes this mass bound.

Depends on [I10](#i10).

## I12

**score-recovery** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/198b2e35564876d7e778f97eb365906a791347af/canonical/proofs/extended.json) · Closure cb8a829ecc923476aaaea31a3e5a10bb2ecb3510, from_scores

F and G are endomorphisms of the same row r. The scores of FZ, FFZ and GZ are respectively ±2, −1 and 0 in the specified signed table.

The row is (true,true), its refinement has NoPreferred, F is AroundX and the compiled word is AroundZ. The paired observation is injective.

Depends on [P02](#p02).

## I13

**conjugate-phase** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/198b2e35564876d7e778f97eb365906a791347af/canonical/proofs/extended.json) · Transport 0673c6f017c71431bb8673a683dce299a0d2fdef, physical_ambiguity and fixed_phase_family

An indexed family of Link values, the declared signed tests and real phase comparison, with a nonempty index for the negative witness.

Simultaneously taking opposites preserves both records. Comparison determines the phase family up to that reversal. A constant family at the example link changes the signed imaginary determinant.

Depends on [I12](#i12), [U04](#u04).

## I14

**integral-corners** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/198b2e35564876d7e778f97eb365906a791347af/canonical/proofs/Sixteen.lean) · corners_top and finite_generation, original blob 747752d0fe3ac897a9d99edbda5e85105e7f3692

The specified integer repetition quotient Read z on four-component bags, with the recurrence of Cover. Use the reduction version of Names.

Images of the sixteen binary masks including the empty one span the quotient over the integers. This is an upper bound on generators. One proof step uses explicit congruence.

Depends on [F17](#f17).

## C39

**Core-XXXIX** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/db41bf2f934db3c3b08a1a94af84eaf10092d2cb/new/joint-acquisition-frontier/core-concordance-v1/DIRECT-CHARGED-MENU-ACQUISITION-12.md) · Universal constructive proof and core39-direct-menu.js

Direct coherent selection among the 12160 eligible labels perpendicular to 15, with a clean shared read oracle.

A common isotropic four-space containing 15 has an annihilator spanned by twelve eligible labels for each character pair. Twelve calls suffice. The finite replay samples 1024 pairs. C40 improves the upper bound.

Depends on [C38](#c38), [C31](#c31), [C32](#c32).

## C40

**Core-XL** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/db41bf2f934db3c3b08a1a94af84eaf10092d2cb/new/joint-acquisition-frontier/core-concordance-v1/ELEVEN-DIRECT-CHARGED-CALLS.md) · Constructive all-character proof and core40-eleven.js

The same clean direct menu and eligibility radical H as C39.

Extending common isotropy to dimension five gives an eleven-space. A missing functional there would force a seven-space into a six-dimensional orthogonal complement or miss a charged coset. The optimum is between eight and eleven. Replay samples 2048 pairs.

Depends on [C39](#c39).

## C41

**Core-XLI** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/db41bf2f934db3c3b08a1a94af84eaf10092d2cb/new/joint-acquisition-frontier/core-concordance-v1/CHARGED-COMPARISON-METRIC-AND-INDIVISIBILITY.md) · Interval classification and core41-charged-metric.js

Count changed facts equally on the full catalogue and its 15 and 63 hyperplane menus, quotienting invisible profiles.

Nontrivial geodesic displacement pairs number 4, 2 and 4 respectively. The least positive detours are 4096, 3840 and 2048. For all generated comparisons A17 instead forbids an intermediate.

Depends on [C40](#c40), [E03](#e03), [A17](#a17).

## C42

**Core-XLII** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/db41bf2f934db3c3b08a1a94af84eaf10092d2cb/new/joint-acquisition-frontier/core-concordance-v1/MARKOV-ISOMETRY-AND-FORCED-GEOMETRIC-CHANGE.md) · Sections 1–3 and core42-markov-isometry.js

Charged transvections on dual profiles with invisible subspace K, and the three menus of C41 in that order.

Descent holds precisely when s annihilates K or its contact functional belongs to K. Isometric spans have ranks 12,13,11 and leave 12,6,20 joint residue bits invisible. Respectively 3,2,4 additional non-isometric directions are necessary and attainable.

Depends on [C41](#c41), [C29](#c29), [C13](#c13).

## C43

**Core-XLIII** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/db41bf2f934db3c3b08a1a94af84eaf10092d2cb/new/joint-acquisition-frontier/core-concordance-v1/MARKOV-RETURN-AND-QUATERNIONIC-REFERENCE-HOLONOMY.md) · Two-act formula and core43-return-holonomy.js

For z equal to 15 or 63 take v inverse to z under the pairing, and the displayed isometric s and s+v. Restrict to profiles annihilating v.

The composite adds (u·s)z. It returns the expression and flips the hidden bit on half the returned profiles, independent of section. Under the added coherent lift and normalized hidden trace the compression defect projects onto cross-subclass coherence.

Depends on [C42](#c42), [C16](#c16), [F09](#f09).

## C44

**Core-XLIV** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/db41bf2f934db3c3b08a1a94af84eaf10092d2cb/new/joint-acquisition-frontier/core-concordance-v1/QUADRATIC-RETURN-CHARACTER-COMPILER.md) · Quadratic law and core44-phase-control.js

Only pairs of individually isometric charged axes in the 15 and 63 repairs. Count pairs of attempts.

The control action is additive on W modulo v, giving 4096 and 1024 elements. A nonzero charged control needs one pair, a nonzero neutral one needs two. Half of the first group differs internally between charts away from return.

Depends on [C43](#c43).

## C45

**Core-XLV** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/db41bf2f934db3c3b08a1a94af84eaf10092d2cb/new/joint-acquisition-frontier/core-concordance-v1/COMPLETE-RETURNED-EXPRESSION-CHARACTERS.md) · Convolution and core45-complete-characters.js

Drop individual isometry and retain actual signed eligibility and Markov descent. To interpret phases supply a coherent label permutation and an X-odd reference.

At most two pairs generate all 16384 returned characters per repair. Off the returned sector 12288 or 15360 controls can disagree visibly between charts. The family does not supply mixing.

Depends on [C44](#c44).

## C46

**Core-XLVI** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/db41bf2f934db3c3b08a1a94af84eaf10092d2cb/new/joint-acquisition-frontier/core-concordance-v1/PRIVATE-ENTROPY-AND-INDEPENDENT-STORAGE-ANCHOR.md) · Spectrum and rank bound, core46-anchor-calibration.js

Known flat d=2^k state, 1≤k≤14, uniform private character choice, independent isolated reference with X-even mass α, independent hidden storage m≤d, unitary and rank-one reset test.

The mixture is α times the flat projector plus (1−α)I/d. The sharp success cap is α+(1−α)m/d. At m≤d−1 it is 1−(1−α)/d. Phase randomization alone fixes computational basis states.

Depends on [C45](#c45), [Q03](#q03).

## C47

**Core-XLVII** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/db41bf2f934db3c3b08a1a94af84eaf10092d2cb/new/joint-acquisition-frontier/core-concordance-v1/NATIVE-AFFINE-TRANSLATION-AND-PHASE-DUALITY.md) · Sections 1–4 and core47-affine-duality.js

Supply a neutral partner w with B(v,w)=1. Encode x perpendicular to v and w as w+x+Q(x)v.

The same paired words translate every neutral payload by its quotient label. A common complementary functional has zero candidates at 15 and 1024 common neutral partners at 63. A coherent intertwiner for the fixed characters needs flat Walsh magnitudes.

Depends on [C45](#c45), [C46](#c46).

## C48

**Core-XLVIII** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/db41bf2f934db3c3b08a1a94af84eaf10092d2cb/new/joint-acquisition-frontier/core-concordance-v1/SHARP-COMMON-PHASE-TRANSLATION-BANK.md) · Square-zero obstruction and core48-common-canonical-bank.js

Common linear translation and normalized phase comparison labels with the same nonsingular cross matrix in both charts. Coherent readout is an extra premise.

The difference endomorphism squares to zero and has rank two or four. The largest common pair count is twelve or ten respectively. Eligible labels attain both.

Depends on [C47](#c47), [C42](#c42).

## U07

**chart-repair** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/198b2e35564876d7e778f97eb365906a791347af/canonical/REMAP.md) · Necessity, direct realization and remap.py

Known chart, full common translation basis, directly eligible ordered comparison bank, common invertible cross matrix. Count addresses allowed to change with chart.

Exactly two changes at 15 and four at 63 achieve all fourteen coordinates with a fixed linear decoder. Requiring an identity raw cross matrix and directly eligible translations needs at least one more.

Depends on [C48](#c48).

## E04

**Ellis-558** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f2b192be668cde2f5475de1b3341c2349a4cbaef/framework-20261223/checks/Writer.lean) · pairs_have_two_sides, both_charges and it_writes

Intersection parity on finite sets. The writing fixture uses the given subsets of seven points.

Two disjoint two-point sets do not hit each other. Their union has size four. In the fixture it hits three disjoint pairs and each tell set hits exactly its indexed pair.

Depends on [E03](#e03).

## E05

**Ellis-562** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f2b192be668cde2f5475de1b3341c2349a4cbaef/framework-20261223/checks/BothAtOnce.lean) · light_splits, not_apart and tied

Finite real matrix G with transpose Gᵀ. Assume GᵀGw = q and Gᵀl = q.

The residual l−Gw lies in the kernel of Gᵀ and its squared norm adds to that of Gw. A factored complex two-input response has vanishing two-by-two minors. No law for moving charges follows.

Depends on [E04](#e04).

## E06

**Ellis-566** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/198b2e35564876d7e778f97eb365906a791347af/canonical/proofs/framework/SeesBoth.lean) · misses_one, misses_some, how_many and nothing_picks

An observed complex amplitude is a factor of norm at most one times the product of overlaps on omitted charges. Each such overlap has norm at most r.

An omitted zero kills the amplitude. With n omissions the bound is r^n. Acts touching at most two charges need at least half the number of charges to cover them. A fixed input cannot choose equivariantly in a fixed-point-free output swap.

Depends on [E05](#e05).

## E07

**Ellis-570** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f2b192be668cde2f5475de1b3341c2349a4cbaef/framework-20261223/checks/ForGood.lean) · told_stays

Two initial vectors with the same prescribed subsequent driving sequence and common linear isometry in the complex inner product space.

The norm of their difference is unchanged after any finite number of rounds. A detector limited to a region need not retain access to that norm.

Depends on [E06](#e06).

## E08

**Ellis-574** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/198b2e35564876d7e778f97eb365906a791347af/canonical/proofs/framework/Unwritten.lean) · only_less, stays and no_direction

A common unit vector acted on by two complex linear isometries. For the inverse case use equivalences.

Absolute overlap cannot exceed its initial value one. A common isometry preserves the inner product under iteration. The bound also holds for inverses, so it does not select a time direction.

Depends on [E07](#e07).

## E09

**Ellis-578** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f2b192be668cde2f5475de1b3341c2349a4cbaef/framework-20261223/checks/SeenFar.lean) · Least, bends_down and never_stronger

The real function g attains the minimum of a(v)+s b(v) over states for every real s. Separately take k positive and p nonnegative.

The minimum is concave. The reciprocal 1/(k+p) is at most 1/k. A specific measured coupling is outside this implication.

Depends on [E05](#e05).

## E10

**Ellis-582** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/198b2e35564876d7e778f97eb365906a791347af/canonical/proofs/framework/GrowsFar.lean) · none_from_none, full_at, twice and long

Assume k−b log L with b positive and L positive. For the scale estimate assume b≤1/16.

Its zero is exactly exp(k/b). Doubling k squares this length. The unit-coefficient scale exceeds 60000 under the additional bound. The logarithmic law and production of mass are separate questions.

Depends on [E09](#e09).

## C49

**Core-XLIX** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fd67121c48210eade8cf57982dc80eb46d98eca2/new/joint-acquisition-frontier/core-concordance-v1/OPTIMAL-FOUR-SIX-NATIVE-ADDRESS-CALIBRATION.md) · Sections 1–3 and core49-address-calibration.js

Implement the unique comparison correction on the entire quotient in the selected chart. Charge each attempted transvection.

The map I+A preserves the eligible catalogue. Its difference from identity has neutral image of rank r. An axis span of dimension m needs m≥r+1 and k≥2m−r attempts. Commuting constructions attain four and six.

Depends on [C48](#c48), [U07](#u07).

## C50

**Core-L** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fd67121c48210eade8cf57982dc80eb46d98eca2/new/joint-acquisition-frontier/core-concordance-v1/INTRINSIC-CHART-SELECTOR-FULL-PAIRED-BANK.md) · Differential paths and core50-intrinsic-selector.js

Issue one common sequence to implement identity in E and I+A in U on the quotient. Use only actual eligible charged axes.

Edges silent in E and hot in U compose by cancellation along a path. Length 36 at 15 and 30 at 63 suffice. The reported lower bounds are eight and twelve respectively. Raw signs are excluded here.

Depends on [C49](#c49).

## C51

**Core-LI** · finite-signed · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fd67121c48210eade8cf57982dc80eb46d98eca2/new/joint-acquisition-frontier/core-concordance-v1/RAW-SIGN-CLEAN-INTRINSIC-CHART-CALIBRATION.md) · Reference shear and sign correction, core51-signed-selector.js

The declared doubled multiplication law and positive quarters. Require raw signed adjoint equality on D.

Correcting the hidden shift and then the input sign character gives lengths 120 and 86. All 131072 chart and raw-input combinations give identity in E and the raw correction in U with positive sign. This does not determine a device scalar.

Depends on [C50](#c50), [C43](#c43).

## U08

**positive-scalar** · finite-signed · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0cd9cfd14ccda67e1d73bed8c575d68b81c58244/canonical/REMAP.md) · Exact scalar and realization.py

The specific 256-label real representation, positive normalized quarters and both complete LI words. E and U denote the eight-dimensional pairing matrices.

In E the operator is identity. In U it sends each basis vector t to the basis vector indexed by E⁻¹Ut. All 1024 columns have scalar +1. A scalar change on one factor preserves its adjoint and invalidates this prediction.

Depends on [C51](#c51).

## E11

**Ellis-586** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0cd9cfd14ccda67e1d73bed8c575d68b81c58244/canonical/proofs/framework/NoFree.lean) · string and each_link

Finite directed edges with integer flow, net unit source x and sink y, a natural height changing by at most one on each edge, heights 0,d at x,y and real g≥0.

The sum of g times squared flow divided by two is at least gd/2. Each separating level needs a nonzero crossing. This does not identify the measured length of a physical interaction.

Depends on [E10](#e10).

## E12

**Ellis-scale-correction** · corrected · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a17ca7e4fc425e1d0d3d0fd185d714a7aec26009/framework-20261223/STATUS.tsv) · steps 582 and 586

Compare the first logarithmic correction with the reported small-grid run and extrapolation for unit link count.

The 100000 to 10000000 estimate belongs only to the first correction. The later estimate is around 300 links. The numerical extrapolation is separate from the verified flow bound and neither supplies a measured mass.

Depends on [E10](#e10), [E11](#e11).

## A18

**scalar-endpoints** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/897ebc1c1a8471ba6c35e7bb5651df59c210b7f3/new/endpoint-test/Endpoint.lean) · extract, necessity and orientedUnique

Additive Boolean functional l vanishing on one, with l(p)=1. The null questions are closed under pointwise conjunction.

There are two characters whose XOR equals l, oriented by values true and false at p. Conversely the XOR of two characters has that closure. Labeling a side does not establish an event order.

Depends on [A17](#a17), [P02](#p02).

## H29

**triple-grid** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d2233ba9fb86e2699b81d4d4b3b22f68aa03ff9e/new/track-t/passive/TRIPLE.md) · Theorem and local certificates in triple.py

Original passive grid at g=0, prime p≥5 and n=3p.

Cumulative rational rank is maximal through order n with kernel dimension n there. For n=3p^a with a≥1 the kernel through n+2 has dimension at most one and saturation occurs by n+3. Local polynomial tests do not settle every order n+1.

Depends on [H27](#h27), [H28](#h28).

## M07

**sensor-basis** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7e4214d326cf2d2efa56b7c6b98e77021ea6e4b6/new/master-unification/reset/Sensor.lean) · full, missing and binaryCost

Both explicitly supplied eight-row comparison tables on 256 offsets.

Only zero survives every test. For every row a twin hits that row alone. Distinguishing 256 classes with binary outcomes requires at least eight.

Depends on [F22](#f22), [P02](#p02).

## M08

**tracial-reset** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7e4214d326cf2d2efa56b7c6b98e77021ea6e4b6/new/master-unification/reset/SENSOR.md) · What is forced and the detector proof

A genuine grade-six binary Lüders measurement on the specified 16-level carrier with positive turns 64,128,16,32,8,4,1 between reads. One Kraus operator per branch in the lower bound.

Four signs select a ray. Eight nonselective reads implement tracial replacement against a reference. The Choi rank 256 requires at least eight binary reads in that menu. An installed instrument supplies randomness.

Depends on [M07](#m07), [C46](#c46).

## M09

**reset-contraction** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7e4214d326cf2d2efa56b7c6b98e77021ea6e4b6/new/master-unification/reset/MIXING.md) · §1, cost and recurrence components in Gap.lean

Repeated full visible replacement, stationary joint unitary, complete hidden dimension m≤d and achieved rank-one score h>1−1/d. Put Δ=dh−d+1.

The source obtains m=d and traceless Hilbert–Schmidt contraction κ with κ²=1−(Δ/d)(1−2(1−Δ)/d)². After k actual contacts the stated trace-distance bound is min(1,dκ^k/2). Only the rational components have Lean replay.

Depends on [M08](#m08), [Q03](#q03).

## M10

**two-sided-reset** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7e4214d326cf2d2efa56b7c6b98e77021ea6e4b6/new/master-unification/reset/horizon/README.md) · §1, Horizon.lean

A normalized causal command law with real Hankel rank bounded by r and a designated admitted contact c.

All conditional futures after c coincide precisely when the table of p(ucv) for prefix and suffix lengths through r−1 has rank one. A plateau closes each span under letter extension, so these two finite spans suffice. The zero table indicates an absent contact.

Depends on [M09](#m09), [F24](#f24).

## M12

**outer-sign** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7e4214d326cf2d2efa56b7c6b98e77021ea6e4b6/new/master-unification/reset/sign/README.md) · Exact prediction, Probe.obl and Signs.lean

Stationary finite Markov process, sign determined by the state and equal forward and backward conditional sign means given the middle state.

Conditional independence makes the outer sign correlation equal the mean squared one-step prediction. Adjacent correlation alone fails in the 1923-row bank. Syntactic inverse turns do not entail stationarity or balance.

Depends on [M10](#m10), [F22](#f22).

## C52

**Core-LII** · finite-signed · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d701409f6f9561f889110e313b56375acee3a57a/new/joint-acquisition-frontier/core-concordance-v1/FULL-COHERENT-INTRINSIC-SELECTOR.md) · Full selector and core52-full-coherent-selector.js

Fix the 256-label representation, positive normalized quarters, the two charts and the two listed words of lengths 86 and 120.

All 262144 signed amplitude entries agree with +I in E and the positive permutation for the intrinsic change of coordinates in U. The matrix test in U08 provides an independent scalar check. Adjoint data alone would allow the opposite scalar.

Depends on [C51](#c51), [U08](#u08).

## C53

**Core-LIII** · finite-signed · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d701409f6f9561f889110e313b56375acee3a57a/new/joint-acquisition-frontier/core-concordance-v1/COMMON-PAULI-BANK-AND-NATIVE-FLAT-PREPARATION.md) · Common generators, prefix construction and core53-common-bank-and-preparation.js

Installed signed quarters and a known zero seed in the declared representation. Use k independent right shifts among eight and retain their duals.

The common X and Z implementations cost 8 and 180 quarters per generator respectively. Independent shifts double the occupied support at every step. Each of the 2^k amplitudes has magnitude 2^(−k/2). Uniform private dual masking makes this support tracial. Neither zero initialization nor fresh privacy follows from the words.

Depends on [C52](#c52), [C46](#c46).

## E13

**finite-release** · corrected · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d31fbf0d51215ecc2d92b5f9ebf7ced33a465ee4/framework-20261223/STATUS.tsv) · steps 578 and 590

Reported size-eight four-dimensional experiment at nine couplings with the specified light count.

The reported scan remains confined through 1 and releases from 1.02. The bare zero count fails in this model. Separate light and matter runs supply no simultaneous observation or continuum extrapolation.

Depends on [E12](#e12).

## E14

**cubic-join** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d1aa125da26da79c5f74db036816fa475d00e8d5/framework-20261223/closure/join/Join.lean) · Join.lean with the separate 4.36 port

Finite simple cubic graph and, for the cycle count, the stated Euler and incidence assumptions.

Degree three requires at least four vertices. At equality the graph is complete with six edges and cycle rank three. Evenness for the unrolled construction uses its added premises. The incidence argument does not force physical space.

Depends on [E10](#e10).

## M13

**private-yield** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3f829359d497667de3b06548daf57ab3d700f28b/new/master-unification/reset/YIELD.md) · §§1–2

Arbitrary referenced 16-level input, n binary measurements with one Kraus operator per outcome, reversible control, deterministic classical tags and no other randomness or discard resource. Require m uniform independent bits and independent tracial return.

Optimal half diamond error is max(0,1−2^(n−m−8)). The Bell input gives at most 2^n pure tagged leaves against rank 2^(m+8). Orthogonal equal-weight leaves attain the bound. Exact return costs m+8 contacts and the exhibited word uses 7(m+7) positive turns.

Depends on [M08](#m08), [C53](#c53).

## M14

**tracial-floor** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3f829359d497667de3b06548daf57ab3d700f28b/new/master-unification/reset/FLOOR.md) · From imperfect preparation to continued mixing

Same stationary interaction and complete memory cap as M09. Scored input dominates β times a tracial product with β positive. Later imperfect steps require the channel decomposition on correlated inputs.

A dirty score above 1−β/d forces a clean score at least 1−(1−dirty)/β. A sealed level attains equality at threshold. A block of L later steps contracts by at most 1−β^L(1−dκ^L) when dκ^L<1. A marginal spectrum alone does not imply the channel premise.

Depends on [M13](#m13), [M09](#m09), [C46](#c46).

## A19

**fixed-turn-list** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/51b03ca12285d751ad78dd568c72d4803c3e138f/new/blueprint-issuer38/engine/ENGINE.md) · Fixed sequence theorem and pinned engine lines

Successful pass on a fixed checked syntax tree, varying data with unchanged names, boundary order and call shapes. Count original-boundary named graph turns.

Evaluation visits both branch arguments in order. By term and declaration induction the list of ordered operand pairs is fixed. Covering k alternatives takes at least k visits per pass. The graph effects can vary. Finite unrolling presupposes another call for continued service.

Depends on [A16](#a16), [N04](#n04).

## A20

**commissioned-root** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/51b03ca12285d751ad78dd568c72d4803c3e138f/new/blueprint-issuer38/symmetry/SYMMETRY.md) · Rotations and common root test

Seven hot heads and launch with directed ring. Then add simultaneous comparison access to the eight commissioned roots in the two deployments.

Rotations rule out an equivariant first station on the ring alone. Paired root comparisons distinguish station one on both banks, allowing a constant address with zero mutable selector bits. This does not issue an offer.

Depends on [A19](#a19).

## A21

**wired-prefix** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/51b03ca12285d751ad78dd568c72d4803c3e138f/new/blueprint-issuer38/lean/Path.lean) · uniqueNext, wired, advance and firstOutside

Prefix m k z with k below m and the specified path state. For propagation require the prefix labels and next label equal the first.

Only k is enabled among in-range positions. Writing there advances the prefix. At positive k the current entry is zero exactly when its label differs from the first. The implication requires the write.

Depends on [A20](#a20).

## A22

**supplied-axis** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/47ea83327ba87d5e44ed9e0067d023a60507869f/new/endpoint-test/HANDOFF.md) · Whole change and Blueprint paragraphs, Proof.md

One unmarked turn at rank at least four, or the separately specified eight-dimensional panel with supplied turn and promised pair.

Transitivity obstructs invariant additive scalar selection in the first model. Six responses find the promised pair in the second. Adaptive decision and joint identification in the certification task cost 62 and 63. None of the three costs applies unchanged to arbitrary unknown pairs.

Depends on [A18](#a18).

## C54

**Core-LIV** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/60f8ba02ddfdbcbd99c5afaf657bb5e4957b94ae/new/joint-acquisition-frontier/core-concordance-v1/UNKNOWN-ENDPOINT-RECOVERY-ADAPTIVE-FIXED.md) · §§1–3 and core54-endpoint-recovery.js

Two distinct unknown binary n-profiles and XOR responses to common Boolean queries. The fixed comparison requires the full linear record first.

For n≥2 adaptive recovery takes exactly 2n−1 replies. For n≥3 fixed linear-first recovery costs 2n. Both cost three at n=2. The n=2 through 10 host replay checks the constructions. Unrestricted fixed lower bounds and physical access are separate.

Depends on [A22](#a22), [C37](#c37), [C41](#c41).

## H30

**alternating-exclusion** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/77fc4ca0709e3e8bf8f82899df230d31691d8476/new/paper-frontier/23/Symplectic.md) · §1 and mixed transitions

Six mounted charts, real reversible linear directed hits with reversal inverse, negative identity on commissioned squares, normalized charge-zero loop action preserving a nonsingular alternating form.

Dimension four is impossible in this branch even with growth. This excludes a structured case of H26. A controller need not preserve such a form.

Depends on [H26](#h26).

## H31

**eight-batches** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e550a8541a7ad94c29f1ff0ff1a859ea4c562ef7/new/protected-realization/hz256/Drift.lean) · filter, budget, unique, noCubic and denominator

Binary schedules on positions zero through seven with moments 4, 14, 70. Assume five consecutive third differences bounded above by L.

Only masks 105 and 150 qualify and neither halves the third moment. The signed contrast is a positive combination of third differences with weights 1,2,2,2,1 so is at most 8L. Four Z and four X batches of 256 would cost 2048 shots. No shot is inferred.

Depends on [A07](#a07).

## E15

**cube-projection** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c5d68f9d1195a4c6faba54c8c7d0a4bfdeafbdc0/framework-20261223/checks/SameCube.lean) · cube_is_four_kinds_twice, mine, ellis and both

The specified parity maps from the six-link lattice and the three-tie net of paired kinds.

Both project to the binary cube. Each incident cube edge has two local lifts in the first and one in the second. The common quotient loses valence, so a cube observation alone cannot select the net.

Depends on [E14](#e14).

## N09

**real-words** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4906d17b7e00f9b04ae961cbfa29e7548db741ed/obl-20261223/contact/SPAREPAIR.md) · Step 39 and control

Literal signed words with products, inverses and signs. Supply one shared spare wire with J²=−I and restrict its operators to I and J up to sign.

Substitution of J for i preserves multiplication and inverses. The source reports 2714 successful requests across eleven translated programs and 55 failures on dropping the spare J. The dual swap reverses J, so the same translation cannot simply accept dual.

Depends on [N32](#n32), [C52](#c52).

## K09

**first-redundancy** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/086bd085b638d60f83aea61dd8e78e86307b03bb/new/fork-beal/after/close31/First.md) · Report 31.1 §1 and Rect.lean

On 2m bits suppose m live products with affine and earlier-product XOR operands and a basis of raw rows. After affine correction f is constant on each occupied coset of a plane H, with one full coset.

If one nonzero s in H admits both f-difference parities on attained s,p rectangles for each p outside H, such a circuit is impossible. The live gate and independence assumptions preclude an unrestricted circuit lower bound.

Depends on [K01](#k01), [N08](#n08).

## Q04

**echo-defect** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d6f5453973ab5c943f97d9618537eb07bcccde27/new/quaternionic-descent/TRACIAL.md) · §1 and Tracial.lean

Installed 16-level bank, hidden tracial input of any finite size m, fixed unitary twice forward, protected Bell reference and private 256-grade randomization. Put h equal to distance from m to the nearest multiple of 16.

True Bell failure ε satisfies mε≥h(1−h²/256). A stationary state concentrated on one sector need not be tracial. A small average defect alone does not bound every input.

Depends on [Q03](#q03), [M13](#m13).

## Q05

**reachable-exchange** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d6f5453973ab5c943f97d9618537eb07bcccde27/new/quaternionic-descent/REACHABLE.md) · §1 and Reachable.lean

Arbitrary initial hidden state, stationary interaction, randomized prefixes giving positive mass to every length with tracial replacement, no schedule leakage and a private nine-mask intermediate echo.

Exact success forces SWAP with a hidden 16-level factor times residual evolution on the reachable space. The original eight positives admit a twist. Removing the population premise requires changing the experiment. No statement is made on inaccessible sectors.

Depends on [Q04](#q04).

## Q06

**private-order** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d6f5453973ab5c943f97d9618537eb07bcccde27/new/quaternionic-descent/GROUND-CAUSAL.md) · Split null and GroundCausal.lean

A fixed proper split of 120 single-event controls sees only projected subwords. Private order after initial reading, faithful delivery and no clock, bus or random-bit leakage.

In the closed-word experiment the reported optimal 122 calls and 119 fair bits give split ceiling one half. Rejecting the null can imply a common site for single-site actions. Multisite connectivity alone does not imply intersection of all supports.

Depends on [A07](#a07), [Q05](#q05).

## K10

**temporal-width-penalty** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/69543f18b5fd86f7dfe9600a7ef8c2d923a570a9/new/field-acquisition/TEMPORAL.md) · §1 and Temporal.lean

Deterministic clean restored sensor game with public calendar, injective placements, t≥2, k=2t+1, r=2k+1 and m=15t+13 observations.

The constructed menu costs 2(m+1) worst-case turns at r and at least 2(m+1+floor(t/2)) at width ≥3k+1. K13 gives the later exact increase for this schedule. Late observation cost measures restorative actions, distinct from C54 reply count.

Depends on [C54](#c54), [K08](#k08).

## A23

**intrinsic-ends** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/82b8ce4756b6136e0fb9358eedc431564ec853ed/new/ends-as-expressions/Proof.md) · §§1–3 and Expressions.lean

Symmetric self-silent comparison on available items. Separately a Boolean ring with involution s and difference N=1+s.

Equal rows are the coarsest comparison record. For instance the two leaves of a three-vertex path agree. Minimal nonzero image elements of N are sums of exchanged atoms. A nonidentity finite involution yields one. Infinite finite-support questions can split every candidate on a fresh plane. The pair promise needs justification.

Depends on [A18](#a18), [A22](#a22), [C54](#c54).

## A24

**vacuum-nine** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b442aa0d38225541ca946f11b6dc159d07b06157/new/nonabelian-fusion/NINE.md) · Theorem N and geometric input in THICKENING.md

Nine Fibonacci τ strands at vacuum, three paired cells over three singletons, prescribed braid incidences and full local endomorphisms. The represented common algebra must be contained in both partitions.

The source derives complete overlap index six and excludes eleven for these diagrams. This does not imply the braid itself is a cable. Failed inclusion makes the index undefined. Individual geometric inputs and the all-length proof remain under review.

Depends on [A06](#a06).

## A25

**positive-cycle** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8e8a032859a8496d443a05da6fed3502b0cbddea/new/blueprint-issuer38/RESULT.md) · Sharp local obstruction and orbit, Closure.lean and Orbit.lean

Directed cycle with at least three heads, mutually hot charged data, first contact at i and maximal effective continuation. Compare the local span with an extra tag x+d_(i+1).

In the three-input span, preserving both marker readings forces the final comparison to vanish. The extra held tag exchanges x+d_i with d_i+d_(i+1), keeping the unique owner. The shared and split service records can stay equal even with every step effective. The extra distribution and first contact are paid inputs.

Depends on [A16](#a16), [A19](#a19), [A20](#a20), [A21](#a21).

## A26

**issued-group** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b62d15cec1e6931c6cbd0a2cea193ca736076fc0/new/observer-composition/interlock/Group.md) · Group theorem and quotient checks

Fixed input-independent words of live positive offers on the ordered reachable E rosters. Index each table fibre using a representative and H=O⁺(8,2).

The reported endpoint group is H^X semidirect Alt(X) on 31671671 tables. Commutation gives the right-multiplier form. Surjectivity requires the additional group argument. A reachable endpoint supplies neither a unique word nor a continuing issuer.

Depends on [A19](#a19), [A25](#a25).

## H32

**trace-reversal** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7b7d19293f3d9976ed0615c3943c462e1f757ed0/new/paper-frontier/23/Atlas.md) · Trace theorem and semialgebraic reduction

A four-dimensional real controller under the signed hit and reversal constraints of H26.

A normalized charge-zero return of length at most 30 must change trace under reversal. The reduction leaves at most 160 real parameters per case before remaining equations. It gives no decision of feasibility.

Depends on [H30](#h30).

## M15

**deterministic-deadline** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5c06fea2ca3da18518b1d58d0aa673e836a2c6b2/new/correspondences/26/Deadline.md) · §1 and Fixed.lean

Papers 25 hidden qubit, unrelated report-sector unitaries, no charged resource, paired free operations and feedback. Demand exact delivery on every nonzero branch by a fixed deadline.

Seven contacts cannot guarantee even one four-mode cat. A deterministic coherent comparator would supply one by acting on paired Bell blocks. Six heralded contacts and an eight-contact lower bound for guaranteed service are compatible. The later M19 report further excludes eight and nine.

Depends on [M06](#m06).

## H33

**score-record** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b96ad09109e77231cdd5bab660ddcf7caf0fe202/new/protected-realization/verification/Evidence.lean) · onto, cells, capacity and sameDecision

A batch of 256 binary shots and two counts on the specified surjective pair readout. Compare deterministic decisions using the same retained data.

Every ordered count pair in 0 through 256 is feasible. Fixed-length exact storage requires 17 bits for the pair since 2^16<257²≤2^17. Equal retained data force equal decisions. Recomputing scores cannot by itself authenticate their acquisition.

Depends on [H31](#h31), [A07](#a07).

## A27

**preceding-sign** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/25c5f2fbdc29b9105aa6758f78c83beaeb7d91fe/new/relational-origin/REPORT-95.md) · Ten classes, forty occurrences and Pentagon.lean

Report 94 ambiguous unsigned service classes and the report's orientation of the induced pentagon.

The product is negative exactly when the preceding actor hits the marker. Each class allows both signs. Deleting both the lift and the preceding comparison loses the bit even given nine current grades and continued comparison-only access.

Depends on [A07](#a07), [F09](#f09), [C51](#c51).

## H34

**residual-digit** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/15ba7a63319186c439c3b8df1cbe98b2a8c42eba/new/track-t/passive/RESIDUAL.md) · Equation 1 and Residual.lean

Odd n≥9, fast integral high rows A of orders 2 to n+1, binary defect η. Take the first lift obstruction into the binary cokernel and adjoin the indicated slow column.

The rational kernel through n+1 has dimension at most 1+η minus the rank of this augmented map. At n=15 both components vanish despite the exact line. Universal surjectivity cannot close the gap.

Depends on [H29](#h29).

## G09

**deferred-color** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4fdbdf0d23d4cd7fb1aa012ee597048d00c6e566/new/vacuum-continuum/closure/PRICE.md) · §1 two-step test

Known endpoints, one deferred installed comparison at any intermediate cut. Reversible feasible subset moves with adjacency A and optional stays s. Let B=A+sI.

Minimum alphabet equals the count of distinct intermediate answer strings. It equals the corresponding entry of B^m for all lengths exactly when every state's distinct successors have distinct colors. Two equal-colored successors give indistinguishable two-step returns. Otherwise reconstruct the path successively.

Depends on [F15](#f15), [A27](#a27).

## E16

**relabelled-join** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d1aa125da26da79c5f74db036816fa475d00e8d5/framework-20261223/closure/join/Join.lean) · every_pair_or_none and twins_among_facts in the expanded port

Finite nonempty simple cubic graph with adjacency invariant under every vertex permutation.

One edge exists by degree. Any distinct ordered pair is its image under a permutation, so the graph is complete and has four vertices. This uses all relabelings, stronger than transitivity under a subgroup. Facts with the same comparison column are indistinguishable to the specified writers.

Depends on [E14](#e14), [E15](#e15).

## N10

**dual-coil-table** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e53d834d18aab27d4612330d56729dda0e576fc5/new/multiscale-learning/07/Lift.obl) · Banks, r0 to r191 and final negative control

The provided eight-port comparison matrix and explicit unit queries in the compiled lift.

The 192 requested force values and the opposite request for r0 pass under the pinned evaluator. This tests the supplied table. It does not measure probe response, fabrication tolerances or a physical installation.

Depends on [N04](#n04), [A07](#a07).

## H35

**compass-certificate** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/77fc4ca0709e3e8bf8f82899df230d31691d8476/new/paper-frontier/23/Compass.cert.lean) · Cert_Compass and lean.py compass

The compiled finite Compass certificate with the archived ForceDictionary imports in Lean 4.36.

The generated declarations compile with increased recursion depth. This checks the submitted formulas. The separate Forced collision proofs use native dependencies and the broader controller exclusion still needs the geometric argument.

Depends on [H30](#h30), [N32](#n32).

## U09

**endpoint-synthesis** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/601e9902775c4e6dc3a5faaf442f4b328b5377f2/canonical/tools/endpoints.py) · program, native derive and single inversions

All 28 unordered pairs of distinct three-bit rows, ordered by numeric value solely for the supplied targets. The synthesis panel gets XOR replies to three coordinate and three joint coordinate-product questions.

Linear replies alone fail to recover each individual high-endpoint bit. Fundamental synthesizes all three from the full panel. Dropping any one reply leaves its value underdetermined. The low endpoint is the recovered high endpoint XOR the three linear replies. Generating cases offline does not supply a live pair oracle.

Depends on [C54](#c54), [A23](#a23), [N04](#n04).

## C55

**Core-LV** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/06d6c3e33b621a45798587bf7d6af28387cf79db/new/joint-acquisition-frontier/core-concordance-v1/ENDPOINT-CERTIFICATION-CRITICAL-BINARY-EXPONENTIAL.md) · §§1–3 and core55-endpoint-certification.js

N=2^n profiles with n≥2. Arbitrary parity queries on an unknown even subset. No prior two-point promise.

Adaptive pair decision needs exactly N−2 responses and simultaneous identification N−1. An accepting affine leaf has dimension at most two. Partitioning all pairs into dimension-two leaves would make every vertex degree even. The two-level block procedure attains decision. Fixed decision needs N−1 for N≥8. Replay checks N=4,8,16.

Depends on [C54](#c54), [A22](#a22), [U09](#u09).

## C56

**Core-LVI** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/06d6c3e33b621a45798587bf7d6af28387cf79db/new/joint-acquisition-frontier/core-concordance-v1/FULL-DEGREE-ENDPOINT-CERTIFICATION-OBSTRUCTION.md) · Top coefficient and core56-complement-obstruction.js

Same parity model, n≥3 and every available question below multilinear degree n.

A pair and its complement agree on every reply since every proper monomial has even support. Their weights differ. The full monomial coefficient equals support parity. At least one full-degree question is necessary on an accepting path. This is a degree obstruction, independent of postprocessing cost.

Depends on [C55](#c55).

## C57

**Core-LVII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/06d6c3e33b621a45798587bf7d6af28387cf79db/new/joint-acquisition-frontier/core-concordance-v1/BOUNDED-EXPRESSION-RECOVERY-MOMENT-ALGEBRA.md) · Main theorem and core57-support-hierarchy.js

Unknown even subset of binary n-profiles with size at most M between 2 and 2^n. Identify the subset with arbitrary questions up to a degree cap.

The minimum degree is min(n,1+floor(log₂ M)). A nonzero set invisible through degree d<n has size at least 2^(d+1) by splitting on a coordinate. Two halves of a cube meet the lower bound. The replay checks dual distances for n=2,3,4. This does not minimize panel size.

Depends on [C56](#c56).

## C58

**Core-LVIII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/06d6c3e33b621a45798587bf7d6af28387cf79db/new/joint-acquisition-frontier/core-concordance-v1/INFINITE-EXPRESSION-REFINEMENT-AND-SHARP-RETURN-DEFECT.md) · §§1–3 and core58-refinement-defect.js

Nested full binary refinements with every cell splitting. For the finite return test assume a fine permutation, m≥2 equal blocks of M≥2 leaves and orthogonal projection to block constants.

Compatible infinite branches give pure evaluations even without atoms. Minimum positive trace loss is 4(M−1)/M². At least two overlap rows split and each costs at least 2(M−1)/M². Swapping one leaf each way attains equality. Six small table enumerations check the minimum. Counting entropy requires a distribution.

Depends on [C57](#c57), [A23](#a23), [F09](#f09), [G02](#g02).

## E17

**star-charge** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a10debc0e803f6ecffaef97ab612e7a4b099f82/framework-20261223/checks/AllAtOnce.lean) · charge_make, made_one, star and three_never_made

Even point words of charge one as seeds and production restricted to a positive comparison in the specified point and link model.

Production preserves evenness and charge one since the extra parity is one. The simultaneous three-link star has charge zero and cannot be produced. Its individual mark readings do not provide a production history.

Depends on [E15](#e15), [N32](#n32).

## E18

**incident-writes** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a10debc0e803f6ecffaef97ab612e7a4b099f82/framework-20261223/checks/StepWrites.lean) · writes, two_ends and never_three in the port

An injective assignment of links to two-element point sets with the stated comparison on point and mark coordinates.

An edge can meet its own mark and two disjoint neighboring steps. Three distinct mutually silent steps cannot all meet it since they would require three distinct ends. A third mark is an additional kind of coordinate.

Depends on [E17](#e17).

## K11

**coupled-line** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7ffbdec11501752a11dc263292d7e9838b5c8403/new/fork-beal/after/close31/two/Drop.md) · All-size theorem and rank-loss argument

k≥3 independent six-label sites with one coupled pair and k−2 singleton blocks, two additional readings spanning the residual plane, paired contribution a line, and all 2k+2 raw operand parts independent.

Even with prior product reuse and affine correction, k+1 products cannot compute the required joint odd sign under these restrictions. The single-axis control with a lost direction rules out dropping the raw rank premise.

Depends on [K09](#k09).

## Q07

**active-algebra** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e5867b1487afb0a7b00fafb35edb188d1e5ac4ab/new/quaternionic-descent/PROGRAM-PRICE.md) · §1 and ProgramPrice.lean

Perfect two-button protocol, its causal separation and reachable extraction, every prestop map supported on C leaving the passive factor and its correlations untouched. Count every changing wire.

Select one nonzero reachable Kraus path for each of 65536 logical grade products. Partial traces isolate the independent directions, so dim(C)²≥65536. Equality saturates the active matrix algebra. This does not force motion of particular initial data.

Depends on [Q05](#q05), [Q06](#q06).

## H36

**prefix-rank** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2adf4494a39aeaca481f83d2729b99f9077fbb93/new/hidden-return/31/checks/cross.rs) · main and data/seeds.txt, independent modular elimination

The fixed integral lift and 23 supplied words, with 50 transported correction directions per cut and reduction to the field of 1009 elements.

The reconstructed Gram rank is 396. The first 22 words give rank 1100 and all 23 give 1105. For this matrix 22 batches of 50 cannot supply that rank. Modular rank is a lower bound for the corresponding integral rank and does not certify positivity.

Depends on [H35](#h35), [K05](#k05).

## H37

**prefix-certificate** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2adf4494a39aeaca481f83d2729b99f9077fbb93/new/hidden-return/31/native/PrefixChecked.lean) · modelD_valid and native judgment reports

The checked Prefix variant with the ForceDictionary import. The raw variant also imports StandardComplexity.

The checked declarations compile, including the listed successful and refuted coverage tests, force checks and derivation. This validates a separate finite bank. The raw certificate also regenerates byte for byte and compiles with the separately reconstructed panel dependency and increased recursion limit. Neither computation proves rank from the native bank.

Depends on [H36](#h36), [N04](#n04).

## M16

**return-graph** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/37bb646aca77e1268d2a7d7aef05251f8191a718/new/master-unification/returning/KICKS.md) · §§1–3

Independent uniform measured suffix, memory bound m≤d, clean score h>1−1/d. Fresh classical W selects a bistochastic hidden kick before a fixed joint unitary. No additional return route.

The posterior resampling walk H has gap 1−λ₂. The traceless squared norm is at most 1−(1−λ₂)g with g=1−κ² of M09. Connectivity suffices for uniform mixing. A disconnected component permits a retained distinction. The criterion does not transfer to arbitrary quantum records.

Depends on [M09](#m09), [M13](#m13).

## M17

**live-return** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/37bb646aca77e1268d2a7d7aef05251f8191a718/new/master-unification/returning/LIVE.md) · §§1–3

Include all returns in a fixed channel Λ from complete memory of dimension m≥2 to visible and hidden output. Hidden marginal unital. Success block on Λ(I) bounded by bI. Live rank-one score h>(m−1)b.

Writing Δ=h/b−m+1, squared traceless contraction is bounded by 1−bΔ(1−2(1−Δ)/m)². A score with the feedback wire disconnected need not be a live score. A visible-only test does not generally supply the block bound.

Depends on [M16](#m16).

## N11

**seven-position-repair** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3db8062ef59dad5aacbfa3227030d0ab4df9916b/new/multiscale-learning/07/THEOREM.md) · Minimum repair, physical measurement and Seven.lean

Seven distinguishable service records at quiescent boundaries. Correct one binary cell error and reject every two-cell error.

Distance four is necessary. Total distance ≥84 and each coordinate contributes at most 12, so at least seven positions are needed. The seven nonzero linear forms on three bits attain four between every pair. A reversed final measurement pair can mimic a cell error even when all taps are present.

Depends on [N10](#n10), [F22](#f22).

## A28

**causal-jumps** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7b5c5920ee185d89117f78411422e21a32fdcbdc/new/observer-composition/REPORT-52.md) · §§2–3 and interlock/Metric.md

Actual calibrated ordered service rosters and unrestricted live encounters with each intermediate physical hit decoded. The logical decoder can change its interpretation of a hit.

A fixed word computes the permission update in eight writable grades. Arbitrary live operation cannot enforce neighbor-only service. The reported necessary jumps reach six service edges in E and twelve in U. Endpoint generation and lawful intermediate execution are different tests.

Depends on [A25](#a25), [A26](#a26).

## H38

**five-returns** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2cee7db5eaae900f92a643209ddcf949cff3e5bb/new/paper-frontier/23/Reuse.md) · Sharp counterexample and Pentagon.lean

Fixed flat actor characters and triangle-return tensor types, every link equation among selected returns at one active charge-zero grade. Representatives may vary between tests.

All tests of up to four returns can succeed while one set of five fails even with unrestricted second blocks. Local solutions do not provide simultaneous reuse. The test does not require common step factorization.

Depends on [H30](#h30), [H32](#h32).

## A29

**marker-incidence** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4c6599749ad8a5c72bd712f5c8836a7dc328403a/new/relational-origin/REPORT-96.md) · §§1–4 and Marker.lean

Keep the 88 E mobile hits in order, starting marker grade, interleaved positive marker writes from the six actors and deterministic equivariant recurrent control from the current unsigned graph after entry.

A changed reached configuration stores the missing sign as a complemented incidence. Three marker grades are required. Ten added writes suffice and are necessary for grade return, twelve for signed forward return. A27 still obstructs recovery on the old unmodified record.

Depends on [A27](#a27), [A25](#a25).

## H39

**passive-final-order** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fa7e167e82741936ddcc104039fadd455715a080/new/track-t/passive/SEMIPRIME.md) · Theorem, reflected test and slow impulse

Original passive grid on an odd semiprime, with the separate fast-lattice argument restricted to distinct primes at least five.

The report gives first full rank n+2, including the separate squares and factor-three cases. The conclusion allows several last directions. H34 bounds an intermediate kernel, so rank saturation here does not imply universal first-digit surjectivity.

Depends on [H29](#h29), [H34](#h34).

## U10

**native-pair-decision** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/596e149fd9e74be90068b83701ba2f38e86df245/canonical/tools/support.py) · program and independent inversion of all 128 native answer rows

All even subsets of the binary three-cube. Charge a fixed parity question for each of the seven nonconstant square-free monomials. The target is support of cardinality two.

The six proper moments have 64 fibres of size two, exactly complement pairs. In 28 fibres only one case is a pair. All seven moments recover every subset and the native program synthesizes pair recognition. Each single deletion refutes derivability. Eight verdict inversions were rejected.

Depends on [U09](#u09), [C55](#c55), [C56](#c56), [C57](#c57).

## A30

**self-application** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9f31bdf3e5f9d2c5e536ac00abbe606cea93c029/new/self-comparison/Proof.md) · Roles and Comparison.lean

A binary grade space serving in both argument roles with a reciprocal additive self-silent pairing. Require that every product of questions also be represented as an argument under this law.

A positive pair a,b has product zero on a and b but one on their sum. Its proposed representative contradicts linearity. The linear roles alone need not select a particular comparison on named expressions.

Depends on [A23](#a23), [F15](#f15).

## C59

**Core-LIX** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f0266c1abe7500c9db391a63c836310614b71842/new/joint-acquisition-frontier/core-concordance-v1/SHARP-CONNECTED-COARSE-MIXING-AND-RETURN.md) · §§1–4 and core59-connected-refinement.js

A fine involution, equal blocks of size M≥2, connected overlap graph on m≥2 blocks, normalized counting projection after each act.

The second-eigenvalue gap is at least 2(1−cos(π/m))/M. Sort a test vector and charge each successive cut at least one integer crossing. The unit path attains equality. A loopless bipartite component can retain a period-two mode. The companion includes floating residual checks.

Depends on [C58](#c58), [M16](#m16).

## C60

**Core-LX** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f0266c1abe7500c9db391a63c836310614b71842/new/joint-acquisition-frontier/core-concordance-v1/MARKOV-REFINEMENT-VERSUS-SIGNED-CARRIER.md) · §§1–2 and core60-markov-carrier.js

One fine involution on equal blocks. Let d_i count possible next blocks and let b count loopless bipartite components among c connected components.

A deterministic continuation record needs one state per nonempty current and next block pair. Fixed supplemental width is ceil(log₂ max d_i). The invariant real span has dimension 2m−c−b because the defect kills exactly the two unit-modulus eigenspaces. The two prices answer different questions.

Depends on [C59](#c59), [F09](#f09), [F22](#f22).

## C61

**Core-LXI** · finite-signed · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f0266c1abe7500c9db391a63c836310614b71842/new/joint-acquisition-frontier/core-concordance-v1/ACTUAL-EIGHT-ROOT-SIGNED-CHARACTER-CLOSURE.md) · §§1–2 and core61-native-character-orbits.js

Original E and U comparison tables, eight positive charged transvections and signed characters under pointwise multiplication.

A nonzero seed reaches its sector of 120 charged or 135 neutral labels. Every nonzero displacement has 56 ordered charged decompositions and 70 or 72 nonzero neutral decompositions. A single multiplication layer spans all 256 character labels. Reachability is separate from materializing an entire table.

Depends on [C60](#c60), [C53](#c53).

## C62

**Core-LXII** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f0266c1abe7500c9db391a63c836310614b71842/new/joint-acquisition-frontier/core-concordance-v1/INTRINSIC-ACTION-TO-OTHERNESS-RECONSTRUCTION.md) · §§1–5 and core62-unlabeled-action-reconstruction.js

Supply the actual unlabeled permutation group action generated by the eight charged turns on 256 observable states.

Minimum nonidentity support 128 singles out the 120 elementary turns. The common fixed set of a turn's commuting elementary family identifies its nonzero actor. Motion signatures separate states and XOR of signatures recovers addition. This does not derive existence or occurrence of such an action from bare self-application.

Depends on [C61](#c61), [A30](#a30).

## C63

**Core-LXIII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f0266c1abe7500c9db391a63c836310614b71842/new/joint-acquisition-frontier/core-concordance-v1/SHARP-NONLINEAR-RECIPROCAL-EXPANSION.md) · §§1–5 and core63-reciprocal-expansion.js

Nondegenerate alternating n-dimensional binary grades. Require reciprocal access to D independent zero-preserving questions including the entire linear dual, preserving all old comparisons but allowing nonadditive argument lifts.

Minimum nondegenerate dimension is 2D−n. The old argument span needs D coordinates but its pairing has rank n. Each radical direction needs a dual partner. Adding both the nonlinear coordinates and their duals realizes equality. Full rank-eight questions cost 502 dimensions.

Depends on [A30](#a30), [C57](#c57), [C62](#c62).

## E19

**ordered-production** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a29af81dae44a648d1f1e6a087d013438af780c/framework-20261223/checks/OneAfterOther.lean) · cancel and one_after_other in the adapted module

For cancellation take at least two pairwise anticommuting terms and sum ordered products over all permutations. For the second assertion use the specified unsigned incidence law.

Swapping the first two positions cancels ordered terms in pairs. Separately, an act generated by charged production can be executed by conjugating one generating act by the other. Equality of unsigned actions does not transfer to the signed sum.

Depends on [E17](#e17), [E18](#e18).

## K12

**two-fives** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1ae84df786c896e74f540487470cc37c9890f6b3/new/fork-beal/after/close31/REPORT.md) · Report 31 and Cross.lean

Four-turn complete squarefree joint bank on the calibrated two-call route with five sites each of independent types 11 and 14. Unit, XOR, fan-out and affine readout are free. Earlier products are reusable.

The source gives a minimum of 4454 binary products. The calibration, allowed reuse and variation of all sites are substantive. This does not transfer a lower bound to an arbitrary encoding or unrestricted SAT.

Depends on [K11](#k11).

## L04

**row-dual-price** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5c8a2494f3ab4a893dcdff62c8f22d4c50d85a3e/new/open-exploration-20261228/finster/matrix30/stationary/README.md) · Result, pointwise radius case and Payments.lean

The specified iid trace-four law at β=7/50 and B=104/35 with R²≤2 and the pointwise inequality (1) on every atom.

The crossing price is at least 0.94. Equality singles out W up to common unitary. The proof uses the joint diagonal budget. The atom restrictions prevent extending this statement directly to arbitrary correlated laws.

Depends on [E15](#e15).

## Q08

**late-question** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cc6fae44d86b1ba84229a9651259c92a2e13f30c/new/quaternionic-descent/FINITE-CUT.md) · Opening witness, cut contract and FiniteCut.lean

The specified 65536 histories of 22 a and 17 c button calls. Select one of 270 questions only after the cut. Count all changing systems that cross it, with the stipulated isolation of passive resources.

At perfect prediction the minimum active dimension is 256. The ideal uses eight active qubits and at most 81 calls per trial. This dimension witness is conditional on the causal cut, even when local controls and the detector are uncalibrated.

Depends on [Q07](#q07).

## K13

**announced-basis** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/add71ab083bede5b3ec6e0e978ffbf90b3eeca89/new/field-acquisition/FLAGS.md) · Peak defect and Flags.lean

Announced basis return game on K10's particular linear schedule with rank 4t+3, comparing minimum and saturated widths.

The exact increase is 2t turns. K10's lower estimate is strengthened. This schedule misses the general 4t+2 maximum. Whether another linear schedule attains it remains open.

Depends on [K10](#k10).

## H40

**stream-frames** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/44b572a7a24e82a3c4ccb3b2ee3ecc80398256ee/new/discovery-internal/STREAM.md) · Sharp sequential theorem

N≥1 independent signed objects presented sequentially, stable during identification, ten ordered readers from the historical initial frame, eight fixed actors, charge turns between objects and require no final parking.

The reported simultaneous deterministic minimax costs are 19N scalar readings and 5N+1 turns. The reader frame carried forward is part of the state. Resetting for free between objects changes the experiment.

Depends on [C61](#c61).

## H41

**seventh-step** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/199d73f95ef873f71fd3f08a9e0911576a9d3e70/new/hidden-return/31/SEVENTH.md) · 31.23 extra word

Same 35-level preparation family, positive product of contrasts and unchanged writes and turns. Issue 1,2,4,32,64, read, then 4,2 and read.

The source derives a linear inconsistency with the earlier forced suffix scores. The certified positive constructions attain horizon six and cannot add this seventh-step experiment. This differs from the rank check alone.

Depends on [H36](#h36), [H37](#h37).

## I15

**dimension-nineteen** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1b851969bb72256be113cae626a396a407fc0258/new/integration/report-35/01-bound.md) · Theorem 1 and supplied character data

Report 34 two-write service at minimum persistent memory, arbitrary complex retained rank and perfect coherent recovery with the supplied character inputs.

The reported price lies between 20 and 64 sent dimensions. At 19 only support size 14 survives the volume and exterior tests, and a positive sum of 21 squared norms excludes it. This does not identify the exact optimum.

Depends on [I09](#i09).

## M18

**coherent-tags** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6a95ced10dd240c1ce4735b5e99ed24b8b96f46/new/master-unification/returning/COHERENT.md) · Contract and pure-program specialization

The coherent tag processor at the stated kick cut, two equally frequent pure programs on the native 16-level carrier and perfect clean score.

Uniform mixing is forced exactly for absolute program overlap above 7/8. Subspace preservation can occur without a perfectly readable bit. This is a guarantee across compatible devices, distinct from testing the live channel.

Depends on [M16](#m16), [M17](#m17).

## A31

**information-order** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/751581770856c3cd82fe6ac4b3a07539f175e836/new/intrinsic-order/RECOVERY.md) · Finite rank and Order.lean

Banks of linear comparison readings on all profiles, arbitrary decoding and quotient by mutual recoverability.

The recoverability order is the subspace lattice. Each maximal chain from zero to full rank r has r strict gains because any larger jump can be refined. This defines information order without selecting a temporal first act.

Depends on [F15](#f15), [A15](#a15).

## A32

**local-questions** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f9da55efbb8ff63e9b578038a0500eb5f37de4c4/new/relational-origin/REPORT-97.md) · Result and Rounds.lean

The recurring marker service, with tests restricted to the two local scalars in Report 97 and adaptive regrouping of current classes.

Charge alone separates the twenty problematic occurrences. A single fixed binary test fails on the recurring task. Three answers suffice, as does the specified four-layer alternating binary circuit. The observation menu changes the tariff for A29.

Depends on [A29](#a29).

## G10

**even-batches** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4c5ff8ff45b19339d14b62d780d37ceaa6339e85/new/vacuum-continuum/closure/CUT.md) · §1 and Record.lean

Unknown minimum recorder from Two with empty first-pair intersection, named addresses, append-only batches from empty, only final raw supplemental bit exposed.

Even batches including empty leave 2n possible raw functions and n undirected paths given by cuts of one cycle. Empty and ordered pairs already contain all that information. A known installed path in G09 is stronger access.

Depends on [G09](#g09).

## M19

**nine-call-obstruction** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ff9e85d17d46f61e53fd05c6384d541d89fcc422/new/correspondences/26/Mask.md) · §§1–4 and exact finite certificate

The same deterministic exact comparison deadline, unknown independent report-sector qubit unitaries, adaptive classical routes and arbitrary classical memory.

The report strengthens the seven-contact exclusion through nine calls, so at least ten are required in this model. No sufficiency conclusion follows at ten. The finite relation certificates remain a separate review target.

Depends on [M15](#m15).

## E20

**order-measures** · separate-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/636234951f2152d5aca97635a8c1a70803e8ce2c/framework-20261223/SHARED.md) · What does not match, item 4

Compare equal one-act weights to measures on full admissible orders. Both require a specified sample space and conditioning rule.

Uniform local branching and uniform completed runs need not agree. With one choice ending immediately and a second splitting into two terminal choices, equal local weights give terminal masses 1/2,1/4,1/4 while uniform complete histories give thirds. One needs a continuation count to convert between them.

Depends on [E19](#e19), [F22](#f22).

## C64

**Core-LXIV** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/442f588e39bcf4bfef211abb0d035e0b93681996/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXIV-NONLINEAR-EQUIVARIANCE.md) · Exact result and XOR certificates

Finite binary quadratic space of even rank n≥6, nondegenerate polar form, full charged transvections, zero-constant questions through degree d≥2.

Evaluation space projects onto grades without an additive equivariant section. Restriction reduces to degree two. The charged stabilizer forces the quadratic correction to vanish on charged vectors, violating polarization on a positive pair. The doubled carrier of dimension 2D is an upper bound. A section is stronger than a group action.

Depends on [C63](#c63), [C61](#c61).

## C65

**Core-LXV** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/442f588e39bcf4bfef211abb0d035e0b93681996/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXV-COVARIANT-RECIPROCITY.md) · Orbit-spanning reciprocity, swap control

Finite binary grades, each measured-argument question linear, zero question only at zero, self-silence, covariance under basis turns, and orbit actors orthogonal to x spanning its perpendicular space for each nonzero x.

The fixed-point argument forces symmetry on the basis and excludes a radical. Each nonzero question has exactly the polar kernel. Both native charts pass all 255 span tests. Swapping questions 3 and 5 preserves separation and silence but breaks covariance at actor 1 on 2 and 32.

Depends on [P02](#p02), [A30](#a30), [C62](#c62).

## C66

**Core-LXVI** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/442f588e39bcf4bfef211abb0d035e0b93681996/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXVI-CHARGE-SECTOR-DEGREE.md) · General theorem, native table and sectors.py

Nondegenerate binary quadratic space of even dimension n≥4, one specified nonzero charge sector, all indexed answers, polynomials with zero constant term.

Interpolation first saturates at n−2. The degree n−3 obstruction is sector parity. A dual affine support cannot fit within that sector plus zero. Both eight-axis charts saturate at six. Arbitrary joint answers on all 255 grades still require degree eight.

Depends on [C61](#c61), [C65](#c65), [G02](#g02).

## A33

**reciprocal-product** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fe89f74ec3811e532ff94a13eb197c489ae2d718/new/reciprocal-expansion/Proof.md) · §§3–7 and Expansion.lean

Nondegenerate alternating binary space of rank r. Preserve every old comparison on marked inputs, transport one product by the full symplectic group, allow composite lifts and split old fusion.

The transported positive product costs r² ranks. An independent silent product costs r²−2 via the contraction kernel and perfect quotient. The tensor square attains coherent comparison transport without a linear section. A nonlinear product cannot preserve all old sum equations.

Depends on [C63](#c63), [C64](#c64).

## A34

**lift-length** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fe89f74ec3811e532ff94a13eb197c489ae2d718/new/reciprocal-expansion/Proof.md) · §§8–9

Rank r≥4 under the report's transport assumptions, one turn on any prepared nonzero grade priced as a step.

The reported exact lengths are 2r−3 on marked inputs and 2r−2 with group identities throughout. A supply of arbitrary prepared actors is an extra resource.

Depends on [A33](#a33).

## C67

**Core-LXVII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/74a795ef5631948b7e77000faf22eba462e7ea7c/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXVII-CHARGE-DIAGONAL-SPLIT.md) · Diagonal obstruction and matching construction

Original E or U basis, transported charged positive product, bilinear tensor readers with tensor comparisons, old marked comparisons and charge preserved, exact lifted group action.

The native orbit spans 28 wedge and 64 tensor coordinates. Comparisons alone cost 64. A charged mark differs from its square reader by a nonzero perpendicular direction, hence a full extra plane in a nondegenerate carrier. The sharp price is 66 under the stated contract. Removing the reader pairing leaves 64 versus 66 unresolved.

Depends on [A33](#a33), [C64](#c64), [C65](#c65).

## U11

**diagonal-charge** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/74a795ef5631948b7e77000faf22eba462e7ea7c/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXVII-CHARGE-DIAGONAL-SPLIT.md) · Diagonal-charge obstruction and TensorCharge.lean

One silent charged actor a, hit y, transported tensor increment a⊗a, product pairing and a polar refinement agreeing with the old charge on diagonals.

Polarization changes the charge on a⊗y by one. No choice of refinement preserving charged diagonals can make this tensor action invariant. The kernel proof checks this implication only.

Depends on [C67](#c67).

## U12

**sector-decoder** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/442f588e39bcf4bfef211abb0d035e0b93681996/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXVI-CHARGE-SECTOR-DEGREE.md) · Native filtration and sectors.py

Supply each of the four E and U sector banks separately as eight binary coordinate columns with the target singleton at the first point.

Native change evaluates all 255 monomials and derive recovers the target from eight bits. Independent elimination and substitution recover all 510 unit columns at degree six. Through degree five every monomial has even weight. The programming language permits a nonlinear decoder.

Depends on [C66](#c66), [F17](#f17), [N04](#n04).

## A35

**moving-signatures** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/771596757dbb57e7229c0c5dfc6c43649e6e414f/new/discovery-internal/BARE.md) · Eight maps and deletion obstruction

Eight actual elementary permutation tables under the nonsingular charged basis promise, unlabeled points.

The eight motion bits distinguish points and give coordinates with zero fixed by all. Delete a map and translation by its dual vector commutes with every survivor and moves zero. This counts maps, without a lower bound on table entries read.

Depends on [C62](#c62), [C65](#c65).

## A36

**cold-restart-cost** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/771596757dbb57e7229c0c5dfc6c43649e6e414f/new/discovery-internal/README.md) · Stream bound and common path

N≥1 stable objects in sequence in the 4320-state experiment, ten readers retain their last positions, count all preparation turns, no terminal return.

The reported simultaneous worst case is 19N reads and 5N+1 turns. Restarting from a free cold frame gives 25N. Reusing the frame saves N−1.

Depends on [A35](#a35), [F22](#f22), [H40](#h40).

## A37

**edited-actors** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/771596757dbb57e7229c0c5dfc6c43649e6e414f/new/discovery-internal/EDIT.md) · Breadth layers and roster 68 then 76

Independently supplied frames, directed writes to the actor roster permitted and priced equally with operations, then a fixed menu.

Two permanent writes first permit 24 operations per trial. The best of cold and permanent setup is min(25N,2+24N). This is a different storage contract from retained reader positions.

Depends on [A36](#a36).

## A38

**unmarked-policy** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/771596757dbb57e7229c0c5dfc6c43649e6e414f/new/discovery-internal/BARE.md) · Sharp symmetry cost

E chart, forget actor names and reader order, deterministic equivariant selection without asymmetric state. Count values of an external mark.

The reported minima are 8 for a legal chart, 24 for a perpetual chart and 48 for a perpetual chart with policy. A two-element stabilizer can persist down an all-absence path. This obstruction disappears with ordered slots.

Depends on [A35](#a35), [A36](#a36).

## A39

**causal-frontier** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/46acf1940542585f46555649668d20ee36be46cc/new/intrinsic-order/BRIDGE.md) · Exact finite versus infinite distinction

Countable connected positive family spanning separated profiles. Allow linear banks tested on the entire space and a positive parent equation x=a+b.

The parents already determine the child reading. In infinite rank paired basis elements indexed by the integers give a maximal chain of recovery-closed initial spans with no first positive member. In finite rank a maximal chain has a first gain. Neither case assigns a clock.

Depends on [A31](#a31), [F15](#f15).

## E21

**moment-join** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a4b3588f8bd88b48569ebaacd89c8e3d43ea4166/framework-20261223/closure/join/Join.lean) · JoinLater.lean, back_is_forth through one_moment

Binary module and self-silent symmetric bilinear comparison. For the parity result each kind occurs an even number of times in a finite walk.

A double crossing restores a place. An even count of each kind forces even length. A moved fact compares positively to its previous value and joint transport preserves silence. These conditions alone allow the finite 32-label model.

Depends on [E16](#e16), [E18](#e18).

## E22

**local-star** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/052db64c7029b3202f9cfb631bbc18d5a3ad9277/framework-20261223/checks/PlaceKeeps.lean) · PlaceKeeps.lean, line, flat and space

One site with 2, 4 or 6 mutually comparing links, subset comparison by parity of distinct ordered pairs. Require one actor meeting three pairwise silent distinct nonempty sets.

Two and four links fail. At six, actor 7 meets 9, 18 and 36. Shifting the refinement by comparison with 63 changes the charged count from 28 to 36 without changing polarization.

Depends on [E17](#e17), [E21](#e21).

## E23

**weave-clock** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/052db64c7029b3202f9cfb631bbc18d5a3ad9277/framework-20261223/checks/Weave.lean) · Weave.lean, flat and flat_all

Supply cyclic forward and backward schedules and integer knots in two spatial directions. Ties join consecutive moments or the active link.

The explicit knot map is bijective and realizes the four-kind ties. A time coordinate supplied by this schedule is compatible with the three-index description. It does not make a four-link site pass E22.

Depends on [E21](#e21), [E22](#e22).

## E24

**binding-scale** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d0e9aa2dc42b1b0f0799c32d8d4c60e6b4635059/framework-20261223/checks/HoldAndPart.lean) · HoldAndPart.lean, three through more

Positive a,g with cost a/s²−g/s^(d−2). Use continuous s>0 in three and four dimensions and s≥1 above four.

In three dimensions 2a/g minimizes the cost at −g²/(4a). At four, negative cost requires and suffices that g>a. Above four negative cost still requires g>a. This is a supplied energy law.

Depends on [E22](#e22).

## E25

**sequential-correction** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/052db64c7029b3202f9cfb631bbc18d5a3ad9277/framework-20261223/closure/PRIMITIVE-CLOSURE-AUDIT.md) · Steps 606 and 610

Two or more pairwise anticommuting steps and an equal signed sum over every ordering in characteristic zero.

Pair the permutations by swapping their first two entries. Contributions cancel. This retracts simultaneous production in step 606. Ordered conjugation has a different cost and does not establish that simultaneous rule.

Depends on [E23](#e23).

## M20

**delayed-product** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32a938ba791412bed2691548cc30d7155d173927/new/multiscale-learning/08/THEOREM.md) · Comparison and admissible futures, Seven.lean

A ready or finished service receives x,y, then receives t separately when pending. Expose readiness, completion and the stated finished response.

The future classes consist of one empty, two pending products and four finished replies. A zero second query distinguishes pending products. The delayed reply d=t+xy recovers t by XOR with xy. Wire assignment and latching remain additional resources.

Depends on [M05](#m05), [F22](#f22).

## M21

**fidelity-collision** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cbb4dfa0e7b3728ed30a68d02bc7625abb58d954/new/protected-realization/alternatives/HANDOFF.md) · Identical scores and Transport.sameSummary

Eight 256-outcome batches, specified zero-weight odd labels and fidelity summaries, screen F≤400 and G≤391.

Moving one count between the two invisible labels preserves the scores and G=201 while F changes from 400 to 401. Lean checks the arithmetic witness. No hardware execution or observed frequencies are asserted.

Depends on [F15](#f15).

## Q09

**buttons-and-bearers** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/41571466d918317f49a88803018160c29530c177/new/quaternionic-descent/GROUND.md) · Three experiments and transported reference

Fixed finite-memory streaming interface, separated readers, fresh settings and perfect law over every finite prefix. Compare a substitution transporting all preparations, probes and side channels.

The report identifies logical banks on reachable paths. A transported substitute preserves every adaptive outcome law by induction. Neither logical identification nor a lower bound of 256 active levels identifies the physical bearer. The finite rigidity test additionally needs stationarity and the minimum active dimension.

Depends on [Q05](#q05), [Q08](#q08), [U04](#u04).

## N12

**orientation-sign** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f7b964e39ec8dc7d895efa98b7a397ae771c70dd/obl-20261223/contact/SPAREPAIR.md) · Step 39 and controls

Real image of products, inverses and signs on one common spare wire J=XZ. Exclude dual, and do not supply an external phase orientation.

Replacing J by −J throughout preserves squares and comparisons, even when the words change. Dropping the shared square root of minus identity breaks 55 reported claims. A fixed literal pin does not measure an absolute orientation.

Depends on [N09](#n09), [Q01](#q01).

## T02

**passive-stopping** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/53a9e6f770fbb12efc597e9a7f9ffaefc1d7d4e0/new/track-t/passive/BOUNDARY.md) · All-digit and stopping theorems

Cone3D density lattice, g=0, twice-scaled passive record, odd n≥9 for the residual. Use the pinned height H, pivot parameters h,a and defect η.

The common rational boundary gives kernel dimension 1+η−rank S*. A sum of capped pivot valuations reaching H−h+a−η+1 excludes a line. The O(n³) precision bound decides each size separately.

Depends on [A14](#a14).

## T03

**passive-tail** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/53a9e6f770fbb12efc597e9a7f9ffaefc1d7d4e0/new/track-t/passive/TAIL.md) · Theorem (1) and §3

Complete passive histories, odd n≥9 and precision r≥7. Write s=floor(log₂ n).

The number of Smith valuations at least r lies between floor(n/2^(r−4)) and that number plus one. The largest lies in [s+4,s+6]. Unbounded precision losses coexist with rational rank guarantees.

Depends on [T02](#t02).

## T04

**separation33** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/53a9e6f770fbb12efc597e9a7f9ffaefc1d7d4e0/new/track-t/passive/Boundary.lean) · Boundary.separation33

The 16 pairs of residues 0 through 3 and scalar 376u+32v after removing the common denominator.

The scalar is injective modulo 128 and fails modulo 64. The kernel check concerns this fixture and numerical implications, leaving the derivation of the residual separate.

Depends on [T02](#t02).

## K14

**station-transversal** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/14041c2212975e8b5453a27b4298de5584b010dd/new/paper-frontier/24/Density.md) · Theorem and folding proof

The 54000 four-station sets generated by the specified permutations from 53 templates. Good stations have a common nonzero invariant bilinear form on linked returns.

A minimum hitting set has size sixty among 130 tested. Any dimension-four solution would have at least sixty bad stations. The transversal does not construct a solution.

Depends on [K12](#k12).

## A40

**fusion-geometry** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a3a8909d9b4cf074e7c2f8355bb6d8e607746f3f/new/nonabelian-fusion/Assembly.lean) · Assembly.geometry and lastEdge

Atlas laws, smoothing and strata assumptions, ambient connected metric space, equivariant inclusion and retraction, and radial contraction data for each finite subgroup.

Contraction descends to fixed spaces and gives the required nonemptiness and chains. Under the cone and relative openness premises, a point across the row boundary has nonzero coefficient. The physical realization of the atlas is an input.

Depends on [A24](#a24).

## A41

**fusion-gram** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1bea88461685a9fd608d7db208d04ef1ed07b4f7/new/nonabelian-fusion/NineLink.lean) · NineLink.sharpCost

All real inner product spaces and x,y,z with nonnegative e,p,f,o. Divide the squared norm sum plus e,p,f by two and then add o.

Six is the least common multiplier bounding the squared norm of x+y+z plus p+o by this denominator times the multiplier. Three equal nonzero vectors and zero slack attain six. The comparison alone does not identify a fusion category.

Depends on [A40](#a40).

## M22

**two-write-19** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/419baa83fea2be93cdac8d00cd43c32416af16e1/new/integration/report-35/01-bound.md) · Theorem 1 and §35.2

Integration 34 two-write experiment at minimum persistent memory, unrestricted perfect coherent recovery, arbitrary complex isometries.

The revised tensor normalization retains the exclusion of 19 in I15 and leaves 20≤Q≤64. The last candidate retained rank at 19 is 14 and the certificate uses 21 squared norms. Q=32 remains unresolved. Checking integer weights alone cannot certify the full reduction.

Depends on [I15](#i15).

## M23

**degree-six-barrier** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f210c7c7c226da59a2128e96a4f71bff23118378/new/integration/report-35/03-barrier.md) · Theorem 2

Q=32, retained ranks 8 through 32, the exact normalized scalar system (1), squared polynomials of degree at most three and equation multiples through degree six.

A degree-six refutation is reported impossible even with retained flatness. This limitation of a proof system does not supply feasible encoders.

Depends on [M22](#m22).

## M24

**fourth-copy** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/419baa83fea2be93cdac8d00cd43c32416af16e1/new/integration/report-35/05-fourth.md) · Theorem 4

Q=32, degree-six functionals satisfying (1) and retained flatness, ranks 9 through 31.

Some such functionals violate an additional fourth-copy inequality. Others at every rank from 8 to 32 pass it and both flatness tests. Passing one new inequality leaves extension to all degree-eight tests unresolved.

Depends on [M23](#m23).

## M25

**certificate-repair** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/419baa83fea2be93cdac8d00cd43c32416af16e1/new/integration/report-35/06-force.md) · Force table and JointLoops.obl

112 matching addresses, the specified pairwise orbit readings and 21 coefficient targets. Allow an additional binary fixed-end test.

Two ambiguous pairs prevent exact decoding. Asking whether A,B,E in sequence fixes any end repairs both, so one extra binary test suffices and zero fails. This bit indexes a calculation and does not enlarge the physical receiver.

Depends on [M22](#m22), [F16](#f16).

## D05

**determinant-floor** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2592499b19bab76d853c5c42838dbf92d4f4239c/new/open-exploration-20261228/finster/matrix30/floor/README.md) · Theorem 202 (1)

Trace reduction of 196, simultaneous diagonal reduction of 198, Ex≤1, and max(U²+h²,2x²−g²)≤x²+Tc(R−1)²P² almost surely, Tc=(√(10/3)+1)/(B(√(10/3)−1)).

The claimed lower bound is .94+(7/15)(B/2−1.1)(1−Ex). Retaining the determinant term controls the actual spectrum after spending the diagonal.

Depends on [D04](#d04).

## D06

**population-price** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/709e6386f49cfa9d159398a6762742d876994374/new/open-exploration-20261228/finster/matrix30/profiles/README.md) · Theorem 203 §1

Independent draws from a mixture of at most ten trace-four shape laws of finite second moment. Within each component the radius variance is bounded by each internal vector variance in its own signed planes.

After trace reduction S+κT≥(1+9κ)/80 for 0≤κ≤1/8, including the pure endpoint. Equality requires the uniform W law up to unitary. Components may contain continuous distributions.

Depends on [D05](#d05).

## D07

**population-tilt** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/709e6386f49cfa9d159398a6762742d876994374/new/open-exploration-20261228/finster/matrix30/operator/Tangent.md) · Theorem 200b (6)

Equal masses on ten W signs, bounded conditional traceless Hermitian first variations and the transformed averaged split vectors of (3).

The one-sided price derivative is at least 8/(5(2+√3)) times the mean of five split norms. This is local control under tilts, not a global minimum over all input laws.

Depends on [D06](#d06).

## C68

**Core-LXVIII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e816c382c2d9bf4c5a95a946be466623815ce54b/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXVIII-UNKNOWN-CHARGE-ACQUISITION.md) · Collision accounting, maximum degree tradeoff

Parity moments through degree six of a subset of at most M nonzero E or U grades in one unknown sector. Additional questions are zero-constant Boolean polynomials.

Each ambiguous pair consists of the two sector parts of one punctured affine support. At caps 64, 71, 72 and 135 the cumulative pair counts are 255, 390, 510 and 511. Fixed additional bits cost 0 below 64, then 7, 8 and 9 with jumps at 64, 72 and 135. Adaptation costs just one bit after ambiguity starts.

Depends on [C66](#c66), [U12](#u12).

## C69

**Core-LXIX** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e816c382c2d9bf4c5a95a946be466623815ce54b/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXIX-ALL-RANK-CHARGE-ACQUISITION.md) · Even-support version and all-rank law

Either quadratic type in even rank n≥4. Initial parity moments through degree n−2. Set b=2^(n−2), t=2^(n/2−1). Require even cardinality in the single unannounced sector.

Even parity removes the constant ambiguity. Minimum fixed extras cost 0 below b, n−2 from b through b+t−1, then n. One adaptive degree n−1 query suffices in every ambiguous case. This price excludes constructing the initial record.

Depends on [C68](#c68), [C55](#c55).

## K15

**five-trace-test** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a79fff42e2e9046b856d434df84ee5c378997acd/new/paper-frontier/24/Five.md) · Theorem and inverse trace test

A normalized real four-dimensional solution at one of the 130 stations, linked triangle returns and their inverses.

A common nonzero invariant form is reported equivalent to equal forward and inverse traces on words of length at most five. With K14 this would give at least sixty stations with a witness costing at most fifteen hit transitions each. Existence of the solution remains a premise.

Depends on [K14](#k14), [H38](#h38).

## K16

**odd-width** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5752d6457fcd4574d49b30b7888b2ac291620daa/new/field-acquisition/INTERLEAVE.md) · Interleaving construction and adversary

The public menu with odd rank r=2k+1≥3 and M=60k+O(log(k+1)) observations, controller widths r and n≥2r−1.

The source obtains T(r)=2(M+1) and T(n)=2(M+1+k). The increase r−1 uses linearly many observations. Optimality of the leading coefficient is separate.

Depends on [K10](#k10).

## E26

**record-clock-correction** · separate-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5da46c608efb7bc7ae55a159f901612e3504ed32/framework-20261223/closure/join/README.md) · Two corrections to run 109

A three-index joined net and binary crossings, with the cyclic scheduling hypothesis of step 614 allowed as one interpretation.

The very same ties permit a square lattice with moments. Repeated binary crossings can close. The abstract incidence data alone force neither an infinite net nor three spatial axes.

Depends on [E21](#e21), [E23](#e23).

## E27

**closed-worlds** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f21501b5b11ca69d1719ac10c9fcd47a632845e1/framework-20261223/checks/ComesBack.lean) · most_ways and reached

A real finite skew matrix A on n points with squared row norms k.

The squared determinant of I+A is at most (1+k)^n. The port checks this bound and equality when A²=−kI. The converse follows by Hadamard equality for the rows of I+A. This need not privilege a unique net.

Depends on [E26](#e26).

## G11

**gaussian-multientropy** · separate-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2dab8d6e0cba34e5a345bbfcb07e30819332f842/deep-pass-20261222/visual-atlas/GAUSSIAN.md) · Definitions 1–2 and Theorem 3

Pure tripartite fermionic Gaussian state in the specified Jordan–Wigner order with k modes in the smallest party and the defined Rényi-2 contraction.

The report bounds genuine multi-entropy by k log(125/81)/2 with equality at k three-mode blocks up to local Majorana bases and a residual block outside the smallest party. This uses Wick structure, distinct from binary counting entropy.

Depends on [G01](#g01), [O01](#o01).

## M26

**rev-c** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a8075612fd9800ffb2f2dbe96962104a31eff2d9/new/multiscale-learning/08/README.md) · Status and Build

Seven magnetic cells, fixed gates and event-driven delay model with the supplied electrical and winding assumptions.

The proposed Rev C uses the retained record to choose the next operation. Simulation and gate checks do not certify winding behavior. The design is explicitly unbuilt.

Depends on [M20](#m20), [M21](#m21).

## A42

**fusion-local-input** · separate-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c0164bad6d95d01d21a8b9387465da5229262dc/new/nonabelian-fusion/LOCAL.md) · Local geometric inputs

Assume a smooth polarizable variation on the compact marking gerbe, local sections and the stated radial and analytic data.

The proposed route supplies hypotheses for Chern and Flow. Algebraic and differential lemmas alone do not construct the complex orbifold or the compact Hodge input. The six in A41 is a bound in Gram coordinates.

Depends on [A40](#a40), [A41](#a41).

## C70

**Core-LXX** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3bd96b9e9c12f6877556c63126203d35ce70125e/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXX-COMPLETE-CHARGE-DEGREE-LAW.md) · Degree law and balanced affine flats

One unannounced sector, zero-constant parity moments in even rank n≥4. Put b=2^(n−2) and t equal to the larger sector size.

Minimum degree at positive cap M below b is floor(log₂ M)+1. From b up to t−1 it is n−1, then n. Even supports need zero at M≤1 and never need n. A balanced affine flat gives equal records at degree d with 2^d points per sector. Dual minimum weight excludes smaller cap collisions.

Depends on [C68](#c68), [C69](#c69).

## C71

**Core-LXXI** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3bd96b9e9c12f6877556c63126203d35ce70125e/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXI-SHARED-CHARGE-PLANE.md) · Orthogonal register and full continuation group

Preserve total charge in a nondegenerate orthogonal extension. Add a plane e,f with pairing one, q(e)=1 and q(f)=0. Marked inputs have no f component.

Replacing each actor a by a+(1+q(a))e realizes its turn and changes the carried bit by the old and new charges XORed. The differences telescope. Two added dimensions are minimal when a neutral actor can hit. Two extensions agreeing on marked inputs can still differ by the central turn on e.

Depends on [C67](#c67), [C70](#c70), [P02](#p02).

## U13

**native-charge-return** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3bd96b9e9c12f6877556c63126203d35ce70125e/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXI-SHARED-CHARGE-PLANE.md) · plane.py and core71-shared-charge-plane.js

The ten-port comparison matrix in each E and U chart, actor 6, initial carry zero and the 64 neutral grades with positive comparison to 6.

The balanced collision survives degree six. Mask 191 separates at degree seven. In Fundamental the lifted actor sets the f reading, the unlifted actor leaves it zero, and a second lifted turn restores all ten comparisons. The host supplies the charge filter and the extra plane.

Depends on [C71](#c71), [U12](#u12).

## E28

**maximal-localization** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b32f1948e6adec76ed9b9faef5734b9a4c4c61d/framework-20261223/checks/NobodyGoes.lean) · only_if and never_far

Real finite skew link matrix at the equal-norm determinant maximum. A²=−kI and R=(I+A)(I−A)⁻¹.

The inverse is (I+A)/(1+k). Every power of R lies in the span of I and A. Starting at one site therefore gives zero amplitude beyond its neighbors at every integer time. Maximizing this count can prevent propagation.

Depends on [E27](#e27).

## E29

**rolled-up** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b32f1948e6adec76ed9b9faef5734b9a4c4c61d/framework-20261223/checks/RolledUp.lean) · rolled_up and strictly

Finite nonempty wave sample, fixed background c and positive c+e for the varying contribution e. Use the product average when backgrounds vary independently.

Strict concavity bounds the mean logarithm by log(c+mean e), with equality only for constant e. Replacing an open direction by a constant contribution of the same mean can increase the count. This alone cannot determine a spatial dimension.

Depends on [E28](#e28).

## D08

**fractional-population** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1cc1eb9dc70cd93e87cdd6f5379b7ae7a3eacca4/new/open-exploration-20261228/finster/matrix30/fractional/README.md) · Fractional theorem

Same normalization and finite moments as 203. Finite measurable family of sets passing both hereditary row tests, nonnegative weights summing to one at each point almost surely and total weight ≤10.

The source extends S≥1/80 and the 203 equality classification to fractional covers, even if there is no disjoint ten-component partition.

Depends on [D06](#d06).

## C72

**Core-LXXII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b1a637041e7c76a05f7e90ede22d75d15d9d5319/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXII-SEVEN-TURN-CENTRAL-RETURN.md) · §§1–2 and core72-central-return.js

Nondegenerate binary grade space, the orthogonal plane of C71, full charge isometries fixing e and nonzero unrestricted projected actors. The odd relation needs rank at least six.

A charged turn changes displacement rank by one. Each fibre has a unique even lift and these compose. Append the turn on e once for an odd word. The seven nonzero members of an isotropic three-space give an odd identity below and the central turn above. The short-word exclusion concerns odd identities, not arbitrary circuit cost.

Depends on [C71](#c71), [K16](#k16).

## U14

**central-word** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b1a637041e7c76a05f7e90ede22d75d15d9d5319/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXII-SEVEN-TURN-CENTRAL-RETURN.md) · Native basis test in plane.py

E and U extended by e,f as in C71. Apply the charged lifts of 1,6,7,8,9,14,15 to each of the ten basis inputs.

The output fixes the eight old axes and e but sends f to f+e. The old f comparison alone cannot predict its new value. Appending one turn on e restores every measured basis comparison. The fixture checks the word and correction, without proving minimum length.

Depends on [C72](#c72), [U13](#u13), [F22](#f22).

## E30

**matching-choice** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3610965173cbdc0e7b4ff15eb18bf8c5c896a04d/framework-20261223/closure/PRIMITIVE-CLOSURE-AUDIT.md) · Six-step matching correction

Six mutually comparing steps, actor selecting one step from each of three disjoint pairs. The local comparison counts distinct cross pairs modulo two.

There are 5×3×1=15 perfect matchings. Disjoint pairs compare silently, and the actor meets each since 3×2−1 is odd. The witness cannot select which pairs are opposite spatial directions.

Depends on [E22](#e22), [E29](#e29).

## I16

**cyclic-splitting** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e816c382c2d9bf4c5a95a946be466623815ce54b/4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-second-pass-20261220/work/lean/Repair/HelixTail.lean) · every_cyclic_sp4_splits_in_cl2, lines 4366–4419 and helix.py --cyclic

One Cl2 value satisfying ValidCl2. Use the source definitions of symplectic readout, composition and powers.

There exists a valid representative with the same readout and an order from one to six. Its signed power is the identity there and no positive smaller power has identity readout. This says nothing about choosing representatives coherently across different generators.

Depends on [I08](#i08).

## C73

**Core-LXXIII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ae67195a26f6d132ceea904b4bb65df4e3d2a3cb/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXIII-FIXED-MENU-CENTRAL-COST.md) · Fixed menu breadth-first search and neutral budget

Original eight basis actors plus h(6)=6+e, one cost per turn, no e actuator. Compute on the ten-dimensional binary extension.

An odd projected identity is exactly a central return. An odd closed walk of length 2k+1 requires a same-layer edge at depth at most k. Both E and U first have one at depth ten. The minimum is 21. Three neutral lifts suffice and fewer cannot cancel the charge change with odd total parity.

Depends on [C71](#c71), [C72](#c72).

## U15

**fixed-menu-compiler** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ae67195a26f6d132ceea904b4bb65df4e3d2a3cb/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXIII-FIXED-MENU-CENTRAL-COST.md) · menu.py, native basis runs and separate 1024-state check

The nine fixed actuators and the unweighted search of C73. Breadth-first enumeration is external. Native inputs are the ten basis vectors.

The search reaches 2448029 and 11211226 matrices through depth ten. Each derived 21-turn word fixes the marked basis and changes f to f+e. A second application restores all ten readings. The JS source independently tests its supplied words on 1024 states per chart.

Depends on [U14](#u14), [C73](#c73).

## E31

**shell-flow** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/32663f86ab83c43da2166d5270f5e6642cc4f00b/framework-20261223/checks/AloneCosts.lean) · AloneCosts.lean, outflow, one_shell, shells and no_end

Oriented flows on a finite link set, disjoint shell cuts with nonzero net charge q and nᵣ crossing links. Compare increasing boxes with nᵣ=4(2r+1).

Conservation and Cauchy–Schwarz charge each shell at least q²/nᵣ in squared flow. Disjoint cuts add. The planar reciprocal series diverges, so there is no size-independent energy bound in this model. This assumes the flow and energy law.

Depends on [E24](#e24), [E28](#e28).

## D09

**fresh-or-shared** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b4428f3b3e413f973104b08fae4635afe1319f60/new/open-exploration-20261228/finster/matrix30/readout/README.md) · §1, balancing ten labels

A uniform five-bit record plus a discrete independent seed selecting one of at most K pairs of heavy labels, each encoder individually optimal. The W cost is .14 plus eight times the equality indicator.

With fresh independent seeds the minimum excess above .94 is max(0,1/K−1/5)/64. At K=5 uniform disjoint pairs achieve it. Sharing the seed between independent records instead costs 381/400 because conditional collision probabilities survive marginal balancing.

Depends on [D06](#d06), [D08](#d08).

## C74

**Core-LXXIV** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9ecb622d39c07fa87676744b59cd835257408298/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXIV-GAUSSIAN-CROSS-RETURN.md) · §1, invariant subspaces and converse

A finite real or complex orthogonal sum of declared parties and a self-adjoint involution T. Remove k before reuse.

The i,j block of the F09 loss through k is Tᵢₖ Tₖⱼ. These products vanish for all distinct triples exactly when each party splits orthogonally into local and partner spaces with invariant local and two-party sums. The off-diagonal ranges are orthogonal and the diagonal action preserves each by T²=I. Total loss can remain positive.

Depends on [F09](#f09).

## U16

**gaussian-cross-return** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9ecb622d39c07fa87676744b59cd835257408298/new/joint-acquisition-frontier/core-concordance-v1/core74-cross-return.py) · Core LXXIV §§2–3 and tools/cross_return.py using G11 equation (1)

Three two-coordinate parties, Γ the real skew covariance from the reflection I−2J/3 with J all ones, T=iΓ. Adopt the manuscript determinant identity for GM₂.

The sum of squared off-diagonal defects is 64/27, twice Σ. The exact determinant ratio is (125/81)², so GM₂ reaches log(125/81)/2 in this case. Swapping the first two axes instead gives ratio one. Coordinate signed permutation involutions have zero cross-returns. This example does not verify the general entropy inequality.

Depends on [C74](#c74), [G11](#g11).

## E32

**rolled-direction** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243fae31bc8e599d98b1567976acc31908c74ef1/framework-20261223/closure/PRIMITIVE-CLOSURE-AUDIT.md) · Finster on item 9 and shell count check

Three pairwise anticommuting steps with relations silent to each step, no odd rings. Compare the abelian translation net modulo the vector (2,2,2).

Pairwise parity constraints force relation exponents all even or all odd. Odd total length excludes the latter. The quotient still has six distinct neighbours and no odd closed walk, yet only two free translation directions. The shell energy argument needs its own persistent isolated charge and bounded energy hypotheses.

Depends on [E30](#e30), [E31](#e31).

## C75

**Core-LXXV** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/29e0909a2efec69b53640dd07e90db7480325a05/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXV-NINTH-ACTOR-OPTIMUM.md) · Orbit enumeration and all-menu bound

Keep the eight basis actors, allow one charged lift of any of the 135 nonzero neutral grades per chart, deny direct e, price a turn at one.

The minimum over ninth actors is 21 on E and U. Basis symmetries reduce the menus to 13 and 11 orbits. No representative has a same-depth edge through depth nine. Grade 6 supplies a matching upper bound. This does not assert that every menu attains 21.

Depends on [C73](#c73), [U15](#u15).

## U17

**party-choice** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/29e0909a2efec69b53640dd07e90db7480325a05/new/joint-acquisition-frontier/CROSS-BOARD-20270102-1615.md) · Next common test, integration construction in tools/party.py

Linearly extend native basis readings, take the complex permutation representation on three f-bearing pairs and admit the indicated unitary measurements. Use the same fixed ninth actor in each chart.

Both charts induce the same exchange. A coordinate party split yields Σ=0. Mixing only the second triple by I−2J/3 yields Σ=32/27. The corrected action is identity in both descriptions. Turn data alone do not select an entropy, and no sourced phase or measurement apparatus follows.

Depends on [C75](#c75), [U16](#u16), [U04](#u04).

## E33

**repeat-steps** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c28536cb84fb1007bf55f9898480234eef6b13ac/framework-20261223/checks/SameAgain.lean) · SameAgain.lean, squares_add, no_odd_row, more_come_back and fewer_ways

Ring steps anticommute pairwise and have two-sided inverses for squares_add. For parity take three right-invertible steps, 1 distinct from −1, ordered nonnegative powers multiplying to ±1.

The square of the summed forward-minus-backward steps has only single-axis terms. Each pair of exponents has even sum. Separately an additive quotient can only increase the count of zero-sum words at each length and hence their positively weighted partial sums. Signed cancellations need separate control.

Depends on [E32](#e32).

## E34

**dimension-retraction** · corrected · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7e024546fa26da411d8f9798703e8264cae24520/framework-20261223/closure/join/README.md) · Run 109, update on step 646

Six neighbours may include partners and closed directions. Do not restrict the network to a single lattice family.

The proposed upper restriction by counting ways is withdrawn. Isolated charge with bounded cost and two charges bound by weak coupling are independent requirements of the remaining argument. Neither is established as a primitive necessity.

Depends on [E24](#e24), [E31](#e31), [E32](#e32).

## E35

**six-link-comparison** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c28536cb84fb1007bf55f9898480234eef6b13ac/framework-20261223/checks/WhichNetScan.py) · WhichNetScan and SameAgainScan, printed comparisons

Use the pinned sample grids to evaluate log ways per site. Compare the open three-axis net, flat triangles, and the two diagonal closures with opposite signs.

The open value rounds to 0.93544. Triangles and the minus closure both round to 0.9447 with positive sampled minimum energy. The plus closure rounds to 0.9253 with a zero mode. These finite numerical comparisons leave the physical selection law open.

Depends on [E33](#e33), [E34](#e34).

## N13

**M19-count-rotation** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/79bfe904769aec16b5db19f439e9892041f678ad/algorithm-20261223/ALGORITHM.md) · §1.27, part 1

Assume coherent addition with relative phase fixed on a real plane, an orthogonal quarter-turn J with J²=−I, integer counts a,b not both zero. Normalize aI+bJ by the square root of a²+b².

The result is a rotation. Its square represents (a+ib)/(a−ib), whose only possible finite-order values in the Gaussian rationals are ±1 and ±i. Thus finite order requires ab=0 or equal absolute counts, and these suffice. An infinite order on this plane alone gives no general computer.

Depends on [F10](#f10), [U04](#u04).

## C76

**Core-LXXVI** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2c85a779b9b5563e4e10d0267f31cf0d2fb16457/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXVI-ONE-MIXER-GENUINE-ENTROPY.md) · §§1–3, core76-gaussian-mixer.py and tools/mixer.py

Restrict the observed exchange to two pairs. Supply a real rotation mixing coordinates one and three, group coordinates as 1,2,1, double into a pure Majorana covariance and write x for squared sine.

The three-path invariant Σ=4x(1−x) peaks at 1/2. The realignment trace is (1+x²)²/16 and the product of purities is (1+x)²/16. Genuine Rényi-2 entropy log((1+x)/(1+x²)) peaks uniquely at √2−1. The ratio to Σ ranges between the sharp limiting constants 1/8 and 1/4 in the interior.

Depends on [C74](#c74), [G11](#g11), [U17](#u17).

## C77

**Core-LXXVII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2c85a779b9b5563e4e10d0267f31cf0d2fb16457/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXVII-COHERENT-COUNT-ENTROPY-OPTIMUM.md) · Exact finite-count obstruction, integer search and tools/mixer.py

Use the coherent quarter-turn on the specified mixing plane with positive integer counts a,b and x=b²/(a²+b²). Bound the sum of counts, excluding other implementation costs.

Exact attainment would require a⁴=2b⁴, impossible by parity of the exponent of two. With t=√2−1 and K=(1+√2)/2 the deficit is log(1+K(x−t)²/(1+x)). Checking both integers bracketing the crossing at each total gives (44,37) at cap 128 and (19723,16585) at cap 100000 by exact comparison.

Depends on [C76](#c76), [N13](#n13).

## E36

**axis-symmetry** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d75727c729d123247db43ec0c1e79a1828111097/framework-20261223/checks/AllOrNone.lean) · AllOrNone.lean, one_step, all_or_none and goes_on

The relation subgroup of integer step vectors is closed under each independent sign flip and every axis permutation.

Subtracting a flipped relation isolates a doubled coordinate. Permutations put that period on every axis. Thus an endless axis forces the entire relation subgroup to vanish. The diagonal subgroup in E32 fails the independent flip premise.

Depends on [E32](#e32), [E33](#e33).

## E37

**finite-mass-response** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d75727c729d123247db43ec0c1e79a1828111097/framework-20261223/checks/GetsHeavy.lean) · GetsHeavy.lean, no_mass, stays and goes

A nonempty finite wave family and mean response m/(E²+m²), using totalized division at zero. A fraction at least r m have absolute energy at most m for positive m, or all have absolute energy at least g>0.

The response is odd and zero at zero. Under the first premise it is at least r/2. Under the gap premise it is at most m/g² for nonnegative m. A persistent finite positive limit needs further control of the family and the order of limits.

Depends on [E35](#e35).

## C78

**Core-LXXVIII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5e137a673a1daf4447978ea94df64959ffa096ee/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXVIII-MAXIMAL-ENTROPY-BINARY-COUNT-OBSTRUCTION.md) · §§1–3, one-particle realignment, squareclass lemma and two-stage split

Real three-mode one-particle state with populations a+b+c=1. For synthesis start localized, allow only finite real binary normalized integer rotations, signs and permutations. No postselection.

For τ=abc/(a²+b²+c²), GM₂=log(1+4τ+8τ²)/2 has its unique population maximum at uniform thirds. Binary normalizers have even valuation at three, excluding the required square root. In the specified two-stage family the best entropy loss at total first-stage cap L is of order L⁻⁴ by the Pell recurrence.

Depends on [G11](#g11), [N13](#n13), [C77](#c77).

## N14

**signal-reuse** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4d7db6717dbbf4c128e7c51bf8ec4565772cd425/new/promotion-question/Reuse.lean) · Reuse.lean, encode through reversible

An alternating reciprocal binary bank with the cancellation laws of Reuse.Bank. Let P(u,v)=turn(u,v)+v, f(x)=B(a,x)B(b,x).

P(b,P(x,a)) gives f(x)b and comparing this to x returns f(x). If B(a,b)=1 no fixed grade can do so on all x. The three-turn control acts on x by turn(t,x) when f is true, fixing x otherwise. Orthogonality of t to a and b suffices for involutivity.

Depends on [A30](#a30), [A33](#a33).

## N15

**native-promotion-test** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4d7db6717dbbf4c128e7c51bf8ec4565772cd425/new/promotion-question/README.md) · native/Plane.obl, Gate.obl, RankFour.obl and RankEight.obl

Use exactly the four supplied banks and the Fundamental evaluator. Invert all verdict requests in a bank as a control.

All 19 requests match and all controls reverse satisfaction with unchanged evidence. These are checks of supplied programs. Independent reversible reuse has a weaker contract than a single grade representing a question at every probe.

Depends on [N14](#n14), [N04](#n04).

## G12

**twin-fronts** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9c90d9becb118f2e2f0c8fc11c4e159eabf084ee/deep-pass-20261222/visual-atlas/CHANGELOG.md) · Visual atlas changelog §37

Four designed pairs with matching front inscriptions and different facts assigned at the back.

Any reader restricted to the common front gives the same result on both members. In particular it cannot decide whether the bearers exchanged. This is an illustration of access restrictions. The physical fabrication and the geometry of each exported model have not been verified here.

Depends on [U04](#u04).

## E38

**framework-inputs** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b7b3abfdcbfb8574cb9384e5c8ed7735d3ca14af/framework-20261223/CHAIN.md) · CHAIN step 662, ten inputs and exclusions

Separate counting and repeatable steps from symmetry, an endless direction, link dynamics and charge, vacuum and mass assumptions.

The revised framework treats isolation and weak binding as demands and explicitly supplies masses for the relevant species. It lists ten inputs without proving independence. The finite response result cannot set an electron mass.

Depends on [E34](#e34), [E36](#e36), [E37](#e37).

## C79

**Core-LXXIX** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b903e5a002339b415a16a744e0f2afe70b6b6c5d/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXIX-FINITE-ADAPTIVE-COUNT-OBSTRUCTION.md) · §§1–3, integral ring and restart example

A localized input, basis ancillas, integer binary normalized rotations, i phases, coordinate measurements and a finite complete adaptive tree. Require a pure uniform k-mode target on every nonzero branch.

For any prime p congruent to 3 modulo 4 dividing k, the unnormalized branch weights lie in pR for R integral over the rationals localized at p. A finite sum cannot equal one. The four-mode heralding protocol succeeds with probability 3/4 per fresh trial. Unbounded restarts lie outside the theorem.

Depends on [C78](#c78), [N13](#n13).

## C80

**Core-LXXX** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b903e5a002339b415a16a744e0f2afe70b6b6c5d/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXX-NORMALIZATION-ARITY.md) · §§1–2, ternary witnesses and induction on size

Allow coherent preparation of normalized integer vectors on selected disjoint blocks. Distinguish breaking the integrality obstruction from constructing every uniform state.

Three inputs suffice to introduce 1/p into the coefficient ring for each prime p congruent to 3 modulo 4. Four inputs suffice for every finite uniform size via Lagrange and two successive uniform splits of each square block. The construction does not show four necessary.

Depends on [C79](#c79).

## C81

**Core-LXXXI** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b903e5a002339b415a16a744e0f2afe70b6b6c5d/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXI-DYNAMIC-REUSE-VERSUS-PROMOTION.md) · §§1–3 and core81-dynamic-product-reuse.js

Original eight root turns on each E and U chart. Answer the transported product initially on pair 1,2 for every allowed continuation. Only a fixed supplement alphabet may be added to the present bit.

The 6720 ordered pairs span 36 dimensions as Boolean functions and separate 256 inputs. The two present fibres have sizes 192 and 64, so 192 supplement symbols are necessary and sufficient with reuse across fibres. Applying the same computed actor twice restores the second input in all 65536 pairs per chart.

Depends on [N14](#n14), [N15](#n15).

## C82

**Core-LXXXII** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b903e5a002339b415a16a744e0f2afe70b6b6c5d/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXII-PRODUCT-ONLY-ACQUISITION.md) · §§2–5 and core82-product-only-acquisition.js

Identify an arbitrary rank-eight grade solely by independent charged positive pair products. One answer costs one read. For the average use the uniform counting law.

The fixed minimum is twelve and adaptive worst case nine, with optimal average 8.25. Eleven columns contain 704 ones but distinct rows require at least 712. The all-zero adaptive branch needs at least nine by the transversal argument. The hot basis attains depths 7,8,9 on 64,64,128 inputs.

Depends on [C81](#c81).

## C83

**Core-LXXXIII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b903e5a002339b415a16a744e0f2afe70b6b6c5d/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXIII-POSITIVE-PRODUCT-FORCE-COMPLEXITY.md) · §§1–3, homogeneous encoding and markers

Allow growing split rank, explicit positive charged product pairs and the attained all-zero record. Count nonzero members only.

Existence of a nonzero grade is NP-complete, its count is #P-complete and forcing zero is coNP-complete. Two anisotropic planes and m=1+n+c hyperbolic planes implement 7+2n+6c queries. The Boolean reduction gives exactly one nonzero grade per satisfying assignment. Fixed rank eight has no such asymptotic conclusion.

Depends on [C82](#c82), [K01](#k01).

## U18

**native-product-panel** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b903e5a002339b415a16a744e0f2afe70b6b6c5d/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXII-PRODUCT-ONLY-ACQUISITION.md) · tools/product.py and ProductClause.recover

Allow the supplied comparison matrices in both charts. Fundamental evaluates product columns in four blocks of 64 inputs. The adaptive policy and fixed panel are external.

In each chart 24 distinct columns match the formula, all 256 rows of the twelve-column panel differ, every deletion loses separation and the three adaptive depths agree with C82. Sixteen native requests and sixteen separate inversions check the supplied two-factor questions across both charts.

Depends on [N15](#n15), [C82](#c82).

## U19

**clause-local-laws** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b903e5a002339b415a16a744e0f2afe70b6b6c5d/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXIII-POSITIVE-PRODUCT-FORCE-COMPLEXITY.md) · ProductClause.lean, marker, anchor and clause

Boolean variables and false-literal indicators. Work with the four local clause products on the anchor-one branch.

The two marker coordinates vanish exactly when their three products vanish. The anchor gate forces every other variable to zero when the anchor is zero. At anchor one the four clause equations uniquely fix z to the product of the first two indicators and exclude exactly the false clause. These local lemmas leave the general size and complexity argument to C83.

Depends on [C83](#c83).

## N16

**reader-selection** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3421ea649be3430e4223f68b6d80c84765fc5831/new/promotion-question/Proof.md) · Proof §§4–5

Finite nondegenerate alternating binary space of rank r. Allow pointwise choice from a fixed list of grades for a Boolean question vanishing at zero.

The minimum list size is 1+r minus the largest dimension of a subspace on which the question is linear. All candidates agree on the common kernel of their differences. Conversely extend a maximal linear restriction and add a basis of its annihilator one element at a time. Correctness by one common reader on each triple x,y,x+y forces additivity.

Depends on [N14](#n14), [A33](#a33).

## N17

**store-product-question** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3421ea649be3430e4223f68b6d80c84765fc5831/new/promotion-question/Proof.md) · Proof §5, question code

Any unordered pair with B(a,b)=1, without a charge restriction. The retained code alone must answer every later probe, with fixed encoding.

There are (2^r−1)2^(r−2) distinct questions. The support differences recover the annihilator of the two axes and distinguish their unordered pair inside the recovered plane. Storing a+b and a canonical representative modulo that sum costs 2r−2 bits. C81 instead varies the source with a fixed charged question.

Depends on [N16](#n16), [C81](#c81).

## E39

**square-weights** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/939a74ff4d99672b82a23a48213c300e6b1d0b68/framework-20261223/CHAIN.md) · Step 666 and EachOnceScan.py

One angle on the specified finite periodic lattice. Allow at most one traversal per square per round. Compare three choices of orientation counting and two initializations.

The three weights are (1+2 cos F)², 2+2 cos F and (2+2 cos F)². The 600-round and 6000-round logs reproduce. For B from random initialization the measured cost ratio changes from 0.59 to 0.33. This model needs an orientation convention and a sampling protocol.

Depends on [E38](#e38).

## E40

**conserved-forms** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c6c46ef868bc9ea69e60118a895c6bf345b3b158/framework-20261223/checks/NothingLost.lean) · NothingLost.lean, size_kept and all_kept

Finite real skew matrix A, round R with R(I−A)=I+A, invertible I−A. Let S commute with A.

R is orthogonal and Rᵀ S R=S. The round commutes with each commuting S. Separately invariance under all left multiplications forces a one-link cost to be constant and a closed path transforms by conjugation. A translation to physical mass assumptions needs further input.

Depends on [E38](#e38), [E39](#e39).

## R03

**nonzero-report-bias** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bedf8ac9baff6e9af5736346cb8a198bada58865/new/report-parity/Sharp.lean) · ReportParity.total and exists_bias, Sharp.characters through sharp

Finite nonempty population of nonzero d-bit reports with common real weights totaling one. Use nonnegative weights for entropy.

The nonempty Walsh biases sum to −1 and at least one is at most −1/(2ᵈ−1). Equality in the minimum bound forces total mass 1/(2ᵈ−1) on each nonzero report. A uniform report law attains it, and different weights within each report fibre are allowed.

Depends on [O02](#o02), [F15](#f15).

## R04

**positive-form-check** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8b5b4bdb234542f75713589fe2141f1613ded792/new/positive-receipt-certificate/verify.mjs) · certificate, wedge, matrixRank and check

Standard nondegenerate alternating binary form in each even dimension 2 through 20. Fix exactly the labelled positive receipts produced by the four-block construction.

Binary elimination finds receipt rank N−t for N=binomial(2t,2). Enumeration of all 2ᵗ compatible coefficient vectors finds one full-rank form in every tested dimension. This is the finite attainment check. Discovering the receipts and proving the general lower bound are separate obligations.

Depends on [K04](#k04).

## R05

**active-cut-hit** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/91eb665ace07d58bde5d238b1f445ea17c336891/new/site-binding/Binding.md) · §4, two displayed contact equations

Fixed recipient v, one possible issued turn with actor a, no interference or restoration before the reading. Write s for actual delivery and grant an unchanged reader r.

The before/after comparison difference equals s B(a,v) B(r,a). If both pairings are one, this determines delivery. A missed or skipped call is indistinguishable when B(a,v)=0. A reader moved with the recipient can lose even the hit distinction. Occurrence at an intended unique bearer still needs its own premise.

Depends on [P02](#p02), [A07](#a07), [H20](#h20).

## R06

**anonymous-bilinear-intervention** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Action.md) · §3 local turns and §4 atom reconstruction

A separated alternating binary space and elementary basis F. Give common x,y to the same actual factors before XOR aggregation. Allow the local difference of a turn to act as a grade and read the complete vector output.

The two differences yield Y(x,y)=Σᵥ B(v,x)B(v,y)v. For the old invertible aggregate L, Y(L⁻¹z,L⁻¹w) is coordinatewise product in F. Minimal nonzero elements under u≤z iff u*z=u recover the unordered actual factor values, and hence their graph. One affine factor call per unresolved lane factors through L instead.

Depends on [P02](#p02), [H04](#h04).

## R07

**geometry-double-cosets** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/205315ff8f069cc7f62ba44630e46e5d85cb8e47/new/geometry-identifiability/README.md) · §2, Algebraic enumeration and Lawful renaming

One separated binary bank with spanning positive-generated population S. A frame is a basis in S with closure S. Fix shape G and let H be the subgroup of the bank automorphism group K preserving all extra fixed data.

Ordered realizations of a feasible labelled graph form a K-torsor. Unordered pointwise bank realizations number the order of K divided by the order of Aut(G). Remaining H-orbits are double cosets with H on the left and Aut(G) on the right. A graph can be uniquely determined while multiple resident sets survive. First filter actual trials and permissions when the extra data constrain the frame.

Depends on [F15](#f15), [H09](#h09).

## R08

**anonymous-count-instruments** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6e20066f17a1100b3145adb66fe0b80022305eda/new/operational-geometry/README.md) · §III, partition table and exact weighted branch recurrence

The eight-site 120-profile bank, five fixed path sites, genuine repeatable counts of responses among all three exterior sites. Declare actor menu and price one delivered symmetric result.

A symmetric channel detects the cube exactly if it decodes exactly-one or majority. The minima are seven and eight calls respectively, for intervals or all nonzero path sums. Full counts cost seven on intervals and five on all sums. A collective measurement, omission of a responding factor or undisclosed outside binding changes the contract.

Depends on [H13](#h13), [R05](#r05).

## R09

**exact-one-cube-bank** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6e20066f17a1100b3145adb66fe0b80022305eda/new/operational-geometry/Operational.lean) · Operational.twoTables, reject, select and cube

Three sorted five-bit exterior columns on the fixed induced five-path, three interior exterior-edge bits, and exactly 120 odd profiles on the resulting eight-coordinate bank.

The seven given exact-one answers hold iff the columns are (10,17,21) with exterior-edge mask 1. Before the charge check either that triple or (9,18,21) is possible. This verifies the finite classifier and its dependence on charge. Exact price across feasible frames requires the separate lower-bound audit.

Depends on [R08](#r08), [H09](#h09).

## R10

**compensated-return** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6f95c3d986176a3e70dc7fa84e260a01eb521373/new/reuse-rigidity/README.md) · The experiment and the obstruction, equations for E

Two individually qualified forward and return frames with fixed XOR wiring. Tests expose full summed response Eₓ, including unit, diagonal, basis and idempotence checks.

The four-factor complementary-triple example passes those checks but gives E₃(1)=13 and E₁(3)=1. The family fails reciprocity and additivity in the selector. A proof for a single symmetric trilinear candidate requires verification of that premise before applying it to live two-stage output.

Depends on [H04](#h04), [H18](#h18), [R06](#r06).

## R11

**tree-metric-extension** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/eaa65479ee5305e610080f1f1a45c2784e42f5e2/new/observer-composition/interlock/Metric.md) · Metric §1, extension theorem and residual-ancestor proof

Connected undirected graph P of actual cuts with unit edge distances, rooted target tree T, consistent calibration f on a nonempty finite subset S. A decoded raw step may stutter or change any b service edges.

A total decoder exists iff d_T(f(s),f(t))≤b d_P(s,t) for all calibrated pairs. It selects the deepest ancestor certified by a residual depth from S. Thus the optimal integer b is the maximum rounded-up calibration distance ratio. This can permit skipped service states.

Depends on [A28](#a28), [H01](#h01).

## R12

**proposal-component-clauses** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/eaa65479ee5305e610080f1f1a45c2784e42f5e2/new/observer-composition/interlock/Metric.md) · Metric §2, necessity and sufficiency of binary clauses

Actual undirected move edges with supplied proposal labels, target rooted tree with distinct labels on adjacent edges, fixed calibrated cuts. Each step must stutter or cross a target edge carrying the actual proposal label.

For each target edge delete the physical edges with that label and assign one cut bit to each component. Calibrations, child implies parent and sibling exclusion are necessary and sufficient binary clauses. On an actual edge only bits of its label may change, so the decoded path has length at most one.

Depends on [R11](#r11), [A25](#a25).

## R13

**issued-word-interruption** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/eaa65479ee5305e610080f1f1a45c2784e42f5e2/new/observer-composition/REPORT-52.md) · Observer 52 §§4–6, E ordered endpoint and refusal tape

The specified E and U starts and raw slot-indexed F18 offers, all intermediate cuts allowed. Compare a scheduled lawful service with unrestricted execution.

The eleven-hit E activation roster is also reached by five raw hits without its prescribed initial contacts. Two exact U rosters 24 service edges apart are two raw hits apart. An eight-grade scheduled word can compute the endpoint while writing at an intermediate refusal cut. Endpoint capability alone does not establish the route.

Depends on [A28](#a28), [R11](#r11), [R12](#r12), [A07](#a07).

## R14

**split-cell-rank** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f48b453b4edbb04413d2e150b329df182f49ff0/new/network-holonomy/Bridges.md) · Rank per refinement

Full-support weights on a finite population, P projects orthogonally to current record cells and T multiplies by a test sign. Refine by adding the sign bit.

Each normalized cell indicator has return-defect eigenvalue 1−mᵢ² with mᵢ the mean sign on its cell. Rank counts cells split by the test. Sequential ranks add to the increase in cell count. The trace weights each split by its within-cell balance and is a different quantity.

Depends on [F09](#f09), [C58](#c58).

## R15

**conditional-mean-trace** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f48b453b4edbb04413d2e150b329df182f49ff0/new/network-holonomy/Bridges.md) · Span per panel

A finite full-support probability law, centered readouts spanning H, target partition Y with M nonempty cells, centered cell indicators spanning L. Use the Moore–Penrose inverse of readout covariance.

One plus the trace of inverse covariance times covariance of the conditional means equals 1+tr(P_H P_L)≤M. Equality holds exactly when L⊆H. Three signs can jointly identify six rows while their linear span gives trace count four. Including their products can recover the missing span.

Depends on [R14](#r14), [G02](#g02).

## R16

**deferred-history-alphabet** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4fdbdf0d23d4cd7fb1aa012ee597048d00c6e566/new/vacuum-continuum/closure/PRICE.md) · §1, equivalence and minimum comparison menu

A path of n addresses, known initial and final subsets and m intervals. Each interval has one accepted reversible neighboring token move, or at most one when s=1. A deferred Boolean request may read any specified cut and probe.

A color record prices full routes iff it separates every local successor fork. An unresolved fork gives a two-step closed collision. When all forks resolve, the alphabet is the mth power of A+sI entry by entry. Fixed linear comparisons need ceiling(log₂(n−1+s)) wires, assigning distinct adjacent address differences and avoiding zero if stays are admitted.

Depends on [F22](#f22), [F15](#f15).

## R17

**missing-fork-rate** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4fdbdf0d23d4cd7fb1aa012ee597048d00c6e566/new/vacuum-continuum/closure/PRICE.md) · §1, Even getting the growth rate right

Finite compiled path of even length in addresses n≥4 and a fixed linear F8 menu with identical endpoint and timing conventions as R16. Measure worst endpoint alphabet growth at fixed size.

The adjacency spectral rate s+csc(π/(2(n+1)))−1 is achieved iff all local forks separate. A linear ambiguity occurs in the top half-filled sector. Replace one of two equal-colored two-step returns and bound representative counts by a strictly dominated triple-step matrix. For nonlinear colors it suffices to separate forks in the maximizing sector.

Depends on [R16](#r16).

## R18

**jump-lower-bound-kernel** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/eaa65479ee5305e610080f1f1a45c2784e42f5e2/new/observer-composition/interlock/formal/Power.lean) · Power52.two_step, price and interruption

Supply the target distance triangle inequality and distance bounds on each consecutive decoded raw step. For interruption use an injective suffix.

Two decoded steps of size at most b span at most 2b. A finite path with k such bounds spans at most k·b. The interruption theorem preserves inequality after an injective suffix. The numerical witness and graph calibration are inputs to these generic inequalities.

Depends on [A28](#a28), [R11](#r11), [R13](#r13).

## R19

**intrinsic-flatness** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/78cc9c69eaba7d1d61f6d39f283bf2037586ce49/new/apex-intrinsic/README.md) · §3, mandatory negative control and intrinsically flat graph

Use the supplied one-sided curve family with positive depth d, geometric size comparable to d, and the stated endpoint matchings. Read the magnitudes jointly with depth.

A flat change of clock can kill all time derivatives while keeping a power law in depth. Changing the actual half-angle graph to u=2^(−1/(2d)) makes the separation smaller than every power of depth despite a regular depth coordinate. All-order agreement alone does not force the same return across the cut.

Depends on [G04](#g04), [G01](#g01).

## V41

**channel-resolvability-definition** · definition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · §1, Definitions 27–30, 36–37

Finite-dimensional CPTP channel, worst-case tensor-power source and trace-distance tolerance. Capacity uses entanglement transmission or identification codes under their stated error criteria.

R measures the log rank of an approximating input per channel use. Q measures logarithmic transmitted dimension. C_ID counts double-logarithmic code size, while C_ID^sim also requires a shared measurement. These resource units and error orders differ.

Depends on input.

## V42

**partial-trace-capacity-split** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 1 and §2A

Partial trace from C^d⊗C^k to C^d, or the same trace followed by appending I_k/k. Positive integer d,k.

R=max(0,log₂(d/k)) and Q=Qhat=log₂d. Grouping d^n eigenvalues in groups of size k^n gives an exact preimage of rank at most ceil((d/k)^n). The maximally mixed output requires approximate rank at least (1−ε)(d/k)^n. Strict inequality requires d,k≥2.

Depends on [V41](#v41), [F15](#f15).

## V43

**regularized-fibre-coherent-information** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 2

Fixed finite-dimensional channel and any fixed block k. Test the output with repeated copies of a single k-block target, then take the vanishing-error limit.

The supremum over k of the worst exact fibre minimum of positive coherent information divided by k is at most R. Subadditivity and compactness prove the lower bound. The source's universal upper comparison with Qhat uses its cited coding converse. Equality of Qhat and Q requires separate evidence.

Depends on [V41](#v41), [F15](#f15).

## V44

**channel-structural-equality-classes** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Corollary 3

Injective channels, degradable channels, or PPT Choi channels, considered as separate cases.

Under injectivity and under degradability the fibre minimum collapses, and the regularized coherent information theorem gives Q≤R. Exact Q=R via the quoted sandwich needs Qhat=Q. PPT uses the reduction criterion and a soft-covering achievability argument. The source proof of fibre constancy alone does not establish all three capacity equalities.

Depends on [V43](#v43).

## V45

**parity-rigid-channel** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 4 and §4 Ch-05

M_{3→2} is identity on the qubit sector, preserves its internal coherence, discards cross-block entries, and replaces the excluded basis population with I₂/2.

All single-copy outputs have pure preimages. A uniform even-parity k-copy output has the unique input in the clean sector and pays rank 2^(k−1). Under approximate output matching the odd effect controls excluded input weight. R=Q=1, with I_cov^(1)=0 and I_cov^∞=1.

Depends on [V42](#v42), [V43](#v43), [F22](#f22).

## V46

**resolvability-tensor-superactivation** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 5 and Ch-07, Ch-09

The specified depolarized four-dimensional private channel and a 50% flagged erasure channel. Must establish PPT, rank and a positive coherent-information witness for the actual channels.

The numerical replay estimates a PPT eigenvalue 3.125×10⁻⁶ and product coherent information around 0.010348. Injectivity and the fibre lower bound support R(product)≥Q(product); equality needs a converse. The printed decimals and isolated zero-rate assertions require quantitative proofs and applicable upper bounds.

Depends on [V43](#v43), [V44](#v44).

## V47

**identification-low-rank-packing** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 6 and §2B.1

Fixed λ₁+λ₂<1 and finite-dimensional CPTP channel. Approximate each codeword separately at common output tolerance below half the identification gap.

Trace-distance separation survives individual rank approximants. Cholesky factors in C^{D×r} have covering exponent order Dr log(Dr), yielding fixed-error exponent upper bound log₂(dim A)+R. The formal dossier source gives mutual simulation with noiseless identity and the upper bound for partial trace; a matching lower bound uses a separate coding result.

Depends on [V41](#v41), [V42](#v42).

## V48

**composition-parity-revival** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 7 and Ch-11

Φ resets the second qubit. Ψ₁ is the identity on the data qubit tensored with complete dephasing. Ψ₂ maps the two clean modes identically and replaces the noisy block with a mixed data qubit and fixed ancilla.

Postprocessing contracts R. ΦΨ₁ has rate zero and ΦΨ₂ has rate one by parity rigidity and the output trace-norm isometry. Of 16 two-copy words, 12 with a noisy symbol and two clean odd words have odd probability 1/2 or larger. The necessary support argument uses the full positive effect.

Depends on [V42](#v42), [V45](#v45).

## V49

**wedderburn-channel-rank** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 8

Trace-preserving expectation onto ⊕_s(M_{d_s}⊗I_{m_s}), with the canonical direct-sum tensor factorization and strictly positive sector dimensions.

R=max_s[log₂(d_s/m_s)]₊, C=log₂(Σ_s d_s), Q=Qhat=log₂(max_s d_s). Sector-wise purification followed by stacking drops all cross-terms under the expectation, so the worst exact input rank is max_s ceil(d_s/m_s). Max-rank normalized output in one sector gives the rank converse.

Depends on [V42](#v42), [M08](#m08), [A40](#a40).

## V50

**su2-sector-crossover** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 9, even SU(2) sector formula

Collective SU(2) Haar twirling on 2t qubits, t≥2, with spin j multiplicity d_j and irrep dimension 2j+1.

The ratio d_j/(2j+1)=binom(2t,t−j)/(t+j+1) strictly decreases in j, while d₁/d₀=3t/(t+2)>1. The sector maximizing the rank-rate ratio is distinct from every quantum-capacity maximizer. This is a statement about the twirl channel.

Depends on [V49](#v49).

## V51

**stackelberg-fibre-game** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 10

Surjection onto its image π:X→Y, nonempty fibres and real bounded utility u.

Sup_y inf_{π(x)=y} u(x) ≤ sup_x u(x), with equality if u is constant on every fibre. A low-utility point can determine a fibre minimum even when its record also has a high-utility representative. This elementary game becomes a channel rate only with the smoothing and coding hypotheses of V43 or V62.

Depends on [V43](#v43), [F15](#f15), [F22](#f22).

## V52

**rank-mixture-convexity** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 11

Finite convex mixture and a rank-r_j ε-resolver for each component, all for the same channel and tolerance.

The mixture of the resolvers has error at most ε and rank at most Σ_j r_j. At tensor stage n a proven polynomial bound on mixture length adds o(1) to per-copy log rank. The cited dimension bound applies to mixtures of tensor powers in symmetric operator space, and does not cover arbitrary permutation-invariant targets by itself.

Depends on [V41](#v41), [V43](#v43).

## V53

**block-algebra-identification** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 12 and §2B.2

Finite matrix-block expectation; ID code with individual tests; mutual CPTP simulations to a gauge with m_s=d_s.

Replacing all gauge dimensions by d_s and applying low-rank packing gives C_ID≤log₂(Σ_s d_s²). The reported matching lower bound needs a concentration proof for jointly chosen block codewords. Equality cannot be inferred from the finite arithmetic replay.

Depends on [V47](#v47), [V49](#v49).

## V54

**su2-temperley-lieb-identification** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 13

Collective SU(2) Haar twirl on N qubits; multiplicities indexed by two-row shapes.

The commutant dimension is Σ_j d_j²=C_N by the two-row RSK correspondence. Thus log₂ C_N is the identification bound from V53, with equality conditional on its coding lower bound. Finite replay agrees for N=2 through 10.

Depends on [V50](#v50), [V53](#v53).

## V55

**sud-baryon-crossover** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 14

Collective SU(d) defining-representation twirl on dt factors, d≥3 and t≥1. Young diagrams have at most d rows.

Hook cancellation leaves d_λ/m_λ proportional to the reciprocal product of factorials of λ_i+d−i. Strict convexity and majorization give the unique maximizing rectangle. The adjoint has multiplicity (d²−1)t/(t+d) times the vacuum, so R<Q. The formula for Q uses the declared twirl expectation.

Depends on [V49](#v49).

## V56

**categorical-twirl-fusion-sectors** · corrected · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 15; Suite 11 for oriented H₃ sectors

The stated cuts with fixed simple labels and the Haagerup fusion matrix from the executable companion. Capacities refer to partial trace and reset on the specified sector decomposition.

For the H₃ cut (7,3) the replay matrix gives d=(4,3,3,11,11,11), m=(1,1,1,4,3,3), total dimension 120 and Σd²=397. These correct the incompatible sector list in a script comment. Fibonacci determinant follows from its recurrence. These counts do not fix associators, braiding or a common inclusion.

Depends on [V49](#v49), [V53](#v53), [A06](#a06), [A40](#a40).

## V57

**wedderburn-six-capacity-formulas** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 16

Canonical matrix-block expectation with specified operational definitions of each capacity. Petz worst-source coding uses a separate stipulated distortion contract.

Ranks and dimensions give R, C and Q from V49. Gauge cancellation gives C_EA=log₂(Σd_s²) using the mutual-information formula. Equality for independent and simultaneous identification, quantum identification and arbitrary noisy Petz decoders needs the corresponding coding arguments.

Depends on [V49](#v49), [V53](#v53).

## V58

**orthogonal-direct-sum-duty-cycle** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 17

Orthogonal input and output blocks, with projection by the input sector commuting with channel restriction. Use a fixed sequence with a and b appearances per block.

Projection and renormalization preserve the selected tensor factor's target up to O(ε) error and do not increase input rank. This yields the claimed duty-cycle lower bound; strict superactivation needs a proved positive product witness rather than the printed floating-point decimal alone.

Depends on [V41](#v41), [V46](#v46), [V49](#v49).

## V59

**brauer-commutant-split** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 18

Defining-representation tensor powers of O(4) and Sp(4), or the appropriate stable ranges for Brauer and walled Brauer.

For O(4) take swap-invariant elements of the product of two SU(2) commutants to obtain C_N(C_N+1)/2. The reported Sp(4) invariant formula uses a Catalan Hankel determinant. Direct integer substitution at N=4 gives 105 and 84. Outside stable range one must quotient the abstract diagram algebra by its representation kernel.

Depends on [V53](#v53), [V54](#v54).

## V60

**ancilla-discard-rank-shift** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 19

Φ follows discarding a k-dimensional input ancilla independent of the target choice. Other candidate exchangeable targets must specify their extension and order of limits.

At block n the minimal rank of a resolver changes from r_min to ceil(r_min/k^n), including for approximate targets. Thus R becomes [R(Φ)−log₂k]₊ and mutual coding simulation preserves Q. The separate exchangeable equality needs a quantified reduction and a product-source achievability result.

Depends on [V42](#v42), [V49](#v49), [V52](#v52).

## V61

**pauli-subsystem-capacities** · corrected · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 20 and Ch-13

Pauli adjoint twirl on n qubits, with c center generators and g paired gauge generators in a symplectic Darboux decomposition.

The twirl has 2^c blocks with d=2^(n−c−g), m=2^g. Hence R=[n−c−2g]₊ and Q=n−c−g. For Q>0 equality requires g=0. At Q=0 equality can hold with g>0, for example the full single-qubit Pauli twirl. Other identification coordinates inherit V57's hypotheses.

Depends on [V49](#v49), [V53](#v53), [V57](#v57), [P02](#p02).

## V62

**smooth-channel-fibre-squeeze** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 22 and §2C

Worst output fibre within trace distance ε and min-entropy smoothed at ε/16. Assume the stated one-shot soft-covering theorem and smooth-entropy duality.

The rank bound gives g_n(ε)≤f_n(ε); soft covering at ε/32 gives f_n(17ε/16)≤g_n(ε/2)+O(log(1/ε)/n). The two asymptotic limits agree by the monotone squeeze. A CQ channel has exact rank-one preimages by diagonal square roots. The separate non-PPT antidegradable example needs a capacity converse for its claimed R.

Depends on [V41](#v41), [V43](#v43), [V44](#v44).

## V63

**composite-weyl-subsystem-sizes** · corrected · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 23 and §2D

Standard Weyl projective representation of (Z/DZ)^{2n} with H a subgroup and radical Z=H∩H^⊥.

Character duality gives card(H) card(H^⊥)=D^{2n} and uniform blocks have d=D^n/√(card(H) card(Z)), m=√(card(H)/card(Z)). With the block coding formulas Q+C_ID^sim=C_ID. R=Q holds when Q=0 as well as in the isotropic case. At D=6 the generated subgroup of order four gives (d,m)=(3,2) and 2^R=3/2.

Depends on [V49](#v49), [V53](#v53), [V61](#v61).

## V66

**even-power-vacuum-dominance** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorems 21 and 24, audit of the vacuum claims

Compact group, finite unitary representation with real character χ, and even tensor degree N.

For every irrep λ the multiplicity is ∫χ^N conjugate(χ_λ). From χ^N≥0 and abs(χ_λ)≤dim λ it is at most dim λ times the singlet multiplicity. The sign step cannot be made for odd N.

Depends on [V49](#v49).

## V64

**exceptional-singlet-dominance** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 24

F₄ Haar twirl on tensor powers of its real 26-dimensional trace-zero Albert representation. Distinguish finite decomposition from an all-N multiplicity bound.

The cubic invariant supplies an odd-degree singlet and V66 gives even-N vacuum dominance. The reported all-odd bound requires a separate inequality because the character changes sign. Suite 21 checks the N=3 arithmetic on an explicit list of multiplicities; it does not calculate all tensor decompositions.

Depends on [V49](#v49), [V53](#v53), [V66](#v66).

## V65

**frobenius-gns-doubling** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 21

Compact-group finite-dimensional unitary representation V, with dual V*, and SU(3) defining tensor powers for the pattern-avoidance specialization.

Hom_G(1,V⊗V*)≅End_G(V) so the singlet dimension is Σd_s². RSK counts the SU(3) commutant using permutations without an increasing subsequence of length four. For G₂, the cubic octonionic form gives odd singlets, but odd vacuum dominance needs more than existence.

Depends on [V49](#v49), [V53](#v53), [V55](#v55), [V66](#v66).

## V67

**deligne-rational-dimension-identity** · corrected · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorem 24 and §2D; Suite 21 rational formulas

The four stated rational functions in h, excluding h=−6 and −12.

Symbolic cancellation proves 1+d_g+d_Y2+d_Y2′+d_X2=d_g². The quartic in §2D expands to 100h⁴−40h³−236h²+48h+144 before multiplying by h+12. Two summands vanish at h=2, each with a simple zero. A dimension identity is weaker than constructing an interpolating tensor category.

Depends on [V64](#v64).

## V68

**channel-fibre-continuation-bridge** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · Theorems 7, 8 and 10, interpreted in the registry

An observation channel E and continuation family with each CPTP continuation satisfying E∘T=Ť∘E for an induced map Ť, or an explicit witness of failure.

Factorization preserves fibres along all continuation words. Reset and fusion rank calculations require a specified output algebra, Kraus map and allowable common action. A repeated eigenvalue, equal sector dimension or equal R and Q does not certify fibre preservation.

Depends on [V49](#v49), [V51](#v51), [F15](#f15), [F22](#f22), [A42](#a42).

## V69

**nonexchangeable-channel-residual** · open · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0de3535d34019ebe814e36b064c8ee6f3dd7d755/20261222-drive-obelisk/equality-resolvability-rate-and-quantum-capacity-dossier/02_MATHEMATICAL_COMPENDIUM_THEOREMS_1_TO_24.md) · §5, Exchangeable vs General Multi-Letter Saddle Equality

Same tensor-power channel and vanishing-error worst-source rate. The comparison target is the regularized exact-fibre coherent-information minimum.

The dossier asks whether the worst unrestricted smooth-fibre saddle exceeds the regularized exact-fibre coherent-information minimum. Convex rank estimates, finite code witnesses and exact fibre identities do not exchange the optimization and smoothing limits.

Depends on [V43](#v43), [V60](#v60), [V62](#v62).

## A43

**reader-exit-prices** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6c80c88e6865891932541bb2253c5be5c55406d/new/discovery-average/THEOREM.md) · Contract and exit prices

Independent fresh uniform signed states, eight fixed actors, six turns on the cold trial and five thereafter. Count preparation and require exact viable identification.

The reported optimum is 3.0330812883001275 turns per object in the long run to displayed precision. Additional readings cannot lower it. The attaining policy also gives mean 11.5 and worst 19 readings.

Depends on [A36](#a36).

## A44

**myopic-policy** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5fd471587753775300e4691f80da6ca3f2648b25/new/discovery-average/RIGID.md) · Myopic price and flow rigidity

Same perpetual contract. Minimize conditional turns on the current warm trial with optimal tie breaking.

The constrained mean rises to 3.0379601011311737 turns to displayed precision. At the unrestricted optimum 22 of 35 warm types require immediate overspending.

Depends on [A43](#a43).

## A45

**fork-branches** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b193929ae3011446cf0565394a8e10af78d36bef/new/separate-ancestry/FORK.md) · Branch table and controls

All 256 probes of the cube, produce(1,2)=3, balanced seven-product tree and access to one side of each split.

Identical shape and root permit opposite outcomes. The hidden tree has a collision on all 14 sides. Differences 59 and 49 silently toggle the root answer at the top. The other tree recovers 3 from 8 and 11 or 32 and 35 on the respective sides.

Depends on [F15](#f15), [A33](#a33).

## A46

**infinite-branches** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b193929ae3011446cf0565394a8e10af78d36bef/new/separate-ancestry/LIMITS.md) · Two completion constructions

Countably infinite dimension, nondegenerate alternating binary space, all nonzero acts and all probes. Positive finite forest with two parents and one child per act in a connected acyclic completion.

Permanent separate hiding extends precisely when each assigned child lies outside each current parent-side span. The same finite hidden seed permits another completion with local shortcuts. Existence uses a countable extension with no acquisition bound.

Depends on [A45](#a45).

## A47

**finite-countdown** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5fd471587753775300e4691f80da6ca3f2648b25/new/discovery-average/HORIZON.md) · Sharp stationary cutoff

Known positive horizon under the same reading and turn caps. Require an indefinitely viable exit even at the last trial.

A stationary minimizing choice suffices for the current decision at every start with at least 43 remaining. One warm type needs a different choice at 42. The 42 counts objects, independently of the qubit contact bound.

Depends on [A43](#a43), [A44](#a44).

## A48

**grid-penalty** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/981637e0a0a330bda137e02b85fdfc7c9809d6b9/new/field-acquisition/GRID.md) · Observation bounds

Unrestricted public menus in odd rank r=2k+1. Count scheduled observations forcing r−1 extra F18 turns from width r to saturation.

N(1)=5 and ceil((5k+2)/2) ≤ N(k) ≤ 20k+(12+6√2)√k+O(log(k+1)). These bound the schedule without determining every minimum.

Depends on input.

## K17

**ten-matrix** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1d1a07329c553ce253f02074a32e8bc33dc522de/new/fork-beal/after/all32/fraction/README.md) · Sections 1–4

Loop and all ordinary edges of six vertices, terminal and three independent sites per type, contrast corrections as in Report 32.

Ten nondiagonal positions beat every diagonal solution. At length ten the diagonal pullback would be a nonsingular Pfaffian form vanishing on an affine five-flat, forcing a five-dimensional isotropic subspace in dimension six.

Depends on [K12](#k12).

## K18

**triple-sharing** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/08882d612189f50fe6fc5e51d7987acc56aca5c9/new/fork-beal/after/all32/layers/README.md) · Growing family

Integer t≥4 and r=t(t−1)/2. Connected two-call graph and cancelling fold from the construction, each column of multiplicity three.

Minimum diagonal length is r+t+1. Sharing attains at most r+t. This gives a strict saving of at least one at unbounded rank, without showing that the saving grows.

Depends on [K17](#k17).

## K19

**minor-rigidity** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/08882d612189f50fe6fc5e51d7987acc56aca5c9/new/fork-beal/after/all32/Minors.md) · Sections 1–3

Bilinear sign stage modulo paid pure contrasts. With n products and rank r put t=n−r. Let g be rank of types of multiplicity at least three and q the matrix span dimension for a type of size k≥3.

k ≤ q ≤ t+1 and g ≤ binom(t,2)−binom(k−1,2)+1−(k−3)(q−k). Saturating the bound without the last term forces q=k for k>3. The triple case permits q>k.

Depends on [K17](#k17).

## K20

**transport-sign** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4b84d39373f58b153edc0f9952a1a9548d2e789c/new/paper-frontier/25/Transport.md) · Transport theorem

Six installed lists, normalized shared real four-dimensional map on each directed hit, inverse on reversal, linked zero-charge and all legal one-charge triangles.

After local and projective checks, one binary test per charge on actors 1,7,19,21 decides signed extendibility. Fixed compatible projective choices give two lifts per charge modulo vertex signs. Existence of compatible four-dimensional data remains open.

Depends on [K15](#k15).

## M27

**fourth-copy-exclusion** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d3861c772760397f83f636163d52108e13d57bf4/new/integration/report-36/03-exclusion.md) · 36.3 and common equations in 36.2

Same two-write perfect coherent recovery. Apply exterior divisibility on actual retained support before embedding, then the fourth-copy register constraints.

The reported exclusion at q=23,r=16 raises the lower bound to 24, including unused ambient levels. Divisibility alone fails to exclude the endpoint. A bound of 32 does not follow.

Depends on [M22](#m22).

## M28

**motion-marker** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/53f60cee68eeb46b020c2bda78bf38136cb2aa0c/new/multiscale-learning/09/THEOREM.md) · Sections 1–6

Seven live states, pairwise edge differences on four markers modulo global complement, directed carrier and marked ports. No arbitrary parity channels.

Optimal worst future-fibre sizes after 0,1,2,3 edge slots are 7,4,2,1. Three edges must connect the markers to attain full separation. The guide and reset model supplies the motion. Mechanical qualification remains unbuilt.

Depends on [F15](#f15), [F22](#f22).

## M29

**two-ended-parity** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/702ec88646fb58cc62f9d46149d1c1e0e04536a2/new/vacuum-continuum/service/CONTEXT.md) · Section 1 and minimum repair

Even positive frame n≥4, distinct lists grown at either end, mandatory raw subset, specified relocations. Require some nonconstant total history-independent answer on full lists.

At one extra bit and zero products only inversion parity survives up to direction and recoding by the empty and singleton readings. Active moves form the path in that order.

Depends on [F15](#f15), [F22](#f22).

## M30

**price-ties** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce00ff578c42b4b75e3af7ebb2aab4a694ab5ced/new/vacuum-continuum/service/PRICE.md) · Exact test

Monotone total preorder C on additional retained wires w and worst number g of named change nodes under external addressing.

All cheapest solutions have the one-bit zero-product form exactly if C(1,0) is strictly cheaper than both C(2,0) and C(1,1). Redundancy can tie under a weak price.

Depends on [M29](#m29).

## M31

**path-fibre** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce00ff578c42b4b75e3af7ebb2aab4a694ab5ced/new/vacuum-continuum/service/RETURN.md) · Local cancellation

Fixed path and initial subset X, simple adjacent swaps, length t, retained history must recover predecessors. B is the adjacency matrix.

At visible Y exactly (B^t)_{XY} additional labels are needed on reachable endpoints. Incoming rank intervals attain the count. This charges a fixed initial condition.

Depends on [M29](#m29).

## M32

**stationary-alphabet** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce00ff578c42b4b75e3af7ebb2aab4a694ab5ced/new/vacuum-continuum/service/RESPONSE.md) · Integer theorem

Nonempty symmetric nonnegative integer transition matrix M with distinguishable transitions. Every internal label at X must handle every block of b transitions.

The reversible output alphabet has minimum ceil(ρ(M)^b) with selectable finite positive internal multiplicities c. Fixed c requires M^b c ≤ Q c. Strict slack allows a positive rational resolvent vector. At equality use the rational Perron eigenspace on critical components.

Depends on [M31](#m31).

## M33

**demicube-order** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e00df6fe80d45df21e381148116cac1e79991020/new/open-exploration-20261228/finster/demi31/radial/README.md) · Threshold table

Report 207 dual on 16 demicube labels at common squared radius a≥1 and arbitrary probabilities without spectral splitting. Optimize the determinant floor.

For the sign bound 47/50 the least order takes values 12,11,10,8,7,1 in succession. Nine is skipped. These thresholds concern the dual test.

Depends on input.

## M34

**demicube-split** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e00df6fe80d45df21e381148116cac1e79991020/new/open-exploration-20261228/finster/demi31/tangent/README.md) · Section 1

Independent draws from trace-four Hermitian profiles within normalized radius 4×10⁻⁹ of the sixteen vertices after common unitary alignment. Use the stated λ,κ and order-seven dual.

The normalized price is at least 1/U ≥ 0.94+0.003(H+𝒮) with the report's defect and contact sums. Equality at 0.94 requires uniform D up to unitary.

Depends on [M33](#m33).

## M35

**demicube-tail** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7ea8cfa2e4a938ce2ddab83ad02de8b0746bb171/new/open-exploration-20261228/finster/demi31/tails/README.md) · Support exclusion

Normalized law of Report 210, sixteen closed balls of radius 10⁻⁹ in some common alignment, arbitrary exceptional component.

A strictly cheaper law must have more than 10⁻²¹ mass outside those balls for every alignment. The criterion is sufficient and imposes no per-ball minimum. It does not establish a global optimum.

Depends on [M34](#m34).

## U20

**native-clause-enumeration** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/56e8e9813de6c41ce9f584c55c7ea61e7e9faf3e/new/joint-acquisition-frontier/core-concordance-v1/core83-positive-product-force-complexity.js) · tools/clauses.py plus core83 companion

One Boolean variable. First formula repeats the positive literal three times. Second adds the opposite clause. Check all binary grades, including the marker planes.

Fundamental agrees entrywise with all 15 products on 1024 grades and all 21 on 4096 grades respectively. The zero fibres are {0,3} and {0}. All 80 individual controls reject. Host code supplies the matrices and joins the case banks.

Depends on [C83](#c83), [U19](#u19).

## V70

**stationary-qubit-determinant-cancellation** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9639128b755247704740d903c4b766d9932f336b/new/correspondences/27/Deadline.lean) · binary, sandwich, bridge, trimmed and matchExists

Four fixed occupation-conditioned unitaries on one hidden qubit with coherent alternatives inside each parity report. Compare equal-report slots and retain the order of every intervening update.

Set L=BA, R=AB and P=EL, Q=ER for the middle block's update E. For C=QP−PQ, PCP=det(P)C and QCQ=det(Q)C. The determinants agree and invertible E cancels on the left. This closes the separated-report route at 14 contacts. Lean checks the ring identities and their cancellation premise.

Depends on [M06](#m06), [M19](#m19), [P02](#p02).

## V71

**three-packet-sign-exclusion** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9639128b755247704740d903c4b766d9932f336b/new/correspondences/27/Deadline.lean) · triad, escape and cap; physical.py for model evidence

Three retained pairs whose sign supports exclude 11 in each pair. Admit the stated comparison that retains one sign, with a compensating correction on odd tags.

A case split on retained comparisons a versus c, b versus e, and a versus b selects a plus sign in every admissible assignment. Every exclusion is needed for the fixed policy. The Boolean proof and contact cap are kernel-checked. The coherence of the model assembly uses a separate linear signed-operation check.

Depends on [V70](#v70), [F16](#f16).

## V72

**stationary-qubit-deterministic-comparator** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9639128b755247704740d903c4b766d9932f336b/new/correspondences/27/Theorem.md) · §§1–5, deterministic comparison and return

Stationary coherent hidden qubit with four fixed unitaries, arbitrary joint reference, fresh paired preparations, named wires, exact signed pair gates and measurements, classical feedforward, known frame.

Three packets suffice for the specified parity projection instrument on the original data wires. Each packet uses 6, 8 or 14 raw contacts with conditional probabilities 1/2, 1/4, 1/4, giving mean 51/2 and cap 42. The earlier nine-call exclusion gives the range 10 to 42 under its lower-bound assumptions. This models the admitted source and operations.

Depends on [V70](#v70), [V71](#v71), [M19](#m19), [U04](#u04).

## V73

**qubit-deadline-native-register** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9639128b755247704740d903c4b766d9932f336b/new/correspondences/27/native.py) · emit and run; E.obl and U.obl

Use the supplied E and U eight-axis comparison charts and six sign variables. Execute their two native banks in the pinned Rust environment.

Both 27-judgment banks pass. Three single-verdict changes per chart trigger exactly the predicted failures, covering an identity record, triad exclusion and equal-route decision. These finite checks concern the values and signs expressed in the native banks.

Depends on [V71](#v71), [N04](#n04), [N32](#n32).

## V74

**independent-fifth-root-chart** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a996b513ee78c5a05555e8346b5dc9af0243d79/new/nonabelian-fusion/Charts.lean) · RootModel.coarse_act, orbit, fixed, atlas_smoothing and atlas_strata

Finite independent normal rotations of order five, ordinary coordinates unchanged, primitive fifth root of unity and the specified coordinate chart model.

The coordinatewise fifth-power quotient has exactly the rotation orbits as fibres. The stabilizer has one independent rotation for each zero normal coordinate. Small smoothing may preserve prescribed zeros. A diagonal-only subgroup loses completeness, as shown by the invariant monomial s₁s₂⁴.

Depends on [A40](#a40), [A42](#a42), [F15](#f15).

## V75

**fifth-power-line-descent** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a996b513ee78c5a05555e8346b5dc9af0243d79/new/nonabelian-fusion/Charts.lean) · RootModel.onDisk and Line.powerSection

Finite group of exponent dividing five acting on the chart through its full rotation group, scalar cocycle continuous at the origin and supplied convergent upstairs series.

The average U=Σ_g A(g,s)^5 is a local unit and U f^5 is invariant. Orbit averaging deletes monomials with any normal exponent indivisible by five. Descending coefficients c_{5a,b} gives a convergent coarse series for the product with the same zero support near the origin. Global gluing needs its atlas and transition statements.

Depends on [V74](#v74).

## V76

**fifth-root-triangle-derivative** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a996b513ee78c5a05555e8346b5dc9af0243d79/new/nonabelian-fusion/Charts.lean) · RootModel.period and triangle

Three nonzero analytic period germs vanishing at the root origins, each transforming by the first or fourth character, positive line degree and the stipulated divisor identity.

The derivative order determines the character through the leading power. The sum of derivative orders plus five times ordinary zeros equals 2−10l. This forces all orders zero, each character first, no ordinary zeros and l=1/5. The divisor and geometric character premises remain supplied.

Depends on [V74](#v74), [A42](#a42).

## V77

**laminar-linking-retraction** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a996b513ee78c5a05555e8346b5dc9af0243d79/new/nonabelian-fusion/Cluster.lean) · pair, parent, recover, effective and top

Finite laminar family of leaf clusters, each with at least two leaves. For the rooted form include the full cluster. Pair coordinates sum weights of containing clusters in an additive commutative group.

Choose a pair crossing two children. Its containing clusters are exactly the ancestors of their cluster. Subtract the parent's pair sum to recover the cluster weight and retain the root sum when appropriate. The differences remove the common all-ones ambiguity on the effective quotient.

Depends on [V74](#v74), [A40](#a40).

## V78

**fibonacci-comb-character-lines** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a996b513ee78c5a05555e8346b5dc9af0243d79/new/nonabelian-fusion/Fibers.lean) · faithful, line, one_type, cut and movingRank

Normalized comb model, valid words with no adjacent vacuum edges, root rotations through μ₅^d and the prescribed vacuum-to-τ character ratio.

All-τ and singleton-vacuum lines separate rotations even projectively. All individual joint character lines are one-dimensional. If two valid words differ at one edge, fixing the other characters leaves exactly a two-dimensional space. The result describes the coordinate model.

Depends on [V74](#v74), [V56](#v56), [A42](#a42).

## V79

**fibonacci-comb-hodge-grades** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a996b513ee78c5a05555e8346b5dc9af0243d79/new/nonabelian-fusion/Fibers.lean) · dimension, type_value, grades_forced, differential and chartIso

An equivariant Hodge splitting, unit first-index drop when adding a valid vacuum, and a nonzero first-Higgs derivative on each normal axis for the isomorphism.

The first index is the top index minus the number j of vacuum edges. Its graded submodule has dimension binom(d+1−j,j). A nonzero equivariant derivative on every root axis gives an isomorphism onto the first lower piece. Equivariance alone permits a zero axis or the zero map.

Depends on [V76](#v76), [V78](#v78).

## V80

**holomorphic-slice-propagation** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a996b513ee78c5a05555e8346b5dc9af0243d79/new/nonabelian-fusion/Horizon.lean) · persistent, gains, escape, detect and planes

Closed potential zero locus on a stratified space, compact stratum closures with boundary dimension drop, exclusion on strata of dimension at most one and an available slice projection per larger stratum.

An isolated root persists under a small continuous real displacement by the maximum-modulus argument on its reciprocal. Height Re(w₁)+abs(w₂)^2 then forbids a nonempty compact slice locus. Induction propagates the low-dimensional exclusion. The geometric application must provide the strata and slice hypotheses.

Depends on [V74](#v74), [A40](#a40), [A42](#a42).

## V81

**root-uniformizer-hodge-extension** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a996b513ee78c5a05555e8346b5dc9af0243d79/new/nonabelian-fusion/VARIATION.md) · §§2–4, variation from the finite cover and puncture removability

Open flat comparison, finite character cover, relative normal-crossing compactification, polarized smooth projective Hodge theory, and locally trivial flat system on the root chart with fixed polarization.

The compact-support image is realized via the component restriction kernel modulo its cup annihilator intersection. Schwarz and metric estimates make the polarized flag stay in a compact domain and force a removable puncture. The paper argument uses external geometric hypotheses and gives overlap agreement by uniqueness.

Depends on [V74](#v74), [V75](#v75), [V77](#v77), [A42](#a42).

## R20

**two-hidden-turns** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b58199206ddb3aea7e17bd215d7c968bf6eceeb3/new/separate-ancestry/data/TwoRoutes.obl) · All ten judgments and TwoRoutesReverse.obl

Use two positively comparing original grades a and b, z=produce(a,b), old input a in both cases and exactly one hidden turn with actor b or z.

The two hot turns reach z and b respectively. The later comparison with z is zero or one, while all old comparisons agree. The route bit recovers the answer. The native bank and all ten polarity reversals check this exhibited ambiguity.

Depends on [A07](#a07), [F15](#f15), [R05](#r05).

## R21

**hidden-transfer-distance** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b58199206ddb3aea7e17bd215d7c968bf6eceeb3/new/separate-ancestry/INCIDENCE.md) · All-size test for a hidden sequence of turns

A finite binary alternating comparison space, a nonempty old fibre U and an arbitrary reusable turn menu S. Words have length at most L and include the empty word. The final target is one linear comparison against z.

An old nonconstant target has ambiguity at budget zero. Otherwise it first becomes ambiguous at one plus the comparison-graph distance from menu actors meeting U to menu actors meeting z. Delete cold steps to trace necessity. Along a shortest path each turn is hot and only the last flips the target. A disconnected path gives infinite cost.

Depends on [R20](#r20), [F15](#f15).

## R22

**hidden-transfer-span** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b58199206ddb3aea7e17bd215d7c968bf6eceeb3/new/separate-ancestry/INCIDENCE.md) · Complete old input and Measured on native data

Fix an identified old input u. Keep the arbitrary reusable menu and at-most budget convention of R21.

The span of reachable differences equals the span of all actor components meeting u. A shortest path to an actor makes that actor a difference of neighboring reachable inputs. The invariant linear targets are exactly those annihilating this span. A connected spanning menu makes each nonzero target ambiguous from each nonzero input without proving all nonzero inputs mutually reachable.

Depends on [R21](#r21).

## R23

**f18-distance-suppression** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4dc158325002eee689170eb9e8157af2f7d2ee9/new/observer-composition/reach/distance/Distance.lean) · adjacent, equalize, transport and suppression; graph-distance corollary in distance/README.md §1

Ordinary positive F18 updates only. Use integer witness levels whose difference across every comparison edge is at most one.

Each write admits compatible levels with the two hit ends equal and reduces the separation of any pair by at most one. Taking distance levels at a selected endpoint shows that a pair at distance d needs at least d−1 intervening writes before a mutual hit. The written graph argument also gives a two-sided one-step bound and preservation of components.

Depends on [R05](#r05), [R18](#r18).

## R24

**geodesic-exposure-memory** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4dc158325002eee689170eb9e8157af2f7d2ee9/new/observer-composition/reach/distance/README.md) · §§1–2, geodesic contraction and terminal support forest

An initial distance d=m+1 with r shortest paths. For roster counts assume independent starting grades, one ordered chart and shortest exposure.

Each shortest exposing string contracts an initial geodesic. There are r·2^m·m! strings, and r·2/(3m+2) times binomial(3m+2,m) terminal rosters. For m>0, r·2·3^(m−1) rosters determine a unique chronology. The ordered grade supports recover the contraction forest and its legal chronologies are the linear extensions of its precedence relation.

Depends on [R23](#r23).

## R25

**diameter-six-first-arrival** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4dc158325002eee689170eb9e8157af2f7d2ee9/new/observer-composition/reach/distance/README.md) · §3, diameter census, earliest paths and longer rival

Use the two exact E and U eight-grade launches, and count actual positive F18 writes while erasing misses and waits.

The source census has diameter at most six. First arrival at any diameter-six shape needs eight E hits or seven U hits. A terminal tree under a seven-hit bound determines one whole relabelling class. At eight hits a rival U string reaches the same ordered roster with a different opening. The bound on the past is part of the decoding premise.

Depends on [R23](#r23), [R24](#r24).

## R26

**anonymous-reversible-forests** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4dc158325002eee689170eb9e8157af2f7d2ee9/new/observer-composition/reach/Forests.md) · Forest theorem and maximality criterion

At reached cuts the available positive hits depend equivariantly on the current drawing alone. Every hit permits its own inverse. Require the drawing to identify launch and the reduced directed stack.

Services are exactly outward forests rooted at the specified launches. A candidate arc must have a unique reverse mark at its destination up to the destination drawing; every destination automorphism fixes both incoming endpoints. A maximal forest spans all vertices accessible without entering a root. An arc can occur iff its source can be reached avoiding its destination.

Depends on [R12](#r12), [F15](#f15), [R05](#r05).

## R27

**joint-forest-history-capacity** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4dc158325002eee689170eb9e8157af2f7d2ee9/new/observer-composition/reach/Forests.md) · Symmetry accounting, exact capacity trade and determinant

Use the E and U root domains and a maximal joint forest of R26. Count labelled ordered histories from a fixed installation by orbit size.

The 500 rigid shapes shared by the two root domains can be allocated in every integer split k. The history counts are 25+48k and 17577+128(500−k). Stabilizer ratios give the weight of each cut. The source's in-degree determinant counts maximal laws and gives fixed-length law selection costs of 2004 bits for E and 3049 for U or for both.

Depends on [R26](#r26).

## R28

**untouched-persistence-closure** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4dc158325002eee689170eb9e8157af2f7d2ee9/new/observer-composition/reach/persistence/README.md) · Finite theorem with sharp premise sets

Require positive possibility to be equivariant and depend only on the present comparison table. Start with an E opening or an ordinary U opening. D, S and C preserve disjoint, same-actor and actor-as-recipient possibilities with untouched operands. X permits the swapped direction and I permits the inverse.

Among the 32 subsets, the full positive relation follows precisely for supersets of DSC, DCI, DSX or DCX. Least fixed points of marked-shape implications show sufficiency and give failing models. Saturation licenses possible continuations and supplies neither an actual next step nor an encounter clock.

Depends on [R05](#r05), [A07](#a07).

## R29

**u-matching-exception** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4dc158325002eee689170eb9e8157af2f7d2ee9/new/observer-composition/reach/persistence/README.md) · The exact U exception under persistence and inverse

Assume DSC and inverse closure starting with any U opening. U consists of a complete join between two pairs of disjoint matched edges.

Besides full freedom there are two proper services made from independent matched pairs. The smaller permits splitting twins and parental restoration, the larger also permits the leaf as actor. Both give 81 ordered tables, with 81 or 1296 ordered grade rosters respectively. Requiring direction exchange excludes the smaller. Without inverse, later cross-pair possibility need not imply an ordinary launch opening.

Depends on [R28](#r28).

## R30

**unique-retaining-suppression-route** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4dc158325002eee689170eb9e8157af2f7d2ee9/new/observer-composition/reach/Route.md) · Sharp result, 13-class exhaustion and one common realization

Optimize distance of the pair fixed by the opening hit over both launch charts, then length through that cut. Require the current graph with a resident marked to recover the parity of that resident's previous minimum neighbor degree at every outward step.

Distance six needs eight hits for the opening pair. Of thirteen eight-hit route orbits only U word 07 01 10 31 63 46 26 52 preserves the old question. Its 128 labelled realizations form one reversible service across nine shapes with 521 ordered cuts. The statement classifies optimal paths under the supplied retention requirement.

Depends on [R23](#r23), [R25](#r25), [R26](#r26), [F15](#f15).

## R31

**positive-catalogue-seven-sites** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4dc158325002eee689170eb9e8157af2f7d2ee9/new/observer-composition/reach/catalogue/README.md) · Seven-site reconstruction and six-site even-versus-odd trade

A positive-transition catalogue on the ordered eight pools k-site before/after rows by directed proposal over reachable rosters. Rows from different projections carry no common cut ID.

Seven sites suffice because omitting the unchanged actor still leaves the recipient difference that equals it. Six fail even with multiplicities and refusal flags on the same connected reachable rosters. Opposite recipient parity restrictions on the marked spectator pattern give the same six-site counts while disagreeing on proposals.

Depends on [R05](#r05), [F15](#f15).

## R32

**retention-decoder-and-parent** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4dc158325002eee689170eb9e8157af2f7d2ee9/new/observer-composition/reach/formal/Memory.lean) · decoder, swap_loss, colors, least, fixes_prior and forced_parent

Supply observation and old Boolean question maps, or the stated equivariant step and parent maps, or a seed and closure premises.

The kernel checks the decoder equivalence, a symmetry obstruction on unequal old bits, the parity constraint on four colors, the least closure construction, and reconstruction from a marked equivariant inverse. These generic theorems leave the orbit catalogue and retention premise to separate proofs.

Depends on [R26](#r26), [R28](#r28), [F15](#f15).

## V82

**stationary-frame-and-label-extension** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b/new/correspondences/27/Closure.md) · What the algebra forces and A packet with more public labels

Closed finite memory, exact returned occupations and parity report, common changing frames on each public history, and m possible labels admitting coherent balanced revisits.

Fixed-frame memory updates factor from sharp occupations and are unitary in equal dimensions. Common frame changes telescope. At most m+1 openings get a match; repeating the whole intervening operator twice gives at most 6m+2 contacts per packet and 18m+6 for three. A single label uses six contacts per packet.

Depends on [V70](#v70), [V72](#v72), [M10](#m10).

## V83

**dephased-comparison-error-law** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b/new/correspondences/27/Closure.md) · Exact error law with a free optional randomization; stress.py sign-reversal checks

The repeated-bit sign subspace remains installed, the payload is independent, and downstream decoding and conversion are ideal. Use a fresh fair dephasing pulse on the selected block.

The selected wrong-sign mass is the diagonal probability of the Boolean failure event and is bounded by the probability of any pair having 11. Optional dephasing makes the returned instrument exactly the ideal data projection with a classical report flip of probability q. Its half diamond distance is q. Unrandomized resource fidelity gives a general bound √q.

Depends on [V71](#v71), [V72](#v72).

## V84

**stationary-contact-drift-quadratic** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b/new/correspondences/27/Closure.md) · A quadratic bound under coherent drift and The exponent two is optimal

Exact occupation control and parity labels, each conditional memory unitary at most ε from the stationary ideal in a common frame, ideal downstream operations and optional dephasing.

Telescoping gives vector error nε for n contacts, and the vanishing ideal forbidden projection gives bad probability at most n²ε². The packet second moment is 83, giving half diamond error at most min(1,249ε²). A first-contact phase in the stated quaternion example gives at least 16ε²/625 for this circuit.

Depends on [V70](#v70), [V72](#v72), [V83](#v83).

## V85

**qutrit-counterexample-to-comparator** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b/new/correspondences/27/witness.py) · app, step and the exact report sum; Closure.md dimension-three example

Run the same circuit with both sectors using diagonal A=(1,1,−1), the cycle B on three basis states and initial hidden level zero.

The model is stationary and closed, but the circuit delivers the wrong sign with probability 29/32. All-direct routes alone have mass 1/8 of failures. Exact arithmetic sums 216 report triples. The example concerns this protocol without its dimension-two promise.

Depends on [V72](#v72), [V83](#v83).

## V86

**moving-sphere-degree-rigidity** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cc9bf2fa5cf7d45e14d5d243f8baa75be4c27fee/new/nonabelian-fusion/Global.lean) · Sphere.rigid, noPeak, positive, triangle, balanced, spread and seed

Two entire chart functions with the supplied integer transition degree, an active period with the stated positive-metric model, the conormal and grade contributions on a test sphere, and a comb-to-axis identification.

A nonzero section in nonpositive degree has degree zero and no zeros. The maximum-modulus metric argument yields positive fifth-line degree, and the active degree-2−2l arrow forces l=1. Each fixed edge contributes one combined degree unit, so the determinant degree vanishes and nonvanishing propagates along a test sphere.

Depends on [V75](#v75), [V76](#v76), [V79](#v79), [V80](#v80).

## V87

**named-fusion-tree-connectivity** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cc9bf2fa5cf7d45e14d5d243f8baa75be4c27fee/new/nonabelian-fusion/Skeleton.lean) · Tree.peel, Tree.connected, network and topDifferential

Binary trees whose leaf lists are permutations. For geometric propagation require a seed comb, pivot realizations or equal chart points, the incidence of every low-dimensional point, and the closed failure set and slice hypotheses.

Association and swaps connect any two such trees by peeling the same leaf and applying induction to the tails. Admitted incidences turn this path into a chain of determinant test spheres. Under the full hypotheses the low-dimensional propagation and slice argument exclude the failure set.

Depends on [V80](#v80), [V86](#v86), [A42](#a42).

## V88

**root-flag-annulus-removability** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cc9bf2fa5cf7d45e14d5d243f8baa75be4c27fee/new/nonabelian-fusion/Removable.lean) · avg_close, annulus, trapped, extend and shrink

Punctured holomorphic Banach-valued local chart, small circle oscillation, compact flag image, continuous cutoff and the stated chart windows.

The zeroth Laurent mean is constant on a chart annulus. An outer radius within 1/4 and inner oscillation at most 1/4 force norm at most 1/2, excluding a first unit-radius chart exit. The bounded coordinates extend across zero. Instantiating the chart dynamics for actual flags remains a geometric premise.

Depends on [V81](#v81).

## V89

**native-bit-cluster-repair** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cc9bf2fa5cf7d45e14d5d243f8baa75be4c27fee/new/nonabelian-fusion/Cluster.obl) · Within signatures, cross-child read, reuse and compile tests

Three bit exponents x,y,z with allowed turns toggling each named bit, initial observations giving XOR and AND on each parent-child pair.

There are seven immediate records with a collision between 011 and 100. One parent turn distinguishes their futures, so the compiled continuation quotient has eight classes. Recording x along with x XOR y and x XOR z recovers the full state. Ten archived derivation, reuse and compilation judgments replayed.

Depends on [V77](#v77), [F22](#f22), [N04](#n04).

## V90

**fcurve-incidence-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cc9bf2fa5cf7d45e14d5d243f8baa75be4c27fee/new/nonabelian-fusion/root_checks.py) · Shape, eigenspace and degree controls; pole and radial escape

Enumerate rooted binary shapes for six through ten external labels and use the stated local Fibonacci transition and weight assignments.

Across 548 moving edges the grade and conormal contributions satisfy the expected cancellation; flipping a conormal incidence bit breaks it. A pole and radial escape show why the annulus test requires both small oscillation and holomorphicity. These finite checks operate on the declared data.

Depends on [V78](#v78), [V86](#v86), [V87](#v87), [V88](#v88).

## C84

**Core-LXXXIV** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/831cd0af16a8db42ca5a1c1b02423eb80d66c04b/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXIV-INTERFACE-WIDTH.md) · Theorem, derivation and embedded JavaScript

Given a binary tree over m predicates on one or two linear comparisons in a nondegenerate alternating space of dimension n. At each cut intersect the inside and outside operand spans. Let w be maximum intersection dimension, including demanded leaves.

Exact count takes O(m 2^(2w) poly(n,m)) bit operations. The root multiplies by 2^(n−dim S) for total operand span S. Universal interfaces on an intersection of dimension d distinguish 2^d functionals. The resource bound assumes the tree and excludes extra unmodelled source restrictions.

Depends on [C83](#c83), [F15](#f15), [G02](#g02).

## K21

**diagonal-exception** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1c771682a848a4f992e5f276e4c9f975fd5e993e/new/fork-beal/after/all32/Match.md) · Theorem and sharp count

Calibrated two-call stage with multiplicities at most three and triple rank g between four and six. Merge ordinary component roots as in the report.

Free stage excess is four. Diagonal excess is four except at rank six with a loop and no pair of disjoint missing ordinary edges after merging. That case costs five. The first such exception needs twelve triple types.

Depends on [K17](#k17), [K19](#k19).

## M36

**degree-eight-threshold** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2c9f17da20e248d78ad0c53d079652fbf5be8eb7/new/integration/report-36/01-threshold.md) · Theorem 1

Same minimum-persistent two-write experiment. Test integer retained sizes meeting volume, Schmidt and exterior conditions against positivity of the fourth-copy moment register through degree eight.

The first dimension passing the combined necessary test is 26. The reported physical interval is 26 to 64. Five qubits remain open because feasibility of the moment system alone supplies no sender isometry.

Depends on [M27](#m27).

## M37

**population-compression** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fa9ac0ccbad1c436fc7699fa2391d2959a6beb90/new/open-exploration-20261228/finster/demi31/fiber/README.md) · Section 1 and sharpness example

Independent external law with the sixteen integrable price coordinates of Report 211. Retain the least-norm vector of sum one under the averaged coordinate caps.

A barycentric decomposition preserves that same optimal vector almost surely with at most sixteen support points per component. Sixteen is sharp. This is a different objective from the local seven-label certificate.

Depends on [M34](#m34), [M35](#m35).

## V91

**global-fibonacci-tangent** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/49210b10a56b7d19d7be0d2c8814fdf5ee602839/new/nonabelian-fusion/GLOBAL.md) · Theorem Q

All-τ sphere block with n≥4, conjugate embedding, supplied polarizable variation on compact ordered fifth-root charts and stated grading orientation.

The first Hodge differential is a holomorphic isomorphism on tangent directions. The paper argument uses a four-point calculation and descent. It does not provide higher negative normal directions in arbitrary arity.

Depends on [V81](#v81).

## V92

**phase-frame-mutation** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/813ebe5b179ab4e027eb8b3bf1a471dea8849e90/new/correspondences/28/README.md) · Concrete transfer and counterexample

Four independent generic qubit unitaries, opening reports 010. Flatten the five-index fourteen-contact amplitude tensor on every two-against-three cut.

Only the x,z cut of replay drops rank to three. Reversal has all ranks four. A known-wire phase mutation preserves ranks but moves the null line from (1,−1,−1,1) to (1,−1,1,−1). The corresponding witness probabilities concern a single packet.

Depends on [V70](#v70).

## C85

**Core-LXXXV** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7ddad50f43da01452d6d3fca78b8f291d14db1ac/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXV-SIGNED-ARITHMETIC-TENSOR.md) · Native interface, Smith proof and precision transition

Binary linear comparison image C split across a cut, one-sided subcodes U,W, λ=dim C−dim U−dim W. Supply quadratic sign Q whose polar on U×W has rank s. No physical phase preparation is implied.

The signed flattening has characteristic-zero rank 2^(λ+s). Its nonzero Smith factors 2^j have multiplicities 2^λ binom(s,j). For integer lifts congruent modulo 2^q the minimum rational rank is the sum of those multiplicities for j<q. The limiting exponent changes at half precision. Norm-only and simultaneous error constraints are separate.

Depends on [C84](#c84), [G02](#g02), [V92](#v92).

## N18

**reciprocal-response** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b8a933b948667018e14c188fe32e1d07190673df/new/response-law/README.md) · Plane example and Response.lean

Two specified joint configurations with grade terms using turns and free XOR. A comparison changes between inputs.

A program selected for that pair can realize any two prescribed outputs in the respective spans with at most two turns. Equal comparison tables instead force equal scalar answers. A positively coupled computed peer can stay fixed while its fusion changes. No notification follows.

Depends on [N16](#n16), [N17](#n17), [C81](#c81).

## K22

**split-sign-axis** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/12ae3f9349ddf7c6363d22087520d56db584912e/new/paper-frontier/25/Split.md) · Forced axis theorem

Absolutely irreducible product branch with core D=C and real weights. Restrict to guaranteed tensor subgraphs and installed letter permutations.

36 candidate sign tables reduce to four. Charge zero carries an operator line squaring to ±I and a nonsingular alternating form line. At least 172 of 270 names have scalar square at each linked placement. The branch hypothesis is essential.

Depends on [K20](#k20).

## K23

**station-instability** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/12ae3f9349ddf7c6363d22087520d56db584912e/new/paper-frontier/25/Window.md) · Four-station theorem

Mounted signed problem, four-dimensional real solution, transitions divided by the positive fourth root of absolute determinant.

For a common γ>1 at least 60 of 130 stations have a word of at most 15 hits with spectral radius above γ and condition number after r repeats above γ^(4r/3). Such stations meet every one of the 54,000 specified quartets. This does not establish existence of a solution.

Depends on [K20](#k20), [K14](#k14).

## A49

**combined-screen** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ba99fe0c991a34bda0ff323c5f85c6f84283c353/new/discovery-budget/SCREEN.md) · Moving the deadline to the sum

Ten moving signed readers and original eight actors, combined cost 25 cold and 24 warm including parking. Restrict witness search to the stated reading policy with additional warm turn ceilings.

At ceilings five, six, seven the construction keeps respectively 35, 76, 78 warm types and 1632, 3528, 3624 charts. A visible but unrequested grade invalidates the earlier elimination to 4032 initial candidates. The corrected screen retains 4104 before policy search.

Depends on [A36](#a36), [A43](#a43).

## M38

**two-write-stability** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/719a5cf00feeb273dc1cd9e2032219bbd725a9bf/new/integration/report-36/04-stability.md) · 36.4 Theorem 2

Exact minimum writer and legal paths. Terminal sender an arbitrary isometry. Error ε is the supremum retained trace norm from the maximally mixed input's retained output, with no one-half factor.

The reported message-tail versus ε bound gives ε at least 4.37924×10⁻¹⁴ for message dimension at most 25. Exact retention instead requires tail at least 1.14663×10⁻¹¹ after 25 levels. The writer is still exact.

Depends on [M36](#m36).

## M39

**register-repair** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/719a5cf00feeb273dc1cd9e2032219bbd725a9bf/new/integration/report-36/05-force.md) · 36.5 Theorem 3

The 3794 matching addresses with one color deleted in each of four views, fixed return word tests and the declared 48-case selector coding.

The four views leave 24 unresolved pairs, all changing the weighted proof row. The shortest sufficient maximum word length is five. At that length four binary readings are necessary, and at minimum reading count three paid crossings suffice and are necessary for this coding.

Depends on [M36](#m36), [F15](#f15).

## R34

**opening-slack** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ca175f0ea32ea306a65d379432d0d833a7eb8a1c/new/observer-composition/reach/Slack.md) · Ordered-grade theorem

Finite independent binary roster, alternating comparison, at least two positive unordered pairs at launch, changed ordered endpoint. All finite effective positive-hit explanations are admitted. Count undone writes.

First ambiguity of the opening pair occurs at extra length zero when shortest words disagree, one when they agree and a shortest word mixes pairs, two for a single-pair shortest word. With only one initial live pair no alternative opening appears. A restricted history law can remove explanations.

Depends on [R23](#r23), [R24](#r24), [F15](#f15).

## C86

**Core-LXXXVI** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c3e9cf61ec6e371115e51ee9a338950d4ebec127/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXVI-ROBUST-SIGNED-TENSOR.md) · Section I and determinant argument

Signed binary code flattening F with cut λ and phase rank s, F=Z+G+E. Entries of Z are multiples of 2^(−b) for b≥0 and G of 2^q for q≥1. Relative Frobenius error ε<1. Put c=log₂(1+ε/√(1−ε²)).

For 0≤k≤s integer, rational rank of Z is at least (1−ε²)2^(λ+k) max(0,(q−k/2−c)/(q+b)). On n copies with s positive, uniformly bounded ε away from one and log₂(q+b)=o(n), q/(ns) tending to at least one half forces exponent λ+s. The below-half noisy optimum remains open.

Depends on [C85](#c85), [V92](#v92).

## V93

**oriented-witness** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c3e9cf61ec6e371115e51ee9a338950d4ebec127/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXVI-ROBUST-SIGNED-TENSOR.md) · Section II and 1482-minor script

Specific Gaussian-integer qubit matrices and x,z cut of the 010 packet. Denominator 5^7 is a unit at 1+i.

The Smith valuations of replay are 0,8,12,∞. Reversal replaces infinity by 26. Phase mutation leaves the profile unchanged. The oriented sum valuations are ∞,24,12. Rank three rules out identifying the replay tensor with a single quadratic signed code block of C85.

Depends on [C86](#c86), [V92](#v92).

## N19

**peer-colouring** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3f60518256d9081d5da9319880931427ba51dba7/new/response-law/Proof.md) · Section 9

Peer must respond on allowed changes of x. Draw an edge for every allowed x-changing transition. Permit arbitrary record maps, then require autonomous update separately.

A proper coloring suffices for response alone. All-pairs response recovers x, requiring its full image size. A fixed point and a swapped pair permit two response colors but need three classes if the record must update deterministically.

Depends on [N18](#n18), [F15](#f15), [F22](#f22).

## A50

**joint-six-turn** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a99a1c149828f1ba17b7216ef26b97ba902dc619/new/discovery-budget/BREAK.md) · Packed plan and signed checks

Joint budget of 24 warm operations including turns, same eight actors and uniform fresh law. Permit six moves on some paths.

A reported attainable mean of 2.902100955049142 turns beats the five-turn optimum while retaining mean 11.5 and worst 19 reads. The accounting identity telescopes the bounded exit prices. It gives an upper bound under the combined budget.

Depends on [A49](#a49), [A43](#a43).

## M40

**common-reducing-plane** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/76b996229e82caf23f1f40dc3435d4b163186922/new/open-exploration-20261228/finster/packet32/analytic/README.md) · Theorem 1

Report 217 normalization with κ=7/172, positive-trace squared tilt, trace-four Hermitian shapes with at most two eigenvalues of each strict sign. One fixed orthogonal rank-two projector commutes with the shapes almost surely.

The normalized price L is bounded below by 1.3+0.00075 T₂², hence by 1.303. A different invariant plane for each draw does not meet the common-projector assumption.

Depends on [M34](#m34).

## A51

**joint-deadline-floor** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/524ba01d4bcaa1490f1d82c3977d52cefc7d0ccc/new/discovery-budget/BOUND.md) · Free comparison and certificate

Signed sequential instrument with paid turns and reads under the combined deadline, requiring a viable next state.

The reported interval for the optimum is 2.867179447844… to 2.902100955050. The lower certificate relaxes available information. It does not make the exhibited controller optimal.

Depends on [A50](#a50).

## A52

**fixed-warm-chart** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/524ba01d4bcaa1490f1d82c3977d52cefc7d0ccc/new/discovery-budget/FIXED.md) · Ablation and signed checks

Keep the earlier 1632 warm charts, same priority and joint 24-operation cap. Permit up to six turns.

The restricted controller attains 3.006028550013932 mean turns and 11.5 reads. Its reported 7054560 signed cases isolate a gain from the sixth movement even without expanding the handoff set.

Depends on [A43](#a43), [A50](#a50).

## A53

**sixth-turn-causes** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/524ba01d4bcaa1490f1d82c3977d52cefc7d0ccc/new/discovery-budget/FORCE.md) · Signed twins and exposure

Freeze the specific policy after turn five on each of its 389 sixth-turn supports, retaining earlier hits and granting every current slot answer.

251 histories still have sign collisions. 134 determine the object but lack three-turn exposure for the next one. Four pass both tests and move by choice. The count is conditional on this policy. Other orders may reach different histories.

Depends on [A50](#a50), [F15](#f15), [F22](#f22).

## M41

**flat-packet-test** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/37ba64608409080a15ee80980376d412f9dc8c10/new/open-exploration-20261228/finster/packet32/flat/README.md) · Reduction and completion

Fix the ten-word W frame. Require each packet to have mean price at least 0.94 against each word. Check copositivity with independent cross price minus 0.94.

Packets of at most ten sites suffice for this sign test. Their number is unbounded. The sixteen-site sharp support bound concerns retaining the prescribed adjustment itself.

Depends on [M37](#m37).

## M42

**bivector-population** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/37ba64608409080a15ee80980376d412f9dc8c10/new/open-exploration-20261228/finster/packet32/adversary/README.md) · Section 1

Trace-four iid price with one common Clifford frame and at most two eigenvalues of either strict sign. Mean normalized squared distance from identity at most 2.03 and rms vector coefficient ε≤10⁻⁵.

The reported lower bound L>0.941−22ε gives at least 0.94078. Two complementary projections can have vanishing product, so entrywise cross positivity is too strong.

Depends on [M41](#m41).

## M43

**ordered-sign-plane** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/37ba64608409080a15ee80980376d412f9dc8c10/new/open-exploration-20261228/finster/packet32/charges/README.md) · Charge lemma and equality

Reweight or delete vertices in one unitary copy of D. Add any admissible external population sharing a single ordered two-plus-two plane with semidefinite positive and negative blocks respectively.

The iid price L is at least 47/50, with equality only for uniform D. The common plane constrains the added population. It need not reduce the original D vertices.

Depends on [M40](#m40), [M41](#m41).

## V94

**fifth-root-overlap** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/66f9250836b2cc594076e3daf5baa98f7beac146/new/nonabelian-fusion/KUMMER.md) · Local choices, Branch.pull and tetrahedron

Boundary equations on a coarse overlap are related by nonvanishing analytic units, with persistent nodes identified by splits. Choose fifth roots at a base point.

Local analytic unit roots lift transitions by multiplying sheet coordinates. Triple choices retain fifth-root discrepancies obeying the tetrahedron identity. This permits nontrivial rotation defects.

Depends on [V91](#v91).

## V95

**comb-invariant-form** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/66f9250836b2cc594076e3daf5baa98f7beac146/new/nonabelian-fusion/POLAR.md) · Rigidity theorem

Admissible vacuum comb words with the specified 2d complex endomorphisms, d=n−3. In an application the motions must occur in one frame up to unit phases.

The common centralizer is scalar and invariant sesquilinear forms are multiples of the diagonal form with signs (−1)^v(a). This does not construct a period map.

Depends on [V91](#v91).

## V96

**root-cusp-bound** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/66f9250836b2cc594076e3daf5baa98f7beac146/new/nonabelian-fusion/METRIC.md) · Root cylinder estimate

Local Hodge identities as specified, periodic pullback with s=exp(−w) and squared grading norm bounded by K.

The squared Hilbert–Schmidt coefficient E_s times squared radius and squared logarithm of inverse radius is at most K/2. At ranks 1,6,10,4 the centered grading with K=278/21 yields 139/21.

Depends on [V81](#v81), [V94](#v94).

## C87

**Core-LXXXVII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/907a3aa1c3aaf313aed351d281f8ccfbd765042f/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXVII-NATIVE-CUT-CONCORDANCE.md) · Section 1

Finite binary nondegenerate alternating comparison B, quadratic refinement q, jointly spanning operand spaces L,R. Let λ be the intersection dimension and ρ the cross-comparison rank.

The universal classical interface has λ bits. The signed tensor rank is 2^ρ and the least integer lift rank modulo 2^p for p≥1 is 2^λ times the sum of binom(ρ−λ,j) for 0≤j<p. The simultaneous-error theorem takes phase rank ρ−λ.

Depends on [C84](#c84), [C85](#c85), [C86](#c86), [N16](#n16).

## N20

**quadratic-descent** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/907a3aa1c3aaf313aed351d281f8ccfbd765042f/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXVII-NATIVE-CUT-CONCORDANCE.md) · Incomplete panels

Restrict the quadratic sign to a linear source X with joint reading kernel K.

It descends precisely when q vanishes on K and B vanishes on K×X. For the entire nondegenerate source this forces K=0. A silent radical with odd square already fails at zero.

Depends on [C87](#c87).

## N21

**arf-invisible** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/907a3aa1c3aaf313aed351d281f8ccfbd765042f/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXVII-NATIVE-CUT-CONCORDANCE.md) · Section 2

Hold B fixed and permit every quadratic refinement. At each cut use jointly spanning operands.

Every difference is a linear form split across the operands, hence a row and column sign change. Even all rank and Smith profiles together miss Arf type. Full unrestricted specification needs n independent binary square signs in dimension n. This supplies no physical access rule.

Depends on [C87](#c87), [N12](#n12).

## U21

**native-cut-fixture** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/907a3aa1c3aaf313aed351d281f8ccfbd765042f/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXVII-NATIVE-CUT-CONCORDANCE.md) · Section 3 and exact replay

Fixed J8 masks and odd axes for the basis cuts and orthogonal pair. Additional full-cover seeded tests vary phase.

Among 70 oriented basis cuts, 14 have rank 4 and 56 rank 16. Two orthogonal cells of Gauss sum −4 each give rank one. Overlap dimension two and cross-rank four give lift ranks 4,12,16 at moduli 2,4,8. Integer elimination checked 152 ordinary ranks.

Depends on [C87](#c87), [N21](#n21).

## V97

**resident-rank** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b410f04abf2d871ec26e00b45b71d14447edc3b8/new/correspondences/29/Resident.md) · Theorem and signed minor argument

Stationary qubit, fixed generic quadruple in U(2), condition each 14-contact packet on 010, spectator coherent. Concatenate through one resident with open endpoints.

Ranks are 3,9,26 then 4 times 2^n for n≥4. Independent segments restore 3^n exactly when every segment has length at most two. Sign strings can all have positive probability despite the defect. No accessible information rate follows.

Depends on [V92](#v92), [V93](#v93).

## V98

**resident-witness** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b410f04abf2d871ec26e00b45b71d14447edc3b8/new/correspondences/29/chain.py) · block, stack, vert and tangent test

Displayed integer quaternion numerators reduced modulo 101 with i mapped to 10 and common nonzero scales suppressed.

The first four ranks reach 3,9,26,64 and vertical rank is four. Two devices together have column span 27 at length three, excluding a fixed common relation. Spectator-zero determinant residues are 51,70,16.

Depends on [V97](#v97).

## V99

**resident-width-check** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b410f04abf2d871ec26e00b45b71d14447edc3b8/new/correspondences/29/Cut.lean) · Shared.syzygy, strict, exact and orientation

Commutative ring for alternating minors. The numeric sequence width is defined by cases.

The signed minors annihilate each row. The defined width equals 3^n exactly for n≤2. Identification of this sequence with the physical tensor rank uses the separate paper argument.

Depends on [V97](#v97).

## M44

**balanced-band** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6b95d72ddd61d5a2f312e72d66907878e45f682c/new/open-exploration-20261228/finster/packet32/band/README.md) · Sections 1–4

Trace-four excess at price 0.94, compact balanced band with squared radii 2 through 5/2, stated zero laws and strict insertion.

A strict defeat would give a finite cheaper mixture with strictly positive excess potential at every balanced probe in every orientation. The exterior penalty charges only pairs outside the band. A diffuse exterior component of the selected extremizer requires a nonzero opposite eigenvalue pair.

Depends on [M41](#m41), [M42](#m42).

## M45

**band-inequalities** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6b95d72ddd61d5a2f312e72d66907878e45f682c/new/open-exploration-20261228/finster/packet32/band/Bank.lean) · JointBank.split, t_gap, separation and deficit

Real scalar identities and order hypotheses in the four local lemmas. In deficit assume s≥0, b t≥1 and s t²≤1.

The split equations give q=−p and r=p−s. The gap and fourth-power inequalities propagate the supplied bounds. Deficit gives s≤b². Compactness and the existence of an extremizer are separate.

Depends on [M44](#m44).

## A54

**turn-amortization** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5156f8f852f48a10147d8c552d9e833c8caa431f/new/discovery-budget/COST.md) · Computation and storage and per-trial savings

Same read cost, seconds per turn t and incremental per-trial overhead h in the paired comparison.

The limiting saving per object is 0.130980333251t−h. The reported paired median implies a threshold of about 52.8 ns per turn before charging one-time synthesis. A smaller turn count alone does not imply faster execution.

Depends on [A50](#a50), [A53](#a53).

## A55

**nested-return** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b4df24bfcb4eca475de58e0bd8b12ad209a37b35/new/field-acquisition/REACH.md) · Sections 1–4

Finite public F18 menu, rank 2k+1 with k≥1, injective placements preserving b, announced releases, exact readout and pointwise return.

Forcing all 2k extra turns needs at least 3k+1 observations and admits an upper bound 9k+(8+4√2)√k+O(log(k+1)). N(1)=5. This improves both A48 bounds. The unrestricted leading coefficient remains open.

Depends on [A48](#a48).

## A56

**nested-return-local** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b4df24bfcb4eca475de58e0bd8b12ad209a37b35/new/field-acquisition/Reach.lean) · Reach.oldProjection, suffix and eight local checks

Assume the stated before, clock, kernel, old and fresh inequalities of suffix. Treat the Boolean cells separately.

These inequalities imply m≥3k+1 by arithmetic. The projection sandwich forces equality and the transition cells satisfy the specified implications. The simulation providing the hypotheses remains a paper argument.

Depends on [A55](#a55).

## N22

**peer-wake** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0f64ea1994a42484e42f168ebba46490e523133a/new/peer-audit/Peer.lean) · Peer.wake and dark

Reciprocal additive binary comparison with Peer.Bank laws. A named edge changes between two inputs while the peer answers on the two endpoints agree and one named anchor reads true in both.

At least one of the three displayed one-turn probes distinguishes the inputs. For an all-zero row every expression built by addition and turns stays invisible. This is pairwise separation with a specified probe grammar.

Depends on [N18](#n18), [N19](#n19).

## N23

**peer-path** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0f64ea1994a42484e42f168ebba46490e523133a/new/peer-audit/native/Path.obl) · Path.obl

Four-label path with x replaced by turn(y,x). Compare the two present inputs using the same expression.

The y row stays 1010 while its answer on turn(x,z) flips. This preserves the raw-row counterexample and witnesses the benefit of an extra turn.

Depends on [N22](#n22).

## U22

**claude-concordance** · open · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a693e1e2b972928bf2c922ea87a9b5a629569b8/new/joint-acquisition-frontier/CLAUDE-WHOLE-PROGRAM-CONCORDANCE-20270102.md) · Concrete synthesis and cross-lane obligations

Demand a source-bound reusable reading, with occurrence distinguished from admissibility, in a fixed carrier and declared L2/L3 access model.

Construct a physically available signed reference or prove it impossible. Its receipt must distinguish the phase-mutated packet and justify subsequent update. Cut ranks alone cannot certify orientation, an actual occurrence or independent sector selection.

Depends on [U04](#u04), [N20](#n20), [N21](#n21), [F22](#f22), [V92](#v92).

## U23

**arf-and-descent-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/907a3aa1c3aaf313aed351d281f8ccfbd765042f/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXVII-NATIVE-CUT-CONCORDANCE.md) · Sections 1–3 and tools/refinements.py

J8 operand table with all 256 linear perturbations. For descent restrict to the first four axes and consider every nested pair of subspaces with each ambient linear perturbation.

There are 136 positive and 120 negative Gauss sums of magnitude 16. Every perturbation splits into row and column signs on the overlapping cut. Of 8208 descent cases, 2106 pass, 4824 have an odd kernel element and 1278 more fail by cross terms.

Depends on [U21](#u21), [N20](#n20), [N21](#n21).

## M46

**balanced-band-control** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6b95d72ddd61d5a2f312e72d66907878e45f682c/new/open-exploration-20261228/finster/packet32/band/check.py) · check.py

Rational constants in the band estimate and three abstract two-ray tests.

Exact arithmetic brackets the support estimate between 619838 and 619839. The controls demonstrate that two individually positive diagonal costs may combine to give a negative joint value. They do not realize such a defeat in the original shape space.

Depends on [M44](#m44), [M45](#m45).

## W01

**V7-parity, C026-C027** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af7779b8bdf03e88c145dc5bb273b5455921bdbc/new/joint-acquisition-frontier/v7-manuscripts-20270102/pdfs/parity-wyner.pdf) · Main theorem and Section V.C

n≥3 unbiased signs with only the full product moment λ nonzero among nonconstant moments. Minimize Wyner common information under conditional independence.

The optimization reduces to a scalar lower convex envelope with one tangent transition. The common information per terminal tends to the magnitude of λ. The binary pair has a different formula.

Depends on [G02](#g02).

## W02

**V7-parity-ISIT** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af7779b8bdf03e88c145dc5bb273b5455921bdbc/new/joint-acquisition-frontier/v7-manuscripts-20270102/pdfs/parity-wyner-isit.pdf) · Main theorem, alternate layout

Same noisy-parity model and auxiliary information objective as W01.

This version presents the same scalar transition in the conference layout. It supplies a second publication source for W01, with no independent replication claim.

Depends on [W01](#w01).

## W03

**V7-hyperbolic, C041-C043** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af7779b8bdf03e88c145dc5bb273b5455921bdbc/new/joint-acquisition-frontier/v7-manuscripts-20270102/pdfs/hyperbolic-quadric-supersaturation.pdf) · Odd-radius edit supersaturation theorem

Binary symplectic dimension 2m, q=2^m, m≥2. One point beyond extremal size and distance at least 2k−1 from every hyperbolic singular set, 1≤k≤q/4.

At least kq(q+2)/8−k(k−1) hyperbolic lines occur. Equality localizes to k insertions and k−1 deletions with the prescribed incidences. This uses a selected quadratic refinement.

Depends on [C25](#c25), [N21](#n21).

## W04

**V7-LCS, C028-C031** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af7779b8bdf03e88c145dc5bb273b5455921bdbc/new/joint-acquisition-frontier/v7-manuscripts-20270102/pdfs/binary-lcs-dimension-gap.pdf) · Dimension comparison and Peres constructions

Binary linear constraint systems. Distinguish arbitrary unitary solutions, central commutators and signed Pauli realizations.

The latter two minimum dimensions coincide. An 18-equation system has unitary dimension four and no finite Pauli solution. A 19-equation example separates four from eight. A restriction to a Pauli grammar therefore carries a cost.

Depends on [C83](#c83).

## W05

**V7-Walsh, C032-C034** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af7779b8bdf03e88c145dc5bb273b5455921bdbc/new/joint-acquisition-frontier/v7-manuscripts-20270102/pdfs/hc4-walsh-complexity.pdf) · Character omission and cycle parity bounds

Binary straight-line circuits with XOR, constant one and s AND gates, s≤n, with intermediate reuse.

Each Walsh coefficient is divisible by 2^(n−s). For directed cycle parity HC4 the manuscript gives 9≤J1≤15 and for HC5 gives J1≥16. This measures products in a circuit, separate from lift rank at a supplied cut.

Depends on [C83](#c83), [C85](#c85).

## W06

**V7-Borromean, C035-C037** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af7779b8bdf03e88c145dc5bb273b5455921bdbc/new/joint-acquisition-frontier/v7-manuscripts-20270102/pdfs/c76-borromean-gauging.pdf) · Cocycle construction and single and double slants

Specified four-cocycle on Q8 × C2 in the finite gauge model.

Restrictions to all 18 proper subgroups and the stated double slants are coboundaries. A single central slant remains nontrivial. Pair tests alone therefore miss the class.

Depends on [C29](#c29).

## W07

**V7-carrier, C044-C046** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af7779b8bdf03e88c145dc5bb273b5455921bdbc/new/joint-acquisition-frontier/v7-manuscripts-20270102/pdfs/monitored-quantum-memory.pdf) · Carrier undercut and fusion-index locking

Monitored row-separating schedules. Hold the visible return task fixed as the admissible carrier algebra varies.

For the unbalanced binary example two size-two blocks cost one bit and the full size-four block costs h₂(1/4). A balanced Tambara–Yamagami task attains the log complete index. The saving does not extend automatically.

Depends on [M16](#m16).

## W08

**V7-hexagon, C047** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af7779b8bdf03e88c145dc5bb273b5455921bdbc/new/joint-acquisition-frontier/v7-manuscripts-20270102/pdfs/hexagon-confinement.pdf) · Confinement horizon theorem

Alternating perfect matchings on a hexagon with site dimension d≥1 and the specified escape effect.

At time 2d+1 the kernel equals the span of arc-confined states and an explicit family attains the horizon. A nonzero escape amplitude does not certify a particular escape event.

Depends on [M16](#m16), [F22](#f22).

## W09

**V7-stabilizer, C048** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af7779b8bdf03e88c145dc5bb273b5455921bdbc/new/joint-acquisition-frontier/v7-manuscripts-20270102/pdfs/stabilizer-pair-shell-ceiling.pdf) · Coset bound, saturation and unequal-amplitude witness

Eight-bit even-weight input, independent public bit errors of probability 1/5, later random pair phase test.

Kraus operators flat on affine supports have average contrast at most 13148/78125. A stabilizer instrument saturates it. Unequal amplitudes exceed it at the same report law.

Depends on [W04](#w04), [W07](#w07).

## W10

**V7-Pauli-shell, C049-C050** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af7779b8bdf03e88c145dc5bb273b5455921bdbc/new/joint-acquisition-frontier/v7-manuscripts-20270102/pdfs/pauli-shell-separation.pdf) · Shell and doubled-cube theorems

Pauli commutation graphs, operator value G and vector relaxation W. Separate full Walsh block-pair shells from the doubled cube.

For growing Walsh block pairs both values vanish. On the doubled cube weight-two shell W≥1/√29 while G≤(3/r)^(1/4). Completion to a shell need not remove the gap.

Depends on [W04](#w04).

## W11

**V7-Harper, C038-C040** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af7779b8bdf03e88c145dc5bb273b5455921bdbc/new/joint-acquisition-frontier/v7-manuscripts-20270102/pdfs/even-clifford-harper.pdf) · Schatten contraction and projection estimates

Even part of the complex Clifford algebra on 2n generators, normalized trace, radial multiplier r^N. Target q=3 or 4.

The sharp 2 to q contraction threshold is (q−1)^(−1/4). The stated projection inequality covers ranks through eight or normalized trace at least 1/8. The complex norm assumptions are additional structure.

Depends on [N21](#n21).

## W12

**V7-holonomy, C051-C053** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af7779b8bdf03e88c145dc5bb273b5455921bdbc/new/joint-acquisition-frontier/v7-manuscripts-20270102/pdfs/holonomy-cut.pdf) · Program and closed-surface results

Single-wire group programs and the specified surface constraints. Keep Q8 and A5 distinct.

Q8 Klein coordinates have binary degree at most one and its central sign at most two. The A5 compiler realizes formulas. Closed-surface Q8 uses linear algebra and one quadratic check. These are model-specific complexity statements.

Depends on [W06](#w06), [C83](#c83).

## W13

**V7-crosswalk** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af7779b8bdf03e88c145dc5bb273b5455921bdbc/new/joint-acquisition-frontier/v7-manuscripts-20270102/README.md) · Crosswalk and source blob receipts

Eleven papers and a second layout in the published manuscript directory. The older three-digit labels are local to that register.

All twelve revision identifiers match the Git payloads at this checkpoint. Each paper has a separate scope above. The listed proposed native bridges remain obligations.

Depends on [W01](#w01), [W02](#w02), [W03](#w03), [W04](#w04), [W05](#w05), [W06](#w06), [W07](#w07), [W08](#w08), [W09](#w09), [W10](#w10), [W11](#w11), [W12](#w12).

## M47

**sixteen-orbit** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f37776ff0566dde420664a92df12c34f18aefa99/new/open-exploration-20261228/finster/packet32/sixteen/README.md) · Sections 1–3

Fixed D in a common Clifford frame. Require all five one-coordinate probabilities in [73/250,177/250] and test translates of a single extreme packet.

The reported vertex counts by support size three through six are 480,800,720,464. All sixteen translates are independent. Every shorter sublist has positive minimum excess. This does not exclude arbitrary mixtures across frames.

Depends on [M41](#m41), [M44](#m44).

## M48

**orbit-price** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f37776ff0566dde420664a92df12c34f18aefa99/new/open-exploration-20261228/finster/packet32/sixteen/Orbit.lean) · Orbit.flat, facet and variance_gap

Real scalar price 0.315+10(1/16+t) with t≥0. Separate hypotheses for the facet bound.

The price is at least 0.94 with equality exactly at t=0. The flat constraint gives p≥73/250. The Lean proof leaves packet enumeration separate.

Depends on [M47](#m47).

## J01

**charged-linear** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05813d2eddd6cabaa4643e2317c2d71d5e479f1c/new/correspondences/29/Charges.md) · Finite-dimensional obstruction

n≥3, real or complex representation of all permutations of the binary cube. n independent wire vectors fixed by every one-bit flip and permuted by wire swaps.

The translation-fixed subspace has dimension at least n. A nontrivial character must occur, hence all 2^n−1 occur under coordinate changes. Dimension is at least n+2^n−1. Attainment is open here.

Depends on [V97](#v97).

## J02

**charged-Gram** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05813d2eddd6cabaa4643e2317c2d71d5e479f1c/new/correspondences/29/Orbit.md) · Inverse certificate and sharp distortion

Three-wire incidence system, transported orthonormal triples with common total. In the relaxation fix the total norm √3 and free its 28 overlaps.

Exact common Hilbert realization fails. In the stated relaxation the largest minimum real overlap is √(3(3−λ)/(9−λ)) with λ=3−2√2. This is independent of the finite representation bound.

Depends on [J01](#j01).

## J03

**incidence-collapse** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05813d2eddd6cabaa4643e2317c2d71d5e479f1c/new/correspondences/29/Incidence.lean) · Incidence.collapse

A commutative ring with the eighteen displayed triple sums equal to t.

Twice the difference x0−x4 vanishes. Deduction of equality needs cancellation of two, available over the reals. The distortion optimum has a separate argument.

Depends on [J02](#j02).

## N24

**doubled-word** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7aa1beb51ddaba46a8ba477d92e7e3e67cbdf58b/new/vacuum-continuum/descent/ECHO.md) · Section 1

Even n≥4, mutually positive frame with odd square convention. Right appends only. On nonzero total return its charge and on uu return the half charge, starting blank.

The minimum is 2^(n+1) states and every optimum carries the regular signed extension action up to relabeling. An unspecified zero-total nonsquare need not have a prescribed answer.

Depends on [N12](#n12), [F22](#f22).

## N25

**left-reuse** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7aa1beb51ddaba46a8ba477d92e7e3e67cbdf58b/new/vacuum-continuum/descent/COMPRESSION.md) · Minimum, rigidity and left reuse

Retain the doubled-word promise. Suppress nonzero totals in D and report rows spanning P. Maximize dimension r of a totally singular U orthogonal to P and disjoint from D.

The minimum drops to 2^(n+1−r) states while the transformation group still has 2^(n+1) elements. The allowed left contexts in a minimal quotient have grades in U perpendicular. All work exactly at r=0.

Depends on [N24](#n24), [N20](#n20).

## N26

**half-depth** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7aa1beb51ddaba46a8ba477d92e7e3e67cbdf58b/new/vacuum-continuum/descent/DEPTH.md) · Sharp depth

Even n≥6. Candidate exposes a running XOR grade and one hidden bit with arbitrary address-dependent updates and a grade-zero decode.

Testing every doubled word with half length at most n suffices for all lengths and is sharp. This depth does not follow for machines without the grade interface.

Depends on [N25](#n25).

## N27

**history-cancellation** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7aa1beb51ddaba46a8ba477d92e7e3e67cbdf58b/new/vacuum-continuum/descent/HISTORY.md) · Comparison experiment and exact theorem

Fixed horizon movement graph, same endpoints and prescribed menus with matrices M_W over the binary field.

Histories separate for all endpoint pairs exactly when the common kernel vanishes. Then the supplemental alphabet per endpoint pair has size given by the corresponding adjacency-power entry. Duplicating every observation twice cancels the signal despite full column rank of W.

Depends on [F22](#f22), [N25](#n25).

## J04

**graded-jets** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/227a4337c64c3e1a222395990474551e8b217c19/new/nonabelian-fusion/Cyclic.lean) · cyclic, fills and exhaustive

The specified channel test on T, with every operator mapping grade j into grade j+1.

The generated jets equal the grade spaces. The grade hypothesis supplies the reverse inclusion. This source statement has no new kernel replay here.

Depends on [V81](#v81), [V95](#v95).

## J05

**three-pair-chart** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/227a4337c64c3e1a222395990474551e8b217c19/new/nonabelian-fusion/Triple.lean) · frame, equation and nine

The standard three-pair template with the supplied plumbing recipe and root model.

The point of the standard template admits a root object. The local construction uses pair charts and incidence data. It does not furnish a global descent rule.

Depends on [V94](#v94), [V96](#v96).

## C88

**Core-LXXXVIII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6693e758092f4857ca15c89f7414cd52f3446cdc/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXVIII-TERNARY-UNIFORM-COMPILER.md) · Theorem and recursive derivation

Coherent count normalization of up to three orthogonal addressed alternatives with nonnegative integer counts. Permit conditional disjoint block access, independent tensor registers, permutations, inverse equal-count binary mixers and unused difference modes.

Every positive finite uniform size can be prepared deterministically. Write either k or 2k as a sum of at most three squares, split each square recursively, then return equal pairs if doubled. With the C79 binary restrictions the least universal arity is three. The operation count assumes the declared addressing model.

Depends on [C79](#c79), [C80](#c80).

## U24

**ternary-recipes** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6693e758092f4857ca15c89f7414cd52f3446cdc/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXVIII-TERNARY-UNIFORM-COMPILER.md) · Exact finite controls and core88-ternary.py

Positive integer sizes through 4096. Count every conditional tensor-register operation and each final pair mixer as specified.

All recipes terminate with exact squared weight 1/k. There are 682 doubled sizes. The largest charged count seen is 4248. This checks rational weights and recursion only.

Depends on [C88](#c88).

## N28

**turn-distance** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/168a7d2fbe3f97d3677845efe3e0be45a03d07a1/new/peer-audit/Proof.md) · Section 5 and lower bound

Two named comparison tables. No free fusion, original leaves, one turn per gate, free reuse, comparison to one named reader at the end.

Minimum distinguishing gate count is the distance to the nearest changed row in the common positive graph. With infinite distance no such circuit exists. Thus the one-turn result with fusion does not transfer unchanged.

Depends on [N22](#n22), [N23](#n23).

## N29

**shared-reader-menu** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/168a7d2fbe3f97d3677845efe3e0be45a03d07a1/new/peer-audit/Proof.md) · Section 7

Free fusion with known distinct tables M,N on n labels. One common probe list for every formal reader with nonzero row in at least one case. Put K=ker(M+N) and J=ker M intersect ker N.

Exactly n−dim J probes and dim K−dim J turns suffice jointly and are necessary. Pricing the terminal comparisons is separate. Cancellation on the sum of readers precludes inferring its answer from individual detectability.

Depends on [N22](#n22), [N28](#n28).

## N30

**shared-menu-path** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/168a7d2fbe3f97d3677845efe3e0be45a03d07a1/new/peer-audit/native/Menu.obl) · Menu.obl, d0 through d3

Path with four vertices and x replaced by turn(y,x). Index the fifteen nonzero reader masks in increasing order.

Four native vector judgments reproduce every changed-answer vector for the two raw and two turned probes. Their union covers all fifteen masks.

Depends on [N29](#n29), [N23](#n23).

## M49

**exterior-response** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cb0ff8fee4359b35a71400401cde1b063cbfd9c3/new/open-exploration-20261228/finster/packet32/response/README.md) · Sections 1–4

Specified compact split neighborhood of both known minimizing orbits, the insertion and stability premises and a fixed exterior law.

The bank response can be minimized with at most 619838 sites independently of the exterior count. A finite sign test needs error bounds for the parts allowed to move. The global sign remains unresolved.

Depends on [M44](#m44), [M47](#m47).

## M50

**response-certificate** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cb0ff8fee4359b35a71400401cde1b063cbfd9c3/new/open-exploration-20261228/finster/packet32/response/Response.lean) · Response.schur, tangent, certify and onset

Real variables with the given stationary equation, positive perturbation and separate scalar error inequalities.

The quadratic splits into its stationary value and a square term. A bound v−b≤e with e<v proves b positive. This does not construct a sufficiently accurate certificate.

Depends on [M49](#m49).

## J06

**local-polarization** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0cee96ca74b36db166ede0c83dc2148f4126d982/new/nonabelian-fusion/Germ.lean) · Germ.polarized and independent

The defined finite-dimensional base, frame, signature and pure subspaces in a neighborhood of zero.

The frame is locally injective and its signature is positive on each nonzero pure vector of the corresponding grade. The neighborhood statement leaves monodromy open.

Depends on [J04](#j04), [J05](#j05).

## J07

**monodromy-defect** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0cee96ca74b36db166ede0c83dc2148f4126d982/new/nonabelian-fusion/Defect.lean) · Germ.Defect.rigidity and failure

Base 6, the specified pure motion M, projective equation Q and distinguished column v.

Arbitrarily near zero there are parameters with Q(M(v(s))) nonzero. The local polarized chart alone cannot imply that global transport preserves the required relation.

Depends on [J06](#j06).

## C89

**Core-LXXXIX** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8d53d1931fdaa67f51ff9793742317acb726308f/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXIX-RECORD-PRESERVING-WEIGHT-ORBITS.md) · Sections 2–3

Finite nondegenerate binary alternating space of dimension n. Hold a k-dimensional subspace K pointwise. Allow every transvection by a grade orthogonal to K. Put r=dim(K intersect K perpendicular).

The orbits are fixed points in K and nonempty outside portions of reading fibres on K. Two turns suffice within each outside orbit. The full count is 2^(k+1), reduced by 2^(k−r) exactly when r=n−k. An invariant probability supplied separately is free between orbits. A restricted charged library may split them.

Depends on [C87](#c87), [N16](#n16), [F22](#f22).

## U25

**reader-orbit-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8d53d1931fdaa67f51ff9793742317acb726308f/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXIX-RECORD-PRESERVING-WEIGHT-ORBITS.md) · Verification and embedded flood fill

All 67 subspaces of the supplied rank-four carrier and 250 seeded J8 inputs. Include zero.

The orbit counts agree. Fixing the quaternionic four-space yields sixteen fixed points and sixteen orbits of fifteen grades. A one-dimensional record on a plane gives sizes 1,1,2.

Depends on [C89](#c89), [U21](#u21).

## J08

**ten-contact** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5b91444bc45e963bf6fa8af6c1248cf25177836c/new/oriented-contact/README.md) · Results and model

Closed stationary binary qubit comparator with chronological updates. Distinguish exclusion of a triple from exclusion of a designated pair and restrict which guarantees the controller can use.

Ten contacts exclude a triple on every report. The designated pair in the stated three-block grammar needs worst-case fourteen. Optimality of 42 uses the restricted guarantee game. Physical optimality remains bounded between ten and 42.

Depends on [V92](#v92), [V97](#v97).

## J09

**ten-contact-matrix** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5b91444bc45e963bf6fa8af6c1248cf25177836c/new/oriented-contact/Triple.lean) · Ten.cycle, split, mixed, ten and singleton

Two by two matrices over a commutative ring. Use an injective reading for the separate singleton statement.

Interchanging the two factors of the outer product leaves the double difference in Ten.ten unchanged. The singleton selector can compare readings in place of inputs. This proof certifies the identities, leaving the controller game separate.

Depends on [J08](#j08).

## J10

**port-order** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5b91444bc45e963bf6fa8af6c1248cf25177836c/new/oriented-contact/shared.py) · shared.py and geometry.cuts

One fixed order for E and U. Sum binary cross-ranks over prefixes. For paired axes use the off-diagonal block construction from the two eight-port headers.

The eight-port frontier is (14,9). For sixteen ports it is (28,44), (40,40), (44,34). The attained common minimax sum is 40 and minimum common peak is five. These widths concern signed squares, separate from chronological packet rank.

Depends on [C87](#c87), [J08](#j08).

## J11

**chart-selector** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5b91444bc45e963bf6fa8af6c1248cf25177836c/new/oriented-contact/CODES.md) · Ordering before the chart is known

A linear exact signed streamer and the specified sixteen paired axes. Permit chart-controlled permutation only when the chart is provided.

The fixed order worst-case peak width is 32. With a chart selector the reported peak is eight. The one-bit selector concerns choice of order and supplies no physical reconfiguration.

Depends on [J10](#j10), [C87](#c87).

## J12

**incidence-repair** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7ccb1c6eae946274bf2ea96bed19d0a17e8fcb61/new/correspondences/29/Repair.md) · Theorem and lower bounds

28 three-label bases, 84 incidences. Permit one common basis-dependent message. Require orthonormality within each returned triple and identical total. No other cross-context constraints.

One bit suffices and zero fails. At least three bases and four incidences need changes relative to a single vector per label. A table attains these minima simultaneously.

Depends on [J02](#j02), [J03](#j03).

## J13

**repair-reader** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7ccb1c6eae946274bf2ea96bed19d0a17e8fcb61/new/correspondences/29/Repair.obl) · Repair.obl

Supplied incidence encoding and its two target bits.

Removing the tag creates coverage collisions. Adding it permits both target bits to be decoded. The supplied error tests pass. The general minimality proof is separate.

Depends on [J12](#j12).

## J14

**period-line** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/60f15c8e1e9efab83fc7267c219fe8cca1bc7d3c/new/nonabelian-fusion/PERIOD.md) · Theorem R

Conjugate Fibonacci system with the specified marking lift, comb-frame identification and oriented type.

On a dense open the successive osculating spaces of the highest line recover the filtration. The nine-point germ satisfies local conditions but fails the global projective relation. Equivariance is a separate premise.

Depends on [J04](#j04), [J06](#j06), [J07](#j07).

## J15

**jet-compiler** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/60f15c8e1e9efab83fc7267c219fe8cca1bc7d3c/new/nonabelian-fusion/Jet.obl) · Jet.obl, last ten requests

Six supplied ports with three specified turns and the mask encoding of the finite reference model.

The target and response cover each other. The mask record fails reuse. A compilation with eight classes succeeds and seven fails. This finite obstruction does not construct a period map.

Depends on [J14](#j14), [F22](#f22).

## R35

**observer-rigidity** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b38bbf4b5e0810a244b0318f0fef177d733b35aa/new/observer-composition/endure/Rigidity.md) · Exact theorem and positive history

Original E or U, one value per encountered grade. A competing interpretation in any binary alternating space must satisfy delivered turn triples. Allow constant interpretations and degeneracy.

The minimum history forcing constancy or a linear isometric embedding has 35 invocations, attainable by 14 changes and 21 stationary calls. With changes alone the minimum counts 35 distinct positive triples, attainable by 70 calls. Stationary occurrences must actually be supplied.

Depends on [N22](#n22), [R23](#r23), [C89](#c89).

## R36

**unknown-receiver** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b38bbf4b5e0810a244b0318f0fef177d733b35aa/new/observer-composition/endure/Quotients.md) · Positive operation and stationary equations

All positive equations on the original E charged support. A single deterministic partial operation on image symbols must fit each delivered triple. No receiver linearity is assumed.

Compatible identifications are equality modulo a binary subspace on the support. To force injectivity or constancy needs eight additional silent equations, or six with visible changes required on every hit. The receiver assumptions differ from R35.

Depends on [R35](#r35), [N25](#n25).

## R37

**silent-alias** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b38bbf4b5e0810a244b0318f0fef177d733b35aa/new/observer-composition/endure/formal/Endure.lean) · Endure54.silent_alias and lines_bound

One stationary and one positive input pair have the same two images. The positive image operation adds with left cancellation at zero as specified.

The actor image must vanish. The arithmetic bound follows from the given generator and direction inequalities. This checks local steps in the rigidity argument.

Depends on [R36](#r36).

## R38

**unordered-exchange** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b38bbf4b5e0810a244b0318f0fef177d733b35aa/new/observer-composition/endure/orbit/Unordered.lean) · Unordered54.both, right, left and same_answer

Three binary mask generators, initial list 1,2,4, specified alternating tables and positive calls in consecutive reversed pairs.

The three listed sequences reach 1,3,4 for parameter pairs (1,1), (0,1), (1,0). Equal records with a shared decoder must return equal answers.

Depends on [R35](#r35).

## N33

**unmatched-letter** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/19ab8cc41297a5f9447aee1e7796eae5e630b2e0/new/vacuum-continuum/descent/UNMATCHED.md) · J8 theorem and rigidity at equality

Eight named letters, deterministic right appends with no midpoint signal. On doubled words whose half has zero, one or two unmatched names, answer whether any is unmatched.

The reported minima are 32 states for the promise alone and 512 with rejection of nonclosed inputs. Both minima have 512 word transformations and force the odd square rule on the whole machine. Full prepend access distinguishes the two contracts.

Depends on [N24](#n24), [N25](#n25), [N26](#n26).

## N34

**echo-packing** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/19ab8cc41297a5f9447aee1e7796eae5e630b2e0/new/vacuum-continuum/descent/Echo.lean) · Echo.packing and sharpJ8

Natural r,m,s with 9 times 2^r at most 256, 256m at most s times 2^r, m≥2, s≤32.

The inequalities force s=32, 2^r=16 and m=2. Obtaining the orbit and packing inequalities from the machine is a separate step.

Depends on [N33](#n33).

## U26

**temporal-probes** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/19ab8cc41297a5f9447aee1e7796eae5e630b2e0/new/vacuum-continuum/descent/PROBES.md) · Fixed and adaptive bounds and tools/temporal_probes.py

Four adjacent unequal-bit swaps from mask 85 back to 85. The signal and each probe range over the same returns. Observe the parity of the three intermediate XOR charges.

The 109 signals require exactly eight nonadaptive questions or seven adaptive answers in the worst case. An independent search rejects all seven-column subsets and constructs a depth-seven decision tree. This prices replies, excluding implementation costs.

Depends on [N27](#n27), [F22](#f22).

## U27

**native-temporal-columns** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/19ab8cc41297a5f9447aee1e7796eae5e630b2e0/new/vacuum-continuum/descent/data/Returns.obl) · Returns.obl, native coverage and deletion tests

Supplied signed words for the fixed eight probes on the encoded returns.

Seven index-bit cover requests pass and all eight single-deletion counterexamples hold. These checks alone do not rule out another seven-column menu.

Depends on [U26](#u26), [N33](#n33).

## U28

**cancelled-history** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/19ab8cc41297a5f9447aee1e7796eae5e630b2e0/new/vacuum-continuum/descent/data/Lost.obl) · Lost.obl, two opposing requests

Use the displayed pooled record and fine target. Submit a refutation and then an intentional false assertion of coverage.

Rows 0 and 1 collide. The refutation is satisfied and the assertion fails on the same record. This explains the deliberate disagreement in the recent native ledger.

Depends on [N27](#n27), [U27](#u27).

## C90

**Core-XC** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/27f2f0632863415730626d1fa93edf2f31bb558a/new/joint-acquisition-frontier/core-concordance-v1/CORE-XC-CHARGED-RECORD-ORBITS.md) · Theorem A and rank-four counterexample

Nondegenerate binary alternating comparison B and fixed quadratic refinement q. All turns with actor a orthogonal to K and q(a)=1 are available. Put W=K perpendicular, R its radical and s=dim W−dim R.

For s≥6 the outside orbits are exactly joint fibres of the K reading and q. Two charged turns suffice. K stays pointwise fixed. In the rank-four hyperbolic example with K zero, six hot grades split into two triples despite identical signatures.

Depends on [C89](#c89), [W03](#w03), [N21](#n21).

## U29

**exceptional-orbits** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/27f2f0632863415730626d1fa93edf2f31bb558a/new/joint-acquisition-frontier/core-concordance-v1/CORE-XC-CHARGED-RECORD-ORBITS.md) · Theorem B

Residual rank at most four. Split W into R plus a complement U, with a representative of the reading fibre fixed.

A graph on at most sixteen complement coordinates has affine radical labels given by two linear equations. In each component the adjusted radical coordinate modulo the span of edge directions and cycle displacements determines the orbit. The bound applies per queried reading fibre.

Depends on [C90](#c90).

## U30

**charged-graph-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/27f2f0632863415730626d1fa93edf2f31bb558a/new/joint-acquisition-frontier/core-concordance-v1/CORE-XC-CHARGED-RECORD-ORBITS.md) · Independent replay and core90-charged-orbits.py

All sixteen refinements of every rank-four retained subspace in the supplied space and 720 seeded rank-six and rank-eight cases.

The full graph comparison passes 1792 cases including 152 high-residual-rank cases and 48255 pair checks. The small-case verifier enumerates radical labels. Its cost is separate from the compact algorithm.

Depends on [C90](#c90), [U29](#u29).

## A57

**forced-blind-prefix** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1adfc82c4a024471de7bb49106770e0d40523fff/new/discovery-exact/PREFIX.md) · Absence adversary and price iteration

Same warm cap of 24 operations with 270 possible supports and the two-frame continuation requirement. Uniform long-run mean.

The first three moves must cover every support. The reported relaxation raises the lower endpoint of A51 to 2.891205751223328… turns, leaving the 2.902100955 construction as an upper bound. No finite search horizon on the actual controller is assumed.

Depends on [A50](#a50), [A51](#a51).

## N35

**perpetual-positive** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/14fba842f7d5a2922c1644311ed7e6a6043e4104/new/forced-test/Enact.lean) · Enact.one, again, period, perpetual and change

Three named occupants with positive middle links. Repeat the six ordered contacts 01,10,20,02,12,21 on current occupants. Compare the original input and one modified by the middle turning the first.

Every round returns six positive answers. The drift has period dividing four. A different endpoint comparison can persist between the two records. Availability of a distinguishing test does not compel the schedule to exercise it.

Depends on [N22](#n22), [N28](#n28), [U22](#u22).

## N36

**periodic-contact-record** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/14fba842f7d5a2922c1644311ed7e6a6043e4104/new/forced-test/native/Six.obl) · Six.obl

Two concrete encodings of the positive-middle trial with the supplied contact word.

The native checks validate the archived comparisons on these cases. The infinite repetition argument uses N35.

Depends on [N35](#n35).

## M51

**exchange-sector** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/73c9e521d3e53919b4eab4a3554645f551e96c08/new/integration/report-37/01-exchange.md) · Theorem 1

Closed two-write recovery model. Suppose a five-qubit message exists. In a real product chart take C=VVᵗ/16 and η the squared Frobenius norm of its part antisymmetric under partial transpose of E.

The reported necessary condition is η>0.05915 for all remaining support sizes 8 through 28, strengthened to η>0.1984 at eight. This excludes real square senders under those hypotheses. The complex case is open.

Depends on [M36](#m36).

## M52

**slot-asymmetry** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/73c9e521d3e53919b4eab4a3554645f551e96c08/new/integration/report-37/01-exchange.md) · Theorem 2

Same closed two-write problem, 26 message levels and normalized vectorized sender. Compare purities of BE and AE.

The reported absolute purity difference exceeds 27/5000. This obstructs slot symmetry at that size. It does not establish existence or a global lower bound of 27.

Depends on [M36](#m36), [M51](#m51).

## U31

**J8-charged-record** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/606f710b85bbfc604ff14ae5e1dfc0f526326c0e/new/joint-acquisition-frontier/core-concordance-v1/CORE-XC-J8-CROSS-LANE-SUPPLEMENT.md) · J8 table and tools/charged_blocks.py

Original J8 table with all eight square signs odd. Hold each indicated span pointwise, allowing only charged orthogonal actors.

Holding either quaternionic four-space gives 48 orbits. Each of the sixteen readings has three parts of size 1, 5 and 10. With unrestricted actors the last two were one orbit. The invariant probability simplex has dimension 47 when zero is included.

Depends on [U21](#u21), [U25](#u25), [C90](#c90), [U29](#u29), [U30](#u30).

## C91

**Core-XCI** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/77c252687031e2445b4957f48f45fc98ce557b77/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCI-ROBUST-EXCHANGEABILITY.md) · Theorem 1

Exchangeable N≥2 five-sign tables. One-row pair means within δ of −1/5, same-address cross means within δ of zero, each triple doubly monochromatic within δ of .01 and opposite monochromatic signs at most δ.

One mixing law on twelve cycle designs works for every k≤N at error E_k. Under consistent extension a common limiting mixture works at every fixed k.

Depends on [C90](#c90), [G02](#g02).

## U32

**orientation-stability** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/77c252687031e2445b4957f48f45fc98ce557b77/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCI-ROBUST-EXCHANGEABILITY.md) · Theorem 2

Sup norm orientation moment errors ε₁ and ε₂. Let α be total even mass.

Gram matrix 12I−2J bounds distance to the orbit-uniform mixture by min(1,3 max(5ε₁/6,25ε₂/24)). The calibrated nine-call mean is (16/375)(1−2α).

Depends on [C91](#c91).

## U33

**observable-contraction** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/77c252687031e2445b4957f48f45fc98ce557b77/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCI-ROBUST-EXCHANGEABILITY.md) · Theorem 2 and tools/exchangeability.py

Observe k independent tables conditional on a shared design from the canonical mixture. Compare two values of α.

Observable distance is the absolute parameter change times a factor zero at k=1,2 and 6/25 at k=3. It is strictly below one at every finite k and tends to one. See CONTINUATIONS.

Depends on [U32](#u32).

## N37

**missed-comparisons** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/be675d4a770edb9ae0a7ede7170687265f213ca2/new/forced-test/Proof.md) · Sections 5–7

Unrestricted alternating table on n named slots. Silent comparisons visible.

After r independent equations exactly n(n−1)/2−r further binary contacts suffice without reset. Complete sweeps may expose only n−1 independent equations.

Depends on [N35](#n35), [N36](#n36).

## R39

**witness-relay** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f0348b5bfbf36e47dc1e416454e9d1c765c6663/new/observer-composition/REPORT-54.md) · Sections 2–4

Directed turns on independent initial grades realizing all binary response patterns. Residents follow actual updates. Draw actor-to-target edges for effective turns.

A lost distinguishing bit survives on the actor. Every nonzero difference has a continuous resident witness iff the graph is acyclic. At E the sharp costs for total continuity loss, closed loss and literal reversal are 16, 24 and 32 hits.

Depends on [R35](#r35), [N35](#n35).

## R40

**relay-lemmas** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f0348b5bfbf36e47dc1e416454e9d1c765c6663/new/observer-composition/endure/formal/Relay.lean) · Relay.shared, smallest, unique_source and girth

Boolean hit update and minimal fed list assumptions.

Local preservation and minimal cycle steps elaborate. Numerical roster witnesses require the eight-grade construction.

Depends on [R39](#r39).

## C92

**Core-XCII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89c0e38732af1c217f8cca8ace9661601c207963/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCII-PASSIVE-ORBIT-PHASE-LAW.md) · Sections 1–3

n≥5. Full positive alternating-group menu, unchanged passive deterministic reader. Fair marginals, pair mean r. Feasible t=(1+(n−1)r)/n. Charge complete orbits.

Optimum between cheapest balanced or opposite-bias pair cost P with magnitude product ≤t and P+2. For nt→c>0 its ratio to the central binomial tends to min of exp(−A²/2)+exp(−B²/2) at AB=c. Limiting optimal magnitudes coincide iff c≥2.

Depends on [C91](#c91), [N37](#n37), [R39](#r39), [G02](#g02).

## U34

**passive-envelope-check** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89c0e38732af1c217f8cca8ace9661601c207963/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCII-PASSIVE-ORBIT-PHASE-LAW.md) · Replay source

Subsets and three-layer reduction for n=5 through 10, then six c values at six sizes.

118 exact tests pass and 36 numerical evaluations reproduce the published ratios. The limit rests on the analytic argument.

Depends on [C92](#c92).

## N38

**persistent-pair** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6504437991103afd503d2a667e3656cf8374315f/new/vacuum-continuum/local/THEOREM.md) · Obstruction and sharp failures

Even n≥2 mutually positive independent frame, finite reachable record with one probe, all appends and fixed shortest-spelling substitutions for every actor. No common reset within grades.

Finite coalescence gives one persistent pair, hence at least two states per grade. At minimum the unique word quotient has square bit weight plus choose(weight,2) modulo two. Grade suffices without persistence. Omitting an actor can change the square law.

Depends on [N24](#n24), [N33](#n33), [F22](#f22).

## N39

**delayed-filter** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6504437991103afd503d2a667e3656cf8374315f/new/vacuum-continuum/local/TIME.md) · Exact price of delay

Hit paths with known endpoints and T internal cuts, even n≥4. Causal binary polynomial with first positive lag d, h<d extra hits and K passes. Final spatial probes supplied.

Rank per coordinate is the sum for r=0 through h of min(K,floor((T+r)/d)). Full distinction for T>0 needs h=d−1 and K≥ceil(T/d). With longer tail and finite K that expression can fail.

Depends on [N38](#n38), [U26](#u26).

## N40

**square-filter-lemmas** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6504437991103afd503d2a667e3656cf8374315f/new/vacuum-continuum/local/Tables.lean) · Tables.squareInvariant, interchange, pivot and triangular

Supplied permutation identities and triangular coefficients.

Square transport and triangular extraction elaborate independently of a physical tape or clock.

Depends on [N38](#n38), [N39](#n39).

## A58

**sweep-selection** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6a9c19dc816e83b4ec3d6e00ea2a4ac635564243/new/field-acquisition/SWEEP.md) · Projection theorem

Binary frame F, bE=0, P=F inverse times E, B stacks b and s independent targets, D stacks sweep differences. Announce B and E beforehand.

Online maximum terminal projected rank equals min(s,rank([B,D] stacked times P)). For a covered a-dimensional pool of initial rank h the order of choosing s rows changes the price by min(s,h,a−s,a−h).

Depends on [N28](#n28), [N29](#n29).

## A59

**opening-sharing** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6a9c19dc816e83b4ec3d6e00ea2a4ac635564243/new/field-acquisition/SHARED.md) · Sections 1–4

Width 2k+1, compulsory narrow cost and disclosure lead at most D slots.

Lower count 3k+max(2,ceil(k/(D+1))). Unrestricted leading coefficient unresolved. At rank 201 the proposed opening uses 1238 observations with turn prices 2478 and 2678.

Depends on [A58](#a58).

## A60

**sweep-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6a9c19dc816e83b4ec3d6e00ea2a4ac635564243/new/field-acquisition/Shared.lean) · Shared.sweepStep, blindPrice, latePrice and price

Rank and capacity hypotheses of the arithmetic lemmas.

The discrete step and timing arithmetic elaborate. These checks do not supply the affine move oracle.

Depends on [A58](#a58), [A59](#a59).

## M53

**real-nine** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/66cdee7422ce6d9fbbed0d211fa31bb290eb0f5b/new/integration/report-37/01-exchange.md) · Theorem 1

Closed two-write experiment, common real product chart and five-qubit feasibility.

Antisymmetric exchange weight exceeds .1984 at rank eight, .1422 at nine and .05915 for every surviving rank. This excludes locally real rank nine by its 1/9 upper bound.

Depends on [M51](#m51), [M52](#m52).

## M54

**spectral-alternative** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e74c17c086424e384ce4b621e84f9b5cf4f2278f/new/integration/report-37/03-spectrum.md) · Theorem 3 and determinant

Two-copy bond G on 16 by 16 by 32 with penalty 38. Average all pairs on k copies and retain sectors with at most 28 rows.

Five qubits suffice iff all k≥2 have least energy below −5/k. The determinant trial passes through 1120768 copies. Those tests cannot decide the unrestricted case.

Depends on [M53](#m53).

## M55

**fifth-copy-obstruction** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/66cdee7422ce6d9fbbed0d211fa31bb290eb0f5b/new/integration/report-37/04-fifth.md) · Theorem 4

Two particular archived rectangular moment tables and the stated five-network square.

Neither 26 by 20 nor 28 by 24 table has a positive degree-ten extension. The 32 by 8 control passes disconnected tests and a 459-row check with 9334 parameters still undetermined.

Depends on [M36](#m36), [M53](#m53).

## M56

**relative-orientation** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/66cdee7422ce6d9fbbed0d211fa31bb290eb0f5b/new/integration/report-37/05-force.md) · Theorem 5

Ordered local choices supplied during joint repair, labeled factors retained up to simultaneous slot swap. h factors have unequal local choices.

There are 2^(h−1) orientations for h positive, recovered by h−1 comparisons to a pivot. At zero no comparison is needed. Independent erasure can lose the relative bit.

Depends on [M55](#m55), [F22](#f22).

## M57

**spectral-integers** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e74c17c086424e384ce4b621e84f9b5cf4f2278f/new/integration/report-37/Core.lean) · Integration37.tokens, noRealNine and gram0–1

ForceDictionary and the exact integer inequalities and candidate vectors in Core.

32-token count, incompatible rank-nine bounds and negative quadratic values elaborate. Matrix construction and spectral reduction are separate steps.

Depends on [M53](#m53), [M54](#m54), [M55](#m55), [M56](#m56).

## M58

**phase-cluster** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4d91ca9a9d8f5f3d8fb1699b3f0f5f942cbca43a/new/open-exploration-20261228/finster/exterior33/collision/README.md) · Sections 4, 6 and 7

Trace-four exterior minimization under the stated optimizer decomposition. Retain active bank and allocate exterior samples separately.

A resonant four-site test can fail after three positive minors. Quartic cluster control and the small-mass tail estimate yield optimized error little-o of N^(−5/4), without a uniform crossover.

Depends on [M49](#m49).

## M59

**interleaved-probe** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b9fa4afc0999066558276fc9f8f49789a15b70f4/new/open-exploration-20261228/finster/exterior33/active/README.md) · Angular test (1)

Clifford population with conditional spherical three-design at each component, squared radius in [2,5/2]. Probe half-splitting mean t with t²≥.98.

Mixed mean cost at least .941. Weaker .9409 estimate uses component moment errors at most 10^(−10).

Depends on [M47](#m47), [M49](#m49).

## M60

**displaced-cost** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b9fa4afc0999066558276fc9f8f49789a15b70f4/new/open-exploration-20261228/finster/exterior33/translate/README.md) · Results and upper trials

Free bank with radius defect at most 10^(−512), one marked unit at specified radial displacement h. Normalize optimized price by h².

Lower single-shape, lower law and upper law limits are 374/75, 922/1125 and 32432/91875 respectively.

Depends on [M58](#m58), [M59](#m59).

## J16

**overlap-recovery** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2090d5b058641a41251f651edb1fea259a3269c9/new/nonabelian-fusion/Recover.lean) · Recover.limit, reproduce and identifies

Complex Hilbert space, countable overlap rows, bounded linear evaluation. For identification require every valid vector proportional to the supplied solution.

Finite approximations converge after evaluation. Projection fixes valid vectors. Under rigidity the result is precisely the span of the evaluated solution.

Depends on [J14](#j14).

## J17

**seam-rigidity** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2090d5b058641a41251f651edb1fea259a3269c9/new/nonabelian-fusion/Seams.lean) · Seams.rigidity and period

Faithful seam model with degree and propagation data. Linear specialization injective on valid solutions. Supply a solution with nonzero evaluation.

One evaluation injects the model into a line. Specialization transfers rigidity and identifies the period image.

Depends on [J16](#j16), [V86](#v86).

## J18

**bpz-cancellation** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a312b1b0ba9bf0938c5ccf954bca7d188080e04/new/nonabelian-fusion/Symbols.lean) · Symbols.cancel and straighten

Distinct complex poles, regular evaluation point, square-zero generators and vanishing weighted simple residues in the stated algebra.

The rational sum of generators divided by displacements squares to zero. Straightening uses its separate square-zero polynomial hypothesis.

Depends on [J14](#j14).

## J19

**connected-determinant** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a312b1b0ba9bf0938c5ccf954bca7d188080e04/new/nonabelian-fusion/Interaction.lean) · Interaction.chainDet and connected

Rational tube parameter t and legal chain starting false in the given two-state transfer model.

The cap, tube and chain composite has determinant −t/10 times the product of local factors.

Depends on [J18](#j18).

## Q10

**future-disclosure** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f3310ec90ac1e721875782e3674243e1604b6ca4/new/quaternionic-descent/OUTSIDE.md) · Class criterion and covering

39-press history, perfect late question service with prior entanglement. Disclosure can depend on question, sender has free local computation.

For 1, 2, 3, 4–7 and at least 8 forward qubits minimum advance alphabets are 90, 18, 10, 2 and 1 respectively. At four qubits a binary disclosure must reveal the bank up to relabeling.

Depends on [Q08](#q08).

## Q11

**active-threshold** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f3310ec90ac1e721875782e3674243e1604b6ca4/new/quaternionic-descent/THRESHOLD.md) · Sections 2–4

Closed stationary active system, specified perfect extended menus and dimension k<512.

Reachable active dimension is 256 with both prescribed channels in a common basis. A fully used extra qubit at 512 defeats identification of the whole active space.

Depends on [Q07](#q07), [Q09](#q09).

## Q12

**overlap-cut** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f3310ec90ac1e721875782e3674243e1604b6ca4/new/quaternionic-descent/CLOSURE-CUT.md) · Sections 2–6

Two independent launches and trusted binary symmetry comparison on complete outputs with exact listed probabilities. Longest word at most 185 presses.

The overlap graph forces closure and common-basis action on the reachable span up to passive multiplicities. Classical replies alone lack this comparison.

Depends on [Q11](#q11).

## Q13

**causal-future** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f3310ec90ac1e721875782e3674243e1604b6ca4/new/quaternionic-descent/CAUSAL-FRONT.md) · Sections 1–4

Independent interventions on stated causal DAG with perfect herald and all 270 late questions. Charge classical alphabet L and quantum dimension k crossing the derived cut. Prior entanglement allowed.

The future boundary requires Lk²≥65536. A direct path to the final receiver can leave only the herald bit at the question site, so the bound cannot be localized to that site.

Depends on [Q08](#q08), [Q10](#q10).

## Q14

**offline-frame** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1c15dce9b0374d6efb6c736875bc79f2a8bdae83/new/protected-realization/link/Link.lean) · Link.frame, alice_message, bob_message, impossible and resources

Binary flags of the two-link compilation. Rectangle obstruction assumes variation in every row and column and its stated factorization implication.

Frame and message identities elaborate and the rectangle conditions contradict one another. Resource products count a proposed 2048-shot trial. No device results follow.

Depends on [Q09](#q09).

## T05

**fast-reflection** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/374d0fc1206efbf6734196a3e500793e3a9735c7/new/track-t/passive/FOLD.md) · Theorem and Section 5

Passive fast restriction at two for n=2^a≥4, m=n/2, f=n(n−1), consecutive n-block window on zero-sum output lattice.

Smith valuations have f−m zeros, m−1 copies of a+1 and one at least a+2 or infinite. This gives rank at least f−1 on the restriction.

Depends on [T02](#t02).

## T06

**reflection-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/40689f4e18bb760e0760ab97d60e3eb47841fba1/new/track-t/passive/Fold.lean) · Fold.recover, minorCost and exteriorImpulse

Triangular residual agreement and specified exterior stencil.

Triangular recovery, accumulated power of two and second impulse value one elaborate. Reflection comparison remains separate.

Depends on [T05](#t05).

## T07

**dyadic-window** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/40689f4e18bb760e0760ab97d60e3eb47841fba1/new/track-t/passive/WINDOW.md) · Rational theorem

Same dyadic n, unaltered g=0 host and stencil theorem from MIRROR. Include a slow exterior direction, any positive starting order.

All n consecutive positive blocks have full rational rank n(n−1). A square restriction at the target window has determinant valuation (a+1)(n/2−1)+6. This leaves the fast-only final valuation open.

Depends on [T05](#t05), [T06](#t06).

## N41

**mobile-triple** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b216b031b98ce380cca98a394486dd1f370095d2/new/multiscale-learning/10/THEOREM.md) · Theorem 1

Three live grades under fixed alternating binary turn rule without external actors. Follow the same positions.

Every fixed word has orbit length at most 16. For the cyclic three-turn lap starting at comparisons 101 the grade period is 16 iff outer grades differ, otherwise eight. Comparisons have period four.

Depends on [N35](#n35), [R39](#r39).

## N42

**feedback-windows** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b216b031b98ce380cca98a394486dd1f370095d2/new/multiscale-learning/10/Feedback.lean) · Feedback, different, port, advance, six and five

Archived sixteen states with rotor, fly and scalar readout at index one.

Rotor and fly act by shifts eleven and one. Length six windows distinguish the states while length five windows collide.

Depends on [N41](#n41).

## N43

**finite-suffix** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/102bccdb3c097ea2facd860c191ad72b3ffb595b/new/vacuum-continuum/local/FINITE.md) · Theorem

Replace persistence by more than 2^n record classes after one Euler suffix of the directed grade cube.

Translation visits every directed arc. At minimum every append permutes states and reachability then forces the substitutions to permute them too. The same signed quotient costs 2^(n+1).

Depends on [N38](#n38).

## N44

**return-readings** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/102bccdb3c097ea2facd860c191ad72b3ffb595b/new/vacuum-continuum/local/READINGS.md) · Converse by legal trajectories

Even m-hit returns on even n≥8 path to alternating subset. Exactly m−1 independent time rows with fixed scalar comparison menus.

The exact minimum is (m−1)ceil(log₂(n−1)) answers, hence 51 at J8 for 18 hits. This excludes adaptive or redundant time rows.

Depends on [N39](#n39).

## U35

**sharp-noise** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cdd91c90e2280699604af32ae83d732ce87c8e86/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCI-SHARP-NOISE-EXPONENT.md) · Two-row statistic and replay

0<t≤1/10. Draw one fair sign σ then conditional independent edges with probabilities .1+σt h_e and signs from the stated tilted design.

The original diagnostic error is t² yet distance from every exact design mixture is at least t/3 by a bounded centered two-row statistic. This fixes the worst exponent at 1/2 for extendible sources, k≥2.

Depends on [C91](#c91), [U32](#u32).

## C93

**Core-XCIII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cdd91c90e2280699604af32ae83d732ce87c8e86/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCIII-INVISIBLE-CHARGE-COMPILER.md) · Theorems A and B

Finite nondegenerate binary symplectic space with quadratic refinement and coisotropic panel K. W is its orthogonal complement. Permit global charged turns and test only endpoints.

Invisible isometries have symmetric S with diagonal Sλ where λ records basis charges. For cold W and positive rank r, shortest length is r+2 when 2r<n, r+4 when 2r=n≥8. At n=4 maximal rank two is unreachable.

Depends on [N38](#n38), [G02](#g02), [U31](#u31).

## U36

**invisible-acquisition** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cdd91c90e2280699604af32ae83d732ce87c8e86/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCIII-INVISIBLE-CHARGE-COMPILER.md) · Sections 4 and 5

Repeatable same transformation and calibrated dual probes on a cold d-dimensional carrier. J8 basis 150,186,222,165.

The d(d−1)/2 independent entries need exactly that many answers. Replay finds 64 J8 maps, verifies the eight-turn rank-four target and checks 167040 grade replays across the companion cases.

Depends on [C93](#c93).

## Q15

**sequential-square** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c8362b56de081233adec6e8db6f58e814fe54932/new/quaternionic-descent/SequenceCut.lean) · SequenceCut.noTable, missing and extend

Nine rephased binary entries with even rows, first two columns even and last column odd.

No assignment satisfies all six parities. The extension lemmas require the source support hypotheses. This is a logical obstruction, without an experimental claim.

Depends on [Q12](#q12).

## Y01

**native-token-concordance** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md) · Section 4 and Foundation review, Dictionary and execution

Pinned Markdown table and Lean token map, compared to the Rust Fundamental dict receipt with the documented replacement interfaces.

All 32 token spellings and positions agree. The positive cost annotations label change, branch and compose. This checks the token inventory and declared cost unit.

Depends on [N32](#n32), [V01](#v01).

## Y02

**force-codes-in-order** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs) · to_u64_vec, eval_judgment_inner and Foundation review, Force and joint records

The ordered eight-case Foundation coverage bank. The first observed tuple is (1,1). Use the requested code with this case order.

The tuple (1,1) is assigned code zero. Label nine is infeasible. A determination request on that label fails, while requesting infeasibility succeeds. On a populated mixed fibre the least false and true rows are zero and two.

Depends on [F15](#f15), [F16](#f16), [N04](#n04), [Y01](#y01).

## Y03

**repair-alphabet-versus-new-code** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1475e4a11c57b94db32cf903e258cd79c440ddac/algorithm-20261223/ALGORITHM.md) · Section 1.4 and Foundation review, Frozen repair

Finite attained record-answer pairs. The original record, fixed-width supplementary labels and the alternative joint encoding are priced separately.

Supplement size is the maximum number of distinct targets in one fibre, while joint-code size is the number of attained record-answer pairs. For fibre sizes three and one frozen widths sum to three and a joint code uses two. A restricted probe menu must cover each collided pair.

Depends on [F24](#f24), [F22](#f22), [Y02](#y02).

## Y04

**eager-branch** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs) · eval_call and Foundation review, Branch arguments

Installed interpreter, selector zero, well-typed scalar branch with a read of index one from a one-element list in the unselected arm.

Argument evaluation still attempts the read and fails out of bounds. The pure Boolean branch theorem presupposes total input values.

Depends on [N32](#n32), [Y01](#y01).

## Y05

**degenerate-junction-test** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs) · IntTL.witness_junction and Foundation review, Junction witness

Coordinates A=(1,0), B=(0,1), C=(1,1), D=(1,2). The first two lines are A to B and B to A. Test the disjoint line C to D.

Reversed input lines have identical traceless matrices. The commutator is zero and the interpreter sets the junction flag. Replacing the second input by B to C yields square 64 and clears the flag.

Depends on [N32](#n32), [Y01](#y01).

## Y06

**composition-coordinate-alias** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs) · eval_compose_judgment, ComposeRight, and Foundation review, Composition as an action

A to B and B to D with A=(1,0), B=(0,1), D=(2,0), and A,D distinct IDs.

Direct compose classifies the result as a Borel collapse. A curried compose transform on the same source inside reuse reports a missing enabled successor. The direct check uses endpoint brackets and IDs. The curried action checks IDs.

Depends on [N04](#n04), [V01](#v01), [Y05](#y05).

## Y07

**finite-prefix-judgments** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs) · Decide and PerpInf branches of eval_judgment_inner, and Foundation review, Finite test extent

The pinned parity machine, explicit supplied samples and the six-argument list-and-cutoff form of perp_inf.

Appending one mislabelled sample changes the decide verdict. One listed pair with cutoff one has an empty tested tail and passes. Adding a disagreeing pair at index one fails. These receipts check the supplied finite lists.

Depends on [K01](#k01), [N32](#n32), [Y01](#y01).

## Y08

**phase-bit-continuation-repair** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs) · Enact sign and multiply operations, Foundation review, Signed continuation

Four word cases X,iX,-X,-iX. Observe the high bit of the phase modulo four. Admit right multiplication by iI.

The current and successor sign columns are 0011 and 0110. Rows zero and one collide before the step. One additional bit determines all four states and makes the quotient reversible under the specified continuation.

Depends on [F22](#f22), [N09](#n09), [N12](#n12), [Y02](#y02).

## Y09

**anonymous-finite-alphabet-count** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/sources/worktree/Obelisk-Reverse-Entropy/minimum-recovery/entropy/Counting.md) · What is kept and The operational choice, Foundation review, Anonymous classes change the finite maximum

Labelled positions with a prescribed multiset of positive class sizes. Discard class names and allow arbitrary exact fixed-length binary coding.

The count is N! divided by all size factorials and by the factorial of the multiplicity of each size. At even N greater than two the largest binary count occurs one step from balance. For ten positions balance costs seven bits and the adjacent cut costs eight.

Depends on [O01](#o01), [G02](#g02).

## Y10

**sharp-bias-entropy-upper** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md) · Chronology G00570 and Foundation review, Exact entropy interval at fixed signed moments

A binary sign with declared observation weights and fibre biases m. Fix d=E[m] and c=E[m²]. Allow arbitrary finite mixtures, with d²≤c≤1.

H(Y given R) is at most h2((1+sqrt(c))/2). Constant absolute fibre bias attains it, using the two signs of sqrt(c) with weights giving d. The upper bound is strict for varying absolute bias at interior moments.

Depends on [F09](#f09), [F10](#f10), [G01](#g01).

## Y11

**sharp-bias-entropy-lower** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md) · Chronology G00568–G00570 and Foundation review, Exact entropy interval at fixed signed moments

Same declared finite bias mixtures as Y10. Put u=abs(d) and g(x)=h2((1+x)/2).

The minimum is 1−c when u≤c, attained on biases −1,0,1. When c<u, set a=(u−c)/(1−u). The minimum is (1−u)g(a)/(1−a), attained on a and 1 after orienting the mean positively. Equal U and V leave this entropy interval open.

Depends on [Y10](#y10), [F09](#f09), [G01](#g01).

## Y12

**score-covariance-orthogonality** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/sources/worktree/entropy-29199/Result.md) · Orthogonal repair and Foundation review, Channel scores require a declared law

Channel T has full column rank, D=diag(Tπ)>0, H=diag(1/π), and the target is a given linear projection K.

The D-weighted least-covariance lift is A=K(TᵀD⁻¹T)⁻¹TᵀD⁻¹. Any alternative A+E with ET=0 increases the covariance by EDEᵀ. With independent trials, scores W+Z unbiased for the same latent pair have excess variance sum Dii Djj Zij².

Depends on [F09](#f09), [O01](#o01), [Y10](#y10).

## Y13

**posterior-rule-reversal** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/sources/worktree/entropy-29199/Result.md) · Actual conditional probabilities and Orthogonal repair

The archived stationary posterior and original 19306 pairing inequalities under the stated supplied law.

The posterior objective has 9287 strict agreements, 1451 ties and 8568 reversals. The posterior and its partner responses induce 26 classes. Replacing the old 18-class code still takes five bits, while freezing it leaves a nine-answer fibre needing four appended bits.

Depends on [Y03](#y03), [Y12](#y12).

## Y14

**signed-window-verdict** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-theory/theory/proofs/lean/Obelisk/StateLaw.lean) · WindowData.exactly_one, L3_eq_zero_iff and L3_pos_iff, replayed with scoped imports in Lean 4.36.0

Historical well-formed window cut at changes of operativity, with an externally supplied positive L2 for a numeric reading, two gap endpoints and a strictly increasing normalization fixing zero.

The four outcome categories are disjoint and exhaustive. The proof body elaborates unchanged with four scoped imports in Lean 4.36.0. Given both endpoints, normalized L3 is positive iff the earlier gap exceeds the later gap. Equality means zero net change and leaves interior motion undetermined.

Depends on [C13](#c13), [V01](#v01).

## Y15

**fixed-state-generator-extremes** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-v3/canon/measurement.md) · Sections 3.3 to 3.5 and Foundation review, Generator extremes at fixed state

Adopted v3 dynamism with fixed normalized density ρ, fixed positive excitation fraction and fixed spatial connectivity; allow any Hermitian generator on a finite complex n-dimensional carrier.

The attainable minimum is zero for a commuting choice. The maximum is L2 κ (exp(−Sρ)−1/n). A nondegenerate generator in the Fourier basis of an eigenbasis of ρ gives uniform pinching. Availability of that generator is a separate physical input.

Depends on [Y14](#y14), [C13](#c13).

## Y16

**covariance-gap-countermodel** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-v3/canon/measurement.md) · Section 3.4 and Foundation review, Covariance collision

The v3 spatial term uses the weighted continuum Poincaré gap. Compare normalized uniform or two separated interval densities in one coordinate, multiplied by uniform laws in two more coordinates.

The two spatial covariances both equal diag(1,1/3,1/3), with gaps π²/12 and zero. Common dilation and translation preserve each λmax μ1. Consequently the same supplied quantum factors and spatial covariance can yield different dynamism.

Depends on [C13](#c13), [Y15](#y15).

## Y17

**matched-cylinder-native-tickets** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-research-20261220/sources/worktree/entropy-29199/Result.md) · Checks and Foundation review, Replaying the archived encoders

Fourteen explicit archived programs from the matched-cylinder study, pinned to the historical commit. Interpret supplied inputs as five-bit codes or nine-bit rank and ticket labels.

Renewed attains 26 classes in 32 rows. Pair26 attains 351 symmetric ranks on 676 ordered pairs. The twelve Admit banks return exactly ticket ≤ rank over all 123201 pairs of indices. This checks deterministic encoders on the provided tables.

Depends on [Y03](#y03), [Y12](#y12), [Y13](#y13).

## X10

**paid-eight-turn-witness** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/003d00da632fb97a29bce51f1ad3f3215e362dcb/new/discovery-exact/FIRST.md) · Signed replay and rational balances

Same stable uniform signed bank and original actors as A50. Joint cap 24 warm and 25 initial with charged handoff.

The initial improved tree attains 2.891391736715982 mean turns with up to eight warm turns. Superseded as an upper bound by X11.

Depends on [A50](#a50), [A57](#a57).

## X11

**exact-joint-warm-optimum** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/158fa6644fc89e29a94b202bac80718c5fe8d516/new/discovery-exact/THEOREM.md) · Proof steps 1–6

The fixed 4320-state signed bank, original actors, exact identity, fresh uniform draws, joint 24-operation warm cap and charged handoff.

The reported exact minimum is 2.8913224024236546 mean turns. Independently replayed trees attain it. The lower bound uses character balancing, a forced covering prefix, residual-set cases and exact Bellman minimization.

Depends on [A50](#a50), [A57](#a57), [X10](#x10).

## X12

**joint-budget-lean** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/158fa6644fc89e29a94b202bac80718c5fe8d516/new/discovery-exact/evidence/Budget.lean) · Stream.closed, Budget.exactRows, Budget.wrongRows and Certificate.telescoping

Pinned 89 warm templates and cold tree, finite support masks, rational price equations and the strict price interval.

Lean 4.15.0 checks bounded closure, price rows, wrong-row controls and telescope. Finite native_decide checks use the recorded Lean.ofReduceBool axiom. The lower Bellman minimization is a separate certificate.

Depends on [X11](#x11).

## X13

**transparent-stationary-price** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/69d5ef4b3baab5a69c09db53c0d4997446b4f5f7/new/discovery-exact/GLOBAL.md) · Handoffs and exact recurrent balance

Supplied guaranteed exit matrix, actual controller rows, stationary fractions and local twelve-read surpluses at 759 and 2062.

The guaranteed exit graph has a closed irreducible class of 88 starts, excluding transient 387. Every start reaches both distinguished states in at most three edges. Exact rational balance and costs yield the witness mean of 11.500031588208754 reads.

Depends on [X11](#x11), [X12](#x12).

## X14

**optimal-peak-and-read-price** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/69d5ef4b3baab5a69c09db53c0d4997446b4f5f7/new/discovery-exact/GLOBAL.md) · Tight decisions, expected occupation and consequences

Same paid problem as X11. Optimize worst warm turns or limiting mean readings among movement-optimal policies, with the exact equality searches.

Positive recurrent mass at 759 forces an eight-turn input. The redundant misses at 759 and 2062 give a sharp minimum limiting mean of 11.500031588208754 reads. Flow balance covers history-dependent decisions and nontight choices of vanishing frequency.

Depends on [X11](#x11), [X13](#x13).

## X15

**price-tight-third-stop** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/69d5ef4b3baab5a69c09db53c0d4997446b4f5f7/new/discovery-exact/RIGIDITY.md) · Exhaustive paid residuals and redundant misses

Starts 759 and 2062 and the exact relative prices. Retain all minimizing options of the third-stop split.

Tight options leave 60 survivors after eight misses. These starts force eight and seven turns respectively on some input. Twelve additional misses in support units are forced at each. Feasibility alone forces at least 48 survivors.

Depends on [X11](#x11).

## X16

**anonymous-source-frontier** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0b67846bc34a1852164f8758b5d4b566852f5c8c/new/no-selector/README.md) · Exact finite reduction and measured frontier

Eight unmarked cube ports, invariant acyclic productions, a cap on explanation menus, full and positive carriers and ordered and unordered parents.

At budget one the four minimum counts are 55,103,16,64. At four through seven 255 is the only mandatory full-carrier source and the full minimum is nine. Mandatory status disappears at eight while 255 remains in all four minimum sets.

Depends on [F15](#f15).

## X17

**even-edge-invisibility** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0b67846bc34a1852164f8758b5d4b566852f5c8c/new/no-selector/TURN.md) · Two-element group and translation counterexample

Nondegenerate alternating binary space with a connected port basis. Record all positive two-port edge comparisons and preserve comparison on every pair of cases.

Edge sums span the even hyperplane. For c spanning its annihilator, comparison-preserving invisible maps are identity and the turn by c. Translation by c does not preserve comparison. Exactly odd cases move under the turn.

Depends on [C89](#c89), [X16](#x16).

## X18

**invisible-charge-barrier** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0b67846bc34a1852164f8758b5d4b566852f5c8c/new/no-selector/TURN.md) · Charge barrier and cost of explaining c

Odd axis squares and the eight-port cube for the charge test. For the menu bound use all nonzero grades on a cube of odd dimension d at least three.

On the eight-port cube c=255 is cold, so its turn changes charge on 128 odd cases. No word of charged turns realizes the update on these cases. A nonempty invariant explanation menu for c needs at least 2^d pairs and the port-complement menu attains it.

Depends on [C90](#c90), [X17](#x17).

## X19

**route-agreement-dichotomy** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a676066c8aa06af9dccf81b04f7144e2a5b88535/new/no-selector/COLLAPSE.md) · Local noncreation, all routes and loop rank

Connected positive-production-closed family in its separated span. Require self-silence and no new distinctions on hot edges, or equality under all prospective one-turn descriptions.

Only zero and identity satisfy the tests. In rank r, a tree propagates the reference value and the remaining loop constraints have rank r−1. Both global activity values remain consistent.

Depends on [N35](#n35), [X16](#x16).

## X20

**route-agreement-lean** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7217717e78e2c201d30c2a6637a3e17e9f58814c/new/no-selector/Collapse.lean) · Obelisk.rigid, turnCover, collapse, routeRigid and invisible

The supplied comparison-coordinate hypotheses for a connected family and the two hot-edge alternatives.

The unchanged source checks the algebraic dichotomy under Lean 4.36.0. Independent enumeration gives seven independent loop rows on the 120-grade and 255-grade cubes.

Depends on [X19](#x19).

## X21

**anonymous-history-infinite** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8ca684939e7cb93f294ad26bdae9a3c59cdfa4b2/new/no-selector/INFINITE.md) · Random law, finite named evidence and unbounded menus

Countably infinite connected positive-production-closed family. For the marking result take a full separated alternating space fixing finite named W of dimension k pointwise.

An unmarked invariant countably additive law of almost surely finite menus gives empty menus. With marks, invariant deterministic acyclic graphs need at least max(1,k) source orbits and attain it. Allowing infinite random menus admits an acyclic source-free law by independent continuous ranks.

Depends on [X16](#x16), [X19](#x19).

## X22

**anonymous-last-source** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8ca684939e7cb93f294ad26bdae9a3c59cdfa4b2/new/no-selector/LAST.md) · One extra source and certified layerings

On the original anonymous cube all 255 nonzero grades are available. The cap is at least eight, with either parent role convention.

Every nine-source graph includes 255 as a source. Ten sources suffice with 255 last, by adding both colour classes to the port orbit. A cap below eight prevents explaining 255 anonymously.

Depends on [X16](#x16), [X18](#x18).

## X23

**one-plane-source-obstruction** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8ca684939e7cb93f294ad26bdae9a3c59cdfa4b2/new/no-selector/PLANE.md) · Finite plane obstruction and attainment

Finite separated orthogonal sum of fixed W of dimension k at least two and nondegenerate unnamed U.

Minimum source orbits are k if dimension U is at least four and k+1 if it is two. A refinement fitted to k independent proposed orbit projections gives the plane obstruction.

Depends on [X21](#x21), [X18](#x18).

## X24

**endogenous-frame-bit** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9041a81f20d89cc7b28aecb93b4121dd91870925/new/correspondences/30/Acquisition.md) · One-pass acquisition and sharp costs

Three genuine coframed profiles in arbitrary order, calibrated probe 13, comparator 51 and stable access to every resident turn.

Two comparisons of the return give e AND h, the literal. Retaining e alone gives the 84 repaired incidences via the unchanged role decoder. The literal needs two fixed comparisons of one returned probe, three adaptive sum queries or four adaptive slot queries in their respective menus.

Depends on [J12](#j12), [J13](#j13), [F15](#f15), [F22](#f22).

## X25

**frame-kernel-rows** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9041a81f20d89cc7b28aecb93b4121dd91870925/new/correspondences/30/Echo.lean) · Echo.obstruction, Echo.lift and Echo.checked

Trusted 28-frame enumeration and source and target maps in the pinned proof.

Lean 4.36.0 checks the literal outputs and two axiom-free observation and adaptive trace lemmas. The finite rows use propext. Independent search covers lower bounds for the separate view menus.

Depends on [X24](#x24).

## X26

**reference-bank-reconstruction** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/92efb2c0e61d076337a7ecc45a65de3086e274ce/new/correspondences/30/Rigidity.md) · Complete invariant, rigidity theorem and resources

Ordered invertible binary X with resident profiles (Xe_i,X^{-T}e_i). Each slot has a fixed linear signature with kernel K. Profile observations use only comparison.

Ordered signatures determine all adaptive comparison traces. They determine the entire frame exactly when K has no mixed nonzero incident primal-dual pair. The least reference rank is n. Full identification needs n²−1 binary queries in the declared coordinate comparison model.

Depends on [F15](#f15), [F22](#f22), [X24](#x24).

## X27

**addressed-receiver-bank** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/92efb2c0e61d076337a7ecc45a65de3086e274ce/new/correspondences/30/Rigidity.md) · Application to 29 and finite bank search

Trusted dimension-three frames with separate slot access and fixed probes 16,40,13.

All 168 ordered frames have distinct signatures. Among 2825 subspaces, ten rank-two banks suffice for the literal and none in rank one. Forty-four rank-three banks give the repaired responses and literal. The native implementation uses nine comparisons, 136 changes and 458 XOR gates.

Depends on [X24](#x24), [X26](#x26).

## X28

**anonymous-sweep-stabilizer** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/92efb2c0e61d076337a7ecc45a65de3086e274ce/new/correspondences/30/Rigidity.md) · Anonymous turn sweep and exact address threshold

Binary frame X, access to the common resident sweep and optionally full profile access at selected slots.

The anonymous sweep is determined exactly by XXᵗ, with ambiguity from right binary orthogonal changes. Four unopened slots admit a nonpermutation involution and at most three leave only permutations. Exact unordered identification requires max(0,n−3) openings.

Depends on [X26](#x26), [C90](#c90).

## X29

**frame-body-countermodel** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/92efb2c0e61d076337a7ecc45a65de3086e274ce/new/correspondences/30/Acquisition.md) · Return and identity

Equal-sized spare with hidden swaps before accessible cuts. Profile and address return, and trusted reversible operations for the coherent formulation.

Intended-body and spare-body executions produce identical maps even with an external reference and adaptive future observations. Reporting a perfect varying bit removes the input coherences across its fibres on tracing the record. Profile return alone cannot certify body identity.

Depends on [U22](#u22), [X24](#x24), [X26](#x26).

## N45

**present-actor** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5754fdbb4d6f033745457ede049ea5777a732ecd/new/present-actor/Present.lean) · Present.possible, fibre, uniqueOld and exchange

Binary alternating grade bank. Observe y immediately after a turn. Assume positivity only for the fibre statement.

Under positivity the possible actors a are precisely those positive with y. Each gives the unique old receiver y+a. Without positivity every actor is possible. The final grade cannot certify the encounter.

Depends on [R39](#r39), [N37](#n37).

## N46

**present-roster** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/48be152bdb6568fd1c9a6dc0d0a52f2ec7739b0e/new/present-actor/Proof.md) · Common preparation and inverse examples

Supplied prepared roster, ordered last address and two positive answers. Earlier preparatory address withheld.

Four inputs can agree on the present grade and every other final grade except the actor. Granting the earlier address changes the inverse problem.

Depends on [N45](#n45), [N35](#n35).

## R41

**field-vs-firing** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0159345401ebff0a003e08848700546738ea4e1a/new/last-global-bit/README.md) · Earlier last bit and final obstruction

All cube profiles, comparison faithfulness, anonymous port relabeling. No required launch or calendar.

Faithfulness rules out a zero field while the empty word still admits no launch. A unique invariant nonzero individual actor would be 255 but neither invariant candidate recipient is hot to it.

Depends on [X17](#x17), [X19](#x19), [N45](#n45).

## R42

**anonymous-layer** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/393bf81e82a358998af7e651deeead3ffba3bb99/new/last-global-bit/LAYERS.md) · Direct result from archived interpreter

Invariant sets of distinct mutually silent actors under all 48 cube symmetries. Compare their simultaneous maps on every profile.

Of 32 silent unions eight produce the exceptional turn. The unique smallest replacement omitting 255 uses 60,90,102,153,165,195. Map equality leaves the actual execution unresolved.

Depends on [R41](#r41), [C93](#c93).

## Q16

**sequential-support** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/534f7f8eae78606a70825310309d57e5ecb067c5/new/quaternionic-descent/SEQUENCE-CUT.md) · Sections 1–5

Stationary buttons and meter, independent presentations, faithful launch on reachable span R. Each nonselective question sends the identity on R to a positive definite operator. Exact repeat and transport tests.

Two logical factors of dimension 16 and their projected meter action follow. A single missing output direction can invalidate the full-space conclusion. A classical replica reproduces the histories without the support guarantee.

Depends on [Q12](#q12), [Q15](#q15).

## M61

**coherent-threshold** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1e99cee28354a94e7f2956d8c2bffe47bd29d0c8/new/master-unification/stability/sharp/README.md) · Three exact balance regimes

Dimension 16, complete memory ≤16, clean score h>15/16, uniform fresh labels, tag root fidelity at least f, conditional identity defect ≤ε. Set b=(7+ε+2(1−ε)√(h(1−h)))/8.

Uniform forgetting is forced for ε<1/5 iff f>b, and for 1/5≤ε<1/4 iff f>max(b,√(2/3+ε)). At ε≥1/4 it is never forced. Equality permits a persistent bit.

Depends on [M18](#m18).

## M62

**balance-calibration** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1e99cee28354a94e7f2956d8c2bffe47bd29d0c8/new/master-unification/stability/BALANCE.md) · Sharp panel result

Access to tracial input and intercepted conditional outputs after processing, four independent commuting signed comparisons per fresh 16-level specimen.

Detecting every single-copy bias needs 17 panels with at least 15 using a skew direction. This calibration access is an additional grant.

Depends on [M61](#m61).

## M63

**sector-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1e99cee28354a94e7f2956d8c2bffe47bd29d0c8/new/master-unification/stability/sharp/Sector.lean) · Sector.grow, stay, reserve, saturated and split

Integer dimension and rank hypotheses in the sector lemmas.

Sector growth and saturation arithmetic elaborates. The extraction of rank hypotheses from quantum channels remains an analytic step.

Depends on [M61](#m61).

## M64

**response-test** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/90f9117964af45f34d38ad05a011d3401d8ea44a/new/open-exploration-20261228/finster/exterior33/response/README.md) · Finite rule and sharp controls

Compact trace-four units with at most two strict eigenvalues per sign and the normalized product kernel of Report 223. Consider both classes of response tables.

Failure of the full sign or equality conjecture forces candidates at every finite level. False candidates persist through order twenty. No successful exclusion level is supplied.

Depends on [M49](#m49), [M58](#m58).

## M65

**support-filter** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/90f9117964af45f34d38ad05a011d3401d8ea44a/new/open-exploration-20261228/finster/exterior33/response/Filter.lean) · Response33.replace_weight, average, reweight, rank_floor and diagonal

The stated weighted finite support hypotheses.

The replacement and averaging identities, rank floor and diagonal estimate elaborate. Finite exclusion is still required.

Depends on [M64](#m64).

## M66

**delayed-singleton** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7f1aa5931df3f917625a803a6f520ce7ad0d911/new/paper-frontier/25/Memory.md) · Experiment and value

Zero-sum unit columns with attainable simplex, h≥3 labels, unrestricted classical side information, coherent dimension d, delayed singleton question hidden from private coins.

Minimax error for 1≤d<h is 1/(1+d(h−2)+d/b) with b as defined in the theorem. It falls from 1/(2(h−1)) at d=1 to 1/(1+(h−1)²) at d≥h−1.

Depends on [M13](#m13).

## M67

**singleton-brackets** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7f1aa5931df3f917625a803a6f520ce7ad0d911/new/paper-frontier/25/Price.lean) · Price.row1 through row251

The specified integer sign tests for h=256 and d=1 through 255.

The consecutive blocks of radical brackets elaborate in Lean. The minimax reduction rests on M66.

Depends on [M66](#m66).

## J20

**ten-contact-exclusion** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/458500888f4a48bee258c117362e6234bbca50a7/new/phase-deadline/README.md) · Eleven contacts and paired split

Stationary hidden qubit in the discrete paired model. Uniform deterministic exact coherent comparator with arbitrary interleaving and classical feedback.

The reported contact interval is 11 through 42. Exclusion of ten uses the causal phase calculation beyond the earlier matrix test.

Depends on [J08](#j08), [J09](#j09).

## J21

**ten-contact-error** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/458500888f4a48bee258c117362e6234bbca50a7/new/phase-deadline/ERROR.md) · Uniform error floor

Same interface with ten contacts, controller coins allowed. Require an answer by the cap and count flagged failure as a miss.

Some stationary tuple forces cat infidelity at least 2^(−62) even with maximally mixed hidden memory. This is a lower bound on worst-case error.

Depends on [J20](#j20).

## J22

**nested-charts** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1ad5ce8ae16be234a8590117dfc3c55ab1bb1c40/new/nonabelian-fusion/CoverTrees.lean) · CoverTrees.rootCover, finiteSheets, atMostSix and transition

Supplied blowup coordinates and recipe data on the specified marked configuration space.

Root chart coverage and finite sheets elaborate. For the nine-point model the number of active node edges is bounded by six.

Depends on [J17](#j17), [J18](#j18).

## U37

**reflection-priority** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/659c3615147623804fa83ee837dd784ecf901019/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCIII-INVISIBLE-CHARGE-COMPILER.md) · Prior art clarification under Theorem B

Abstract reflection length over the field of two elements with totally singular moved space.

The source credits Taylor, The Geometry of the Classical Groups (1992), Theorem 11.41, including the rank-plus-four case and the four-dimensional exception. The native access contract and example are separate.

Depends on [C93](#c93).

## C94

**Core-XCIV** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/659c3615147623804fa83ee837dd784ecf901019/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCIV-BEAL-VALUATION-AND-EXACT-RANDOMNESS.md) · Sections 1 and 2

Independent count selector with uniform actors in the specified December chain. For m≥1 let D_j be the product of 2^i−1 for i from 1 to j and S_m the sum of D_m/D_j for j=0 through m.

For 1≤s≤m the spectral value has two-adic valuation −s(m+1−s)−(m mod 2). The positive expansion supplies an odd numerator. This leaves tied determinant cancellations and general minimum support open.

Depends on [F22](#f22).

## U38

**selector-denominator** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/659c3615147623804fa83ee837dd784ecf901019/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCIV-BEAL-VALUATION-AND-EXACT-RANDOMNESS.md) · Section 3

Positive rational exact selector on counts zero through 2m. Charge a uniform finite random alphabet, with size the common denominator.

Least possible odd part equals S_m divided by 2^(m mod 2). Necessity follows from the last target mass. Dyadic approximation in the nodal ideal preserves positivity and every eigenvalue. This does not price variable-length fair-bit sampling.

Depends on [C94](#c94).

## U39

**spectral-valuation-replay** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/659c3615147623804fa83ee837dd784ecf901019/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCIV-BEAL-VALUATION-AND-EXACT-RANDOMNESS.md) · Section 4 and embedded replay

Direct Newton comparison m=1 through 80, constructive rational selector checks m=2 through 16.

All 3320 eigenvalue comparisons and the positive selector controls reproduce the recorded output.

Depends on [C94](#c94), [U38](#u38).

## M68

**twenty-row-obstruction** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2169c4aa78daa90fb5aaae6592e26d3ac4e9c01a/new/open-exploration-20261228/finster/exterior33/extend/README.md) · Row threshold (1)

All twenty balanced six-sign sites embedded in a five-dimensional Clifford space, trace-four probes and λ between .999 and 1.001.

The source bounds mean insertion price strictly above .95+10^(−6)τ(Y²). Hence no nonpositive minimizing support can contain all twenty sites. Proper subsets require a separate test.

Depends on [M64](#m64), [M59](#m59).

## M69

**twenty-row-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2169c4aa78daa90fb5aaae6592e26d3ac4e9c01a/new/open-exploration-20261228/finster/exterior33/extend/Core.lean) · TwentyRows.proper, off, union_bound and price

The stated inequalities and finite incidence hypotheses.

The proper-subset and aggregation estimates elaborate. The full cone enumeration remains a separate computation.

Depends on [M68](#m68).

## X30

**turn-histogram** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/68c5741e3c6ec587469e2d18d51bd261ba038915/new/discovery-tail/LAW.md) · Lift equality to a counting theorem

Uniform signed warm problem at optimal movement with the same joint cap and exact price comparisons.

Price-tight choices fix the limiting histogram, including 7.648065145264912 eight-turn events per million to displayed precision. The result is stronger than the existence of one paid witness.

Depends on [X11](#x11), [X14](#x14).

## R43

**matched-hit-totals** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2a735ed49d73c73af508b850c82b4d8a9caab1a4/new/last-global-bit/TWINS.md) · Ideal meter of total movement

All nonzero actors available. Retain the whole endpoint map and each launch’s count of effective hits, losing order.

Walsh inversion determines the multiset of actors pulled back by their prefixes. Two eight-step identity words agree on this multiset and all counts, yet only one uses actor 255. Seeing 255 as a state does not resolve occurrence.

Depends on [R42](#r42), [N45](#n45).

## N47

**product-rigidity** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9ad5fe55212e86b5a7a67c40844d1395cd199c48/new/vacuum-continuum/residue/GATES.md) · Rigidity of cheapest circuits

Binary quadratic predicate with nonsingular polar form in 2r variables, raw linear forms, free XOR, counted product gates, no supplied one.

At least r products are required. Equality leaves only linear inputs after cancellations. The J8 panel predicate attains four, while recording the two pins’ refresh order provides an extra service.

Depends on [N38](#n38), [U31](#u31).

## N48

**clock-period** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9ad5fe55212e86b5a7a67c40844d1395cd199c48/new/vacuum-continuum/residue/CLOCK.md) · Sharp periodic threshold

Even m≥2 accepted path hits from alternating subset 85 back to itself. Fixed separating gate code with three channels, terminal scalar response, allowed continuations and periodic schedule.

The exact minimum clock period for distinction is 3(m−1)+1. The sum of the P response differences vanishes, costing one degree of freedom. A sparse nonperiodic schedule is a separate construction.

Depends on [N44](#n44), [N47](#n47).

## N49

**clock-identities** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9ad5fe55212e86b5a7a67c40844d1395cd199c48/new/vacuum-continuum/residue/Residue.lean) · Residue.timing, exchange, firstSquare and returns

Boolean product inputs and the encoded hit and refresh rules in Residue.

Refresh timing and endpoint identities elaborate. Supplying a clock remains external to the comparison rule.

Depends on [N47](#n47), [N48](#n48).

## C95

**Core-XCV** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bf9705f15754f7a6da38d6cb1fe61d30ed68d5db/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCV-TRANSIENT-RECORD-AND-MONITOR.md) · Theorems A–C

XCIII cold carrier, realizable positive-rank endpoint under the full charged library. Measure maximum prefix displacement rank and codimension of the common fixed panel separately.

A shortest word attains peak one. Permanent sacrifice costs one for 2r<n and two at 2r=n≥8. In the nonmaximal construction one fixed comparison detects every proper nonempty prefix and vanishes at both endpoints.

Depends on [C93](#c93), [U37](#u37), [R43](#r43).

## U40

**monitor-replay** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bf9705f15754f7a6da38d6cb1fe61d30ed68d5db/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCV-TRANSIENT-RECORD-AND-MONITOR.md) · Fixed hyperplane criterion and J8 checks

Hold a chosen hyperplane K₀ through every prefix. Let W₀ be the moved space.

The criterion requires a hot h in K₀’s orthogonal complement with W₀ orthogonal to h. The replay checks 1334 target and hyperplane cases. Actual access to the intermediate state is still needed.

Depends on [C95](#c95), [U36](#u36).

## R44

**first-effective-actor** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cb30c68fabcf9b528946e6f7e275d9faea75e965/new/last-global-bit/CLOCKLESS.md) · Firstness criterion

Inhabited clockless history with endpoints, complete change record of edge readings, arbitrary nonzero actors and possible empty trace.

First effective actor 255 is forced iff the compressed record has one symbol and endpoints differ. Without displacement the empty word survives. A changed reading permits a different first actor.

Depends on [R41](#r41), [R43](#r43), [C95](#c95).

## X31

**marked-kernel** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bc272f56d08ce9c85f8dde1d915a14d72e151ec5/new/discovery-tail/KERNEL.md) · Eliminate the selection bit

Price-tight decisions, recurrent entry types and uniform fresh bank as in X11. Exclude transient 387.

The joint distribution of turn length and next type is fixed given the recurrent type. Fixed-window limiting expected frequencies are obtained by ordered products of the marked kernels against the stationary law.

Depends on [X30](#x30).

## X32

**kernel-choice-control** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bc272f56d08ce9c85f8dde1d915a14d72e151ec5/new/discovery-tail/evidence/Tail.lean) · Tail.equalChoicesAndFrequency, wrongFrequency, damagedLeaf and tightSplit

The supplied instruction expression and frequency. The evaluation steps use native_decide with Lean’s compiler trust boundary.

Validation accepts the given frequency and rejects the increment and damaged leaf. It does not establish that the original optimization search included every decision.

Depends on [X31](#x31).

## N50

**reversible-borrow** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a49cc981c30a344400d9208a471b9b25f2000e7e/new/multiscale-learning/11/Contact.lean) · Contact.borrow and converse

Target involution τ, invariant predicate f, one borrowed bit of unknown value. Alternate predicate XOR and controlled involution twice.

The resulting action applies τ precisely when f holds and restores the original bit. The converse constrains the predicate. No initialized auxiliary bit is required.

Depends on [N41](#n41), [N42](#n42).

## N51

**triple-delivery** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a49cc981c30a344400d9208a471b9b25f2000e7e/new/multiscale-learning/11/THEOREM.md) · Collision and sharp repair

Three arbitrary live grades in the eight-port bank, unrestricted single-slot basis probes after any common reversible update.

Pair comparisons close under internal moves. Grade delivery nevertheless needs all 2^24 states and 22 fixed additional bits alongside the three pair comparisons.

Depends on [N50](#n50), [N41](#n41).

## J23

**yang-lee-primary** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c8d41e5c059e9b4ff86da06372bd902222c646da/new/nonabelian-fusion/YANG-AUDIT.md) · Theorem S

Assume the compact polarized variation, oriented four-point and trivalent input, flat marking lift and cited Virasoro comparison.

After one constant diagonal comb-coordinate change the primary sphere-block column generates the highest line at smooth points. The identification assumes the polarization.

Depends on [J14](#j14), [J17](#j17), [J22](#j22).

## J24

**sewn-filtration** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c8d41e5c059e9b4ff86da06372bd902222c646da/new/nonabelian-fusion/SEWING.md) · Theorem T

Parallel frame on a named root chart and simultaneous sector projectors. Count k₀ all-vacuum vertices separately per sector S.

Recover F_j as the direct sum of P_S W_(j+k₀(S)). Ordinary jets without the sector shifts can lose rank at the boundary.

Depends on [J23](#j23).

## J25

**ward-count** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c8d41e5c059e9b4ff86da06372bd902222c646da/new/nonabelian-fusion/Ward.lean) · Ward.bound, jets, span and nine

Specified pole and symbol assumptions with the separated monomial index on six variables.

Separated counts by degree are 1, 6, 10, 4, then zero. The span argument gives a bound. Equality for analytic sections uses additional input.

Depends on [J18](#j18), [J23](#j23).

## T08

**odd-tower-traces** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2baa48dfe471056638d4826b4a758402e8386e0c/new/track-t/passive/TRACE.md) · Two fiber tests

Odd prime p, tower difference spans full at levels two and three.

For n=p³ passive rational rank is maximal through order n. The final order n+1 still requires a fixed-space test. Dyadic completion does not imply this step.

Depends on [T02](#t02), [T07](#t07).

## U41

**total-displacement** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1a1bf2ddd07c2d682dc7fb4702953350bad74ee4/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCV-INTEGRATED-DISPLACEMENT.md) · Exact all-word minimum

The XCV cold carrier. Sum the panel displacement ranks at every proper prefix. Optimize over all realizing charged words.

The minimum is r+1 when 2r<n, r+2 in the realizable maximal case. Split at fully restored cuts. Each nonidentity segment contributes at least its rank plus one. One maximal segment costs at least r+3, so two blocks are optimal.

Depends on [C95](#c95), [U40](#u40).

## R45

**clockless-firstness** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/edee1c72c34d0261443b3ed040572cf5e419d84c/new/last-global-bit/Clockless.lean) · Clockless.eraseOrSlide, noForcedHidden and forcedFirst

The stipulated fibre operations with an inhabited path between the endpoints and the given compressed record.

The formal firstness equivalence elaborates. Removing the inhabited premise would permit vacuous universal assertions.

Depends on [R44](#r44).

## X33

**eighth-turn-return** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a5e8d1941832b314ac30df1686214050ae9cd43d/new/discovery-tail/RETURN.md) · Return distribution and quantile certificates

Stationary optimum conditioned on an eight-turn trial. Count trial indices until the next eight-turn trial.

Gaps one and two have zero probability. The reported mean is 130752.0243 and the median 90631. These frequencies do not prohibit isolated transient exceptions.

Depends on [X31](#x31).

## K24

**sparse-roster-ceiling** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e9dfb45888cdaff54068a7d573ad2ba42f6396bb/new/paper-frontier/25/Ceiling.md) · Dimension bound and token exception

Dimension twelve, normalized independent actors in the specified signed loop problem. Use the source core and token classification.

All tables except Sparse A up to relabeling have cost at most 163. If its shortest length is at least 163 it determines the maximum. The bound alone does not compute that length.

Depends on [K17](#k17).

## J26

**period-recurrence** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ea325a76ab40ac4f547ad9c15a1a5901bb8c0299/new/nonabelian-fusion/PIVOT.md) · Proposition

n=d+3 at least four. Admissible comb channel with leading coefficient one and the specified first null equations.

The equations determine regular coefficients uniquely. With K=1+d(d+6) the coefficient at multi-index m has absolute value at most K to the total degree. Coarse ratios below 1/K suffice for convergence.

Depends on [J23](#j23), [J25](#j25).

## R46

**actor-inversion-check** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2a735ed49d73c73af508b850c82b4d8a9caab1a4/new/last-global-bit/TWINS.md) · Witness words A and B and tools/occurrence.py

Use the historical eight cube masks and all 256 launches.

Both count histograms have multiplicities 16,64,96,64,16 at 0,3,4,5,8 hits respectively. On all sixteen eight-hit inputs the two words match charges and the complete comparison table. Intermediate masks on input one differ.

Depends on [R42](#r42), [R43](#r43).

## U42

**event-binding** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/156fe090fb9ffe98f9e57a6783eb6bc948bf6ed4/new/entropy-geometric-frontier-20261228/event53/Physical.md) · Binding theorem and completion condition

Admit every diagonal binding. Target t depends on the actual event x while the response f comes from a history y with E(x,y).

Exact recovery requires and suffices that f determine t honestly and every legal reassignment preserve t. A closed continuation state fixes past cost if some suffix succeeds and all successes give the same total in a right-cancellative monoid.

Depends on [U04](#u04), [N45](#n45), [R45](#r45).

## X34

**observed-frequency** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/55d18f55ef2a82ba95f78ec7b767617f88567c93/new/discovery-tail/FREQUENCY.md) · Expected and observed frequencies

Uniform fresh draw, bounded joint-budget trees, optimal conditional prices and a bounded potential. Allow history and private coins independent of the next draw.

Expected-mean optimality yields mean absolute convergence of observed eighth-turn frequency. Sample-path optimality yields almost sure convergence. Strictly slack choices have vanishing frequency in the corresponding sense.

Depends on [X31](#x31), [X33](#x33).

## X35

**recurrent-visits** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c93dd9ad91226f2389139106441c55ac6e9c8610/new/correspondences/31/Fairness.md) · General theorem

Finite worlds of recurring actors, finite command and reply sets, zero error on every recurrent stream. Actors may depend on the command.

A terminating controller exists iff each mixed subset admits a command for which every live world can emit a reply outside the intersection. Repeating the command forces a strict reduction. This does not bound raw delay.

Depends on [X24](#x24), [X28](#x28).

## X36

**visit-deadline** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c93dd9ad91226f2389139106441c55ac6e9c8610/new/correspondences/31/Deadline.md) · Construction and converse

Same 28 anonymous frames. All three actors occur in the first known W≥3 visits with repetitions permitted.

Worst-case deadline W is sharp. Repeat the probe pair 51 and 13 and accumulate three seen flags idempotently. The four positive frames are exactly those exhibiting all three symbols.

Depends on [X35](#x35).

## J27

**pivot-majorant** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ea325a76ab40ac4f547ad9c15a1a5901bb8c0299/new/nonabelian-fusion/Pivot.lean) · Pivot.indicial, first, large, unique, majorant and budget

The printed integer recurrence and induction assumptions for admissible channels.

Nonresonance, recursive uniqueness and numerical majorant components elaborate. Identifying the analytic period uses the prior comparison theorem.

Depends on [J26](#j26).

## U43

**single-use-state** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/156fe090fb9ffe98f9e57a6783eb6bc948bf6ed4/new/entropy-geometric-frontier-20261228/event53/lean/Binding.lean) · Binding53.singleUse, guardedNoninjective and hitStays

Readiness predicate with the source’s guarded use recursion and state transition.

A ready state admits only the one initial use at all positive horizons iff its successor is unready. This concerns the state that controls service.

Depends on [U42](#u42).

## U44

**service-balance** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/156fe090fb9ffe98f9e57a6783eb6bc948bf6ed4/new/entropy-geometric-frontier-20261228/event53/lean/Service.lean) · Service53.balance, relative, carrier and recovery

Right-cancellative additive accounting, common successful suffix and fixed total for successful completions.

Past spend is determined by a closed continuation state. With nonempty service and disjoint demands a common view also forces equality of the inputs.

Depends on [U42](#u42).

## X37

**visit-certificates** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c93dd9ad91226f2389139106441c55ac6e9c8610/new/correspondences/31/Fair.lean) · Fair.exit, correct and checked

The finite frame and outcome tables encoded in the certificate and the stated monotonicity premises.

The progress and finite decision certificate checks elaborate. The fairness and coverage conditions on visits remain external.

Depends on [X35](#x35), [X36](#x36).

## M70

**critical-mixing-power** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/701ae1162d5e30af958fe3579b869b2002c2b7b0/new/master-unification/stability/POWER.md) · Critical exponent theorem

Fixed clean score h>15/16 and conditional defect ε<1/4 in the two-group model. Tag root fidelity at least the applicable strict threshold B plus δ>0. Prescribed switching allowed.

Twelve calls contract trace distance by at least K(h,ε)δ² of its initial value. A fixed slow device gives a matching order for small δ. Worst fixed-error call count grows as δ^(−2).

Depends on [M61](#m61), [M63](#m63).

## M71

**power-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/701ae1162d5e30af958fe3579b869b2002c2b7b0/new/master-unification/stability/Power.lean) · CriticalPower.dichotomy, forceLine, mode and budget

Coarse dimension steps and stated integer inequalities after cut five.

The backward rank dichotomy and bookkeeping bounds elaborate. Extracting contraction in trace distance still uses the analytic estimates.

Depends on [M70](#m70).

## T09

**mixed-grid-order** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4d19c937324d2ad13c5fa0c67a78595010c79760/new/track-t/passive/MIXED.md) · Mixed tower theorem

Odd primes p,q with q≥5. Q=q^b, p>3Q and p congruent to one modulo Q. Passive grid n=p^a Q with positive a,b.

First full rational order n+2 and normalized fast η₁ zero, without a bound on a. This does not count the new directions at each intermediate order.

Depends on [T08](#t08).

## T10

**dyadic-residual** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4d19c937324d2ad13c5fa0c67a78595010c79760/new/track-t/passive/PREDICT.md) · Slow panel theorem

Unchanged passive grid n=2^a≥4, r the residual dimension computed by the two stated slow panels at precision 2a+6.

At order n+1 kernel dimension is at most 1+r. At least n(n+1)−1−r Smith factors have valuation below 3a+6. The small residual still needs a rank test.

Depends on [T07](#t07).

## N52

**joint-clock** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/11bed07efa9f2990902e4dee2451ca72c7520ea1/new/vacuum-continuum/residue/JOINT.md) · Joint timing theorem

J8 frame words and even m-hit returns at 85, mode, length and endpoint supplied. Use one timing view and all suffix lengths. T=m−1.

Return separation alone needs period 3T+1. Adding the frame sign requires 3T+2, hence 53 at m=18. A separately maintained sign bit changes the problem.

Depends on [N38](#n38), [N48](#n48).

## N53

**history-width** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/11bed07efa9f2990902e4dee2451ca72c7520ea1/new/vacuum-continuum/residue/PRICE.md) · Price of linear storage

Same return fibre and separating clock. Charge fixed-width storage at the endpoint with the stated side information.

Arbitrary codes need ceil(log₂ N_m) bits where N_m counts returns. Affine functions of the three-bit hit labels need 3(m−1) bits even with nonlinear decoding. At 18 hits the costs are 38 and 51.

Depends on [N44](#n44), [N52](#n52).

## N54

**joint-sign-check** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/11bed07efa9f2990902e4dee2451ca72c7520ea1/new/vacuum-continuum/residue/Residue.lean) · Residue.freeSign and returns

Boolean refresh conditions and the specified terminal row.

The sign and return identities elaborate. The global clock threshold also needs the trajectory difference theorem.

Depends on [N52](#n52).

## X38

**joint-gmp-replay** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/34c4b22f39851d90f833329f8aa11e6fd9f82df7/new/discovery-exact/policy.cpp) · CERT condition in main, exact price comparison and realize

Reconstructed historical 4320-state signed bank, shared 24-operation warm cap, pinned relative prices and proposed early release probes for paid tree realization.

The unchanged GMP certificate replays all 89 warm lower-value comparisons and generates the corresponding paid witnesses. Final exact rational, every relative price, proof log, choices and all 4105 chart trees match the published bytes. The calculation visits 52094186 lower-value calls, with zero changed rows.

Depends on [X11](#x11), [X12](#x12).

## U45

**fixed-service** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0a2a5aeff6a95ad5b7944f3d19b3c151e5b27da7/new/entropy-geometric-frontier-20261228/event53/Service.md) · Five charged residents theorem

k full dependency blocks. Fixed charged actor and recipient for each job, one positive turn on success, all legal orders, no separate persistent control state.

The exact resident requirement is ceil(5k/3), hence five at k=3. Five initially concurrent jobs per block and at most three such jobs per resident force the lower bound. The spent-bit probes attain it subject to the full prerequisite check.

Depends on [U42](#u42), [U43](#u43), [U44](#u44).

## U46

**selected-service** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0a2a5aeff6a95ad5b7944f3d19b3c151e5b27da7/new/entropy-geometric-frontier-20261228/event53/Selection.md) · Four residents and interruption

For the 36 jobs allow the charged actor to depend on the current recipient grade and offered job. Preserve the same successful turn and storage contract.

The 2924207 cuts exceed 120³. Four residents suffice by adjacent charged injections. Delivering a separate payload still requires an interruption model.

Depends on [U45](#u45).

## T11

**weighted-trace** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/49b298f7196507c3b3472e4bd89271fd70743334/new/track-t/passive/TowerTrace.lean) · TowerTrace.noFixed, enough, returnKills, precision and collision

The fixed-point and precision hypotheses and the two concrete dual weights on test input 46.

The ordinary dual returns zero where the weighted dual gives 101. The collision and arithmetic bounds elaborate. This does not settle the full difference span hypothesis.

Depends on [T08](#t08), [T10](#t10).

## C96

**Core-XCVI** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0f60df922373f753bc5f53b53bc2b1c1dc02f915/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCVI-CURVATURE-VERONESE-PERSISTENCE.md) · Theorem A and multiplication-map reduction

Lorentzian dimension at least four, algebraic curvature and calibrated tracefree Jacobi measurements, nonparallel timelike directions.

Polarization identifies curvature with quadrics vanishing on the quadratic Veronese. Full readings impose radical inclusion. Angular reciprocity leaves a common scalar requiring calibration. After the basis the residual kernel is that of symmetric multiplication on quadrics through the observers.

Depends on [G03](#g03).

## G13

**observer-persistence** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0f60df922373f753bc5f53b53bc2b1c1dc02f915/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCVI-CURVATURE-VERONESE-PERSISTENCE.md) · Critical tables and defect correction

Critical modular minors with positive integral directions and the universal dimension bound. Include the original basis.

Minimum counts for dimensions four through seventeen are 5,8,10,14,17,21,25,30,36,41,47,54,61,68. At seven the six extra directions in the rational example give rank 68 instead of predicted 69. A finite rank loss need not hold generically.

Depends on [C96](#c96).

## G14

**observer-sos** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0f60df922373f753bc5f53b53bc2b1c1dc02f915/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCVI-CURVATURE-VERONESE-PERSISTENCE.md) · Sums of squares consequence

Real observer points, independent quadrics through them and injective symmetric multiplication.

A sum of their squares vanishes at every point so all real square summands lie in the same space. Injectivity fixes the Gram form, forcing at least its rank many squares. For dimension seventeen this gives 85. No physical purity interpretation follows.

Depends on [C96](#c96), [G13](#g13).

## M72

**active-compression** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/609b924d6fd81bd9a529a59bfbda63defe6c99bc/new/open-exploration-20261228/finster/escape34/spectrum/README.md) · Theorem 230 and deletion

Independent draws including diagonals, compact determinant region with square root at most 157 times squared trace mean. N at least ten to the sixtieth.

N original sites suffice at extra K price bounded by 4 times ten to the twentieth times N to the power minus nine sevenths, preserving one statistic and symmetric-square coordinates. Normalized k uses a larger constant with one statistic. An increase can erase a small strict defeat.

Depends on [M68](#m68).

## M73

**asymmetric-singleton** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f586a1f3cdb354184fc03fe70c55a0b59bce54b0/new/paper-frontier/25/ROC.md) · Sharp operating characteristic

Delayed experiment, singleton questions and dimension from one through h minus two. Optimize worst detection s against worst false positive f.

The lower frontier runs along f=s/(h−1)², then the exposed arc parameterized by b down to the crossing, then its segment to unit detection with false positive 1/[d(h−1)]. Randomized mixing supplies the segments.

Depends on [M66](#m66), [M67](#m67).

## K25

**full-displacement** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f586a1f3cdb354184fc03fe70c55a0b59bce54b0/new/paper-frontier/25/Transport.md) · State search and reconstruction

Sparse A, twelve independent actors and full signed return. Join to the 139 bound with the stated caps.

Projected histories can hit the target while failing columns 6,8,9. Exclusions through 163 leave 165,167,169. The common graph does not determine a guard price.

Depends on [K24](#k24).

## K26

**residual-roster** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f586a1f3cdb354184fc03fe70c55a0b59bce54b0/new/paper-frontier/25/Remaining.md) · Residual list and converse

Gather a listed word S at the start by rotation and reversal. Target central, word action orthogonal.

At budgets 165 and 167 search for length at most budget less 140 and full distance from the target times the transposed word at most remaining budget. Concatenation proves sufficiency. The perfect and enhanced schedules alone do not settle all residual targets.

Depends on [K25](#k25).

## J28

**three-sign-deadline** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d1930225a601541aefa782d640c949dc060c47f2/new/triangle-decoder/README.md) · Joint query and density lemma

Stationary closed hidden qubit with discrete free operations. Six pair measurements retain correlated ports.

Three-sign queries permit cap 38 and mean 197/8. The 38 lower bound uses only fresh exclusion purchases at 14 and 10. Earlier 42 optimality used a smaller decoder. For the general interface the cited exclusion gives only 11.

Depends on [J20](#j20), [J21](#j21).

## X39

**seven-turn-attainment** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b4aa93daa05bf0386753dd2d71c5110b0b17103c/new/discovery-seven/FIRST.md) · First exact row solve

Same cold start, paid controller and warm resource caps, impose seven turns.

The first construction achieves 2.8913265666447314 rounded warm turns. Rounded search followed by exact rational row evaluation only gives an upper bound.

Depends on [X10](#x10), [X33](#x33).

## X40

**seven-turn-optimum** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cf8b942779fe18fe6f3379ce03850cf29aefb142/new/discovery-seven/THEOREM.md) · Third move cut and paid handoff

Independent uniform draws on 4320 signed states, exact identification, seven turns, 24 warm and 25 cold operations.

Reserve four independent hits and both residual budgets at the third move. The reported lower comparison meets the repaired feasible policy. Removing eighth turns costs about 4.164221077 turns per million trials. The unrestricted GMP replay alone does not verify the new cut.

Depends on [X39](#x39), [X38](#x38).

## X41

**seven-budget** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cf8b942779fe18fe6f3379ce03850cf29aefb142/new/discovery-seven/evidence/Budget.lean) · Seven.exactRows, wrongRows, exactPenalty and late

Supplied tables and arithmetic, trusting native_decide and its compiler.

Row checks accept the supplied prices and reject the wrong alternative. The rational penalty and late budget are checked separately from generation of the Bellman comparison.

Depends on [X40](#x40).

## M74

**correlated-radii** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d05b465111b24277700a56fe21c8aae13874d67b/new/open-exploration-20261228/finster/escape34/hinge/README.md) · 229 equation one

Trace-four Clifford star with radial multiplier in [0.996,1.004] on square root three and directional first three moments within 0.00001 of sphere values.

Even with angle-dependent multipliers each admissible probe has expected price at least 0.9401 and at least 0.94 plus one millionth of its trace mean square. This excludes such a weighted subfamily on stationary nonpositive supports.

Depends on [M68](#m68).

## M75

**unbounded-radius** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d05b465111b24277700a56fe21c8aae13874d67b/new/open-exploration-20261228/finster/escape34/insert/README.md) · 231 insertion and adverse example

Common squared radius at least 2.64 per design, coordinate moment tolerances ten to the minus eleven through degree three in a fixed Clifford frame.

Insertion exceeds 0.940005 without an upper cutoff. The adverse design below threshold concerns cross price. Its own independent price exceeds 1.39. The common-radius constraint differs from the correlated near-three band.

Depends on [M74](#m74).

## U47

**signed-stock-return** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8f62ea48dfb574b6802fe36b03dc9690e33f0061/new/entropy-geometric-frontier-20261228/event53/Stationary.md) · Fixed words and positive periodic stocks

Installed chart reached on an allowed error history. Strictly positive null radii and both detector limits.

Equality of any designated pair of calls forces all three and exact return. Proportionality reduces periodicity to iteration of the seventh power, forcing the positive fixed value one. The repeated cut is absent from the specified zero-error startup.

Depends on [U45](#u45), [U46](#u46).

## U48

**stock-probing** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8f62ea48dfb574b6802fe36b03dc9690e33f0061/new/entropy-geometric-frontier-20261228/event53/Rewire.md) · Two indistinguishable placements

Matched family with high radius one half and low one quarter. Three local handles and cap-only acceptance.

Swapped placements at jobs zero and thirteen close identically on local products. External stock is necessary, and six stock inputs without wall contact still fail. Refusal is informative only under the expanded access contract.

Depends on [U47](#u47).

## U49

**record-geometry** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8f62ea48dfb574b6802fe36b03dc9690e33f0061/new/entropy-geometric-frontier-20261228/event53/Geometry.md) · Receipt refinement and entropy

Joint experiment with actual 4382 rows, ordered phases and declared preparation. Record loss parameter lambda in the specified interval.

Axial d stays six sevenths while squared radius adds four over 147 times one minus loss to squared d. Only zero loss satisfies the crossing. Spectral entropy can rise while conditional entropy falls. Joint entropy must include the retained record.

Depends on [U47](#u47), [Y10](#y10).

## R47

**autonomous-predictor** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/172b1aacdf5c12f37d13952ec1d2c948eaffd19b/new/internal-law/README.md) · Installed rule for one part

Six grades, isolated comparison dynamics, fixed internal operand rule and rank eight.

Two closed rules can move on the same initial expression. With one rule installed the proposed minimal predictor has 65535 states. Under comparison covariance three grades encode it with one turn. Five suffice for direct coordinate output.

Depends on [R42](#r42), [R45](#r45).

## R48

**internal-phase** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/172b1aacdf5c12f37d13952ec1d2c948eaffd19b/new/internal-law/Internal.lean) · Internal.receive, act, recover, repeated and two

Bank operations and phase hypotheses as declared.

Phase and recovery equations separate repeated updates and two rules. These declarations alone do not certify a hardware state count.

Depends on [R47](#r47).

## N55

**two-register-contact** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/49edcc9aba90ab25abe2a13a8be3419f13cd8631/new/multiscale-learning/11/PAIR.md) · Coordinate change and installed contacts

Directed pair with fixed actor, reversible basis change and local read shoes. Charge basis changes in the stated stroke model.

The nine-stroke construction uses the target itself and removes borrowed spectator access. Layout readback addresses modeled contacts. It cannot certify manufacturing tolerances.

Depends on [N50](#n50), [N51](#n51).

## N56

**pair-conjugation** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/49edcc9aba90ab25abe2a13a8be3419f13cd8631/new/multiscale-learning/11/Contact.lean) · PairOnly.conjugate, contribution, atPivot

Involutive coordinate conversion and prescribed target contribution at the pivot.

Conjugation transports the pivot action to the desired contribution with the actor fixed. This is the local algebraic justification for the spectator-free mechanism.

Depends on [N55](#n55).

## X52

**warm-local-tie-replay** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/69d5ef4b3baab5a69c09db53c0d4997446b4f5f7/new/discovery-exact/rigidity.cpp) · Exact competitive choices, feasible paid suffix and forced local depth

Fixed exact movement optimum and relative prices from X38. Restrict to starts 759 and 2062 and admit every viable equality prefix in the published relaxation.

Local feasibility and all exact equality checks reproduce the three published rows byte for byte. At 759 two choices each force peak eight. At 2062 one forces seven. Each leaves 60 supports after eight misses and carries a twelve-miss surplus.

Depends on [X14](#x14), [X15](#x15), [X38](#x38).

## M76

**cubic-reserve** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/501cae9760f3c754dfdd7623d733ef2b3744c198/new/open-exploration-20261228/finster/escape34/reserve/README.md) · 228 joint restriction (1)

Independent identically distributed trace-four shapes with finite price. Use the padded eigenvalue deficit z, mean determinant root G and ordered pair spectral gaps.

The cubic bound retains both (G−2)²/40 and the expectation of the nonnegative joint term U. At zero splitting set U to zero by continuity. The second term depends on the product spectrum and cannot generally be computed from one-draw marginals.

Depends on [M68](#m68).

## M77

**angular-correlation** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/501cae9760f3c754dfdd7623d733ef2b3744c198/new/open-exploration-20261228/finster/escape34/unbounded/README.md) · 233 even five-sign family

Sixteen equally weighted directions in one Clifford star. Radii at least square root three, assigned by direction.

Exact spherical angular moments through degree three can fail the cross test when radii vary. For the displayed test the critical ratio is between 1.021000084231 and 1.021000084232. Combining the radial freedom of one criterion with the tolerance of the other is invalid.

Depends on [M74](#m74), [M75](#m75).

## X42

**eighth-turn-frontier** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6641deead14520373c52eecce408e66b2008e676/new/discovery-seven/FRONTIER.md) · Supporting lines and policies A M B

Constrain limiting expected frequency r of reaching at least turn eight under the same caps and input law. Require paid handoffs and the two penalized lower comparisons.

The reported envelope is the maximum of the unrestricted mean and two affine lower supports. Changing row 2936 alone reaches the middle policy with about 2.882 events per million. Its two marginal costs differ. Interpolating the endpoints alone misses the middle improvement.

Depends on [X40](#x40), [X52](#x52).

## K27

**adaptive-guard** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b8666d285c81a0bad08daaf69debf60e5db0d9b/new/paper-frontier/25/Reads.md) · Normalized algebra and physical phase

Length 169 Sparse A template, 1023 nonzero guards, adaptive normalized sign questions with specified preparations and read rights.

Eleven adaptive questions suffice at total leaf depth 10356. Eleven fixed questions fail. Transporting to actual real turns requires the sum of hit-count pair parities. Execution at offset zero does not supply the preparation.

Depends on [K25](#k25), [K26](#k26).

## K28

**adaptive-proof** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b8666d285c81a0bad08daaf69debf60e5db0d9b/new/paper-frontier/25/Read.lean) · Read.average and Read.fixed

Within the split and counting hypotheses of the finite tree model.

The depth and fixed-question arithmetic is checked independently of the existence of the live tree and delivery of the signs.

Depends on [K27](#k27).

## K29

**live-sign-certificate** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b8666d285c81a0bad08daaf69debf60e5db0d9b/new/paper-frontier/25/live/Live.cert.lean) · Cert_Contact.modelD_valid, alg_bond_verified and force checks

Pinned model and supplied ForceDictionary, using the generated certificate with its stated probes.

The model, algorithm bond and force declarations elaborate. This does not give a free adaptive observation of a previously unknown guard.

Depends on [K27](#k27).

## N57

**wheel-layout** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/59e0f1858f9f385ead494c23d03ffec63907a499/new/multiscale-learning/11/README.md) · Two complete implementations

Twenty-four wheels store three eight-port grades. Fixed installation and modeled contact semantics.

The borrowed-bit design restores the spectator while the two-register design avoids its wires. Both target the same logical action. Offline layout feasibility does not certify a functioning fabricated device.

Depends on [N55](#n55), [N56](#n56).

## R49

**unpointed-response** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e08437f23ad3428844ce282a6a7d3ac541f3b98/new/unpointed-history/README.md) · Empty trace and equivariant response

Retain the positive table, charge, force and available operators without any motion record.

The empty trace carries all these data and no first token. A uniqueness theorem for allowed nonidentity actions cannot establish an occurrence or a first time.

Depends on [R45](#r45), [R48](#r48).

## R50

**transitive-ports** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e08437f23ad3428844ce282a6a7d3ac541f3b98/new/unpointed-history/CLASSIFICATION.md) · Transitivity criterion

Finite alternating nondegenerate binary space, independent port basis and a comparison-preserving permutation group. Total equivariant responses preserve every positive contact and locally apply at most one turn.

Exactly when the group is transitive the only responses are identity and turn at the port sum. A proper orbit supplies another invariant actor. This dichotomy leaves the empty execution available.

Depends on [R49](#r49).

## R51

**erasure-margin** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e08437f23ad3428844ce282a6a7d3ac541f3b98/new/unpointed-history/MARGIN.md) · Odd cube stability theorem

Translation equivariance on an odd cube of dimension at least three, local one-turn option, count lost unordered positive pairs only.

For n ports and N profiles including zero the minimum loss outside the two solutions is n(N/4−d). On the three-cube 487 erased positives cannot admit a new map. A particular 488 can.

Depends on [R50](#r50).

## X43

**fair-width** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/131f4186a78cb1680b3bcd800b8857c1bbe174e6/new/correspondences/31/Width.md) · Single turn and settings bound

Every source recurs, fixed command until a hit and two comparisons on the same probe. Unordered frame in dimension at least three, no surviving profile.

Three symbols separate any two frames but bounded-width linear sensors may require exponentially many settings. Logarithmic width is necessary and sufficient for polynomially many settings. Recurrence alone supplies no deadline.

Depends on [X24](#x24), [X25](#x25).

## X44

**surviving-profile** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/131f4186a78cb1680b3bcd800b8857c1bbe174e6/new/correspondences/31/Retention.md) · Width versus retention and parent deadline

One surviving dependent profile, calibrated primal reads, each source recurs. For the parent deadline assume coverage in W visits with W at least four.

Kill previously acquired columns by a functional and retain a hit to increase rank. At most n squared serial coordinate reads across n hits recover the primal basis. In the parent Star versus Silence problem one relational register suffices and worst deadline is W minus one.

Depends on [X43](#x43).

## C97

**Core-XCVII, exact-dynamism** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b34393e05483cd686781c0135337eca0163c577d/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCVII-L2-L3-CONTINUUM-CERTIFICATE.md) · Adopted definitions and concordance

v3 R-046 at positive excitation and exact energy pinching. Fixed normalized field mapping and weighted continuum Rayleigh gap.

Exact dynamism combines the inverse effective state dimensions before and after pinching with continuum connectivity. Exact geometry or finite readouts can leave energy degeneracy and the continuum gap undecided.

Depends on [C13](#c13), [C96](#c96), [Y16](#y16).

## G15

**energy-resolution-obstruction** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b34393e05483cd686781c0135337eca0163c577d/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCVII-L2-L3-CONTINUUM-CERTIFICATE.md) · Energy-resolution obstruction

Fixed pure equal-amplitude state of dimension d, common positive load and field connectivity. Coherent unknown-generator access with bounded total time and known controls.

Splitting an exactly degenerate energy block changes its pinch noncontinuously. A full split changes D from 0 to load times connectivity times (1−1/d). For generators at operator distance η, error e on each instance requires time at least (1−2e)/η.

Depends on [C97](#c97), [Y15](#y15).

## G16

**nodal-gap-obstruction** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b34393e05483cd686781c0135337eca0163c577d/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCVII-L2-L3-CONTINUUM-CERTIFICATE.md) · Fixed-mode cone construction

One fixed orthonormal two-mode bank on the cone, Pauli-X generator, diagonal mixture and smooth finite trial space containing constants.

The density vanishes on a single interior plane at the pure endpoint. Slab ramps with positive limiting outer masses force the continuum gap to zero. Every fixed finite smooth trial space retains positive gap there, and for small positive mixture the continuum gap upper bound tends to zero.

Depends on [C97](#c97), [Y16](#y16).

## G17

**exact-cone-replay** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b34393e05483cd686781c0135337eca0163c577d/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCVII-L2-L3-CONTINUUM-CERTIFICATE.md) · Cone replay and independent canonical/tools/continuum.py

Core XCVII cone modes, normalized volume, exact angular-radial moments, 117 functions including the constant. Mixture ε=2^-40 or nodal limit.

Exact rational ramp gives continuum κ below 0.0000036692 at ε=2^-40. Exact shifted matrix elimination bounds finite κ inside (0.53196860,0.53196863] at both ε and zero. This checks the finite trial basis, independent of quadrature or the engine rank cutoff.

Depends on [G16](#g16).

## G18

**dynamism-regularity** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b34393e05483cd686781c0135337eca0163c577d/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCVII-L2-L3-CONTINUUM-CERTIFICATE.md) · TV counterexample and sufficient regularity bridge

Positive normalized density envelopes and corresponding fixed-rank unsplit spectral clusters with separation γ and perturbation below γ/2.

If a p≤q≤b p then κ(q) lies between a²κ(p)/b and b²κ(p)/a. Relative state Loewner bounds imply density bounds at a fixed field map. The projector and entropy moduli give stability for exact dynamism. TV convergence alone allows a thinning slab to destroy the continuum gap.

Depends on [C97](#c97), [G15](#g15), [G16](#g16).

## U50

**physical-binding** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2bd28233c9f3e711afae637e148cf5c0b7ccea36/new/entropy-geometric-frontier-20261228/event53/README.md) · Sections 1 and 4

Actual resident state determines legal remaining work, total completed work fixed at all terminating extensions. Physical substitutions may preserve all numerical operands.

Remaining work determines spent work. An independent firing is established only if the available evidence excludes every reassignment changing that answer. Stock equality erases a distinction. Keeping controls across cuts changes the experiment.

Depends on [U42](#u42), [U43](#u43), [U47](#u47), [U48](#u48), [U49](#u49).

## M78

**tail-response** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0be46fe40353f1532f865683d0dbb1002cc03bf9/new/open-exploration-20261228/finster/escape34/tail/README.md) · Uniform tail floor and criterion

For the smaller positive magnitude a and larger negative magnitude b split at 20(a−b)=a+b, assigning boundary consistently. Include zero trace in compact tail.

For the side with 20(a−b) at most a+b the compact self price is at least 7/188800. The residual test couples all core rows to one tail law. Passing separate scalar row tests does not settle the joint inclusion criterion.

Depends on [M76](#m76), [M77](#m77).

## X45

**rotor-correction** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2265ef902ad9e75dd26cbeef05c2fcbffa263aa0/new/discovery-seven/REGULATOR.md) · One switching row

Adjacent policies differ at one row with stationary masses l and r. Rational interpolation weight alpha, inherited balance equations and paid handoffs.

On visits to the changed row choose the right tree with frequency alpha times r divided by ((1−alpha)l+alpha r). The accumulator leaves count discrepancy below one visit. Bias telescoping yields bounded expected discrepancy. Naive use of alpha can fail.

Depends on [X42](#x42).

## X46

**rotor-invariant** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2265ef902ad9e75dd26cbeef05c2fcbffa263aa0/new/discovery-seven/Rotor.lean) · rotorStep

Natural residue below denominator, numerator between zero and denominator, one conditional subtraction.

The modular count identity and range persist across one switching decision. This invariant alone does not establish controller feasibility.

Depends on [X45](#x45).

## M79

**classical-report-price** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0d1030db4a340b29dcae608a3982b37f9dbfe9a8/new/paper-frontier/25/Design.md) · No missed detections

Delayed singleton promise, no misses, dimension d below h minus one and at most M distinct classical outcomes.

Optimal false alarm 1/[d(h−1)] with that budget is equivalent to a positive weighted 2-design with at most M blocks of size d+1, single mass one and pair mass d/(h−1). Classical output space is a separate resource.

Depends on [M73](#m73).

## R52

**cycle-cover-law** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/02ef5ebdd4db4c3c88f0c8cfa9dfb9786b72f28b/new/internal-law/Proof.md) · Two tests and directed cycle covers

Require internal deterministic computation, the declared equivariance and bijective dynamics on the domain of shapes.

An admissible choice requires a fixed mark under source symmetries and a directed cycle cover of shapes. With the law fixed, local state suffices exactly when equal local states give equal next local states. This separates fixing the update rule from storing its predictive state.

Depends on [R47](#r47), [R48](#r48).

## N58

**directed-split** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/19e09df75103ed62de0a1d1781faa01def0859af/new/vacuum-continuum/duplex/RECIPROCAL.md) · Rows and columns and correcting turn

Positive J8 panel, reusable binary table read in both orders. Charge distinct rows and columns separately and recover the original comparison.

Both alphabets need at least fifteen. Joint equality forces XOR and, up to table complement, a projection along one Lagrangian to another. The bilinear extension symmetrizes to B everywhere. The interface does not select an ordered side.

Depends on [N52](#n52).

## N59

**serial-delay** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/19e09df75103ed62de0a1d1781faa01def0859af/new/vacuum-continuum/duplex/DELAY.md) · Delay lemma and zero-input test

Finite binary streams, distribution over disagreement, unit pulse law and compatibility with one-step delay on either argument.

Pulse products must add delays, forcing convolution by distribution. Silence against a single impulse and a zero input kills the linear bypass. The serial composition contract is needed to infer end-relative responses.

Depends on [N58](#n58).

## N60

**serial-horizon** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/19e09df75103ed62de0a1d1781faa01def0859af/new/vacuum-continuum/duplex/FUTURES.md) · Repeated-letter tests and sharp lookahead

Known length m at least two, equal initial and terminal grade, last coefficient after ordinary continuations. Path histories use even accepted hits from 85 to 85.

Lookahead m−1 suffices and is tight. The smallest repeated-letter menu is seven for the frame, four for the two-step path and five for even path lengths at least four. Subtracting probes isolates prefix pairings.

Depends on [N59](#n59), [N53](#n53).

## J29

**eleven-contact-exclusion** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1ab71c0b69ab7cf0110ecb231954634294e1a22c/new/phase-lift/README.md) · Common affine measurement equation

Uniform deterministic exact stationary hidden-qubit preparation of the four-mode cat from paired blanks. Retain the original discrete rules and named returned data.

The reported exclusion of eleven raises the general lower bound to twelve. Together with the joint query the interval is 12 through 38. It leaves the exact unrestricted price open.

Depends on [J28](#j28), [J20](#j20).

## J30

**lift-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1ab71c0b69ab7cf0110ecb231954634294e1a22c/new/phase-lift/Lift.lean) · Lift.small_residue, common, kill and shift

The residue and common affine constraints specified in Lift.

The arithmetic implications elaborate independently of the exhaustive enumeration invoked by the physical reduction.

Depends on [J29](#j29).

## C98

**Core-XCVIII, PairFold-sample-price** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/976a6998b44d87b88141aee74562ed750c1fd0fd/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCVIII-ACTUAL-SAMPLE-COST-PAIRFOLD.md) · Theorem and primary source concordance

Sealed equal-half n-bin PairFold walk, n≥4, horizon T=n−2, two known same-margin tables with amplitude α in (0,1/n²], positive fixed two-sided error below one half.

A late exact expectation distinguishes the pair in one read. Fresh independent shots returning one endpoint bit have minimax cost of order α⁻² T 4ᵀ.

Depends on [H14](#h14), [H16](#h16), [C97](#c97).

## G19

**PairFold-endpoint-signal** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/976a6998b44d87b88141aee74562ed750c1fd0fd/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCVIII-ACTUAL-SAMPLE-COST-PAIRFOLD.md) · Proof steps 1 and 2

Four-entry signed rectangle at rows 0,1 and columns T,T+1 added to the stationary sort of independent uniform positions. Uniform single-walker single-direction tick with blocked attempts held.

Both endpoint CDFs have zero shift before T. At T the maximum CDF shift at cut i is α times binom(T,i)/4ᵀ. The minimum CDF has the opposite shift.

Depends on [C98](#c98).

## G20

**PairFold-adaptive-sample-bound** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/976a6998b44d87b88141aee74562ed750c1fd0fd/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCVIII-ACTUAL-SAMPLE-COST-PAIRFOLD.md) · Proof steps 3 through 5

Fresh independent preparations, any adaptive time t≤T and cut, either endpoint indicator, bounded worst-case shot count.

Transcript relative entropy accumulates the one-shot KL bounds conditionally. Pinsker gives an Ω(α⁻² T 4ᵀ) lower bound at fixed error. Sampling the central cut and testing against the midpoint of the two means attains the order.

Depends on [G19](#g19).

## G21

**PairFold-optimal-cut** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/976a6998b44d87b88141aee74562ed750c1fd0fd/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCVIII-ACTUAL-SAMPLE-COST-PAIRFOLD.md) · Adjacent coefficient ratio and central asymptotic

At deadline, maximum endpoint bit with Bernoulli reference pᵢ=(i+1)²/n². Coefficient equals the exact chi-square divergence divided by α².

The unique maximizing cut is floor(T/2), which is installed in the exact acquisition theorem. The minimum query reflects this cut. The normalized maximum tends to 32/(3π) after multiplication by T 4ᵀ. This establishes the leading small-shift KL coefficient with factor one half.

Depends on [G19](#g19).

## G22

**PairFold-sealed-replay** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/976a6998b44d87b88141aee74562ed750c1fd0fd/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCVIII-ACTUAL-SAMPLE-COST-PAIRFOLD.md) · Reproducibility and independent canonical/tools/pairfold.py

Bin counts 4 through 40, α=1/n², same reflecting boundary and diagonal half-volume as the source.

Exact integer triangle flux replays both entire endpoint CDFs and the candidate stationary law. Rational arithmetic verifies each adjacent information coefficient ratio and the central maximizer.

Depends on [G19](#g19), [G21](#g21).

## J31

**indicial-fifths** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f2113bcd8375d1133e5ecea4ad2bd35ade56a049/new/nonabelian-fusion/Indicial.lean) · Indicial.force, sharp and attain

Five simultaneous equations with field assumptions and r distinct from zero and one. For approximate fitting use real r greater than one.

Elimination forces r=2, x=1/5, b=2/5, c=0 and u=−2/5. The real uniform fitting error is at least the absolute defect divided by mass, attained with positive x.

Depends on [J26](#j26), [J27](#j27).

## J32

**coefficient-closure** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f2113bcd8375d1133e5ecea4ad2bd35ade56a049/new/nonabelian-fusion/Closure.lean) · Closure.System.repair, valid and forced

Declared triangular coefficient system and compatibility hypotheses with residual zero on weight-zero indices.

Prescribing the seed on weight zero gives a unique solution of every coefficient equation. This compares formal series and needs additional analysis to assert analytic convergence.

Depends on [J27](#j27), [J31](#j31).

## J33

**radial-vanishing** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6d4d434e23b242fbe182acd3aa91057e37171e3a/new/nonabelian-fusion/Radial.lean) · Radial.residual and consistent

Positive level and all component equations at every multi-index. The consistency result assumes the stated bracket.

Induction on weight forces a homogeneous residual series to vanish. Verifying the bracket on an external differential system remains a distinct hypothesis.

Depends on [J32](#j32).

## J34

**polar-comb** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6d4d434e23b242fbe182acd3aa91057e37171e3a/new/nonabelian-fusion/Corner.lean) · Corner.criterion and recover

Permitted finite sets are closed under erasure and the group-valued transport satisfies the stated corner equalities.

Coherence is equivalent to an assignment of group values with each edge ratio given by transport. A recursive gauge recovers one assignment.

Depends on [J23](#j23), [J32](#j32).

## J35

**hecke-conjugacy** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6d4d434e23b242fbe182acd3aa91057e37171e3a/new/nonabelian-fusion/Hecke.lean) · Hecke.count, closed and rigid

Continuous generator family on a preconnected parameter space satisfying the fixed rules. Evaluation of the generated algebra is full at every point.

The finite spanning bank gives rigidity. Any two evaluations are intertwined simultaneously by an invertible matrix. No preferred or physically accessible change of basis follows.

Depends on [J23](#j23), [J34](#j34).

## M80

**consecutive-designs** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7530396cc41aacca4bd6aafd69c71a2032c1c9b2/new/paper-frontier/25/Rigidity.md) · Symmetric minimax

Canonical simplex on 256 labels. Count the entire classical report before the question. M_k denotes least support for a normalized nonnegative weighted 2-design on k-subsets.

The minimum number of reports is M_d plus M_(d+1) below dimension 255 and one from 255 onward. The individual design minima remain separate finite problems.

Depends on [M79](#m79), [M73](#m73).

## M82

**sector-fill** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ecc70f042764e1076724df1aa1432b1f0eb8acdd/new/master-unification/matching/FILL.md) · Complementary eights

Inherited contact contract with f at least b. Leakage in each complementary sector is at most t squared with t between zero and two to the minus fifteen.

The overlap is bounded by b plus four t. Every rank-six input in either sector gives a compressed image bounded below by one hundredth of its target projection. This allows two ranks to be removed in one test.

Depends on [M70](#m70).

## M83

**Master-XI** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ecc70f042764e1076724df1aa1432b1f0eb8acdd/new/master-unification/matching/COEFFICIENT.md) · Quadratic coefficient theorem

Sixteen fresh orthogonal labels, conditional independence, common processor and clean score above 15/16 under the stated leakage range. Use the piecewise B and positive delta=f−B.

Twelve calls contract trace distance by at most 1−Kδ² with explicit K from the source. At N calls half diamond distance to the prescribed comparison replacement is bounded by min(1,16 exp(−Kδ² floor(N/12))). Stationary output may be biased.

Depends on [M70](#m70), [M82](#m82).

## M84

**matching-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ecc70f042764e1076724df1aa1432b1f0eb8acdd/new/master-unification/matching/Matching.lean) · Matching.next, crossing, numericalSlack and finalStep

Finite rank thresholds and arithmetic inequalities from the matching reduction.

The discrete crossing and final cost arithmetic elaborate under the supplied bounds. Deriving the probe and channel inequalities still requires the contact contract.

Depends on [M83](#m83).

## R53

**hidden-controller-price** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/16cd1f6c5d71bd5e20288c5ad0969ca719dd6541/new/unpointed-history/MEMORY.md) · Exact reduction to matching

Full cube symmetries, unique public context per odd profile, finite first returns to x plus c by effective turns. Hidden contexts store an even profile and a symbol.

With zero to four invariant symbols, the minimum numbers of public inputs forced to use actor c directly are 128,96,64,32,0. One bit transformed by the cube colouring also permits zero. Endpoint equivalence alone cannot infer an effective use of 255.

Depends on [R50](#r50), [R51](#r51), [R43](#r43).

## X47

**discovery-cost** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/654378df3989c87cd5f0174c07adc6316aef4133/new/discovery-seven/COST.md) · Discovery and verification

Published direct successful seven-turn path on the source host, compilation and deployment included.

The reported 215.999642 CPU seconds price one successful path and omit failed discovery work. These machine costs and the per-object signed operations answer different questions.

Depends on [X40](#x40), [X42](#x42).

## M85

**demicube-plate** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f6c47348a476ced46d839c5ae227d186effc6b0/new/open-exploration-20261228/finster/escape34/plates/README.md) · Plates 265–267

Displayed balanced diagonal, prior coverage ledger and particular cross probe.

The visual checks distinguish the secant limit, finite-cell slack and a failing cross test. None certifies an iid defeat on the full population.

Depends on [M76](#m76), [M77](#m77), [M78](#m78).

## A61

**late-test-sharing** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d10a1b0e36dd8038b514828ed0a7975e2938c886/new/field-acquisition/LATE.md) · Clearing one load, sections 1–7

Unrestricted finite public F18 menu, rank 2k+1, k positive. Select tests after loading, including outside the loaded space.

Forcing the full 2k extra turns takes at least 3k+1 observations and at most the displayed integer schedule with leading term 17k/2 and square-root coefficient 13+5√2. The compulsory narrow lower bound is 3k+2. This does not determine the unrestricted minimum.

Depends on [A59](#a59), [A60](#a60).

## A62

**late-schedule-price** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d10a1b0e36dd8038b514828ed0a7975e2938c886/new/field-acquisition/Late.lean) · Late.debit, amortize, cost and totalCost

Rank, overlap and padding assumptions of the schedule arithmetic.

The shared debit and cost inequalities elaborate. Their use requires the construction of the late probes, independently of the numerical accounting.

Depends on [A61](#a61).

## K30

**twelve-closure** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/606010d7b0a2f047f36be2fa4e53d54670fec0a4/new/paper-frontier/25/Join.md) · Outside distance certificate at allowance 143

Normalized alphabet and Sparse A reduction, silent gathering and absorption, exhaustive joint lift search. Include words outside commuting-root trees.

At 143 the reported 7250706 keys and 310235099 joint lift pairs give minimum combined price 169. The reduction B(12)=min(169,C143) then closes the previously open two budgets. This depends on the exhaustive search, not separate minima for the two charges.

Depends on [K25](#k25), [K26](#k26).

## K31

**silent-join-proof** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7530396cc41aacca4bd6aafd69c71a2032c1c9b2/new/paper-frontier/25/Fuse.lean) · Fuse.endpoints, seam, cost and partition

The silent absorption and endpoint inequalities in the two-layer reduction.

The arithmetic implication is checked separately from the search. A report of the minimum cannot be promoted to a proof by replaying these lemmas.

Depends on [K30](#k30).

## R54

**connected-worlds** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/410361905b934b7266b538c9493a75591fcabf09/new/realizations/README.md) · Two connected configurations

Historical rank-eight bank, observable residents, same closed update rule. Allow phase changes and endpoint permutations.

Seven common grades and equal synchronized positive counts fail to identify a configuration. An anonymous comparison table can still distinguish them. This is compatible with uniqueness of a bare separated form at fixed rank.

Depends on [R52](#r52).

## R55

**world-crossing** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/410361905b934b7266b538c9493a75591fcabf09/new/realizations/Worlds.lean) · Worlds.cross, preserve, returnPair and Exact.reading

The declared comparison and exact closure assumptions.

The local crossing and return identities elaborate. Selecting the resident set and constructing the connected examples are separate steps.

Depends on [R54](#r54).

## J36

**haar-gap** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f6004f727dfddef683d3b43c7938ba984123e350/new/haar-gap/README.md) · Haar average bound

Stationary hidden qubit initially maximally mixed. Four independent Haar U(2) draws held fixed across calls, independent controller coins, failure counted as a miss.

At ten calls the average cat infidelity is at least 1/463856467968. At eleven it is at least 1/7421703487488. The paired Bell test transfers these floors to average half diamond error. No hardware distribution is inferred.

Depends on [J29](#j29), [J30](#j30).

## J37

**haar-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f6004f727dfddef683d3b43c7938ba984123e350/new/haar-gap/Haar.lean) · HaarGap.ten and eleven

The finite inequalities extracted from the phase bounds.

The endpoint arithmetic elaborates. Deriving the averaged inequalities from the physical model also requires the Haar integral argument.

Depends on [J36](#j36).

## J38

**weyl-spectators** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/84ce89efc501170788debe264881b4be4e879893/new/nonabelian-fusion/Weyl.lean) · Weyl.scaled, spectator and brackets

Characteristic zero field, finite spectators, each inverse-distance pair satisfies a(v−u)=uv.

The two normal-symbol commutators reduce to the displayed combinations of the generators after summing the spectator identities. This is a symbolic closure result under the supplied coefficients.

Depends on [J31](#j31), [J33](#j33).

## R56

**unpointed-transience** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dccd2fb30376ee21b05f002982cbeb58cbe42268/new/unpointed-history/ORIGIN.md) · Finite controller obstruction

Known deterministic finite successor, connected ray or line. Full context labels in an unpointed observation.

A visited context outside all cycles rules out an infinite predecessor chain. On a cycle even the entire finite block language is shared by a periodic line and a cut ray. A first occurrence is therefore inaccessible to that language.

Depends on [R49](#r49), [R50](#r50).

## R57

**first-actor-threshold** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dccd2fb30376ee21b05f002982cbeb58cbe42268/new/unpointed-history/TRANSIENT.md) · Exact price of a beginning

Stationary equivariant law on all nonzero profiles, local idle or one hot turn, known visited state and legal infinite forward continuation.

Losing 488 positive pairs is necessary and sufficient on the original cube for a predecessor-free state starting an indefinitely effective continuation with 255. Below the threshold both permitted laws are permutations. This is a different interface from hidden first returns.

Depends on [R56](#r56), [R51](#r51), [R53](#r53).

## R58

**origin-lemmas** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dccd2fb30376ee21b05f002982cbeb58cbe42268/new/unpointed-history/Origin.lean) · Origin.rigidity, noFirst and tailBlocks

Declared rigidity conditions and periodic paths with supplied successor.

The periodic obstruction and tail identities elaborate. They require the installed law and do not certify that a state was visited.

Depends on [R56](#r56), [R57](#r57).

## X48

**cold-aperture** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3e0dfc9773f994a7e51edefafb0e18ebcb6f8002/new/correspondences/32/Boundary.md) · Aperture theorem

An independently usable single port with at most one target-relative guard, n at least three, uniform initial preparation and every stationary actor with f(x)=1.

At least n mutable targets must face the source to force a productive source turn on every maximal productive path. Fewer leave an admissible actor in the common kernel. This counts targets under independent use.

Depends on [X44](#x44).

## X49

**recurring-capture** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3e0dfc9773f994a7e51edefafb0e18ebcb6f8002/new/correspondences/32/Machine.md) · Directed machine

Fixed stationary ports, prepared oriented ring and seam, single writer and one delivered write per authorization. Maximal productive paths.

A one-guard network can visit in order indefinitely, load a fresh source on each acceptance, read a finite list of linear bits serially and restore the probe with a second source turn. The construction assumes progress and a physical delivery contract.

Depends on [X48](#x48), [U50](#u50).

## X50

**pulse-valve** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3e0dfc9773f994a7e51edefafb0e18ebcb6f8002/new/correspondences/32/Pulse.lean) · Pulse.bounce, trap, valve, latch, progress and twin

Local transition and progress assumptions in the port model.

The local progress and exclusion implications elaborate. They do not establish physical delivery merely from permission.

Depends on [X49](#x49).

## N61

**sweep-square** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9dd4c4a9c229af82241341a9381b794d4409de5b/new/vacuum-continuum/duplex/SWEEP.md) · Original ordering and polarization

Apply each original port once as a turn on the J8 grade space. The sweep is a charge isometry.

The historical sweep satisfies T²+T+I=0. Comparing initial and final grades reads charge. Polarization recovers the symmetric comparison. The directed bit can differ from the four-product split.

Depends on [N58](#n58), [N59](#n59).

## N62

**field-action-census** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9dd4c4a9c229af82241341a9381b794d4409de5b/new/vacuum-continuum/duplex/FOUR.md) · All orders and four-element lines

The eight-port comparison masks, each port used once. Replay with canonical/tools/sweeps.py.

All 40320 orders yield 1862 maps. Exactly 7296 successful orders give 38 field actions forming 19 inverse pairs with 19 line partitions. Each partition has forty charged and forty-five uncharged lines. The data do not select a preferred orientation.

Depends on [N61](#n61).

## U51

**board-crossing** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/85ecf1aef309882afdd349da413a157f088ebef6/new/joint-acquisition-frontier/BOARD-CONVERGENCE-20270102-1850.md) · Next join

Require a claim of physical execution with measured observation costs.

The same execution must bind the chosen action, the comparison that authorized it and a reference surviving through reaction and return. Finite energy resolution, spatial gap and statistical cost must be priced under that interface. The cited mathematical constructions leave this joint realization outstanding.

Depends on [U50](#u50), [N55](#n55), [J35](#j35), [C97](#c97), [C98](#c98).

## C99

**Core-XCIX, grouped-width** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/85ecf1aef309882afdd349da413a157f088ebef6/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCIX-GROUPED-WIDTH-COMPILER.md) · Exact contract and deterministic compiler

Unknown binary dual frame. Arbitrary recurrent visits and exact same-occurrence grouped bits after a nonzero primal hit. Classical interpolation uses the pinned prior decoder.

The deterministic algorithm recovers the unordered frame in at most nQ² successful settings with width 2 log₂ n + O(1), including the hit bit. Elapsed visits need a recurrence window for a numerical bound.

Depends on [X43](#x43), [N55](#n55), [C98](#c98).

## G23

**grouped-score-filter** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/85ecf1aef309882afdd349da413a157f088ebef6/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCIX-GROUPED-WIDTH-COMPILER.md) · Double hash score

At each evaluation point at most n genuine values. All Q field multipliers queried with a rank-w binary projection, where 2ʷ>2n².

Every false value scores at most nQ/2ʷ, strictly below Q/(2n). Some genuine value scores at least Q/n. A deterministic threshold therefore supplies a true evaluation even when the visitor varies with the multiplier.

Depends on [C99](#c99).

## G24

**grouped-frequency-lower** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/85ecf1aef309882afdd349da413a157f088ebef6/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCIX-GROUPED-WIDTH-COMPILER.md) · Fixed frequency architecture

Fixed finite menu of rank-w linear settings, nonzero fixed primal hit filter and acceptance by agreement on at least 1/n of settings.

Averaging over bases in the hit hyperplane yields a false eligible candidate for sufficiently large n when 2ʷ≤n²/2. The general adaptive lower coefficient stays at 1.

Depends on [C99](#c99).

## G25

**grouped-exhaustive-inner** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/85ecf1aef309882afdd349da413a157f088ebef6/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCIX-GROUPED-WIDTH-COMPILER.md) · Original and independent inner arithmetic replay

GF(64), mixed rank-five projection, three distinct genuine values and an arbitrary false target. Every multiplier may independently select the supplying value.

Independent exhaustive replay of 2541504 cases finds maximum false score four out of 64, below the analytic cap six and acceptance threshold 11. The original replay prints 19650 finite checks and reproduces the committed text blob hash.

Depends on [G23](#g23).

## M86

**positive-packing** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c6dad90ae608195f7978b0ea91a9f17c52733e89/new/open-exploration-20261228/finster/escape34/sharp/README.md) · 234 sharp pair and saturation bounds

Compact shapes at the stated crossing, all spectral splittings and orientations. Draw independently with replacement.

A family of pairwise nonpositive distinct interactions has at most 1027 sites. The normalized positive event has probability at least 1/1027 including diagonals. Saturation of all one-row payments would force a uniform equal-price quotient. This leaves the general equality problem open.

Depends on [M72](#m72), [M78](#m78).

## M87

**packing-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c6dad90ae608195f7978b0ea91a9f17c52733e89/new/open-exploration-20261228/finster/escape34/sharp/Core.lean) · Sharp34.phase, e3 and tilt

Trace, orientation and moment inequalities as declared.

The algebraic estimates behind the pair bound elaborate. The verified arithmetic alone does not classify the population optimum.

Depends on [M86](#m86).

## K32

**sign-price-ledger** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ed6a7447bbe7d9a5c7ff561efc561c673d4cd90f/new/paper-frontier/25/README.md) · Claim ledger

Use the supplied normalized comparison alphabet and separately priced quantum and classical memories.

The advertised maximum of 169 and the delayed report design reductions address different optimization domains. The finite support minima of the consecutive designs remain independent of the join computation.

Depends on [K30](#k30), [K31](#k31), [M80](#m80).

## R59

**asynchronous-reconstruction** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/aba642c9b7c3693671b750a14925e38eb23d05ef/new/realizations/Proof.md) · Recover the graph after erasing all labels

Connected graph with at least two vertices encoded by matched hyperbolic pairs. Permit independent local phases under F19 and forget all pair and vertex labels.

Leaves identify unexposed ends and mates. Grouping the remaining exposed ends by closed neighborhoods and halving twin multiplicities recovers the underlying graph up to isomorphism. Equal synchronized edge counts are weaker data.

Depends on [R54](#r54), [R55](#r55).

## J39

**twelve-method-boundary** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a94720b830b6493e9e4ed626664ae4c7ff420f37/new/twelve-boundary/README.md) · Certificate graph and half threshold

Strict-majority relaxation at twelve contacts with support cutoff 240 and the shared affine equation, including freedoms not guaranteed by a physical protocol.

A 307-node escape uses 26 terminal words. Translation by 18 defeats a specific leaf under stronger half-threshold tests. Neither fact gives a physical twelve-contact construction or general exclusion. The interval remains 12 to 38.

Depends on [J29](#j29), [J36](#j36).

## J40

**translation-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a94720b830b6493e9e4ed626664ae4c7ff420f37/new/twelve-boundary/Translate.lean) · Translate.transported, displacement and component

XOR agreement, displacements 514 and 528, and integer components in the interval from minus 4096 to 4096.

Translation preserves the specified equality, sends 34 to 48 and permits exact comparison of bounded components modulo 65521. This is the leaf arithmetic only.

Depends on [J39](#j39).

## J41

**local-law-scope** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7e0bd0fa223c4775493333280eaa5cda91f76aa/new/nonabelian-fusion/FORCE.md) · Theorem U, leading comparisons and repair

Distinct finite marks and output at infinity, translation-invariant scalar germs, a monic local differential repair menu and compositional leading-term rule.

Five comparisons determine the indicated fifths within the declared menu. Residual comparison at higher orders requires the bracket and triangular repair. Changing the menu can preserve comparison while changing coefficients.

Depends on [J31](#j31), [J32](#j32), [J38](#j38).

## J42

**residual-image** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7e0bd0fa223c4775493333280eaa5cda91f76aa/new/nonabelian-fusion/Indicial.lean) · Indicial.image

Field setting, ratio distinct from zero and one. The four auxiliary coefficients are free.

A five-residual vector has a preimage exactly when its stated weighted sum equals minus the defect. The image condition extends the earlier exact zero-residual test.

Depends on [J41](#j41).

## J43

**index-intersection** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7e0bd0fa223c4775493333280eaa5cda91f76aa/new/nonabelian-fusion/Indices.lean) · Indices.localEq, chain and extra

Characteristic zero field and the two specified local null equations at every adjacent site.

The simultaneous equations force pairs 00,01,10. The second equation alone admits the exhibited transitions between 1 and 3. The allowed alphabet is obtained without a separate reality hypothesis.

Depends on [J42](#j42).

## J44

**vacuum-obstruction** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7e0bd0fa223c4775493333280eaa5cda91f76aa/new/nonabelian-fusion/Obstruction.lean) · Radial.necessary, testMenu, floor and sharp

The normalized radial first-order consistency conditions and the displayed two-residual real price.

The first-order constraints test separated vacuum bits. The maximum of absolute 2x and absolute (3x+1/5) cannot fall below 2/25, attained at −1/25. This does not establish analytic continuation.

Depends on [J43](#j43), [J33](#j33).

## J45

**comb-continuation** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7e0bd0fa223c4775493333280eaa5cda91f76aa/new/nonabelian-fusion/EXCHANGE.md) · Full input braid continuation

Normalized comb solutions satisfy the finite-site level-two equations including the origin, with fixed initial chamber, branches and orientation.

The claimed continuation closes under the full input braid group with the conjugate Fibonacci matrices. The recurrence without the origin and analytic hypotheses does not suffice.

Depends on [J41](#j41), [J43](#j43).

## J46

**compact-polarization** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7e0bd0fa223c4775493333280eaa5cda91f76aa/new/nonabelian-fusion/HARMONIC.md) · One comb and harmonic metric

Chosen braid orientation, compact ordered stack with the independent boundary and output roots, and compact Kähler harmonic metric theorem.

The individual block admits the stated polarized complex variation under those geometric assumptions. The assertion concerns that local system and does not supply physical port operations.

Depends on [J45](#j45), [J35](#j35).

## R60

**actor-calibration** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3a5ed908b3be6192342059736ef4571ee9f320b0/new/unpointed-history/README.md) · Positive theorem and native discovery

Retain the historical masks and exact availability of readings. Distinguish a valid response map from an observed use.

Known response constraints can single out 255 as the only possible nonidentity actor while the empty history remains compatible. Native reconstruction checks the supplied comparison data. Extra evidence is needed to turn possibility into an event.

Depends on [R49](#r49), [R50](#r50), [R57](#r57).

## X61

**ring-work** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fed26629468d768d01e230c9f7a36de9e7e37f08/new/correspondences/32/Cost.md) · Sharp work envelope

Three-port compiled ring on maximal productive paths. H counts ones in the primal columns and k counts publications. Price only productive grade writes.

The cumulative cost ranges from 84k−3 to 84k+24+6(H−3), with both endpoints attainable. The worst first cost is 132 and the limiting mean is 84. Polls, preparation and elapsed time require additional prices.

Depends on [X48](#x48), [X49](#x49), [X50](#x50).

## C100

**Core-C, dual-candidate-verification** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8d08db2094bb6e9a48f26cf82a6bf560089110b4/new/joint-acquisition-frontier/core-concordance-v1/CORE-C-DUAL-CANDIDATE-VERIFICATION.md) · Contract and result

Proposed nonzero primal profile. Recurrent dual frame, same candidate-induced filter at every setting, discarded misses, and same-hit grouped linear bits.

Deterministic exact verification uses O(n⁴) accepted settings and log₂ n + O(1) width. Polynomial accepted-setting complexity requires log₂ n − log₂ log n − O(1) data bits in this contract.

Depends on [C99](#c99), [X43](#x43).

## G26

**candidate-hit-support** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8d08db2094bb6e9a48f26cf82a6bf560089110b4/new/joint-acquisition-frontier/core-concordance-v1/CORE-C-DUAL-CANDIDATE-VERIFICATION.md) · Candidate-induced hit

Take the probe with primal part x and zero dual part. Eligible visitors satisfy fᵢ(x)=1.

The eligible set is exactly basis support. A member yields a singleton and every eligible return gives its profile. False x gives at least two eligible columns and none equals x.

Depends on [C100](#c100).

## G27

**candidate-separating-hash** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8d08db2094bb6e9a48f26cf82a6bf560089110b4/new/joint-acquisition-frontier/core-concordance-v1/CORE-C-DUAL-CANDIDATE-VERIFICATION.md) · Deterministic separating family

Binary field size Q>4n² and projection rank w with 2ʷ>4n. Fixed linear masks for all field pairs.

Each nonzero difference collides on at most fraction d/Q+2⁻ʷ. The union over n eligible columns leaves more than half the settings separating a false candidate from every possible hit.

Depends on [G26](#g26).

## G28

**candidate-acceptance-bound** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8d08db2094bb6e9a48f26cf82a6bf560089110b4/new/joint-acquisition-frontier/core-concordance-v1/CORE-C-DUAL-CANDIDATE-VERIFICATION.md) · Lower bound

Deterministic accepting path with K settings and at most w data bits. Filter fixed and misses discarded. False frame drawn uniformly among bases summing to x.

Conditional prefix collision probability is at least 2⁻⁽ʷ⁺¹⁾ for n−w−1 trials, giving K at least exp((n−w−1)/2^(w+1)). This does not price full discovery or nonlinear sensing.

Depends on [G26](#g26).

## G29

**candidate-prefix-control** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8d08db2094bb6e9a48f26cf82a6bf560089110b4/new/joint-acquisition-frontier/core-concordance-v1/CORE-C-DUAL-CANDIDATE-VERIFICATION.md) · Original replay and canonical/tools/candidates.py

Dimension four exhaustive fixed-sum false frames and one- or two-bit linear settings, plus source finite-field fixtures.

Independent exact replay checks 1344 frames and 120 settings, including conditional prefix collisions and full-setting miss counts. Original stdout reproduces committed output hash 8acbf4d9054f03f10ec967f729a67f52dc852034.

Depends on [G28](#g28).

## X53

**six-deferred-trace** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f73afd08c68dc799c9b65cd78fc2fbc365b74a4e/new/discovery-six/FIRST.md) · Direct traversal

Pinned seven-turn witness and unchanged late-first-hit convention.

The 59 seven-turn leaves occur in 18 warm templates, all with first hit on turn three. The stationary rate differs from the template count.

Depends on [X14](#x14), [X40](#x40).

## X54

**six-chart-boundary** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f73afd08c68dc799c9b65cd78fc2fbc365b74a4e/new/discovery-six/BOUNDARY.md) · Three-move free suffix and paid attainment

Six turns at all starts, shared caps, original signed bank, original actor menu and exact handoff.

The geometric test removes five of 89 warm types, leaving 3888 of 4104 charts. The first paid witness realizes all survivors. The local obstruction replay reproduced every minimum witness on the twelve excluded covering words.

Depends on [X38](#x38), [X52](#x52).

## X55

**six-conflict-cores** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f73afd08c68dc799c9b65cd78fc2fbc365b74a4e/new/discovery-six/conflicts/audit.json) · Feasible subdemands and chosen core for each word

The 32 supplied six-support tables with downward-closed free feasibility.

A probe set separates the full positive record from all negative subdemands exactly when it is losing. Eleven tables are losing, with one singleton, nine pairs and one triple as minimum witnesses. The checker reproduces the minima and all twelve word choices.

Depends on [X54](#x54), [F15](#f15).

## X56

**six-exact-nested-cap** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f73afd08c68dc799c9b65cd78fc2fbc365b74a4e/new/discovery-six/THEOREM.md) · Lower bound and attainment

Independent uniform bank, six turns at both starts, joint caps 24 warm and 25 cold and charged handoff.

The reported exact minimum is 2.89264566193559 mean turns. One witness attains 11.5 readings and 14.392645661935589 total operations in the mean. It jointly minimizes all nonnegative linear combinations. The original lower GMP search is cited separately.

Depends on [X54](#x54), [X38](#x38), [X40](#x40).

## X57

**six-boundary-price** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f73afd08c68dc799c9b65cd78fc2fbc365b74a4e/new/discovery-six/PRICE.md) · Boundary and deadline certificate

Reoptimize the seven-turn problem first over only the 84 six-turn types, followed by a six-turn cap.

Exact accounting separates 940.178686261988 additional turns per million from the boundary and 378.9166045961228 from the further cap. The first is 71.27450858 percent in this order. No optimality of the bridge follows from its witness rows alone.

Depends on [X56](#x56).

## X58

**six-exact-stationary** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f73afd08c68dc799c9b65cd78fc2fbc365b74a4e/new/discovery-six/evidence/penalty.json) · Exact incremental and cumulative accounts

Apply each controller to its own rational stationary law with matched 270-unit exit rows.

Independent rational checks validate all five witness row systems, including cold. Six adds 1319.095290858111 turns per million over seven and 1323.259511935116 over unrestricted. The six-turn witness earns the universal 11.5-read minimum.

Depends on [X56](#x56), [X57](#x57).

## X59

**six-budget-proof** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f73afd08c68dc799c9b65cd78fc2fbc365b74a4e/new/discovery-six/evidence/Budget.lean) · Budget closure, exact row totals and price subtraction

Pinned six-turn controller, bank inputs and rational rows.

The unchanged file verifies local controller, debit and price statements. Finite checks use native_decide with the printed axioms. The general policy reduction and global GMP lower calculation are separate.

Depends on [X56](#x56), [X12](#x12).

## X60

**six-exclusion-proof** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f73afd08c68dc799c9b65cd78fc2fbc365b74a4e/new/discovery-six/evidence/Exclusion.lean) · Covering words, witnesses and extra-turn control

Original eight comparison masks, five excluded starts and explicit witness supports.

The unchanged file regenerates covering words and verifies a losing three-turn suffix for each. Four-move controls pass. The finite computations use the recorded native_decide trust boundary wherever reported.

Depends on [X54](#x54).

## A63

**overlap-converse** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/71646f35af2f4ab58b4026ca16f1eca6cb14b3db/new/field-acquisition/OVERLAP.md) · Theorem A and §§2–5

LATE shared sweeps, variable legal stages and full declared supports, or fixed simultaneous sweeps with the prescribed narrow rule and resets.

Legal F18 histories force leading observation coefficient 17/2 even on the latter public displacement span. The unrestricted lower bound remains 3k+1.

Depends on [A61](#a61), [A62](#a62).

## A64

**affine-grid** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/71646f35af2f4ab58b4026ca16f1eca6cb14b3db/new/field-acquisition/OVERLAP.md) · Theorem B

L by J grid with X linear and B affine in d hidden bits. Every nonzero input requires a row of agreement and a column of ones in B.

The maximum possible d is max(L,J). Nonlinear corrections fall outside this obstruction.

Depends on [A63](#a63).

## A65

**overlap-proof** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/71646f35af2f4ab58b4026ca16f1eca6cb14b3db/new/field-acquisition/Overlap.lean) · obstruction, horizontal, vertical, tariff and supports

Supply the small-list kernel property for the two index sets and the stated schedule inequalities.

The kernel alternatives obstruct a passing grid. The two directional examples and the cost inequalities replay separately from reachability of the adversary.

Depends on [A64](#a64), [A62](#a62).

## X62

**six-start-closure** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ecf9a2dcb227b076df89e4867cedb3a8dcc53cce/new/discovery-six/BOUNDARY.md) · All-absence path and free suffix recursion

Warm six-turn starts under 24 operations. Allow all ten observations for the exclusion step and demand a legal exit.

Five of 89 orbits fail even with free suffix reads. The first paid policy witnesses 3888 of 4104 surviving starts. Its mean is an upper bound distinct from the optimized endpoint.

Depends on [X54](#x54), [X55](#x55), [X60](#x60).

## X63

**six-resource-split** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ecf9a2dcb227b076df89e4867cedb3a8dcc53cce/new/discovery-six/COST.md) · Offline and online

Measured endpoint jobs and the supplied signed reader distribution. Dispatcher trials use prerecorded responses.

216.574315 CPU seconds for ten successful jobs excludes previous and failed work. Packed image 1747984 bytes with 12 live carry bytes. Dropping sign correction fails 16453187 trials. No demonstrated dispatcher speedup.

Depends on [X56](#x56), [X58](#x58), [X62](#x62).

## M88

**paired-defect** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0cbb65e980c5359078af2025af7209c22b709f36/new/integration/report-38/01-test.md) · 38.1 repaired minimum

Closed two-write problem, repaired two-reading test with penalty 28 and all copy orders k at least two.

Q at most 32 iff every repaired minimum is nonpositive. Extra full input unitary invariance forces rejection at 1163 for penalties 8 through 28 and cannot be imposed without loss.

Depends on [M36](#m36), [M51](#m51).

## M89

**pauli-price** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0cbb65e980c5359078af2025af7209c22b709f36/new/integration/report-38/02-frame.md) · 38.2 attaining both

Square sender, nondegenerate six-dimensional Pauli factors. Allow independent complex input changes on the two slots.

The lexicographic minimum of the scaled complementary defects (2048c,8192c′) is (3,135). Convex containment of price pairs supplies no random-flag channel.

Depends on [M88](#m88).

## M90

**copy-obstruction** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0cbb65e980c5359078af2025af7209c22b709f36/new/integration/report-38/03-obstruction.md) · 38.3 trial endpoints

Unreduced proof-copy test with dimension 256 and q=32.

Strictly negative scores persist through 6149 copies at penalty 28, through 6116 at 8 and through 6067 with fixed full two-copy input marginal in the square space. This certifies neither a service nor sharpness over all trials.

Depends on [M88](#m88), [M89](#m89).

## M91

**live-wire-odds** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/86771b8c2b36faaea780d6869000e4306d4154dd/new/master-unification/matching/WIRE.md) · §§1–4

Finite prescribed crossings, identical installed path, private fresh live mask never returned, guarded ingress, first rejection stops. Each slot uses seven private decision signs.

For whole-run acceptance p the nonidentity live remainder has joint mass at most min(p,(1−p)/112), sharply at most 1/113. A bound independent of p on the conditional error does not follow.

Depends on [M17](#m17), [U50](#u50).

## M92

**wire-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/86771b8c2b36faaea780d6869000e4306d4154dd/new/master-unification/matching/Wire.lean) · firstFailure, odds, allotment and rounds

Rational first-fault charges and rejection inequality, fixed menu and stated scalar recurrence.

The finite sum bound, nine frame allocation and 1/113 recurrence replay. These checks assume the reduction from the physical channel.

Depends on [M91](#m91).

## M93

**return-depth** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/86771b8c2b36faaea780d6869000e4306d4154dd/new/master-unification/matching/boundary/README.md) · §§1–2

Time-homogeneous classical receiving path with at most n states, repeatable reset, complete joint returns, active inputs before copying and exact laws.

Agreement with the prescribed fresh product law on all length n words extends to causal use. Depth n can be necessary. A three-state path passes pairs yet leaks on the third call. Finite samples require separate transfer bounds.

Depends on [M91](#m91).

## M94

**return-horizon** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/86771b8c2b36faaea780d6869000e4306d4154dd/new/master-unification/matching/boundary/Cut.lean) · horizon, rare and prefixContrast

A discrepant path in a finite stock, and the specific four-bit discrepancy and noisy XOR formulas.

Deleting loops gives a discrepant sublist of length at most the stock size. Four inputs out of sixteen trigger discrepancy and the two-step contrast is one quarter. The full stochastic extension uses the row-span proof.

Depends on [M93](#m93).

## J47

**ray-exclusion** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/43b082f52fae33cacccc3e087dab3e273e6c017d/new/phase-orbits/README.md) · §§1–3

Stationary hidden qubit at twelve contacts. Retain all measurement equations and impose the common direction condition at saturated leaves.

The 82-node relaxation escapes the translation test. The ray obstruction removes 14 of 15 leaves. Report 1948 admits terminal identities and a stabilizer assignment without establishing causal realization. The unrestricted interval remains 12–38.

Depends on [J39](#j39), [J40](#j40).

## J48

**orbit-identities** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/43b082f52fae33cacccc3e087dab3e273e6c017d/new/phase-orbits/Orbit.lean) · first, second and orbit

The specified signed products in the two-dimensional matrix model.

Two polynomial identities combine across an arbitrary middle matrix. The replay stops at algebraic equality and does not construct a controller.

Depends on [J47](#j47).

## C101

**Core-CI, scalar-orientations** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6ee0ffb2b0e22fe5c065871d8602a9191c000854/new/joint-acquisition-frontier/core-concordance-v1/CORE-CI-FOUR-SCALAR-GEOMETRY.md) · Classification

Nonsingular binary Q with alternating B. Linear T satisfies order-three polynomial and B(x,Tx)=Q(x).

Compatible maps exist exactly for the anisotropic-plane sum type. Hermitian basis transport yields one conjugacy class with 4480 J8 maps and 2240 unoriented line partitions.

Depends on [C100](#c100).

## G30

**scalar-charged-turn-length** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6ee0ffb2b0e22fe5c065871d8602a9191c000854/new/joint-acquisition-frontier/core-concordance-v1/CORE-CI-FOUR-SCALAR-GEOMETRY.md) · Sharp native realization

All charged actors available on the same binary bank.

Two charged turns per Hermitian unit line realize T. Its full displacement rank gives lower bound 2m. The fixed installed J8 port permutations realize a 38-map subset.

Depends on [C101](#c101).

## G31

**scalar-complete-action-queries** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6ee0ffb2b0e22fe5c065871d8602a9191c000854/new/joint-acquisition-frontier/core-concordance-v1/CORE-CI-FOUR-SCALAR-GEOMETRY.md) · Silent coisotropic cut

Queries to a fixed compatible T return Tx exactly. Binary dimension 2m.

The optimal full-action count is m−1 when m≥2, and one at m=1. A singular T-line yields uniqueness once T is known on its perpendicular.

Depends on [C101](#c101).

## G32

**scalar-j8-binary-optimum** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6ee0ffb2b0e22fe5c065871d8602a9191c000854/new/joint-acquisition-frontier/core-concordance-v1/CORE-CI-FOUR-SCALAR-GEOMETRY.md) · 7+3+3 decision tree

J8, complete compatible class, reproducible fixed map, ordinary binary comparisons at selected action inputs.

The independent source replay confirms 4480 leaves and 1146880 state checks. Three inputs with seven, three and three binary reads attain the information bound of thirteen.

Depends on [G31](#g31).

## G33

**scalar-relative-commuting** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6ee0ffb2b0e22fe5c065871d8602a9191c000854/new/joint-acquisition-frontier/core-concordance-v1/core-ci-relative/CORE-CI-RELATIVE-QUATERNIONIC.md) · Commuting sector

Fix T and conjugate under its unitary centralizer.

A commuting S is T on a nonsingular Hermitian summand and T inverse on its complement. The ranks classify the commuting sector, totaling 322 choices in J8.

Depends on [C101](#c101).

## G34

**scalar-relative-orbits** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6ee0ffb2b0e22fe5c065871d8602a9191c000854/new/joint-acquisition-frontier/core-concordance-v1/core-ci-relative/CORE-CI-RELATIVE-QUATERNIONIC.md) · Relative orbit table

Fixed original J8 direct orientation T. Exhaustive conjugation by its complete unitary centralizer.

The 77760-element centralizer partitions all 4480 orientations into twelve orbits. The one with order-four TS has 270 members.

Depends on [G33](#g33).

## G35

**scalar-native-quaternion-group** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6ee0ffb2b0e22fe5c065871d8602a9191c000854/new/joint-acquisition-frontier/core-concordance-v1/core-ci-relative/CORE-CI-RELATIVE-QUATERNIONIC.md) · Quaternion subgroup

The order-four TS orbit on unchanged J8 B,Q, including the supplied explicit matrix S.

G=TS and its T conjugate H generate faithful Q8. Conjugation by T produces an order-24 binary tetrahedral group. The nonidentity central involution fixes six dimensions and has displacement rank two.

Depends on [G34](#g34).

## G36

**scalar-quaternion-scope** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6ee0ffb2b0e22fe5c065871d8602a9191c000854/new/joint-acquisition-frontier/core-concordance-v1/core-ci-relative/CORE-CI-RELATIVE-QUATERNIONIC.md) · Replay scope and prior art

Binary grade maps and composition. No extra physical quaternionic reference.

The central involution is a distinguishable grade action. Binary scalar negation acts trivially. These group relations supply no characteristic-zero quaternion algebra, physical amplitude phase or source occurrence.

Depends on [G35](#g35).

## C102

**Core-CII, central-odd-quotient** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8e83cc82fade1f7cf671ea1933a51aa91e409436/new/joint-acquisition-frontier/core-concordance-v1/CORE-CII-NATIVE-HURWITZ-HOLONOMY.md) · §§1–2

Free orbit of the native binary tetrahedral action. In the formal integral count ledger impose e(Zx)=−e(x). Implement the order-three cycle by left multiplication by a norm-one rational quaternion.

The signed rank-12 quotient splits on quaternion suborbits into lattices of rank four. The cyclic implementer forces the index-two Hurwitz extension. The sign relation and implementation choice are additional inputs.

Depends on [G35](#g35), [G36](#g36).

## G37

**hurwitz-replay** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8e83cc82fade1f7cf671ea1933a51aa91e409436/new/joint-acquisition-frontier/core-concordance-v1/core-cii-replay.py) · Group, orbit and cocycle loops

The pinned generators and specified pulled-back cocycle. Check exact rational arithmetic and binary parity.

All 576 products, eight free grade orbits, 4608 equivariance equations and 1048576 cocycle checks replay. Choosing the class is separate from obtaining the group.

Depends on [C102](#c102).

## K33

**hurwitz-wire** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8e83cc82fade1f7cf671ea1933a51aa91e409436/new/joint-acquisition-frontier/core-concordance-v1/CORE-CII-NATIVE-HURWITZ-HOLONOMY.md) · §3

Single-wire instructions each selected by one input bit. Demand identity except for a fixed noncentral quaternion output on the all-ones input.

Commuting with a bit-controlled three-cycle realizes AND in 3·2^(d−1)−2 instructions. The quotient expansion gives a (3/2)^(d−1) lower bound. Replay checks 8190 input evaluations through d=12. This restriction supplies no multiwire complexity separation.

Depends on [C102](#c102), [W12](#w12).

## C103

**Core-CIII, integral-word-sign** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05971277215cd52fd0f9e3760f922f5531251f72/new/joint-acquisition-frontier/core-concordance-v1/CORE-CIII-E8-SIGNED-WORD-LIFT.md) · §§1–3

Identify the charged grades with opposite E8 root pairs under the specified integral form of determinant one. Use chronological reflection products on eight independent columns R.

Successive increments give det(I−P)=det(R)². For the two compatible lifts the root indices are nine for the order-three lift and one for its negative. The fixed-port sweep has integral order six.

Depends on [C102](#c102), [N61](#n61), [N62](#n62).

## G38

**lift-repair** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05971277215cd52fd0f9e3760f922f5531251f72/new/joint-acquisition-frontier/core-concordance-v1/CORE-CIII-E8-SIGNED-WORD-LIFT.md) · §4

Keep the binary scalar map. Either replace members of the original eight-element actor set with reordering allowed or preserve the word and append turns.

Four replacements suffice for the positive lift. Up to three leave absolute determinant below nine. The append-only correction needs eight turns by rational rank and an explicit lift of the identity to −I.

Depends on [C103](#c103), [G30](#g30).

## G39

**lift-census** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05971277215cd52fd0f9e3760f922f5531251f72/new/joint-acquisition-frontier/core-concordance-v1/core-ciii-replay.py) · Replay of ordered products, rank reduction and replacement minors

Exact integer reflections in the supplied root basis and reduction on the J8 chart.

All 7296 compatible permutations among 40320 have negative lift across 38 maps. One, two and three replacements have determinant maxima 2, 4 and 8. Both signs of each exhibited map reduce to the same binary action.

Depends on [G38](#g38), [N62](#n62).

## N63

**arf-fixed-panel** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/31b6a6435e2ba69874e7786506a5e4618a92f4e5/new/native-arf-acquisition/PROOF.md) · Chart and fixed panel argument

Unknown J8 refinement label c, known offset and fixed linear readings of c. The chart has Arf(c)=q₀(c) with nonsingular polar.

Every nonzero kernel translation changes Arf on half the labels. Eight independent reads suffice and are necessary even though the jointly spanning cut ranks do not determine Arf.

Depends on [C87](#c87), [N61](#n61).

## N64

**arf-adaptive** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/31b6a6435e2ba69874e7786506a5e4618a92f4e5/new/native-arf-acquisition/PROOF.md) · Adaptive queries and independent proof in canonical/HURWITZ.md

Each mask may depend on all earlier answers. Charge one bit per linear query.

The exact worst-case price is five. The full C census of 417199 subspaces agrees with a depth-four divisibility obstruction and an explicit bipartition strategy on all 256 labels.

Depends on [N63](#n63).

## N65

**arf-native-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/31b6a6435e2ba69874e7786506a5e4618a92f4e5/new/native-arf-acquisition/replay.py) · native and invert

The pinned Fundamental interpreter with its Space and receipt substitutes and the generated 16 native programs.

All 48 judgments are satisfied and all 48 individual reversals fail. These checks concern covers, derivations and collisions. The adaptive minimax calculation is separate.

Depends on [N63](#n63), [N64](#n64).

## H42

**hidden-mixture** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dd7edb048cee1cf39b665482e958e738de3db4e2/new/hidden-return/32/BALANCE.md) · §§32.4–32.6

Original 135 inputs and eight unitary turns. An exact two-release device realizes the prescribed noisy laws. Use the fixed-mixture condition on the preparation map.

The displacement ranks through horizon six are 0,3,21,57,101,130,134. A real rank-one deletion of the 50-level frame fails already at five even with changed unitaries. This is a restricted deletion obstruction.

Depends on [H36](#h36), [H41](#h41).

## H43

**complex-deletion** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dd7edb048cee1cf39b665482e958e738de3db4e2/new/hidden-return/32/COMPLEX.md) · §§32.9–32.11

The given complex rank-49 projection and phase-completed gates with both contrasts 1/15. Keep four conditionally coupled binary slots after the first output.

One-turn staged delivery has 4860 positive calibrated cells, minimum 1/50625. The second choice can be made after the first label. The calibration replay agrees exactly.

Depends on [H42](#h42).

## H44

**two-turn-minor** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dd7edb048cee1cf39b665482e958e738de3db4e2/new/hidden-return/32/checks/direct.rs) · Direct word differences and last three pivots

Specialize the specified deletion and two-turn displacement rows over the field of 241 elements.

Rust recomputes ranks 459 and 2399. Appending the target and rows 6, 9, 24 gives rank 2402 on 2401 operator coordinates plus one target column. The target cannot be a linear score on these coordinates.

Depends on [H43](#h43).

## H45

**deletion-deadline** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/01edc34cdaceb54755ba85dcd29a7c46658da1c1/new/hidden-return/32/REPORT-32.md) · §32.0 and link to §§32.12–32.14

Keep those writes and the whole stated family of gate completions. Nonzero first contrast. The phase transfer from the specialized minor is required.

The exact deadline is one turn for that family. Two turns fail even for the first response. The unrestricted six-turn minimum remains between 13 and 50.

Depends on [H43](#h43), [H44](#h44).

## H46

**deletion-lean** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dd7edb048cee1cf39b665482e958e738de3db4e2/new/hidden-return/32/proof/Deletion.lean) · Deletion namespace

The stated abstract linear agreement, mixture, displacement and floor hypotheses.

Nineteen axiom reports replay for the supporting implications and arithmetic. The concrete rank computations and calibration are separate.

Depends on [H42](#h42), [H45](#h45).

## H47

**shift-lean** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dd7edb048cee1cf39b665482e958e738de3db4e2/new/hidden-return/32/native/ShiftChecked.lean) · Cert_Shift declarations

The exact Shift bank and ForceDictionary import under Lean 4.36.0.

Twenty-eight axiom reports replay and native result and cost bytes agree. The raw variant also replays when StandardComplexity imports the compatibility panel. Both contexts concern one certificate.

Depends on [H37](#h37), [H46](#h46).

## M95

**nine-rotations** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/433149488545f953d29afde50b371936863646b5/new/integration/report-38/04-circuit.md) · §38.4

A five-qubit solution in the real chart, Clifford gates, pure stabilizer blanks and Pauli rotations with arbitrary real angles. Allow unused levels and an enlarged environment.

The signed path and Euler replacement argument excludes at most eight non-Clifford rotations at every retained rank. This lower bound concerns actual circuits. Negative spectral trials cannot establish it.

Depends on [M88](#m88), [M89](#m89), [M90](#m90).

## M96

**charge-pair-repair** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/433149488545f953d29afde50b371936863646b5/new/integration/report-38/05-force.md) · §38.5

Keep both charges on the 64 ordered labels and permit fixed binary F8 probes from the six-space. Charge distinct changes separately.

The zero fibre contains 0,2,8,10. Exactly 768 of 2016 pairs work, separating all four. Identity costs two probes then three changes. Without charges the prices are six and five. Eleven native judgments and their reversals replay.

Depends on [M89](#m89), [M95](#m95), [N04](#n04).

## M97

**integration38-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/433149488545f953d29afde50b371936863646b5/new/integration/report-38/Core.lean) · Integration38 namespace

ForceDictionary and the stated finite address, blank and pivot assumptions.

The supporting discrete inequalities and endpoint decisions elaborate. Nine separate mutations of decide statements fail at the changed line. This leaves the continuous rotation reduction as a mathematical argument.

Depends on [M90](#m90), [M95](#m95), [M96](#m96).

## J49

**causal-1948** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/583e874314fbdf06b6f6fc793aa5178ffb7026a7/new/causal-reuse/REPORT.md) · Schedule and full coefficient equality

Stationary closed hidden qubit with paired operations, spectator and signed endpoint conventions. Artificial phase variables are used only for verification.

Report 1948 occurs on a legal branch. Of 4096 phase columns 32 are live. The fixed record has mass 1/256 and the eight links total 1/32. Positive occurrence does not supply a worst-case twelve-call protocol.

Depends on [J47](#j47), [J48](#j48).

## J50

**contact-reuse** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/583e874314fbdf06b6f6fc793aa5178ffb7026a7/new/causal-reuse/README.md) · §§1–5

Same stationary device, exact coherent comparison, allow a comparison of old signs to be the first visit of another issue.

Two costs taking values 6,8,14 followed by three or six give cap 34 and mean at most 23. The identity device attains mean 23 and cap mass 1/16. The unrestricted bounds become 12–34. The fresh-purchase cap 38 remains a different optimum.

Depends on [J28](#j28), [J49](#j49).

## J51

**reuse-control** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/583e874314fbdf06b6f6fc793aa5178ffb7026a7/new/causal-reuse/Control.lean) · Reuse.correct, matchSector, cap and recycled

The stated Boolean exclusion premises, sector equations and two component costs at most 14.

Four support lemmas replay. Native E and U separately cover 64 assignments each and three omission controls each. The endpoint and coherent factorization argument requires the physical model.

Depends on [J50](#j50).

## C104

**Core-CIV, arf-decision** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b09873c75fe51c272b732f0a7f0efdac75689308/new/joint-acquisition-frontier/core-concordance-v1/core-civ-arf/CORE-CIV-ARF-ENTROPY-DECISION.md) · §§1–3

All refinements of a known nonsingular binary symplectic form of rank 2m, m positive. Exact linear query oracle. Use a uniform label for the mean.

Fixed exact cost 2m, adaptive worst cost m+1, optimal adaptive mean m+1−2^(−m), minimum leaves 2^(m+1)−1. The signed oracle is supplied separately.

Depends on [N63](#n63), [N64](#n64), [C87](#c87).

## N66

**entropy-vs-correctness** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b09873c75fe51c272b732f0a7f0efdac75689308/new/joint-acquisition-frontier/core-concordance-v1/core-civ-arf/CORE-CIV-ARF-ENTROPY-DECISION.md) · §§4–5

J8, uniform refinement label and four fixed linear comparisons. Compare Bayes correctness and mutual information.

An information-maximizing fixed panel gives about 0.0596804 bits but leaves correctness at the prior 17/32. A correctness optimum gives 5/8. The optimal exact adaptive mean with no cap of four is 79/16.

Depends on [C104](#c104).

## N67

**arf-affine-replay** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b09873c75fe51c272b732f0a7f0efdac75689308/new/joint-acquisition-frontier/core-concordance-v1/core-civ-arf/replay.py) · Affine-fibre recursion for both signs

Ranks two, four and six and both Arf types, all supported budgets.

Decision recursion matches exact depth, expected cost, leaves and budget checks on respectively 11, 307 and 26387 affine subspaces per type. The general rank law needs the analytic proof.

Depends on [C104](#c104), [N66](#n66).

## C105

**Core-CV, arf-minimax** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b09873c75fe51c272b732f0a7f0efdac75689308/new/joint-acquisition-frontier/core-concordance-v1/CORE-CV-ARF-MINIMAX-GAME.md) · §§1–4

Fixed adversarial label, independent private query randomness and exact linear readings of a full-rank quadratic over 2m bits.

Zero-budget minimax success is 1/2. For 1≤k≤m adaptive success is (1+2^(k−m−1))/2 and it reaches one at m+1. Fixed even budgets below 2m can require a mixture of two kernel types.

Depends on [C104](#c104), [N66](#n66).

## N68

**arf-minimax-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b09873c75fe51c272b732f0a7f0efdac75689308/new/joint-acquisition-frontier/core-concordance-v1/core-cv-replay.py) · Rational minimax cases and affine transvections

Finite rational cases m=1 through 40 and level preservation in ranks two through eight by twos.

72324 checks replay. At rank eight and two queries the randomized fixed optimum is 93/170 and the adaptive value is 9/16. These prices concern access to exact readings.

Depends on [C105](#c105).

## M98

**two-choice-rounding** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/83bea7397cf3adbbddfc98f812272792913210ca/new/integration/report-38/04a-cuts.md) · §38.4A cut theorem

Clifford circuit with t ordered Pauli rotations, pure stabilizer input, reference systems allowed and a fixed final bipartition.

The largest Schmidt rank over all angles is attained using only identity or a Clifford quarter turn at each gate. For exact aligned five-qubit recovery this raises the lower floor to ten at ranks 9–16 and twelve at 17–28.

Depends on [M95](#m95), [M89](#m89).

## M99

**clifford-distance** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/83bea7397cf3adbbddfc98f812272792913210ca/new/integration/report-38/04b-overlap.md) · §38.4B

Normalized five-qubit exact sender versus normalized aligned Clifford isometry with pure stabilizer blanks. Pad retained supports and allow local output unitaries on the reference.

Squared overlap is at most 5/12 and at most 1/4 for the extremal frame. No gate cap is needed on the exact sender.

Depends on [M98](#m98), [M89](#m89).

## M100

**rounding-proof** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/83bea7397cf3adbbddfc98f812272792913210ca/new/integration/report-38/Core.lean) · Updated Integration38 namespace

The revised supporting finite identities under the frozen ForceDictionary module.

The expanded declaration set elaborates separately from M97. Arithmetic checks do not formalize the stabilizer cut argument or the optimization over local unitaries.

Depends on [M97](#m97), [M98](#m98), [M99](#m99).

## J52

**reuse-capacity** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0a406b4811dd23b6c9ea17eca263a0fb66602542/new/reuse-capacity/README.md) · Exact contract and recursion

Abstract balanced-question game with primary price six, secondary price eight, fresh purchases, arbitrary relabelling and no free extra dimensions.

The initial capacity is zero at budget 33 and one at 34. This proves the controller price in the game. Unrestricted coherent processing still has interval 12–34.

Depends on [J28](#j28), [J50](#j50).

## J53

**padded-capacity** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0a406b4811dd23b6c9ea17eca263a0fb66602542/new/single-phase/PADDING.md) · Padded game

Allow independent free dummy bits before arbitrary permutations on the enlarged cube.

The exact worst price drops to 26. Affine policies with affine dummy processing retain the 34 threshold. Neither grants a physical implementation by itself.

Depends on [J52](#j52).

## J54

**capacity-lean** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0a406b4811dd23b6c9ea17eca263a0fb66602542/new/reuse-capacity/Capacity.lean) · check0 through check10 and boundary

The explicitly encoded triangular table and price-eight recurrence.

Kernel decisions verify the supplied recurrence cells and the 33 versus 34 boundary. The operational equivalence of the game and recursion is a separate argument.

Depends on [J52](#j52).

## J55

**four-visible-rays** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0a406b4811dd23b6c9ea17eca263a0fb66602542/new/single-phase/README.md) · Single insertion and identity paths

Stationary hidden qubit, exact controller at finite deadline N. Track the paired phase simulation on all-identity transcripts.

Almost every such run reaches at least four distinct visible rays in the simulation. Controllers never reaching four have worst cat infidelity at least 1/(N²+1). This leaves the unrestricted interval unchanged.

Depends on [J49](#j49), [J50](#j50).

## J56

**phase-inequalities** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0a406b4811dd23b6c9ea17eca263a0fb66602542/new/single-phase/Check.lean) · one, two, pureCase, aggregate and line

The paired multiplicity, error and line premises of the stated arithmetic lemmas.

The five inequalities and implications elaborate. The reduction from physical transcripts to these premises remains essential.

Depends on [J55](#j55).

## C106

**Core-CVI, real-complex-lcs** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0fb446a5a19bfcc37f0ba85f8e2376f00e22de8/new/joint-acquisition-frontier/core-concordance-v1/CORE-CVI-ARF-LCS-DIMENSION.md) · §§1–3

Rank 2m nonsingular binary quadratic space with m≥3 and Arf ε. Assign real symmetric or complex Hermitian involutions to nonzero singular variables and impose the stated commuting triples with cocycle signs.

Six equations force anticommutation on each positive pair. Minimum complex dimension is 2^m and minimum real dimension is 2^(m+ε). Rank four Arf zero also works. The rank-four Arf-one line argument fails.

Depends on [C104](#c104), [W04](#w04), [W03](#w03), [G35](#g35).

## G40

**lcs-line-replay** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0fb446a5a19bfcc37f0ba85f8e2376f00e22de8/new/joint-acquisition-frontier/core-concordance-v1/core-cvi-replay.py) · Singular line and perpendicular square reconstruction

Both signs in ranks six and eight, plus the rank-four Arf-zero instance.

The rank-eight systems have 135 and 119 variables and 4320 and 3808 forced anticommuting pairs respectively. The compressed rank-six Arf-one example has 20 variables and 20 equations. This tests the incidence argument, separate from operator realization.

Depends on [C106](#c106).

## G41

**grade-conjugation** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0fb446a5a19bfcc37f0ba85f8e2376f00e22de8/new/joint-acquisition-frontier/core-concordance-v1/CORE-CVI-ARF-LCS-DIMENSION.md) · §4

Choose the stated signed operator representation. A charged generator squares to minus the identity.

Conjugation by (1+J_a)/√2 fixes silent grades and gives the F18 action with its section sign on hits. This operator representation needs the signed reference.

Depends on [C106](#c106), [C103](#c103).

## U52

**issuance-fixed-locus** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5fed6f21c7efb838ea5d10ba900e9b6a2ef71304/new/native-occurrence-reuse/PROOF.md) · Present, later and issuance targets

Both idle and enacted histories are admissible. Every comparison of original and current profiles is available in the nondegenerate bank.

Joint comparisons decide issuance off the fixed locus. For a fixed profile they cannot distinguish idling from enacting a silent turn. An original answer record can also miss a later answer under unknown issuance.

Depends on [N04](#n04), [U42](#u42), [U50](#u50).

## U53

**occurrence-reversal** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5fed6f21c7efb838ea5d10ba900e9b6a2ef71304/new/native-occurrence-reuse/replay.py) · Native run, independent comparison and inversion

Rank-two and rank-four worlds with duplicated profiles used only for static decisions. Reuse and compilation use distinct profiles.

All 51 judgments agree and all individual reversals fail. Worlds 0 and 1 collide on issuance and 4 and 5 on the later answer from original comparisons. Passing reuse does not supply an occurrence record.

Depends on [U52](#u52), [N04](#n04).

## C107

**Core-CVII, robust-rows** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/509223441896bd3ed68d2659207d62f045417d42/new/joint-acquisition-frontier/core-concordance-v1/core-cvii-robust/CORE-CVII-ROBUST-QUATERNIONIC-DIMENSION.md) · §§1–3

The 20 observables are exact self-adjoint involutions on one finite carrier. Each signed row has operator-norm error strictly below 1/√663. No cross-row commutation is assumed.

The averaged signed action yields an exact representation in the same dimension. Over the reals the dimension is divisible by 16, over the complex numbers by 8. An average-state error or entropy decay bound does not follow.

Depends on [C106](#c106), [G40](#g40).

## G42

**robust-cost-moment** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/509223441896bd3ed68d2659207d62f045417d42/new/joint-acquisition-frontier/core-concordance-v1/core-cvii-robust/replay.py) · Row masks, product costs and realization

The compressed rank-six Arf-one instance and its ordered singular basis.

The replay over 720 orders and 4096 products gives the second cost moment 663/2 and verifies an eight-dimensional complex witness. Rotations are numerical controls.

Depends on [C107](#c107).

## U54

**signed-gate-twins, Master-XII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bf3dc89d210d820dbd8dd7b2de986f4370f7107f/new/master-unification/selection/TWIN.md) · §§1–3

Use quarter-turn gates in E and U and the E integral reflection lift. Endpoints may include the entire signed gate.

The words (1,14,243,252) and (53,58,199,200) agree in both signed gates but have opposite integral products. Total length eight is minimal. The literal alternative for the original word agrees only in E.

Depends on [U52](#u52), [C103](#c103), [G38](#g38).

## U55

**twin-certificates** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bf3dc89d210d820dbd8dd7b2de986f4370f7107f/new/master-unification/selection/sweep.py) · Orientation table, action and cubes

For every orientation use a pair of eight-turn words over the 88 common actors.

All 4480 listed actions are distinct, obey the quadratic relation and charge tests on 256 grades and admit equal signed gates in E and U. The two integral cubes are opposite scalar identities.

Depends on [U54](#u54), [C101](#c101).

## U56

**inside-word-meter** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bf3dc89d210d820dbd8dd7b2de986f4370f7107f/new/master-unification/selection/meter.py) · Insertion, full payload correction and routes

The installed arm is invariant under probing. The reference is shared and the prescribed correction is available.

Two positive pulses about 4 after the first actor distinguish the shortest pair and permit correction for arbitrary input. Routes for 225 first-actor pairs cover 4480 orientations. A substitute diagnostic path defeats the inference.

Depends on [U55](#u55), [U50](#u50).

## U57

**invisible-refinement, Papers-33** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/58ac2171ab032ba12168322c27c502c847a52f53/new/correspondences/33/Incidence.md) · Theorem 1

Allow equal-action spares or three applications of one authorized raw turn inside a cut.

The spare preserves the observed outcome while changing incidence. On a hot probe an involution applied three times preserves every endpoint while changing delivery count.

Depends on [U50](#u50), [U56](#u56).

## U58

**burst-saturation** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/58ac2171ab032ba12168322c27c502c847a52f53/new/correspondences/33/Incidence.md) · Theorems 2–3

At most n persistent source profiles, common probe q, rank n mutually silent displacements, only source turns in each window.

The n independent profiles are hot against q. With at most n+1 turns the pairing of q with the displacement sum equals n mod 2 exactly for one delivery per window. At n+2 a tripled turn passes.

Depends on [U57](#u57).

## U59

**reversible-side-meter** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/58ac2171ab032ba12168322c27c502c847a52f53/new/correspondences/33/Meter.md) · §§1–2

Singleton parities on the common hot probe, total excess bounded by S, a seeded permutation advances once per actual delivery.

Counts equal the binary coordinates plus even detours. The least orbit size is the least odd integer above floor(S/2). Unbounded slack defeats every finite permutation. Grant counting fails under triplication.

Depends on [U58](#u58).

## X64

**complementary-bursts** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/58ac2171ab032ba12168322c27c502c847a52f53/new/correspondences/33/Reconstruction.md) · Theorems 4–6

After saturation use accepted complementary splits. Separate the general, paired-frame and candidate-certification promises.

Sharp unordered discovery needs max(0,n−2) accepted pairs in general. With the paired promise it takes zero through dimension three and floor((n−1)/2) thereafter. Candidate certification uses max(0,n−3) positive tests in its own model.

Depends on [U58](#u58).

## X65

**burst-fibre-proof** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/58ac2171ab032ba12168322c27c502c847a52f53/new/correspondences/33/Fibre.lean) · refine, invisible, once, split, oddBound and controls

The abstract observation map, positive window lengths and stated modular hypotheses.

Six printed dependencies replay for refinement, count and parity steps and controls. These lemmas assume their record and count inputs. They do not establish a physical coupling.

Depends on [U57](#u57), [U58](#u58), [U59](#u59).

## X66

**burst-inventory-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/58ac2171ab032ba12168322c27c502c847a52f53/new/correspondences/33/audit.py) · Rank-three cases and paired enumeration

The enumerated worlds and probe menu in audit.py.

At rank three 168 three-turn acceptances recover the inventory. At five turns 3024 accepted cases have the wrong inventory. The paired checks extend through dimension eight.

Depends on [X64](#x64), [U58](#u58).

## C108

**Core-CVIIII, inventory-spectrum** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/eaf15cfe71ef0a449db577125da4485a9b9af9ca/new/joint-acquisition-frontier/core-concordance-v1/core-cviii-inventory/CORE-CVIII-SPARSE-PAIRED-INVENTORY-SPECTRUM.md) · §§1–5

Saturated stationary paired inventory on a common hot probe with reliable cuts. Identify inventories up to column permutation.

Minimum extra turns equal wt(O)−n for binary orthogonal O and are divisible by four. Through cost sixteen the multiplicities at 0, 8 and 16 are 1, C(n,4) and 15 C(n,6)+35 C(n,8). Actual totals may include even detours. The cap n+7 determines inventory but permits triplication.

Depends on [U58](#u58), [X64](#x64), [U52](#u52), [U54](#u54).

## G43

**paired-spectrum-check** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/eaf15cfe71ef0a449db577125da4485a9b9af9ca/new/joint-acquisition-frontier/core-concordance-v1/core-cviii-inventory/replay.py) · Unordered orthonormal enumeration

Dimensions one through nine, even-dimensional complementation and the weight-three coefficients.

In dimension nine the 130560 inventories include 126 of excess eight and 1575 of excess sixteen. Exactly 442 have all column weights at most three.

Depends on [C108](#c108).

## U60

**moving-menu** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/370ae8cae58ca2fc9229e7a2be7107be8b431746/new/correspondences/33/Menu.md) · Theorem 7

In m independent windows require feasible nonzero honest changes, arbitrary sequences within each menu, faithful endpoints and at most m+1 turns, counting cold attempts.

Exact delivery for all matching histories is equivalent to every actor being hot at both ends of its window. A cold endpoint permits an extra attempt. At m+2 triplication defeats this criterion. The productive-only criterion differs.

Depends on [U58](#u58), [C108](#c108).

## U61

**deduplicated-trace** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/370ae8cae58ca2fc9229e7a2be7107be8b431746/new/correspondences/33/Once-source.lean) · Once.again_same_record, trace_grows, no_copies and two_rounds

The act function deduplicates pairs in the record and always appends a trace event.

Repeating a pair preserves the record and grows the trace. After two rounds the examples have lengths 14 with copies and 12 with deduplication. The implementation chooses the rule.

Depends on [U57](#u57).

## X67

**moving-heat-proof** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/370ae8cae58ca2fc9229e7a2be7107be8b431746/new/correspondences/33/Fibre.lean) · Delivery.noTwo and Delivery.hotPair

The two actors have the specified Boolean heats and target parity.

Two initially hot actors contradict odd target parity. Under odd target parity and a first hit, the second hit requires positive mutual pairing. The proof takes the observation law as input.

Depends on [X65](#x65), [U60](#u60).

## X68

**delivery-lab** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/370ae8cae58ca2fc9229e7a2be7107be8b431746/new/correspondences/33/replay.py) · Pinned replay manifest

Run the source package with the Rust reader, the indicated history and a compatible Lean toolchain.

All 76 source pins, 34 judgments and two rejected mutations replay. The menu check covers 3932160 four-axis instances. At probes 7 and 56 every one of the 60 outside extensions fails.

Depends on [X66](#x66), [X67](#x67), [U61](#u61).

## C109

**Core-CIX, SymTFT-boundary** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c88fc9ea609354816efe8aaa7490ff4f06cf26b8/new/joint-acquisition-frontier/core-concordance-v1/core-cix-symtft/CORE-CIX-NATIVE-SYMTFT-BOUNDARY-BRIDGE.md) · §§1–3

Split nondegenerate binary space of rank 2m with ordered bilinear sign cocycle, complex graded vector spaces, trivial associator and totally singular Lagrangian L.

The comparison panel identifies x and y exactly when x+y belongs to L. These cosets are the simple boundary module supports. A charged turn replaces the boundary by a neighbor sharing a hyperplane.

Depends on [C16](#c16), [C101](#c101), [C103](#c103), [G41](#g41).

## G44

**boundary-fusion** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c88fc9ea609354816efe8aaa7490ff4f06cf26b8/new/joint-acquisition-frontier/core-concordance-v1/core-cix-symtft/CORE-CIX-NATIVE-SYMTFT-BOUNDARY-BRIDGE.md) · §4

Keep the resident fixed and change panels from L to M. Set d=m−dim(L∩M). Use the pointed untwisted boundary construction and normalize the formal relation by 2^(−d/2).

Compatible labels agree on the intersection. The return operator sums 2^d translations with unit coefficients. One move gives identity plus the lost-bit shift. The shortest path has d turns and the defect dimension is 2^(d/2). Co-transforming the resident gives a bijection instead.

Depends on [C109](#c109), [C24](#c24).

## G45

**boundary-enumeration** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c88fc9ea609354816efe8aaa7490ff4f06cf26b8/new/joint-acquisition-frontier/core-concordance-v1/core-cix-symtft/replay.py) · Polarization, neighbors, shortest paths and label relation

Original charged masks E and U, rank eight, exact binary operations.

Each chart has 270 Lagrangians and 120 actors. The 32400 actions give 2025 undirected edges. All 72900 ordered pair distances agree with intersection codimension. The label products are tested at each of the five depths.

Depends on [G44](#g44).

## G46

**continuous-port-obstruction** · corrected · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c88fc9ea609354816efe8aaa7490ff4f06cf26b8/new/joint-acquisition-frontier/core-concordance-v1/core-cix-symtft/CORE-CIX-NATIVE-SYMTFT-BOUNDARY-BRIDGE.md) · §6

Ask for a composition-preserving identification with all real ports or higher twisted fusion.

A single 270-element bank cannot receive all real ports injectively. See C111 and G51 for the continuous and rational constructions, C113 for the resolution wall, and B27–B35 and C112–C115 for higher fusion. The finite obstruction leaves these results intact.

Depends on [G44](#g44), [A06](#a06), [U57](#u57).

## U62

**bounded-activity** · open · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c88fc9ea609354816efe8aaa7490ff4f06cf26b8/new/joint-acquisition-frontier/BOARD-CONVERGENCE-20270102-2000.md) · Next shared move

Permit hidden productive turns between observations. A command acknowledgement alone supplies no cap.

A physical account must bound actual turns or supply a saturating event register on the same interaction path. The guarded receiver only tests a software contract.

Depends on [U59](#u59), [U60](#u60), [G46](#g46), [U51](#u51).

## C110

**Core-CX, original-spin-sandwich** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5864902648f066ac789aeb3f4c5eec7b26de1730/new/joint-acquisition-frontier/core-concordance-v1/core-cx-original-sandwich/CORE-CX-ORIGINAL-SPIN-SANDWICH-JUNCTION.md) · §§1–3

The V6 codes L and M in (Z/4)^4, K their intersection, S their sum, x=0011 and z=0202. Restrict to S.

Pairing with z and x divided by two identifies S/K with the two-bit signed junction. The raw spin fails to descend at 1313. Correcting q/2 by the unique character making both boundary axes neutral gives charge f₁f₂. The quotient turn exchanges the axes but the unequal two-torsion orders forbid a full group automorphism exchanging L and M.

Depends on [C109](#c109), [G44](#g44), [G46](#g46).

## G47

**junction-replay** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5864902648f066ac789aeb3f4c5eec7b26de1730/new/joint-acquisition-frontier/core-concordance-v1/core-cx-original-sandwich/replay.py) · Code pairs, corrections and annulus action

The explicit spin codes and the chosen signed action on the common basis.

The codes have size 16 each, intersection 8 and sum 32. Of four corrections three give Arf zero and one gives Arf one. The two-torsion sizes are 8 and 4. Four spectator labels times two junction labels model all eight basis states.

Depends on [C110](#c110).

## G48

**force-geometry-claim** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e72b6cd627a6641ad6dbcc9324063ad1559b811a/new/force-geometry-claim/PROOF.md) · Twin test and supplied chart

Duplicate each of four native profiles. Withhold the geometric data, allowing a cell point and a non-cell point for each profile.

Every native record fibre is free for cell membership. The first collision is 0 and 1. Supplying quarter-unit chart bits recovers cell, interface and interior on this sample. The same distinction separates a supplied geometry from a claim of emergence.

Depends on [G46](#g46), [U52](#u52).

## G49

**geometry-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e72b6cd627a6641ad6dbcc9324063ad1559b811a/new/force-geometry-claim/independent.py) · Exact rational controls

Four profiles, the eight-world extensions and the given algebraic lines.

Turn orders yield 3 and 2. An enacted fixed point still collides with idle. The supplied star and triangle give squared witnesses 0 and 64. The comparison pair alone leaves the geometric twin unresolved.

Depends on [G48](#g48), [U53](#u53).

## G50

**geometry-imports** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e72b6cd627a6641ad6dbcc9324063ad1559b811a/new/force-geometry-claim/lean-axioms.lean) · Eleven axiom requests

Use the built Obelisk primitives, geometry, three orders, scale gauge and V6 shared-port modules.

A contraction-invariant radial graph is linear under the stated hypotheses. Shared-port witnessing assumes exterior elements. The eleven imported reports use only propext, Classical.choice and Quot.sound. They do not derive a common slope across meridians.

Depends on [G48](#g48).

## M101

**asymmetric-slice, Integration39** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bd4b50678c18ff9fd10d408a4c503ab09a98912e/new/integration/report-39/02-certificate.md) · Slice lemma and positivity

Complex isometry from m by 16 into r by q. The retained marginal is constant on the real product sphere. Preserve the order of the unequal input legs.

The triples (m,r,q)=(6,8,12),(7,8,14),(8,12,16),(8,12,17) are excluded. Applying this result to a larger sender requires a simultaneous message restriction.

Depends on [M88](#m88), [M90](#m90).

## M102

**cubic-slices** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bd4b50678c18ff9fd10d408a4c503ab09a98912e/new/integration/report-39/thin.py) · Exact positive rational weights

Use three copies for m=6 and m=7 with the corresponding pinned vectors.

The exact elimination verifies positive solutions with 20 and 34 terms. The local audit checks twelve product tables, adjoints and spans.

Depends on [M101](#m101).

## M103

**quartic-slices** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bd4b50678c18ff9fd10d408a4c503ab09a98912e/new/integration/report-39/exclude.py) · Exact integer cuts

Use four copies for m=8, the stated integer reconstruction bounds and retained dimension 12.

For q=16 and 17 the 663 and 326 positive terms respectively have a negative normalized cost even after adding the absolute residual. The discovery heuristic supplies candidates only.

Depends on [M101](#m101).

## J57

**trace-rescue** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/83c35e0cd9d1517a09a43e0d86e665a2daa7b46f/new/trace-rescue/README.md) · First six calls and causal search

Keep the six specific calls of the 1948 branch with positive Bell tags, associated corrections and a stationary hidden qubit. Allow arbitrary exact deterministic continuations in the stated model.

At least eight more calls are needed. This gives fourteen for this prefix. The unrestricted interval remains 12–34. A record of six bits alone does not impose those six operations.

Depends on [J50](#j50), [J55](#j55).

## J58

**sibling-rank** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/83c35e0cd9d1517a09a43e0d86e665a2daa7b46f/new/trace-rescue/sibling.py) · Column rank and sibling support

Seeded polynomial probes, 64 columns, the paired continuation and the E and U banks.

Reports 1948 and 1949 have rank 60. Both 1950 and 1951 have full rank 64. On each 4096-column bank the dropped branch and missing revisit controls are rejected.

Depends on [J57](#j57).

## J59

**rescue-count-lean** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/83c35e0cd9d1517a09a43e0d86e665a2daa7b46f/new/trace-rescue/Rescue.lean) · density, retain, branch and split

Use the specified integer inequalities and paired-count assumptions.

The four printed lemmas replay for density, retention, branching and splitting. The search and its physical input reduction have separate evidence.

Depends on [J57](#j57).

## B18

**historical-junction-gauge** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fd0a9e3b272fa7429f1f02ad6ad11f101a16f4a4/20261222-repo-obelisk-research-20261220/sources/worktree/higher-frontier-dec18/README.md) · December 18, results and §2

Two toric codes on the specified graph of junctions, linear probes and the bosonic choice set.

Feasibility costs one parity per independent cycle. Counting assignments must additionally distinguish trivial and order-two holonomy. Local choices need not extend around a cycle.

Depends on [C24](#c24).

## B19

**ramond-shadow** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6006c51d16b7f64932d4c579025ce610288aeb84/3-studies/exchange-and-witnesses/boundary-20261219-1910/Junction.md) · December 19, §§4–5

The common-shadow experiment and the particular Enriques and GTVW codes. Use a compatible shadow ν such as 0002.

There are 113 future-distinct shadow states, requiring seven bits. The four-label quotient loses q/2 at 0000 versus 1313. Restoring spin takes eight labels. Subtracting β(ν,u) instead gives 2ab on the sum independently of compatible ν. This precedes the CX character formulation.

Depends on [B18](#b18), [C110](#c110).

## B20

**real-port-transport** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/PortTransport.lean) · transport_bracket, transport_trans, star_flat, triangle_sq and square_trace

Work over a field including ℝ, require nonzero incident brackets, fix the shared vector and preserve determinant.

The transport composes across the shared port. A star is flat, the triangular holonomy squares to −I and the square trace depends on the projective configuration.

Depends on [G50](#g50).

## B21

**all-cycle-transport** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/CycleHolonomy.lean) · odd_cycle and even_cycle

Closed port cycles with the prescribed transverse steps.

Odd cycles exchange the initial directions with multiplier product −1. Even cycles act by reciprocal multipliers from the alternating brackets.

Depends on [B20](#b20).

## B22

**transport-scale** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/TransportScale.lean) · triangle_sq_mu and square_scale_moves

Allow nonzero line calibrations at the three joins.

Triangular holonomy still squares to −I. The four-step trace can change with the calibration.

Depends on [B20](#b20).

## B23

**form-chart** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/FormBoundary.lean) · interface_iff and rank_one_psd

The supplied rational chart satisfies Reads and the height and radius conditions.

The nonapex lateral interface is read through the nonzero singular positive semidefinite remainder. The chart and positivity assumptions remain explicit.

Depends on [G50](#g50).

## B24

**excitation-join** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ExcitationJoin.lean) · bracket_agree, cross_agree, resultant_crossRatio and commutator_trichotomy

Use the rational port model and the nonzero denominators in the ratio identity.

The geometric bracket and cross operation agree with the determinant and commutator model. The resultant identifies the shared, linked and neither cases under the declared incidence assumptions.

Depends on [B23](#b23).

## B25

**constitutive-distinction-frame** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ConstitutiveDistinctions.lean) · constitutive_primitives_emerge and noPreferred_forces_q8

The distinction frame and Reads chart are supplied. For a quadratic refinement impose NoPreferred.

The six primitive identities follow for the constitutive remainder. Exactly the cone quaternion refinement satisfies this symmetry. Withholding the chart in the twin bank tests a different claim.

Depends on [G48](#g48), [B23](#b23).

## B26

**cone-quaternion-factor** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ConeBoundaryGroup.lean) · toQ_hom, q8_factor, cone_q8_hom and reflections_are_words

Use the ordered lift with sign and quaternion units i raised to a₂ and j raised to a₁.

The cone refinement extension identifies with the entire nappe-zero Q₈ factor in Q₈ × C₂. The reflection matrices correspond to the specified traceless signed words.

Depends on [B25](#b25), [C102](#c102).

## B27

**C76-four-class** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/QuaternionFourClass.lean) · om_cocycle, not_coboundary and abelian_blind

The Q₈ × C₂ law and half-integral cochain built from x, x, y and the nappe coordinate.

The four-class is closed and nontrivial modulo integers. It is trivializable on each commuting subset. This is the C76 class, distinct from Core LXXVI.

Depends on [B26](#b26).

## B28

**nappe-slant** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/QuaternionBoundaries.lean) · slant_om and slant_pairings

Insert the central nappe element and restrict to each of the four quaternion graphs.

The slant gives the three-class with cycle pairing −3/2 in all four cases. Ordinary restriction to the nappe-zero factor alone misses this distinction.

Depends on [B27](#b27).

## B29

**boundary-two-category** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/BoundaryTwoCategory.lean) · associator, boundary_two_category and theories_differ

Use the specified pointed data. The packaged statement separately requires Faddeev, Witt, a spanning hypothesis, a pointed Morita criterion and centre detection.

Noncommuting object fusion and the nontrivial abelian-blind cocycle are concrete. The scaled partition values are 256 and 640. The Morita and centre conclusions retain the named premises.

Depends on [B27](#b27), [B28](#b28).

## B30

**swap-cone-boundaries** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/SwapConeBoundaries.lean) · free_partition_total and swap_cone_boundaries_witness

Use the Ω-twisted swap extension, the embedded cone quaternion subgroup and the enumerated masks.

There are 37 unobstructed lifts including six over obstructed images. The 19 mirror-containing unobstructed examples split as 8, 7 and 4.

Depends on [B26](#b26), [B29](#b29).

## B31

**higher-fusion-C76** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3ef4b16f6ce01004902e949099aeef7d6a3a3c00/3-studies/outside-problems/c76-fusion-2cat/README.md) · Diagonal census, mixed boundaries and actual 1-morphisms

The specified proper-subgroup gaugings of Q₈ × C₂, marked bimodule sectors and the stated simple-object tensor and module-functor rules.

All seven order-eight subgroups detect C76 by simple-object fusion. For the four quaternion graphs the endomorphism group at a surviving object changes from dihedral to quaternion. The other three detect the change at the object level.

Depends on [B27](#b27), [B29](#b29).

## B32

**marked-overlap-triangle** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3ef4b16f6ce01004902e949099aeef7d6a3a3c00/3-studies/outside-problems/c76-fusion-2cat/lean-gauging/C76GaugingSeparation.lean) · triangle and C76GaugingSeparation, lines 275–295

Three distinct quaternion graphs and eight decorations each. The source theorem imports the archived Coset modules.

Of 512 assignments the first two full overlaps admit 32 in either model. Closing the triangle gives 32 untwisted and zero twisted. The product of the two objects has the same central stabilizer in both.

Depends on [B31](#b31).

## B33

**mixed-minimum** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3ef4b16f6ce01004902e949099aeef7d6a3a3c00/3-studies/outside-problems/c76-fusion-2cat/obelisk-gauging-reduction/Reduction.lean) · mixed_minimum, line 427

Use the full-overlap edge test with the specified decoration registers.

The path count is constant across twists, so it cannot determine the twist. The two different triangle counts determine it. The reduced criterion is independently checked in canonical/fixture/MarkedTriangle.lean.

Depends on [B32](#b32).

## B34

**C76-Borromean** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fd0a9e3b272fa7429f1f02ad6ad11f101a16f4a4/20261222-repo-obelisk-v7-ship/papers/c76-borromean-gauging/c76-borromean-gauging.tex) · Three-strand closure, lines 405–414

Compactified theory with the specified base holonomy and matched positive spins on i, j and k.

All eight states are fixed. The phase changes by two quarter-turns and the trace changes from +8 to −8 despite the matched spins.

Depends on [B27](#b27), [B28](#b28).

## B35

**C76-bulk-replay** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fd0a9e3b272fa7429f1f02ad6ad11f101a16f4a4/20261222-repo-obelisk-v7-ship/papers/c76-borromean-gauging/checks.py) · Seven exact checks

Pinned V7 cochains, chain, subgroup masks, commuting pairs and matched-spin sectors.

The replay verifies 16^5 cocycle tuples, the 44-term cycle pairing −3/2, 18 proper subgroups, 160 commuting pairs, eight gauge controls and the opposite Borromean traces.

Depends on [B34](#b34).

## C111

**Core-CXI, continuous-port-embedding** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6006c51d16b7f64932d4c579025ce610288aeb84/new/joint-acquisition-frontier/core-concordance-v1/core-cxi-geometric-port-tower/CORE-CXI-GEOMETRIC-PORT-SYMTFT-TOWER.md) · §1

A port is a real projective line P in W=ℝ². Use the split double W⊕W* and projectivize the nonzero rank-one lateral remainder.

P maps continuously, injectively and GL₂(ℝ)-equivariantly to P⊕Ann(P). Projection recovers P. Two different lines give transverse Lagrangians. Radial scale is separate and the zero apex selects no unique line.

Depends on [B20](#b20), [B21](#b21), [B22](#b22), [B23](#b23), [B24](#b24), [G46](#g46).

## G51

**rational-port-tower** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6006c51d16b7f64932d4c579025ce610288aeb84/new/joint-acquisition-frontier/core-concordance-v1/core-cxi-geometric-port-tower/CORE-CXI-GEOMETRIC-PORT-SYMTFT-TOWER.md) · §§2–4

Marked primitive rational representatives at modulus n=2^k, A=(ℤ/n)², pointed centre Z(Vec_A), trivial subgroup twist. Put g=gcd(n,det(p,r)).

The intersection size and number of simple defects are g². Each has dimension n/g and (n/g)² return channels. First separation is at v₂(det)+1 for distinct ports. With coordinate bound H and n>4H² the marked phases recover the signed brackets and cross-ratio.

Depends on [C111](#c111), [C109](#c109), [G44](#g44).

## G52

**port-tower-replay** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6006c51d16b7f64932d4c579025ce610288aeb84/new/joint-acquisition-frontier/core-concordance-v1/core-cxi-geometric-port-tower/replay.py) · Projective lines and signed residues

Dyadic levels through 32 and the stated bounded-height rational sample.

All 3069 finite ordered pairs and 14028 rational distinct pairs pass. The four original projective directions have cross-ratio −1.

Depends on [G51](#g51).

## C112

**Core-CXII, higher-junction-compiler** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6d1422c69da5b3612ef67f263d1f76f871b72b1c/new/joint-acquisition-frontier/core-concordance-v1/core-cxii-native-c76-compiler/CORE-CXII-NATIVE-C76-HIGHER-JUNCTION-COMPILER.md) · §§1–3

Use the specified E-chart Q₈ × C₂ action, calibrated comparisons and four independent operands. Choose the C76 cochain.

One probe of grade 4 with readers 1, 3, 128 recovers x, y, a after removing offsets. Reader 143 recovers the central bit. The phase exponent is x(g)x(h)y(k)a(l). The four operand reads compute the chosen twist. Pairwise comparisons alone allow a trivial twist too.

Depends on [B26](#b26), [B27](#b27), [B31](#b31), [C102](#c102), [C103](#c103).

## G53

**C76-native-characters** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6d1422c69da5b3612ef67f263d1f76f871b72b1c/new/joint-acquisition-frontier/core-concordance-v1/core-cxii-native-c76-compiler/C76-E-characters.obl) · Native covers, derivation and force on four characters

The pinned Fundamental reader with the documented Space substitute, and 16 E-chart orbit states.

All 16 judgments pass and all individual reversals fail. Raw x and y are complemented. Removing the zero-case offsets recovers the labels, and the four columns distinguish every state.

Depends on [C112](#c112).

## G54

**C76-search** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6d1422c69da5b3612ef67f263d1f76f871b72b1c/new/joint-acquisition-frontier/core-concordance-v1/core-cxii-native-c76-compiler/search.py) · Orbit and group differential

The specified quaternion words, reference grade and central involution.

The search regenerates the native bank, verifies 4096 action entries and all 65536 cochain values, and checks the cocycle law on 1048576 tuples.

Depends on [G53](#g53).

## G55

**C76-clean-phase** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6d1422c69da5b3612ef67f263d1f76f871b72b1c/new/joint-acquisition-frontier/core-concordance-v1/core-cxii-native-c76-compiler/phase_replay.py) · Signed grade action

Use the declared 48/49 bit encoding, three scratch inputs and phase actor 3.

All 512 signed cases give the claimed marker and clean scratch. Interference requires a coherent realization.

Depends on [C112](#c112), [G54](#g54).

## G56

**corrected-geometry-scope** · corrected · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5868b1a77c8db937b1b24169fccecfaba5fb77b4/new/force-geometry-claim/PROOF.md) · Native CXII replay and conclusion

Distinguish the four-profile comparison record, the chosen real chart and the enlarged 16-action bank.

The old cell twin remains a collision in its original bank. The enlarged native bank determines the C76 characters. The twin cannot refute the continuous embedding or higher coherence computation.

Depends on [G48](#g48), [G50](#g50), [C111](#c111), [C112](#c112), [G53](#g53).

## C113

**Core-CXIII, condensation-wall** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6d1422c69da5b3612ef67f263d1f76f871b72b1c/new/joint-acquisition-frontier/core-concordance-v1/core-cxiii-resolution-wall/CORE-CXIII-RESOLUTION-WALL-AND-HIGHER-GLUING.md) · §§1–3

Fine modulus N=2^(k+r), coarse n=2^k. Condense the kernel flux subgroup and restrict the character to multiples of 2^r. Put t=min(k+r,v₂(det)).

The wall sends (u,a) to (u mod n,a/2^r mod n). It preserves the deconfined twist and sends each port boundary onto its coarse boundary. The common-label image has index 2^(min(t,k)−max(0,t−r)). For a finite family it equals the intersection of all pair images by nesting. This common-label rule is distinct from twisted decoration compatibility.

Depends on [C111](#c111), [G51](#g51), [C112](#c112), [B32](#b32).

## G57

**wall-census** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6d1422c69da5b3612ef67f263d1f76f871b72b1c/new/joint-acquisition-frontier/core-concordance-v1/core-cxiii-resolution-wall/replay.py) · Adjacent and two-level changes

Enumerate primitive projective labels through fine modulus 32.

Of 3060 adjacent ordered pairs, 930 have index two. The all-pair gluing calculation passes on 126360 adjacent triples and another 15552 two-level triples.

Depends on [C113](#c113).

## G58

**spin-wall-transport** · open-equivalence · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6d1422c69da5b3612ef67f263d1f76f871b72b1c/new/joint-acquisition-frontier/core-concordance-v1/core-cxiii-resolution-wall/CORE-CXIII-RESOLUTION-WALL-AND-HIGHER-GLUING.md) · §4

Seek a marked spin and C76-compatible transport across the actual resolution-changing walls.

The pointed common-label theorem and the C76 compiler establish different maps. The cited wall proof leaves preservation of the marked spin and higher coherence under condensation as an additional requirement.

Depends on [C113](#c113), [B19](#b19), [B29](#b29), [B32](#b32), [G47](#g47).

## U63

**selection-panels** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fab797510c8a55e6e87223b7eeda209603272cbc/new/master-unification/selection/PANELS.md) · §§3–5

Uniform 2m-bit address known privately to a reversible controller. Release the charge and a fixed linear panel of polar rank 2t to a selector. Require exact tracial replacement against a spectator on every nonempty selection. Use s private fair signs and k products.

The attainable costs satisfy s≥min(2m,m+t+1) and s+k≥2m. At m=4 one commuting frame costs five signs and three products. All nine possible frames require eight signs. Omitting one permits seven with unrestricted lookup.

Depends on [G44](#g44), [U57](#u57).

## U64

**closed-panel-walk** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fab797510c8a55e6e87223b7eeda209603272cbc/new/master-unification/selection/LOOP.md) · §1

Keep the resident fixed and the full transcript of comparisons along a fixed sequence of totally singular m-spaces with intersection K.

The seed minimum is min(2m,2m+1−dim K). The walk 1,2,8,32,32,8,2,1 restores the original panel while disclosing the full address. The endpoint alone cannot price disclosure.

Depends on [U63](#u63), [G44](#g44).

## U65

**weighted-sign-read** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fab797510c8a55e6e87223b7eeda209603272cbc/new/master-unification/selection/READ.md) · §1

In the plus space of dimension 2m use adaptive isolated linear reads. A charged read costs one unit of 4N turns and a nontrivial symmetric one costs two on a single protected flag.

The same tree attains worst cost m+2 and uniform mean m+1. These lower bounds price isolated queries. Joint compilation would change the resource.

Depends on [C104](#c104), [U63](#u63).

## U66

**outgoing-parity** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fab797510c8a55e6e87223b7eeda209603272cbc/new/master-unification/selection/parity/README.md) · Result and §2

Use the supplied fixed calibrated contact, one-step tracial replacement and the paired encoding of outgoing records during N repetitions.

A filter on any proper subset of the 2N outgoing shares has zero influence even against a spectator. One joint parity test on all shares can bias the payload at acceptance one half.

Depends on [U65](#u65).

## U67

**selected-spectator** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fab797510c8a55e6e87223b7eeda209603272cbc/new/master-unification/selection/product/README.md) · §1

Finite-dimensional states with 0≤G≤σ⊗τ, g=tr G and G_R the unnormalized accepted spectator.

Half the trace norm of G−σ⊗G_R is at most g(1−g). At interior equality the normalized spectator is unchanged. Replacing G_R by gτ would give a different comparison.

Depends on [U66](#u66).

## U68

**detour-meter** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/72319a76c45737d3489d834715884077af44445d/new/correspondences/34/Orbit.md) · §§1–2

Every walk in a connected finite bipartite graph between distinct fixed endpoints is allowed. Permit directed edge permutations, inspect terminal side memory and bound excess by S.

Directed reversible feedback needs exactly 1+floor(S/2) states per payload required to remain distinguishable. A fixed permutation per turn has a different cost. Enforcing a bound requires a guard or a rank decreasing by the actual cost.

Depends on [U59](#u59), [U62](#u62).

## U69

**charged-meter-word** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/72319a76c45737d3489d834715884077af44445d/new/correspondences/34/Turns.md) · Calibrated code and lower bound

On one grade with the specified silent charged frame of size n≥2, append the hyperbolic plane and impose the serial update simultaneously on the calibrated affine code.

Five charged turns are minimal for the singular representative. A charged representative with the additional constant permits three.

Depends on [U68](#u68).

## U70

**meter-bank** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/72319a76c45737d3489d834715884077af44445d/new/correspondences/34/bank.py) · Frame census

Run the enumerated calibrated tasks on the paired frame bank.

Replay checks 1344 transitions and 30604 paths and excludes length at most four on the 84 specified tasks.

Depends on [U69](#u69).

## U71

**directed-loss** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/817964f7ea3fc18e60a736d5b45fe9be74995342/new/correspondences/34/Loss.md) · Exact tradeoff

Allow arbitrary lengths on the two-way shortest-path interval. Require permutation updates on directed edges J. Let H be the greatest descent count on any J-walk.

An exact detector exists precisely when J is acyclic and M≥2+H. Each descent injects one further bad state. A reserved bad block of that size plus one good state attains the bound.

Depends on [U68](#u68).

## U72

**meter-components** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/817964f7ea3fc18e60a736d5b45fe9be74995342/new/correspondences/34/Orbit.lean) · lossPath, lower and pump

Use the named injectivity, recursion and separation assumptions in the meter model.

Eight printed declarations replay, including the path lower bound and pumping argument. Physical edge restrictions still have to be supplied.

Depends on [U71](#u71), [U68](#u68).

## J60

**prefix-haar-gap** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/24243b1e314dab7028df3782045814ed1341354a/new/interval-phases/HAAR.md) · Unconditional loss

Retain the exact six-call prefix of the 1948 schedule and spectator convention. Draw four independent Haar U(2) matrices once, with maximally mixed hidden memory and stationary reuse.

Unconditional cat infidelity is at least 1/30923764531200 at cap 12 and 1/494780232499200 at cap 13. The prefix constraint is essential.

Depends on [J57](#j57), [J49](#j49).

## J61

**interval-components** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/24243b1e314dab7028df3782045814ed1341354a/new/interval-phases/Interval.lean) · Isolation and arithmetic

Use the stated grid, frequency restrictions and interval inequalities.

The Lean replay checks the nonaliasing and isolation arithmetic used in the bound. It does not integrate Haar measure or justify the physical model.

Depends on [J60](#j60).

## M104

**pencil-kernel-descent** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f494e6a7f75d83c275ecf0a9c6c38b0ca5d71de1/new/integration/report-39/01-descent.md) · Theorem 1

A real-linear pencil A from ℝ¹⁶ to complex q by r matrices satisfies A(x)*A(x)=‖x‖²I and q≤32.

Then r≤25, improving 28. Equality forces q=32 and generic null image, image intersection and kernel intersection dimensions 16,7,2. The retained rank window 8 to 25 does not settle five-qubit feasibility.

Depends on [M95](#m95), [M89](#m89).

## M105

**message-halves** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a66034cc01aae9e7255282e74f0704f50eaeb8e8/new/integration/report-39/03-reading.md) · Theorem 2

Exact aligned real-product recovery with q≤32. Sweep out an eight-plane on one input and the entire other slot.

Each message support has dimension at least max(18,r). Complementary halves overlap in at least four dimensions. A nonconstant sharp real local projection cannot be read perfectly.

Depends on [M104](#m104).

## M106

**joint-gram-defect** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a66034cc01aae9e7255282e74f0704f50eaeb8e8/new/integration/report-39/03b-joint.md) · Theorem 3

Use the four octonion blocks at q=32 and r=8 with arbitrary complex unitary joins.

Two one-slot tests and the real-product retained test can all pass while the full Gram fails. The minimum squared Frobenius defect in this family is 192.

Depends on [M104](#m104).

## M107

**local-guess-error** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a66034cc01aae9e7255282e74f0704f50eaeb8e8/new/integration/report-39/04-error.md) · Quantitative experiment

Exact writer and coherent recovery at q≤32, independent uniform basis labels and a nonconstant binary partition of one real basis.

Message-only guessing error is at least 7.76323×10⁻¹² and at least 3.60859×10⁻¹⁰ for equal halves. These bounds certify separation.

Depends on [M105](#m105).

## M108

**descent-controls** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a66034cc01aae9e7255282e74f0704f50eaeb8e8/new/integration/report-39/Core.lean) · tokens, polar, descent and common

Use the 32-token dictionary and the stated numerical budget, split and support assumptions.

The replay checks polar arithmetic, a free reading on twins, and numerical descent and common-support bounds. The pencil reduction remains a written argument.

Depends on [M104](#m104), [M105](#m105).

## C114

**Core-CXIV, spin-annulus** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ffcc05454c1f3a5fd368aaf563806483e494ba19/new/joint-acquisition-frontier/core-concordance-v1/core-cxiv-same-annulus/CORE-CXIV-SAME-ANNULUS-SPIN-QUATERNIONIC-C76.md) · §§1–3

Represent the compatible signed labels orthogonally over ℝ, with relative anticommuting involutions, a commuting complex structure and a nonscalar common involution.

Dimension eight is minimal and the orthogonal type there is unique. The two common sectors each require even multiplicity. All 32 signed matrices and a faithful Q₈ × C₂ action occupy the original annulus. These matrices alone allow either twist.

Depends on [B19](#b19), [C110](#c110), [C112](#c112), [B26](#b26).

## G59

**annulus-table** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ffcc05454c1f3a5fd368aaf563806483e494ba19/new/joint-acquisition-frontier/core-concordance-v1/core-cxiv-same-annulus/replay.py) · Signed permutation checks

Use the given relative X,Z and common H,C operators.

All 32 matrices are distinct. Replay checks 1024 product and polarized relations and 256 entries of the native quaternionic table.

Depends on [C114](#c114).

## C115

**Core-CXV, unlabelled-interferometer** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ffcc05454c1f3a5fd368aaf563806483e494ba19/new/joint-acquisition-frontier/core-concordance-v1/core-cxv-unlabelled-annulus/CORE-CXV-ORIGINAL-C76-UNLABELLED-ANNULUS-INTERFEROMETER.md) · §§1–4

Identify the eight relative arrows iⁿjᵉ with the signed annulus basis. Write P± for the common sectors and allow one use of the returned T_b with coherent preparation and readout.

The archived detector intertwines with T_b = X P₊ + (−1)ᵇ P₋. The vacuum projectors have ranks six and two. Optimal equal-prior one-use success is 1/2 plus the trace norm of P₊ρP₋. Block-diagonal inputs give no information. A balanced coherent witness discriminates perfectly.

Depends on [C114](#c114), [B31](#b31), [G59](#g59).

## G60

**annulus-intertwiner** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ffcc05454c1f3a5fd368aaf563806483e494ba19/new/joint-acquisition-frontier/core-concordance-v1/core-cxv-unlabelled-annulus/replay.py) · Eight arrows and projectors

Use the displayed signed basis permutation in the two worlds.

Replay matches the arrow actions and both projector ranks and checks a perfect witness. The 200 numerical trace-distance controls illustrate the separate analytic proof.

Depends on [C115](#c115).

## G61

**projective-spin** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d888920e5524ded6171ce2737721d40a1c4a64c8/new/native-spin-projective/native/spin-projective.obl) · Projective record and spin square

Supply the low bit of i, both bits of j and k in the 32-label bank. The overall sign is discarded.

Cases 0 and 16 have opposite matrices and the same spin square. Restoring the high bit of i separates them. Five judgments and all their reversal controls pass.

Depends on [C114](#c114).

## G62

**wall-owner** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8f2defb93382525d2646d9eeb42ba6a26119ef5d/new/native-wall-lift/native/wall-lift.obl) · Four lifts of one coarse flux

At modulus four compare ports (1,0) and (1,2) above modulus two. Admit the four lifts of (1,0).

Cases 0 and 1 collide on the coarse record. The fine second coordinate fixes ownership. No lift is common to both. Eight judgments and their reversals pass. This bit concerns the lift, independently of the projective spin sign.

Depends on [C113](#c113).

## G63

**native-shifted-phase** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/69c076e22cb7565853bf988bf83cd5ec7cf38abd/new/force-geometry-claim/native/organic/phase.obl) · Shifted copies of the orbit

Use four native comparisons and the three stated changes on 16 shifted cases.

The first three reads leave the phase free at 0 and 8. Four derive it and it is one twice. Three judgments and reversal controls pass. This bank correlates the operands, unlike the full independent cochain census.

Depends on [G53](#g53), [G56](#g56), [C112](#c112).

## G64

**native-shared-ports** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/69c076e22cb7565853bf988bf83cd5ec7cf38abd/new/force-geometry-claim/native/organic/shared-port.obl) · Star and triangle

Supply the declared lines and native shared-port witnesses.

The star returns zero for omega and its square. The triangle gives 8 and 64. All four judgments and their reversals pass. Deriving the supplied real chart is a separate claim.

Depends on [G56](#g56), [B20](#b20).

## B36

**wall-pairing** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/QuaternionDomainWall.lean) · slant_unique, sp_cob and sp_om

Insert the central nappe element and pair with the specified three-cycle. Use the half-integral four-cocycle representative.

Coboundaries pair integrally. The C76 wall pairs to −3/2 modulo integers.

Depends on [B27](#b27), [B28](#b28).

## B37

**forced-twist** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ComparisonTheorem.lean) · comparisonH4, spanned_by_three, only_blind, forced_twist and forced_zero

A rational modulo-integer four-cocycle on Q₈ × C₂ restricts trivially to the specified abelian axes Mi and Mj.

The comparison and three-class span are proved here. Up to coboundary only zero and ω remain. A nonintegral nappe-wall pairing forces ω, an integral one forces zero. The theorem assumes the pairing condition when selecting a class.

Depends on [B36](#b36), [B29](#b29).

## B38

**stronger-boundary-comparison** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ComparisonTheorem.lean) · boundary_two_category

The comparison premise is discharged. The theorem takes Faddeev symbols, Witt, the pointed Morita criterion and centre detection as explicit inputs.

The stronger version packages global separation, abelian restriction and twist selection. Its remaining external hypotheses apply to the corresponding conclusions. Lean checks the implication.

Depends on [B37](#b37), [B29](#b29).

## B39

**cone-spin-sign** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ConeSign.lean) · quaternion_lift, w2_tangent, w2_irreducible, central_fermion and doubled_boson

Use the given tangent representation, order-four linking form and quadratic refinement.

The tangent obstruction has coefficients 1,1,1. The central class has quadratic value four modulo eight and doubles with its reverse to a boson.

Depends on [B26](#b26).

## B40

**historical-nappe-lift** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/NappeSpinLift.lean) · liftMap_hom, liftMap_injective, omega_sq, omega_conjugates_tangent and conjugation_matches_nappe

Use the marked Cl(0,4) blades for the two quaternion generators and the volume element.

The historical lift is an injective homomorphism from Q₈ × C₂. The volume element squares to one and reverses each tangent axis, unlike scalar minus one.

Depends on [B39](#b39), [B26](#b26).

## B41

**one-form-sandwich** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/OneFormSandwich.lean) · chi_lagrangians, quadratic_lagrangians, cycle_preserves_chi_not_q and s3_relations

Use the specified rank-two linking form and its quadratic refinement.

There are three linking Lagrangians and only the X and Z choices satisfy the bosonic quadratic condition. The cycle preserves linking and can change the quadratic value.

Depends on [C24](#c24).

## B42

**four-state-braid** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/YetterDrinfeldR4.lean) · braiding_is_B, C_braid, C_equivariant and double_braiding_trivial_iff

Use the four-element quandle carrier, action and degree map.

The braid is the degree-controlled action with exchange. Its linear version obeys the braid relation and common equivariance. The double braid detects the specified linking distinction.

Depends on [B41](#b41).

## B43

**field-symbol-separation** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/QuaternionFieldAnomaly.lean) · w2_dies, beta_symbols, sym_pairing and symbol_class_nonzero

Keep the group three-cochain and the arithmetic symbol calculation in their declared domains.

The group pairing −3/2 detects the nontrivial class. The finite-group calculation cannot be transferred as nonvanishing in degree three over the rational function field.

Depends on [B28](#b28), [B36](#b36).

## C116

**Core-CXVI, odd-Clifford-interferometer** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ef9eb03fe7b2245b26c28d3a9a218d34718380d1/new/joint-acquisition-frontier/core-concordance-v1/core-cxvi-historical-nappe-annulus/CORE-CXVI-HISTORICAL-NAPPE-CLIFFORD-ANNULUS-SANDWICH.md) · §§1–2

Use the eight-dimensional spin annulus, the specified exchange W of equal quaternionic sectors and the actual historical return T_b. Admit an odd tangent quarter and its inverse. Begin in the common +1 eigenspace of X and C.

The marked products e₃e₄, e₂e₄ and e₁e₂e₃e₄ realize G,V and C on that carrier. The two quarters bracketing one return yield final C sign (−1)ᵇ. The original label algebra commutes with C and cannot generate an odd crossing.

Depends on [C114](#c114), [C115](#c115), [B37](#b37), [B40](#b40), [G53](#g53).

## G65

**spin-blades** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ef9eb03fe7b2245b26c28d3a9a218d34718380d1/new/joint-acquisition-frontier/core-concordance-v1/core-cxvi-historical-nappe-annulus/replay.py) · Integer signed permutation replay

Fix the displayed blade matrices and clear the two quarter-turn denominators.

All 16 blades and 256 product and orthogonality pairs pass. The final nappe signs are +1 and −1 respectively. These calculations assume the stated gate and return.

Depends on [C116](#c116).

## U73

**joint-occurrence-pools** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f9792d21a935c55bc3efc99bca4dbb9e22a321a/new/master-unification/joint/ACCESS.md) · §1

Use the 256-address packet and joint quantum records. Supply the unrestricted pool and the nine zero-reply pools of the chosen singular frames.

These pools certify existence of a perfect occurrence decoder. Positive linear weighting has optimal factor 17. Even all 270 complete frame pools can miss selection dependence.

Depends on [U66](#u66), [U68](#u68).

## U74

**private-audit** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f9792d21a935c55bc3efc99bca4dbb9e22a321a/new/master-unification/joint/AUDIT.md) · §§1–2

The verifier privately audits cell averages. The selector sees the returned record only. Save r=2m−s signs with 1≤r≤m−1 in the specified interior coupling model.

The sharp minima are 2ʳ deterministic cells, 2ʳ−1 independent contrasts given the global mean, 2r+1 fixed linear comparisons, 2r adaptive depth and r forward private products.

Depends on [U73](#u73), [U63](#u63).

## U75

**coherent-selection** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f9792d21a935c55bc3efc99bca4dbb9e22a321a/new/master-unification/joint/activity/README.md) · §§2–3

Assume perfect registration and coherent selector access to labels with no additional distinguishing log. The selector cannot act on the verifier meter. Let τ be the minimum coefficient one-norm expressing the honest vector in the extra-pair vectors.

Exact reproduction of the honest meter after filtering has maximal passing probability 1/τ². If no expression exists this is zero. A record left outside selector access can change this optimum.

Depends on [U68](#u68), [U73](#u73).

## U76

**share-selection** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f9792d21a935c55bc3efc99bca4dbb9e22a321a/new/master-unification/joint/operator/README.md) · Threshold table

At d=16 keep k fewer than 2N Bell shares and a meter with error bounded at every address. Preserve the entire conditional Bell marginal before giving out the meter. Allow a different coupling per target.

Zero or one share cannot isolate one address. Two or three shares permit isolation at error 1/256 and four or five at 1/65536. Guessing without abstention has success at most 2/256.

Depends on [U66](#u66), [U73](#u73).

## J62

**radial-bracket** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8835a0ee18b8020cdfc5fe5a416d1f229c6127fc/new/nonabelian-fusion/Bracket.lean) · exactCriterion, iffSeparated, exception and formalColumn

Use the stated formal radial operators for any finite site set. For the separation formulation require the initial bit to be false.

Bracket is equivalent to uniformity and to existence of a normalized solution. Under the starting condition it is equivalent to separation. The all-true string refutes dropping that condition.

Depends on [J33](#j33), [J44](#j44).

## J63

**origin-null-equations** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8835a0ee18b8020cdfc5fe5a416d1f229c6127fc/new/nonabelian-fusion/Origin.lean) · modeEq, transportTwo, transportThree, origin and simultaneous

A separated bit sequence starts false. Use the formal series coefficients and scaled Euler actions at the finite site set.

The unique normalized solution of the site equations also satisfies both origin null equations. No analytic convergence assumption enters this formal statement.

Depends on [J62](#j62).

## G66

**native-cone** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/397232d3d408761df78ed212e7155991b5f621e1/new/force-geometry-claim/native/organic/cone.obl) · Four algebraic directions and ordered lines

Declare (1,0), (0,1), (1,1) and (1,−1) and use the native line, compose and witness operators.

Ten of twelve ordered line squares are one, two are four. Every one of the 24 stars composes. Each attached witness has square zero. Each outer chord has square 64 or 256. All 74 judgments and their individual reversals pass.

Depends on [B24](#b24), [G64](#g64).

## G67

**native-cleavage** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/397232d3d408761df78ed212e7155991b5f621e1/new/force-geometry-claim/native/organic/profiles.obl) · Four profiles

Generate the two missing profiles by other and the two read columns by compare. Target their change.

The first comparison leaves cases 2 and 3 together, with opposite answers. Two comparisons derive the joint answer for one change. Eight judgments and reversals pass.

Depends on [G48](#g48), [G56](#g56).

## G68

**cone-and-chart** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/397232d3d408761df78ed212e7155991b5f621e1/new/force-geometry-claim/PROOF.md) · The cone from the traceless square

Write the traceless coordinates as a=x, b=z−t and c=z+t. Distinguish that construction from the chart under Reads and the twin controls with arbitrary cell labels.

The square becomes x²+z²−t². The Killing form evaluates to eight times this square. Native distinct-end lines give the positive stratum and shared witnesses the nonzero null stratum. The negative stratum has no port. The old collision still holds for freely supplied cell labels.

Depends on [G66](#g66), [G67](#g67), [B23](#b23), [G50](#g50).

## G69

**odd-sector-exchange** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f3f2a6b5a86ee48b2b52528d982be57ad56ca1f3/new/native-odd-crossing/native/odd-crossing.obl) · Eight basis arrows

Use the sector columns of the eight even matrices H,C,X,Z,G,V,A,B and the odd exchange W.

All eight even outputs equal the input sector and W complements it for every arrow. Both rules are deterministic. Their forced values differ. Nineteen judgments and reversals pass. The supplied table does not implement W.

Depends on [C116](#c116), [G65](#g65).

## G70

**unsigned-twist** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f2ef357a80540c97e8ee2f330474690400566447/new/native-twist-sign/native/twist-unsigned.obl) · Both twist values and all eight arrows

Keep the basis input and unsigned output of the returned action.

Cases 0 and 8 collide. Even adding sector and sign leaves this plus-sector pair indistinguishable. Three judgments and reversals pass.

Depends on [C115](#c115), [G69](#g69).

## G71

**minus-sector-sign** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f2ef357a80540c97e8ee2f330474690400566447/new/native-twist-sign/native/twist-minus.obl) · Restriction to negative sector

Condition on the four negative-sector arrows under both twists. Admit a signed output relative to the specified reference.

The sign bit equals the twist. The unsigned record still fails to determine it. Three judgments and reversals pass. The admitted sign reference is stronger than a phase-insensitive sector measurement.

Depends on [G70](#g70), [B37](#b37).

## G72

**traceless-chart-replay** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/397232d3d408761df78ed212e7155991b5f621e1/new/force-geometry-claim/lean-axioms.lean) · 27 axiom requests on the pinned V6 sources

Use the shared-port and traceless definitions. For chart_forced require linearity, predicate respect, swap and the axis reading.

The shared port is the kernel. Nonzero null traceless elements are precisely the commutators of exterior elements sharing one port. The chart under these four hypotheses is Chart k for some positive k. The imported declarations use only standard Lean axioms.

Depends on [G68](#g68), [B23](#b23), [G50](#g50).

## B44

**port-notions** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/PortNotions.lean) · class_is_bracket, shared_is_bracket, class_iff_shared, complex_is_bracket and complex_iff_shared

Use a nonzero vector and its image under the traceless matrix. Take rational coordinates when passing to Gaussian rationals.

The port tests agree with vanishing of the determinant bracket with the image. The scalar extension comparison preserves this test on the embedded vectors.

Depends on [B20](#b20), [B24](#b24).

## B45

**cone-scale-integrability** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ConeField.lean) · weyl_integrable, flat_gauge and joins_integrable

Join neighboring grid cells by invertible matrices. Use the induced nonzero link scales and the stated plaquette law.

Flatness on every elementary square is equivalent to existence of a potential giving all scales by ratios. Rescaling at individual cells preserves the flatness test.

Depends on [B22](#b22), [B44](#b44).

## B46

**graded-scale** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/540ea1b7a4d66b97553d79e5e7c65d7f9e82aff0/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ConeFieldTranspose.lean) · graded_joins_integrable and transpose_swaps_halves

Use the graded joins including the allowed transpose operation and the invertibility assumptions on each link.

The scale integrability criterion extends to the graded joins. The transpose exchanges the two indicated halves. This concerns the scale field, independently of the C76 cocycle.

Depends on [B45](#b45).

## B47

**foundation-crosswalk** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a2a12f2ae96183a5faf79c3b74e5339ef55caec8/new/joint-acquisition-frontier/historical-foundation-intake/HISTORICAL-FOUNDATIONAL-CROSSWALK-20270102.md) · SymTFT table

Compare the historical source versions at 8de022d4 with the later geometric and spin constructions.

The chart, boundary, braid, twist selection and cone lift have historical proofs. CXI–CXVI give further explicit maps between those results. The source table describes their domains.

Depends on [B37](#b37), [B40](#b40), [B41](#b41), [B42](#b42), [B44](#b44), [B45](#b45), [C116](#c116).

## B48

**primary-v6-index** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a2a12f2ae96183a5faf79c3b74e5339ef55caec8/new/joint-acquisition-frontier/historical-foundation-intake/V6-PRIMARY-LEAN-ALL-478.tsv) · 478 V6 source locations

Use the listed commit, path and Git object columns.

All 478 distinct paths resolve to their recorded blobs. Individual declarations have separate evidence including B20–B30 and B36–B46.

Depends on [B47](#b47).

## B49

**C76-detector-chain** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a2a12f2ae96183a5faf79c3b74e5339ef55caec8/new/joint-acquisition-frontier/historical-foundation-intake/C76-41-STAGE-INDEX.tsv) · Stages 1–41

Each step changes the allowed preparation, return, observation or continuation. All 41 listed sources match their pinned Git objects, byte sizes and SHA256 digests.

Stage 16 preserves blindness under arbitrary composition of invariant acts. Stage 32 distinguishes an exact rate from finite samples. The width and history results at stages 38–41 concern their own operation menus. A source match alone cannot verify the entire chain.

Depends on [B31](#b31), [B32](#b32), [C115](#c115), [B47](#b47).

## G73

**disjoint-witness** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/121e659586e44e5ea236d72f523bd4b3a7f102ae/new/force-geometry-claim/native/organic/interior.obl) · Ordered disjoint pairs and a third line

Use all twelve ordered lines on the four declared directions. Compare the square of the pair commutator N with the native witness square of the commutator of a third line with N.

Eight pairs have square −16 and all their witnesses are positive. Sixteen have square 32 and each admits a negative witness. Native replay gives 160 positive and 128 negative witnesses, no zero. All 288 reversed judgments fail.

Depends on [G66](#g66), [G68](#g68), [G72](#g72).

## G74

**nappe-turn** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/121e659586e44e5ea236d72f523bd4b3a7f102ae/new/force-geometry-claim/native/organic/nappe.obl) · CXII cases with compares before and after turns

On the sixteen generated orbit cases read compare(p7). Turn by p6 or p7 and read p7 again.

The p6 turn complements the nappe bit on every case. The p7 turn fixes it. Four native judgments and their reversal controls pass. This realizes the Boolean crossing. Equality of the coherent annulus operators requires more than equality of that output.

Depends on [G53](#g53), [C116](#c116), [G69](#g69).

## G75

**native-interior-scope** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/121e659586e44e5ea236d72f523bd4b3a7f102ae/new/force-geometry-claim/PROOF.md) · Cone and nappe sections

Keep the signs of line square, pair-commutator square and witness square separate. Use the four-direction model and the E-chart record.

The disjoint-pair experiment extends the star experiment. One negative witness identifies an exterior commutator in this bank. An interior commutator gives only positive witnesses. The nappe-bit turn supplies a separate native sector change.

Depends on [G73](#g73), [G74](#g74), [B40](#b40).

## G76

**nappe-and-chart-imports** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/121e659586e44e5ea236d72f523bd4b3a7f102ae/new/force-geometry-claim/lean-axioms.lean) · Expanded 35 axiom requests

Use the declared V6 import tree and the rational real-pair and conjugate-pair hypotheses.

The replay adds the two discriminant signs, ordering, quaternion lift and the volume-element tests to the 27 chart reports. It preserves the positive-scale hypothesis of the chart and the distinction from a scalar sign.

Depends on [G72](#g72), [B39](#b39), [B40](#b40).

## J64

**formal-coefficient-cap** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4b59ad12e442b3d9e57291b79d5cb68c2296d77f/new/nonabelian-fusion/Estimate.lean) · Radial.coefficient

The finite-site formal radial equations hold and the seed coefficient is one.

Absolute value at each multi-index is bounded by the stated rate raised to its weight. This bound supplies the convergence estimate.

Depends on [J63](#j63).

## J65

**radial-convergence** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4b59ad12e442b3d9e57291b79d5cb68c2296d77f/new/nonabelian-fusion/Converge.lean) · Radial.evaluate and atZero

Use a capped series and a complex base point with rate times norm strictly below one.

The analytic sum equals the series grouped by total weight. At zero it recovers the constant coefficient.

Depends on [J64](#j64).

## J66

**analytic-comb** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4b59ad12e442b3d9e57291b79d5cb68c2296d77f/new/nonabelian-fusion/CombLine.lean) · CombLine.equivChart, first and line

Fix the finite number of sites and the complex parameter g in the specified Fibonacci chart.

Near the origin the normalized chart is analytic, the top coordinate is one and the real part of the indicated Hermitian pairing is positive. The chart has the declared inertia equivariance.

Depends on [J65](#j65).

## J67

**comb-immersion** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4b59ad12e442b3d9e57291b79d5cb68c2296d77f/new/nonabelian-fusion/Tangent.lean) · CombLine.tangent and immersion

At the origin assume the complex parameter g is nonzero.

The derivative in the singleton channel i is g times projection i. Thus the chart derivative is injective there. The theorem does not assert global injectivity.

Depends on [J66](#j66).

## J68

**eight-call-exclusion** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8744020d3e6bf8c7823b5a5563538263a96fa864/new/recovery-eight/README.md) · Computer-assisted theorem

Stationary hidden qubit and the prescribed two-label trace input. The source uses an exhaustive certificate in addition to the arithmetic lemmas.

The report excludes exact deterministic recovery in eight further contacts. Its three prefix-specific total lower bounds are 15, 14 and 13. The large search has separate verification requirements.

Depends on [J57](#j57), [J60](#j60).

## J69

**twelve-call-cuts** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8744020d3e6bf8c7823b5a5563538263a96fa864/new/recovery-eight/CUTS.md) · Simultaneous condition on complete paths

Use the stated eleven-call error lower bound and a hypothetical exact twelve-contact controller. Weight each raw node by the unconditional deletion defect under the specified replacement.

Every cut meeting each full path once has weight at least 1/7421703487488. Routing gives a submeasure of at least this mass on full paths with the node capacity constraints.

Depends on [J36](#j36).

## J70

**recovery-capacity** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8744020d3e6bf8c7823b5a5563538263a96fa864/new/recovery-eight/Capacity.lean) · Recovery.unit, quarter, half and deficit

Use the stated integer capacity and Gaussian-unit arithmetic.

All four printed declarations replay. They check the local numerical reduction without independently certifying the complete search.

Depends on [J68](#j68).

## J71

**recovery-flow** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8744020d3e6bf8c7823b5a5563538263a96fa864/new/recovery-eight/Flow.lean) · Flow.routing

Use the finite binary refinement of the rooted tree with integer units after common scaling.

The routing lemma replays for the stated capacity model. Passage from the physical experiment to its tree uses the deletion argument.

Depends on [J69](#j69).

## C117

**Core-CXVII, generated-port-geometry** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6d45a2fccd486b062d6d9d30131a0bbc19996fd1/new/joint-acquisition-frontier/core-concordance-v1/core-cxvii-historical-port-generation/README.md) · §§1–4

Admit the shared-vector transport T(u,v)=(u+v,v), its inverse and the harmonic quarter J(u,v)=(−v,u) on signed integer representatives. For the cone use the specified chart and permit positive rational weights.

The Euclidean algorithm gives exactly the rational projective directions. The same words reach every primitive projective line at n=2ᵏ, 3n/2 choices. For two weighted rank-one forms the determinant divided by their weights is the squared bracket, recovering the dyadic intersection parameter. Two positive rational terms suffice for each rational positive definite form. Real completion needs additional structure.

Depends on [B20](#b20), [B44](#b44), [C111](#c111), [G51](#g51), [C113](#c113), [G72](#g72).

## G77

**generated-port-replay** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6d45a2fccd486b062d6d9d30131a0bbc19996fd1/new/joint-acquisition-frontier/core-concordance-v1/core-cxvii-historical-port-generation/replay.py) · Exact rational and finite checks

Use the integer seed, allowed transports and the bounded samples in the companion program.

The replay checks 1584 rational directions, all 1533 primitive projective lines across moduli 2 through 512, and 43512 determinant and subgroup-intersection cases. Integer words alone cannot add an irrational direction.

Depends on [C117](#c117).

## G78

**prepared-sector-control** · finite-rust · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a1de3bdabc13c829fc6b7630f24051fd424d75cf/new/native-clifford-interferometer/native/interferometer.obl) · Four cases with two possible X signs

Supply the sector columns calculated from the odd-quarter interferometer and two X eigenstate preparations on the plus sector. Allow the reference sign to vary.

Odd sector alone collides at 0 and 3. Its XOR with the prepared X-minus bit determines the twist. Raw return, even controls and the single-quarter eigenstate flag do not. All 14 judgments and their reversals pass.

Depends on [C116](#c116), [G69](#g69), [G74](#g74).

## G79

**odd-interferometer-replay** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a1de3bdabc13c829fc6b7630f24051fd424d75cf/new/native-clifford-interferometer/replay.py) · Matrix construction and bank generation

Use the actual historical return as input, the four odd generators, four plus-sector preparations and both twist values.

On all 32 runs the sector bit is twist XOR the prepared X-minus bit. The 256 compatible even sandwiches keep the plus sector. Both the generated native bank and the result file match the source bytes. The coherent quarters remain an input.

Depends on [G78](#g78), [G65](#g65).

## C118

**Core-CXVIII, orthogonal-fusion** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d3bb94eef9ed78abb27dd099284e203c4b08a3e2/new/joint-acquisition-frontier/core-concordance-v1/core-cxviii-entropy-fusion-causal/README.md) · Statement and limiting families

Primitive integer ports in the harmonic positive chart, s the dot product, b the bracket, g=(s²−b²)/(s²+b²). Use the plus ray and a Born reading for entropy.

Signed anticommutator 2gI gives compression defect (1−g²)P. Maximum entropy forces odd b and maximal relative fusion at every dyadic level. The converse fails even with b=1. The compact involution action vanishes throughout.

Depends on [C117](#c117), [F09](#f09), [F10](#f10), [G51](#g51).

## G80

**signed-defect-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d3bb94eef9ed78abb27dd099284e203c4b08a3e2/new/joint-acquisition-frontier/core-concordance-v1/core-cxviii-entropy-fusion-causal/replay.py) · calc and dyadic limits

Admit the enumerated primitive directions and finite moduli.

Check compression, parity and distinct biases at identical resolutions. The unbounded limits use the report's formulas.

Depends on [C118](#c118).

## C119

**Core-CXIX, thermal-square** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d3bb94eef9ed78abb27dd099284e203c4b08a3e2/new/joint-acquisition-frontier/core-concordance-v1/core-cxix-holonomy-temperature-fusion/README.md) · One generated square and fusion separation

Use (1,0),(0,1),(1,1),(1+x,1), rational x≥1 and the historical positive spectral reading.

Holonomy eigenvalues −x and −1/x give weight x²/(1+x²), contrast r twice this weight minus one and normalized spectral action r²/2. The x=1 and 9 examples agree modulo eight and in the six bracket valuations but disagree thermally.

Depends on [C118](#c118), [B20](#b20).

## G81

**thermal-square-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d3bb94eef9ed78abb27dd099284e203c4b08a3e2/new/joint-acquisition-frontier/core-concordance-v1/core-cxix-holonomy-temperature-fusion/replay.py) · Square and dyadic controls

Use the script's discrete generated squares and precision.

Check rational holonomy and matched residues. The logarithmic thermal check is numerical.

Depends on [C119](#c119).

## C120

**Core-CXX, thermal-dynamism** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d3bb94eef9ed78abb27dd099284e203c4b08a3e2/new/joint-acquisition-frontier/core-concordance-v1/core-cxx-l2l3-thermal-fusion/README.md) · Sharp envelope on the same carrier

Take L1=1, L2=a positive and connectivity κ, qubit contrast r in [0,1], running axis bias g and natural binary entropy h.

D=a(1−L3)=aκ times the difference exp(−h((1+r)/2))−exp(−h((1+rg)/2)). For positive aκr the maximum occurs exactly at g=0 and zero exactly at parallel axes up to sign. At r=0 every axis gives zero.

Depends on [C119](#c119), [C13](#c13), [Y15](#y15).

## G82

**dynamism-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d3bb94eef9ed78abb27dd099284e203c4b08a3e2/new/joint-acquisition-frontier/core-concordance-v1/core-cxx-l2l3-thermal-fusion/replay.py) · D and thermal tests

Admit the listed contrasts and directions.

Replay the finite entropy envelope numerically, including the degenerate contrast and alternative generators.

Depends on [C120](#c120).

## C121

**Core-CXXI, critical-dynamism** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ae4e9d736146f1c07f765be60d22498533d8a30/new/joint-acquisition-frontier/core-concordance-v1/core-cxxi-dynamism-critical-binary/README.md) · Exact all-size theorem

Full rank-r continuation span on full charge space. Add orthogonal records, a pure state of weights p, diagonal Walsh signs and a running generator resolving R=2^r classes.

Mean signed defect is 1−sum p², at most normalized motion 1−exp(−H(p)), with equality exactly for uniform support. Full uniform occupation gives D maximum L2 κ (1−1/R). Merging energy sectors changes the denominator to the number accessible.

Depends on [G02](#g02), [C120](#c120), [F09](#f09).

## G83

**spectral-record-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ae4e9d736146f1c07f765be60d22498533d8a30/new/joint-acquisition-frontier/core-concordance-v1/core-cxxi-dynamism-critical-binary/replay.py) · Walsh and histogram loops

Use 32 rational distributions through rank eight and small integer histograms.

The 24 uniform-support checks and 6,648 exhaustive histogram controls distinguish exact Parseval from numerical entropy comparisons.

Depends on [C121](#c121).

## C122

**Core-CXXII, null-compass** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ae4e9d736146f1c07f765be60d22498533d8a30/new/joint-acquisition-frontier/core-concordance-v1/core-cxxii-five-velocity-conformal/README.md) · Exact compatible ten-coordinate subproblem

Restrict to g=η/f² with f positive, normalized value one and zero first derivative at the event. Use the specified nine null directions and curvature convention.

Ric=2H+η trη H for H the Hessian. Nine null readings leave H=cη invisible and scalar curvature 24c fixes it. This ten-coordinate protocol excludes Weyl curvature. Equating the scalar read to the five-velocity volume measurement requires a congruence.

Depends on [G03](#g03), [B45](#b45).

## G84

**null-compass-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ae4e9d736146f1c07f765be60d22498533d8a30/new/joint-acquisition-frontier/core-concordance-v1/core-cxxii-five-velocity-conformal/replay.py) · Symbolic Ricci calculation and rank

Use the listed order of symmetric coordinates and scalar row.

The null matrix has rank nine and the augmented determinant is 10871635968. The symbolic metric calculation checks the Ricci expression at the normalized event.

Depends on [C122](#c122).

## B50

**historical-physical-crosswalk** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d3bb94eef9ed78abb27dd099284e203c4b08a3e2/new/joint-acquisition-frontier/historical-foundation-intake/PHYSICAL-BRIDGES-HISTORICAL-TO-CURRENT.md) · Historical physical bridge list

Use the historical corollary labels and explicit source paths.

The physical ledger predates the finite fusion calculation. A path match locates a source and leaves its individual proof obligations intact.

Depends on [B47](#b47), [B48](#b48), [C120](#c120).

## B51

**historical-tree-census** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ae4e9d736146f1c07f765be60d22498533d8a30/new/joint-acquisition-frontier/historical-foundation-intake/HISTORICAL-CORPUS-LOCATOR.md) · Tree locator and path overlap

Use the listed historical trees and dated registry.

The path comparison distinguishes historical V6, C76 and later concordance citations. Matching paths cannot certify all 106 corollaries.

Depends on [B50](#b50), [C122](#c122).

## B52

**early-physical-portfolio** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4ae4e9d736146f1c07f765be60d22498533d8a30/new/joint-acquisition-frontier/historical-foundation-intake/PRE-V6-PHYSICAL-AND-PORTFOLIO-CONTINUITY.md) · Original theory and V3, pre-cutoff portfolio

Keep version-specific measurement definitions and independent physical premises.

The earlier theory, measurement ledger and portfolio supply additional predecessors for the physical correspondence beyond the V6 formalizations.

Depends on [B51](#b51).

## G85

**odd-quarter-support** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a6828c953c4c28e84b6996156c9d0f5c82fe49d0/new/native-odd-quarter-profile/PROOF.md) · Arrow support and native execution

Represent a single profile action by one output arrow, or a compatible label by a signed permutation.

A Clifford quarter gives two nonzero components on every arrow. No product of the compatible labels realizes it on this encoding. This excludes neither a larger representation nor a new coherent gate.

Depends on [C116](#c116), [G79](#g79).

## G86

**odd-profile-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a6828c953c4c28e84b6996156c9d0f5c82fe49d0/new/native-odd-quarter-profile/replay.py) · Execution and support checks

Use the finite native actor cases and compatible labels.

The 128 profile operations and 256 label actions are compared with the odd two-component outputs.

Depends on [G85](#g85).

## G87

**native-nappe-center** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f6dabf4911e821febd8ad4a40be7d32cd35c096f/new/native-nappe-character/PROOF.md) · Native characters and annulus contrast

Use the sixteen C76 cases and readers 1,3,143,128. Admit a single nonzero J8 actor.

Exactly 64 and 84 always flip the nappe. Only 64 preserves the central character. The annulus center preserves sectors and the odd exchange crosses them. A Boolean flip cannot identify these operations.

Depends on [G78](#g78), [G85](#g85).

## G88

**native-geometry-controls** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ffce2b5f1c3ad2cc7eb14b239766094be64d94c0/new/force-geometry-claim/PROOF.md) · Cleavage, generated ports, occurrence and twins

Use native comparisons, historical transport and the declared traceless chart.

Shared incidence and opposite turn profiles give geometric tests. Duplicated profiles with opposite cell labels still collide, as can original comparisons before later expression.

Depends on [G68](#g68), [G72](#g72), [G87](#g87), [C117](#c117).

## M109

**seven-coordinate-plane** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/46c89ab223054c3b1bfe8d8f60ce20133a971582/new/integration/report-40/02-plane.md) · Lemma and six-variable example

Two binary quadratic forms with zero constant terms, linear terms allowed.

Seven dimensions force a common totally zero plane. The six-dimensional counterexample prevents lowering this threshold.

Depends on [M106](#m106).

## M110

**joint-response-span, Integration40** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/46c89ab223054c3b1bfe8d8f60ce20133a971582/new/integration/report-40/01-gram.md) · Theorem 1

Perfect sender with message dimension at most 32, aligned F8 product chart and full latest-line and coherent recovery interface.

At least 3/254 of squared retained Pauli response escapes any binary eight-space and 1/36 escapes every nine-space projecting onto both slots. Retained ranks 23 through 25 require span at least ten.

Depends on [M109](#m109), [M106](#m106).

## M111

**double-skew-price** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/da131998352faa79bf9ef155387e9e0d68639779/new/integration/report-40/03-price.md) · Theorem 2

Use the five-qubit perfect sender and aligned product frame.

Local and double-skew squared responses are at least 72 and 864, with map ranks at least 3 and 27. At least 31 joint words respond. Each has bias at most 15/16.

Depends on [M110](#m110).

## M112

**joint-gram-remainder** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/da131998352faa79bf9ef155387e9e0d68639779/new/integration/report-40/04-defect.md) · Theorem 3

Keep constant retained test and partner isometries while relaxing the full Gram identity. Use the stated h,k,Y and symmetric remainder norm σ.

Squared Gram loss equals 2(128k−h−128−Y)+512σ². Dropping the last term is sharp in the specified octonion join.

Depends on [M111](#m111).

## M113

**actual-message-support** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/da131998352faa79bf9ef155387e9e0d68639779/new/integration/report-40/05-force.md) · Support table

Measure actual message support 26 through 32.

At support 26 the floors for binary span, local rank, joint rank and joint words are 11,5,43,51. At 32 they are 9,3,27,31. A budget requires the minimum over admissible supports.

Depends on [M111](#m111), [M112](#m112).

## U77

**hidden-annulus-memory, MasterXIII** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2ffdcf6f50b10c1933841e998bb6b5edf0edccc8/new/master-unification/joint/ANNULUS.md) · Conclusive mass and deterministic case

Balanced probe, equal priors, known coupling, joint phase-sensitive access to all returned factors, hidden marginals P,Q.

Optimal deterministic success is (1+F(P,Q))/2 for root fidelity. Exact conclusive mass maximizes tr Y for 0≤Y≤P,Q. Distinct nonorthogonal pure tags can leave zero exact yield.

Depends on [G79](#g79), [U75](#u75).

## U78

**sealed-batch-retention** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2ffdcf6f50b10c1933841e998bb6b5edf0edccc8/new/master-unification/joint/BATCH.md) · §1 direct certificate

Frozen classical records, private uniform slot selection, complete transcript z, g groups and conditional corrected uniformity.

Best error sums minority counts divided by batch size. Exact protection retains at most g times the sum of per-transcript minimum group counts, attained by balancing. An unrecorded group wire invalidates the guarantee.

Depends on [U73](#u73), [U74](#u74).

## U79

**binary-occurrence-rigidity** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2ffdcf6f50b10c1933841e998bb6b5edf0edccc8/new/master-unification/joint/BINARY.md) · §§2–3

Single binary classical meter and a return with address-independent marginal, perfect joint occurrence decoding.

Within each occurrence fibre the joint observation cannot distinguish other addresses. A third meter outcome breaks rigidity. A third coherent share can change the small-error law.

Depends on [U76](#u76), [U77](#u77).

## U80

**binary-certificate-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2ffdcf6f50b10c1933841e998bb6b5edf0edccc8/new/master-unification/joint/Joint.lean) · Joint.splitRecovery, residual and separation

Assume disjoint Boolean flags or the stated rational norm bounds and cross term c=1−2e.

The masked split recovers its selected flag. The squared residual is at most 4e(1−e). The arithmetic checks do not prove the full physical channel law.

Depends on [U79](#u79).

## U81

**late-channel-criterion, MasterXIV** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/64a8832b8a99bd5a955f03c15679b860f24acfff/new/master-unification/later/SHARE.md) · §§1–3

Two early Bell shares and complete third-share channel Φ, matched minority fraction ε and error budget R≤ε.

Sharp unrestricted pV is bounded by sqrt(R(2ε−R))/2, attained with full access. The uniform linear law pV≤7R/8 holds iff Φ kills each signed translation crossing the decoder set.

Depends on [U79](#u79).

## U82

**sharp-retry-horizon** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/64a8832b8a99bd5a955f03c15679b860f24acfff/new/master-unification/later/RETRY.md) · §§1–2

Known stationary complex channel with m-dimensional memory, complete returns and free word menu.

Testing exact equality on crossing directions for every word through m²−1 is necessary and sufficient for all finite lengths and uniformly sharp. Approximate prefix agreement gives no such guarantee.

Depends on [U81](#u81).

## U83

**companion-choi-test** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/64a8832b8a99bd5a955f03c15679b860f24acfff/new/master-unification/later/TAG.md) · §§1–3

Index-one cyclic difference-set meter with r≥3 frequencies, companion channel to full accessible support of dimension a.

No positive-mass filter on registered positive counts exactly imitates the honest meter iff the Choi rank is ra. An inaccessible environment of smaller dimension cannot maintain this condition.

Depends on [U75](#u75), [U81](#u81).

## U84

**retry-dimension-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/64a8832b8a99bd5a955f03c15679b860f24acfff/new/master-unification/later/Return.lean) · Later.horizon and arithmetic

A sequence starts at least one and is bounded above by d.

A nonincreasing step occurs before index d. The channel application additionally needs the span stabilization argument.

Depends on [U82](#u82), [U83](#u83).

## J72

**mixed-euler-commutator** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c1ec93fb7e2afd612a3e719e43a7c8b973f5d69b/new/nonabelian-fusion/Mixed.lean) · Weyl.Euler.mixed

Distinct sites in the declared differential operator system.

The scaled second and third operator commutator equals the stated mixed right side on every input.

Depends on [J62](#j62).

## J73

**radial-two-pivots** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c1ec93fb7e2afd612a3e719e43a7c8b973f5d69b/new/nonabelian-fusion/TwoPivots.lean) · Radial.twoPivots, oneOmission and allThird

Nonzero multi-index, with separation and initial false sign for the third-order extension.

Two distinct diagonal pivots survive. Removing one site still determines a zero-seed solution under the lower-coefficient equations.

Depends on [J72](#j72).

## J74

**radial-complete-recovery** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c1ec93fb7e2afd612a3e719e43a7c8b973f5d69b/new/nonabelian-fusion/Complete.lean) · Radial.recoverAll

Separated sign sequence starting false and formal series with seed one.

The moving equations except any one chosen site are equivalent to the complete system including the origin and third-order conditions.

Depends on [J73](#j73), [J67](#j67).

## J75

**radial-interval-data** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c1ec93fb7e2afd612a3e719e43a7c8b973f5d69b/new/nonabelian-fusion/IntervalData.lean) · Radial.intervalData and adjacentData

Separated signs and specified omitted interval, additionally initial false for the adjacent case.

Arbitrary interior coefficients extend uniquely under the outside equations. Adjacent omissions permit an arbitrary one-variable series.

Depends on [J73](#j73).

## H48

**three-target-rigidity** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/99dad8bdd8eafd484cb853cb39956865f9acb3f4/new/hidden-return/33/RAYS.md) · §§33.4–8

Original eight turns, 135 writes, full tests, pure preparations and one-step displacement dimension at most one.

At most three targets are exceptional. Fifty levels are necessary and sufficient. Equality forces stationary reference rays with gates fixed up to phases and common basis.

Depends on [H42](#h42), [H45](#h45).

## H49

**local-blind-braid** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/99dad8bdd8eafd484cb853cb39956865f9acb3f4/new/hidden-return/33/LOCAL.md) · §§33.9–12

Blind displacement rank at most one, with the eight physical conjugations satisfying the local involution, commuting and braid equations.

Even mixed preparations require at least fifty levels. Without the physical equations a cheaper candidate must admit a nontrivial cut with at least 44 simultaneous block-diagonal blind directions.

Depends on [H48](#h48).

## H50

**continuing-private-history** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4198eb4901b0ad083f91fd57664a564531c3c93a/new/hidden-return/33/READER.md) · §§33.13–15

Use the two continuing instruments on the rank-50 carrier, full contrast and the specified adaptive cuts.

The same requested law permits different private displacement growth. At depth three the two reported dimensions are 31 and 32, at depth six both are 506.

Depends on [H49](#h49).

## H51

**slow-displacement-lemmas** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4198eb4901b0ad083f91fd57664a564531c3c93a/new/hidden-return/33/proof/Slow.lean) · Slow.cut, propagate and invisible

Assume 50≤n+k with k≤6 or equality before deterministic postprocessing.

At least 44 dimensions remain in the integer bound. Equal results remain equal under the same branch. Additional geometric assumptions enter the physical proof.

Depends on [H49](#h49), [H50](#h50).

## J76

**sixteen-fine-histories** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8e8e7a7bf58f7979bdb676b8265f065e837579f1/new/sparse-deletion/README.md) · Computer-assisted theorem

Stationary hidden-qubit model, deterministic exact twelve-contact cat preparation, refined spectators and padded stops.

Some forbidden formal identity requires at least sixteen fine histories and a record has at least eight parallel output kets. This is a necessary condition.

Depends on [J69](#j69), [J71](#j71).

## J77

**haar-infidelity-charge** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8e8e7a7bf58f7979bdb676b8265f065e837579f1/new/sparse-deletion/MASS.md) · Weight definition and bound

Use the stated dephasing, dead-phase constrained sparse decompositions and independent Haar matrices with mixed initial memory. Admit the finite search certificate.

Charged mass L plus 2^11 times 7200 times mean infidelity is at least 2^−24. Zero L therefore excludes exact preparation.

Depends on [J76](#j76), [J60](#j60).

## J78

**twelve-deletion-witness** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8e8e7a7bf58f7979bdb676b8265f065e837579f1/new/sparse-deletion/WITNESSES.md) · Physical heralded outcome

Use the separated formal word with a fixed memory and postselection.

The displayed witness has all twelve deletions active. The deletion requirement alone cannot exclude a successful record or imply a deterministic controller.

Depends on [J76](#j76).

## J79

**sparse-matrix-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8e8e7a7bf58f7979bdb676b8265f065e837579f1/new/sparse-deletion/Sparse.lean) · Sparse.twelve and threshold

Use the indicated two-by-two formal matrix operations and integer counting premises.

The commutator sandwich identity and rounding threshold check in Lean independently of the controller search.

Depends on [J78](#j78).

## M114

**gram-clipping-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/da131998352faa79bf9ef155387e9e0d68639779/new/integration/report-40/Core.lean) · Integration40.clipped and repair

Integer defect identity, volume inequality, support bound and nonnegative remainder as specified.

The scaled shortfall satisfies 8(864u−y)≤5d. The Boolean repair also checks independently of the channel derivation.

Depends on [M112](#m112).

## H52

**braid-dictionary-checks** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4198eb4901b0ad083f91fd57664a564531c3c93a/new/hidden-return/33/native/BraidChecked.lean) · Cert_Braid judgments

Use the corrected bank with the stated ForceDictionary dependency.

The finite cover, refutation and force certificates elaborate. They do not establish that physical gates obey the ideal equations.

Depends on [H49](#h49), [H51](#h51).

## C123

**Core-CXXIII, complex-port-frames** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7faeb5c07ef9a8d434dddc0bf27705ee4142e55/new/joint-acquisition-frontier/core-concordance-v1/core-cxxiii-complex-port-generated-lorentz/README.md) · §§1–3

Allow complex fixed directions ±i of the historical quarter J, normalized transport and concatenation of frame maps.

Gaussian Euclidean reduction generates all projective Q(i) addresses. Upper and lower shears generate SL₂(Q(i)) and preserve the Hermitian determinant by congruence. Fixed two-port loops preserve or exchange the two lines, so arbitrary frame changes require more access.

Depends on [C117](#c117), [C122](#c122), [B20](#b20).

## G89

**complex-frame-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7faeb5c07ef9a8d434dddc0bf27705ee4142e55/new/joint-acquisition-frontier/core-concordance-v1/core-cxxiii-complex-port-generated-lorentz/replay.py) · word, matrix and Cartan checks

Use the bounded Gaussian pairs and specified rational matrices.

Exact replay checks 2400 nonzero pairs, 125 matrix decompositions and two Cartan coefficients.

Depends on [C123](#c123).

## C124

**Core-CXXIV, scattering-dynamism** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7faeb5c07ef9a8d434dddc0bf27705ee4142e55/new/joint-acquisition-frontier/core-concordance-v1/core-cxxiv-lossless-scattering-dynamism/README.md) · Transfer pair and normalized center

Use rational t≥1, a=(t+1/t)/2, c=(t−1/t)/2, W=aI+cA for X or Y and normalize WW†. Fix the running generator X and positive L2 κ.

Both preserve Z with equal power transmission 1/a². The X state is stationary while Y reaches the thermal envelope of CXX at the same contrast 2ac/(a²+c²). They agree only at t=1.

Depends on [C123](#c123), [C120](#c120).

## G90

**scattering-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7faeb5c07ef9a8d434dddc0bf27705ee4142e55/new/joint-acquisition-frontier/core-concordance-v1/core-cxxiv-lossless-scattering-dynamism/replay.py) · Exact rational loop

Use reduced t≥1 with numerator and denominator at most sixteen.

Eighty transfer pairs check determinant, indefinite form, spectrum and the two dephasings.

Depends on [C124](#c124).

## H53

**sharper-blind-cut** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/afffbc2c8080c909adf8124c259b9ccbb3377410/new/hidden-return/33/LOCAL.md) · §§33.9 and 33.12, revised

Restrict the local relations to the blind image. Test squares for active letters and pair equations between distinct active and moving letters under the same rank-one hypothesis.

These weaker tests suffice for fifty levels. A cheaper reader requires a failed relation of rank at most three and at least 47 blind directions block diagonal on a nontrivial cut, sharpening the earlier 44.

Depends on [H49](#h49), [H51](#h51).

## H54

**sharper-cut-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/afffbc2c8080c909adf8124c259b9ccbb3377410/new/hidden-return/33/proof/Slow.lean) · Slow.cut, revised

Assume 50≤n+k and k≤3.

The new arithmetic conclusion is 47≤n. The failed-relation rank bound needs the geometric argument.

Depends on [H53](#h53).

## A66

**continuous-repair-price** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d9c6a959df460a395a017a678d17baaa9cad2f94/new/field-acquisition/CONTINUOUS.md) · §3 cut construction and internal counterexample

Fully disclosed walk of m nonzero edge rows with external sensor b and feasible initial invertible F. Use prefix and suffix kernels Aᵢ,Bᵢ, common kernel J and E=(F−I)J. Setup separate.

Exact turns are twice m+dim E+maxᵢ(codim(FAᵢ+Bᵢ+E)−codim(Aᵢ+Bᵢ)). Overlap pays on both sides. For internal sensor 1 and edges 3,1,2 the zero-defect bound need not be attained.

Depends on [A61](#a61), [A63](#a63), [A65](#a65).

## A67

**causal-parity-budget** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d9c6a959df460a395a017a678d17baaa9cad2f94/new/field-acquisition/CONTINUOUS.md) · §§1–2 switch and conflicts

Use the defined online switch, full width penalty and E independent timed conflicts on one play.

M+2E≥4k+1. Externality of every possible word excludes forcing the full penalty. This argument counts actual timed conflicts on a run.

Depends on [A66](#a66).

## A68

**parity-pressure-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d9c6a959df460a395a017a678d17baaa9cad2f94/new/field-acquisition/Continuous.lean) · Continuous parity_pressure, external_impossible and worst

Assume the listed rank, mark and cheap switch inequalities.

The natural number inequalities imply the pressure bound. With h positive, P≤k and E=δ=0 the full inequality fails. The transfer from histories to counts is separate.

Depends on [A66](#a66), [A67](#a67).

## M115

**shared-record-exclusion** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e14b6ec07b502c5c1b48329ece2539c8427f0d9b/new/integration/report-40/01b-shared.md) · Theorem 1B and lifted duals

Same perfect sender and aligned product frame. Compare projected binary spaces modulo local kernels and admit the integer certificates.

A shared linear record excludes every remaining nine-space. Span is at least ten for every retained rank, so at most six independent sharp Pauli labels are available. This strengthens the earlier rank-specific bound.

Depends on [M110](#m110), [M113](#m113).

## M116

**shared-dual-replay** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e14b6ec07b502c5c1b48329ece2539c8427f0d9b/new/integration/report-40/shared.py) · check and cases

Use the pinned seventeen duals on the projected forms with their prescribed scaling.

All 44,733 pointwise integer inequalities pass with strict cap 317/5. Each all-zero certificate is rejected. This checks the finite certificate part.

Depends on [M115](#m115).

## M117

**revised-message-table** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e14b6ec07b502c5c1b48329ece2539c8427f0d9b/new/integration/report-40/05-force.md) · Actual support table

Use actual dimension Q in 26 through 32 and the strengthened shared-space bound.

For Q=32 the revised span floor is ten, replacing nine in the previous table. Span ten in this interval leaves only 28 or 32 active levels.

Depends on [M113](#m113), [M115](#m115).

## M118

**shared-gram-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e14b6ec07b502c5c1b48329ece2539c8427f0d9b/new/integration/report-40/Core.lean) · Integration40.clipped and repair under revised source

Assume the scaled integer defect, volume, support and positivity inequalities.

The revised module retains the clipped bound and Boolean repair under its own source pin. The seventeen duals use separate integer checks.

Depends on [M114](#m114), [M115](#m115).

## C125

**Core-CXXV, common-frame-closure** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a649e2c66febccab5b92f0844c82e2239e94f30f/new/joint-acquisition-frontier/core-concordance-v1/core-cxxv-three-port-holonomy-closure/README.md) · Contract and exact group law

One common two-dimensional carrier over Q or Q(i), distinguished lines ∞,0,1, contextual pair switches and closed historical paths using generated auxiliary ports.

Even squares in all three pair contexts generate SL₂. Two contexts suffice with the odd triangle, and these minima are sharp. Fixing every line of the full triple throughout gives projectively trivial closed holonomy instead.

Depends on [C123](#c123), [B20](#b20), [C117](#c117).

## G91

**loop-closure-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a649e2c66febccab5b92f0844c82e2239e94f30f/new/joint-acquisition-frontier/core-concordance-v1/core-cxxv-three-port-holonomy-closure/replay.py) · square, triangle, params and shear loops

Use the historical determinant-preserving transport and given common coordinates.

Symbolic checks recover the two torus identities and the triangle J, with 147 Gaussian-rational shear controls. The common frame is supplied.

Depends on [C125](#c125).

## M119

**seven-late-questions** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9b0616dabf6e27647da291651e3c57088e1ef5dc/new/integration/report-40/01c-game.md) · §40.1C decision game

Same exact sender, seven independent aligned Pauli labels, equal priors on normalized sign projectors, question revealed to a message decoder.

Some question has error at least 3/71680 in the absence of a real nontrivial single-slot word in the span, or 3.60859 times 10^−10 divided by 49 otherwise.

Depends on [M115](#m115), [M116](#m116).

## M120

**gram-ledger-controls** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9b0616dabf6e27647da291651e3c57088e1ef5dc/new/integration/report-40/Core.lean) · Integration40.clipped and repair

Use the specified integer defect inequality and native dictionary.

The published Core source retains both printed checks. The game lower bound depends on separate sign estimates and dual witnesses.

Depends on [M118](#m118), [M119](#m119).

## H55

**private-displacement-scope** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f6298d22f0593c3d537e2dfa9fef514ff26ae16/new/hidden-return/33/REPORT-33.md) · §33.0

Two requests at contrast 1/15 through six commands in the 135-difference experiment.

The conditional pure and restricted mixed minima are fifty. The general minimum remains between thirteen and fifty. A conclusion on pure writes does not settle the degenerate mixed case.

Depends on [H48](#h48), [H50](#h50), [H53](#h53).

## U85

**decoder-divisibility** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2910e32ef302414be8dc239359132c22159efa4b/new/master-unification/later/COMPOSE.md) · §1 common predictive record

Full nondegenerate bank, late signed response directions, all words through the specified depth and a Bell decoder of minority size k.

A linearly protected decoder exists iff the size M of the joint predictive record divides k. At fixed k its power-of-two size is bounded by 2^ν₂(k). The R046 ceiling needs the extra spectral assumptions.

Depends on [U81](#u81), [G02](#g02), [C121](#c121).

## U86

**joint-late-share** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2910e32ef302414be8dc239359132c22159efa4b/new/master-unification/later/COMPOSE.md) · §2 joint obstruction

Use the perfect two-write sender remainder as the entire late channel on two independent third shares with early pairs accessible, aligned 16-level slots and Q≤32.

In either chart a slot and at most one turn admit a calibrated half-mass event with V≥sqrt(R(1/2−R)/3200) at every R between zero and one quarter.

Depends on [U85](#u85), [M111](#m111).

## U87

**decoder-divisibility-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2910e32ef302414be8dc239359132c22159efa4b/new/master-unification/later/compose.py) · Graph and word equality, channel checks

Use both native polar matrices and the pinned path and charge data.

All 1280 graph checks per chart agree. At depth one nine paired skew questions survive in E and none in U. Both have none at depth two. The finite Choi and 48 sign controls check.

Depends on [U85](#u85), [U86](#u86).

## U88

**coherent-count-control** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2910e32ef302414be8dc239359132c22159efa4b/new/master-unification/later/TAG.md) · §5 exact price

Known companion channel, K=7 and missed-registration bound one tenth. Compare independent and measured frequency labels.

Identical output states for every definite count can have maximum exact imitation yields 10% and 30%. A coherent comparison of counts one and two separates these channels.

Depends on [U83](#u83).

## C126

**Core-CXXVI, scattering-copy-cost** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8db339ddbc4fca03ee24b6eef4a8ec5a9adc7fe9/new/joint-acquisition-frontier/core-concordance-v1/core-cxxvi-actual-scattering-readout-cost/README.md) · Coherent output modes and center controls

Two pure lossless scattering outputs with equal priors and independent copies, joint readout, relative reflected phase i, power T between zero and one.

With q=T²+(1−T)² the minimum copies for error ε in (0,1/2) are ceil(log(4ε(1−ε))/log q). At either endpoint the rays coincide. A separately accessible center image changes the resource.

Depends on [C124](#c124), [U77](#u77).

## G92

**scattering-copy-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8db339ddbc4fca03ee24b6eef4a8ec5a9adc7fe9/new/joint-acquisition-frontier/core-concordance-v1/core-cxxvi-actual-scattering-readout-cost/replay.py) · test and final threshold

Use rational barriers at the eight listed powers of two and target error 1/10.

At t=64 exact powers give q^524≤9/25<q^523. Three independent X readings suffice on the different center interface. Only the entropy figures are approximate.

Depends on [C126](#c126).

## J80

**prefix-diversity** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/60fe22544ed586f8175e4aa4702c96e76921863f/new/prefix-diversity/README.md) · Computer-assisted theorem

Refined exact stationary hidden-qubit twelve-contact controller and the specified dead-phase constraints.

At least three nine-bit raw XOR prefixes support exceptional records, including at least two complement classes. These are formal histories, with no guarantee each occurs physically.

Depends on [J76](#j76), [J77](#j77).

## J81

**outside-prefix-mass** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/60fe22544ed586f8175e4aa4702c96e76921863f/new/prefix-diversity/MASS.md) · Proof and charge inequality

Choose up to two nine-bit prefixes before sector normalization and admit the stated sparse subtree tests and dephasing.

Outside the chosen families exceptional forbidden weight plus 2^11 times 7200 times the physical mean infidelity is at least 2^−25.

Depends on [J80](#j80).

## J82

**sibling-count-arithmetic** · lean-replay · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/60fe22544ed586f8175e4aa4702c96e76921863f/new/prefix-diversity/Diversity.lean) · Diversity.diversity and four

Positive branch counts, singleton candidates as stated, common earlier prefix and distinct next bit.

At least three branches survive. If neither side is a singleton the sum is at least four. The module elaborates without embedded axiom requests. The search assumptions enter separately.

Depends on [J80](#j80).

## C127

**Core-CXXVII, quaternion-loop-annulus** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/29e389c877dbe33291652237726676281c7963d8/new/joint-acquisition-frontier/core-concordance-v1/core-cxxvii-quaternion-port-loop-annulus/README.md) · Minimal independent nappe extension

Signed common pair AB with the triangle J and square through 1−i. Global central −I and an independent nonscalar commuting involution C.

J and D(i) generate Q8. Each C eigenspace needs at least two complex or four real dimensions. Doubling attains the minima of four complex or eight real dimensions. The odd sector exchange needs additional access.

Depends on [C125](#c125), [C114](#c114), [C112](#c112), [G87](#g87).

## G93

**quaternion-loop-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/29e389c877dbe33291652237726676281c7963d8/new/joint-acquisition-frontier/core-concordance-v1/core-cxxvii-quaternion-port-loop-annulus/replay.py) · Exact generated group, basis and commutant

Use J and D(i) in the given realification and independent copies.

Exact arithmetic checks 64 quaternion and 256 extended products, a four-dimensional real centralizer and odd sector exchange.

Depends on [C127](#c127).

## C128

**Core-CXXVIII, uniform-retry-tail** · physical-model · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/29e389c877dbe33291652237726676281c7963d8/new/joint-acquisition-frontier/core-concordance-v1/core-cxxviii-uniform-physical-tail-certificate/README.md) · Uniform residual bound

Complete observed prefix. Every stationary channel has a memory reset minorization with residual weight ≤c and refresh product error ≤η in trace norm on the reference density. Set k=c+η below one.

The trace-norm distance d to the refreshed linear subspace obeys d′≤kd+2η. Any fixed finite continuation has output trace distance at most the prefix value plus kⁿd₀+2η(1−kⁿ)/(1−k). Without the margin, finite approximate prefix tests remain insufficient.

Depends on [U82](#u82), [U83](#u83).

## G94

**classical-tail-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/29e389c877dbe33291652237726676281c7963d8/new/joint-acquisition-frontier/core-concordance-v1/core-cxxviii-uniform-physical-tail-certificate/replay.py) · Two-state instrument

Use the supplied classical memory, complete outputs and declared reset branch.

The rational tests check residual contraction and the future distinguishability bound for 35 instrument controls, including disclosure during a reset.

Depends on [C128](#c128).

## C129

**Core-CXXIX, relative-reset-optimization** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f00311ad1cf1d9868bdbfa2e0d8a5e1f6560787f/new/joint-acquisition-frontier/core-concordance-v1/core-cxxix-relative-reset-certificate/README.md) · Fixed density minorization and Choi dual

Supplied installed CPTP channel with unnormalized Choi J in input, output, memory order and fixed refresh state τ.

The maximum relative reset weight is the greatest λ≥0 with K positive semidefinite, output partial trace λI and K⊗τ≤J. Weight exceeding the product error gives the contraction margin in CXXVIII. Ordinary full-output forgetting is stronger.

Depends on [C128](#c128), [U82](#u82).

## G95

**relative-reset-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f00311ad1cf1d9868bdbfa2e0d8a5e1f6560787f/new/joint-acquisition-frontier/core-concordance-v1/core-cxxix-relative-reset-certificate/replay.py) · Flagged reset example

Uniform memory reset, flag revealing the input on reset and otherwise retained input with a common symbol.

For weights 1/8, 1/2, 7/8 and 1 the exact relative reset optimum equals the chosen weight while every full-output replacer has zero weight.

Depends on [C129](#c129).

## B53

**historical-portfolio-pins** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f00311ad1cf1d9868bdbfa2e0d8a5e1f6560787f/new/joint-acquisition-frontier/historical-foundation-intake/PRE-CUTOFF-64-PROGRAM-CONTINUITY.tsv) · 64 dated program rows

Resolve paths against 8de022d471f67a481a2bd96e3844c7040e960a61. The map itself lives on the later parent branch.

All 64 distinct program IDs match their historical Git blobs. The historical statuses are 23 ready, 37 needing audit closure, two broken extensions and two upper/lower gaps. The proposed current relations need proposition-level verification.

Depends on [B52](#b52).

## B54

**historical-S1-channel** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/programs/S1.md) · S1 discarded-side law

Channel N on a main input with an extra discarded k-level subsystem allowed to be entangled across n uses.

The worst simulation input rank drops from r_N(n,ε) to ceil(r_N(n,ε)/kⁿ). Rank r before the trace gives rank at most rkⁿ afterward. Grouping the spectral components into purifications attains the converse.

Depends on [B53](#b53).

## C130

**Core-CXXX, nappe-resolvability** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5e57bb4eb81543ab3b0fe7d48686168af389859a/new/joint-acquisition-frontier/core-concordance-v1/core-cxxx-nappe-resolvability/README.md) · Exact finite-error sector theorem

Trace-preserving expectation onto a direct sum of matrix blocks of size d with multiplicity m, error ε in [0,1) measured by half trace norm, independent product channel.

Worst input rank at n uses is ceil((1−ε) max(d/m)^n). Hidden nappe has rank one and resolving both sectors gives ceil((1−ε)2^n). Both interfaces can transmit one qubit per use. The physical expectation is supplied.

Depends on [B54](#b54), [C127](#c127), [U77](#u77).

## G96

**nappe-rank-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5e57bb4eb81543ab3b0fe7d48686168af389859a/new/joint-acquisition-frontier/core-concordance-v1/core-cxxx-nappe-resolvability/replay.py) · mass and Bell input

Four finite sector families, four tolerances and the pure two-qubit Bell preparation.

Exact spectral tests achieve the rank cap and reject one fewer when possible. The hidden nappe example has input rank one and output I₄/4.

Depends on [C130](#c130).

## B55

**historical-S12** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/programs/S12.md) · Fixed classical reports and recoverable pair coherence

Even eight-bit inputs, delayed weight-two query, calibrated product crossover at one fifth, accessible classical flags.

The tilted product basis attains 16/25 with the public report and zero output qubits. The flat-affine optimum 13148/78125 imposes a writer restriction. Seven private bits suffice for arbitrary public laws.

Depends on [B53](#b53), [W09](#w09).

## B56

**historical-F03** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/programs/F03.md) · Sharp entropy bounds at fixed binary encoding width

Finite poset with independent fair activations, ideal record and optimal affine width d at least one.

With d points the minimum in bits is min over b of b+(d−b)/2^b. Allowing more points at width d gives the different minimum 2−2^(1−2^(d−1)).

Depends on [B53](#b53).

## C131

**Core-CXXXI, s12-private-flags** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d79cd021435288ed423015be75f2c250a2295bff/new/joint-acquisition-frontier/core-concordance-v1/core-cxxxi-s12-minimum-classical-flag/README.md) · Exact attainment theorem and sharp critical exponential accounting

Strictly positive calibrated reports on the full binary rank r space, scalar Kraus rows, accessible private flags and generating shifts with simultaneous affinity saturation.

Every active row is a character times a fixed phase and the square root of its weighted report law. Completeness gives the weighted off-diagonal equations. Minimum worst support per report gives the private alphabet. For independent uniform public ell-bit reports it equals 2^max(r−ell,0).

Depends on [B55](#b55), [C121](#c121).

## G97

**flag-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d79cd021435288ed423015be75f2c250a2295bff/new/joint-acquisition-frontier/core-concordance-v1/core-cxxxi-s12-minimum-classical-flag/replay.py) · Character mass and calibrated column products

Uniform public reports in ranks one through seven and the even-sector crossover at one fifth in two through six coordinates.

All 49 public alphabet tests give uniform character mass. The tilted product sums give the identity on each tested even sector.

Depends on [C131](#c131).

## C132

**Core-CXXXII, biased-activation-width** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d79cd021435288ed423015be75f2c250a2295bff/new/joint-acquisition-frontier/core-concordance-v1/core-cxxxii-biased-activation-width/README.md) · Signed difference criterion, biased entropy and fixed width

Finite partial order with independent activation p strictly between zero and one, q=1−p, affine injectivity on the ideal record and arbitrary decoding.

The kernel must avoid every nonempty order-convex difference. Entropy divided by binary entropy is the sum of q to the strict upper count. At width equal to size n the minimum is min over b of b+(n−b)q^b. At unrestricted size and width three it is min of 1+2q and 1+q+q²+q³. The sufficient chain bound covers small p at any fixed width.

Depends on [B56](#b56).

## G98

**order-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d79cd021435288ed423015be75f2c250a2295bff/new/joint-acquisition-frontier/core-concordance-v1/core-cxxxii-biased-activation-width/replay.py) · Ideal differences and linear kernel search

All topologically numbered posets through size five and q in {1/5,1/2,4/5,9/10}.

Full affine width agrees with height at most two and the rational lower envelope is attained at every tested size and bias.

Depends on [C132](#c132).

## B57

**historical-U1-redraw** · reported · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/programs/U1.md) · Independent redraw on countable quandles

Both arguments drawn independently from the same current law. Eventual actors generate the orbit partition.

The program reports asymptotic uniformity on finite positive-mass orbits and vanishing largest atoms on infinite ones. The countable extension needs its own review.

Depends on [B53](#b53).

## C133

**Core-CXXXIII, redraw-rate** · conditional · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7587cbc09a39da85743e98c3ee8d48b8274869af/new/joint-acquisition-frontier/core-concordance-v1/core-cxxxiii-native-markov-redraw-rate/README.md) · All-time exact contraction and local rate

Nondegenerate binary alternating bank of size M=4^n, independent current-law redraw and full support on K=M−1 nonzero grades with initial minimum mass m.

Distance to uniform in Euclidean norm contracts by at most 1−Km(1−λ) per step. The sharp local factor λ is zero at n=1 and (M/2−1+2^(n−1))/K otherwise. Preserved zero mass w adds laziness, replacing a factor f by w+(1−w)f.

Depends on [B57](#b57), [G02](#g02), [N45](#n45).

## G99

**redraw-controls** · finite-acquisition · [source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7587cbc09a39da85743e98c3ee8d48b8274869af/new/joint-acquisition-frontier/core-concordance-v1/core-cxxxiii-native-markov-redraw-rate/replay.py) · Integer comparison matrices

Full nonzero symplectic banks of ranks two through ten in steps of two.

The positive comparison matrix squares to M/4 times identity plus M/4 times the all-ones matrix. Explicit turn counts agree through rank six.

Depends on [C133](#c133).
