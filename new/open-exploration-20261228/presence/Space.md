# One temporary position changes the cost of existence exponentially

[Comparison and production](Origins.md) · [Native test](Spare.obl) · [Two independent construction schedules](Space.py)

How much of an expression must be present initially? There are three different minima even when the complete final comparison table is fixed. One counts readings sufficient to distinguish all items. One counts starting positions needed to construct the table by positive comparisons keeping every product. The third allows one temporary position, cleared between uses. Here the last two costs separate exponentially in the first.

## Sharp separation

For every even r≥4 there is a connected table of rank r on 2^(r−1)+1 distinct items, every one of which participates in a possible production. Write k=2^(r−2). The exact minima are

| Available operation | Minimum |
|---|---:|
| Distinguish the items using binary comparison readings | r |
| Produce all positions, retaining every product | k+1 supplied items |
| Produce all positions with one temporary position | r+1 supplied items |
| Produce all positions with arbitrarily many temporary positions | r+1 supplied items |

For r=8 the same 129-item expression needs eight readings, 65 permanent starting items, or nine starting items with a temporary position. At r=12 those numbers are 12, 1,025 and 13 on 2,049 items.

The supplies are positions from the final table. Production always requires **two currently present, positively comparing parents**. They survive, and the new profile is their XOR. A temporary position starts empty. It can hold one product outside the final table, serve as a parent, then be cleared. No arbitrary new input is allowed. Reversibility of a mathematical turn alone does not grant this storage policy. The result compares two explicit possibilities under [F12](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md).

## The table

Use even subsets of the r+1 points 0,…,r. Compare by parity of intersection. Addition is symmetric difference. The pairing is alternating and nondegenerate, since a vector orthogonal to every pair is constant and the all-ones vector has odd weight. Put

    p = {0,1}
    H = all even subsets containing exactly one of 0 and 1
    X = {p} ∪ H.

A member of H has a nonempty odd tail among the other r−1 points. Each of the k odd tails labels a pair of members exchanged by adding p. Every member compares positively with p. The r star edges {0,i} for i=1,…,r form a basis contained in X. They distinguish all X by perfect pairing, and r−1 bits cannot distinguish 2^(r−1)+1 items. The full comparison table has rank r.

### Permanent production

No two elements of H can sum to a member of H. The only possible positive triples entirely in X are p and the two members of one tail pair. Thus at least one member of every pair must be supplied. If p is absent initially, some pair must have both members supplied to make p. These conditions also suffice.

Every inclusion-minimal supply therefore has size k+1. Either supply p and one of each pair, or supply both of one pair and one from each other pair. There are 2^k + k·2^(k−1) such supplies. Under this origin condition exactly k productive acts occurred, with no individual contact forced, by [the origin theorem](Origins.md).

This also attains the largest possible minimum supply for an odd number of positions connected by productive triples. Start at one position and add intersecting triples until all positions are covered. A triple adding one position needs no further supply. One adding two needs one of them initially. At most (|X|−1)/2 additions are of the latter type. One can supply all the selected positions before starting.

### Why even unlimited temporary space needs more than r inputs

Any supply spans X by linearity, so at least r elements are needed. If exactly r are supplied, they are a basis fᵢ. On their binary coordinates define

    q(x) = Σᵢ xᵢ + Σᵢ<ⱼ B(fᵢ,fⱼ) xᵢ xⱼ.

The identity q(x+y)=q(x)+q(y)+B(x,y) makes value one invariant under every positive production, starting at the basis. This is the [quadratic obstruction](../events/Birth.md) even with arbitrary deletion. Yet X includes three distinct edges {0,i},{0,j},{0,l} with tail indices, and their sum {0,i,j,l}. The three edges are pairwise positive. Giving each value one forces their sum to have value zero. Contradiction.

Thus **no supply irredundant just as a distinguishing record can generate this table**, even with unrestricted temporary storage. Any linearly dependent family of readings contains one determined by the rest. A [D4](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md) irredundant family of these anchors has size at most r. Information sufficient to recognize every position can still be insufficient to produce it.

### A construction using one reusable position

Supply the r star edges and the item {0,2,3,4}. Use p to switch the distinguished point 0 or 1 on any held tail. Thus both versions of every singleton tail and of the tail {2,3,4} are available. These are all odd tails on the first three tail points.

Suppose all odd tails on the processed points are now present. Add a new tail point i. Choose three different old tail points a,b,c. Every target tail involving i has the form {i} ∪ Z with Z an even subset of the old tail points. Build the following three temporary values in succession. Use each on every useful old item before clearing it.

1. Make {i,a} from {0,i} and {0,a}. It exchanges a with i. Hence every Z omitting a is obtained from the old tail Z ∪ {a}.
2. Make {i,b} the same way. This gives every Z omitting b. In particular it supplies the tail {i,a,c}.
3. Compare {0,i,a,c} with {1,c}. Their only common point is c. The temporary result is {0,1,i,a}. For every Z containing a take the old tail Z minus a, with either distinguished point. The intersection with this temporary consists of precisely that distinguished point. Production exchanges the distinguished point, adds i and restores a.

Every comparison used is positive. No second temporary is needed. This completes induction with at most 3(r−4) temporary products. [Spare.obl](Spare.obl) checks a six-dimensional instance of the first extension, including the complementary sets of old inputs enabled by the first and third temporary values. The extra starting profile is represented as a query for the checker and supplied as a position in the construction.

## Using a temporary once versus reusing its value

If each temporary product may be used as a parent only once, the minimum number of temporary products at the optimal supply r+1 is **exactly k−r**. Initially at most r tail labels are present if p is supplied. Each new label requires a temporary. If p is absent and r+1 distinct labels are present, forming p requires first obtaining a second version of some tail. This already takes one temporary use since p itself is missing. With just one temporary, p cannot arise from a temporary and a final item. Adding p to any final item gives another final item or zero, and a zero parent cannot compare positively.

For attainability start as above. From singleton tails i,j one can make the temporary {i,j} to exchange i for j in a previously held triple. Obtain all triples in increasing distance from the initial triple, using one such exchange each. For any larger odd target tail T, split off two points b,c and pick a third point a in T. Take the known tail T minus b,c with distinguished point 0 and the triple a,b,c with distinguished point 1. They meet only at a. Their sum is a temporary containing both distinguished points and T minus a. Compare it with {1,a} to give {0} ∪ T. Use p for the other version. Each new label has used exactly one temporary.

With reuse, t temporary products can give at most (r+1)·2^t different tail labels. During the life of one temporary, addition of its tail is an involution on labels. The only other label action from permanent products is identity. The temporary has neither or both distinguished points, and addition to p cannot create a member of H. Thus one temporary can at most double the set of labels. Consequently

    max(0, r−2−floor(log₂(r+1))) ≤ t ≤ 3(r−4).

So the optimum with reuse is linear in r. The exact optimum between these bounds remains open. The value 12 for r=8 is achieved by the displayed construction, with 56 required for single use.

[Space.py](Space.py) checks the actual products, positivity, lifetimes, supplies and complete outputs for both schedules through r=12. It enumerates all irredundant supplies at r=4. The general bounds are written proofs. The table alone does not assert that either schedule ran.
