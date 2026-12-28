# The Four-Hole Theorem

Combining [the star](prior/prior/Proof.md), [the five-site path](prior/Proof.md), [the branching tree](Proof.md) and the three cases below gives Pauli replacement in no greater dimension for every four-hole placement in the split exterior model. This is a written deduction with the same dependencies and scope as the branching proof.

| Decimal mask | Holes | Active graph | Orbit size |
|---|---|---|---:|
| 15 | 01 02 03 04 | three pairs | 5 |
| 23 | 01 02 03 12 | path and isolated site | 60 |
| 29 | 01 03 04 12 | branching tree | 60 |
| 54 | 02 03 12 13 | two adjacent degree-three vertices and four leaves | 15 |
| 58 | 02 04 12 13 | five-cycle with a leaf | 60 |
| 184 | 04 12 13 23 | six-cycle | 10 |

The mask has bit i for the ith pair in lexicographic order starting at zero. The orbits are obtained by all 120 vertex permutations, retaining each subset once. The total is 210, exactly the number of four-element subsets of ten sites. The [certificate](verify.py) checks disjointness, connectivity and the leaf and correction hypotheses for every new placement.

## The Cycle Start Theorem

For each new graph the internal vertices (active degree at least two) are connected and every leaf has an internal parent. A small-list start anywhere therefore suffices by [Proof §2](Proof.md). In its absence each site has at least two singleton colors. Retain two per site. The [first](verify.py) and [second](independent.py) implementations check the sufficient three-qubit construction on all 729 lists per shape. For each selection, put the totals on the chosen masks, check disjointness of masks at neighboring sites, and find W among 64 core labels with W fixing a,c and WC* fixing b,c. All holes take empty totals. This is used only for existence.

* **184.** All lists succeed. When transport was required, hole 04 has no active neighbor. Absorb its G into V, replacing G by identity and its empty tag by its total. This preserves the private tests since G commutes with every active tag. All other c tags commute with G too. Each remaining hole has an internal witness. Apply [Proof §§3–4](Proof.md).
* **58.** The 720 successes leave nine lists. The cycle 01,24,03,14,23 in that order uses exactly the same two singleton choices at every vertex (the leaf 34 is unrestricted among the three pairs). If a cycle vertex has a third singleton, all 45 enlargements succeed. Otherwise the cycle has exactly those two tags per site, since any nonsingleton intersects at least one singleton as a superset. Write their values as Y and P Y. Like colors commute. At neighbors i,j move the totals to the left in the commutation of the second color, obtaining \(Y_i'Y_j=-Y_j'Y_i\). Right multiplication by \(Y_jY_i\) gives \(Y_i'Y_i=-Y_j'Y_j\). Alternating this equality around five edges contradicts invertibility. In the transport branch all four holes have internal witnesses. Apply §§3–4.
* **54.** The 721 successes leave eight lists. Any enrichment by a third singleton succeeds, checked on 48 cases. Otherwise each list includes adjacent sites offering a,c and b,c respectively. Apply the [complementary-pair start](prior/Proof.md) §2. Its proof uses only the two specified adjacent masks and remote commutations, so it applies also here. This supplies the start for transport.

## The First Hole Theorem

For 54 every leaf sees two holes and the two internal vertices see none. There is no first unique witness. A separate argument supplies one homogeneous hole or a direct solution.

Suppose a leaf i lacks b-only. Then W fixes P_i. Denote its holes by g,h and its internal neighbor by j. After transport all active C's are homogeneous. Put \(Q_g=G_g'G_g\) and similarly for h. W fixes Q_g, because P_i implements the flip. All other individual c factors commute with Q_g by independent flips. G_g inverts it, so C* and V invert it. Every total neighboring g inverts Q_g and all other totals fix it.

We need Q_g to commute with the remote b tests before rotating. For a b-only tag at a site k not touching g this follows by independent flips. If k touches g then k differs from i, is a nonneighbor of i by triangle-freeness, and cannot touch h by absence of squares. The identity
\[
 V P_i V P_i=C^*P_i C^*P_i=\pm Q_g^{-1}Q_h^{-1}
\]
uses W fixing P_i and homogeneity of C_j. The left side commutes with that tag, as does Q_h, proving the desired commutation. For a remote ab tag use the same argument, and for bc use the c tests. If ab occurs locally, V also fixes P_i and Q_g, so Q_g is already involutory. Local ab then commutes with Q_g by ab=P_i C_i. The opposite missing singleton is handled by reflection.

If Q_g is noninvolutory choose F a function of Q_g with F²=Q_g off the real spectrum and F=1 on real eigenvalues, respecting inversion. Replace V,G_g by FV,FG_g and update the complementary empty tag. V and G_g invert F. W and the other c and b factors commute with F. At sites not touching g the total commutes with F and hence all remaining tags do as well. At g the total fixes F. These checks preserve all equations after the private reset. Active tags are unchanged. In particular the leaf control involutions retain their commutations with the modified V, since each such M can be written up to sign as \(C_{\rm parent}B_{\rm leaf}C_{\rm parent}B_{\rm leaf}\) by [transport](prior/prior/prior/Transport.md), and F commutes with these factors.

The new ratio is F⁻²Q_g, an involution. Repeating the tests above, it commutes with all totals, W,V, all G and active b,c tags. The remaining a tags follow by site products. Restrict to fix its sign. This gives the first homogeneous hole. In the graph joining the two holes at each leaf, the four edges form a cycle. Starting anywhere, its two neighbors and then the opposite hole are treated by [Proof §3](Proof.md). The common compatibility and rank proof in §4 now applies.

## The Interior Mask Theorem

It remains possible that **all four leaves offer both private singleton masks**. The two centers are 01 and 23. At either center an ab tag commutes with every neighboring total. Indeed it commutes with C* since W,V both fix it. Only the three adjacent c factors can affect it. Their product acts like the product of the three neighboring totals because the non-c tags all meet ab, and the three sites are mutually nonadjacent. Three copies of the common flip effect one flip, so that flip fixes ab. It follows that ab commutes with every neighboring c aggregate too. Individual split high tags meet ab directly.

Consequently there is a disjoint pair of available center masks **excluding ab**. Otherwise every cross pair of factors at the two centers would commute, contradicting the negative exchange of their totals. Put the totals on such a pair. At each leaf choose an available singleton a or b avoiding its parent's mask. Use the same choice on the two leaves of each parent. These choices are possible since ab was excluded.

The active labels have rank five with only the relation that the four leaves sum to zero, the star at core vertex 4. To see uniqueness, the edge-label kernel consists of cuts by [the pentagram calculation](base.py), and the hole subgraph connects vertices 0,1,2,3. To prescribe W, assign zero on a and c and the pairing with the c sum on b. At each pair of siblings the requested bits coincide since the leaves have the same active neighbor. Thus the sole relation is respected. Extend this functional to the symplectic core and realize it by W. This gives a direct three-qubit solution. The ten ordered disjoint center choices were also checked separately in the certificate.

The theorem does not imply replacement for arbitrary numbers of unmarked sites. For example larger hole sets can leave disconnected active pairs without internal parents, outside this transport argument.
