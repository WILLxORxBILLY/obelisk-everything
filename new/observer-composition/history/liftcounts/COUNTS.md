# Exterior capacity of a fixed lift

[Exact census](data.json) · [Enumerator](audit.py) · [Finite certificates](certify.py) · [Origin 09](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-09.md) · [Origin 12](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-12.md)

**In rank four, one lift with nine independent tag coordinates realizes all the information any such lift can give at eight calls. At unrestricted horizons, endpoint readings still need nine, while retesting the whole lifted action requires eleven. Neither suffices to recover order.**

## 1 · What the resource counts

Use a nondegenerate alternating binary profile space $V$ of dimension $r\ge4$, with all $m=2^r-1$ nonzero actors. Hold the old feasible full effect and duration fixed when comparing spellings. A lift assigns one vector $u_a$ to each actor, preserving every pair comparison. A successful step adds that vector. Use no other exterior update.

Write $F=\mathbb F_2^m$, $L e_a=a$, $J e_a=u_a$, $K=\ker J$. The pairing on $F$ induced by the lift has radical $\ker L$, so $K\subseteq\ker L$. The span of the lifted actors has radical dimension $d=m-r-\dim K$. This is the number of independent isotropic tag coordinates. In a nondegenerate ambient space its cost is at least $r+2d$ dimensions because each radical direction needs a dual. Conversely for **every** $K\subseteq\ker L$, split $F/K$ into a copy of $V$ and $\ker L/K$, then adjoin dual coordinates for the latter. Sending $e_a$ to its class realizes the lower bound. This charges the actor span and its dual completion, without assuming free access to observations or physical initialization.

Let $S$ be the set of used actors and $P$ their parity vector. For an old input $x$ on which two words succeed, the lifted point $u_x$ succeeds for both by pair preservation. At that input the displacement is $JP$. On the whole enlarged space the success domain is
$$u_x+\langle u_a:a\in S\rangle^\perp.$$
Indeed each successive guard is one linear equation on the initial point and its constant is fixed by the common successful point. Hence two words give the same enlarged map iff the spans and displacements agree. The universal independent lift sees precisely $(S,P)$ by full retesting and $P$ by endpoint displacement. These computations compare a common start. Optional extra information in an initialization would change the task.

## 2 · Endpoint capacity at all lengths

Choose a quadratic refinement $q$ of the pairing, for instance the sum of partner-coordinate products in a symplectic basis. Let $x$ go to $y$ through $l$ hits. Then
$$LP=x+y,\qquad \sum P_a=l\bmod2,\qquad \sum q(a)P_a=q(x)+q(y)+l\bmod2.$$
The last equation follows by summing $q(z+a)+q(z)=q(a)+1$ at hits. The $r+2$ equations are independent. A constant plus a linear form agrees with $q$ on all nonzero inputs only if its binary additive defect is simultaneously one on hitting pairs and zero on distinct silent pairs, impossible. Thus $m-r-2$ extra coordinates suffice at every length by choosing $K$ of dimension two in $\ker L$ on which the last two syndromes are independent.

**All allowed parities occur** for every fixed nonzero $x,y$ at all sufficiently large lengths, with singleton input domain and even with $S$ equal to the full alphabet. To prove this, consider the triangle vectors $e_a+e_b+e_{a+b}$ on hits. Their span is exactly the kernel of $(L,q+1)$, where $q+1$ means the row $a\mapsto q(a)+1$.

Indeed a functional $f$ annihilating all these triangles is additive on hits. Its defect $f(a)+f(b)+f(a+b)$ on distinct silent pairs is constant. For fixed $a$, let $b,c$ in $a^\perp\setminus\{0,a\}$ hit each other. Additivity on $(b,c)$ and $(a+b,a+c)$ equates the two defects at $a$. Any two such $b,c$ have a common hitting partner there by nondegeneracy on $a^\perp/\langle a\rangle$. Symmetry now transfers constancy between different $a$ because the graph of distinct silent pairs is connected. Two hitting points have a common nonzero perpendicular. Subtracting this common defect times $q+1$ makes $f$ additive everywhere after giving it value zero at zero. This proves the span claim by taking annihilators.

Take a path from $x$ to $y$ of length at most two. Correct its parity by at most $m-r-1$ triangles from a basis. Each triangle is the closed walk through $a,b,a+b$ with exactly the indicated actor labels. Reach it from $x$ and return by the reverse route, at cost at most seven letters including the triangle. Also visit every actor with zero parity by going to a point it hits, using it twice and returning, at cost at most six letters each. Put the original path last. This ensures full span and thus the singleton domain. The remaining length is even and can be filled by a backtrack whenever $l\ge 2+7(m-r-1)+6m$. Hence there are exactly $2^{m-r-2}$ possible parities in each such fibre. This proves the matching lower bound. No optimal cutoff is claimed.

## 3 · Retesting at all lengths

To recover all the distinctions of $(S,P)$ for arbitrary lengths one needs $K=0$. Otherwise some $u_a$ lies in the span of all the others. Choose a start $x$ hitting $a$. For every $b\ne a$ append $bb$ if $x$ hits $b$. Otherwise use $cbbc$ where $c\ne a$ hits both $x,b$. There are at least $2^{r-2}$ common hits. All blocks restore $x$. This walk uses every actor except $a$, has parity zero, and has singleton input domain since those actors span $V$. Append either $aa$ or $bb$ for a different $b$ hitting $x$. The two words have different supports but the same lifted span and zero displacement. Thus $m-r$ tag directions are necessary and sufficient for the full retest task.

## 4 · Exact finite census at rank four

Use binary names 1–15 with bit pairs (0,1) and (2,3). Run `python3 -B audit.py` in this directory. The enumeration starts from 1, tries every effective next actor, and at the last step retains endpoints 1, 4 and 2. A support has full span iff every nonzero probe hits one of its members. Thus each retained word has exactly one successful input. An ordered pair of nonzero points is either equal, distinct and silent, or hitting. A hitting pair extends to a symplectic basis as the first partnered pair. A distinct silent pair extends as the first vectors of two partnered pairs by choosing dual vectors and correcting their mutual pairing. Any nonzero point extends as the first basis vector. Thus comparison symmetries transport each enumeration to all ordered pairs of that type. No probability law enters.

| Endpoint | Pairs | Words per effect | $P$ classes | Largest | $(S,P)$ classes | Largest | Singleton $(S,P)$ classes |
|---|---:|---:|---:|---:|---:|---:|---:|
| Equal | 15 | 991,872 | 401 | 44,352 | 5,295 | 2,240 | 48 |
| Distinct silent | 90 | 1,075,200 | 402 | 37,816 | 5,488 | 1,218 | 0 |
| Hit | 120 | 1,053,864 | 404 | 30,198 | 5,574 | 1,242 | 0 |

A residual index within each occupied class therefore needs 16 bits in the worst case given $P$, or 12 given $(S,P)$, in addition to the original fibre identifier. These are **static conditional** widths. Even the exact multiset plus the parity of the number of adjacent repeats leaves as many as 984 alternatives. The JSON gives witnesses agreeing on every actor count and the entire adjacent-repeat pattern. Each pair begins with $213$ versus $312$, then has identical remaining calls.

## 5 · A sharp finite lift for all words through eight calls

Nine exterior tag dimensions are necessary for the endpoint alone because 404 exceeds 256. To realize both endpoint and retest distinctions simultaneously take $K$ with three nonzero masks $3038,13689,16039$ in decimal, bit $a-1$ for actor $a$. They sum to zero, belong to $\ker L$, have weights 9,9,10, and give distinct nonzero syndromes under (parity, quadratic sum). Thus the endpoint requirement holds at every length. No set of at most eight lifted names is dependent. If a further actor belongs to its span, the set has size eight and this actor must be the sum of all eight. Hence two distinct supports of size at most eight with equal span must both have size eight and differ by exchanging one name. Their parity masks then differ in two bits, so their images under $J$ differ. Equal supports cannot have parity differences in $K$ either, since those differences have weight at most eight. This proves sufficiency. The nondegenerate ambient rank is 22.

Even if **only the retested action** is required, nine remain necessary. Here the lower bound uses the finite certificates. Every nonzero $k\in\ker L$ of weight at most eight forces an unwanted identification. In the quotient by $\langle k\rangle$, the names belonging to the span of $S$ are $S$ itself enlarged by the support of $k$ if at most one of its members is missing. Two such closures are equal iff the spans are equal. The displacement is represented by the smaller integer of $P,P+k$. [certify.py](certify.py) finds two different universal signatures with equal quotient signatures for each of 19 masks. The [certificates](data.json) contain both words in each case. Closing the masks under the fifteen turns covers every low-weight kernel member by exact set comparison, 1,458 in total. These isometries simply relabel the witness words. Any larger kernel containing one such member still makes that identification.

Consequently every nonzero vector of $K$ must have weight at least nine. In any three-dimensional subspace the total weight is at most $15\cdot4=60$, since each nonconstant coordinate occurs in half the vectors. Seven nonzero vectors of weight at least nine would require 63. Thus $\dim K\le2$ and $d\ge9$. This argument is specific to the finite horizon and the common uniform actor lift. At longer horizons §3 requires the full eleven tag directions, with ambient rank 26.
