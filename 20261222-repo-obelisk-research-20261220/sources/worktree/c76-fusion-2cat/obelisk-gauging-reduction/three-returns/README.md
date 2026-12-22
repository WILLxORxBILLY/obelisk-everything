# Three returns and the correlated C76 product

[Explore both sums, diagram by diagram](index.html) · [Lean source](Probe.lean) · [Axioms](Probe.txt) · [Obelisk receipts](native.log) · [Replay](replay.sh)

**No native third-return extension of the fixed interference experiment in the families below produces an exclusive vacuum click.** This includes every choice of an appended cut, every native intervening strip and every native final cap. For the final turned four-wire cut starting at 0, 4 or 6, the obstruction survives replacement of *all four strips*, including both ends, at arbitrary finite reflection depth. For start 2 this larger result is proved with a nested final cap and the other three strips free.

Allowing one freely weighted strip changes the answer. Two exact constructions select the product internally without reading the draws. One survives on 16 histories. The other survives on 8. The latter is the minimum nonzero support for the fixed first strip, nested ends and arbitrary last cut with freely weighted second strip. There is no solution uniform in the fresh draw even in this linear extension.

![Search domains and sizes](scope.png)

## What the device sees

Use the sampled instrument of [the prior experiment](../noncommuting-interference/README.md). Eight alternating wires carry tags in Q₈ ordered 1, i, j, k, −1, −i, −j, −k, and binary offsets e. X and Y are the least and next significant bits. On a leg starting at position r the starting site is Y(tag) XOR ((r mod 2)e), and the ending site differs by e. Matched endpoints have identical tag and offset. Native strips compose identities, matched cups and caps and adjacent reflections R = I − E/4 with E² = 8E. Auxiliary pairs close inside a strip. No wrap gate, carried extra strand, coherent sum of distinct circuits, resolved internal outcome or draw-controlled choice is included.

At (a,l,b), rotate left a places, multiply the first l tags on the left by the fresh draw g, and move their first b positions behind the other active positions. The active offset XOR must be zero and the prefix offset XOR must equal Y(g). On success the factor is ½ times the sign with exponent t X(g) Σ e X(tag) on the original active interval. Even a in 0,2,4,6, even l in 2,4,6,8 and even b from 0 through l−2 give 40 cut types. We use t = 0 for untwisted and t = 1 for C76.

Within one triple, amplitudes add. Different triples contribute separate squares to a pooled vacuum probability. Therefore one common nonzero triple rules out an exclusive success in either direction. The detector here tests support. It does not compare rates or treat a failure as a conclusive diagnosis. Classical mixtures cannot erase a positive contribution.

Let T = {±i} and O = {±j,±k}. Take F from [the earlier filter](../commuting-panel/pair.json) and A from [the interference table](../noncommuting-interference/herald.json). F is −256 on O × T and zero elsewhere. On those eight rows A₀ = 2048 and A₁ = 0. Twenty shared live rows prevent using A alone. The raw pointwise target is

    (F ⊙ Aₜ)(g,h) = −524288 [t=0] [g∈O] [h∈T].

Running F and A in series uses new draws. The pertinent third-return target is this array multiplied by a nonzero common envelope f(k), or equivalently the same pooled support with a fixed scale. We also test the stronger literal uniform lift f = 1. No amplitudes from different k values are added to implement the product.

## Native obstruction

A starts with nested pairs (0,7), (1,6), (2,5), (3,4), applies (0,4,2), then R₅ R₆ B₁ B₀ in chronological order, (2,4,0), and the nested cap. B is a bent reflection with numerator I−4E. The equivalent folded first strip starts at D₁₄₂₆ and applies the four numerators at bonds 0,1,6,7. D is the zero-based order from [arch](../strip-intersection/census3.py), recursively increasing partner of the first endpoint, inside before outside. The folded strip uses reversed input then forward output. [interior.py](interior.py) checks equality of the two integer dictionaries.

Use the [endpoint reduction](../strip-intersection/README.md). Modulo 5 the crossing I−4E represents R up to a unit. The square, braid and cup-slide defects are multiples of 120, 60 and 15. Disjoint generators commute. Circles and curls are units. These relations allow cancelling crossings, sliding cups through crossings and removing internal components. Thus a strip with 16 endpoints has at most 15!! = 2,027,025 projective pairing representatives. Inserting the leftmost pair and choosing its second endpoint gives every pairing by recursion. Each crossing propagates both planar smoothings with their loop multiplicities. A nonzero residue survives the omitted normalizations, which are powers of two. The [Lean file](Probe.lean) includes the local identities. Their use on general diagrams is the mathematical reduction above.

[The contraction algorithm](../strip-intersection/census3.py) traces components in the fixed diagram. The group holonomy around each must be trivial. Binary elimination on component offsets supplies the acceptance and sign masks. A free offset doubles the weight. Each component has four tags at fixed Y and there are two outside sites. The resulting scalar is 2·4^(component count)·2^(free offset count). All diagrams at a given boundary use the same draw order, j = 64g + 8h + k.

### One freely varying native strip

The diagram before a new final cap can absorb E and R moved across the cut on adjacent bonds contained in a single segment and adjacent on the other side. When a matched pair crosses the active interval, left multiplication permutes its possible tags, the two offset contributions cancel and the two signs cancel. The segment condition also preserves the prefix test. No wrap bond is used. [Closure checks](checkslides.py) establish that the [55 seeds](bases.json) cover all 105 projective caps for the 40 cuts. At the front, an initial even rotation is absorbed into the preparation and ten seeds cover the ten remaining shapes. For interior insertions keep either the first or last 0 through 4 gates and let the other side be any native strip. These two sets overlap.

| Extra return | Fixed part | Families × 2,027,025 | Without a common row |
|---|---|---:|---:|
| Before both draws | Original A strip and cap | 10 | 0 |
| After both draws | Original preparation and A strip | 55 | 0 |
| Between draws | Original ends and prefix | 200 | 0 |
| Between draws | Original ends and suffix | 200 | 0 |

[meet.cpp](meet.cpp) splits the eight pair insertions after the sixth. It pulls each history test back through the last 13 × 15 choices and evaluates against the 10,395 prefix expansions. Every survivor test requires the same history for both worlds. [The direct expansion](scan.cpp) independently checks the 55 appended families. The four logs [1](meet.log), [2](meet2.log), [3](meet3.log), [4](meet4.log) contain 942,566,625 tests including overlaps.

### Two independently varying native strips

Fix (0,4,2) → (2,4,0) → (0,4,2). On either end, bonds 0,2,4,5,6 generate all 105 projective outside states from the nested one by E and R. They transfer into the neighbouring free strip. Thus both outer strips are arbitrary. With nested ends use these additional symmetries.

* At the first output, crossing bond 0 transfers to 4 through the nested matching, and 2 transfers to 6. The same holds at the last input. Simultaneously applying either linked pair cancels projectively.
* Across the middle cut input bonds 0,2,3,4,6 transfer to output bonds 6,0,1,2,4 in that order. Apply each left permutation needed for an orbit representative and compensate on the right. The right strip is unrestricted, so this preserves coverage. The last-input swaps on the right are independent of the left representative.

[checkslides.py](checkslides.py) verifies all nine E identities on all 1,430² diagram pairs, comparing masks and weights. The crossing identities follow by linearity and involutivity. There are 18,404,100 comparisons. [fast.cpp](fast.cpp) labels partner lists by the recursive insertion code and closes the swap orbits. The resulting rectangular cover has 10,754 left representatives and 523,005 right representatives. It need not be a minimal quotient. Each history test is formed after contracting the entire left expansion. On the right, a zero functional cannot give a common row. A repeated test or one whose first coordinate already failed a previous identical-world test may be skipped. No rejected pairing is removed unless both residues on one row are nonzero.

All six disjoint ranges [0](part0.log), [1](part1.log), [2](part2.log), [3](part3.log), [4](part4.log), [5](part5.log) finish with zero escapes. This covers 5,624,395,770 representative pairs for the original 4,108,830,350,625 possibilities. This geometry differs from the [earlier three-cut obstruction](../strip-intersection/README.md).

### Opposite starts and the shifted experiment

![Paired wires at opposite starts](opposite.png)

For the last cut (a,4,2) followed by a nested cap, express positions in the incoming order. Active position a+i, with 0 ≤ i < 4, is matched to a+4+(i XOR 1) modulo eight. Shifting a by four interchanges these paired legs. The first two active legs go to the opposite first two, preserving the moved-prefix test. If b = k·a′ on a pair, the reversed test is a′ = k⁻¹·b. Inversion preserves X and Y. The new exponent differs by X(k)² times the active offset sum, zero modulo two by acceptance. This argument applies before summing any input, so it works for any preceding strips. [Controller.lean](Controller.lean) checks the local matching, inversion and phase statements. [opposite.py](opposite.py) also verifies both matrix pairs on all 1,024 × 1,430 entries for fixed A.

The second two-strip sweep uses the final start 6. The two linked pairs of last input bonds are now (6,2) and (0,4). [shiftcheck.py](shiftcheck.py) rechecks the 18,404,100 basis identities. [shift.sh](shift.sh) runs the same orbit algorithm. The [range ledger](ranges.json) gives the independent counts. As with start 0, every representative retains a common row. Together with inversion, this covers all four starts with nested caps. The outside closure from the nested cap covers all 105 classes at starts 0, 4 and 6. For start 2 the same transfer reaches only nine, so we retain the nested cap there when both interior strips vary. The earlier fixed-A appended search covers *every* cap there.

## Exact classification when a coherent sum is supplied

![All 40 rank increments](ranks.png)

Fix the original A preparation and first strip, and the final nested cap. Replace only the strip after h by arbitrary common coefficients x on the 1,430 diagrams. At the last cut c write U and V for the 512 by 1,430 integer amplitude matrices in the untwisted and twisted worlds. For Vx = 0, the dimension of U(ker V) equals rank([V;U]) − rank(V) by rank-nullity. Define

    B(g,h,k) = [g∈O][h∈T][k∈T]
    D(g,h,k) = [g∈O][h∈T][k=−1].

| Last cut | rank V | Stacked rank | Exact possible outputs Ux when Vx = 0 |
|---|---:|---:|---|
| All 36 with (l,b) different from (4,2) | varies | same as V | zero |
| (0,4,2), (4,4,2) | 57 | 58 | a B |
| (2,4,2), (6,4,2) | 59 | 61 | a B + b D |

The coefficients a,b are arbitrary in the chosen characteristic-zero field. [allrank.py](allrank.py) extends a twisted row basis with untwisted pivots 137 and, where present, 140. [audit.py](audit.py) checks the stored [row relations](algebra/) on every column with arbitrary precision integers and tests independence modulo 101. That prime is used only for a lower rank bound. The integer identities give the upper bound. The coefficients of the additional pivots are exactly B and D. Independent rows permit arbitrary pivot values. In particular j = 136 has g = j, h = i, k = 1 and is forced to vanish. This excludes the uniform product for every last cut. The calculation is about the fixed first strip and ends.

![First coherent extension](signal.png)

Two explicit lists use the same coefficients for all draws and both worlds. They can be inspected with the [integer explorer](index.html). The raw amplitudes include all loop multiplicities. They do not define normalized probabilities without a physical realization of the sum.

| Last cut | Supplied coefficients | Untwisted raw output | C76 |
|---|---|---|---|
| (0,4,2) | [21 nonzero terms](exact2.json) | 65,770,723,737,600 B | 0 |
| (2,4,2) | [43 nonzero terms](central.json) | 64,151,281,991,680 D | 0 |

The first equals −125,447,700 times the target times [k∈T]. The second selects only −1. Both factor through the original two-history target. No diagram-count minimum is claimed.

## Removing the nested cap in the linear classification

![Changes of rank after allowing the cap to vary](caps.png)

Even a joint linear combination of the 1,430 diagrams and 14 final caps has **the same possible untwisted outputs under C76 darkness at every cut**. Here the original preparation and A strip are fixed. This permits arbitrary joint coefficients, a larger domain than independently choosing two linear combinations.

For each cut, [span.py](span.py) starts with the nested matching and adds cap seeds until closure under transferable E operations covers all 14 planar caps. Acting by E yields another matching times 1 or 8. Over the rationals these factors are invertible. Sliding a word to the second strip proves that the columns from the selected seeds span the full joint columns. For 30 cuts the nested cap alone suffices, seven require one extra seed in this construction and three use two extras. [wide.py](wide.py) and [widecheck.py](widecheck.py) recalculate and verify the ten enlarged cases. The [40-cut ledger](wide.json) records cut number, geometry, seeds, original twisted rank, enlarged twisted rank, enlarged stacked rank and gain. Six twisted ranks rise. Every pivot pattern B,D is unchanged. This is a linear span result. It does not turn a chosen combination into a physical strip.

## How much of the apparatus must be known?

![Controller results](control.png)

Return to the nested cap. Suppose a freely weighted strip is allowed but its coefficients must be selected before the draw. Only the last start can vary, among 0, 2, 4 and 6. [controls.py](controls.py) checks the same two sparse lists at all four starts. The 21-term list works at 0 and 4. The 43-term list works at 2 and 6.

The obstruction to using a single list extends to every coefficient vector. Write Vₐ[j] for the twisted row at start a and Uₐ[j] for the untwisted row. One of the six [exact identities](oblivious.json) is

    U₂[140] = U₆[140] = V₀[137] − V₀[141] + V₀[164].

Thus the direction selecting −1 at start 2 is already a combination of twisted rows at start 0. The remaining identities put all four 137 pivots into the joint twisted span too. The [six equations](Controller.lean) have been checked on every column by [a second direct calculation](controls.log). Hence simultaneous darkness of C76 kills every untwisted output. This remains true over any characteristic-zero field by the integer identities. A geometry-blind distribution of choices cannot help, since every positive-weight choice must have zero C76 probability.

The [Obelisk setting record](settings.json) verifies the collision and the repair for the two displayed choices. The row identities supply the lower bound against arbitrary alternatives with a nested cap. Controller.oneBit formalizes the implication over integer amplitudes with the supplied identities, pivot sufficiency and two witnesses. The exact setting cost is one bit when the turned type is known and the start can vary. It is zero for a known fixed start. This result grants coherent weights from the outset.

## Verification boundary

[Probe.lean](Probe.lean) composes the earlier crossing, charge and A results, the new recovery implications and the [Signal.obl](Signal.obl) judgments. Lean checks the two supplied path tables by integer dot products on 38 and 47 distinct rows and all 1,024 world-history addresses each. It checks the transfer and swap arguments, the finite cardinalities, the support obstruction given the enumeration and compilation premises, and the output classification given the row relations. It does not execute the C++ sweeps, derive the instrument from bulk cohomology, or prove the table generator. Those links use the diagram argument and external exact checks. The [native finite and recovery runs](native.log) use the common support counts, the two extensions and the cut records. [Signal.obl](Signal.obl) is a four-case quotient for the first extension. Its two input flags are diagnostic records, never physical controls.

Use this directory and the existing local Lean 4.36.0 libraries. The two independent files use single-file checks. The main command is `source env.sh && lean -j1 -DwarningAsError=true Probe.lean`. Repeat with `Controller.lean` for the [second axiom report](Controller.txt). [verify.py](verify.py) rechecks engine receipts and reports. [replay.sh](replay.sh) regenerates the computational evidence, using the supplied 21-term certificate, Python with NumPy, C++17, the installed Obelisk tools, Node and macOS Core Graphics. [Input hashes](INPUTS.sha256) and [study hashes](SHA256SUMS) can be checked with `shasum -a 256 -c` followed by the manifest name. No Lake build is used.

## What the record forced

For the fixed interference experiment, adding a native sampled return at any of the listed positions preserves a common live history. Both internal strips can vary independently at all four turned final starts with a nested cap. Three of those starts also allow arbitrary caps. With a supplied linear combination, the signal space is exactly zero, one or two dimensional according to the last cut.

## What it did NOT force

Pooled click support collides between t = 0 and t = 1. Rates can differ. A three-return circuit with all cuts and strips redesigned is outside the exhaustive domains above. On the first extended signal the old pair flag alone merges (j,i,1) with (j,i,i). The last flag alone merges (1,i,i) with (j,i,i). The supplied coherent coefficients are extra resources. They need no label access but have no native compilation in these families.

## Exact minimum repair

Zero freely weighted strips fail for these extensions. One suffices for an exclusive success with a fresh-draw envelope. The two disjoint basis supports contain 16 and 8 histories, so 8 is the exact minimum nonempty support in the classified linear extension. A constant nonzero envelope is impossible there. With the nested cap and an unknown turned start, one apparatus bit is necessary and sufficient to select the coherent coefficients. The same classification shows that the turn type alone collides between starts 0 and 2. Given the type, the one bit distinguishing starts {0,4} from {2,6} suffices to predict the dimension.

## Next foundational reduction

The new two-strip search eliminates the original first strip as the cause of failure in the repeated-cut geometry. The unresolved part of the turned family is (0,4,2) → (2,4,0) → (2,4,2) with both strips free and the final cap outside the nine classes generated from the nested one. The seam at that final start breaks transfer of one parked bond. An orbit proof must carry the remaining cap representatives or give a new transfer identity. The 43-term sum supplies a precise benchmark for any proposed native realization.
