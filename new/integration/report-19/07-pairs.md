# 07 · Even one proposed frame costs quadratically many comparisons

**Theorem 19.7.** Let $m=\lfloor r/2\rfloor\ge2$, $k=\binom m2$ and $h=1+\lfloor k/2\rfloor$. In the full frame experiment every exact terminal verifier of a given frame, even adaptive, has worst-case length at least
$$
                        2T+h.
$$
It follows with §02 that the optimal order for **verification alone** is $\Theta(r^2+T)$. There is no logarithm of the number of possible *decisions* in the proof. With the paired family of $2^k$ frames below, the clean verification minimum is **exactly $h$**, even with fixed questions, for every rank and every proposed member. The full-orbit constant need not agree. At rank six the two clean fixed minima are two and three.

Verification here starts from a public proposal with no informative earlier answers. Verification after a particular acquisition transcript could be cheaper. The noise budget is a hard bound on substitutions anywhere on the resulting path. A test must answer correctly on every such path. A verifier that can always decline has no such lower bound.

## A family of frames on which one answer has degree at most two

Use the proposal as orthonormal chart. Pair the first $2m$ axes into $(e_i,e'_i)$ and set $u_i=e_i+e'_i$. Let $U$ have these $u_i$ as columns. For a symmetric zero-diagonal binary $m$ by $m$ matrix $A$, set
$$
                     H_A=I+UAU^t .
$$
Since $U^t U=0$, the $H_A$ are orthogonal and $H_AH_B=H_{A+B}$. Their column sets are distinct frames. A nonzero $A$ changes at least one column into a vector of weight at least three, so the only permutation among these transformations is the identity. Translation by the proposed member reduces every test within this family to testing $A=0$.

Assign a bit $a_{ij}$ to every edge of the complete graph on the $m$ pairs. This is exactly $A$. Write $\Delta_A$ for the difference of the scalar response from the chart response. It is an alternating trilinear form in the arguments. On a basis of unprimed axes and pair sums the only potentially nonzero entries, up to symmetry, are
$$
 \Delta_A(u_i,e_i,e_j)=a_{ij},\qquad
 \Delta_A(e_i,e_j,e_l)=ab+ac+bc,\qquad
 (a,b,c)=(a_{ij},a_{jl},a_{li})
$$
for distinct edge endpoints or distinct triple indices as appropriate. Indeed $H_Au_i=u_i$. In a pair not addressed by any unprimed argument the two contributions coincide and cancel. In a pair addressed once, summing over its two positions deletes the common cubic term and leaves just the product of the two other components. With one pair sum argument this selects the corresponding linear term. Two different pair sums have disjoint supports. The unused odd axis contributes no defect.

Consequently **every** scalar defect has degree at most two in the $k$ free bits, and its difference on adding the all-ones edge vector $J$ is constant. For a triangle the three pairwise products change in total by one. This second property accounts for one extra compulsory query at even $k$.

## Exact lower bound, including feedback

Follow the correct zero matrix through a clean adaptive tree. Along this branch all questions are fixed. At least one defect $f_1$ must distinguish $J$. After reordering the constraints and adding $f_1$ to any other defect that distinguishes $J$, the others are invariant under adding $J$. Row operations here just describe the common zero set. They cost no new observations. Choose linear coordinates $(x,t)$ with $t$ in direction $J$. Then $f_1=t+g(x)$ and the remaining $q-1$ tests are quadratics or lower on $k-1$ variables.

For their common zero set take the binary indicator $\prod_{i=2}^q(1+f_i)$. It equals one at zero. A polynomial of degree below the number of variables sums to zero modulo two over their entire binary cube, since every monomial misses a variable. A unique zero of the system therefore requires
$$
                  2(q-1)\ge k-1,\qquad q\ge h.
$$
This argument does not rely on any restriction on the available triples. In fact if the defect against $J$ has already appeared, at least $2^{\max(0,k-1-2(q-1))}$ matrices survive. For this stronger statement use that a nonzero multilinear polynomial of degree at most $s$ on $n$ bits has weight at least $2^{n-s}$. Splitting at an active variable gives at least the weight of its nonzero derivative on the other $n-1$ bits. Induct down to a constant.

For the noisy extension the first $h-1$ clean questions admit a second frame. Otherwise they would have certified the zero matrix already. Keep this one rival fixed. On each further disagreement answer alternately for the proposal and the rival. Through $2T$ more questions at most $T$ substitutions were spent in either case. A correct decision still needs another call. Every shorter clean prefix has the same ambiguity, so the stipulated clean prefix must exist. More generally the same proof adds $2T$ to the least clean certificate length in any two-sided exact verification problem of this form. On the proposal itself a tape-aware adversary can choose the rival after seeing the clean prefix for each tape, so the bound also applies to zero-error always-deciding randomization in this model.

## An attaining scalar list within the paired family

First test edge 01 by the linear entry above. On a triangle $i,j,l$ use the **one** actual triple
$$
                       (e_i+u_j,\ e_j+u_l,\ e_l+u_i).
$$
Its defect is $a+b+c+ab+bc+ca$. It vanishes precisely when the three bits coincide. Thus if one edge has already been forced zero, a clean agreement forces both others to zero. This gives a constructive certificate once one can cover all edges with triangles sharing at least one earlier edge.

Start with 01. For $m=2,3,4,5$ append respectively the following lists.

| Vertices | Triangles |
|---:|---|
| 2 | empty |
| 3 | 012 |
| 4 | 012 013 023 |
| 5 | 012 013 014 023 234 |

To add four vertices to an already covered graph, reserve two old vertices when the old number is even and three when it is odd. Pair off the other old vertices. For each such pair and each new vertex test their triangle to fill both crossing edges. On the reserved vertices followed by the four new vertices, in local numbering, finish as follows.

| Reserved | Triangles |
|---:|---|
| 2 | 012 013 014 025 135 245 234 |
| 3 | 013 014 015 026 136 246 234 235 456 |

Reading left to right, each added triangle has one known edge and two new ones. These cover all remaining edges. From $m$ old vertices the increase is $(4m+6)/2$ calls, exactly the change in $h$. This proves the construction for every size. For a clean positive decision each edge must be zero. A negative decision is witnessed by a single disagreement.

This exact construction concerns the paired promise. On the full orbit it supplies a converse because the paired family is included, while the deterministic upper bound uses the different argument in §02. A single query can test three bits for equality here because the family embeds those quadratic polynomials into the trilinear response.

[Exact checker](pairs.py) · [Integer data](certificates/pairs.json) · [Plate](figures/07-pairs.png). The replay enumerates all paired matrices through $m=5$, checks degrees by the binary subset transform and checks the common translation derivative on a basis of triples. It independently excludes shorter lists through $m=4$ by exhausting scalar columns modulo the characteristic vector and discarding columns contained in another. Only inclusion-maximal columns are needed for clean coverage. At rank eight this checks 10,116,344 three-column subsets. The constructive schedules are replayed through $m=32$. General ranks follow from the proof.
