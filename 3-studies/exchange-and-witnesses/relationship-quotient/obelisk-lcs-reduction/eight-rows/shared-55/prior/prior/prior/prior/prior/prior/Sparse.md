# The One Crossing Theorem

Suppose at most one Petersen edge joins two active sites after the [mask reduction](Propagation.md). All remaining sites have an empty tag and possibly a c-only tag. Then every finite-dimensional solution admits a Pauli replacement in no greater dimension. In fact the minimum when feasible is 8, 16 or 32. The proof gives a finite minimization and uses [onepair.py](onepair.py).

If the active sites form an independent set, put each total on one available tag, using empty tags elsewhere. Take W equal to the signed c product and V identity. Now suppose there is one crossing. Its endpoints need at least one disjoint pair of masks, since otherwise their totals would commute. If such a pair is anything except ab versus c, put the totals there. Choose arbitrary masks at isolated active sites, and empty tags elsewhere. Then the c product commutes with at least one whole private row's core list. Indeed if one endpoint uses c, the other omits at least one private letter. Use the matching exterior factor and reset both private equations. The minimum here is 8.

## The Forced Parity Theorem

Suppose every disjoint choice is ab versus c. Name the endpoints i with ab available and j with c available. At i the other masks, if any, all contain c by the antichain property. In particular Pᵢ commutes with C* because both exterior factors commute with ab. At j the alternatives to c are non-c. If ab is absent there, every non-c tag at j meets every mask at i, or there would be another kind of disjoint pair. Thus Pᵢ anticommutes with Cⱼ.

At any site l with Pₗ commuting with C*, put Qₖ=Cₖ′Cₖ for k in its neighborhood, using the c-only G for a hole. Then the three Q's multiply to identity. They commute since c factors on different sites commute even under independent flips. Conjugate by a neighbor of k other than l. This flips k alone among those three, by Petersen girth five, replacing Qₖ by its inverse. Thus Qₖ²=I. Each such Q commutes with every total, every heavy and all C aggregates including its own. Their joint signs can be fixed on a nonzero subspace for **lower bounds only**. This restriction need not preserve other tags or the exterior operators.

If both endpoints have ab, both totals commute with C*. Commutation of PᵢCᵢ and PⱼCⱼ gives Qᵢ=−Qⱼ, using the negative total exchange and multiplying on the right by CᵢCⱼ. Orient on the chosen sector so Qⱼ is negative. Then j has a c-only tag available. Indeed if all c tags there contained a or b, the ab tag at i would commute with them as would Cᵢ, contradicting the negative flip. In either case choose ab at i and c at j. When j lacks ab, no sign at i is needed.

At an isolated active site choose a singleton a or b when available. Otherwise choose ab if available, else choose a c-bearing tag. In this last case the whole total belongs to c. Although its chosen tag may include additional letters, it will commute with every other assigned core tag including those on the selected holes by the exclusions below. At j choose a non-c companion t if available, otherwise record t=0. When ab is available there it is the only possible companion.

Write U for the holes with negative Q among the neighbors of totals used in the following constraints. Ignore all other holes. The signs just proved give

* an odd number of U neighbors at i,
* an even number at each isolated site assigned ab or wholly in c, and at j if t is ab,
* no U neighbor of a wholly c site, including j if t=0, since its total commutes with every c tag.

In the second test at j the contribution from i vanishes by Qᵢ=+I. On isolated sites no active neighbor contributes. Shrink U to any inclusion-minimal subset still satisfying the constraints. This only takes a principal submatrix in the lower bound.

## The Multiplicity Rank Theorem

Let D be U together with j and the wholly c isolated sites. On the chosen sector, fixing heavy signs also, each selected C is a core P times a multiplicity involution. This follows from its negative flip, or because it is the whole total. Their mutual commutation gives exactly the induced Petersen adjacency form on D for the multiplicity involutions. If the binary rank is r there must be at least 2^(r/2) multiplicity dimensions. To see this, eliminate one alternating pivot pair at a time by multiplying the remaining generators by the pivots which cancel their two pairings and adjusting phases. The pivot pair splits off a qubit, and the corrected remainder acts on the multiplicity of that qubit. Thus the original dimension is at least 8 times 2^(r/2).

For attainment use those same binary pivots to assign auxiliary labels on r/2 qubits. Place the selected total times its auxiliary label on the c tag at each selected site. Put the auxiliary label once more on the empty tag for each selected hole and on the chosen companion at j. A wholly c site has zero auxiliary label. All other totals go on their chosen masks. Signs can always be chosen to recover the desired totals, since the auxiliary operators act on separate qubits. For each candidate w solve the commutation tests for W of label w and V of label w plus the sum of the c labels. Restore signs using row c and the private rows.

The finite certificate enumerates the three one-crossing shapes up to S₅, both orientations, 0 to 2 isolated sites with four choices per site, all four companion possibilities and every inclusion-minimal U. All 311 cases pass, including 268 of rank zero, 37 of rank two and six of rank four. The counts include repeated solutions and possible abstract choices. The checker uses a plain c tag on wholly c isolates. Any additional private memberships are harmless since W,V both commute with c and, by the exclusion, that total commutes with every chosen core tag. It checks all eight rows with phases for each construction. The minimum over allowed orientations, isolated choices, companions and U gives the exact dimension. If no permitted choice survives, the parity necessity excludes a solution.

## The Single Crossing Five Qubit Theorem

Take ab on 14,24,34. On 23 put c and a. On 01,03,12 put c and an empty tag each. All remaining sites use just an empty tag. Include the two exterior factors and the two private variables. The first five signs are +,+,+,+,− and the last three are positive. The only active crossing is 14–23.

Site 14 forces 03 selected. Site 24 equates 03 and 01, and site 34 equates 01 and 12. The selected sites 01,03,12,23 have exactly two disjoint Petersen edges 01–23 and 03–12. Thus r=4 and the dimension is at least 32. Give 23 and 01 the fourth-qubit X and Z respectively, and 12 and 03 the fifth-qubit X and Z. Use each auxiliary twice at its site as above. W=I works and V is the c product. This is the fifth system in [data.json](data.json). Lean checks the three Boolean implications jointly and the eight concrete rows individually.
