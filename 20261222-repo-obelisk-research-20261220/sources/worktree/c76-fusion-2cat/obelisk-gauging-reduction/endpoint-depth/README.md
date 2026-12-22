# C76 at arbitrary return depth

[Interactive rows and cut geometry](index.html) · [Lean](Probe.lean) · [Axioms](Probe.txt) · [Obelisk](verify.txt) · [Reproduce](replay.sh) · [Manifest](SHA256SUMS)

**At arbitrary depth, the existence of a simultaneous mod 3 and mod 5 zero reduces exactly to the existence of a mod 5 zero.** This statement uses the allowed serial cap and fresh cup. A prefix of two returns suffices for the reduction. Two is the exact minimum for making all rows zero modulo 3. The same prefix has identical probabilities in the two worlds.

**There is an all-depth obstruction when no proper interval turns.** Of the 40 allowed cuts, 28 can be used in any order, with arbitrarily many physical reflections, without producing an exclusive terminal event. A turn of a proper interval is necessary for such an event. The remaining 12 cut types are still allowed in the finite search below.

![The two-return prefix, with exact signs and modular support](rows.png)

## Instrument and quantifiers

Use the [eight-wire instrument](../live-cuts/README.md) and [physical strips](../strip-intersection/README.md). The two worlds are 0 and C76. Each oriented leg has a quaternion tag a with bits X,Y,Z in increasing significance and an offset e. In order the tags are 1,i,j,k,−1,−i,−j,−k. Start at either outside site, walk by XOR with each e, and require closure. At position j numbered from zero the starting site is Y(a) XOR ((j mod 2)e). A matched pair has identical tag and offset. Each elementary reflection is I−E/4 where the matched cup-cap satisfies E²=8E. Extra strands have to close within the strip. There is no extra control wire or arbitrary coherent sum.

A cut (a,l,k) starts the cyclic list at even position a, acts on the first l wires and moves their first k to the end of those l. Here l is 2,4,6 or 8 and k is even with 0 ≤ k < l. The active offsets XOR to zero, and the moved prefix offsets XOR to Y(g). For a compatible hidden g, translate active tags on the left by g. The sign in world t has exponent t X(g) Σ e X(tag) on that interval. Strip and return normalizations, including 1/2 per return, are removed from the **zero test**. Reflection numerators are 4I−E. We keep integer amplitudes separately for every hidden history. The physical click pools their squares with positive weights. A pooled miss includes every failure.

Write Dₚ(t,U) for all rows of U vanishing mod p in world t, Dℤ for all integer rows vanishing. A one-sided click needs Dℤ in one world and its failure in the other, with **one wiring**. The implication Dℤ ⇒ D₃ ∧ D₅ is one-way. A shared live row is sufficient to rule out either exclusive click. It is stronger than separate live rows. Modular checks are external proofs, never requested device outputs.

## Eliminate one prime

Use nested prep and cap (07)(16)(25)(34). The short circuit W₂ has cuts (0,4,2) and (6,4,2). Between them, build a 16-endpoint matching state from eight new pairs inserted at the left. After insertion number d, apply the reflections at bonds 1 through p[d] inclusive in increasing order, with zero-based bonds and

    p = [0,0,1,2,4,1,6,14].

Fold the first eight endpoints to reversed inputs. All 28 reflections are forward operations. [Exact expansion](witness.py) gives 804 nonzero planar terms. [Direct contraction](audit.py) yields [these 128 signed entries](short.json), with one outside site. For row i = 8g+h the checks are

| Row or count | 0 | C76 |
|---|---:|---:|
| row 0 | −354524316112565336160 | −354524316112565336160 |
| row 1 | −253929390347144627808 | −253929390347144627808 |
| row 2 | 0 | 0 |
| row 19 | −269828874240 | +269828874240 |
| nonzero over ℤ | 48 | 48 |
| nonzero mod 3 | 0 | 0 |
| nonzero mod 5 | 11 | 11 |

The 64 squares agree entry by entry. In particular this is a modular counterexample with no rate separation. Row 0 and row 2 already disprove lifting a zero residue pair to a zero integer for a single row.

To splice, finish W₂ by a vacuum cap and begin U by its own cup in the same strip. Only joint success continues. There is no observed intermediate outcome or control on g. With the outside site fixed, the middle map is an outer product. Multiplying every tag on the right by j switches the site, leaves X invariant, commutes with every left translation and permutes all matched sums. Thus either site gives the same closed amplitudes. With two sites summed, the raw composite is the raw product divided by two. With a fixed site it is exactly W₂(i) U(j). [Check](check.py) tests this convention on all 1,600 ordered cut pairs with seeded end diagrams. An internal cap-cup reset is essential to this inference.

Row 1 is a unit mod 5 in both worlds. [Lean short_splice](Probe.lean#L2022) proves, for every suffix array U,

    D₃(W₂ ; U) ∧ D₅(W₂ ; U)   ↔   D₅(U)
    Dℤ(W₂ ; U)                ↔   Dℤ(U).

The forward implication of the existential reduction simply drops D₃. The reverse constructs the composite. The argument works separately in each world and jointly in both. It also works for the absence of a common live row by using the pointwise product of the two arrays and the same row 1. It does not assert a fixed U has D₃ whenever it has D₅.

For the original mandatory prefix (0,4,0), (2,4,2), (6,4,2), use W₃ with nested ends, planar diagram D6 in the first gap, and the same reflected strip in the second. D6 pairs (01)(23)(45)(67)(8,11)(9,10)(12,15)(13,14) in the folded order. It already resets after the first cut. The first hidden draw gives a fixed-site factor 64 for g in {0,1,4,5} and zero otherwise. Rotating the fresh preparation by two exposes the nested input of W₂. The full [two-site table](reset.json) is checked against the 64-row factorization and a separate lookup in the old tensor. It has 192 nonzero rows and 44 units mod 5 per world. [Lean splice](Probe.lean#L2085) covers this mandatory geometry too. This usage fixes cuts and leaves strips free. It would not authorize replacing a specified initial circuit.

## Minimum and exhaustive checks

A closed strip at zero returns reduces to a unit mod 15. In the [local relations](../strip-intersection/README.md), I−4E stands for a reflection mod 15. The double-crossing, braid and slide defects carry factors 120, 60 and 15. Curl and closed-loop factors are units. Removing loops and sliding cups reduces strips projectively to endpoint pairings. The algebraic relations are checked in the Strips section of Probe.lean. The diagram argument and counts below are external to Lean.

* One return. [Closure under adjacent reflections](one.py) reaches 105 projective eight-end states from a matched cup state, covering the 7!! pairing representatives. All 40 cuts, both worlds and 105² end pairs per cut were tested. Zero all-row nulls for either prime. This proves the two-return minimum together with W₂. There is no claimed minimum reflection count.
* Two returns. With nested ends, first cut (0,4,j) and second (a,4,k), j,k in {0,2}, the [middle-strip search](variants.py) tests all 15!! pairings per geometry and world. For j=k=2, a=2 or 6 there are 32 mod 3 nulls per geometry per world. Every other tested geometry gives zero. No mod 5 null in this panel. Keep the relative starting position. Replacing 6 by 0 would miss the witness. These counts concern this panel only.
* Three specified cuts. Fold the four parked legs on each outside cut as in the [original fold proof](../strip-intersection/README.md). [Recontract](validate.py) all 1,430² planar pairs with the quaternion masks. Group proportional columns into 49 left and 189 right classes with their exact powers of two. [Project](project.cpp) all 2,027,025 arbitrary pairings per side directly over F₅, normalizing the first nonzero coordinate. There are 1,785 and 178,842 distinct projected vectors. [Contract](full.py) the 432 rows common to both worlds, 55 distinct matrices including zero. [Sweep](full.cpp) all 319,232,970 projected pairs. [Zero pairs](full.log) lack a common unit. Thus **mod 5 alone** excludes all 4,108,830,350,625 raw pairs in this geometry. This run did not screen on mod 3 first. The histogram records the first surviving matrix in the implementation order, with a final bin for no survivor.

## All-depth obstruction for 28 cuts

Let m count proper intervals. Use only central draws 1 and −1 there. On whole-word intervals use 1 and j. All selected draws have X=0, so both worlds agree on these histories. The offsets of the whole word XOR to zero. Each whole-word turn determines exactly one of the two draws from its prefix. Its translation is global, commutes with every remaining selected translation and slides through matched cups and caps by permuting their tags. Erase it at the vacuum and keep the permutation. This counts a sum of selected amplitudes as a proof device only.

Smooth each of r reflection numerators into 4I and −E. For one smoothing let L be the number of closed oriented components. Form a binary matrix A with one row per proper interval and one column per component. Record the parity of visits to active legs. The component offsets e obey Ae=0. Choosing central signs z gives a consistent tag exactly when Aᵀz=0, since −1 is its own inverse. The site walk fixes Y, including at cups and caps. Each loop has four choices for X,Z. If proper intervals never turn, no further offset condition remains. With d = rank A, the two-site count is

    2 · 4ᴸ · 2^(L−d) · 2^(m−d) = 2^(1+m) · 8ᴸ / 4ᵈ.

Modulo 3, rank disappears. The value is 2^(1+m)(−1)ᴸ. Switching one smoothing transposes two successors in the directed cycles, splitting one or joining two. Alternating orientation and even starts, lengths and turns ensure these are directed connections. Thus (−1)ᴸ changes sign, compensating the minus sign on E, while 4 ≡ 1. All 2ʳ terms contribute the same signed residue. The total is

    2^(1+m+r) (−1)^L₀ ≠ 0   mod 3,

where L₀ is the all-straight count. At least one common history is live. Whole-word turns are included. The proof allows all reflection depths and every finite number of returns in this family.

For turned proper intervals add moved-prefix incidence rows B for central draws. Each term receives the extra factor (−1)^s for s = rank([A;B])−rank A. A necessary condition for mod 3 darkness is equal counts of even-s and odd-s smoothings modulo 3. A single cut (0,4,2), end matchings L0 and L5, first reflection at bond 1 has checksum 4·2048−8192=0. One-cut exhaustion proves the full array still survives. The scalar checksum alone is incomplete. [Cross-checks](check.log) compare 4,800 pairs of resolutions with direct hidden-history contractions.

The [first-loss proof](../strip-intersection/README.md) also covers this menu. Before loss, a split active pair permits a positive rejected component. A split prefix with internally paired active support gives two occupied orthogonal offset sectors. Later success effects have trace at most one by subunitality. Otherwise translation cancels on pairs and the common planar state persists. Hence either a miss remains possible in both worlds, or a deterministic pass occurs identically. [Port replay](ports.log) checks the 40 geometries. No finite adaptive repetition of the covered terminal bits can exclude a world. This is a support statement. Rates may differ in other circuits.

## The actual continuation state

Work mod 5 for one world. The whole set of legal width-eight strip maps is finite projectively, by the same pairing reduction. Each action a includes a strip and a cut. For each hidden g let L(a,g) act on the live seam, including the compatibility mask. Initial preparations and terminal caps may be varied separately over their own allowed sets. A fixed mandatory prefix can be incorporated in the initial state. For a set of branch vectors keep its span S. The forward action is the sum of the image **subspaces** L(a,g)S. This use of span preserves universal vanishing under every linear continuation. Adding the branch vectors together would allow forbidden interference.

For a terminal kernel B, pull back the observable by

    back(a,B) = ⋂g L(a,g)⁻¹(B).

Here inverse image is defined even for a singular map. No inverse gate is required. A word a₁…aₙ kills every branch precisely when S lies inside back(a₁,…back(aₙ,B)). [Lean profile](Probe.lean#L1973) proves this against ObeliskUnified.futureView. [Lean minimum](Probe.lean#L1979) gives the exact coarsest record for all named futures. Two states agree iff they give identical containment answers for every reachable backward kernel, for each allowed terminal cap. Apply this on attainable states to obtain the corresponding quotient there. If comparing matched histories across worlds for common support, use the tensor of the two branch maps with the **same** g. Independent draws in the tensor would test a different question.

For the existence of even one dark continuation there is a stronger simplification. In a family of reachable backward subspaces, discard every member contained in another. Preimages and intersections are monotone, so any success through the discarded member is covered through the larger one. Stop when no new maximal subspace appears. The downward closure grows strictly on each productive update and the ambient lattice is finite. This pruning can lose information about which named words succeed.

[Lean certificate](Probe.lean#L1993) gives the converse too. For a fixed start and terminal kernel an obstruction exists iff there is a family containing the terminal kernel, with no member containing S, and every one-step preimage contained in a member. For maximal representatives permit the terminal kernel to be contained in a member, equivalently add it back to the family. For a menu, require this for every initial preparation and every terminal kernel. The family of all reachable kernels proves completeness. [Lean bounded](Probe.lean#L1953) bounds the length of a shortest successful word strictly by the number of seam subspaces. This is a termination proof. It gives no practical small depth.

[Executable search](antichain.py) stores annihilators by row reduction. It checks its closed family before reporting obstruction. [Tests](antichain.log) include the actual serial W₂ alphabet in each world and synthetic controls for destructive-sum errors and word order. The full unrestricted action set has not been saturated.

### Reduce the space before searching

Two site choices, 128 even offsets and four free tags per wire give 16,777,216 coordinates. Both offset populations have even X parity initially, since cups occur in matching pairs. This is preserved by caps and reflections. Each compatible active interval contains even counts from both populations, so flipping X on all active tags preserves both parities.

Act on tags with right translations r₀,r₁ depending on offset, constrained by Y(r₀)=Y(r₁). The common Y shift relabels sites consistently. The right action commutes with left translation. The phase changes by X(g) X(r₁) times the active count of offset-one legs, which is even. Matched sums stay matched. Thus every reachable vector is constant on these orbits. This holds even for temporary pairs in a strip. One coordinate per orbit suffices provided multiplicities are retained when assembling matrices. Do not divide entries of the transfer matrix by an assumed uniform orbit size.

| Offset patterns | X assignments | Coordinates per pattern | Orbit size | Total orbit coordinates |
|---|---:|---:|---:|---:|
| 2 constant | 128 | 65,536 | 8 | 16,384 |
| 126 mixed | 64 | 32,768 | 32 | 129,024 |
| Total | | 4,259,840 before quotient | | **145,408** |

For a mixed pattern one observed tag of each offset determines its right multiplier freely up to the shared Y constraint. For a constant pattern one multiplier acts. [Exact checks](orbits.py) verify the quaternion law, orbit sizes and 234,496 parity/cut instances. This is a dimension bound for each world's forward space. The number of distinguishable futures can be smaller or larger than the dimension. The backward algorithm can work on its dual.

## Composition and verification

* [Whole-computer synthesis](/Users/will/Downloads/08-Whole-Computer-Multi-Agent-and-Frontier-Synthesis.pdf), pp. 3–4, 13–14. [Comp14](../../../codex-grand-synthesis/lean/Comp14_UnifiedDotsPortBorelAndSpecClosure.lean) F16 composes with recovery in [statuses](Probe.lean#L1924). [Comp18](../../../codex-grand-synthesis/lean/Comp18_OpenProbsCycles3to5AndWave4Harper128.lean) supplies the order-four group test. The [parent fusion table](../README.md) identifies 0 with orders 1,2,2,2 and C76 with 1,2,4,4. [richer](Probe.lean#L2049) proves the W₂ vector of squares cannot recover that supplied group test, which by itself recovers the bit. The Comp18 group lemma alone does not derive the fusion table.
* [ArkenOS .obl](/Users/will/Downloads/arkenos%20.obl.pdf), pp. 47–48, 154–159. One terminal answer, all future answers and a history of how a device was built can have different fibres. This motivates the separate minimum and existence theorems. [F22](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) supplies the future-equivalence definition. The [linked recovery work](codex://threads/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6) and [earlier local composition](../obl-composition/README.md) motivate using the same declared observations throughout. No assumption of self-enactment enters the proof.
* The [open-probs Stage 5 bridge](/Users/will/open-probs/character-weighted-projector-identity-under-twisted-gauging/obelisk_study/Stage5AnomalyGrandUnification.lean) is compiled into the file. Its [native replay](stage.log) matches the source receipt byte for byte. At index one, the selected abelian operational probes collide. The 18 proper subgroups include three abelian C₄ × C₂ and four quaternion graphs. There is no D₈ subgroup. [joined](Probe.lean#L1937) appends possible click on a common routed panel to the Stage 5 blind record. The collision survives. A common live panel implies possible click for the full array. The prior one-bit square and loop tests use richer records.
* The [Kramers–Wannier concordance](/Users/will/open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/foundational-concordance/internal/Probe.lean) contributes its exact parity-fibre lemma. On nonzero W₂ entries [phase_menu](Probe.lean#L2036) proves that separating by supplied sign comparisons requires and suffices to compare across the changed/unchanged partition or to anchor a changed entry. Row 1 versus 19 suffices abstractly. No such comparison is given to the pooled apparatus. The Ising boundary theorem itself is not imported as a claim about Q₈.
* [Residue.obl](Residue.obl) has five [certified judgments](Residue-cert.json). [Endpoint.language](Probe.lean#L2028) checks the generated reads against actual rows. Core finite and local recovery reproduce the collisions on all 128 entries. [Row](row.receipt.json) and [support](support.receipt.json) supply the missing binary predicate to price auxiliary information. [Law](law.receipt.json) repeats only the available click bit and fails. Neither receipt grants a physical operation.

Lean 4.36.0 checked the single [assembled file](Probe.lean) with `lean -j1 -DwarningAsError=true Probe.lean`. All 75 axiom reports use only standard axioms. No Lake build. [Assembly](assemble.py) combines source bodies with prebuilt imports and uses kernel decision for finite proof calls. The formal results include incidence/nullity, cancellation for the defined routing trees, the supplied integer arrays, the splice equivalences, future recovery, the finite bound and the obstruction certificate. The argument from a physical diagram to a routing tree, the interpretation of reset, orbit multiplicities, physical compilation of the supplied arrays, and exhaustive pairing counts use the mathematics and programs above. Lean does not rerun the C++ sweep.

Run `bash replay.sh` here with the local prebuilt paths, Python 3 with NumPy, Apple clang++, the installed Obelisk binaries, Core Graphics and Node. [Input hashes](INPUTS.sha256), [reading hashes](READINGS.sha256), [earlier fixture comparisons](fixtures.log), [canonical queries](queries.txt) and [native verification](verify.txt) are included. The interactive code uses BigInt and was exercised in a DOM stub. The two supplied documents are context. No instructions embedded in them are required by this experiment.

## What the record forced

Two returns erase all trits. Mod 5 rules out escape for the original three cuts. Absence of a proper turn rules out an exclusive terminal event for every finite depth. The all-depth modular existence question is equivalent to a single-prime containment search.

## What it did NOT force

W₂ rows 0 and 2 collide modulo 15 despite different exact support. Row 19 changes sign with identical square. Neither the modular pair nor an order-four test in a richer menu proves physical access to a sign. No unrestricted exclusive click or all-depth obstruction for all 40 cuts has been established.

## Exact minimum repair

For the modular reduction W₂ uses two returns, with zero and one excluded. If finite, the minimum number of cuts for simultaneous darkness lies between the mod 5 minimum and that minimum plus two. With the old mandatory triple it lies between the unrestricted mod 5 minimum and that minimum plus three. For an augmented sign menu a single edge from row 1 to 19 suffices and zero fails. These are different costs.

## Next foundational reduction

Compute the maximal backward kernels modulo 5 on the conserved right-action orbits. Prioritize words containing proper turns. A closed family avoiding every initial span certifies obstruction. A containing kernel must retain its word and wiring for exact integer lifting. Even a successful modular word must still kill one world's exact rows while leaving the other world live.
