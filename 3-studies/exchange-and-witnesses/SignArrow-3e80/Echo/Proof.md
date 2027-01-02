# The two surviving marks
### A clock in the comparison expressions, a fixed point in their memory

Start with two perfect matchings. A matching pairs every occurrence exactly once. For two matchings U,V on the same finite set, U ★ V connects opposite occurrences in each alternating component of their overlay. Doubled edges are allowed. Going halfway in either direction reaches the same occurrence. This construction is symmetric, idempotent and independent of names. A pairing axiom makes this construction available. It does not instruct anything to run it.

Here are three distinct objects to keep apart.

* A set of answers remembers which matchings occur.
* A multiset remembers how many expressions give each answer.
* A history remembers which expression actually occurred, if any.

Distinguishing these objects decides which kind of time and memory one can prove.

## 1 · The stationary completion theorem

**Even total availability of every finite comparison is consistent with a stationary realization.**

Fix A,B and take the set of all finite binary terms on these two generators. Assign each term its value by recursion, interpreting a node as ★. This one static structure evaluates every term and satisfies every composition equation. Its image F is already closed. In fact F ★ F = F by closure and idempotence. If the original generators are part of the data, they stay available as the two leaves. If only the unmarked image is retained, the generators need no longer be identifiable.

One may include the whole graph of evaluation, all its finite-depth counts and all of its cross-comparisons in this structure simultaneously. No instantaneous state has to move for those mathematical relations to hold. If a transition is requested separately, extend the structure with identity. The same countermodel works if questions may be asked in arbitrary finite sequences without altering the evaluator. Giving each expression a depth does not make a world traverse the depths.

A stronger symmetry obstruction applies to the bare 45-element image below. Every translation of its indices preserves the entire ★ table and is realized by renaming occurrences. The translations act transitively. Thus an equivariant subset selected from that table alone is empty or full. Even a pair of distinguished entries cannot be chosen from the bare table. A post-processing function of the table cannot restore an origin lost on its fibres, by Obelisk.recovery_iff_constant_on_fibres. The marks proved next are present in the incoming comparison witnesses.

## 2 · The witness parity theorem

**A symmetric idempotent comparison preserves, at every finite balanced depth, exactly which input values have odd multiplicity.**

Take a finite bag of occurrences with values xᵢ. Form the bag of all xᵢ ★ xⱼ over ordered occurrence pairs (i,j), including i=j. Neither input position is preferred. The two placements of distinct occurrences count separately. For each output z, swap the two positions in its witness set. Symmetry keeps this an involution on the same set. Its two-element orbits contribute an even number. Its fixed points are the diagonal occurrences (i,i) with xᵢ=z by idempotence. Thus the output count C and input count c satisfy

    C(z) ≡ c(z) (mod 2).

Iterating proves the claim. No group, metric, probability, sign assignment, ordering of the names or external marking rule is needed. Ordered slots and counting all expressions are explicit features of this construction. One can equally view the counts as the cardinalities of inverse images of the ordinary two-variable operation. The formula concerns equal-depth full binary trees.

Starting with A and B once each, the original pair is exactly the set of odd outputs at every depth. This still works if depth is hidden. Directly by Obelisk.recovery_iff_constant_on_fibres, equality of output count functions implies equality of initial odd supports. The same law shows that a device retaining only this parity function can be perfectly stationary while retaining the original pair. The memory is an invariant even when the full counts move.

## 3 · The two even marks theorem

For the 90-occurrence example use eₓ and oₓ with x modulo 45. Rᵢ pairs eₓ to oₓ₋ᵢ. Two alternating steps shift the even positions by j−i. The half-length m=45/gcd(45,j−i) is odd, so the opposite matching has index i−(m−1)(j−i)/2 = (i+j)/2 modulo 45. Division means multiplication by the modular inverse. The coordinates are computational choices.

The origin is the unordered pair with indices v±8u, with u a unit modulo sign. The previous [last reversible step](../Proof.md) derived the 43-entry record S missing exactly H={v−17u,v+17u}. For completeness, in coordinates v=0,u=1 a balanced sixteen-leaf tree with 8+j positive leaves gives j. Start with ±3 and ±5 and take all midpoints three times to get the set missing ±6 and ±17. Add ±6. The choice to visit that 43-entry record is conditional. The preceding parity theorem works directly from A,B without this route.

For output z, there are initially 45 ordered pairs (x,2z−x). The forbidden x are H and 2z−H. Their intersection counts ordered pairs from H with midpoint z. It has size two at the center, one at each hole and zero elsewhere. Consequently

| Position | Number of positions | Ordered witnesses | Unordered witnesses including self-pairs |
|---|---:|---:|---:|
| Center v | 1 | 43 | 22 |
| H | 2 | 42 | 21 |
| Remainder | 42 | 41 | 21 |

There are 1,849 ordered witnesses. All 45 answers occur. **The two missing inputs now announce themselves by being the only outputs with even multiplicity.** Take their midpoint v and multiply their offsets by 8/17 about v to recover the original. With the 43-entry set as the seed, the same two even marks persist through every further counted round. Starting instead with the original pair, the two odd positions are the original matchings.

The distinction is physically relevant. Identifying (x,y) with (y,x) and counting each orbit once changes the answer. For unordered counts one must add the number of fixed points to the ordered count and divide by two. Only the center survives. Both conventions respect all renamings.

### The binary fold rigidity theorem

Suppose each witness contributes a one, the empty contribution is zero and the same binary operation with two-sided identity zero combines the bits at each output. There is a single free table entry, the value on (1,1). If one, the operation is OR and all 45 entries read one. If zero, it is XOR and exactly the two holes read zero. Thus XOR is the unique successful rule in this class. No assumption that the lone axiom chooses a binary accumulator is needed for the classification.

## 4 · The exact witness repair theorem

Every price here uses **[Obelisk.recovery_iff_constant_on_fibres](../Obelisk/Recovery.lean)** directly. For reading r and target T, an exact decoder on the image exists iff r(x)=r(y) implies T(x)=T(y). Apply this same theorem to (r,s) with a label s supplied before loss. On a fibre with k different targets the labels must separate those targets. Conversely number targets independently within each fibre. Their indices make the augmented target constant on every fibre. Therefore the maximum number of targets in any fibre is exactly the minimum alphabet, with one value meaning no extra information. The numbering argument assumes a fixed codebook and has no equivariance requirement.

Here T is the actual original unordered pair. There are 45 centers and 12 unit slopes modulo sign, hence 540 origins on the fixed family. Its coordinate choices introduce no further ambiguity. A midpoint automorphism minus its value at zero preserves halving, hence doubling, hence addition. It has form i ↦ v+ui before subtracting the translation. All such maps are realized by renaming eₓ ↦ eᵤₓ and oₓ ↦ oᵤₓ₋ᵥ. The complete support specifies the family itself.

| Reading after comparing the 43 inputs | Different readings | Targets per fibre | Minimum auxiliary labels | Fixed bits |
|---|---:|---:|---:|---:|
| Presence | 1 | 540 | 540 | 10 |
| Unordered counts | 45 | 12 | 12 | 4 |
| Ordered counts | 540 | 1 | 1 | 0 |
| Ordered counts modulo two | 540 | 1 | 1 | 0 |

For presence all origins give the same image. Unordered counts give exactly the center, so all slopes at that center collide. Ordered counts and their parities have the decoder in §3. These are the four fibre arguments against the named theorem. The two even marks encode information already in the incoming witnesses. They cannot be reconstructed after the witnesses have been collapsed to mere presence.

## 5 · The exact depth clock theorem

At balanced depth d from the two original inputs, there are 2^d leaves and N=2^(2^d) assignments of their two possible values. Each assignment has a unique root. Let p be the vector of counts divided by N. At either original position the numerator is odd by §2. Thus even a single such fraction has reduced denominator N. No other denominator can exceed N, so without knowing either original, take the largest reduced denominator D. Then

    depth = log₂(log₂ D).

This requires exact rational frequencies and knowledge of the seed convention. Reading raw cardinality alone also suffices. The denominator result survives normalization. It is an intrinsic grading of the expressions, readable from their output distributions. The same structure can contain all those distributions at once.

For a check, at depth d the possible offsets from v are 8u(2j−2^d)/2^d for j=0,…,2^d. The increment is a unit modulo 45. There are min(45,2^d+1) distinct answers. At depth six every answer occurs and the two original outputs alone have odd counts.

## 6 · The strict mixing theorem

**If each round actually replaces a distribution by the full product comparison distribution, then stationarity and recurrence are impossible along either displayed trajectory, even after normalization.**

For each x let qₓ be the permutation of p obtained by sending y to (x+y)/2. The next vector Q(p) is the weighted mean of qₓ with weights p(x). Expand squared Euclidean norms to obtain

    ‖p‖² − ‖Q(p)‖² = ½ Σₓ,ᵧ p(x)p(y) ‖qₓ − qᵧ‖².

Equality forces qₓ=qᵧ whenever both weights are positive, hence invariance of p under translation by x−y. More generally on an odd cyclic family, let K be generated by all such differences. The support lies in one coset of K, and equality forces uniformity on that entire coset. Conversely any uniform coset distribution is fixed. This classifies all stationary distributions of the product comparison rule.

Both displayed seeds contain two positions with unit difference and retain those positions by self-comparison. Equality would therefore force uniformity on all 45 entries. The parity patterns in §2 are nonconstant and make that impossible at every finite depth. Hence the plotted excess 45‖p‖²−1 decreases strictly. It tends to zero. Indeed after full support the minimum weight a is positive and never decreases, since each new coordinate is an average of old ones. The uniform contribution of weight 45a to the mixture of permutations is uniform. The remaining contribution contracts the deviation from uniformity by at most 1−45a in Euclidean norm per round. At depth ten the 43-entry seed has excess below 10^−2730 while its exact marks persist. Finite precision need not preserve them.

This provides a direction intrinsic to the specified iteration. It does not force an iteration to occur. On the two-generator trajectory the exact normalized reading recovers both the depth and the origin, so the preceding distribution is reconstructible whenever d>0. By Obelisk.recovery_iff_constant_on_fibres the forward map on those reachable profiles has no unequal-predecessor collision. Strict mixing and logical irreversibility are different properties.

## 7 · The one-bit erasure theorem

**The very same comparison rule can erase information irreversibly while protecting the original pair.** This needs a larger domain of possible inputs.

On the fixed family let b be constant 3 and h put +1 on the two holes, −2 at the center, and zero elsewhere. The two positive integer profiles b+h and b−h each have mass 135. They are distinct and do not select an orientation of H. For each output, the mixed term between b and h in the ordered square is 3 times the sum of h, hence zero. Both profiles therefore give precisely the same output. The output has value 411 at the center, 406 at the two holes, 401 at v±(17u/2), and 405 elsewhere. The self-pairs at the holes contribute +1 there and pairs between the center and a hole contribute −4 at the half-offsets.

By Obelisk.recovery_iff_constant_on_fibres applied to this family of 1,080 profiles, the target original pair is recoverable because the output parity identifies the two holes. For the target full predecessor, the two signs give different targets in the same fibre. There are no other collisions because the marks determine the origin. The same theorem applied to the reading augmented by the sign shows the exact minimum repair is two labels, one bit. Every function of the common output alone remains equal on the two witnesses forever. The sign is an extra possible distinction, not a bit derived from the two-generator orbit.

There is a second, simpler way to lose information. If an actual ordered pair of inputs is selected from the 43 entries and only its root is returned, apply Obelisk.recovery_iff_constant_on_fibres with target that selected pair and fixed S. The fibre sizes are 41, 42 and 43 from §3. The largest is 43. Ranking witnesses within each fibre is sufficient and fewer than 43 labels cannot separate the center fibre. This six-bit price addresses the selected ordered input. An evaluation table never asserts that one witness was selected.

## Conclusion

A static model can already contain all comparison expressions, their marks and their depth ordering. A system obliged to advance the full counted comparison law cannot stay still on either seed. A device retaining parity alone can stay still forever. To get irreversible loss there must also be distinct admissible predecessors that the retained state identifies. These three propositions are compatible. The bare pairing axiom neither supplies a compulsory scheduler nor requires a particular forgetting map.

## Verification boundary

[Echo.lean](Echo.lean) proves the general all-depth parity invariant and recovery, stationary parity, strict raw growth and total mass, binary fold classification, normalized twelve-label and two-label prices, and impossibility of restoring a target by post-processing. It imports [Arrow.lean](../Arrow.lean) and the local copy of the recovery theorem. The matching coordinates, normalized mixing proof and identification of the concrete fibre classes above are written mathematics. [verify.py](verify.py) independently traverses all 2,025 matching comparisons, enumerates all 540 origins and both profiles per origin, and uses exact integers through depth ten. The plotted logarithm alone is rounded. No assumption of an experimental clock or physical thermodynamics enters.

Run `sh check.sh`, `python3 verify.py`, and `node test.js` in Echo. Lean 4.36.0 runs with one job and warnings as errors. The [offline viewer](index.html) contains its data. Its hidden-origin slider ranges only over the fibre of the displayed reading.
