# The first mark and the boundary that can keep it

**A perfect pairing can move a state. Two perfect pairings still cannot distinguish a first marked state by the anonymous structure of that state.** If an observer keeps a mark through every completed turn, both of the individual moves that constitute that turn must erase marks on infinitely many inputs.

This study concerns a mathematical obstruction to a compulsory first observation. A write means a transition from the joint blank register to a nonblank register. A reset means the reverse transition as a change of status. Neither term refers to consciousness or to the loss of the complete microscopic state.

The [combined proof](CausalLaw.lean) contains the earlier two-monitor development followed by [the new results](Emergence.lean). The two interactive figures in the package explore the same fixed machine. Figure 1 varies its register reading. Figure 2 varies the set of delays at which all marks survive.

## 1. What the record forced

### The Two-Matching Rigidity Theorem

**Input.** A set X with two named perfect matchings A and B. Each sends every state to a different mate and sends that mate back. They may coincide. The state has no other distinguished labels. A permissible endpoint is reachable by a finite word in A and B. Different inputs may follow different finite words. This definition permits adaptive choices and does not require that any word be executed.

A current-state predicate P is intrinsic here if every bijection commuting with A and B preserves P. This is a necessary symmetry test for any parameter-free rule using the named pair alone. No assumption of invariance under interchange of the names is needed.

**Conclusion.** For every endpoint rule T of this kind and every x,

    P(Tx) ↔ P(x).

**Proof.** Write g = BA, applying A first. Cancellation reduces every word to gᵏ or gᵏA. The latter is conjugate to A for even k and B for odd k, so it cannot fix a state. If gᵏ fixes x then it fixes either mate Jx, since gᵏJ = Jg⁻ᵏ. Thus every word fixing x fixes Jx.

On the component of x send wx to wJx, and fix the complement. If wx = vx, the word v⁻¹w fixes x and hence Jx. The proposed map is well defined. Applying it twice gives the identity, and left multiplication by either generator commutes with it. It carries x to Jx. A predicate invariant under all these symmetries agrees at every adjacent pair, hence along any chosen path. ∎

[Anonymity.symmetry](CausalLaw.lean#L4311) · [Anonymity.adaptive](CausalLaw.lean#L4339)

**Consequence for two seven-corner monitors.** Give X the additional layout H × Q × Q with Q = Fin 7. Let e = (0,0) and let P mean that the registers are jointly blank. Take T bijective on the full layout. On initially blank inputs the hidden record is F(z) = πₕT(z,e), and the target is z. If the blank test passes the intrinsic symmetry test, T and its inverse preserve the blank slice. T restricts to a bijection on it. Hence F is bijective, its fibres are singletons, and there is no first write or hidden collision. No-reset holds vacuously as conservation of status.

This result applies to any such layout. In the earlier working two-monitor construction a write does occur. Lean therefore proves that its blank test fails the intrinsic symmetry test. The layout in that construction supplies an extra distinction. A predicate on two compared states or an independently distinguished reference need not satisfy the one-state hypothesis.

[Rigidity.noBoundary](CausalLaw.lean#L4365) · [Rigidity.notIntrinsic](CausalLaw.lean#L4407) · [Rigidity.portControl](CausalLaw.lean#L4413)

The guarded Obelisk port axiom is kept separate from this fixed-point-free global matching model. The port control reuses two permitted Seed interpretations with opposite behaviour on unequal ports. The proof does not identify the full vocabulary of Obelisk with an ordered pair of permutations.

### The Infinite Reset Theorem

Let P now mean **marked**. A strict arrow for g means that P(x) implies P(gx) for every x and that there is some blank x with P(gx). Under those two conditions, every odd word J = gᵏA resets infinitely many distinct marked states. This includes A and B individually.

**Proof.** The forward orbit of x never returns, since after the first step it is marked forever. Bijectivity then rules out any repeat. We have J² = 1 and JgJ = g⁻¹.

* If Jx is blank, use yₙ = gⁿ⁺¹x. These are marked. If Jyₙ were marked, advancing n + 1 steps would make Jx marked.
* If Jx is marked, use yₙ = gⁿJx. These are marked. If Jyₙ were marked, advancing n steps would make x marked.

In the second case reflection converts any repeat into a repeat on the orbit of x. Each witness family is infinite. The same argument works if any signed power of g has a strict arrow. For a strict unit turn, the complete set of globally safe word transformations is precisely gᵏ for k ≥ 0. Every negative power takes a sufficiently advanced mark back to x. ∎

![Atomic resets in the permanent ray example](Atomic.svg)

The figure projects away a bit flipped by each individual pairing. The bit prevents fixed points even at a fixed integer coordinate. Only reset arcs are drawn in the upper two rows. The witnesses range over possible inputs. They need not occur along every initialized trajectory.

[Dihedral.everyReflection and exactMenu](CausalLaw.lean#L3582) · [Rigidity.price](CausalLaw.lean#L4383) · [Rigidity.realised](CausalLaw.lean#L4396)

A strict reversible arrow needs an infinite orbit. A finite pair of seven-corner registers alone cannot supply it. The example below gives the hidden system an unbounded integer coordinate.

## 2. What it did NOT force

### The Boundary Spectrum Theorem

For any permutation g and marked predicate P write

    K(P,g) = { k ∈ ℤ | ∀ x, P(x) → P(gᵏx) }.

A delay is safe if **every** marked state remains marked at that sampled endpoint. Intermediate resets are allowed. K contains 0 and is closed under addition. These are all the universal restrictions on K. Every additive submonoid of the integers occurs on one and the same pair of perfect matchings by varying the register reading.

**One machine.** H = ℤ × Bool and X = H × Q². Put h = (1,1). For b equal to 0 or 1 use the following raw pairing.

    J_b(t,c,e) = (b − t, !c, e)
    J_b(t,c,q) = (t,     !c, q)     for q ≠ e

Both pairings are perfect. The product g = J₁J₀ advances t by one on the raw e track and fixes the other tracks. The integer is a coordinate of this example. A linear time parameter is not inferred from the primitive axiom.

**One variable reading.** For S ⊆ ℤ let Cₛ exchange e and h at positions in S and leave everything else fixed. The displayed update is CₛgᵏCₛ. It is reversible. Its moving track displays h at t ∈ S and e elsewhere. All other displayed states stand still under completed turns. Therefore

    no reset at k   ↔   S + k ⊆ S   ↔   native register transition at k.

Here native means that for each complete input some shared idle, A-signal or B-signal gives exactly the output of both seven-corner registers. The signal may depend on the whole input. This is a pointwise endpoint criterion. It does not establish a distributed protocol for selecting that signal. For an additive S containing 0, translation closure at k is equivalent to k ∈ S by testing 0 and using addition. This proves the converse for the entire spectrum.

[Register.nativeIff](CausalLaw.lean#L3707) · [Spectrum.classification](CausalLaw.lean#L3847)

### The Reverse Collision Theorem

For a displayed blank input, omit the unchanged bit c. The hidden record has the exact formula

    Fₖ(t) = t       if t ∈ S
            t + k   otherwise.

It identifies distinct inputs exactly when some t outside S enters S at t+k. The colliding pair is t and t+k. Applied to −k, this calculation yields

    no reset at k   ↔   F₋ₖ is injective.

This equivalence is proved for this whole chart family. A forward collision detects a write in the family. It leaves the reverse test undecided.

| Reading S | Initial t = −1, after one turn | After two turns | F₁(−1) and F₁(0) | Safe at +1 |
|---|---|---|---|---|
| ∅ | blank | blank | 0 and 1 | yes |
| {0} | marked | blank | 0 and 0 | no |
| {0} ∪ [3,∞) | marked | blank | 0 and 0 | no |
| [0,∞) | marked | marked | 0 and 0 | yes |

The last three cases share both raw preparations and both complete displayed outputs at the first step. For the empty reading, fixing the displayed blank at t = 0 changes its raw preparation. The first input at −1 is identical in all four cases. The globally reversible output keeps the two colliding histories distinct in its registers.

[Spectrum.balance](CausalLaw.lean#L3785) · [Cut.timeless and blink](CausalLaw.lean#L4111)

## 3. Exact minimum repair

Every classical recovery statement below uses **Obelisk.recovery_iff_constant_on_fibres**. A record admits a decoder for a target exactly when any two inputs giving the same record have equal targets.

### The One-Bit Repair Theorem

For a known S and k, the record Fₖ recovers the hidden input if and only if −k is safe. When it fails, a one-symbol supplement still collides. One bit suffices. Keep whether the first register is nonzero. On initialized inputs this distinguishes the only two possible output pairs e and h. Reconstruct the displayed output and apply Cₛg⁻ᵏCₛ. The hidden part is the original input. Thus the exact auxiliary alphabet has size one or two.

More generally, the inherited full-product theorem shows that for any bijective completed update obeying no reset, a first write exists somewhere exactly when the hidden projection on the blank slice collides. This existential statement does not determine a particular starting state or compel execution.

[Spectrum.repair](CausalLaw.lean#L3798) · [Extension.feedback](CausalLaw.lean#L3154)

### The Missing Interval Theorem

Choose m bits v and set

    Kᵥ = {0} ∪ {m+1+i | 0 ≤ i < m and vᵢ = 1} ∪ [2m+1,∞).

The sum of two nonzero elements is in the final tail. Hence every Kᵥ is additive. For every choice the same initial t = −1 writes at the first turn and has the same hidden collision with t = 0. All positive hidden delays collide, since Kᵥ has no negative elements. At an arbitrary signed sample i the complete displayed state on the first trajectory has position i−1 and shows a mark exactly when i−1 belongs to Kᵥ.

Consequently **all complete snapshots on this trajectory outside the m consecutive samples m+2 through 2m+1 agree**. Yet the global safety tests at delays m+1 through 2m independently read all m bits. For m = 4 this gives 16 profiles with identical records outside samples 6 through 9.

The record is the outside trajectory. The target is the entire function answering all signed delay queries. A supplementary tag succeeds exactly when it is injective on the bit vectors. Necessity follows from the common record and the separating slot tests. The achieving decoder stores v and tests membership in Kᵥ. The exact cost is m classical bits.

For a quantum tag, use normalized finite ensembles in a finite-dimensional complex Hilbert space. Each query has two linear output branches whose combined map preserves inner products and gives zero probability to the wrong answer. A separating query sends the supports of two distinct profiles into orthogonal branches. This forces pairwise orthogonal nonzero supports before the query. The minimum dimension is **2ᵐ**, attained by the basis indexed by v with projective masks for membership. This prices exact identification of the profile. It does not price the autonomous implementation of the infinite machine or any approximation regime.

[Freedom.fixedCollisions](CausalLaw.lean#L3918) · [Freedom.agreement](CausalLaw.lean#L3936) · [Freedom.cost](CausalLaw.lean#L3954) · [Freedom.quantum and quantumAttain](CausalLaw.lean#L3976)

## 4. Next foundational reduction

### The No-Return Theorem

For an allowed family M containing the identity and closed under composition, a persistent flag distinguishing x from fx exists **if and only if** no member of M sends fx back to x. Necessity follows by persistence. For sufficiency, mark precisely the set reachable from fx. For any proposed predicate P, the states satisfying P after every allowed continuation form the largest stable subpredicate of P.

If every finite word in the pairings is available, reversing the word is an allowed return. Thus a nontrivial no-reset law requires a restriction on continuations, a new distinction in the record, or a changed model of the operations. This pinpoints what would have to be explained by a richer interaction model.

[Direction.asymmetric](CausalLaw.lean#L3470)

### The Least Change Theorem

A direction-neutral extra condition gives an exact conditional derivation on the integer track. With d the discrete distance on a binary flag, require for all a ≤ b ≤ c

    d(S(a),S(c)) = d(S(a),S(b)) + d(S(b),S(c)).

This excludes a return to a previous value after an intervening change, even for nonconsecutive samples. It is equivalent to monotonicity in one of the two orientations. For a nonconstant flag exactly one unit direction is safe and natively implementable. The hidden record collides in that direction and is injective in the other.

If a−1 is blank and a marked, the entire reading is forced to be the ray t ≥ a. Every nonnegative delay is safe. All translates have the same underlying pairings. Recovering the precise ray from the pairings plus a tag therefore requires a tag injective on ℤ. The integer a attains this bound. No finite tag suffices.

The equality condition has exactly the strength of monotonicity up to reversal. It is a supplied principle. The two matchings alone cannot select this condition, the phase, a preparation, or a schedule.

[Cut.cost](CausalLaw.lean#L4015) · [Cut.derive and forced](CausalLaw.lean#L4060) · [Cut.unique and allDelays](CausalLaw.lean#L4079) · [Cut.phase](CausalLaw.lean#L4100)

---

### Verification and scope

* **Kernel.** [Lean source](CausalLaw.lean) and [axiom output](CausalLaw.log) include 298 inherited and 100 new lemmas and theorems. [Probe](Probe.lean) exercises the guarded continuation result. Lean 4.36.0, single-file checks, one thread, warnings as errors. Only standard axioms or none. No Lake builds.
* **Native replay.** [Earlier cases](replayed) include 38 core and 45 local fixtures. [New results](native.log) include ten SHA-256 checked core jobs, independent local recovery and memory tests, and the dimension-eight exact quantum example. The 2, 4, 8, 16 initial classes for m from 1 to 4 grow to 5, 12, 28, 64 classes when advancing through the nonnegative-query recognizer. Those latter counts describe a different task. Gapped fold tests at 3 and 7 and continuous ray tests at the same delays have separate receipts. The [rejected dimension-nine input](binary9.rejected.json) retains the binary-word engine's [dimension guard](reject.log). That implementation guard imposes no mathematical restriction on the dimension theorem.
* **Inspection.** [Audit](audit.log), [engine hashes](engines.sha256), [query transcript](queries), [interactive test log](visual.log) and the before and after digests are included. Both interactive figures are self-contained display fragments for the visualization host. The static figure is a coordinate projection of the example.
* **Reproduction.** From the unpacked folder on the configured host, run **sh Recheck.sh**. It requires the shared read-only Lean cache and the pinned Obelisk executables at the paths in the scripts. The other local sources are assembly fragments. The combined source can be checked directly without first compiling those fragments.

