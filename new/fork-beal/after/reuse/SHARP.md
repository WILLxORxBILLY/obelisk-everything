# 17.5 · The minimum rejection probability is exactly 27/64

[Report](REPORT.md) · [Lean](Audit.lean) · [Dependencies](Audit.log) · [Exact enumeration](gap.py) · [Data](gap.json) · [Replay](gap.log)

## 5.1. Audit of the added peer results

This section uses [Certification gap](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1cb81ff834e0b0a920099875ace8c8b3dc48a367/new/joint-acquisition-frontier/Certification-gap.md), [Quadratic acquisition](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1cb81ff834e0b0a920099875ace8c8b3dc48a367/new/joint-acquisition-frontier/Quadratic-acquisition.md) and the earlier [reuse criterion](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Reuse-rigidity.md). Both pairs of peer programs reproduce their pinned bytes [here](source.log). Independent calculations follow.

On a stable symmetric trilinear form $C$ over $\mathbb F_2^r$, take $g$ congruent to identity, $g(x,u)=g(x,x)$, $C(x,x,y)=g(x,y)$ and $C(u,x,y)=g(x,y)$. Define $g(M_xy,z)=C(x,y,z)$ and $K_x=M_x^2+M_x$. Products are commutative, self-adjoint in either leg and idempotent on the diagonal. Call $x$ good if $K_x=0$. All good is exactly the frame case.

* The difference from reference AND descends to an arbitrary alternating cubic on $V/\langle u\rangle$, so the ambient dimension is $D=\binom{r-1}3$. On a fixed accepting path, all instructions and stop decisions of the scalar-only policy are determined by its bits and tape. Therefore its affine fibre has dimension at least $D-q$. Exact recovery with refusal needs singleton fibres. Validity alone needs fibres of size at most $N_r$ from [A2](ACQUIRE.md). This confirms the respective bounds $D$ and $D-\lfloor\log_2 N_r\rfloor$ on valid paths, including almost surely for zero-error tapes by finiteness. Coordinate completion attains $D$ for the combined problem. This says nothing about verifiers with trusted structural evidence.
* The peer split on a cell of size $s$ reads $\binom{s-1}2$ off-diagonal entries. Symmetry fixes the reflected entries. The diagonal is known, and the unit fixes the last row. A uniform nontrivial $s$-bit mask leaves an expected $s(s-1)/(4(1-2^{1-s}))$ separated pairs. Each pair separates at most once, giving the stated expected cap. The fixed random-panel argument gives a simultaneous separating panel by a union bound, without an efficient nearest-frame inference guarantee. A2 supplies a different worst-case deterministic receiver.
* $g(y,K_xy)=g(M_xy,u)+C(x,y,y)=0$ by symmetry and the unit. Thus each defect gives an alternating bilinear form, even in characteristic two. Nonzero rank is at least two. Polarization gives $T_x(y)=K_{x+y}+K_x+K_y=M_xM_y+M_yM_x$. The peer's four-linear tensor is $g(T_x(y)z,w)$ by invariance. Its pair symmetries and cyclic identity follow by cancellation. Testing a nonzero degree-two coefficient polynomial gives their $3/16$ lower bound. The observed $27/64$ is sharp at **all** admissible ranks with invalid inputs, as proved below.

## 5.2. The centre accounts for the small exceptional index

Write $H=\{x:T_x=0\}$. Two basic identities are
$$
 T_x(y)x=K_xy,\qquad K_x x=0 .
$$
Thus $H$ consists of good elements. $K$ is constant on $H$-cosets, and $T$ descends in both arguments. For $h\in H$, commuting $M_h$ past $M_z$ gives $(h*y)*z=h*(y*z)$, so $M_{h*y}=M_hM_y$. In particular $H$ contains $u$, is closed under multiplication and is itself an associative Boolean algebra. Its atoms $e_i$ act by mutually annihilating self-adjoint projections summing to identity. Their images are orthogonal nondegenerate ideals, with cross-products zero and units $e_i$. Their metrics are nonalternating because $g(x,x)=g(x,e_i)$ there and $e_i\ne0$. Each metric therefore has orthonormal coordinates by A1. Each ideal's centre is its unit line, since any other central element in it would extend by zero and contradict minimality in $H$.

Through dimension three the alternating quotient has no cubic. In dimension four its two candidates are the reference and its complement-four frame. Hence every ideal of dimension at most four is associative, and here must be a single line. If any defect is nonzero, at least one ideal has dimension at least five. Therefore
$$
 N=|V/H|=2^{\sum_i(\dim e_i V-1)}\ge16.
$$

## 5.3. Count collisions of successful selectors

Let $G\subset V/H$ consist of good cosets and $m=|G|$. For fixed sum $x$ an ordered good pair $y,x+y$ requires $T_x(y)=K_x$.

* At zero there are $m$ pairs.
* At nonzero good $x$, $M_x$ is a self-adjoint projection with orthogonal image and kernel. The map $T_x$ is nonzero, so some $M_y$ has a nonzero cross entry between them. Splitting $y$ into the two components, we obtain $C(a,b,c)=1$ with $a,b$ in the same eigenspace and $c$ in the other. Calibration gives $C(a,a,c)=C(b,b,c)=0$. Testing $T_x(a),T_x(b)$ on the two pairs $(a,c),(b,c)$ gives the two independent columns of the exchange matrix. These cosets have at most $N/4$ representations each.
* At bad $x$ with at least one representation, evaluation at $x$ sends $\operatorname{im}T_x$ onto $\operatorname{im}K_x$. It kills the **nonzero** element $K_x$ in that image, supplied by the representation. Thus $\operatorname{rank}T_x\ge1+\operatorname{rank}K_x\ge3$. There are at most $N/8$ representations. The bound includes empty buckets.

Summing over ordered pairs gives
$$
 m^2\le m+(m-1)N/4+(N-m)N/8 .
$$
After moving everything left, multiplication by 256 gives
$$
 (16m-7N)(16m+5N-16)+3N(N-16)\le0.
$$
Hence $m/N\le7/16$, strictly if $N>16$. Given a bad selector, at least $3/4$ of $y$ expose it. For independent uniform $x,y$ the one-sided reuse audit therefore rejects any invalid product with probability at least
$$
 (9/16)(3/4)=\mathbf{27/64}.
$$
No assumptions of independent coordinates inside the hidden product or of random issuance are involved. Uniform, independent **test inputs** and stable answers are essential. Independent repetitions have miss probability at most $(37/64)^t$.

## 5.4. Equality classification and stability

Equality forces $N=16$, hence exactly one nonassociative five-dimensional ideal and any number of ordinary coordinate lines. In the five-block let $D_i$ denote the defect of complementing the four axes other than $i$. In quotient coordinates these are the four unit words and their sum. Their only nontrivial dependence uses all five. The six frames have defects zero and the singletons. All ten other forms are distinct pair sums and coordinate permutations act transitively on them.

Check $D_3+D_4$ with zero-based indices. It changes just the triples with two of the first three indices and one of the last two. Split $x=(a,b)$ in lengths three and two, let $j=111,h=11$, $S=I+jj^t$, $\sigma=j^ta$, $p=h^tb$, $v=Sa$. In orthonormal coordinates
$$
 M_x=\begin{pmatrix}\operatorname{diag}(a)+pS&vh^t\\ hv^t&\operatorname{diag}(b)\end{pmatrix}.
$$
Using $S^2=S$, $\operatorname{diag}(a)v=(1+\sigma)v$ and $h^th=v^tv=0$ gives $K_x=wz^t+zw^t$ with
$$
 w=(v,0),\qquad z=(pj,b+(\sigma+p)h).
$$
For $v=0$ all eight choices work. Otherwise the six choices of $a$ admit exactly one good $b=\sigma h$ apiece, since $j$ and $v$ are independent. All 18 failures have rank two. This proves sufficiency, including after adjoining any ordinary lines.

In every other invalid case $N\ge32$ and $m/N\le27/64$. At 32 the inequality excludes $m\ge14$. At $N\ge64$, substituting $27N/64+1$ in the monic left-minus-right polynomial gives $N^2/4096+35N/64>0$ and it is increasing thereafter. Thus rejection is at least $111/256$ off the minimizing orbit. No second-optimum claim is needed.

## 5.5. Improved receivers

**One trial without a candidate.** For $r\ge5$, draw $x,y$ uniformly subject to $u,x,y$ independent. The omitted pairs all pass because $K_x$ annihilates $u,x$ and $K_0=K_u=0$. Rejection now has sharp minimum
$$
 \frac{27/64}{(1-2^{1-r})(1-2^{2-r})}.
$$
Use at most $2r-7$ scalar calls. Recover $a=M_xy$ from its known inner products on $u,x,y$ (all $g(x,y)$), completing with $r-3$ readers. If $a$ is in that span the second image follows by linearity. Otherwise determine $M_xa$ on $u,x,a$ similarly and on $y$ by $g(a,a)$, leaving $r-4$ readers. For the extremizer the conditioned probabilities in dimensions five and six are respectively $18/35$ and $72/155$. These rates concern the specified distributions. No optimality over all policies is asserted.

**Learn then challenge.** Use deterministic A2 to get a candidate or refuse if the transcript has no completion. Check any proposed matrix by orthogonality before use. For a fixed wrong candidate the difference is nonzero alternating on the quotient by $u$. Its radical has codimension at least three, a nonzero contraction has rank at least two and a nonzero remaining linear functional fires half the time. Thus a fresh uniform triple catches it with probability at least $21/64$ as in the peer analysis. Conditioning on any prior path fixes the candidate. With $t$ fresh independent probes, worst-case calls are at most $Q(r)+t$, false release at most $(43/64)^t$ and there is no refusal of a valid product with legal complete readings. Taking $t=\lceil\log(1/\delta)/\log(64/43)\rceil$ suffices. One can sample independent triples in the quotient to remove guaranteed agreements. This gives a worst-case query bound. A training fit to past probes has no fresh-test guarantee without an actual stationary target and independent new probes.

**Status.** [Lean](Audit.lean) checks the collision, eight-image, packing, pair inequality, strict index bound and rejection estimate on an abstract quotient. Instantiate Q with $V/H$, W with endomorphisms of $V$, R with $T$ and E with evaluation at any representative. The operator identities and central descent are also checked. The centre decomposition, two four-image rank hypotheses, transport of uniform counts along equal-size cosets, equality analysis and algorithms are written arguments. The script independently tests the histogram through rank six including centre indices and the shortened procedure on selected full grids. No distribution on physical histories or learned weights follows.
