# C76 with two restricted objects and unknown copy phases

**With independently rephasable summands on the two objects, the collision survives every finite depth. With the same unknown relative phases on the two objects, one joint operation suffices.** The working operation exchanges the copy indices of a detector pair and the restricted tensor unit. Coupling the two detector halves directly from the two unit inputs gives a collision even when their phases cancel.

[Lean proof](Joint.lean) · [Guarded interface](Probe.lean) · [Kernel log](joint.txt) · [Guard log](probe.txt) · [Exact calculation](verify.py) · [Output](verify.txt) · [Replay](replay.log)

![A unit helper transfers its copy index to a detector pair](transfer.png)

## Experimental contract

The inputs are the zero twist and C76, encoded by t = 0,1. The target is t. Keep the [prior two-site free–forgetful adjunction](../adjunction/README.md), including ordinary transposes, but remove its operation J/4 on a single four-copy block. The four copies are identical plain slots in a restriction of a free object. A copy index is called a tag below. A payload is the original vector carried in that slot.

* In the reduced chart Q = Q₈, in the order 1,i,j,k,−1,−i,−j,−k. Zero in Lean denotes the identity. Let x(i)=y(j)=1 and x(j)=y(i)=0, extended additively modulo two. Transport by g adds y(g) to both sites. L = ker y consists of four elements 1,i,−1,−i indexed in this order by 0,1,2,3. A wire from p to q has exchange bit e = p XOR q. In the free basis the action sends a to ga with sign (−1) raised to t e x(g)x(a). Cups.multiplier checks the guarded CosetTransport chart.
* F induces by summing over g in Q, U forgets equivariance. The unit η adds the identity tag. The counit ε folds a tag into the payload by its transport action. R is free on the row with one vector to each destination. A = RR. Keep seed maps, induction, restriction of available arrows, units, counits, wire cups and caps, duals, adjoints, concatenation, shared whole-circle transport and closed traces. No independent vacuum-space closure, simple-line selection, or externally chosen phase standard is available.
* The new candidates are joint linear maps on two multiplicity indices within repeated copies of a common source, acting by the identity on the payloads. The two legs can transform with the same orientation or with the second dualized. The matrix at each use must be fixed by every allowed rephasing. In the unlabelled variant it must also be invariant under simultaneous permutations of the four copies. Closed continuations use these rules at every future step.
* The distinction between independent and shared phase changes is essential. Independent means that the two objects admit unrelated diagonal phase changes. Shared means that there is one matched copy space, with the same unknown change of coordinates on both occurrences, or its conjugate on the dual. No phase between different indices is given in the shared case. Matching the two occurrences up to one common scalar is still extra structure. Full stripping permits independent changes.

The question concerns operations on multiplicities. An arbitrary joint map on payloads could insert the answer or an extra junction. A gate carrying a separately supplied phase reference, two non-invariant gates whose settings are correlated by an external device, and new vacuum contractions also change the observation model. Passive re-expression of an entire circuit always transforms its matrices along with its vectors. Here the restriction is on which added matrices can be specified without a phase standard.

## Classification of the entire two-copy matrix

Write q=(a,b) for a column and p=(c,d) for a row. A simultaneous diagonal change with entries z_j multiplies a basis vector by z_a z_b in the ordinary orientation and z_a / z_b in the dual orientation. Hence a nonzero matrix entry must preserve every integer exponent

    w_j(a,b) = [a=j] ± [b=j].

Equality of these weights is sufficient for arbitrary unit phases by multiplication of their powers. It is necessary even if only single-coordinate quarter-turns are tested. No nonzero difference here is a multiple of four. Joint.weights and quarter_turns prove the exact discrete statements, so this argument does not rely on sampling phases.

| Rephasing group | Extra transitions besides the diagonal | Allowed entries out of 256 |
|---|---|---:|
| Independent | None | 16 |
| Shared, ordinary orientation | (a,b) → (b,a) for a≠b | 28 |
| Shared, dual orientation | (a,a*) → (b,b*) for a≠b | 28 |

![All three matrix supports](supports.png)

For independent phases, varying the second tag alone forces b=d. Equality of shared weights then forces a=c. Even selecting individual entries or supplying tag names cannot help. For an intermediate model let r_j be an additional relative mismatch on the second leg. Every supported entry must satisfy r_b=r_d. If the operation is anonymous and changes tags at all, simultaneous permutations move the changed second-tag pair to **every** ordered distinct pair. Thus all r_j must agree. Joint.obstruction proves this for any type of mismatch values. For a family of possible mismatches apply it to each member. One nonconstant member suffices to exclude detection in the anonymous model.

The extra symmetry assumption matters here. With just one mismatched coordinate, 22 entries survive before imposing permutation invariance. Keeping the affected copies distinguishable would permit exchanges in the remaining triple. The unlabelled requirement reduces the allowed support to 16.

## From diagonal support to the unbounded obstruction

The proof of Joint.strip removes diagonal joint operations from individual expanded histories. A diagonal coefficient can reweight a term without changing its tags. The remaining history uses only the previous generated maps. Joint.erase extends this reduction to arbitrarily interleaved shared transports and adjoints. This includes any finite use count and arbitrary finite numbers of wires.

For completeness, the older invariant, included in the same file, replaces each stack of tags by its group product and records the parity of each such product on exchange wires. Folding tags changes a sign potential by the counit exponent. Whole-circle transport adds another endpoint potential on even paths. Thus the twist exponent of every returning history is zero. The integer-weighted sums in Joint.obs agree term by term. This conclusion also holds for common complex coefficients and any classical processing of these equal readings. The Lean induction gives the path result. Interpreting typed matrix diagrams by expansion, extending coefficients and composing classical decisions are written deductions.

Joint.independent_no_go uses Obelisk.recovery_iff_constant_on_fibres to rule out decoding with independent rephasings. Joint.mismatch_no_go gives the anonymous mismatch result. The same obstruction applies to one-object invariant maps since they are diagonal. Two inputs to an added joint gate are therefore minimal in this family.

## Why phase cancellation alone does not detect

Start the two detector halves A and A* at identity indices with η on both. In ordinary orientation the shared weights only permit the original pair. In dual orientation one may move to (ℓ,ℓ*) coherently. Both halves then receive the same group action ℓh after the global action h. For g=h′ the four-wire closure has g²=h′² and the twist sign is positive. Joint.direct and direct_entry show this term by term for every invariant joint matrix on these inputs. After averaging the matched transfers, the answer is 8 in both theories. This direct test concerns the specified single insertion. The all-depth theorem uses independent phases or the anonymous mismatch hypothesis.

## One operation that does detect

Use the already available tensor unit 𝟙 as the second object. Its group action is trivial. On the first pair prepare η on U A. On the other leg apply the transpose of U ε_𝟙 to the unit vector. This makes a sum over **all eight** free tags and requires no selected stabilizer element. Use a joint swap of the two tags when they index the same source block, leaving unlike blocks fixed. Finish with U ε_A on the first object and η† on the helper. The helper readout is the adjoint of the ordinary unit in the old calculus.

    Input tags (1,g)          After the gate           Survives η† on helper
    g in L                    (g,1)                    yes
    g outside L               (1,g)                    no

Joint.involutive verifies the eight-index permutation. Joint.helper_flat, transfer, enumerate and agrees check the payload, surviving tags and multiplicities. No special element of L is selected by the gate. It swaps only the copy factors and does not exchange the payloads. A braiding of the entire objects would be a different operation.

At the transfer (1,ℓ) → (ℓ,1), the common phase cancels because z₁z_ℓ = z_ℓz₁. If the two frames are z and w the residual factor is the ratio of w_ℓ/z_ℓ to w₁/z₁, up to the convention for passive coordinates. The phase disappears for all ℓ exactly when the two frames agree up to a global phase. A second attaining matrix in dual orientation sends each matched pair to the sum over matched pairs and vanishes on unequal pairs. Start it with two unit tags and fold the helper by its counit. The swap is a permutation. The dual construction is an unnormalized rank-one map on the matched subspace.

Only the first detector half acquires the extra action. The two transports are now g=ℓh and h. The original four-wire cup, cap and trace impose b=ga, c=ha and gb=hc. The closure condition is g²=h² and the sign exponent is t y(g) (x(g) XOR x(h)). The new operation has created the relative displacement that the direct pairing lacks.

![One explicit branch of the unlabelled sum](path.png)

Joint.negative verifies this specific returning history with h=k and ℓ=−i. One starts at j,k*, inserts 1,1* around it, translates all wires by k, and uses the joint transfer on the first two. The middle indices both become −1. The negative sign for C76 occurs during the global step. The swapped branch enables it to return. No experimenter needs to isolate this branch.

## Exact criterion and attaining decoder

The sum over a,h at each relative power ℓ of i gives the following unnormalized contributions. The conventional normalization divides the total by 8 for the whole-circle average and 4 for the transfer. The swap needs no normalization as a gate.

| Input | 1 | i | −1 | −i | Sum | Normalized trace |
|---|---:|---:|---:|---:|---:|---:|
| Zero | 64 | 32 | 64 | 32 | 192 | 6 |
| C76 | 64 | −32 | 64 | −32 | 64 | 2 |

For general K let c_i be the column obtained by contracting the helper. In ordinary orientation c_i is the sum of K[(i,0),(0,j)] over j. In dual orientation it is the sum of K[(i,j),(0,0)]. In these formulas indices are powers, so 0 denotes the identity. The raw difference is 64(c₁+c₃). The old record plus this scalar recovers t exactly when c₁+c₃ ≠ 0. Anonymity gives c₁=c₂=c₃. Shared weight preservation reduces c₁ to one coefficient.

| Orientation | Exact nonzero coefficient required in this wiring |
|---|---|
| Ordinary | K[(1,0),(0,1)] |
| Dual | K[(1,1),(0,0)] |

Joint.exact_entry proves both tests. Joint.menu_iff treats a larger record of arbitrary weighted returning terms, useful for the lower bound. Its positive branch uses a single signed history. The physically weaker, unlabelled positive result is proved separately by Joint.oneShot_iff, canonical_col, canonical_score, detects, decoder and minimum. The actual summed detector succeeds with one insertion. Report C76 iff the normalized trace is below 4.

## Reproduction and scope

Run `bash replay.sh` in this directory. The replay checks the input digests, uses the read-only cache for two sequential Lean 4.36.0 checks with `-j1 -DwarningAsError=true`, compares the logs and repeats the historical fixtures and exact calculations. The static figures can be regenerated on macOS with `python3 -B figure.py`. No Lake builds are needed.

* [Joint.lean](Joint.lean) is self-contained above the cached imports. It retains 143 Cups and Tower results and adds 40 Joint theorems. [Probe.lean](Probe.lean) has seven results and uses the guarded C76 comparison, site action, factor and continuation criterion. It checks four stabilizer returns per site and the trivial unit factor. Both axiom logs contain only propext, Classical.choice and Quot.sound or smaller subsets. The proof formalizes the signed path and matrix model. It does not provide a hardware implementation of the added operation.
* [Exact replay](verify.txt) includes 19 historical fixtures and [nine additional controls](prior.txt) via the replay script. It independently recomputes the phases of 192 gauged cases and 24 auxiliary order-16 cases from the frozen parent finite model. All [216 rows](returns.json) match the prior calculation. The latter 24 give 16 versus 16 without transfer and 12 versus 4 with transfer. These are numerical checks. The Lean unbounded obstruction is in the reduced quaternion chart.
* Each orientation has eight anonymous Boolean kernels of which four separate. The three permutation orbits have sizes 4,12,12. Of the 256 relative quarter-turn assignments only four are constant. Of 65,536 ordered pairs of absolute frame assignments, 1,024 have the same relative phases. This is an exhaustive finite screen, distinct from the exact weight theorem. The [two supports](supports.json) and the first chart rows supply the controls tested at nine settings.
* The [native finite input](request.json) uses the identity control across all 216 cases. The direct matched average has the same values. Rows 0 and 24 collide at 8. The bit compares the assisted trace to half the control, accommodating the different normalizations of the auxiliary model. The two equivalent implementations yield the same bit. [Checked native result](checked.json) and [local recovery](recovery.json) give minimum one. The submitted [expected digest](expected.json) is `3ad97a6ad9acf75a7da9ddac14b0acb0fd7b153ca178839bf9d88c707835060d`.
* [Canon and closed-route queries](queries.txt) · [Historical replay](replay/fixtures.log) · [Source hashes](sources.sha256) · [Manifest](SHA256SUMS). The earlier borrowed-register exchange uses its own controlled-write primitives. Those operations were not imported into the tag language.

## 1. What the record forced

Independent copy phases leave only diagonal joint operations. All finite closed histories collide. Shared phases permit two types of off-diagonal transition. Only an operation that changes the relative transport in the tested return can expose C76.

## 2. What it did NOT force

The zero and C76 theories give identical closed records under independent phases. Direct matched transfer on the detector halves also gives 8 and 8. Matching relative phase choices across objects is additional structure. We keep the free seed, supplied boundary, ordinary wire adjoints, tensor unit, common scalar conventions and exact readout. Neither a generic joint payload map nor an externally calibrated phase reference is part of the model.

## 3. Exact minimum repair

Under full independent rephasing no finite sequence in this language recovers t. With common unknown relative phases, zero joint operations fail and a single tag swap with the tensor-unit helper attains recovery. One final bit suffices and is necessary. For anonymous operations, allowing even one nonconstant mismatch restores the obstruction. This counts added joint operations and output bits, without a claim about minimal microscopic gate count or sample complexity.

## 4. Next foundational reduction

Strip the ability to exchange just the tag factors while keeping payloads fixed. Given only monoidal structure maps of the free–forgetful functors, determine whether they supply the off-diagonal coefficient in Joint.exact_entry on a matched pair of multiplicity spaces. A functorial comparison that preserves the old balance invariant cannot do it. A successful construction would have to realize the transfer without introducing an independently chosen frame identification.
