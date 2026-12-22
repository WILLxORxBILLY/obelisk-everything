# The Three Private Rows Theorem

Consider an eight-row binary LCS. On five distinguished rows every variable occurs evenly and the product of the five prescribed signs is negative. Each remaining row a,b,c has a variable occurring only in that row. Then **every finite-dimensional solution admits a signed tensor Pauli replacement in no larger dimension**, even if the original commutators are noncentral. In particular
\[
 d_{\rm unitary}=d_{\rm Pauli}=8\cdot 2^{r_{\min}/2}
\]
for solvable systems, with the finite rank problem defined below. This covers the requested exterior support D={a,b,c} and allows additional exterior types when all three private types are available.

[Interactive geometry](index.html) · [Operator proof](Propagation.md) · [Four exact systems](data.json) · [Lean](Probe.lean) · [Axiom log](Probe.log) · [Receipts](SHA256SUMS)

This is a written research proof with selected Lean lemmas and independent finite checks of particular steps. It awaits external review. Replacement means solving the same signed equations, with no promise of the same representation or of exactly the original dimension.

![Four dimension certificates](overview.png)

## 1. What the record forced

The full record is the list of supports and signs. Admissible solutions assign Hermitian involutions on a common nonzero finite-dimensional complex space, commuting pairwise within each row and multiplying to its sign. Identity and repeated operators are legal. We can merge repeated columns, restrict to invariant subspaces and change the assignment. We seek minimum dimension.

### The Pentagram Reduction Theorem

Delete the outside variables, retaining the pairwise commutations of the remaining variables in a,b,c. This is exact. Conversely set all but one private variable per row to identity among exterior variables. Give the reserved variable the signed product of that row's remaining factors. It is a Hermitian involution commuting with those factors. This works for any prescribed signs.

Fix the weight-four core variables on a joint nonzero eigenspace, since each meets every remaining support on the five rows. Absorb the signs into those rows. This preserves the odd parity. Weight-two classes are the ten possible edges of K₅. Their products Pᵢ commute at incident edges. Use identity for a missing class for now.

Here is a direct verification of the earlier pentagram input. Label four vertices 0 through 3 and eliminate the edges to vertex 4 by the first four star equations. Substitution in the last star gives
\[
 (01\ 02\ 03)(01\ 12\ 13)(02\ 12\ 23)(03\ 13\ 23)=-I ,
\]
where each two-digit token denotes the corresponding edge total. Cancel 01 and 23 using incident commutations. The opposite pairs {02,13} and {03,12} commute across pairs. The second pair cancels in the order 03,12,12,03. Thus 02 and 13 anticommute. Relabel to obtain every disjoint pair. In particular no class can be missing. Among the six edges on four vertices we have three commuting copies of an anticommuting pair. Each pair splits the space as a qubit times a multiplicity space by exchanging the two eigenspaces of its first member. Iterate on the multiplicity space. The remaining totals are fixed signed Pauli products by the stars. Conversely any odd star signs can be obtained by flipping edge signs from a single example, since each flip changes both endpoints and these changes span all even patterns.

All core labels are nonzero and distinct by their different disjointness neighborhoods. An individual tag at i commutes with the totals in both endpoint stars. These labels span the five-dimensional perpendicular of the label of Pᵢ. Indeed take i=01, use 01,02,03,12,13 in the six-edge basis and relabel. Expansion in the core Pauli basis therefore leaves just I and Pᵢ. This also proves the expansion used in [Propagation](Propagation.md) with any star signs.

Merge equal masks of membership in a,b,c at each site. When one mask contains another, absorb its factor into the smaller mask at that site, leaving identity on the larger. The smaller mask has fewer tests and both factors passed them. Row products outside the core are free to reset. Thus the remaining mask lists are nonempty antichains. The only cross-site tests on disjoint core edges are for intersecting masks. Empty-mask sites have just their total.

Apply the [Petersen Propagation Theorem](Propagation.md). It uses the local square of the odd component, a projection from the connected components of the untested pairs, and signed projection from a homogeneous neighbor. The latter step checks both sides of a Petersen edge. All tags now have the form
\[
 T_{it}=P_i^{x_{it}}\otimes U_{it},\qquad
 \sum_t x_{it}=1\pmod 2,\quad \prod_t U_{it}=I .
\]
The U's at one site commute and are Hermitian involutions on the surviving multiplicity space. A tested pair at adjacent sites has U exchange sign equal to the product of its x bits in exponent notation. Nonneighbors commute.

### The Six-Cycle Exchange Theorem

All remaining U exchanges become signs on a common nonzero sector. To see this, draw the graph of untested pairs for each Petersen edge. At a leaf the missing exchange follows from the remaining exchanges in that row or column because the opposite site's U product is I. Repeat. A cycle requires that each participating mask be disjoint from two incomparable masks, so each participating mask has size at most one. The empty mask occurs alone. Among nonempty singleton masks the disjointness graph is a six-cycle with no shorter cycle. Only the full triple of singletons at both endpoints can leave anything unresolved.

In that case write the two lists as A,B,AB and D,E,DE. The same-color pairs A,D and B,E and AB,DE exchange by signs. Let K=(AE)² and L=(BD)². In the word (AB DE)² the groups {A,E} and {B,D} pass each other by signs, so KL=±I. K commutes with B,D since each passes the letters of AE by signs twice. Likewise L commutes with A,E. Thus K commutes with both endpoints and is an involution since conjugating by A inverts it. The other off-diagonal squares are ±K. For example (A DE)²=±(AE)² by moving D past A and E, and (AB E)²=±(AE)² by moving B past A and E. Using BD in the same way accounts for the other two.

At a third site k, at least one endpoint is a nonneighbor. If k neighbors the other endpoint, take any tag there at k with nonempty mask. Choose an expression for K using a color in that mask at the adjacent endpoint. Its factor exchanges with the tag by a sign, while the nonneighbor's factor commutes. In the square the signs cancel. An empty-mask tag has U=I. Thus every K commutes with every U, and they can be fixed on a joint nonzero sector. This argument needs no sign choice common to different edges in advance.

### The Minimum Rank Theorem

Choose one bit x per retained tag with odd sum at each site. Let K now denote a binary alternating matrix on these tags. Impose the following constraints.

* Within sites and between nonneighbors the entries vanish.
* At adjacent sites and intersecting masks require K(it,ju)=x(it)x(ju).
* Each site's formal sum of tags belongs to the radical, so each intersite block has zero row and column sums.

Minimize binary rank over all such choices. If a core class is missing or there is no feasible choice the system is insoluble. Otherwise the minimum rank gives the dimension in the headline. An equivalent check at fixed x uses component parity. In each untested component the x sum on one shore must equal that on the other. Indeed the required row sums of free entries are the sums of tested products. Summing them over one component cancels internal contributions and gives the two shore sums added together, using odd total x at each endpoint. Even total demand on each component suffices by solving along a spanning tree. A six-cycle contributes one free bit. This is a finite characterization, independent of the original Hilbert dimension.

For necessity take the exchanges just obtained. On the multiplicity space realize a symplectic basis of the quotient by the radical using ordered products of the U's, rephasing to involutions. Each symplectic pair exchanges eigenspaces and all other basis pairs commute with it. This gives dimension at least 2^(rank K/2) on multiplicity. Every restriction was to a nonzero sector of the previous space.

For attainment use the same symplectic quotient to assign Hermitian Pauli representatives on rank K/2 qubits. Each site's U product is scalar since the sum is radical, and is real since those factors commute. Negate one tag per site if needed to make it +I. Tensor with the three-qubit core using x. The prescribed exchanges cancel the core signs at each test. Restore discarded variables by identity, put each merged value on a representative, and use the private sign decoder above. Heavy variables can all be identity when the core is assigned the original star signs. This proves both inequalities.

### The Three Extra Qubits Theorem

There exist systems with three private rows having exact minima **8, 16, 32 and 64**. In the table, a slash separates distinct masks. A dash is a single empty mask. Each entry creates one variable per mask on the two indicated core rows and its indicated extra row, if any. Add one private variable on each of a,b,c. Only core row 4 is negative.

|Dimension|01|02|03|04|12|13|14|23|24|34|Forced ancillary pairs|
|---:|---|---|---|---|---|---|---|---|---|---|---|
|8|a|–|–|b/c|b|–|–|a/b|–|–|none|
|16|a|–|–|b/c|c|–|–|a/b|–|–|04–23|
|32|a/c|a|b|b|a/b|a/c|b/c|a/b|b/c|a/c|01–23, 13–24|
|64|a|a/b|a/c|b/c|a/b|b|a/c|a/c|b/c|b|02–14, 03–24, 04–23|

Here exactly one mask per site carries the core bit. The U's at a doubleton coincide, and at a singleton U=I. A singleton forbids a neighboring carrier of its own color. Identical neighboring doubletons must choose opposite colors, since both tested pairs have the same U exchange. Different doubletons have one tested pair and their U's must anticommute precisely when the two carriers coincide. All U exchanges between nonneighbor sites vanish.

For 16, the path 01–23–04–12 forces b at both interior vertices. For 8 the last endpoint instead forces c at 04. For 32 the singleton constraints fix every doubleton except 01, which must take the opposite choice to 34. For 64 they fix all except 14 and 03, determined successively from 23 along equal palettes. The resulting forced pairs are disjoint, with all other U pairs commuting. Each requires a separate qubit by the eigenspace argument. Assign X and Z on that qubit and identity elsewhere to attain the bound. [Exploratory sampling](hunt.py) located the larger examples. The lower bounds follow from the forced placements above. The [certificate](certificate.py) writes all words and row indices, including the private products, to [data.json](data.json). A pair [p,m] denotes i raised to p times the X-before-Z product with interleaved X,Z bits in m from low to high. Rows use zero-based variable indices. These examples give a lower bound of 64 on the worst case. No universal maximum of 64 is asserted.

## 2. What it did NOT force

The first two systems have the same record when the extra membership of site 12 alone is hidden. All other data are fixed, with no future operations. The allowed inputs differ by b versus c there. Their targets are minimum dimensions 8 and 16. Thus the core and all remaining placements fail to determine the cost. In Lean the fixed record is encoded by the three other path masks 1,3,6, with the common background implicit.

The replacement theorem allows the commutators themselves to change. [stress.py](stress.py) uses rational coefficients in the Pauli basis to test 120 inhomogeneous configurations on dimension 32. For example one tag is (3X+4PᵢZ)/5 where X,Z act on an auxiliary qubit. The neighboring conjugation reverses the X term alone and has no scalar exchange with that tag. A far-side tag fails to commute with the conjugator. Both normalized signed projections pass the full tag tests. These are finite stress tests of the proof.

## 3. Exact minimum repair

By Obelisk.recovery_iff_constant_on_fibres the hidden-placement record cannot decode the minimum. Every repair must separate these two inputs. Observe the bit indicating c membership at 12. Return 8 for zero and 16 for one. The repaired fibres are constant, so this one binary probe is necessary and sufficient. This diagnostic concerns just the two stated systems. The Hilbert-space cost for arbitrary full records is the rank formula above.

## 4. Next foundational reduction

For exterior sets containing singletons a and b but lacking c, erase the first two rows' products while keeping their tests. Discard exterior ab, then the remaining exterior types involving c form one commuting family among ac, bc, abc. Their total is fixed up to sign by the c core product. The hard question becomes whether that factorization, with a and b tests on its constituents, admits the same replacement. The present signed projection can change a row product. Its use in this next regime would need a separate preservation proof. Other core lengths and the full eight-row problem remain outside this result.

### Verification boundary

Run **bash replay.sh** from this directory. The optional **--prior** flag first replays the isolated preceding study. Its 183 saved checksums were verified in the copy. Earlier reports are historical inputs. The core and local executables and Lean cache are external read-only dependencies.

* [Lean](Probe.lean) checks component idempotence, sum and difference squares, real-part commutation, signed projection, ratio and transport identities, central exchange implications, both recovery directions, the guarded compiled action, four Boolean forcing implications and 32 row checks. The concrete rows use explicit phase and interleaved X,Z mask arithmetic with kernel decisions. The translation from the table to these finite statements, operator compression, global sector arguments and rank proof are written deductions.
* [Finite audit](finite.py) tests all 255 nonempty mask sets and all 361 ordered antichain pairs, including component parity versus every free block filling. [Native replay](native.log) checks the Petersen and four residual comparison ranks and the diagnostic recovery cost. The local finite model uses the equivalent Boolean target. [Interactive atlas](index.html) uses vector projections and a simulated DOM test.
