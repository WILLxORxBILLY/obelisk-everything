# Cross-block reflections cannot produce an exclusive click at the three fixed cuts

**Both physical intersections are empty. Both freely weighted product intersections are nonempty.** A single middle strip with supplied coherent coefficients suffices for either direction. This is an exact minimum in the number of freely weighted strips.

[Interactive experiment](index.html) · [Lean](Probe.lean) · [Axiom reports](Probe.txt) · [Full replay](run.log) · [Native engines](verify.txt) · [SHA-256 manifest](SHA256SUMS)

![Two-stage modular test](sieve.png)

## Question and scope

The hidden bit t distinguishes the untwisted and C76 instruments of the [previous live-return study](../live-cuts/README.md). Keep the ordered cuts

    (0,4,0)   →   (2,4,2)   →   (6,4,2).

A triple gives the start in the current cyclic order, active length and prefix length moved behind the remaining active legs. The eight wires alternate orientation. Draws use quaternion indices 0 through 7 for 1, i, j, k, −1, −i, −j, −k. X and Y are the two low bits in that order. The active offset XOR must be zero. The prefix XOR must be Y(g). On success a draw translates the active tags by g on the left. The sign exponent is t X(g) times the sum of e X(a) on the active interval modulo two, with tag a and offset e. The branch amplitude factor is 1/2. The environment retains the draw. Pool squared amplitudes over the 512 rows i = 64g + 8h + k. The controller sees joint vacuum success or pooled failure.

There are four independent planar strips, before, between and after the returns. They can contain arbitrary finite compositions of identities, matched dual cups and caps, and elementary reflections R = I − E/4, where E is the unnormalized matched cup-cap and E² = 8E. This includes reflections across the former block boundaries. Extra strands must close within their strip. There is no externally controlled sum of alternative wirings, hidden-label control, extra strand across a cut, wrap gate or resolved internal outcome. A prescribed successful branch has one terminal vacuum cap. Its complement includes every rejection. All normalizations removed for the zero test are common nonzero factors for the circuit.

Write P for the four-strip arrays physically generated this way and S for products of four arbitrary linear combinations of planar matchings. Use raw contraction maps M₀,M₁, with all loop multiplicities included. The main results are

| Domain | Kills 0, survives C76 | Kills C76, survives 0 |
|---|---|---|
| P | Impossible | Impossible |
| S | Possible | Possible |
| Only one freely weighted strip, others physical | Possible | Possible |
| Only one freely weighted middle strip, all others single matchings | Exactly five terms suffice and are necessary | Impossible |

The earlier [four-term proof](../live-cuts/README.md) ruled out a literal coefficient array of rank two. It left open other representatives with the same image. The new calculation gives a rank-one representative and an independent obstruction to compiling any such representative in P. The earlier uniform probability floor concerns a different continuation family. No uniform floor is asserted over the present arbitrary-depth strips.

## How a product realizes the old four-term witness

Keep both end matchings nested, (07)(16)(25)(34). Number the 1,430 noncrossing matchings on 16 endpoints by the zero-based recursive order in [census3.py](census3.py). The first eight endpoints are reversed inputs and the rest are outputs. D denotes an actual matching. H denotes a normalized column of the 94-profile table. This distinction fixes the otherwise ambiguous powers of two.

Choose the first and second middle strips independently as

    U = 64 D1429 − D13
    V = −64 D1346 + D701.

| Left and right diagram | Profile | Raw loop factor | Product coefficient |
|---|---:|---:|---:|
| 1429, 1346 | 67 | 64 | −4096 |
| 1429, 701 | 68 | 4096 | +64 |
| 13, 1346 | 32 | 4096 | +64 |
| 13, 701 | 30 | 262144 | −1 |

After division by 262144 the result is precisely −H₃₀ + H₃₂ − H₆₇ + H₆₈. All 512 untwisted amplitudes vanish. C76 has 32 amplitudes of +2, 32 of −2 and 448 zeros. Thus a rank test on one chosen preimage cannot settle physical realizability.

![Factored witness and signed rows](product.png)

## The invariant that excludes every physical realization

### A reflection becomes a crossing modulo 15

The circuit expansion uses powers of two in denominators. Reduce the unnormalized diagrams in the ring of integers localized at 2, first discarding any overall normalization. In Z/15, 1/4 equals 4. Let Bᵢ = I − 4Eᵢ. The adjacent cup-cap identities are e²=8e, f²=8f, efe=e, fef=f. For adjacent cup insertions u,v we have eu=8u, fu=v and ev=u. Arithmetic in the integer diagram algebra gives

    Bₑ² − I                         = 120 e
    Bₑ B𝒻 Bₑ − B𝒻 Bₑ B𝒻              = 60 (e−f)
    Bₑ B𝒻 u                         = −4 v − 15 u
    Bₑ u                            = −31 u.

All defects vanish modulo 15 and all remaining scalar factors are units. Distant gates commute. A reflected or upside-down local identity follows by diagram reflection. The [Lean local calculations](Probe.lean#L6) verify these identities without commutativity. For rectangular cup maps the same multiplication identities can be read in the endomorphism ring of the direct sum of the relevant widths.

Here is why these relations bound all depths. Regard each R tile as two crossing strands only for tracking the endpoint pairing. Two successive crossings cancel. Three crossings obey the braid relation. Passing a cup or cap through a crossing pair costs a unit. A curl costs a unit. An isolated circle contributes 8, also a unit. Move all local minima to the beginning and maxima to the end, cancel bends, and remove closed components. Equivalently eliminate the first boundary endpoint and its mate, sliding the intervening crossings out of the way, then recurse on the remaining endpoints. The symmetric-group relations identify any two crossing words for the same permutation. Exchanging two partners or permuting whole cups changes only a unit by the curl and slide relations. Thus every physical strip reduces, up to a unit, to a single pairing with possible crossings. The pairing is a calculation over a finite ring. No physical crossing has been added.

The modulus comes from the gates. For the reflection I − 2E/d with loop dimension d, the coefficient of e−f in the general braid defect is 2(d²−4)/d³ and the cup-slide defect coefficient is −(d²−4)/d². For d=8 the odd part of d²−4 is 15. This explains why both primes can be used simultaneously. Whenever a proposed additional operation also reduces projectively to a single pairing modulo 15, this obstruction continues to apply to it in the same ports. The measurement argument for misses also uses contractivity and the planar matching span.

### Fold the parked legs

Glue the preparation and first middle strip along the four wires parked at the first cut. Glue the second middle strip and cap along the four parked at the last cut. In each half there are now four active inputs, four active outputs and eight central endpoints. Any closed components are scalar loops. These folds use no gate across a sampled active leg. The canonical exposure by the nested end matching realizes every planar pairing of each half. [tensor.py](tensor.py) enumerates the correspondence and [validate.py](validate.py) independently contracts every one of the 1,430² exposed planar pairs.

Each half now has 15!! = 2,027,025 arbitrary endpoint pairings. Allowing every such pairing even if a physical orientation constraint forbids some enlarges the search safely for an impossibility proof. The pair space has 4,108,830,350,625 elements. We do not expand a circuit to any fixed reflection depth.

### The two reductions use the same wiring

Each normalized planar column stores three 512-bit masks for its untwisted support, positive twisted entries and negative twisted entries. Its raw scalar depends on the pair of diagrams. A nontrivial quaternion loop holonomy kills a term. With identity holonomy each loop contributes four tags at fixed Y, the binary offset equations determine the remaining multiplicity and sign, and the outside site contributes two. [The underlying loop calculation](../bare-cuts/continuation/README.md) gives the derivation. The 94 inherited masks are checked against direct contractions here.

The raw planar table has 49 proportional left classes and 189 proportional right classes. [gather.py](gather.py) checks the *whole* table against the compressed indices and the two lists of scalar exponents. For each half insert a paired arc on the left and move its other endpoint to each possible mate using adjacent crossings. This recursion enumerates each arbitrary pairing once. The projection modulo 3 uses a signed basis, with sign (−1) raised to the number of pairs minus the alternating loop count against the identity matching. Reconnecting two distinct planar partners reverses that sign. Modulo 5 the signed recurrence changes accordingly. [check15.cpp](check15.cpp) recalculates the unswitched basis with I−4E directly modulo 15, verifies every first projection and checks both second projections on the retained pairings up to nonzero scalars.

| Calculation | Exact count |
|---|---:|
| Left and right projected vectors modulo 3 | 1,785 and 178,842 |
| Projected pairs | 319,232,970 |
| Pairs vanishing modulo 3 for world 0 | 576 |
| Pairs vanishing modulo 3 for world 1 | Same 576 |
| Pairs vanishing on the 432 common rows alone | Same 576 |
| Original wiring pairs behind those 576 | 7,011,072 |
| Distinct refinements tested modulo 5 | 1,920 |
| Pairs vanishing on both designated rows modulo 5 | 0 |

The first pass uses ternary bit planes and row elimination in [pairs.cpp](pairs.cpp). The independent [direct.cpp](direct.cpp) uses signed bit counts and all 54 distinct nonzero row functions among the 432 rows common to both worlds. It returns exactly the same survivor list. These are rows on which every individual planar profile agrees in both worlds, prior to applying any coefficients. Re-expanding the survivors by their original pairing indices is essential. Choosing unrelated labels in the two moduli would change the problem.

Among the 7,011,072 survivors, inspect rows 1 and 65, meaning (0,0,1) and (1,0,1). Exactly 3,720,960 have only the first nonzero modulo 5, 1,645,056 have only the second, and 1,645,056 have both. The common-row support sets have sizes 11, 33 and 44. Their intersection is empty. Two rows are the exact minimum common-row cover of this final test. The [data](proofdata.json) include the 1,920 refinements, multiplicities and two residues.

In summary every physical circuit has an exact common nonzero amplitude. A zero rational amplitude would reduce to zero modulo both primes. The converse is unnecessary. Pooled click mass sums squares with positive weights, so either world's click is possible. The witness row can depend on the wiring and is invisible to the experimenter.

## Why misses also fail

Before the first loss, a normalized state in a strip is a linear combination of planar matched cups with the same coefficients in both worlds. To isolate any nonzero coefficient, give the four pairs four different (X,Z) values. Assign their offsets freely and choose each Y by walking the sites. Planarity makes the paired Y values agree, and the four different codes make exactly one matching fit that word. [ports.py](ports.py) checks this construction against all 14 matchings and all 16 assignments per matching.

There are three cases at the next return.

1. If an active interval splits a supported pair, give just that pair offset one. The word is rejected with positive weight. A contraction later cannot restore the lost mass.
2. Otherwise the active interval is a union of pairs in every supported diagram. If its moved prefix splits a pair, that assignment and the all-zero assignment give two nonempty, orthogonal Y sectors. The environment keeps them separate. Their offset parities remain distinguishable in the output positions of the moved prefix.
3. Otherwise each of the three intervals is paired internally. All supported draws have Y=0. Translation permutes the matched tags and the twist cancels pairwise. Reordering the three internally paired intervals leaves a planar matching. The normalized post-return state is again the same in both worlds.

For case 2, pull the final unit cap effect back through all later steps. It has trace at most one. A strip operator is a contraction, and a sampled return is subunital since each compatible outgoing word has at most four inverse images indexed by the draw with squared factor 1/4. Thus the two sector traces are bounded by a and 1−a for some a between zero and one. Positive sector masses x,y sum to at most one. The click probability is at most ax+(1−a)y ≤ max(x,y) < 1. This argument works separately for each world. A failed strip contraction before any split is also a common first loss. If all returns pass identically, the final cap has the same probability.

Hence a miss is possible in one world iff possible in the other. Some circuits click deterministically in **both**. On every reachable finite adaptive history of fresh trials the support is shared, so an error-free optional answer must abstain. This statement is about the specified joint cap and pooled failure record.

## The exact repair in the number of free strips

A free strip means a chosen finite linear combination of planar matching maps up to common nonzero scale, supplied coherently. A finite such map can be scaled to a contraction. This access is an additional resource. It does not follow from the native gates. The [explicit product file](products.json) gives coefficients, endpoint lists, loop factors and all 512 signed amplitudes after removing the indicated common scalar.

![Two one-strip repairs](repair.png)

* **C76 only.** Fix the nested ends and first middle matching D6. Choose the second middle strip to be 2 D67 + 2 D756 − 2 D553 − D828 + 2 D854. Its normalized column combination is H₃ + H₂₈ − H₃₂ − 2H₃₉ + H₃₈. The 512 untwisted rows vanish. Exactly 32 C76 rows have amplitude −2 after division by 8192.
* **Untwisted only.** Use the same nested ends and apply R₂, R₃, R₁ in that order in the first middle strip, with zero-based bonds. Use the 14 coefficients in [reverse.json](reverse.json) in the second. Exactly 16 untwisted rows have normalized amplitude −2. All C76 rows vanish. The 14-term count is an upper bound.

For the sharper five-term claim, keep a single matching on the other folded side. Folding a fixed end and a free middle strip cannot increase term count. [sparse.py](sparse.py) checks all distinct profile sets on either side. Only two left slices with ranks 17,18,18 can separate in the forward direction. In either slice only one profile changes. Every relation with at most four terms must include that profile and at most three others. Both checks exhaust C(22,3)=1540 subsets each. Full rank modulo 1009 proves rational independence. Modular rank drops are rechecked by rational elimination. No such relation exists. The other direction has identical twisted and stacked ranks on every single-matching slice. The same conclusions apply with a free end and the other three diagrams fixed, since a single term still folds to a single diagram. This five-term lower bound does not include other strips with nontrivial reflections.

A click at either supplied setting is an exclusive certificate, not a guaranteed outcome. Alternating the two settings with independent fresh attempts and fixed nonzero success scales permits almost-sure eventual error-free stopping. No finite deadline follows. Bare physical settings still separate in rate. With nested preparation, R₀ R₂, first cut, R₃, second cut, R₅, third cut and cap 6 the two rates are 49521/2²⁹ and 49265/2²⁹. [rate.py](rate.py) keeps the raw denominator 2²⁴ and sums all 512 squares.

## Evidence and replay

Use `bash run.sh` in this directory on the original host for the complete calculation. It requires Python with NumPy, a C++17 compiler, the two pinned native executables and cached Lean 4.36.0. It builds only local C++ checkers and uses no Lake builds. Temporary binary tables occupy about 120 MB. The [Lean source](Probe.lean) also runs as one file with `source env.sh` followed by `lean -j1 -DwarningAsError=true Probe.lean`. The [native reply](checked.json) is pinned by digest `29fed90ea84f75b9e125d53510ec3a0bb6238c752af8c2d09d6c5ce9dca87874`. Node checks the viewer arithmetic in ui.cjs. The plots use local Core Graphics.

**Proof boundary.** Lean checks the local crossing, slide, involution and curl calculations, the terminal residue test, the implication from the Screen certificate to the kernel obstruction, the first-loss inequalities and trace induction, the Obelisk collision and abstention theorems, and every normalized repair row. The tangle reduction and physical identification of Trace are the arguments above. The 2,027,025-pairing enumerations, compressed matrices, Screen premise for every physical product, raw term-to-profile conversion and sparse search are executable finite proofs external to Lean. The complete physical theorem is a computer-assisted argument. The finite census has not been internalized in the Lean kernel.

## What the record forced

For these three cuts every physical strip product has a shared nonzero click history. Miss support is also shared. The kernel differences are inaccessible at arbitrary strip depth, even with cross-block reflections. Exact rate information remains available.

## What it did NOT force

Rate equality is false. The example with cap 6 changes rate but its two observed bits both collide. An exclusive click from the freely weighted experiment requires supplying the coherent coefficients. The modulus proof covers the stated ports, angles and operators. It does not quantify over a fourth return, new live wires at the seams, different return geometries, nonplanar gates, newly resolved failures or arbitrary extra interactions.

## Exact minimum repair

Zero freely weighted strips cannot give an exclusive click. One suffices for each direction. With single matchings in every other strip the forward minimum is five matching terms. Two rows are needed for the residual common-row modular cover. They are proof witnesses and are never read by the controller.

## Next foundational reduction

Retain the physical gates and add a fourth sampled return. The crossing reduction still applies inside each strip. The remaining finite question is whether an enlarged endpoint network admits a simultaneous zero modulo 3 and modulo 5 on all common rows. A modular survivor would require an exact lift and physical compilation before it could establish a detector.
