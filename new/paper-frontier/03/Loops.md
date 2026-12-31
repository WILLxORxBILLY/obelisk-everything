# S2 · Three sites decide positivity at all lengths

This is a direct finite test for the **particular** group and representation fixed-point singlets of [IV.B–C](https://arxiv.org/pdf/2507.05350v2#page=19), on a periodic chain, no anomaly, fixed subgroup $F\le G\times G$ and fixed normalized unit-modulus cocycle $\beta$ on $F$. Keep the physical basis and the representative of the cocycle fixed. Arbitrary changes of basis coupling the two copies can change positivity. This proof bypasses patch factorization.

## Recover the inverse vector

Let $X_N$ be words of $N$ group letters with ordered product one. In the group model take $w_i=g_i g_{i+1}^{-1}$ in the normalized orbit basis for simultaneous right translation. Every word labels one orbit. In the representation model use the $N$ site labels themselves in the trivial-holonomy basis [(B.13),(B.35)](https://arxiv.org/pdf/2507.05350v2#page=53). Both coordinate changes act separately on the two copies with the same real isometry. Up to a common positive scalar, for $x,y\in X_N$ set $f_i=(x_i,y_i)$. The inverse matrix is

$$
R_N(x,y)=\mathbf1_{\forall i:\ f_i\in F}\prod_{i=1}^{N-1}\beta(f_1\cdots f_i,f_{i+1})
$$

with value zero before evaluating any undefined factor. Indeed multiply formal symbols $e_f e_g=\beta(f,g)e_{fg}$. Associativity is the cocycle identity. A bond update $(u,v)\mapsto(uh^{-1},hv)$ multiplies the product coefficient by $\beta(h,v)/\beta(uh^{-1},h)$, exactly [(IV.27),(IV.35)](https://arxiv.org/pdf/2507.05350v2#page=20). Even across the seam this holds because the coefficient of the identity is cyclic, using $\beta(g,g^{-1})=\beta(g^{-1},g)$. These updates connect every allowed word to the identity by successively clearing sites. Thus invariance fixes the amplitudes uniquely in the singlet. This argument does not use a two-site parent with distinct left and right neighbors.

## Decision theorem

$R_N$ is Hermitian positive semidefinite at every $N$ iff $R_3$ is. Any one $N\ge3$ suffices by padding with identities. Equivalently the following two finite tests suffice.

1. $F$ must consist of equal cosets of a normal subgroup $K\lhd H$ for some $H\le G$, i.e. $F=H\times_{H/K}H$.
2. For $x,y,z$ in one such coset and $x',y',z'$ in another (possibly the same), require
$$
\beta((x,y),(x',y'))\,\beta((y,z),(y',z'))=\beta((x,z),(x',z')) .
$$

Proof. In a positive matrix with entries of modulus zero or one, the nonzero rows have diagonal one. Unit Gram vectors with inner product of modulus one are collinear. Hence support on active indices is an equivalence relation and matrix values obey $R(x,y)R(y,z)=R(x,z)$ on every class. Conversely this rule on such support makes each block a rank-one phase Gram matrix by choosing a reference. On two-site loops $(x,x^{-1})$ support is exactly $F$. Active points form a subgroup $H$ because $F$ is a subgroup. The class of one is normal by conjugating with $(h,h)$, and multiplying by the diagonal gives the coset description.

On three-site loops $(x,x',(xx')^{-1})$, each entry is $\beta((x,y),(x',y'))$ times the two-site entry for $xx',yy'$. The latter already satisfies transitivity and has modulus one on the class. Cancel it to get test 2. Conversely every prefix pair lies in $F$ for related words. Apply test 2 at every multiplication and multiply. This proves transitivity of phases on every word class, hence sufficiency.

There are $|H/K|^{N-1}$ blocks, each of size $|K|^{N-1}$ by choosing the first $N-1$ letters. Normalizing gives a flat state of entropy $(N-1)\log_2 |H/K|$. For (V.40) the bases of these powers are $6,3,2,2$. This agrees with patch ranks $36,9,4,4$ in [(B.47)–(B.50)](https://arxiv.org/pdf/2507.05350v2#page=57). In general if projected products span and (III.35) holds for length $J$, the rank of $V^{\otimes J}$ equals $(\operatorname{rank}R)^2$ since it is the pullback along a surjection of the form on all matrix units. This gives an independent necessary rank check.

**Minimality.** For additive $G=\mathbb F_2^2$, $F=G^2$, choose $\beta((x,y),(x',y'))=(-1)^{x_1y'_2+x_2 y'_1+y_1x'_2+y_2 x'_1}$. This symmetric bicharacter is one on equal arguments, so $R_2$ is all ones. Test 2 fails on $(x,y,z)=(e_1,0,0)$, $(x',y',z')=(0,e_2,0)$. The three corresponding words give a principal determinant $-4$. This example concerns a fixed representative, even a coboundary can supply a coupling of left and right.

## Obelisk transfer

The quotient required to recover all future coset answers on unrestricted $H$-letters is exactly $H/K$. Multiplication descends since $K$ is normal and distinct cosets separate already at the empty continuation. With $N-1$ freely addressable letters and the closing letter forced, the [F15](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md#L1-L6) and [F21](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md#L1) simultaneous record therefore requires $\lceil(N-1)\log_2|H/K|\rceil$ fixed bits. Under independent uniform letters its entropy equals that of the singlet just computed. This statement prices the **class**. Reconstructing complex amplitudes requires the phases within each class, with the triangle test precisely the condition that all pair phases can be reconstructed from a single reference column per class. Repeated queries on a destroyed specimen are not implicit.

Each multiplication on quotient letters is coordinatewise injective, independently of commutativity. Thus [L1](Liu.md) applies to products of independent random quotient letters. A closing constraint destroys independence with the final letter. For the binary case the first two free seam differences of three independent uniform site bits are independent: the map has exactly two preimages per pair. The last difference is their XOR. This is what [the native run](Parity.obl) checks at the support level. The lost global flip is also precisely the kernel in [S1](Seam.md).
