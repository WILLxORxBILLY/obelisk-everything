# Minimum boundary signs for involutive electric transport

Let B be any finite abelian group of electric lines. Let F be an additive automorphism with F²=1, allowing F=1. Use the [closed two-slide comparison](../coherence/README.md), with a specified square-trivial boundary object inducing F. Define

```text
K = ker(1+F)             charges admitting a cap with their transported partner
D = im(F−1)              charges with universally trivial response
V = K/D                  effective charge space
d = dim over F₂ of V = log₂(|K|/|D|)
```

**Exactly d binary signs identify an arbitrary return class.** Pick representatives of a basis of V and measure them. This minimum holds even with adaptive choice and arbitrary binary postprocessing. All steps of the decoder use only the boundary line group, transport and observed signs.

| Electric test | Minimum for the full family | Charge selection |
|---|---:|---|
| K=D | 0 | Only the trivial class occurs |
| K has twice the size of D | 1 | Any c in K outside D |
| K has 2ᵈ times the size of D, d≥2 | d | Lift any F₂-basis of K/D |

This result concerns a known, marked electric group and transport. Each measurement has a known charge label within that boundary. It is invariant under simultaneous relabeling. Taking orbits of models under additional unobserved symmetries changes the target. The second half of this report handles supplied rivals that occupy only part of the full family.

## What is being decoded

In the electric return model a lift square acts on lines by a character q from B to Q/Z. This is the phase of the monoidal return in a gauge with ordinary charge tensor products. Consistency of three successive transports gives q∘F=q. Replacing the lift by a character a adds a+a∘F to q. Thus q and r define the same class exactly if

```text
q(c) − r(c) = a(c+F(c))   for all c, for a single character a.
```

This is the cyclic extension quotient of invariant characters by norms. For an ordinary abelian-kernel extension the lift acts dually to F, and replacing an outside point x by a x gives precisely this change of square. Conversely, in that extension model one can realize an invariant q by the product on B-dual × C₂ which adds the first coordinate to the transported second coordinate, adding q for two odd factors. Associativity follows from invariance and the binary carry identity. The Lean realization theorem is at the character level. We do not infer existence of every abstract fusion 2-category or classify other associator data from this model.

The boundary observable on c∈K is the ratio of two parallel paths. Pair c with F(c). Either transport the pair and close it, or transport twice, apply the square comparison, exchange the lines by electric symmetry and close. Write u,v for the two slide phases, w for the vacuum slide, a,b for the two ordered cap bases, and t for the common endpoint change. In additive turns the paths have values

```text
(u+v+q(c)) + (a−b) + b + t
(u+v−w) + (w+a) + t
```

Their difference is q(c) for arbitrary rephasings in any additive commutative phase group. This is the same local calculation as [Coherence.lean](../coherence/Coherence.lean), now independent of the charge group size. A norm shift vanishes on K. As F(c)=−c and q is invariant, 2q(c)=0, so the output is +1 at 0 turns or −1 at half a turn. Finite groups make Q/Z sufficient for the character values. The basis phases themselves need no rationality hypothesis. The assumptions retain ordinary electric symmetry and the coherent slide diagram. Altering its structural data independently of a basis change is outside the rephasing equivalence.

## Why the count is exact

1. F²=1 implies D⊆K. For c in K, (F−1)(−c)=2c. Hence V is an elementary abelian 2-group even when B contains odd and higher 2-power factors.
2. Restrict an invariant q to K. It kills D, so its signs form a linear functional on V. Every such functional occurs. Compose with the half-turn inclusion, pull back to K and extend to B using divisibility of Q/Z. The extension is invariant because it kills all F(x)−x.
3. Two characters with the same restriction differ by a character vanishing on K. It factors through the image of 1+F. Extend that factor to B, again by divisibility. The difference is a norm. Conversely every norm vanishes on K. Thus the class space is exactly S=V*, including the zero class.
4. A basis of V reads the coordinates of a functional. Decode its value on any new charge by adding the corresponding bits mod two. This also preserves every allowed future sign measurement. For fewer than d fixed probes Lean supplies an existential collision of inequivalent invariant characters. Explicitly, take zero and a nonzero functional vanishing on their span, then use the extension above. There are 2ᵈ possible classes, so any injective transcript of n bits requires n≥d. Shorter adaptive branches can be padded. On the all-positive branch the same annihilator argument also applies to testing zero versus an arbitrary nonzero class.

To compute a basis from a finite addition table, list K and D. Start with the covered set D. Each time an uncovered element c of K is found, retain c and adjoin the translate of the covered set by c. Each such step doubles the size. The list ends after exactly d steps. This is the implementation in [verify.py](verify.py). No choice of coordinates on an ambient extension enters this algorithm.

## Restricted rivals and an existing record

Let the admissible inputs x have classes s(x) in S and an existing record r(x). The target in this section is input identity. For identification modulo a known equivalence use distinct target classes as the inputs, with well-defined observations. A conflict is a pair of distinct inputs sharing r. Put Δ equal to the set of their differences s(x)−s(y).

* With no conflicts the minimum is zero.
* If Δ contains zero, no number of these signs suffices.
* Otherwise a **single fixed charge** suffices exactly when the linear equations δ(c)=1 for every δ in Δ are consistent. Equivalently, no odd number of conflict differences sums to zero. For the converse, assign value 1 to each difference. The parity condition makes this well defined on their span. Extend linearly and use double duality. For one unresolved pair of distinct classes there is always such a charge.
* The general **fixed** minimum is min codim(U) over subspaces U of S disjoint from Δ. Equivalently subtract the maximum dimension of such a U from d. A tuple of signs has a kernel U and succeeds exactly when U avoids Δ. Conversely, take coordinates on S/U. Double duality represents every coordinate by an available charge. Lean proves both directions for every budget and lifts each charge to K.
* If r is observed before deciding which fixed menu to run, solve each fibre separately and take the largest minimum. This may improve on a common menu. If different fibres carry different actions, use their individual spaces.
* For **adaptive** choice, start with a live fibre L. The exact worst-case depth is zero for at most one survivor. Otherwise minimize 1+max(depth(L₊),depth(L₋)) over charges splitting L, with infinite depth if no split exists. The Lean predicate Fits tests this budget recursively. The equivalence to a separating decision tree includes arbitrary early stopping by padding. Apply it to the response out(x,c)=s(x)([c]). On the whole class space adaptivity cannot improve d.

A six-candidate example shows why the distinction matters. Label F₂⁴ by binary integers and use parity of the dot product as the sign bit. For {0,1,2,4,8,15} the 15 pair differences exhaust all nonzero vectors. Every nonzero kernel collides. Four fixed signs are necessary. Three adaptive signs suffice. Read mask 1 first. On outcome 1 use mask 2 to split {1,15}. On outcome 0 read mask 6 to split {0,8} from {2,4}, then use mask 8 or 2 respectively. The counting lower bound is three. For {0,1,2,3,4,5}, three fixed signs already work.

## Replaying the previous boundary and stripping further assumptions

| Electric group and action | K size | D size | All classes | Previous selected pair |
|---|---:|---:|---:|---:|
| C₄ × C₂, (u,v) ↦ (−u,v) | 8 | 2 | 2 signs | 1 sign |
| C₄ × C₂, (u,v) ↦ (u,v+u mod 2) | 4 | 2 | 1 sign | 1 sign |
| Odd order, any involution | equal | equal | 0 signs | — |
| (C₂)ᵐ, identity | 2ᵐ | 1 | m signs | — |
| H × H, exchange | order of H | order of H | 0 signs | — |

Under inversion on the first coordinate the old outside squares differed by (2,0). The extra full-family class (0,1) is invisible to charge (1,0). Charge (0,1) completes the basis. Under the shear, (2,0) denotes the zero return class and (1,0) the other class. Charge (2,0) detects the difference. The earlier one-bit repair relied on the supplied rivals and their ring branch.

For odd order B the quotient is both odd-order and killed by two. For exchange the kernel and image both consist of pairs (x,−x). For F=1 the general formula is the binary rank of B[2]. For F=−1 it is the binary rank of B/2B. Restricting probes to order-two lines can lose information. For example on C₄ with inversion, K=C₄ and D=2C₄, so both order-two-or-less charges miss the nonzero class.

## Evidence and scope

Run `bash replay.sh` here. It uses the shared read-only Lean cache one file at a time with `lean -j1 -DwarningAsError=true`, checks both earlier manifests and the frozen parent hashes, compares the saved native SHA-256 receipts, and reruns the finite enumeration. No Lake invocation is needed.

* [Signs.lean](Signs.lean) is the single-file proof. In namespace Signs.Action, double and count construct the quotient. descends, realizes, exact_kernel and classify prove the character correspondence. Signs.phases instantiates Q/Z concretely. gauge_cancel and sign_invariant cover diagram and lift rephasings. transport, exact_minimum, collision, one_iff, zero_iff and transcript_bound give the full-family result. Signs.minimal_single checks a particular charge. Signs.one_test, Signs.Action.restricted_minimum and Signs.adaptive give the restricted criteria. Recovery uses Obelisk.recovery_iff_constant_on_fibres. [Lean transcript](lean.txt) audits every theorem. [Probe.lean](Probe.lean) separately checks the inherited two-choice future-menu control.
* [Exact replay](verify.txt) enumerates all invariant-factor group types through order 16 and all 492 labeled actions with F²=1, including the identity. The counts at d=0,1,2,3,4 are 274,82,132,3,1. The independent character calculation uses residues modulo the exponent of B. It checks kernel and norm equivalence and every basis transcript. All 273 nonempty subsets in dimensions one through three were checked against the subspace formula. Both six-candidate examples use exhaustive fixed and adaptive searches. [Earlier action data](examples.json) give the exact basis and columns.
* [Native checked receipt](checked.json) uses the full native engine on six recovery problems. For the four-dimensional examples the native menu contains four basis columns, with all 15 nonzero columns checked separately in Python. The [local recovery control](recovery.json) shows an unrestricted three-bit information bound and four probes on that fixed menu. These finite checks complement the universal proofs. [Manifest](SHA256SUMS) freezes this study. The older closed routes about unsigned data and average recovery do not imply a worst-case sign count. The calculation uses the actual signed comparison and exact fibres.

## 1. What the record forced

All valid boundary signs identify exactly the invariant return character modulo norms. The full minimum is the binary dimension of K/D. The charge basis also reconstructs every future sign in this menu.

## 2. What it did NOT force

It does not distinguish norm-related representatives or any other additional bulk or coherence data assigned the same return class and side record. A fixed list of rivals may need fewer signs than the full family. Knowing just its cardinality need not determine a fixed-menu minimum.

## 3. Exact minimum repair

With the full family, one sign is necessary and sufficient exactly at index two, and any charge in K outside D then works. At index one no repair is required. Every larger index requires precisely its base-two logarithm. The conflict-subspace formula and adaptive recurrence handle restricted inputs.

## 4. Next foundational reduction

Drop the supplied transport action. When several square-trivial objects act on the same electric lines, determine which joint return classes are compatible and whether measuring mixed products lowers the combined minimum.
