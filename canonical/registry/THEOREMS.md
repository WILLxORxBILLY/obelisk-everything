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
