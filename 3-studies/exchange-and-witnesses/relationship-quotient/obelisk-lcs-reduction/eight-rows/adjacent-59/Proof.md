# The Adjacent Centers Theorem

In the split exterior model with holes **01,02,04,12,13**, every finite-dimensional solution admits a signed tensor Pauli solution in no greater dimension. The same holds for all 60 relabelings. The proof permits noncentral commutators in the input. It changes the assignment and may take a smaller space.

We give one argument for five new shapes. [Stars](Stars.md) handles the other three. These are written deductions using the linked earlier written lemmas. They have not been formalized end to end.

## 1. Input and inherited lemmas

The five core equations have even column counts and product of signs −1. The three remaining equations a,b,c have private variables at a and b, none at c, and both exterior masks ac and bc present. An exterior variable is absent from the five core rows. All variables are Hermitian involutions on one nonzero finite-dimensional complex space. Within each row they commute pairwise and multiply to the prescribed sign. Repeated values and identities are permitted.

Use the [core reduction](prior/Proof.md) §1. Keep a private variable in each of a,b for the final product reset. Clear exterior ab and absorb exterior abc into ac. Denote the ac,bc products by W,V. They commute, both commute with every c tag, W fixes a tags and V fixes b tags by conjugation. Their product, up to sign, is the product C* of the core c tags. Weight-four core variables commute with all core tags. If marked they commute with both W,V by at least one row test and the product identity. Fix their signs on a nonzero sector. Keep all unmarked weight-four variables (heavies). Neither exterior product is presumed to preserve their joint sectors.

Sites are edges of the complete graph on 0,…,4. At a site keep the antichain of minimal available extra masks with weights a=1,b=2,c=4. Multiply a superset into its submask. When c is lost, multiply the moved factor also into W if it bears a, otherwise V if it bears b. Keep c-only above the empty mask. A hole is a site with the empty mask. There the two factors are the optional c tag G and the complementary empty tag P G, with P the total. At active sites write P=A B C, with A the non-c a-bearing factor (including ab), B the b-only factor, C the c aggregate, using identity for absences. The two possible separate high c tags ac and bc retain their individual tests. At a hole write C=G.

Two sites are neighbors when disjoint. Eliminating the four edges through vertex 0 in the star products on a heavy sector gives the pentagram relation, hence all neighboring totals anticommute. Incident totals commute. The six totals off 0 split off three qubits. The five incident labels including a site span its perpendicular, so each tag has only identity and its own total components over multiplicity space. Any neighbor total implements the same flip of the latter component. Denote the flip by a prime. Tested commutations at distinct sites survive independent flips by choosing a neighbor missing the other site and its neighbors. These identities reassemble across heavy sectors. Homogeneity means a scalar flip sign.

We use three prior results with their hypotheses checked below.

* [Small List](prior/prior/prior/prior/prior/prior/Start.md) and [One Neighbor Transport](prior/prior/prior/prior/prior/prior/Transport.md) give a ready site from an active list with fewer than two singleton choices and a nonisolated neighbor. Propagation to an internal site requires at most one adjacent hole. On reaching a leaf, its C is homogeneous, while the A and B flips are signs times the same involution M times the respective tag. M commutes with all active tags, totals, heavies and W,V. It commutes with holes away from that leaf. Its two incident hole commutations are not assumed.
* [Successive Hole](prior/prior/prior/Proof.md) §3 treats a hole with a nonisolated active witness that sees just this one untreated hole. The proof is local. We spell out its use with an isolate below.
* [Block Saturation](prior/prior/prior/prior/Rank.md) bounds the rank of a single alternating completion when the independent translates in distinct blocks have their required signs. For the isolated case we use [Isolated Pair and Separated Translates](prior/prior/prior/prior/Proof.md) §§4–6. The common stabilizer in the rank proof is essential.

## 2. The Two Center Choice Theorem

Write masks of holes as sums of powers of two in lexicographic edge order 01,02,03,04,12,13,14,23,24,34. The following are the active shapes. A leaf has one active neighbor. A flexible leaf offers both private singleton masks a,b.

| Mask | Active shape | Orbit |
|---|---|---:|
| 59 | 23–14–03–24 and isolated 34 | 60 |
| 62 | 14–23–01 with 24 and 34 attached to 01 | 60 |
| 185 | 34–02–14–03–24 | 60 |
| 220 | 01–24–13–02–34–01 | 12 |
| 221 | 34–02–13–24 | 60 |

The active labels are independent for each shape. Indeed the binary relations among all ten labels are the cuts of the five vertices, by the four independent star equations and core rank six. The hole graph on the five original vertices is connected in every row. No nontrivial cut can avoid it.

Consequently a compatible one-tag choice at each active site suffices for a three-qubit assignment, subject to the following ab test. Put the totals on these tags, the hole totals on their empty masks and heavies at identity. Require disjoint masks across active adjacencies and an even number of neighboring c choices at every ab choice. Prescribe the exchange bit of W to be zero on a- or c-bearing totals and the pairing with the c sum on b-only totals. The ab test resolves the only possible conflict. Extend by independence and represent the functional on the symplectic core. Set V=±W C*.

Consider 59,62,221 with every leaf flexible. There are two adjacent internal sites. A central mask ab at a degree-two center is blocked if its leaf has no c-only option. Such an ab tag commutes with every tag of the leaf, hence with its total. By common flip it commutes also with the other center total. At the degree-three center of 62 an ab tag always commutes with the opposite total. Indeed it commutes with C* by the exterior tests. Only the three neighboring c aggregates affect it. Their product acts like the product of their totals since each non-c tag meets ab, and the three sites are pairwise nonadjacent. Three common flips implement one flip.

Each of these blocked tags commutes with **every** opposite-center tag. All except a possible c-only tag meet ab, and the missing test follows by canceling those commuting factors from the total. A mask abc meets everything already. If no disjoint pair remained after these exclusions the two center totals would commute, a contradiction. Pick one disjoint pair. A leaf can take a private singleton avoiding its parent, except when its parent chose ab. Then its c-only option exists and the other center also chose c, so the ab test sees exactly two c choices. The isolate takes any available mask. This proves the direct branch, including cases where both centers have several incompatible options.

## 3. The Leaf Initiation Theorem

If a leaf lacks a private singleton, start there by Small List. Make its parent ready, propagate to the other internal sites and process each leaf, revisiting the start if needed. In each shape the internal sites are connected and every leaf has an internal parent. In 59 the isolate is a nonneighbor of every active site. Remote tests in the transport proof include its tags. No sign on its flip is needed.

For 185 and 220 also allow a small-list start at any nonisolated site. In its absence choose two available singleton colors at each active site. A tree can be greedily colored. A cycle with unequal successive lists is colored by starting with a color absent from the preceding list and proceeding forward. A third choice can break uniformity. The only failure is a uniform two-color odd cycle. With two singletons the antichain has no other tag. Write its factors as Y_i and P_i Y_i. The two color families commute separately. On each neighboring pair, commuting the second colors and moving totals left gives Y_i′Y_j=−Y_j′Y_i. Right multiplication by Y_j Y_i gives opposite ratios Y_i′Y_i=−Y_j′Y_j. Alternation around the five-cycle contradicts invertibility.

In a transport branch, a hole without an active neighbor may be cleared by multiplying its G into V, setting G to identity and its empty tag to the total. Every active tag commutes with this G. This handles 04 in 185 and 23 in 221. One can clear them before transport.

Here is the key step when a leaf i lacks b-only. W then fixes P_i. Write g,h for its two holes and j for its parent. After transport C_j is homogeneous. Define Q_g=G_g′G_g. W fixes Q_g because P_i implements the flip. All other c factors commute with it by independent flips. G_g inverts it, so C* and V invert it too. Totals neighboring g invert Q_g and all other totals fix it.

For a b tag at a site k not touching g use independent flips to obtain commutation with Q_g. If k touches g and differs from i, k is a nonneighbor of i and cannot touch h by girth five. The identity
\[
 V P_i V P_i=C^*P_i C^*P_i=\pm Q_g^{-1}Q_h^{-1}
\]
proves commutation by canceling Q_h, since the left side commutes with the b tag. This includes a b tag at 34 in shape 59. A local ab, if present, makes V fix P_i too, so Q_g is already involutory and commutes with that ab by ab=P_i C_i. Local bc is covered by the c test.

Take a unitary function F of Q_g with F²=Q_g off the real spectrum, F=1 at real eigenvalues, respecting inversion. Replace V,G_g by FV,FG_g and update the empty complement. Both old operators invert F. W and all other b,c factors commute with it. At sites not touching g the total commutes with F, hence the remaining a factor does as well. At g its total fixes F. Thus all required tests survive the change. A leaf M remains fixed since up to sign it is C_parent B_leaf C_parent B_leaf by the transport identities. The ratio becomes F⁻²Q_g, an involution. Repeating the commutation checks now makes it central, including against the remaining active a tags by site products. Fix its sign. Repeat for h. The second correction preserves the first hole's homogeneity since it changes no totals and leaves its G intact. If a-only is missing interchange a,b. This is the [earlier first-hole argument](prior/prior/prior/Extensions.md) applied twice. It does not need a cycle of leaves.

## 4. The Correction Schedule Theorem

The displayed schedules follow by looking at the holes seen from each nonisolated active site. A slash separates successive waves. Clear the no-contact holes listed in §3 separately.

| Mask | Starting leaf | Initial pair fixed | Further holes |
|---|---|---|---|
| 59 | 23 | 01,04 | 02,12,13 |
| 59 | 24 | 01,13 | 02,04,12 |
| 62 | 14 | 02,03 | 04,12,13 |
| 62 | 24 | 03,13 | 02,04 / 12 |
| 62 | 34 | 02,12 | 03,04 / 13 |
| 185 | any small list | — | 12,13,23 / 01 |
| 220 | any small list | — | 03,04,12,14,23 |
| 221 | 24 | 01,03 | 04,12,14 |
| 221 | 34 | 01,12 | 03,04,14 |

For precision about the invocation of Successive Hole, take witness i with only g untreated. Its active neighbors all belong to the transported component. Put
\[
 R=V P_i V P_i=V A_i V A_i=D A_i D A_i,\qquad D=\prod_{j\sim i}C_j.
\]
A flip of A_i contributes the same signed M twice, canceling because M fixes A_i and commutes with D by C* and the omitted nonneighbor tests. For an internal site take M=I. Every factor of D except G_g changes only by a sign under total conjugation. Thus the only totals inverting R are those touching g, with all others fixing it. This calculation does not require homogeneous C at an isolated site, which is never in D.

The [commutations of §3 in the branching argument](prior/prior/prior/Proof.md) now apply: at local or remote b,c tags use V A_i V A_i, including at the isolate. At a neighboring active B or C use V P_i V P_i and the flip rule. At neighboring ab or ac use D A_i D A_i and triangle-freeness. Recover a second bc by the aggregate. At treated neighboring holes use the signed flip. Thus R commutes with the b,c tags except possibly G_g. V and G_g invert it and W fixes it. Correct V,G_g simultaneously by a function with square R⁻¹ off the real spectrum and value 1 at ±1. The new R is involutory and now central by the same tests and site products. Fix it and reflect for W. The flip transfer at P_i then fixes the sign of G_g′G_g: both exterior operators fix G_g′, so it commutes with C* and hence G_g. Conjugating C* T C*=V T V by P_i for any a tag T and comparing with that identity at the conjugated T proves the ratio commutes with T, using the now signed actions on P_i. Reflect for b. This handles one witness at a time. No independent eigenvalue choices on the centers are required.

Once every G is homogeneous, the same R argument gives signed W,V on all nonisolated active totals and tags. Indeed the product of the W and V ratios is a sign, and each is fixed by the opposite factor and inverted by its own, hence involutory. The above total-conjugation computation now has no untreated factor. Both ratios are central. Each path or cycle flip is implemented by a signed active neighbor.

## 5. The Joint Replacement Theorem

For 59 use the [isolated-pair reduction](prior/prior/prior/prior/Proof.md) at 34. Its hypotheses now hold. An available singleton with a nonzero even exterior component allows the corresponding total to be placed there. Project that component successively under commuting adjoints of totals and heavies. Signed tests survive since the nonisolated tags and flips have the same exterior signs, and every G is homogeneous. Normalize on a positive eigenspace of the square of the nonzero Hermitian component. Rebuild the other exterior operator. With no private singleton both exterior factors fix the isolated total and one can use ab if present, otherwise its c total. If both singletons occur and both exterior factors are odd there, retain X and P_34 X at the isolate, absorbing its c factor into the second tag and V. Then VX=−XV. These two operators V,X form a single block. No signed action of V on every heavy is required.

For all five shapes the background consists of totals, heavies, homogeneous G and active c aggregates after the isolated reduction. Their conjugations commute. Each nonisolated active site has at most one further letter carrying a, either the a singleton of two private singletons or ac in the split c aggregate. The other tags are local background words or those words times this letter. At each free letter the product of neighboring c actions is signed by the exterior tests. A subset of these actions can therefore be replaced by its complement up to sign, also on flips. For two neighbors use the choices omitting the opposite endpoint. For nonneighbors omit their sole possible common neighbor. The remaining conjugators commute with each other and miss the opposite letter. Independent flips preserve the a tests. V has the same scalar exchange with a nonisolated free letter and its flip, and commutes with the c actions. These are the independent-translate hypotheses, including for X against every nonisolated free letter.

Apply [Separated Translates §§5–6](prior/prior/prior/prior/Proof.md) and [Block Saturation](prior/prior/prior/prior/Rank.md). In particular the tested defects involving two free letters are scalar on an irreducible summand by rerouting a background action at one endpoint while fixing the other. This is the step which allows one common alternating completion to preserve the row tests. Its rank is at most twice the base-two logarithm of the input dimension. Use the symplectic quotient for Hermitian Pauli representatives. Each core star has zero label because all original scalar background relations were retained. The product of the star signs is −1 by the same collection of totals. Pair discrepancies and negate a tag on each corresponding edge, choose the exterior sign to restore c, and reset the two private products.

This proves replacement for these 252 labeled placements, using the stated earlier lemmas. The adjoining centers did not require separately minimizing two overlapping representations.
