# Two routes, one exchange

[Grand synthesis](README.md) · [Original turns](Ledger.html) · [Cross.lean](Cross.lean) · [Tags.lean](Tags.lean) · [Arithmetic certificate](certificate.py)

Throughout, exact recovery means a decoder on the readings that actually occur. We apply [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7) directly. For worlds w and w′, if read(w) = read(w′), the targets must agree. That condition is also sufficient. Changing the reading, the admissible worlds or the target changes the problem.

## The Two-Neighbor Theorem

**For any exchange x in any nondegenerate legal commutation graph, two suitable initially commuting partners tell us exactly whether two routes send x to the same exchange. One initially adjacent partner cannot guarantee the answer.**

The graph G has a vertex for every primitive exchange at a distinct pair of ports. Adjacency means distinct and commuting. Write C(a,b) for equality or adjacency, so that equal outputs count as commuting. A route V is a graph automorphism. In the upper bound the other route U can even be an arbitrary function on vertices. For sharpness we restrict both to graph automorphisms.

Select any distinct neighbors p,q of x with x their only common neighbor. This selection rule uses just G. Such pairs exist for every x. The proof of existence uses a hidden presentation only to produce witnesses. Take a vertex y touching x, obtained with a third port. Apply [Second.fork_at](../second_involution/Narrow.lean#L7) to y,x. Its last three properties give the required two neighbors and uniqueness. This says neither that the pair is canonical nor that a finite search can certify uniqueness in an infinite input.

Two neighbors of x cannot be adjacent, by the port graph's [triangle exclusion](../fixed_bound/CoreGap.lean#L22). Thus even the intersection of their **closed** neighborhoods is exactly {x}. Applying V preserves that fact. It follows that

    C(Ux,Vp) and C(Ux,Vq)    iff    Ux = Vx.

This uses no assumption that U or V lifts to a relabeling of hidden ports. It takes the AND of two ordinary commutation answers. If the routes differ, at least one pair really fails to commute, even allowing coincidence as a success. Equivalently, preserving every initially positive cross-comparison forces U and V to agree everywhere. The universal quantification here tests the entire graph. It does not say that a machine makes all the tests.

**Minimum directly by Obelisk.recovery_iff_constant_on_fibres.** Worlds are pairs of automorphisms. The target is the bit [Ux = Vx]. For any single chosen initial edge x,p, compare the identity pair to a trial with V the identity and U sending x to another neighbor of p. Another neighbor exists by applying the existence result at p. Such U exists by [graph transitivity](../universal_graph/OneCell.lean). The one-bit reading is true in both worlds, while the target changes. A constant supplement cannot repair this fibre. For the p,q selected above the second answer does repair it, as the AND formula proves. The bound concerns this class of cross-commutation queries. An equality oracle directly comparing Ux with Vx would be a different instrument.

Lean checks the general result, the collision for one initially positive edge and sufficiency of the two-bit record. [Statements](Cross.lean) · [Axiom report](cross.log)

## The Flat Archive Witness Theorem

**In the seven-port archive from BACKREACTION, the four changing finite roles necessarily lose one particular commutation on every increasing positive-label step, even though the transport squares are identities.** The same two initial exchanges can be used for all seven routes at that step.

First, one partner suffices given an explicit additional promise. Suppose Ux and Vx are equal or share a port in one legal presentation. For any p adjacent to x, Vx belongs to the closed neighborhood of Vp. That neighborhood contains exactly one exchange through each port, by [Blind.unique_hit](../universal_graph/Balance.lean#L11). Hence C(Ux,Vp) holds exactly when Ux=Vx. Lean checks this implication in [Cross.shared_pole](Cross.lean). The general two-neighbor result makes no such promise.

Now use the [actual seven-role wiring](../../exchange-visibility/archive-geometry/Results.md) in its own reconstructed chart. At a given step let a be the decoded root and a′=a+δ its successor. The archive already has ∞,a,a+1, and the reflected port a−1. Choose the two initially commuting exchanges

    X(z) = 2a−z                  P(z) = a + 1/(z−a).

X is the exchange at ∞ and a. P is exactly the existing pole spoke T₀ at a−1 and a+1. Let Vᵢ translate by vᵢ and let F translate by δ. Transport X by Vᵢ and P by F, by conjugation in each case. Write the results X′ᵢ and P′. The latter is the next pole spoke. The two orders already disagree when evaluated at the archive’s own pole, by the exact amount

    X′ᵢ(P′(∞)) − P′(X′ᵢ(∞)) = 2(vᵢ−δ).

Indeed P′ takes ∞ to a′, while X′ᵢ fixes ∞ and reflects about a+vᵢ. When the shifts agree the conjugations are identical and commutation is preserved. The bit saying whether the orders agree is independent of the coordinate scale. The numerical difference uses the supplied chart. The common pole is a property of these translations, not an assumption of the general test.

Roles 0,1,2 use the root shift. For i=3,4,5,6 the difference vᵢ−δ equals the change in the normalized position

    wᵢ(n) = [2(i−1)/i] [1 − (i−2)/((n+i)(n+3))].

It is strictly positive on each increase of the positive label n. Every such transition therefore has four lost commutations. In the original transport graph the maps factor through the moving local frames. They still give identity on every closed walk. The new test compares maps from different routes. It is an extra question about the existing maps, not a claim that the controller executes that question.

[Exact calculation](comparison.py) · [Results](comparison.log) · [History data](series/history.json) · [Step-of-two data](series/track.json)

| Saved series | Transitions | Identity squares | Lost commutations | First role-3 difference |
|---|---|---|---|---|
| Archive with recorded faults | 21 | 147 of 147 | 84 | 4/27 |
| Increasing by two | 21 | 147 of 147 | 84 | 768/5929 |

These are new matrix calculations over exact rationals from the decoded shape rows. Each square was checked as a projective map up to scalar, not just on a single probe. Each transported pair was tested in both orders as maps as well as on the pole. The input hashes are in the results. The tests use the decoded controls rather than damaged raw values. We did not rerun the native decoder.

## The Four-Comparison Corollary

**On the full rational projective graph, four such cross-comparisons suffice to test equality of two whole graph automorphisms.** This is a sufficient bound. Its optimality is unproved.

The rational [anonymous reconstruction](../port_graph/README.md) recovers port incidence and the guarded operation. A graph automorphism therefore lifts to a port bijection preserving that operation. On the rational line the port map is projective. To see this, compose with a rational projectivity taking the images of ∞,0,1 back to ∞,0,1. Projectivities preserve the harmonic operation. In this normalization S(∞,a,z)=2a−z. Its compositions and midpoint construction give negation and addition. Explicitly the midpoint of distinct finite a,b is S(a,b,∞), and reflecting zero about the midpoint gives a+b. For equal inputs reflect zero about a. An additive bijection of the rationals fixing one fixes every rational by clearing denominators. The normalized map is the identity. Conversely every projectivity acts on the graph.

Choose two distinct vertices x,y that touch according to the rational graph decoder. Apply the two tests at each. If all pass, the relative automorphism fixes both unordered anchor pairs. Their shared endpoint is fixed individually and so are the other two. A projectivity fixing three different points is identity. This is a written deduction. It depends on the full rational graph and the number counts only final cross-comparisons once the graph witnesses are identified.

## The Visible Discrepancy Theorem

**In a transport square on exchange vertices, the least combined number of failed cross-comparisons and failed returns, counting affected positions, equals the distance of the records up to the allowed common transport and assignment.**

First specify an alignment of equally long records xᵢ,yᵢ of vertices. Take a root transport F that is a graph automorphism, an outer transport Vᵢ for each position, and bijections Aᵢ,Bᵢ with Aᵢ(o)=xᵢ and Bᵢ(Fo)=yᵢ. They can all be graph automorphisms by transitivity. The return is Lᵢ = F⁻¹ Bᵢ⁻¹ Vᵢ Aᵢ. Define two counts.

- M counts positions where either of the two tests at xᵢ fails, with U=Vᵢ and V=F. The first theorem makes this exactly the count of Vᵢ(xᵢ) ≠ F(xᵢ).
- H counts positions with Lᵢ(o) ≠ o, equivalently Vᵢ(xᵢ) ≠ yᵢ.

If F(xᵢ) ≠ yᵢ, at least one of these failures occurs. For fixed F and assignment write d for that mismatch count. Then M+H ≥ d. Setting all Vᵢ=F attains (0,d). Taking Vᵢ=Bᵢ F Aᵢ⁻¹ attains (d,0) with every return identity on every probe. Choosing between the two at each mismatch attains every split (j,d−j). Hence the minimum of max(M,H) is ⌈d/2⌉. Minimizing the sum also over F and allowed assignments gives precisely the smallest aligned distance. This sharpness allows independently chosen outer transports. A fixed physical wiring might offer fewer choices.

For indexed records protected against e substitutions, the [Protected Squares proof](../../exchange-visibility/archive-geometry/Protected.lean) applies with the reading invariant under F. For unordered records also require invariance under the allowed permutations. By Obelisk.recovery_iff_constant_on_fibres, d ≥ 2e+1 on different clean labels. Otherwise split the at most 2e mismatches into two sets of size at most e and splice a common damaged record. Undo the alignment on the first side. The two trials now have identical readings and different labels. With u and v actual substitutions on the two sides, the triangle inequality gives M+H ≥ 2e+1−u−v.

This is a new written composition of the earlier square bound with the Lean comparison theorem. B55 used **ports** as symbols. The two-test formula as stated uses **exchange vertices**. For port symbols with transport induced by port automorphisms, a moved port is detectable by testing the images of two incident exchange vertices with that single common port. This gives a four-query upper bound for exposing a moved port but may also report movement of the companion ports. The equality of counts above is claimed for exchange symbols. Transporting an arbitrary storage value need not supply a graph channel.

## The Four-Point Theorem

**The rational archive can protect infinitely many histories using exactly 2e+4 unnamed distinct ports against e port replacements.** This is a statement about exact recovery, allowing unbounded precision and unbounded reading effort.

The observed record is the full rational commutation graph with one finite **unordered subset of vertices** marked. The marks are all primitive exchanges between distinct ports in the received support. Nothing marks an individual slot, preferred port, unit or frame. Taking the union of endpoints after anonymous reconstruction recovers the support when at least two ports remain. A replacement that duplicates a port can shrink that support. In the construction at least four remain. Erasing which vertices belong to the record as well would leave only the same ambient graph for every label.

Let A,B be clean n-element sets. Their reading after e replacements can coincide exactly when a rational projectivity makes at least n−2e points coincide, for n−e ≥ 2. In one direction a received set of at most n points contains at least n−e surviving members of each aligned source. In the other direction match the common points and arbitrarily pair the rest. Splice the mismatches as in the preceding fibre argument. For tiny records the same construction still proves the lower bound even if the marks are empty. Thus by Obelisk.recovery_iff_constant_on_fibres the label is recoverable precisely when those intersections are excluded for different labels. The input is an isomorphism class of marked graphs. Under rational reconstruction that is exactly projective equivalence of the supports.

Any two triples of distinct rational points can be matched by one projectivity. Hence n ≤ 2e+3 is impossible for two distinct messages on distinct-point sets. At n=2e+4, we need only arrange that no four-element subset of one clean record can be carried onto a four-element subset of another.

Here is an explicit infinite construction for every e. Use the indexed recipe from [B55](../../exchange-visibility/archive-geometry/Results.md) temporarily, with Pᵢ(h)=i(h+i), 0 ≤ i < n and integer h ≥ 0. Its roles will be erased. For four indices i < j < k < l, put a,b,c,d equal to their coordinates and define

    T = (b−a)(d−c) / ((c−b)(d−a)),     shape = min(T,1/T).

The ordered cross-ratio used here is 1+T. Permuting the four inputs gives just two possible values above one, 1+T and 1+1/T, by expanding the six possible cross-ratios. Their minimum minus one is the complete unordered invariant. One can normalize a triple to ∞,0,1 to verify sufficiency. The formula uses finite sorted coordinates for the proof. A point at infinity can be moved away first. No ordering or chosen chart has to be transmitted.

For fixed indices 1+T is strictly increasing in h, as the factorization in the next section shows. Each previously used quartet excludes at most two values of h per new index quartet. Greedily take the least larger integer with no shape already used. Only finitely many values are excluded at each stage. This constructs unboundedly many labels. A decoder can enumerate the agreed codebook and try all alignments of three surviving points, stopping on a match of at least n−e points. The promise supplies termination on legal inputs after port reconstruction. This is no finite-query claim about reconstructing an infinite graph.

The general subcode is only needed for arbitrary e. For e=1 there is a much simpler exact solution.

## The Six-Tag Theorem

**For the original six-role rational family after erasing roles, the minimum protected tag chosen from the clean history has six values. Reencoding by h = 5m needs no tag.**

In this experiment a trial consists of h and a support obtained by at most one arbitrary port substitution. The reading is the isomorphism class of the marked graph from the preceding section. The target is h. The following collision is directly against Obelisk.recovery_iff_constant_on_fibres.

    h = 0    0, 1, 4, 9, 16, 25     change 25 to −80
    h = 1    0, 2, 6, 12, 20, 30    change 30 to 162/17

The projectivity f(x)=18x/(8+x) takes the first damaged set to the second. For example f(16)=12, f(9)=162/17 and f(−80)=20. The clean roles did not agree at the same indices. This leaves the indexed B55 theorem intact.

**Classifying all such collisions.** Join different h and g when their sets admit a common damaged reading. By the Four-Point Theorem this is equality of some quartet shape. For 0 ≤ i < j < k < l ≤ 5, substitution gives

    A = (j−i)(l−k) / ((k−j)(l−i))
    s = i+j+k+l      u = (i+l−j−k)²      m = (k−i)(l−j)
    T(h) = A [1 − 4m / ((2h+s)²−u)].

Indeed Pⱼ−Pᵢ=(j−i)(h+j+i). The difference between the denominator factors (h+k+j)(h+l+i) and numerator factors (h+j+i)(h+l+k) is m. This proves monotonicity for all index sizes. For six positions all limits A are below one, so shape = T itself.

| A | possible s | u | m |
|---|---|---|---|
| 1/15 | 10 | 0 | 16 |
| 1/8 | 8, 12 | 0 | 9 |
| 1/5 | 9, 11 | 1 | 12 |
| 1/3 | 6, 10, 14 | 0 | 4 |
| 1/2 | 7, 9, 11, 13 | 1 | 6 |
| 3/5 | 8, 12 | 4 | 8 |
| 4/5 | 10 | 0 | 9 |

Within a row equality holds exactly when 2h+s = 2g+s′. The possible positive differences of history numbers are 1,2,3,4. Each occurs from every starting history. Between rows take the larger limit first. Iterate h only while its value v is strictly below the smaller limit A′. After that, monotonicity prohibits equality forever. A match requires

    (2g+s′)² = u′ + 4m′/(1−v/A′).

The right side must be an integer square whose nonnegative root is at least s′ and has its parity. These are sufficient too. The [finite certificate](certificate.py) performs all 33 inversions left by that cutoff. After discarding loops and the already covered differences, exactly four additional edges remain.

    {0,9}   {0,11}   {1,9}   {1,11}

A simple check on the exceptions is the shared shape 3/25 at index quartets 0245, 0135, 1245, 0134 for histories 0,1,9,11 respectively. [Exact output](certificate.log)

**Minimum directly by Obelisk.recovery_iff_constant_on_fibres.** Augment the damaged reading by a protected value tag(h) chosen before damage. The target h is constant on the new fibres exactly when tag separates every edge of this conflict graph. This is graph coloring. Every five consecutive histories form a clique. With at most five colors, sliding a window by one forces tag(h)=tag(h+5). That puts 1 and 11 together, contradicting their edge. Six suffice by taking h modulo 5 except at h=1, which gets the sixth value. The tag costs three fixed binary digits. The theorem does not count an adaptive response chosen after seeing the damaged observation or a tag exposed to the same damage.

[Tags.lean](Tags.lean) checks the fibre equivalence, lower bound, attaining code and no-tag recoding **given** the conflict classification. The projective reduction and the 33-case certificate are written mathematics and exact Python arithmetic. The separate enumeration through history 300 is a regression check, not the justification for extrapolation.

**No-tag construction.** Encode message m by the six old ports for h=5m. No pair of different multiples of five is joined. The reading alone now has constant message on each fibre. Selecting one in five has optimal asymptotic density among subsets of the original codebook because of the five-cliques. This changes the stored points. It does not restore the old code for free.

**A sharp surviving difference.** Align h=5 to h=0 by g(x)=16x/(126−5x), matching 0,1,4. In the first record replace 25 by g(24). In the aligned second replace g(50) by 9. The records now agree at five points, differing by 16 versus −32/3. No projectivity can make all six agree. The exact five-point decoder in the certificate independently identifies each label among the illustrated candidates.

## The Marked Exchange Theorem

**If the damaged items themselves are marked exchange vertices, the minimum for infinitely many messages is 2e+2 marks.** Each mark is a whole unordered exchange. Losing one port of a point archive can disturb many marks, so this is a different error model.

Let k distinct marked vertices be stored in the full rational graph. A substitution replaces one vertex. A common graph automorphism can align at least one vertex whenever k is positive. Hence k ≤ 2e+1 fails by the same hybrid collision directly against Obelisk.recovery_iff_constant_on_fibres. For k=2e+2 choose a matching of k disjoint pairs of ports drawn from a 2k-point family with no four-point shape shared across messages, supplied by the greedy construction. Two aligned marks would align four endpoints, which is impossible. Thus different messages stay at distance at least 2e+1, enough by the same fibre theorem.

The sharp tradeoff for exactly k marks and **at most n distinct endpoints** follows as well. Assume n ≥ 4 and k ≤ n(n−1)/2. For e ≥ 0, an infinite archive exists in precisely these cases.

| Mark budget | Endpoint condition | Reason |
|---|---|---|
| k ≤ 2e+1 | Impossible | One mark can always be aligned |
| k = 2e+2 | n ≥ 2k | Every pair of marks must use four endpoints in the repeated pattern |
| k = 2e+3 | k ≤ ⌊n²/4⌋ | Three marks must avoid a triangle |
| k ≥ 2e+4 | No further condition | Four distinct edges already use at least four endpoints |

For necessity, infinitely many labels repeat a common incidence pattern because there are only finitely many patterns. If k−2e marks in that pattern use at most three endpoints, align the corresponding triples. The two records now collide under e errors each. In the triangle-free case the degrees at the ends of any edge sum to at most n. Summing gives Σ deg² ≤ nk, while (2k)² ≤ n Σ deg², giving the bound. A balanced complete bipartite graph reaches it, and removing edges realizes smaller k. For sufficiency use any allowed pattern on a set of n points from the quartet-separated family. Matching k−2e marks would match at least four endpoints. By the fibre theorem this exclusion supplies a decoder on every legal reading. With n < 4 only finitely many projective types exist.

For one error the three smallest possibilities are four marks on eight ports, five on five, or six on four. They are unordered marks on the **ambient** graph. An isolated finite induced graph of a fixed size has only finitely many types and cannot encode this infinite family.

## Scope

The universal two-neighbor calculation requires a graph admitting a legal nondegenerate presentation, an identified input vertex and cross-route comparison access. Its implementation need not know a port or a numerical unit. The archive constructions use the rational projective realization and a marked subset. The protection task is stipulated. No theorem here requires a physical network to keep an archive, use one common transport, perform the identifying tests, or interpret any of the results as a stress tensor or a spacetime curvature.
