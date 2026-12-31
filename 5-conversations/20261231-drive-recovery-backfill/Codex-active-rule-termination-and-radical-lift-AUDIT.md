# Two exact repairs to the latest framework

## A. Silent self-pair obstruction: complete termination theorem for arbitrary static rules

Source: modest-ramanujan-xt1cwm at 557ec431a0871a5d50f2da86607b29d670b6a478, open-questions/FORMULATIONS.md, "The loop theorem from any start"; tools/loop_theorem_any_start_check.py/log. Source claims any profile law, including certain silent pairs, first product reachable profile cycle iff endless. Its graph includes y=x on the rationale that x then has two items. This is not always so.

Counterexample in one symplectic plane (binary encodings): u=1, v=2, w=3=u+v. Start one u and one v. Admitted ordered pairs by profile exactly (u,v) and (w,w). Round 1 produces one w. Round 2 no pair: u,v already fired; w has only one item, so no distinct w,w pair. Process stops. Profile-only graph from the first product sees w->w. It predicts endless incorrectly. This does not invalidate the source's positive-only subcase nor its tested specific law panels; it invalidates the unrestricted wording.

**Complete repaired theorem.** Let finite V, fixed static ordered rule relation L, output T_x(y)= y+B(x,y)x, retained distinct item identities, each eligible ordered pair of distinct items fires once in the first round it is eligible. Initial counts a_x. Write F_xy(n)=n_x n_y for x!=y and n_x(n_x-1) for x=y. Exact cumulative population recurrence is

$$
n_z^{(r+1)}=a_z+\sum_{(x,y)\in L:T_x(y)=z} F_{xy}(n^{(r)}).
$$

Proof: all pairs of items present after round r have fired by the end of r+1, counting each once, so cumulative outcomes equal the sum. No dynamics or spontaneous creations beyond this rule.

Compute the capped recurrence c=min(2,n) coordinatewise by the same formula, taking min(2, result). Saturation commutes with each product, with n(n-1), and nonnegative sums after applying min(2), so the capped recurrence exactly tracks whether each profile has 0, 1 or at least 2 items. It is monotone and reaches a fixed point in at most 2|V| strict updates. Let active rules be those with distinct profiles both present, or same profile with at least two items. Build graph on eventual support with both parent-to-product edges for each active rule.

**Endless iff the active graph contains a directed cycle.** Acyclic means no self rules and no silent edges (a silent output is a parent, giving a self edge). Topological recursion gives exact terminal counts and exact last productive round as in preceding proof. For cyclic case suppose final finite population. Choose a simple cycle and a witnessing rule for each edge. Each edge gives an injection from final items at its tail to final trace items at its head: for distinct profiles fix any partner; for a same-profile rule choose a distinct partner for each item (possible because at least two exist), preserving the distinguished item's coordinate in the ordered pair. All cycle inequalities must be equal. An earliest-born item anywhere on the cycle cannot have been produced by the preceding cycle rule because that requires an earlier cycle item. One edge injection omits it, strict inequality, contradiction. This repairs silent-self cases and covers arbitrary finite starting multiplicities without requiring a uniform start.

Independent checks: 512 possible ordered static rule masks on the three nonzero rank-two profiles x 26 nonempty initial multiplicity choices (0/1/2), 13,312 instances; plus 256 seeded rank-four cases. All 13,568 pass exact count/round or continued growth checks, 3,582 finite and 9,986 infinite. Tests are supplementary, proof above covers arbitrary finite dimension with the specified rule. Not a claim about history-dependent priority, changing carrier, or adversarial scheduling.

## B. A new anchor is precisely a radical-lifting extension, not a consequence of existing comparisons

Source Beal NEW-RESULTS §15b, Grown.lean, algorithm/run_algorithm2.py/out. Before W, on formal independent item generators u,v,t the alternating form has Gram matrix G with zero diagonal and ones off diagonal. It has rank 2 and radical spanned by r=u+v+t. The comparison of t and u+v is identical on the original carrier because their formal difference r lies in its radical. Two distinct possibilities:

1. If t literally equals u+v as a vector in the old carrier, then r=0 and no linear anchor on any extension preserving vector equality can separate them.
2. If t is a distinct independent formal generator with the same old comparison row, r is nonzero but invisible. Extend by a new formal W and choose its pairings with the old vectors via a linear functional ell. This preserves the old Gram block. It separates t from u+v iff ell(r)=1.

For old presymplectic space V and a one-dimensional extension W, let R=rad(B). The new alternating form is

$$
B'((x,a),(y,b))=B(x,y)+a\ell(y)+b\ell(x).
$$

If ell vanishes on R it is represented by some q via B(q,-); replace W by W+q to make the new direction radical, hence rank unchanged. If ell|R is nonzero, choose r in R with ell(r)=1; span(r,W) is a nondegenerate plane. Its orthogonal complement is obtained by adding appropriate multiples of r to old vectors and has rank rank(B), giving rank(B')=rank(B)+2. Thus **exactly two** new nondegenerate directions appear precisely when the anchor detects a radical direction. In particular if R is one-dimensional the extension is nondegenerate. More generally, nondegenerate completion of a fixed alternating form with radical dimension k needs at least k independent new dimensions: pairing with new directions must inject R into their dual. k suffice by adjoining dual basis on R, retaining the existing nondegenerate part.

For the Beal example the anchor row (ell(u),ell(v),ell(t)) has eight possibilities. Exactly four odd parity rows yield rank four and separate the trace. Exhaustively computed under word T_u T_v T_t, starting at u:
| Anchor row | Rank | W readings |
|---|---:|---|
| 000 | 2 | 0000 |
| 001 | 4 | 0110 |
| 010 | 4 | 0011 |
| 011 | 2 | 0101 |
| 100 | 4 | 1001 |
| 101 | 2 | 1111 |
| 110 | 2 | 0101 |
| 111 | 4 | 1100 |

Every odd row gives complement after two steps; no even row does. Source chooses 001, one of four. The *need for distinction* follows if the declared preservation requirement is imposed. **Choice and availability of a new anchor do not follow from the old B and turn alone.** The extension requires retaining formal identities rather than quotienting them away, and admitting a functional that detects the radical. This answers exactly how the fixed-span theorem and the source's growing-frame construction coexist. No assertion of physical realization, canonical extension choice, or recovery of original dialogue.
