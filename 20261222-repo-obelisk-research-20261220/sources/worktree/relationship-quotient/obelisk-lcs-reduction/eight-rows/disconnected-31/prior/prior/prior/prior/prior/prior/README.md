# The Retained Scalar Theorem

In an eight-equation binary LCS, suppose five rows have even column incidences and odd sign parity. Give rows a and b private variables. When the remaining core product in c must equal a prescribed scalar, every solution on a nonzero finite-dimensional complex space admits a signed Pauli solution in no larger dimension.

**The same holds if c has a single shared exterior product, including a product shared with both private rows.** Two distinct shared factors on ac and bc leave an open case for arbitrary edge splittings. There is no strict dimension gap in any of the proved classes.

[Interactive atlas](index.html) · [Operator proof](Single.md) · [Split cases](Split.md) · [Exact assignments](data.json) · [Lean](Probe.lean) · [Verification](SHA256SUMS)

![Changing a single private variable forces two more qubits](overview.png)

## 1. What the record forced

The record specifies eight supports and signs. A solution assigns Hermitian involutions on the same nonzero finite-dimensional complex space, commuting pairwise within each equation and multiplying there to its sign times identity. The Pauli model allows signed tensor Paulis including identity and repeated values. The target is minimum dimension, allowing a change of assignment.

A private variable occurs in just one row. An exterior variable is absent from the five core rows. Merge equal columns by multiplying their commuting values. Products can be restored on one representative, setting the others to identity. Row a or b can always recover its sign by placing the signed product of its other factors on its private variable. Consequently both retain all pairwise tests of their remaining factors. An exterior ab may be discarded. If c has no private variable, its possible remaining exterior memberships are ac, bc and abc.

| Exterior types in c after reduction | Replacement in no greater dimension |
|---|---|
| None, so the core c product is scalar | Proved. Also covered by the earlier [Two-Row Exterior Theorem](prior/prior/prior/prior/README.md) |
| ac alone or bc alone | Proved with arbitrary core splittings |
| abc alone | Proved with arbitrary core splittings |
| ac and abc, or bc and abc | Absorb abc into the smaller exterior mask. Proved |
| ac and bc, optionally abc | Proved for one mask per edge, or a signed exterior factor as specified below. General split case open |

Thus 12 of the 16 labeled exterior support sets containing a,b and omitting c as a singleton are covered for every edge splitting. This count allows optional ab. The other four reduce to one exterior pattern. With a private c use [the preceding result](prior/README.md).

The [operator argument](Single.md) keeps the c and non-c lists separate, so no absorption step quietly changes the c product. A c product commuting with a given a tag allows any one neighboring action to be implemented by the other two. This permits independent local translations on the Petersen graph. There is just one free a direction per site that can see these c actions, beside the common pentagram flip. Local kernel and stabilizer accounting bounds the rank of a compatible exchange matrix by twice the binary logarithm of the input dimension. [Matching.md](Matching.md) is the copied earlier matching argument used for the last inequality.

For the double exterior the [split analysis](Split.md) includes a sufficient condition on arbitrary inputs. If either exterior factor exchanges by signs with each edge total on a common solution sector, the same bound follows. The Opposite Neighbors Theorem supplies an incidence condition ensuring this sector. For unsplit edges a direct symplectic intersection test settles feasibility and gives dimension eight without unmarked heavy variables. With unmarked weight-four variables the exact solvable minima are eight or sixteen, according to a boundary equation.

### The One Edge Forces Six Theorem

One prescribed scalar product can raise the exact dimension from 8 to 32. Use five stars with only star 4 negative. Take the six edges

    02,03,04,12,13,14

of the cut between {0,1} and {2,3,4}. Split each into two variables on the same two star rows. On the first three edges mark one a and the other c. On the last three mark one b and the other c. Give 34 a single a tag. All other edges have one unmarked variable. Add private variables for a and b. All extra signs are positive.

If c has a private variable, put the core total on the c tag at 02 and on the non-c tag of the other five edges. Set unused tags to identity. The selected a edges 03,04,34 intersect pairwise, as do the b edges 12,13,14. Reset the private variables. Eight dimensions are sufficient and necessary by the pentagram.

Now remove the private variable from c. In **any** solution the a tag at 02 commutes with P₃₄, so the two-star expansion forces it to have only the identity core component. Thus the c tag at 02 has just the P₀₂ component. The six labels sum to zero and have no proper nonempty zero subsum, as the complement graph of this cut has two connected components. Equivalently see the literal six-label kernel check in Lean. For each other edge e there is a core Pauli conjugation flipping just 02 and e among these six, since the sole dependency is their total. Conjugate the scalar c product. The 02 tag negates, so cancellation forces the e tag to negate as well. Consequently all six c tags have the form Pₑ tensor Uₑ.

Their mutual commutation imposes precisely the binary disjointness matrix on the U's. In the stated order its two diagonal three-by-three blocks are zero and both off-diagonal blocks have ones off the diagonal and zeros on the diagonal. The three-by-three block has rank two over the binary field, so the full matrix has rank four. Two independent anticommuting pairs require at least four multiplicity dimensions by the eigenspace argument. The total dimension is therefore at least 8 × 4.

Assign the U's in order as X₁, X₂, X₁X₂, Z₂, Z₁, Z₁Z₂ on two extra qubits. Each c tag receives its U along with the core label, and the other tag receives that same U by itself. Signs are adjusted in pairs at one site if needed. The explicit row products give the sharp upper bound of 32. This proof uses no assumption of central commutators in the original solution.

## 2. What it did NOT force

Erase just the private-c incidence bit above. The two systems retain exactly the same core variables, a and b placements, c membership of all core variables, and all eight row signs. Their minimum dimensions differ. No further changes or future operations are allowed on this two-input diagnostic. The Lean and native record uses the constant pair (6,9) for the common six sites and the index of 34, with all background fixed.

A second failure occurs for c on 01, a on 23 and b on 24 with the split exterior. One cannot move the entire exterior product into ac or bc. Both factors are needed, yet the minimum is eight. Among 438,976 unsplit triples with internal commutations and no heavies, the exact audit found 61,320 such cases. The [heavy example](Split.md) further shows that fixing all core weight-four signs before handling the split exterior can destroy feasibility.

The rational [operator stress test](stress.py) includes split solutions where both exterior factors have unsigned exchanges with core totals. Those systems also have Pauli solutions. Thus this example rules out assuming the signed-factor hypothesis for every input representation.

## 3. Exact minimum repair

By Obelisk.recovery_iff_constant_on_fibres the erased record cannot recover dimension on the two inputs since 8 and 32 differ. Any adequate auxiliary observation must separate them. Read the bit indicating whether the private c variable is absent. Return 8 on zero and 32 on one. The repaired fibres are constant, proving the exact cost of one bit. This is the cost of reading which system is present. The physical memory difference is two qubits.

## 4. Next foundational reduction

The remaining question for two private rows is whether every solution with exterior products W on ac and V on bc and arbitrarily split K₅ edges admits a solution in no greater dimension where **one** exterior product has signed exchanges against all ten core totals. Necessity for Pauli replacement is immediate. Sufficiency is the signed-factor result. The exact negative control shows why this must be a replacement argument. The question remains open, as does the broader eight-row problem.

### Verification scope

This is a written research derivation pending external review. The full operator and representation arguments are outside Lean.

* [Probe.lean](Probe.lean) and [axioms](Probe.log) cover rerouting and isolated flips, conjugation identities, the conditional split obstruction, six-cut kernel and cycle equations, the heavy boundary example, the two recovery implications, the guarded compiled action, all 32 concrete Pauli rows and the complete six-bit exterior label list in the split example. The row checker uses explicit interleaved X,Z binary labels and phases. The guarded action lemma is separate. The mapping of operator premises to the finite Boolean statements is a written step.
* [audit.py](audit.py) and [extra.py](extra.py) check incidence, all 255 nonempty tag sets, cut ranks, the four systems, the unsplit support census and the heavy boundary test. [data.json](data.json) uses zero-based row indices into each list of variable names and words. Each word [p,m] means i to power p times the X-before-Z tensor product whose interleaved bits in m run from low to high. [Native checks](native.log) reproduce ranks six and four and the two-input repair. [Atlas tests](atlas.log) use a simulated DOM. The static overview was rendered and inspected.
* Run **bash replay.sh** from this directory with the shared Lean cache and read-only native suites available. **bash replay.sh --prior** also checks the preceding study inside the isolated copy. Its 224 original receipts passed. The included older studies retain their own scopes and historical links.
