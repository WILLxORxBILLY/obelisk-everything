# A two-return obstruction and a hidden exclusive event

[Interactive history and panel explorer](index.html) · [Single-file Lean](Probe.lean) · [Axioms](Probe.txt) · [Checks](verify.txt) · [Replay](replay.sh)

**In the specified eight-wire boundary, a vacuum success exclusive to one world needs at least three sampled returns.** This holds for arbitrary reflection depth with auxiliary strands closed inside their strips. At two returns there already exists a diagram with exact destructive interference on all live noncommuting histories in C76. Those histories alone give an untwisted-only signal. Twenty shared histories hide it from the pooled detector.

The argument combines kernel-checked algebra, finite enumeration, and the diagram reductions below. The physical input is the [sampled instrument](../bare-returns/README.md), with the [40 permitted cuts](../endpoint-depth/README.md) and [planar strip rules](../strip-intersection/README.md). It does not infer operations from the bulk cohomology class.

## Instrument and explicit experiment

Use labels 0 through 7 for 1, i, j, k, −1, −i, −j, −k. X,Y,Z are the low, middle and high bits. Positions start at zero in the current order. On a leg with tag a and offset e, the starting site is Y(a) XOR ((position mod 2)e) and the ending site differs by e. A matching pairs identical tags and offsets. E is the unnormalized adjacent matched cap and cup, with E² = 8E. The available reflection is R = (4I−E)/4. All auxiliary pairs are normalized.

At (a,l,k), rotate a places to the left. The active l offsets have XOR zero and the first k have XOR Y(g). Left multiply all active tags by g and move the first k active positions to the end of that interval. The remaining legs are parked. The amplitude factor is ½ times the sign with exponent t X(g) Σ e X(tag) on the original active interval. The world t is 0 or 1. In a given history amplitudes add coherently. The click probability sums their squares across histories. No setting depends on a hidden draw.

![Exact paired amplitude supports](branches.png)

Here is the experiment. Prepare the nested P₁₃ with pairs (0,7), (1,6), (2,5), (3,4).

1. Apply cut (0,4,2) with hidden g.
2. Apply R₅, R₆, then two bent reflections B₁, B₀.
3. Apply cut (2,4,0) with hidden h and cap P₁₃.

A bent reflection is a contraction of the existing R with a matched cup and cap turning it through a quarter turn. B has numerator I−4E and denominator 32, up to an overall minus sign per bend. Turning the two smoothings interchanges identity and E. Each normalized cup-cap pair costs 8. The two minus signs cancel. B is a successful contraction, with all failures pooled. This supplies no new coherent sum. For a literal strip construction, fold the middle boundary onto reversed input and forward output. Prepare the noncrossing matching

    (0,15) (1,14) (2,13) (3,12) (4,11) (5,6) (7,10) (8,9)

and apply the four reflection numerators in order at bonds 0,1,6,7. Unfold along the same partition. Equivalently the base diagram drops inputs 1,2 with a matched cap and prepends a fresh pair. The last crossing of the fold uses one more auxiliary cup and cap. The [direct verifier](direct.py) proves equality of the resulting planar coefficient dictionaries and checks the second presentation on the full 8,192-word vacuum in both worlds.

Let C = {±1}, T = {±i}, O = {±j,±k}. The row index is 8g+h. The exact amplitude denominator is 8192 · 4⁴ · 8² · 2² = 2²⁹. The complete [numerators](herald.json) satisfy

| Row family | Number | Untwisted | C76 |
|---|---:|---:|---:|
| (C ∪ T) × {1} | 4 | 18,368 | 18,368 |
| (C ∪ T) × {−1} | 4 | 1,920 | 1,920 |
| (C ∪ T) × T | 8 | 896 | 896 |
| O × {−1} | 4 | 2,048 | 2,048 |
| O × T | 8 | 2,048 | 0 |
| All remaining rows | 36 | 0 | 0 |

For (j,i) only two of the sixteen terms contribute. The folded identity matching has coefficient 16 and weight 64 with flipped sign. Matching 907 has coefficient 16 and weight 64 with preserved sign. The same two values give 1024 + 1024 versus 1024 − 1024 everywhere on O × T. See the [term ledger](herald.log) and [independent replay](direct.log).

The pooled probabilities are 86733/2⁴⁴ and 84685/2⁴⁴. The entire difference 2⁻³³ is the mass of the disappearing histories. No inference about the existence of a detector for a selected history is built into these probabilities.

## A colour constraint at arbitrary depth

In each smoothing follow the offset along the oriented matching components. Give alternating positions signs +,−. A cut has signed offset imbalance D = Σ (−1)^r eᵣ on its active interval. Matched pairs cancel and total imbalance is zero. The preceding [alternating-charge theorem](../binary-frontier/README.md) gives the closed twist exponent Σ X(g) D/2 mod 2. Every D is even. Every interval has even length, so choosing the opposite offset colour also negates D.

A useful change of coordinates replaces an active translation on more than half the legs by one on the complement. In a frame of global left multiplication by b, pass from b to b g⁻¹ across the cut. Active translations disappear and parked legs acquire b g⁻¹ b⁻¹. For a short interval keep the frame fixed, conjugating g by b. The quotient bits X,Y are unchanged. Permutations remain in place. The transformed tags are used only to trace products around loops. This calculation never applies an inverse in the apparatus or asserts that the transformed cut obeys the old sampling test. The new imbalance changes at most by sign. Closed twist parity is preserved.

**Necessary condition for an odd sign.** For each offset colour, the group of reduced translations touching that colour must be nonabelian. If it lies on the j axis all relevant X values vanish. On the i or k axis choose an orbit coordinate u with u(a·x)=u(x)+1 modulo 4 for the generator a. The signed sum of u over legs of that colour has zero total change after closure. Matched terms cancel at strip operations. Hence Σ n D = 0 mod 4 for the powers n on that colour. Their parities equal X, so the sign is even. Translations touching no leg of that colour add zero. For the second colour the same calculation uses −D. This gives the condition separately for both colours. [Axis.lean](Axis.lean) checks the frame identities, the generator coordinates, the closed sum and parity arithmetic.

For any fixed cyclic axis, reduced translations outside it must therefore touch at least four legs counted with multiplicity. Each colour is touched an even number of times per cut. This strengthens the commuting-history test to individual smoothings.

**Two-return consequence.** A length 2, 6 or 8 cut acts on at most two legs after the change of frame. These have the same offset by acceptance and global balance. The other colour therefore sees at most the remaining single generator. Every such path has even twist. This covers 1,536 of the 1,600 ordered two-cut choices before changing the starting position, with no limit on the intervening strip. The two worlds have equal amplitudes on these choices. Only the 64 ordered pairs with both lengths four need a nonvanishing argument.

## The finite obstruction for two length-four cuts

Work modulo 5. All discarded normalization factors are units. The [local relations](../strip-intersection/README.md) reduce arbitrary reflections, cups and caps projectively to endpoint pairings. In the algebra the involution, braid and cup-slide defects have coefficients 120, 60 and 15. The curl and circle factors are units. The relations allow removal of extra closed components and reduction to crossings for the endpoint permutation. This handles arbitrary physical depth within each strip. The ring identities are included in Probe.lean. The topological reduction is the diagram argument from the earlier work.

On eight endpoints there are 105 pairing representatives. On 16 there are 2,027,025. Enumerate the latter by inserting a fresh pair on the left eight times. At insertion d, move its second endpoint across 0 through 2d−2 existing endpoints. Each choice gives the partner of the new first point. Removing that pair is the inverse construction. The code propagates the full planar expansion modulo 5, including loop weights. It retains one common wiring for all 64 rows and both worlds.

### End operations and the seam

Rotate the initial vacuum diagram to put the first start at zero. Even cyclic relabelling preserves the matching pairing rule and can be represented by bending the outer legs. Call the second start a. For a length-four cut, nested P₁₃ exposes all four active legs through its parked partners. An arbitrary eight-end diagram can be bent into a four-input four-output strip on the parked legs. The first end therefore folds onto the middle. For second starts 0,4,6 the final parked four occupy one contiguous interval in the middle order and the final end folds too. [fold.py](fold.py) checked 3,363,360 planar comparisons with the exact powers of eight.

At a=2 the parked positions are 6,7,0,1. Simply reversing the middle strip shifts the seam. An initial reversal test failed, so the proof here keeps the seam fixed. Within the output order, bonds 4 and 6 are parked. Bonds 0 and 2 are inside the active prefix or its complement. Bond 1 is available when there is no turn. Each of those E operations slides to an adjacent pre-cut bond. Equal active tags remain equal under left translation and the two sign contributions cancel. A replacement pair ranges bijectively over the compatible tags. Neither parity test changes. R slides by linearity.

[seam.py](seam.py) closes under E and I+E at these bonds, where I+E represents R modulo 5. One seed for no turn and six seeds for the turn cover all 105 projective output states separately. [verifyseam.py](verifyseam.py) verifies the set equality and 360,360 individual transfer equations. Each transferred word is absorbed into the unrestricted middle. No wrap operation is supplied.

### Support census

For each case let S be the intersection of the two nonzero supports modulo 5. The checked main list consists of twelve contiguous cases and fourteen seam cases, each with 2,027,025 middle pairings. The first sweep also contained four redundant nested-end cases at start 2. The count 52,702,650 excludes those four. The raw total including that cross-check is 60,810,750. Counts describe enumerated representatives and can repeat the same physical behavior.

| Property of main list | Count |
|---|---:|
| Pairs of masks tested with multiplicity | 52,702,650 |
| Different supports in the two worlds | 296,128 |
| No commuting survivor | 51,178 |
| No shared survivor | **0** |

The inclusion-minimal S form [14 disjoint nonempty sets](cores.json). Each occurs alone and every S contains at least one. [summarize.py](summarize.py) checks the two raw histograms, minimality, attainment and coverage. The Lean argument verifies pairwise disjointness, representative membership, the lower bound via injection and the common integral survivor given that coverage hypothesis. The census establishing coverage and the physical diagram identifications remain external to the kernel.

![The common supports and one minimum panel](panels.png)

Thus the exact minimum universal panel modulo 5 for two length-four returns is **14**. Any optimal panel takes exactly one row per support. The product of the set sizes gives 3,145,728 choices. The same 14 rows suffice over the integers. Integer necessity is established here only up to 13.

## Higher-depth consequence

Thirteen disjoint exact supports are physically attained. Eleven are reproduced by [growth.py](growth.py) from [small.log](small.log). The two other supports are O × T and T × O, using the [earlier straight filter](../commuting-panel/README.md) and serial T and O single-return filters. The remaining minimal set {(1,−1),(−1,1),(−1,−1)} is certified modulo 5 only.

![Growth bounds for explicit panels](exponent.png)

Every class word on C,T,O can be forced by concatenating successful filters. In a pair of consecutive positions there are two disjoint choices for CT and TC, resolving the central sign. TT and OO can force equality or opposition. Modulo 5, CC also splits into the identity pair versus the other three. A selected pair consumes both positions. In every class word greedily take the first eligible adjacent pair and continue after it. This maximizes the number of disjoint eligible edges on a path, by replacing the first chosen edge with the earliest eligible one. Each chosen pair contributes two independent demands. Different class words are disjoint. Normalized products use the same [fixed-site splicing argument](../endpoint-depth/README.md) as before.

Let v₀=(1,1,1,1)ᵀ and vₙ₊₁=Mvₙ. The four states have no pending letter or have C,T,O pending. A matched pair clears the pending letter with weight 2. An unmatched step retains the new letter. For δ=0 over the integers and δ=1 modulo 5,

    M = [ 0       1    1  1 ]
        [ 2+2δ    1−δ  0  1 ]
        [ 4       0    0  1 ]
        [ 2       1    1  0 ]

The first component counts disjoint requirements. Explicit word enumeration agrees through depth nine. At twenty returns the lower bounds are 277,998,996,946 over the integers and 528,740,130,816 mod 5. Either explicit panel requires at least 39 index bits. These are bounds on uncompressed history lists. They place no restriction on an implicit algebraic proof of nonvanishing.

## Reproducibility

Run `bash prove.sh` for the assembled single-file proof, `python3 -B verify.py` for the saved native replies, or `bash replay.sh` for complete regeneration from this directory. Tools are Lean 4.36.0 with prebuilt read-only libraries, Python with NumPy, C++17, Node, and macOS Core Graphics for the figures. The paths are pinned in [INPUTS.sha256](INPUTS.sha256). The [manifest](SHA256SUMS) omits exploratory scratch. [Fixtures](fixtures.log) include the inherited 160 checks and two bridge audits. [The previous filter receipts](prev/verify.txt) were also compared byte-for-byte.

The [proof](Probe.lean) composes the charge, crossing and recovery arguments with the new tables and [generated language judgments](Mark.obl). Lean ran with `-j1 -DwarningAsError=true`, zero builds, no native decisions and 37 standard-axiom reports. [Raw support histograms](masks.txt) and [seam histograms](seammasks.txt) give case index, untwisted mask, C76 mask and multiplicity. The first uses [forms.log](forms.log) order, the second [seam.log](seam.log) order excluding the seed headings. The bounded search for the displayed interference example is in [flip.cpp](flip.cpp). Its negative results on other words are not used to prove the all-depth obstruction.

## What the record forced

The two-return pooled vacuum success has shared support at every physical reflection depth. Whenever one active length differs from four, the amplitudes agree. For the remaining geometries at least one common row survives mod 5 and hence over the integers. Consequently any exclusive vacuum success needs at least three returns. The restriction concerns this eight-wire grammar, its accepted joint event and its fixed hidden-history convention.

## What it did NOT force

An exact exclusive branch exists on eight hidden histories. The physical device does not report those histories. In the displayed experiment (j,i) and (j,−1) both click in the untwisted world. Only the second can click in C76. The first draw cannot distinguish them. The pair (1,i) and (j,i) defeats the second draw. A click alone leaves both models possible. No proof here decides arbitrary sampled-return depth.

## Exact minimum repair

On the clicked records one additional joint bit recording noncommutation suffices for an untwisted-only herald in this diagram. Zero bits fail. The two separately retained bits Y(g), X(h) attain the same test by AND. One local bit cannot suffice, even if replaced by the entire corresponding draw. [Active.noXor](Probe.lean#L362) excludes every XOR of arbitrary functions of the individual labels followed by arbitrary binary decoding, using the rectangle g ∈ {1,j} and h ∈ {−1,i}. The [native engine](native.log) and [.obl certificate](Mark-cert.json) verify the record collisions. The extra bit is a hypothetical refinement. The only measured datum in the original instrument is the pooled click.

## Next foundational reduction

The old two-return filter has exactly the support O × T. The new interference experiment loses precisely O × T under the twist. They fit on the same two history coordinates, but independent serial draws give a Cartesian product of histories. They cannot implement the desired pointwise product. The [pointwise product of the raw arrays](join.log) would be −524288 on O × T in the untwisted world and zero everywhere in C76. The two-return obstruction proves it cannot be compiled at that depth by any allowed wiring. The remaining target is a three-or-more-return circuit that imposes this conditioning internally, or an invariant excluding it. A known commutation bit, control over the hidden labels, or reuse of the same sampled group element would change the available operations.
