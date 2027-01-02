# 95 · The sign in the ten collisions is one comparison with the preceding encounter

[Source 94](REPORT-94.md) · [All 40 occurrences](holonomy/pentagons.json) · [Proof search](holonomy/pentagon.py) · [Lean](holonomy/Pentagon.lean) · [Native E](holonomy/PentagonE.obl) · [Native U](holonomy/PentagonU.obl)

**The sign can be generated without reading a signed operand.** At each of the ten ambiguous unsigned service classes in 94 the unique dependency is an induced five-cycle. Orient it as below. Its product is negative precisely when the actor of the previous hit compares positively with the marker. Both possible signs occur in each class. There is no free sign seed on this route.

**The same sign cannot be reconstructed after deleting both the signed lift and the preceding distinction.** This remains true if all nine current grades are given and if unlimited comparison-only experiments are allowed. A turn can compute a distinction which its output profile alone then forgets.

## 1 · Which sign is intrinsic?

Let charged positions have grades $v_i$ spanning a nondegenerate binary comparison space V and actual real word lifts $g_i$. Write $H_{ij}=B(v_i,v_j)$ and assume $g_i^2=-1$ and $g_i g_j=(-1)^{H_{ij}}g_j g_i$. This is the real charged fragment of `word` and `enact`. At a hit by a on b use the signed update $g_b\gets g_b g_a$, as in 84–94. Right multiplication and retention of its result are explicit interface choices. F18 by itself only specifies the profile.

Put $D=\ker H$. Nondegeneracy on the span identifies D with the dependencies of the grades. In any specified order define

$$(-1)^{s(d)}=\prod_{i:\ d_i=1}g_i,\qquad d\in D.$$

A permutation of the order adds the parity of the positive inverted pairs in the support. This correction is computed from H. Changing the lifts by signs h adds $h\cdot d$. Changing signs by a linear character of the whole grade space does nothing. The product is a **relative** sign. With no numbering, an order or an entire tie class must be transported. A sign bit in an arbitrary ordering is not an invariant of an unordered set.

**Exact carrier theorem.** At fixed ordered grades of rank r on n nonzero positions, the relative sign data form an affine space over $D^*$ of dimension $n-r$. Values on a basis of D suffice and all possibilities occur under unrestricted repeated hot contacts. To see sufficiency, multiply two ordered products and sort them back by the commutation law, charging one more minus per repeated letter. All correction terms depend only on H and the masks. The difference between any two assignments is therefore linear. Surjectivity follows by extending any linear functional on D to the full mask space. Equivalently the invisible sign changes form $D^\perp$, exactly the linear characters on the grade columns. Finally, every nonzero column has a hot neighbor. Two successive forward hits by that neighbor negate only the chosen word and restore all grades. This realizes every sign pattern if those calls are permitted. Exact recovery of all ordered relation signs then costs precisely $n-r$ bits beyond the ordered comparison data. Narrower observations, reachability or automatic identifications by symmetries may lower the price. This is binary linear algebra, with the operational qualification supplied by the turn test.

**Local transport.** For the current one-dimensional D write d for its generator. A hit updates $d'=d+d_b e_a$. Let J be the open interval between a and b in the calculation order, and let $u=1$ for inverse, 0 for forward. The new relative sign is

$$s'=s+d_b\left([a<b]+\sum_{i\in J}H_{ai}d_i+d'_a+u\right)\pmod 2.$$

If b is absent nothing changes. Otherwise insert the extra a after b. Move it to its own position, crossing the intervening selected factors and crossing b exactly when a precedes b. Cancel the duplicate if present in the new mask, paying its square. Inverse pays one further minus. This proves the formula, including its direction convention. Relabeling adds the inversion correction above. [Controls](holonomy/pentagon.txt) verify 11,308 possible directed updates including inverse variants on both runs, with all 256 root sign assignments at once. The ordered seven-circuit at launch has sign one because the closing operand is the actual ordered product of the preceding six and squares to −1. This uses the product's formation, not a free choice of cap lift.

**Descent test.** On any reversible family of views with named contacts and consistent frame transport, label an edge by the computed sign increment. The initialized sign is a function of just the current unsigned view iff every closed walk has zero total increment and the chosen initial signs agree after transport wherever initial components meet. Necessity is telescoping. For sufficiency integrate from one initial point along any path. Two choices differ by a closed walk. For forward-only access use equality on all pairs of paths ending at the same view. In an anonymous model include every permitted relabeling as a transport. For a particular decision one only needs agreement of that output on each fibre, as in F15–17.

## 2 · The pentagon calculation

Preserve the [94](REPORT-94.md) preparation and route exactly. For the proof use path order $F_i=C_{i+1}$ for $0\le i<6$, marker M in slot 6, X and Y in 7 and 8. In the diagram labels these are proof coordinates inferred at working cuts by 94's unsigned test. The two readers are $F_3,M$. Use the formal site symbols of [93](REPORT-93.md), squaring to +1 and anticommuting. Let E be a commuting exterior involution. One can take

$$F_i=\gamma_i\gamma_{i+1},\quad C_0=\gamma_0\gamma_6,\quad X_{\rm in}=E\gamma_3\gamma_6.$$

The six independent path factors and X fix this choice of symbols, absorbing arbitrary lift choices into the symbols and E. The cap identity fixes $C_0$. No physical gamma or E ports are introduced. The first hit changes $C_0$ to $-E\gamma_0\gamma_3$. The four subsequent marker hits 0,3,1,2 move right and give $M=-E\gamma_3\gamma_4$. In particular the sign relative to X was generated by the hit itself.

On the unexpanded X orbit every ordinary right step has positive coefficient, including the long missing right step. In its six-step expansion all six motions go left and each contributes −1. The old Y and the expanded Y never enter the X dependency. In the split classes there are only two possibilities for the projected X pair. Write $X=(-1)^zE\gamma_l\gamma_r$ with $l<r$. The row h uses the low six path replies and the comparison against M as its high bit.

| h | (l,r) | Oriented product | Position inside expanded X move if z=1 | Previous actor there |
|---:|---|---|---|---|
| 38 | (2,6) | $X F_2 M F_4 F_5$ | after 1 hit | $F_2$ |
| 89 | (0,4) | $X F_0 F_1 F_2 M$ | after 5 hits | $F_4$ |

In either row the last four factors telescope to $-E\gamma_l\gamma_r$. The product is exactly $(-1)^z$. Nonneighbors on this pentagon are silent. Reverse the traversal and the five crossed edges change the sign. This is an explicitly oriented comparison with the route, not an absolute choice between the two cyclic directions. The canonical signed key of 94 can be recovered by the inversion correction and need not numerically equal z.

At a split occurrence with z=0 the entering actor belongs to $\{F_0,F_1,F_3,F_5\}$, directly by the original two orders and the two replacement words. At z=1 it is 2 or 4 as above. The marker compares positively with exactly 2 and 4 among the six path actors. Thus, at every split,

$$\boxed{\quad z=B(M,a_{\rm in})=B(F_3,a_{\rm in})\quad}.$$

Equivalently it tells whether the previous write **changed the destination's answer to the marker**, by F8 and F18. On the E and U histories these two arms alone work as a single fixed raw contact test even allowing an arbitrary decoder using the whole current table. The [native programs](holonomy/readout.py) compare each of the nine possible arms, prove the two equalities, reject all seven other panels, test a changed lift and reverse the contraction. The finite test concerns 20 split positions per bank. It does not assume the identity at arbitrary off-route contacts.

If only signed multiplication is available, three successive positive contractions of four consecutive factors leave a duplicate of the fifth grade. Equal signed lifts there mean a negative product, opposite lifts mean positive. Three hot contractions are minimal for reducing this five-term unique dependency to a two-term comparison, since one elementary write changes support size by at most one. Any proper subset alone is independent, so an uncalibrated signed read on that subset is invariant under some change of grade character that hides the missing information. This bound is for a standalone read on arbitrary lifts. The preceding actual incidence supplies a different, cheaper experiment.

## 3 · Eliminate all signed inputs to the controller

Grant the current unsigned graph and the **unordered pair of positions at the last actual meeting**, carried to the new cut. At launch the previous pair means the surviving last factor of the six-factor cap construction and the installed result of that actual product. Remembering that incidence is an explicit condition. It would be incorrect to identify the old intermediate with its child by algebra alone. Each working meeting then replaces the old pair with the two incident positions. The control table reads no signed value, role name, clock or program index.

For every relabeling taking a graph to the canonical graph, transport the pair as an unordered subset, and the desired call as an ordered pair. Test single-valuedness over both bank histories including launch and re-entry. [Executable test](holonomy/pentagon.py) obtains

| Data with the unsigned graph | Input classes | Ambiguous action classes |
|---|---:|---:|
| Nothing further | 88 | 13 |
| Previous source only | 101 | 1 |
| Previous target only | 95 | 8 |
| Previous unordered meeting | 103 | 0 |

Here the two unary conventions retain respectively the last factor or the cap at entry. The same rule, with a fresh renumbering on every call, replays the entire five-write opening and two signed 88-call laps on each bank. The expected sequence is consulted only in compilation and after the feedback run. The restricted experiment makes the otherwise ambiguous working bit exact. It does not prove that retaining a pair is the only repair or that the pair is delivered. A naive unordered pair index among nine costs six bits. On the working states alone one incoming comparison suffices, and zero additional binary distinctions fails. The opener has actual automorphisms, so a scalar invariant which is constant under a resident exchange cannot point to an end there.

## 4 · Minimal obstruction and exact scope

Take charged quaternion words a,b with $ab=-ba$, and the actual third occupant $c=ab$. The comparison table is a hot triangle. Apply a to c twice, once with both commands forward, and once with the second command the exact inverse. Both grade traces, all comparison outcomes, the number of contacts, the incident pairs and the final grade tables agree. The resulting third words are −c and c. The oriented closing signs are opposite. One forward-forward experiment versus inaction already suffices if duration is hidden. Repeated grades during the intermediate cut are allowed. Rank two is the least positive alternating rank. Three nonzero positions are the least supporting both that rank and a nonzero dependency. This minimality concerns an ordered dependency, with no claim that an anonymous triangle defines an orientation.

Every additional experiment built only from profile comparisons and the same grade operations follows the same projected path by induction, even adaptively. A hidden sign cannot be read by an unsigned continuation of those inputs. The exact E instances 22/24 and 21/61 in 94 witness the failure without permitting alternative inverse commands on the work route. The incoming test works because the allowed histories correlate a prior change with the sign. An independent hidden sign defect does not change that prior comparison.

The open issue is whether repeated service must retain **anything about the incoming event outside the nine current positions**. [96](REPORT-96.md) pays for that removal using real hits on the marker itself.
