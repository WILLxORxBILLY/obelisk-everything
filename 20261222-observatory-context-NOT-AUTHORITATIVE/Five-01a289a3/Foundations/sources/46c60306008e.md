# Which relationships can still fit?

Obelisk · 12 December 2026 · [Interactive experiment](index.html) · [26 triples](lines.json) · [General rank formula](General.md) · [Replay](replay.log)

**For the three-cell family that broke κ, β is a Boolean calculation.** The calculation starts from the triples alone. No quantum device, signed permutation or β table is supplied. Of the 67,108,864 selections, 66,889,852 fit in dimension eight and 219,012 need sixteen. A record of 15 classical bits is necessary and sufficient to predict the cost after every future addition from this family.

The general case has a [finite scalar characterization](General.md). I have no proof of a universally efficient algorithm to find a feasible scalar table. The general [calculator](bounds.py) returns bounds when its shortcuts do not settle the cost.

## The Tetrahedron Theorem

Number the relationships from 1 to 26 in [input order](lines.json). A line is selected when its three labels must answer consistently. All three cells and the full single-question calibration remain fixed, even for an empty selection.

**If any of lines 10, 11, 13, 15, 16, 17, 19, 25 is absent, β=8.** Otherwise use the following rule. A group is on if any of its listed lines is selected.

| A | B | C | D | E | F | G | H | I | J |
|---|---|---|---|---|---|---|---|---|---|
| 1, 7, 24 | 2, 22 | 3 | 4 | 5, 20, 21 | 6, 18 | 8 | 9 | 23 | 26 |

Lines 12 and 14 can be ignored inside this family. Place D, F, I, J at the vertices of a tetrahedron. Two letters together mean both groups are on. Each color consists of two opposite edges.

| Color | Either endpoint pair completes an edge | The color is enabled by |
|---|---|---|
| Coral | DJ or FI | AB, or H together with (BC or EG) |
| Blue | DF or IJ | BC or EG, or H together with AB |
| Gold | DI or FJ | AG |

**β=16** if BE, CG or AGH holds, or if any enabled color has a completed edge. Otherwise **β=8**. This formula expands to 17 minimal patterns, which give 85 minimal expensive selections when interchangeable lines are restored. Seven have 10 lines, three have 11, 42 have 12 and 33 have 13. The colors are a display of disjoint edge pairs, with no physical metric assumed.

Try [Before 9](index.html). The required eight plus 1, 2, 4 and 6 complete a blue edge, but enable only coral. Adding line 9 enables blue and doubles the minimum dimension. [Before](plates/before.svg) · [After](plates/after.svg)

### Contract

For n cells put V=F₂^(2n), q=2ⁿ. Each label gives two bits per cell. Write B(x,d) for the sum modulo two of the two cross products within each cell. The offset d selects a bipartite source state before questions arrive. The two separated stations have fixed binary detectors and cannot communicate. Count all shared resources inside the retained dimensions. Require all single-question moments

    Tr ρ_d (Aₓ ⊗ Cᵧ) = [x=y] (−1)^B(x,d),       A₀=C₀=I.

On a selected triple {a,b,c} with a+b=c and B(a,b)=0, at zero offset, Alice must return two signs. Bob can challenge either answer or their product with the corresponding unchanged detector. Every challenge must succeed. β is the least common upper bound on the two local Hilbert dimensions. This is equivalent to the earlier block cover by decomposing into irreducible blocks. No Pauli restriction is placed on the lower bounds.

## The Native Rank Theorem

The following argument identifies precisely when the floor q is possible using only equations derived from the relationships. It works for any number of cells. It also explains why the next possible optimum is at least 2q.

On native binary coordinates introduce an alternating form K. Impose K(a,b)=0 on every selected triple. Take a basis of dependencies of the binary line-versus-label incidence matrix. For each dependency concatenate the three-letter words of its lines. Sorting this word incurs a charge K(x,y) whenever two letters cross. Require the total charge modulo two to vanish. These are homogeneous binary linear equations on the upper triangle of K.

**β=q exactly when the resulting space contains a rank-2n form. If none exists then β≥2q.** For sufficiency put a nonsingular K in symplectic coordinates. Encode each label by its Hermitian Pauli word. Commuting triple products have signs ±1. Correcting them by individual signs is a binary linear system with incidence matrix as coefficients. A dependency cancels every letter an even number of times, leaving exactly the sorting sign. Thus the imposed charges are sufficient. For calibration use a maximally entangled state and represent each native functional B(·,d) by its Pauli shift in these coordinates. The transpose at one station gives normalized trace products and all moments. The positive triples admit joint spectral measurement.

Here is the lower argument, including the cases of mixed states and varying supports. The transfer argument in [the general proof](General.md#every-optimal-device-yields-a-bounded-table) gives involutions, zero-support products and q² orthogonal labels at every offset under the corresponding marginal. Thus each station has dimension at least q. Decompose the total used left and right spaces into irreducible summands of sizes aᵢ,bⱼ. Any nonzero block S of a pure component's coefficient matrix obeys

    Aₓ S = (−1)^B(x,d) S Cₓᵀ.

The two positive products with its adjoint commute with their respective families and hence are scalar on these summands. Thus the sizes agree and S is a scaled unitary. The possible offsets of a pair lie in a coset of the subgroup of sign twists implemented by unitary conjugation on that left block. Write h for the subgroup dimension. Implementers are unique up to phase by irreducibility, so multiply projectively. After phasing them to square to identity, their commutators are alternating bilinear signs. Splitting off symplectic pairs gives at least ⌈h/2⌉ independent commuting implementers. Every nontrivial product has trace zero because some detector conjugates it to its negative. Expanding joint sign projectors proves 2^⌈h/2⌉ divides the block size. A pair smaller than q can therefore cover at most q²/4 offsets.

Suppose both budgets are below 2q. At each offset the participating matrix spaces must have total dimension at least q² by orthogonality. If every active pair were smaller than q, summing over all offsets and allowing repeated counting of left summands would give

    q⁴ ≤ Σᵢⱼ (# offsets using this pair) aᵢbⱼ ≤ (q²/4)(Σ aᵢ)(Σ bⱼ) < q⁴.

The unique large pair must participate at every offset, as the remaining dimensions sum to less than q on each side. Thus h=2n and its size is q. On this pair the q² left labels have distinct twist characters and form a full matrix basis. Products have the summed character, so each is proportional to the corresponding label. Commutators define an alternating bilinear sign form, nonsingular since the center is scalar. Projecting the zero-support products onto the invertible block gives the required line and dependency equations. This proves necessity and the gap.

A useful search bound follows by expanding the Pfaffian in the free form bits. For an alternating 2n by 2n matrix the determinant is the square of the sum of the products over perfect pairings. In characteristic two the determinant expansion cancels permutations with a longer cycle in opposite orientations, leaving precisely those pairings. The resulting Boolean polynomial has degree at most n. If it is nonzero it is one on some input of weight at most n, by taking a minimal monomial after multilinear reduction. Thus [bounds.py](bounds.py) need only test sums of at most n basis forms. Exceeding a work limit does not certify impossibility.

## The Separating Form Theorem

A sufficient upper certificate for a whole family costs one extra two-valued local flag. Form a space W with one symbol per used label and impose only the selected three-letter sums. On W seek an alternating form of rank 2n satisfying all commutations and sorting charges. Require that the active symbols and zero have **distinct images modulo its radical**. Then the symplectic quotient gives distinct Pauli words. Correct their signs by the incidence equations. Complete them arbitrarily to a bijection on all 4ⁿ labels fixing zero. At zero offset a maximally entangled q-dimensional block with this signed permutation and its transpose realizes the entire single table and the required products.

For all nonzero offsets use a second q-dimensional block with ordinary Pauli shifts. Both detectors are fixed direct sums. The two block choices count in the dimension. Thus β≤2q for the family and every subset. Combined with the native rank result, this is an exact two-value test. A separating form on W need not respect native shifts, which is why this construction can succeed where a single graded lift fails.

[derive.py](derive.py) starts with just [lines.json](lines.json). The 35 active labels give 25 independent line sums, hence dim W=10. The six native coordinates lie in W*. The search adds at most two independent coordinates modulo them and solves the alternating constraints on each projected space. This restricted search is sufficient when it succeeds. It found a certificate at space 26 after 336 forms. The completion stays inside the linear span of the observed (native, Pauli) pairs. Both projections of that span are onto. Its bipartite incidence graph splits into balanced complete bipartite components, since the two kernels have equal size and intersect trivially. Each partial matching extends greedily. [verify.py](verify.py) checks the resulting permutation and signs by ordinary Pauli multiplication without importing the derivation.

### From the equations to the tetrahedron

There is exactly one nonempty incidence dependency, the eight required lines. Without it ordinary B works. Requiring those eight lines leaves 128 native alternating forms including 16 nonsingular ones. Each nonsingular form accepts precisely the extra lines on which it vanishes. There is no new sign condition because the whole family has only one dependency. Keeping the inclusion-maximal accepted sets gives twelve maximal successes containing the core. There are eight more, each omitting one core line and keeping all the others.

A selection fits in dimension eight iff it lies in at least one of these twenty sets. The ten groups above have identical membership within each group across all twenty sets. Lines 12 and 14 belong to every set. The complementary minimal failures give the stated patterns. [Independent verification](verify.log) examines all 32,768 native forms, constructs a symplectic basis for each of the 13,888 nonsingular forms and uses Pauli phases directly. [The C++ census](census.cpp) checks the tetrahedron formula, membership masks and both monotone closures on all 67,108,864 inputs. [Counts by size](census.log)

## The Continuation Theorem

For any finite family with a downward-closed success test, let Fᵢ be its maximal successes. Assign S the bit set P(S) of indices i for which S⊆Fᵢ. Then

    P(S∪T) = P(S) ∩ P(T).

Two selections give the same answer after every possible addition T iff their bit sets agree. If index i differs, adding Fᵢ distinguishes them because no other maximal success contains Fᵢ. This proves necessity for **every** deterministic predictive record. [Lean proof](Continuation.lean) · [3D view](plates/extensions.svg)

This argument extends to any finite-valued monotone cost by collecting the profiles at every threshold. It is an intrinsic invariant of the allowed additions. Obtaining the maximal sets for an arbitrary family may itself be expensive.

Here the first eight bits are exactly the missing core lines. The other twelve bits depend only on the other eighteen lines and have 101 distinct intersections. The two parts vary independently. There are therefore **256 × 101 = 25,856** distinguishable states. A minimal fixed-length binary record needs **15 bits**, since 2¹⁴ < 25,856 ≤ 2¹⁵. This is classical memory for predicting future costs, a different quantity from the quantum dimension β being predicted. The present answer alone needs only one bit.

[beta.py](beta.py) encodes the first eight bits directly and uses a seven-bit index into 101 possible masks. Decoding, AND and reindexing update the record in constant time for this family. Record zero means β=16. Every other record means β=8. [All 672,256 updates and 517,120 distinguishing tests](transitions.log) passed.

For example take the core and line 2, or the core and line 1. Both cost eight. Adding line 5 sends the first to sixteen while leaving the second at eight. The future distinguishes them.

## The Coupled Copies Theorem

Take t≥1 separate three-cell copies, each with an arbitrary subset of the 26 lines. In addition require every triple {x,y,x+y} for nonzero pure labels on two distinct copies. Keep all singles on all coordinates. Allow future additions only within the original copies.

Then **β = 8ᵗ if every local record is nonzero, and β = 2·8ᵗ otherwise.** Indeed a full-rank native form must be block diagonal by the cross pairs. Each diagonal block must pass its own tests. Conversely local floor solutions tensor and preserve the positive cross products. Even if a local floor fails, the tensor of the zero-offset signed permutations always works at zero, so one common flag suffices. The doubling gap proves optimality.

The minimal number of continuation records is **25,855ᵗ + 1**. Any tuple with a failed copy stays failed. Two distinct surviving tuples can be distinguished by an addition in a differing copy while leaving all others untouched. [The product calculator](beta.py) thus handles unbounded numbers of cells in linear time in the number of supplied local records, under this explicit cross-copy contract.

## The Outside Line Theorem

Lines 12 and 14 are invisible to all additions in this family, but each becomes decisive in a larger family. Take lines 13, 16 and 19 and add outside triples {15,32,47} and {19,45,62}. The cost is eight. Adding line 14 completes a grid and forces sixteen. For line 12 start with line 23 and outside triples {5,16,21}, {12,16,28}, {5,49,52}, {21,40,61}.

In both examples five lines have no dependency and six form the rows and columns of a three-by-three grid with four independent corner generators. The two missing commutations follow by cancellation as in [Menus.lean](Menus.lean). All nine labels and identity commute. They are products of the four generators and occupy more than half of their sixteen-element binary span. Every nonempty generator product is therefore the difference of two distinct displayed products and has zero expectation by orthogonality. Joint spectral expansion gives sixteen occupied sectors. Four qubits suffice by encoding the four independent directions on four X coordinates and extending the remaining native basis directions to unused Z partners. The [grid checker](verify.py) and [general calculator](bounds.log) check both examples.

## Run the experiment

Open [index.html](index.html) offline. For the 26-line family, input one-based line numbers. For arbitrary triple sets give the cell count and a JSON list of integer triples. The second command below uses the uncached bounds.

    python3 -B beta.py 10 11 13 15 16 17 19 25 2 5
    python3 -B bounds.py 3 lines.json
    bash check.sh

The replay uses Python 3.9+, a C++17 compiler and Lean 4.36.0. [Calculator notes](Calculator.md) explain the bounds. For the browser checks run **node test.cjs** with PW_PATH pointing to Playwright and CHROMIUM to Chromium. EXPORT=1 rebuilds the three SVG and 8,200 × 5,860 PNG pairs. [Browser results](browser.log)

These are results within the exact comparison contract. The mathematical lower bounds and rank characterization are written proofs. Lean checks the continuation criterion and earlier operator identities. The enumeration and the independently generated certificate are executable finite checks. No claim of historical priority is made.
