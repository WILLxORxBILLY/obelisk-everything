# Calculating β from a list of triples

Use [beta.py](beta.py) for any subset of the numbered family. Its universe is exactly [lines.json](lines.json). Use [bounds.py](bounds.py) on arbitrary compatible line lists. It has no dependency on the compiled 26-line answer file.

    python3 -B beta.py 2 10 11 13 15 16 17 19 25 --compare 1 10 11 13 15 16 17 19 25
    python3 -B bounds.py 3 lines.json --limit 100000

The first returns a continuation that separates the two inputs whenever one exists. The second returns lower and upper dimensions and a value of β only where they agree. Cells in its certificates are numbered from zero. Each integer label is a binary vector with two consecutive bits per cell, starting at the low bit. The search limit bounds candidate native forms and the optional zero search separately. It does not limit all program operations. Changing it can affect conclusiveness.

## The Paired Coordinates Theorem

Make one left copy and one right copy of the n cell indices. Permit the edge i to j whenever every requested triple {x,y,x+y} has

    x_(2i) y_(2j+1) + y_(2i) x_(2j+1) = 0    modulo two.

The same equation holds for every choice of the two generators. Diagonal edges are allowed. A matching of size M gives **β ≤ 2^(2n−M)**.

For each matched edge place the two indicated coordinates on X and Z of one qubit. Give each unmatched coordinate a separate X. The binary map is injective, so every native character extends to a Pauli shift. The determinant condition means that in each qubit of a requested product, either a letter is identity or both letters agree. Thus products have positive signs with the standard Hermitian representatives. The matching is found by augmenting paths.

There is also an upper bound 2^max(n,h) for h the binary rank of all active labels. Embed an active basis into h distinct X coordinates. Extend linearly to the whole native space with additional independent coordinates using whatever X and Z slots remain. There are at least 2n slots. No additional product tests involve the unused directions.

## The Sector Bound Theorem

Take a set S of s cells whose labels are all forced to commute on the used zero support. Take disjoint R of r cells for which every nonzero S-label and nonzero R-label has its product requested. Then **β ≥ 2^(2s+r)**.

On a joint S eigenspace of dimension d, all S observables are scalar and all R observables preserve the space. Their products therefore span at most min(4ʳ,d²) ≤ 2ʳd dimensions there. Globally they represent 4^(s+r) distinct orthogonal labels, including the identity and products with it. Summing the bounds over sectors proves the claim.

The implementation certifies commutation whenever the entire set of compatible triples on S is present and s≥2. For a pair u,v of comparison one, their orthogonal complement in S contains a pair x,y of comparison one. The two compatible pairs (x+u,y+v) and (x+v,y+u) have the same sum. Expand the known products, move y past u,v and cancel the common prefix to get commutation. A singleton S can also use this proof with any fully tested two-cell extension. The search examines disjoint pairs of subsets of cells. The naive number of pairs is 3ⁿ, polynomial in the number m=4ⁿ of labels, with further work to check the requested products. It can still be large for sparsely specified menus with many cells.

## Additional tests and scope

* When the lower bound is still 2ⁿ, the native alternating-form test can certify equality or raise it to 2ⁿ⁺¹ by the doubling gap. It uses the low-weight sum bound in [the proof](README.md#the-native-rank-theorem).
* When the labels span all native directions and the extra presentation dimension is at most six, a bounded search attempts to construct an ungraded zero-offset solution. Success supplies a 2ⁿ⁺¹ upper bound. Failure has no lower-bound implication.
* For two cells the earlier [Lean operator templates](Menus.lean) certify commuting grids and eleven-line sets. The code reads their actual triples and transports them through all symplectic bases. A grid forces 16 sectors by the joint sign argument in the companion proof. The eleven-line case makes all 16 orthogonal operators commute, requiring at least 16 diagonal entries. In the six Petersen cases a rank-six solution on a six-dimensional presentation gives three qubits. The degree map descends automatically because the form is nondegenerate. The sign equations and shifts work as in the native calculation.

[Tests](test_bounds.py) compare all 32,768 two-cell menus with the independently enumerated dependency classification, and the 74 graph-generated menus through four cells with the neighborhood deficit formula. All were resolved exactly. The 206 three-cell trials consist of the full set, its 20 maximal successes, its 85 minimal failures and 100 seeded random selections. With a reduced search budget of 500 and extra dimension cap four, the uncached method resolved 186. For the remaining 20 it gave [16,32] three times and [16,64] seventeen times. All contained 16, the compiled answer. These are targeted tests rather than an estimate of arbitrary-menu success probability. See [bounds.log](bounds.log).

## Complexity of the fast path

The supplied family requires twenty 26-bit membership checks or intersections with a precomputed 20-bit mask per selected line. An addition or merge of two records takes constant time using the class index. The three-cell tetrahedron formula has fixed size. With the complete cross-copy products of [the coupled copies result](README.md#the-coupled-copies-theorem), streaming through t such local records takes O(t) word operations. The input here promises the cross products. Checking a raw expanded list also costs time to read the list.

For other families the number of free alternating-form bits, the number of maximal sets and the graded-table feasibility search can all be expensive. No universal polynomial-time result is claimed.
