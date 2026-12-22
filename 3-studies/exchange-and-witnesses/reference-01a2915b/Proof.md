# Can the fusion reference prepare and return itself?

[Start with the actual mixed ports and the two perpendicular planes](Boundary.md) · [Explore all 24 triples](index.html) · [Executable terms](Reference.obl) · [Coupled fusion exchange](Coupled.obl) · [Checks and reproduction](Evidence.md)

**The four-step reference is constructible. Its complex orientation is not forced.** Starting from one positive comparison, a fixed expression of two turns gives a quarter rotation on two internal replies and returns the entire triple. The returning reference for the four previously derived contact *channels* can be real. Once coherent operations are admitted, a symmetry and preservation requirement fixes a unique real preparation with three environment directions. The stronger demand to supply a prescribed quarter phase between arbitrary histories fails by conjugation.

These are three distinct statements. The first lives in the combinatorial language, the second in its explicitly declared coherent extension, and the third is a restriction on any real implementation including implementations with unbounded internal memory.

## I. An active contact without a schedule

The [D3 amendment](../../../ArkenOS/qntm-oblsk/obelisk/spec/D3/text.md) supplies comparison probes. [D7](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md) permits recursive otherness and paid change. Recovery is an external judgment. [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) gives the turn, [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) its factor-preserving crossing. The static language leaves execution and selection open. We give an explicit realization for those two missing roles on an active domain. No passive model is thereby compelled to interact.

Take a symmetric comparison with silent diagonal and a witnessed positive pair a,b. Use recursive disagreement of profiles, written +. In its binary completion the span of a,b is a nondegenerate plane. Indeed testing against b and a recovers the two coordinates. Set c=a+b. All three compare positively in pairs. A formal expression for c does not create an additional independent physical body. We authorize an ordered triple of profile slots, initialized by (a,b,other(a,b)). No third source, marked clock position, address history or choice of scalar phase is an input.

A **turn** is Tₐ(x)=x+B(a,x)a. Apply (a,x) ↦ (Tₐ(x),a) to slots 12 or 23, denoted L or R. This is the F19 factor action. The frozen four-state Bq on integer labels will enter as an observed factor below. Equating these two crossings on their raw carriers would be incorrect.

### The first selector is forced

There are 24 nonconstant triples of the three active profiles. Up to simultaneous permutation of the names their four shapes are exactly the following. Write dᵢⱼ for the current comparison of slots i and j.

| Shape | Representative | (d₁₂,d₂₃,d₁₃) | L sends to | R sends to | Required |
|---|---|---|---|---|---|
| I | aab | 011 | I | II | R |
| II | aca | 110 | III | IV | L |
| III | baa | 101 | IV | III | L |
| IV | cba | 111 | II | I | R |

Require one adjacent forward crossing, no inactive move, reversibility and independence from renaming a,b,c. Shapes I and III have only one active edge. Their images occupy II and IV. Reversibility leaves only III for II and I for IV. Each shape is a six-element orbit with trivial stabilizer, so permutation of the shapes is sufficient as well as necessary. Removing activity permits always L or always R, with fixed points. Dropping reversibility permits collisions.

Write

    h = d₁₃ + d₂₃ = B(x+y,z)
    k = d₁₂ + d₁₃ = B(x,y+z).

All bit sums are XOR. **L fires iff h=1.** Only present participants enter that expression. The native [SAT calculation](native/policy.result.json) returns exactly one assignment, 0110 in table order. The [force graph and phase fold](native/attack.log) independently reject both contrary choices once the mandatory moves are fixed. The two replies evolve by

    (h,k) ↦ (k,1+h).

This map has square (1+h,1+k) and fourth power identity. Observing h alone yields four continuation classes because the next h is k. This is [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) on the actual repeated interaction. [Native memory result](native/future.result.json)

Even the two reply coordinates can be read directly from the next and previous permitted sides. In signs H=(−1)ʰ, K=(−1)ᵏ the rule is (H,K) ↦ (K,−H). The real operator J therefore satisfies J²=−I. The signs in this sentence are a representation of the bits. The recurrence was derived before choosing them.

**The first obstruction.** The unique one-crossing rule U has raw orbit

    aab → aca → baa → cba → ccb → cac → bcc → abc → aab.

At the displayed starting point a fourth contact restores the replies and exchanges a and c while fixing b. For aab, the returned triple is ccb. No continuation made solely from the internal comparisons distinguishes them. A receiver holding the original a can. In the same-carrier problem we owe the stronger return.

### The repair costs exactly two turns

Use one fixed expression for every contact. All right-hand sides depend only on the present triple.

    u = turn(other(x,y), other(y,z))
    v = turn(x, other(z,u))
    C(x,y,z) = (v, other(y, other(u,v)), y)

From the generated triple it gives

    abc → aab → aca → bcc → abc
     00    01    11    10    00       (h,k)

No slot index from a previous iteration and no external branch bit enter the formula. On all 24 inputs C is U except at shape II, where it is U⁵. On that shape the adjacent crossing word RLL gives the same transformation. That identity certifies preservation of the total factor action, without scheduling a three-letter word in the update. Evaluating the fixed expression requires actual permission to combine profiles. A device restricted to one F19 crossing per microscopic move cannot do this repair in four moves.

The two possible outputs with the correct next shape inside any F19 orbit are U and U⁵. The orbit has size eight, verified by closing both generators from every input. With one choice per shape, each circuit uses U to the total power 4+4m, where m is the number of corrected shapes. Hence full restoration holds iff m is odd. Eight of the sixteen lifts restore. For each corrected shape the shortest forward F19 word costs three crossings. The minimum sum of word lengths on a complete four-shape circuit is six under this macro-operation convention. No uniqueness of the repaired expression is assumed.

Here is a lower bound for the more permissive expression model. Allow arbitrary free XOR and sharing of intermediate profile results. Represent a profile expression by its four values on aab, aca, bcc, abc. Equivariance transports these values to all 24 inputs. Initially only the span of x,y,z is available. After a turn with arguments in the current span, adjoin its output and take the span again. This covers every straight-line expression with that number of turns by induction on evaluation order. The [exhaustion](native/costs.log) gives one span at zero turns and twelve additional spans after one. None contains all three required output columns of any restoring F19-compatible lift of the given shape cycle. Two restoring lifts attain two turns. The formula above is one of them. This bound counts profile turns with no additional constant or test oracle.

For active profiles a renaming acts as the full permutation group on a,b,c. Two active slots have only two shapes, equal and unequal. They cannot present four distinguishable internal replies without another state or a marked reference. Three active ordered slots suffice.

## II. Same dynamics as the frozen crossing, at the level actually observed

The dictionary

| h,k | 01 | 11 | 10 | 00 |
|---|---|---|---|---|
| pair | 01 | 30 | 23 | 12 |

intertwines the derived update with [Bq(i,j)=(2i−j,i) mod 4](../../obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean#L123). Choosing a starting point for this dictionary is a convention. Neither the update nor any of the four states is loaded from a phase table. [Lean](proof/Probe.lean) checks the bridge using the actual frozen Bq, then checks the profile rule on all 24 triples with the executable dictionary's own turn, comparison and otherness definitions. The compiled output of [Reference.obl](Reference.obl) independently follows the four calls from the generated seed.

**Paid scalar lowering.** Let r=d₁₂ and p=d₁₂+d₂₃+d₁₃. On the trine p is the indicator of three distinct entries. Expanding the two turns gives

    x′ = y + r x + p y
    y′ = y + z + (p+r) x
    z′ = y.

For the first equation use u=y+z+p(x+y). When p=0, v=Tₓy. When p=1, v=x and r=1. The second equation follows by substitution. The direct scalar expansion uses six products. A shared expression cuts this to four. Form g=(p+r)x and w=p(x+y), then x′=y+g+w and y′=y+z+g. Each of g,w costs two scalar changes. On all 24 starts the six supplied coordinate rows and three comparison rows span dimension nine. Adjoining the output rows raises that dimension to thirteen. An XOR adds no dimension and each scalar product adds at most one, even with arbitrary sharing and nesting. Thus **four paid change gates are necessary and sufficient** with this input menu. [Changes.obl](Changes.obl) and [rank calculation](proof/rank.log). Computing the comparison rows from raw coordinate bits is an additional cost in a different menu.

## III. Let the surviving participant select the return

Take the [earlier exceptional domain](../lifecycle-01a2915b/Filter.md) {13,12}. These labels are pairs among six different data occurrences. They should not be confused with the integer pairs of the Bq dictionary. The fusion constraints are 14,15,16. The desired exchange translates by 23, the action of two vacancy backtracks. The mixed comparison ℓ(x)=B(x,24) reads zero on 13 and one on 12. It changes under this translation. Use a single update

    G(x,t) = (x+23, C^(1+2ℓ(x)) t).

Here t is the trine triple and C³=C⁻¹. There is no next-instruction port. On a second application ℓ has complemented, so the two exponents sum to four. **The data and all three reference profiles return exactly.** The exponent is notation for a combinational expression. [Coupled.obl](Coupled.obl) computes forward and inverse from the same inputs and uses the Boolean identity a + ℓ(a+b) to select each output. It tests both data values times all 24 triples. The input ℓ encodes the two data labels. The constant positive reply is the witnessed edge. The six coordinate inputs are the present triple. The expected columns are test oracles only. No call to recover drives the process. This is a digital implementation with fanout. Its two iterations are a verification unrolling of a single present-state law.

The scalar path through this program discards no data distinction after two uses. A basis input can still leave an observable path record after the first use. For any raw reference start the two possible shifts differ by two and go to distinct positions. Returning the register after a second use does not erase a copy already left with another participant.

## IV. Force the quantum reference from the demanded action

We now change the execution contract explicitly. [v8](../../obelisk-v8/SPEC.md) separates the right to evaluate Boolean terms from the right to interfere amplitudes. Give the four positions in one C orbit orthonormal labels and let C act by its real permutation matrix. Permit a real trace-preserving completely positive preparation, with no phase input and no external outcome-selected operation. These permissions are stronger than the D7 query grammar.

### Why the minus sign is determined

Ask that the two paths of G exchange the labels coherently, with a nontrivial relative action, and return a common reference state ρ for arbitrary input matrix units. The diagonal outputs require CρC* = ρ. For a two-step path difference the corresponding off-diagonal term is C²ρ. To decouple with a definite relative multiplier it must equal λρ. Since C⁴=I and ρ is nonzero, λ²=1. The trivial choice is +1. Requiring the exchange paths to be distinguishable by interference leaves **λ=−1**. No complex orientation has been used.

Put P₋=(I−C²)/2 and P₊=(I+C²)/2. The preceding test forces support on the two-dimensional minus space. Choose an arbitrary starting label |0⟩ and denote its orbit by |j⟩. Write

    dⱼ = (|j⟩−|j+2⟩)/√2,   eⱼ = (|j⟩+|j+2⟩)/√2,     j=0,1.

On d₀,d₁ the permutation is a real quarter turn. The only real symmetric matrix commuting with that quarter turn is scalar. Trace one therefore forces

    ρ★ = P₋ / 2 = (I−C²)/4.

This density matrix is invariant under cyclic reindexing and reversing the orientation. It is derived from the nontrivial relative action plus the return and reality requirements. It is neither an assumed eigenvector nor a hidden choice of imaginary unit.

### The unique real preparation under cyclic symmetry

Require a real channel E to do three things.

1. Send each individual basis position to ρ★, so no initial phase or starting position needs to be selected. By linearity this includes any classical mixture.
2. Preserve every state already encoded in the minus space, including its coherences.
3. Commute with cyclic relabelling by C. No position gets a preferred role in preparation.

Then the unique channel has the following three Kraus operators.

    K₀=P₋,       K₁=|d₁⟩⟨e₀|,       K₂=|d₀⟩⟨e₁|.

All entries are real and rational. Their squared operators sum to I. The channel fixes the minus space, sends every state into that space, and is idempotent. The Kraus operators are independent, so environmental dimension three is necessary and sufficient in a pure-environment dilation.

**Proof of uniqueness.** Use a real isometric dilation V. The four basis outputs are supported on the minus space, hence every output vector of V lies in that space tensored with the environment. Preservation of the full minus space forces Vdⱼ=dⱼ⊗u for one common unit vector u. Thus Veⱼ is orthogonal to that entire copy, and its environment components are perpendicular to u. The two inputs (eⱼ±dⱼ)/√2 must each give ρ★. The remaining reduced projector from Veⱼ must be the complementary pure state, so Veⱼ=d₁₋ⱼ⊗vⱼ for unit vectors vⱼ perpendicular to u. The only undetermined coefficient is α=⟨v₁,v₀⟩. C exchanges e₀,e₁ while sending d₀ to d₁ and d₁ to −d₀. Covariance on |e₀⟩⟨e₁| therefore gives α=−α in the real case. So α=0. The three environment vectors are orthonormal. This proves the channel and the lower bound. Over complex coefficients covariance gives ᾱ=−α and additional solutions must be considered.

**Rival.** K₀=P₋ and K₁=C diag((−1)ʰ) P₊ prepare the same ρ★ from each basis position and preserve every minus state. They fail covariance on eight of the sixteen matrix units. This is why the three-direction cost requires the symmetry hypothesis. The contract of preserving every minus-space state is also stronger than preserving ρ★ alone.

### Preparation and use are a single time-independent operation

Put Jᵢ=G(I⊗Kᵢ). Use the channel Φ(σ)=Σᵢ Jᵢ σ Jᵢ*. It has no reset flag, programmed history, time variable or branch-dependent external command. For any data density σ and independent classical reference distribution τ on the given orbit,

    Φ(σ⊗τ) = U σ U* ⊗ ρ★,

where U maps 13 to 12 and 12 to minus 13. Indeed the equal shifts preserve ρ★ and the two-step displacement multiplies every relative matrix unit by −1. Reapplication returns the original data and ρ★. From the first preparation onward the channel is the identity on the reference after each contact in the reduced state. On the minus space K₁ and K₂ vanish. The preparation waste from an initially raw input is not erased. A finite closed permutation device cannot perform this irreversible reset on arbitrary inputs. The displayed operation is an open, stationary channel with an environment, not a derivation of a dissipation law from a Boolean query.

The [native joint channel](native/autonomous.receipt.json) verifies one and two applications from each basis start. On the equal plus superposition of 13 and 12 the exact plus probabilities are

| Reference | One use | Interpretation |
|---|---:|---|
| Real prepared ρ★ | 0 | Sign reversed |
| Raw position alone | 1/2 | Route distinguishability |
| Coherent uniform state | 1 | No sign |
| Real prepared, two uses | 1 | Original data restored |

The plus input and meter are verification apparatus, never feedback into Φ. Every statement about a prepared density is on a specified C orbit. With several disjoint orbits the same construction can be used separately, retaining the orbit identity.

## V. Which previous results actually need i?

The previous [four-contact witness](../lifecycle-01a2915b/Contact.md) assigned the exponents

    A   1+2ℓ(x)       R   2ℓ(x)ℓ(rx)       B   2ℓ(x)       S   0,

with ℓ=B(x,24) and r=(14)(25)(36). Each exponent has constant parity across the inputs of that contact. For two inputs with exponents k,l of the same parity,

    Cᵏρ★ C⁻ˡ = (−1)^((k−l)/2) ρ★.

This is exactly the factor iᵏ i⁻ˡ required for the corresponding matrix unit. All four channels therefore work, as do arbitrary definite words of them, on unknown data entangled with another system. The [check](native/channel.py) tests all 1,024 input matrix units over the four contacts. The blind pair uses translation 23. The earlier full contact A uses translation 25. They share a mechanism and are different operators.

For a coherent choice of histories, the same proof works on any family with common parity of the number of A letters. It also gives necessity for this permutation implementation whenever the external observer may test every path pair. If k−l is odd the overlap tr(Cᵏ⁻ˡ ρ★) is zero. An independent complex orientation would give ±i. This is the precise failure of the stronger joint-use promise. Correct individual channels cannot certify the phases of controlled operators.

For all relative displacements 0,1,2,3 the real plus probabilities are 1,1/2,0,1/2. Those probabilities alone agree with a pure oriented reference. A calibrated quadrature meter on the two branch labels gives 1 or 0 for the two pure orientations and 1/2 for the real construction at displacement one. [Native adversarial test](native/quadrature.receipt.json). The meter is supplied solely to specify the stronger target.

### Sharp impossibility and minimum extra distinction

A controlled single crossing giving a definite factor i and returning a decoupled reference on every input requires Cρ=iρ (or the opposite sign when convention is reversed). Its support is the one-dimensional i eigenspace. The two lines are exchanged by complex conjugation. No real nonzero ρ satisfies this equation. More generally a conjugation-equivariant evolution carries every conjugation-fixed initial state to a conjugation-fixed state, including after each branch with real tests and classical feedback. This argument covers arbitrary extra real memory. Any reported choice of one oriented line from those resources fails in the mirror execution.

The two pure reference lines are orthogonal. For any conjugation-fixed preparation its trace distance from each is at least 1/2 by the triangle inequality and symmetry. Their equal mixture is exactly ρ★ and attains 1/2. One binary distinction separates the two oriented cases **if** an orientation-sensitive instrument is already allowed. The [native supplement test](native/senses.receipt.json) is a decoder for that supplied distinction. A Boolean bit alone cannot create imaginary amplitudes.

The original reference question therefore has a positive answer for internal rotation and restoration, a unique conditional real preparation for the fixed-channel experiment, and a negative answer for unconditional preparation of a prescribed pure orientation. The remaining physical question is whether Γ authorizes a coherent subtraction and disposal of the preparation record. A mere change of labels cannot provide these operations.

## VI. The reference as a correlation of two actual replies

There is a tighter relation between the first and fourth sections. It answers what can be prepared and recovered even if only comparison is available.

Take two present triples s,t. Let δ(s,t) be the unique number of applications of C carrying the *replies* of s to those of t, modulo four. This definition uses a direction of composition and no origin. Both triples may be independently renamed. The two-bit expression in [Relative.obl](Relative.obl) is

    dh = h(s) + h(t)          dk = k(s) + k(t)
    low = dh + dk             high = dh + change(h(s)+k(s), low)
    δ = low + 2 high          (ordinary integer in the last line).

To see this, write the reply as the Gray encoding of the two bits (h,h+k), high first. The update sends them through 00,01,10,11 in binary order. Subtracting the two two-bit values requires exactly the borrow shown. A free XOR circuit cannot give the high bit. On the four inputs (h(s),k(s),h(t),k(t)) equal to 0000, 0001, 1000, 1001 its XOR sum is one, violating affinity. One paid change is therefore exact for this binary output in the four-reply menu.

Write F(s)=(H(s),K(s)) for the sign pair. Form the signed agreement

    g(s,t) = F(s)·F(t)/2 = 1 − dh − dk

using ordinary arithmetic on the right. It can be read by comparing two bits. The dot product expresses the score after the fact and introduces no background geometry. The pair of records (g(s,t),g(Cs,t)) runs through

| δ | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| current | 1 | 0 | −1 | 0 |
| first argument advanced | 0 | 1 | 0 | −1 |

Both records can be computed from the same two triples. No clock or past measurement is required. A different legal continuation advancing the second argument also separates the two zeros. The [native finite computation](native/relative.result.json) starts with the first record alone and allows a common advance or a second-only advance. The minimal continuation classes are exactly δ, even though the current reading has only three values. Restricting permission to common advances would leave three. This is the specific interaction right that makes orientation *relative to another register* observable.

Now collect the four F rows of any one orbit into a matrix M. Then MᵀM=4I. Its two columns are negated by the half turn and span the entire minus space. Consequently

    [g(s,t)] / 4 = MMᵀ / 8 = P₋ / 2 = ρ★.

**The normalized comparison table and the stationary reference of the coherent experiment are the same matrix.** This derivation uses no input amplitude, no eigenline, and no chosen absolute zero. A probability matrix for raw register labels would instead be diagonal. Creating the matrix as a physical state still needs coherence. In particular, start with a nonnegative density in the position basis. Any composition of permutations, nonnegative real Kraus operations, classical mixtures, partial traces and classical conditioning preserves entrywise nonnegativity. The opposite-position entries of ρ★ are −1/4. This excludes such preparations even with arbitrary extra registers and successful postselection. The stronger conjugation obstruction in section V survives even after real subtraction is granted.

### What restoration conserves

On reply classes, (s,t) ↦ (s,δ(s,t)) is lossless. Joint advance preserves δ, and δ(s,t)+δ(t,u)=δ(s,u) modulo four. On a common raw orbit, C to the power −δ applied to t restores s exactly. If the two registers occupy different orbits, it restores just the replies. On a common orbit a reversible alignment that keeps s and physically brings t back to s must export at least four distinguishable records if all four t are possible. This follows by injectivity at fixed s, and retaining δ attains the bound. For the two possible routes in section III only one bit is at stake. There the data already carry that bit, and the reciprocal update needs no separate record. This distinction explains why copying an arbitrary route and then deleting its record is a stronger demand than reciprocal restoration.

[All 576 ordered pairs and 13,824 composition triples](native/relative.py) · [Results](native/relative.log) · [Interactive comparison](index.html)
