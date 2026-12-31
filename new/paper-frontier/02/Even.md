# B4 · The even register and the price of a second anchor

[Odd theorem and operational contract](Pasting.md) · [Checks](even.py) · [Index](README.md)

**Written result.** Keep the same nonzero charge-plane labels, positive braid words and binary comparison of the head with a specified nonzero anchor. An inverse crossing costs five positive crossings, since the action has order three and the strand transposition has order two. We count binary readings, allowing an arbitrary number of moves and an external transcript. Code colors by $\mathbb F_3$ as in B2, and let $t$ be the alternating sum. Fix even $k$, $d=k-1$.

| Population | Anchors available | Sharp conclusion |
|---|---|---|
| Given $t\ne0$, $k\ge2$ | One, any color | One pure orbit. Exactly $2d$ reads |
| Given $t=0$, nonconstant, $k\ge4$ | One color $a$ | One pure orbit. Precisely the pairs reflected about the constant $a$ have identical complete futures |
| Same population | Two distinct colors | Exactly $2d$ reads, even adaptively |
| Given $t=0$, constants included, $k\ge2$ | Two distinct colors | Exactly $2d$ reads |

At $k=2,t=0$ there are only constants. At unknown $t$ with *all* ternary inputs allowed, two anchors give exactly $2k$ for either parity. All finite prices are attained by fixed words restoring the tuple and strand permutation. Nothing here prices the transcript or implements an anchor from a profile.

## 1. The missing direction

Let $z$ be the all-ones vector. On $V=\ker t$ take $b_i=e_i+e_{i+1}$ and the alternating form of [B2](Pasting.md). The action on the whole ambient space is $R_i(x)=x+(x_i-x_{i+1})b_i$. Extend the form to the ambient space by prescribing $\langle b_i,x\rangle=x_i-x_{i+1}$ and skew symmetry, choosing one complementary basis vector with self-pairing zero. This is consistent by the basis calculation in B2. Since $z=b_1+b_3+\cdots+b_{k-1}$, $\langle z,x\rangle=t(x)$. Write $R_v x=x+\langle v,x\rangle v$. Every available crossing is a pure action too, via its fourth power.

For $k\ge4$ the first $k-2$ basis vectors span a nondegenerate space $U$, and $V=U\oplus\langle z\rangle$. The odd proof gives every axis in $U$ and transitivity on its nonzero vectors. Since $b_{k-1}=z+u_0$ for nonzero $u_0\in U$, conjugation gives $R_{z+u}$ for every nonzero $u\in U$. The axes $u,z$ are orthogonal. Therefore
$$
 R_{z+u}R_{z-u}R_u^{-2}=R_z^2,\qquad
 R_{z+u}R_u^{-1}x=x+t(x)u+(\langle u,x\rangle+t(x))z .
$$
These follow by expanding the rank-one maps. Hence $R_z$ itself is available.

For $t\ne0$ these moves translate arbitrarily modulo $z$ within a fibre, and $R_z$ supplies every remaining constant shift. This proves pure transitivity. In two slots $R_1=R_z$ already suffices. An inverse crossing brings the right label to the left unchanged. Bring any one of the first $d$ coordinates to the head. Test it against the chosen anchor, then against a different color by applying $R_z$ first. Undo the moves. This recovers each coordinate in two readings, and the fixed alternating sum gives the last.

For $t=0$ write $x=u'+s z$. The second displayed transformation shifts $s$ by $\langle u,u'\rangle$ without changing $u'$. This proves transitivity when $u'\ne0$, and presents **all** tests $s+\ell(u')=a$ as $\ell$ ranges over $U^*$ (the original head already contributes a fixed linear functional). For $u'\ne0$ the positive equality set in $U^*$ is a nonempty affine hyperplane. Equality of two such hyperplanes implies proportional defining equations. Thus either the inputs agree or $x'=2az-x$. Conversely every crossing commutes with this reflection and the binary reading is unchanged. Two different anchors let us determine the first $d$ colors directly as above without using $R_z$. This also handles constants. For unknown sum use every coordinate.

## 2. Why removing three points saves nothing

On a full fibre the test hyperplanes need not have a common point. We must justify feasibility before using the polynomial lower bound.

**Full space.** Each query is an affine equality. At any node maintain a nonzero reduced polynomial $f$ supported on still viable inputs, initially 1. If multiplying by the affine defining form gives a nonzero function, miss and take that product, reduced. Otherwise the support is already inside the hyperplane, so answer hit and keep $f$. At depth $j$, $\deg f\le j$. A singleton needs degree $2d$ by the product bound. This argument works for any affine test family, including constants.

**Punctured even fibre.** Its three deleted points form the line of constants. Assume a tree of depth $2d-1$. Follow misses through depth $2d-3$, maintaining the product of the affine forms. At each step until then at least one constant not yet tested is available if only two anchors are used. Indeed every presented head fixes constant tuples, regardless of the chosen word. Thus the product is nonzero. Its support at depth $2d-3$ has size at least six. If both anchors have been used this leaves at least five admissible states with only two bits left. Earlier termination is impossible by the same size bound.

Consequently every test through that depth must use a single anchor. At depth $2d-4$ the degree bound gives at least nine nonzero evaluations (four units of deficit concentrated as $2+2$). The support is symmetric under reflection about that anchor, with the center removed, so has even size. It contains the other two constants. At most eight admissible leaves remain. The only possibility is size **ten**.

**Ten is impossible.** A reduced polynomial of degree at most $2d-4$ on $\mathbb F_3^d$ cannot have exactly ten support points. Restrict to their affine span of dimension $e\ge3$. In adapted coordinates every transverse direction vanishes on the support, so uniqueness of reduced polynomial representatives factors off $1-y_i^2$ for each transverse coordinate. The remaining polynomial has degree at most $2e-4$. Uniqueness follows by the univariate root bound in each variable.

For any nonconstant affine coordinate within this span there are at least two occupied parallel slices. If only two, the empty slice forces a linear factor (divide in that coordinate, using reduced uniqueness). Each occupied slice of the quotient has degree at most $2e-5$ in $e-1$ variables, hence at least six points. This exceeds ten. If all three are occupied, each has at least three points by the same product bound with two units of deficit. Thus every direction would have counts $3,3,4$, contributing exactly $3+3+6=12$ same-slice unordered pairs. But averaging over nonzero linear functionals gives
$$
 \binom{10}{2}\frac{3^{e-1}-1}{3^e-1}\ge45\frac{8}{26}>12,
$$
since each difference is nonzero. Contradiction. This proves the sharp lower bound. It uses the polynomial method behind generalized Reed–Muller minimum weights. In fact the weight exclusion follows from known second-weight results. See [Leducq v3, p.2, the Geil formula above Thm. 1.2 and Thm. 1.2(1)](https://arxiv.org/pdf/1203.5244v3#page=2), giving second weight 12 at degree $2d-4$ over the ternary field for $d=3$ and $d\ge4$, respectively.

## 3. Boundary of the result

B1's permutation quotient, B4's equality of future replies, and the cost of exact recovery answer different questions. A pure-transitive orbit can have a constant permutation quotient yet admit exact identification by a small number of tests that see the planar word. Here the extra anchor is a genuine access requirement. With only one anchor at zero sum, even infinitely many legal continuations fail to separate the reflected pair. This obstruction remains under adaptive randomized tests by coupling their random coins.
