# A · Scalar compilation without a frame oracle

[Report 17](REPORT.md) · [Executable](acquire.py) · [Exact traces](acquire.json) · [Formal scope](SPLIT.md)

## A1. Access

Take public binary coordinates of rank $r$, nondegenerate symmetric $g$ congruent to identity and $u$ defined by $g(u,x)=g(x,x)$. Obtaining **any** reference orthonormal basis takes polynomial time. Above dimension one choose a norm-one vector different from the characteristic vector. A basis supplies an odd vector and, if necessary, adding an independent even vector or taking another odd vector suffices. Split it off. The complement has nonzero characteristic vector, so continue. This supplies no hidden atom.

Each call specifies three public vectors and receives one bit. A reusable completion is an unordered orthonormal frame $F$ satisfying every answer
$$
 C_F(x,y,z)=\sum_{v\in F}g(v,x)g(v,y)g(v,z)=g(x*y,z).
$$
By [reuse rigidity](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Reuse-rigidity.md), for a symmetric trilinear tensor with diagonal calibration, basis and pair-sum idempotence give commutation of all multipliers by polarization. Commutativity of the product then gives associativity. Nondegeneracy and metric invariance give orthonormality of disjoint nonzero atoms, whose multiplication separates all coordinates. The unit necessarily equals $u$. The rank-six shortcut uses calibration **and unit** and concerns whole-map tests.

For a genuine echo in [Dynamics §3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Action.md), use $g=(LB^{-1})^{-1}$. Supply launches $L^{-1}x,L^{-1}y$, correct by the public terms there, and read $g(z,\cdot)=B(L^{-1}z,\cdot)$. Subtract known pinned terms if needed. This requires access to those directions, one common product, completed calls and trustworthy scalar capture. A restricted bank needs legal realizations of every request.

## A2. Deterministic recovery and uniqueness

**Theorem A.** The adaptive compiler uses at most
$$
 Q(r)=\sum_{k=2}^{r-1}
 \begin{cases}
 r-k-1 & r-k\text{ odd},\\
 r-k-2+\lceil\log_2 k\rceil & r-k\text{ even}.
 \end{cases}
$$
On any completed path it produces the **unique** reusable completion or a proof that none fits. The optimal worst-case scalar count on unrestricted frames is $(1/2+o(1))r^2$. This sharpens the expected upper bound of the independently circulated [Quadratic acquisition](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1cb81ff834e0b0a920099875ace8c8b3dc48a367/new/joint-acquisition-frontier/Quadratic-acquisition.md) to a deterministic worst-case bound with the optimal leading constant.

Maintain a list of $k$ independent public vectors summing to $u$. For **every** surviving frame these are sums of a partition of its atoms into nonempty blocks. Initially take $u$ (empty list in rank zero). Let $S$ be their span. For $k<r$ choose $0\ne z\in S^\perp$, then $x$ with $g(x,z)=1$. Solve linear equations, taking a first free direction and first working coordinate.

* If an even block $b$ is present choose $z=b$. Then $C(x,b,z)=g(x,b)=1$.
* Otherwise the blocks are orthonormal. The XOR of the $k$ scores $C(x,b,z)$ is $C(x,u,z)=1$. Halve the list and ask one scalar with the sum of the left half as its middle leg. Continue in a half of score one. In at most $\lceil\log_2 k\rceil$ calls find a block $b$ of score one.

In any surviving product $a=x*b$ satisfies
$$
 g(a,c)=[c=b]g(x,b)\quad(c\text{ a block}),\qquad
 g(a,z)=1,\qquad g(a,x)=g(x,b).
$$
The first equation uses disjointness and the last uses calibration. In the even case $x$ lies outside $S$ since $g(x,z)=1$. Rank is $k+1$. In the all-odd case $S$ is nondegenerate, $z$ is outside $S$, and $g(z,z)=g(z,u)=0$. Thus $x$ is outside $S+\langle z\rangle$. Rank is $k+2$. Complete these rows to full rank with standard coordinate readers $t$, querying just $C(x,b,t)$. For $k=1$ use $a=x$ directly. This proves the displayed bound. The extra row count for this linear system is optimal for arbitrary solution words. Actual products may impose additional constraints.

Replace $b$ by $a,b+a$. In hidden coordinates $a$ selects a subblock. Both children are nonzero since $a$ pairs to one with $z$ while $0,b$ pair to zero. The invariant holds simultaneously for every surviving frame. At $k=r$ every block is a singleton. Check the basis and replay every equation. Inconsistent equations, dependent children, failed orthogonality or a bad replay rule out every reusable completion. Missing replies never count as zero.

Re-execute the fixed policy on the recorded bits to verify the certificate. Naive dense arithmetic and elimination take $O(r^4)$ bit operations on indexed arrays including replay, with polynomial addressing overhead on a bit machine, plus acquisition. Printed masks cost $(3r+1)q$ bits for $q$ replies with fixed rank and format, plus headers, matrix and receipts. A bit-only path regenerates the masks under this policy. Hardware, failures and reset require separate accounting.

In dimension $s>1$ the first vector of an ordered orthonormal basis can be any odd vector except the characteristic vector when that is odd. The preceding elimination proves sufficiency. The latter's complement would be alternating. The last line has one choice. Dividing by permutations gives the peer count
$$
 N_r=\frac1{r!}\prod_{s=2}^{r}(2^{s-1}-[s\text{ odd}]).
$$
All products differ on some scalar by atom uniqueness. Adaptive binary interrogation requires $\lceil\log_2 N_r\rceil$ bits in the deterministic worst case. The logarithm is $r(r-1)/2-\log_2(r!)+O(1)$ since the geometric corrections sum absolutely. The upper bound is $r^2/2+O(r\log r)$. [Dynamics' whole-slice price](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Masks.md) charges a different reply. [Packet §4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Aperture.md) is sharper in ranks five and six (3, 5 adaptive calls against this uniform construction's 4, 7).

## A3. Exact additional evidence

Assume only a stable calibrated symmetric trilinear oracle with the unit. After linear rank $p$ of scalar observations on the alternating defect quotient and a unique reusable completion, exactly $\binom{r-1}{3}-p$ more scalar calls are necessary on the accepting path ($r\ge1$). This is the conditional form of [Certification gap §1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1cb81ff834e0b0a920099875ace8c8b3dc48a367/new/joint-acquisition-frontier/Certification-gap.md). Complete the rows using basis triples. Fewer leave a nonzero undetected perturbation in the quotient on that path, even after fixing all adaptive choices. By uniqueness the perturbation cannot be reusable.

In rank six number axes 0 through 5. Order triples of 0 through 4 lexicographically and use duals $t_i+t_5$. Add defect mask **72** (zero-based positions 3 and 6) to the identity-frame tensor. Both answer zero on all seven adaptive queries of the identity path in [the trace](acquire.json). The row rank is seven. The false tensor sends $M_4(1)$ to word 40 and $M_4(40)$ to zero. The identity frame has $M_4(1)=0$. All numbers denote bit masks. Of 1,024 calibrated unit candidates, 432 yield paths with a unique reusable completion. Only 32 input tensors themselves are reusable. [Replay](acquire.log) also checks every frame through rank eight and generated orthogonal examples through 128.
