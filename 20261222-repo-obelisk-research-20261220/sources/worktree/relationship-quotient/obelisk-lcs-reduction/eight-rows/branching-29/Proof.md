# The Branching Replacement Theorem

For the eight-equation split exterior model below, with holes 01,03,04,12, the minimum over all finite-dimensional unitary solutions equals the minimum over signed tensor Pauli solutions. Every solution can be replaced in no greater dimension. Relabeling covers 60 placements.

This is a written research proof using the earlier [small-list argument](prior/prior/prior/Start.md), [one-neighbor transport](prior/prior/prior/Transport.md) and [Block Saturation Theorem](prior/Rank.md). The operator and representation theory are outside the Lean certificate. The proof derives compatibility for an available replacement. It makes no assertion that a specified input is already signed.

## 1. Model and notation

The five core equations have even incidences for every column and odd sign parity. Rows a,b have private variables, c has none. Both exterior types ac and bc occur outside the core. A common nonzero finite-dimensional complex space carries Hermitian involutions, commuting pairwise in each row and multiplying to its scalar sign. Identity and repeated values are allowed. A site is a pair of core vertices and collects the variables on exactly that pair. A hole has a variable on neither a, b nor c. All other sites are active. Weight-four core columns and arbitrary multiplicities are allowed.

Apply [the earlier mask and pentagram reductions, §1](prior/prior/Proof.md) through the two-component assertion. In detail, keep the private commutation tests and reset private products last. Merge identical columns, put exterior ab at identity and merge exterior abc into ac. Write W,V for ac,bc. They commute and their product is, up to sign, the product C* of all core c factors. W fixes all a and c factors by conjugation, V all b and c factors. A marked weight-four factor commutes with the core and both exterior factors by the product identity. Fix its scalar on a nonzero sector. Keep the unmarked weight-four factors, called heavies, as operators.

At each site absorb a strict superset mask into an available submask. If c is lost also multiply the moved factor into W when it contains a, otherwise V when it contains b. Keep c alone above an empty mask. This preserves c and the required commutations, and all cleared variables can later be identity. Thus the active masks are an antichain. At an active site i let A be the non-c a-bearing tag including ab, B the b-only tag, C the c product, with identities for absences. The total is P=ABC. If C splits its tags are ac,bc. At a hole g write C_g=G_g for the optional c-only tag and P_g G_g for the empty one.

Call disjoint core edges neighbors. The ten P's anticommute exactly at neighbors, by eliminating four star edges in the pentagram. Each site tag on a simultaneous heavy sector has only I and its own P components over the three-qubit core. Thus conjugation by any neighbor total effects the same flip, written prime. These statements reassemble on the whole space. Exterior operators need never preserve heavy sectors. At distinct sites any tested commutation persists under independent flips, since the Petersen graph has no triangles or squares and each site has three neighbors. A homogeneous tag has flip equal to itself times a scalar sign.

## 2. The Tree Start Theorem

| Active site | Active neighbors | Hole neighbors |
|---|---|---|
| 02 | 13,14,34 | none |
| 13 | 02,24 | 04 |
| 14 | 02,23 | 03 |
| 23 | 14 | 01,04 |
| 24 | 13 | 01,03 |
| 34 | 02 | 01,12 |

The six active totals form a binary symplectic basis. Their graph has exactly one perfect matching, 02–34, 13–24, 14–23. Its adjacency determinant modulo two is one, since permutations with a longer cycle cancel against their inverses. Alternatively eliminate the three leaves. This rank-six fact gives a short start without an interior normalization assumption.

If each active list contains at least two singleton masks, root the tree at 02. Choose any permitted singleton there and at each child choose one different from its parent's. Place each total on the chosen tag, and each hole total on the empty tag. Let h be the binary sum of c labels. Specify W's exchange bit as zero on a and c totals, and as the pairing with h on b totals. The six independent labels admit this functional and the nondegenerate three-qubit pairing represents it. W commutes with C*, so V=±WC* works. This gives dimension 8, the forced core minimum. The 729 possible two-choice restrictions also have explicit certificates.

Otherwise some active site has fewer than two singleton choices. By the [Small List Theorem](prior/prior/prior/Start.md) its A,B,C can be made homogeneous using any active neighbor. The list cases are a single tag, a list containing ab, a pure c aggregate, or a with bc and its reflection. The antichain check is in [branch.py](branch.py).

Apply [One Neighbor Transport](prior/prior/prior/Transport.md) from that site. The internal vertices are connected, and every leaf has an internal parent. If the start is a leaf first go to its parent. Process internal vertices and finish all leaves, revisiting the starting leaf if necessary. The input to that lemma is a ready neighbor, with no further neighbor assumed ready. An internal site has at most one adjacent hole, as needed in its centrality step. This gives

* homogeneous C at every active site and homogeneous A,B at internal sites,
* at a leaf i, flips of A,B of the form ±M_i times the respective tag, with M_i an involution commuting with every total, all active tags and W,V.

Take M_i=I at internal sites. In particular M_i commutes with C*. Its commutation with each neighboring G separately is **not** required. These are the only transport outputs needed below.

## 3. The Successive Hole Theorem

Suppose g is the only remaining untreated hole neighboring an active site i. Already treated G's are homogeneous. The following argument works for one or several witnesses for g. It uses the output of §2 on a connected active graph with internal parents for all leaves.

Set
\[
 R_i=V P_i V P_i=V A_i V A_i=C^* A_i C^* A_i=D_i A_i D_i A_i,
 \qquad D_i=\prod_{j\sim i} C_j .
\]
Nonneighbor factors cancel. V and P_i invert R_i, W fixes it. Conjugating by any total changes all factors of D_i except possibly G_g by signs only. A flip of A_i contributes ±M_i twice. These cancel since M_i commutes with A_i and D_i. Indeed M_i commutes with C* and all omitted factors, the latter by the transport commutations and the nonneighbor hole test in transport. Thus the only effective change comes from flipping G_g. Comparing with conjugation by P_i proves that every total neighboring g inverts R_i and the others fix it.

Here are the remaining tests, including the case where another leaf still meets two untreated holes.

* Heavies commute by the core expression. At nonneighbors of i, use V A_i V A_i for b and c tags, including G's. This also covers local b,c tags.
* A different hole touching i is already treated. Use V P_i V P_i since that G commutes with V and has signed flip.
* At an active neighbor j use V P_i V P_i for B_j and C_j. Each commutes with V and so does its flip by the M_j rule. For ab or ac use the D_i expression since each commutes with A_i and every factor of D_i by same-site tests and triangle-freeness. A second bc tag follows by its aggregate.

Thus R_i commutes with all b,c core tags except possibly G_g. C* inverts it, hence so do G_g and G_g′. It follows that
\[
 V G_g' V=R_i G_g' R_i^{-1}=R_i^2G_g'.
\]
All witness ratios at this hole have the same square. If G_g is absent the ratios are involutions already. Otherwise choose F as a function of one witness ratio R with F²=R⁻¹ on its nonreal spectrum and F=1 at ±1, using conjugate values at conjugate eigenvalues. For any other witness k, both V and P_k invert R, so V P_k and hence R_k commute with R and F. Thus the same correction makes every witness ratio involutory. Only one signed witness is needed for transfer.

For that selected i replace V,G_g by FV,FG_g and the complementary tag by P_g FG_g. Both changed involutions invert F before the change, W and P_g commute with F, and the preceding tests preserve the product and all required commutations. At any site not neighboring g, F commutes with its total and b,c tags, so with its remaining a tag by the site product. At another hole the c test survives, and its empty tag must be tested against the changed tags at g only when the two holes are nonneighbors. Every M commutes with F by the V A_i expression. Every witness ratio becomes F²R_k, an involution since its square is F⁴R²=I. Any previously signed witness total not neighboring g remains signed.

Reapply the identities to that involution. It commutes with all totals, both exterior factors and all G's and active b,c tags. The remaining a tags follow by the site products. Restrict to fix its sign. Reflect for W at the same witness, interchanging the private roles. For an ab tag both exterior factors already fix it. This second correction leaves V and all totals unchanged.

Now both W,V are signed on P_i. They fix G_g′, which therefore commutes with C* and, by independent flips, all other c factors. Hence G_g′ commutes with G_g and Q=G_g′G_g is an involution fixed by every total. Also
\[
 P_i C^*P_i=\pm Q C^*.
\]
For an a tag T, conjugate C* T C*=V T V by P_i. The conjugated tag is still fixed by W. Comparing the resulting two expressions shows Q commutes with C*(P_i T P_i)C*, hence with T. Reflect for b. Thus Q is central and can be fixed on a nonzero sector. This makes G_g homogeneous. The only G changed in this step is G_g itself. Future steps retain its homogeneity.

For the requested placement the complete schedule is

| Wave | New holes | Available witnesses |
|---|---|---|
| 1 | 03 and 04 | 14 and 13 respectively |
| 2 | 01 | 23 or 24 |
| 3 | 12 | 34 |

Process wave one in either order. At wave two choose 23. The same correction works at 24 because the two ratios commute and have equal squares. At 34, the 01 factor now has signed flip. Before this last step there was no reason to assume a sign there. This proves homogeneity at every hole.

## 4. The Independent Conjugation Theorem

Once all C's are homogeneous, C* acts by a scalar sign on each P_i. Put S_i=W P_i W P_i. We have R_i S_i=±I since W fixes R_i and V fixes S_i. Therefore both commute with W,V and are involutions. They commute with every total by the D_i expression and the M_i cancellation, now with every D_i factor homogeneous. They commute with all b,c tags by the tests in §3, using the homogeneous G test at every neighboring hole. Recover the a tags by the site products. Fix these central signs. W,V are now signed on every active total, and hence every active tag by their direct tests and the site product. Their signs on flipped tags are identical since an active neighbor implements the flip.

Take the binary background D of all totals, heavies and c aggregates modulo scalar phases. Its pairwise exchanges are signed. Each active site has at most one free tag U_i over D. If both private singleton tags occur take the a tag, so the b tag is P_i C_i U_i. If both high tags occur take ac, so bc is C_i U_i and any ab is P_i C_i. Otherwise all tags are background words. Every free tag carries a. Retain V as another single letter.

**Derivation of independent compatibility.** For any two free tags at different sites, first apply the total flips. Each pair of flipped or unflipped tags commutes by the a tests and independent flips. Heavy actions are trivial on these tags. The remaining background conjugations can be ordered last because the background exchanges are scalar. Only neighboring c factors can act. Their product acts by a sign on the tag and on its flip since C*=±WV and the omitted factors commute. Therefore either subset of the three neighbors or its complement implements the same action up to sign.

For adjacent sites choose each subset to omit the opposite endpoint. For nonadjacent sites omit the unique possible common neighbor on both sides. The two translating c products commute with one another and with the opposite flipped letter. Thus the translated letters still commute. For V and any U_i, V fixes all c factors and has the same signed exchange with U_i and its flip. Conjugating back by the inverse of the translate on V gives the same exchange for two arbitrary translates. In particular no sign of V against a heavy was imposed.

**Why this preserves the actual row tests.** Restrict to an irreducible summand of the generated algebra. A tested exchange between distinct tags d u and e v with free letters u,v at different sites gives
\[
 (e\cdot u)u=\pm(d\cdot v)v,
\]
where the dot denotes conjugation and d,e are local background words. This follows by collecting the background factors and using uv=vu. The common defect commutes with all translated free letters and V using the expression at the other site and the just-proved translate signs twice. It also commutes with D. At nonneighbors the two actions are trivial. At neighbors, imitate any background action at the first site while fixing the second tag up to sign. Use another neighbor for a flip and the two other c actions in place of the opposite site's action. Neither other neighbor touches the second site by triangle-freeness. Since background conjugations commute, this reproduces the action on the first expression and fixes the second. Irreducibility makes the defect scalar, hence a sign by involutivity. Thus each required exchange is accounted for by individual signed background actions and mutual signs. Single-letter tests follow directly. W tests use V and C* separately on the relevant tags.

Apply the [Block Saturation Theorem](prior/Rank.md) with one-letter blocks. Its independent-translate hypothesis has now been derived. In dimension n the simultaneous completion K satisfies rank K ≤ 2 log₂ n. Take Hermitian Pauli representatives on the nondegenerate quotient. Reconstruct complementary tags by multiplication. Scalar background relations give zero labels for the core stars. Their scalar signs multiply to −1 because the core exchanges and the cancellation of heavies have been preserved. Pair vertices with incorrect signs and negate a tag on the corresponding edges. Set W from V and the signed c equation, and reset the private products. This realizes the original signed system within n dimensions.

[Extensions](Extensions.md) treat the three other previously unresolved four-hole orbits. They reuse §§3–4 only after supplying the required start and schedule.
