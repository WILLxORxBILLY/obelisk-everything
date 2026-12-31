# 06 · One bit of feedback saves one call and pays for its own control

[Observer 40, §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6d041a4e010e99bc644587d6f5aa323e1de699b6/new/observer-composition/REPORT-40.md) gives an additional way of implementing the contact. A pulse formed at a resident changes the **original writable root**. The reader compares two versions of those roots, with the intermediate displacement captured before undo. This is exactly the kind of extra observation that can rule out the diverted return in §01. The assumptions of §01 alone give no writable-root access. We close the adaptive scalar question in Observer's arbitrary binary fanout model and price a single reversible controller for it.

## Theorem 18.7 · Optimal adaptive root verification

Two public candidate frames $F,G$ have the same $L$, and differ up to more than column permutation. One is installed. The routing has an arbitrary fixed binary parity matrix $H$ in installed coordinates. Report the frame if $H=I$, otherwise classify it as misrouted. Allow any scalar linear comparison of one Observer return, with the launches, selector and reader all chosen before its response. No joint nonlinear flag across contacts.

* The exact worst number of scalar calls is $M=n^2$, even though a fixed panel needs $M+1$. The first $M-1$ probes can be common. Among viable histories only the very last selector triple depends on feedback.
* Impose also a sharp interrupt giving the set of still possible **honest** frames at each live prefix, including the empty set. Complete exactly $M$ slots. Distinguish detected loss plus arbitrary junk from a completed diagnosis of bad parity. Under §02, with raw binary replies, one fixed gate per letter, sharp requests and no free clock or scratch retained between calls, the exact least joint classical and quantum controller cost among such optimal policies is
$$
                         \boxed{b(2n^2+4)}.
$$
  The independent payload of size $b$ is returned even on a completed diagnosis of misrouting. A flagged loss owes only rejection. A zero scalar probe is lawful on already disqualified paths. The apparatus for executing an individual writable-root call and its reversal is an additional physical cost.

### Deriving the scalar row

Observer obtains $Y_H=F\,\operatorname{diag}(a)H b'$ for $a=F^t Bx,\ b'=F^t By$. In brief, $\delta_s v=T_s v+v$. With $u$ hitting all roots and $q$ hitting $u,x$, the chain $\delta_x\delta_q\delta_u\delta_{v_i}y$ is $b'_i x$. Turning a destination with that pulse adds $b'_i a_j x$ at that root, independently of earlier arrivals since $B(x,x)=0$. Probing the displacement by $\delta_q$ and lifting the resulting multiple of $q$ by $\delta_{v_j}\delta_u$ after reversing gives its coefficient times $v_j$. This checks the equation including cancellations. Routing, true writes, held versions and the original roots have to be fixed across the claimed service.

Use public $F$ coordinates. Write $G=F O$, so $OO^t=I$. Set $p=F^t Bx,\ d=F^t By,\ c=F^t Bz$ for reader $z$. Each triple is available without knowing the installation. In the two frames the scalar is respectively
$$
 (p\odot c)^t Kd,\qquad
 [O(O^t p\odot O^t c)]^t Kd
$$
where $K=H$ or $OHO^t$ respectively. In both models $K$ is unrestricted and honesty means $K=I$. A row is the outer product of the bracketed left vector and $d$. Its honest answer is its trace. A unit selector $p=\mathbf1$ makes the row $cd^t$ common, since $O$ fixes $\mathbf1$. Order of a physical triple below is selector, launch, reader.

On either honest path at least $M$ independent rows are necessary. Otherwise add a nonzero common null perturbation to $I$. It follows that both honest paths at cost $M$ have full rank. A fixed panel of that size would be onto in both frames, making even one accepted word ambiguous. A unit basis and one distinguishing probe give the fixed upper bound.

### Constructing the two branches

Since $O$ is not a permutation, some two distinct axes $v,q$ have
$w=O(O^t v\odot O^t q)\ne0$. Otherwise its rows have disjoint nonempty supports. The weight of $w$ is even by orthogonality. In particular $v,w$ are independent. With selector $v$ and reader $\mathbf1+q$ the left factors are $v,v+w$. Choose

$$
 v^t d=0,\quad w^t d=1,\qquad
 v^t z=w^t z=0,\quad z\ne0 .
$$

Here $z$ denotes a second launch in public coordinates. Such choices exist since two distinct unordered orthonormal frames require $n\ge4$ (in dimensions at most three an odd non-axis column can only be all ones and admits no odd partner). The probe at $d$ will be the penultimate **pivot**, with honest bits zero and one respectively. Pick $l,J$ with $l^t v=1,\ l^t w=0,\ J^t d=J^t z=1$. These are two independent pairs of linear conditions. Define the common row space
$$
           W=\{X:\operatorname{tr} X=0,\ l^t X J=0\}.
$$
It has codimension two because $I$ and $lJ^t$ are independent. Use $M-2$ unit-selector probes spanning $W$. Honest answers are all zero.

**Why decomposable rows suffice.** The second kernel alone is the sum of matrices with columns in $l^\perp$ and matrices with rows in $J^\perp$, by choosing bases on both sides. Their intersection contains a trace-one outer product since the two hyperplanes cannot be mutually orthogonal. For a trace-zero sum the two summands have equal traces. Add that intersection product to each if necessary. Each rectangular part with zero trace is spanned by its trace-zero outer products. Indeed change dual bases so its restricted side uses the first $n-1$ axes. Off-diagonal units are available, and sums of two permitted diagonal units follow by expanding $(e_i+e_j)(e_i+e_j)^t$ and canceling the cross terms. This proof uses unrestricted launches in the separated chart.

On a zero prefix use the pivot.

* **Pivot zero.** Select two columns of $O$ with nonzero coordinatewise product, as selector and reader. The left factor vanishes in $G$, while in $F$ it is nonzero. Launch to get honest answer one in $F$. Accept $F$ exactly on one. In $F$ the pivot and last row evaluate to $(0,1),(1,*)$ under the two defining functionals of $W$. They complete a basis. In $G$ the last bit is zero for **every** routing.
* **Pivot one.** Repeat the pivot selector and reader with launch $z$. Accept $G$ exactly on zero. In $G$ these two rows evaluate to $(1,1),(0,1)$ and complete a basis. In $F$ the last row and pivot differ by an element of $W$. On a zero prefix the last reply must therefore be one for **every** routing reaching that branch.

Each branch deliberately loses rank on the rival frame. That is what pays for the adaptive saving. The programmed set of nonzero questions still has $M+1$ members. Choosing the branch after having both last replies would pay the fixed price. If an earlier common answer is one, the classification is already determined and only zero probes are issued in the remaining slots.

### Why the controller price is exact

On either honest path of **any** optimal deterministic policy all $M$ rows are independent. At every step the opposite bit is therefore attainable by some routing in that frame with the same earlier prefix. The two honest paths must split at or before the penultimate response. Otherwise all $M$ probes are common on those paths, and an arbitrary routing in either frame can realize the other's accepted transcript. Thus every depth $1$ to $M-2$ needs at least two different viability answers. By the penultimate step both singleton sets and the empty set occur. Indeed if the first two honest bits already branch at step one, divert the next bit on one branch. Otherwise divert the first bit.

At completion the two honest results require $2b$ dimensions. Both penultimate singleton histories admit a wrong last reply, leading to misrouting. If these wrong letters coincide, the corresponding $b$-spaces remain orthogonal under that gate. If they differ, some actual letter on an empty-set history coincides with one of them. That common gate again forces two orthogonal misrouting spaces. This proves $4b$ at completion. The common loss argument sums the bound over depths. It is essential here that completed misrouting and failed acquisition receive different answers.

Attain the widths $1,2,\ldots,2,3,4$ in units of $b$. At a common probe a live candidate stays live on zero and dies on one. A dead candidate only receives zero and stays dead. At the pivot a live candidate enters one of two singletons, a dead one remains dead. At the last slot give the old dead path its own misrouting point, share one further such point between the two wrong replies (different letters), and give each successful frame a point. Every letter is injective on its domain. Complete as in §02 with loss acting by identity. The next question and every requested viability answer can be computed from the current point. Nothing is released on the continuing branch. This counts all temporal positions. Dropping the viability interrupt, making bad parity and loss equivalent, or enforcing the full panel even after disqualification changes the optimization.

| Rank | Common probes | Pivot $(x,y,z)$ | Last on zero | Last on one | Calls | Width at $b=1$ |
|---|---:|---|---|---|---:|---:|
| 6 | 34 | 32,8,31 | 44,8,28 | 32,16,31 | 36 | 76 |
| 8 | 62 | 22,73,214 | 230,73,217 | 22,41,214 | 64 | 132 |

The coordinates here are physical. [Full panels, rival relations and permutations](certificates/adaptive.json) · [Independent F18 reconstruction of every row on every singleton route](adaptive.py) · [Decisive calls](root18.py) · [Lean](Root.lean). The rank certificates cover all $2^{n^2}$ routings in each frame by linearity. The four native cases use honest and deliberately misleading pivots in both installations. They evaluate both final alternatives eagerly and compare the selected bit. The causal one-call choice is a mathematical construction with explicit feedback, not a property proved by eager evaluation.

**Boundary.** With at most one visit per pulse the identity parity matrix forces return to the right original writable roots. With arbitrary fanout it certifies only parity, allowing extra pairs of visits. Moving every root and its reader together can preserve even the full write panel. This result supplies neither a trusted anchor nor a persistence guarantee. The later call in §03 must actually use the verified relation. Conversely the pilot can itself leak the frame. Before applying §04 to a superposition of candidate installations, a retained pivot or sharp classification has to enter the matched-return calculation or be coherently undone. A separate deployment-time classification of a fixed installation does not implement that coherent preparation.
