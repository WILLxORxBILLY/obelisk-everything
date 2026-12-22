# The inclusion, the two counterexamples and the operational test

This note keeps the original theorem numbers. All representations are finite dimensional over $\mathbb C$. Use a unitary fusion category with its positive spherical trace. At fixed charge use a single multiplicity space. At free charge use the sum of all output multiplicity spaces, one copy per simple output. Local morphisms preserve output charge.

## Theorem 1. Morita reduction under a compatible inclusion

Put $N=\mathcal A_{P\wedge Q}$ and $R=\mathcal A_P\cap\mathcal A_Q$, after pulling both partition algebras to the **same** represented space $\mathcal H$. Assume $N\subseteq R$ as unital star algebras. Genuine cabling of labeled cells gives this by naturality. An interwoven pure braid in a symmetric category can act trivially, so such cabling is unnecessary in general.

Take both commutants in $B(\mathcal H)$, including at free charge. Then
$C=\mathcal A_P'\vee\mathcal A_Q'\subseteq N'$ and $C'=R$ by finite dimensional bicommutation. Write
$$
\mathcal H=\bigoplus_a U_a\otimes W_a,\qquad
N=\bigoplus_a B(U_a)\otimes I_{W_a}.
$$
Decompose the $C$-modules $W_a=\bigoplus_i\mathbb C^{M_{ia}}\otimes K_i$, using one label per **inequivalent** irreducible module, shared across all $a$. Regrouping gives
$$
V_i=\bigoplus_a U_a\otimes\mathbb C^{M_{ia}},\qquad
\mathcal H=\bigoplus_i V_i\otimes K_i,\qquad
R=\bigoplus_i B(V_i)\otimes I_{K_i}.
$$
Thus $M$ has rows indexed by blocks of $R$ and columns by blocks of $N$. Its entries are restriction multiplicities. The dimensions of the $U_a$ disappear from the complete index. One must still identify repeated $K_i$ across sectors.

Write $\operatorname{tr}_D(X)=\operatorname{Tr}_{\mathcal H}(DX)$, where $D=\sum_b d_b p_b$ for output projections $p_b$. Overall trace scale is immaterial. Since $p_b$ commutes with each local algebra, $D\in C$ and $D=\bigoplus_i I_{V_i}\otimes D_i$. The block weights are
$$
w_i=\operatorname{Tr}_{K_i}D_i>0,\qquad
\operatorname{tr}_D|_R=\sum_i w_i\operatorname{Tr}_{V_i}.
$$
At fixed output $b$ they reduce to $d_b\dim K_i$. At free charge a single $K_i$ can contain several output charges.

Let $s_a=\sum_i M_{ia}w_i$ and $S_i=\sum_a M_{ia}s_a$. Compression to block $a$ in the trace-preserving expectation is
$$
E(X)_a=\frac{1}{s_a}\sum_j\sum_{t=1}^{M_{ja}} w_j X_{j;(a,t),(a,t)}.
$$
Here $j$ ranges over every row and $t$ over its copies of $a$. Re-embed by repeating each output block in its original slots. The formula is positive at every amplification, fixes $N$, is $N$-bimodular and preserves the trace. These properties determine it by the trace pairing with $N$.

Define $I_c(E)$ to be the least $c$ such that $X\le c(\mathrm{id}_k\otimes E)(X)$ for every positive $X\in M_k(\mathbb C)\otimes R$ at every $k$. It suffices to check rank-one positive inputs on each abstract block. For one such input $|\xi\rangle\langle\xi|$ on row $i$, write its slots as $\xi_{at}\in\mathbb C^k\otimes U_a$. On that row, weighted Cauchy–Schwarz gives
$$
\left|\sum_{a,t}\langle z_{at},\xi_{at}\rangle\right|^2
\le \frac{S_i}{w_i}\sum_{a,t}\frac{w_i}{s_a}|\langle z_{at},\xi_{at}\rangle|^2
\le \frac{S_i}{w_i}\langle z,E_k(|\xi\rangle\langle\xi|)z\rangle .
$$
The last step includes the other nonnegative terms with $\xi_{au}$ in the same column. Every other row of the input is zero. The attaining test below proves
$$
\boxed{I_c(E)=\max_i S_i/w_i=\max_i (MM^{\mathsf T}w)_i/w_i.}
$$

**Spectral bound.** Write $A=MM^{\mathsf T}$. A unit maximizer of the Rayleigh quotient may be taken nonnegative by taking absolute values, since $A$ is entrywise nonnegative. Its eigenvalue is $\rho(A)=\|M\|_{\rm op}^2$ since $A$ is positive semidefinite. Pair $Aw\le I_c w$ with this vector. The inner product with $w$ is positive, giving $I_c\ge\rho(A)$. For irreducible $A$, a zero coordinate of a nonnegative top eigenvector would force zeros along every edge, so the vector is strictly positive. Equality now forces each row to be tight. Any two strictly positive eigenvectors at that eigenvalue are proportional by subtracting the largest multiple of one that leaves the other nonnegative. This proves the equality criterion without an irreducibility assumption on the categorical braid representation.

## Theorem 2. A free-charge tree of index three

In $SU(2)_4$ take three spins $1/2$, $P=12|3$, $Q=1|23$. Their incidence graph is a path with four vertices and three edges. Use $R_0=-e^{-i\pi/4}$ and $R_1=e^{i\pi/12}$. Their ratio has order three, so both adjacent exchanges cube to the same scalar. Reversing chirality merely inverts the ratio. For the fusion rules, dimensions and equivalent projective convention see [Cui, equations 165–169](https://www.math.purdue.edu/~cui177/Lecture_Combined.pdf#page=67). The doubled labels there are $0,1,2,3,4$ and the Kauffman–Jones ratio is the inverse of the one here.

The word $g=\sigma_1\sigma_2^4\sigma_1^3$ has identity permutation. It is allowed even when every common cell must be a cable, since all three cells are singletons. Projectively $g=\sigma_1\sigma_2$, so $g\sigma_1=\sigma_2g$ by the braid relation. The pair projections are spectral projections of the exchanges. Hence $g\mathcal A_Pg^{-1}=\mathcal A_Q$, or equivalently pull $Q$ back by $g^{-1}$. The intersection is the two-channel algebra $\mathbb C\oplus\mathbb C$, with scalar refinement.

The free outputs $1/2,3/2$ have path counts $2,1$ and quantum dimensions $\sqrt3,\sqrt3$. Channel 0 has ranks $(1,0)$ and channel 1 has ranks $(1,1)$. Thus $M=(1,1)^{\mathsf T}$, $w=\sqrt3(1,2)^{\mathsf T}$ and $I_c=3$ although $\beta_1=0$. The same relative weights follow by tracing the spectator, leaving channel dimensions 1 and 2.

**A sufficient leaf condition.** In the represented free-charge morphism algebra suppose a leaf permits a common presentation $X_e\otimes Y$ with the leaf partition algebra $B_e\otimes A$ and refinement $B_e\otimes N_0$, where $B_e=\operatorname{End}(X_e)$. Require that for every $b\in B_e$, the partial categorical trace over $e$ of $(b\otimes1)Z$ belongs to the other *smaller* partition algebra $B$ whenever $Z$ belongs to the other original partition algebra. Assume $A\cap B=N_0$ after deleting the leaf. Expand an intersection element in a basis of $B_e$. Slicing by its trace-dual basis puts every coefficient in both $A$ and $B$. This gives exactly $B_e\otimes N_0$, by compatibility in the reverse direction. Iteration works for any sequence with these properties. If both presentations place the leaf at the outside with no crossing through the remaining blocks, this slice property follows by tracing inside the incident block. Arbitrary cabling does not imply it. Classifying relative braids admitting such a sequence remains open.

## Theorem 3. The represented Tannakian index

Let $G$ be finite and take one edge per nonempty common cell. For the resulting simple bipartite graph $\Gamma$, let $K=G^{E(\Gamma)}$ and let $H$ be generated by the two sets of vertex-diagonal copies of $G$. In $\operatorname{Rep}(G)$ at free charge use the ordinary trace on the physical representation $X$. It agrees with the categorical trace on equivariant operators after including each output dimension. Tensor blocks commute with independent vertex actions exactly when they lie in that partition algebra, by decomposing each factor into isotypic components. Intersecting therefore gives $N=\operatorname{End}_K(X)\subseteq R=\operatorname{End}_H(X)$.

The commutator of the actions at the endpoints of an edge is supported on that edge alone. Vary the two elements to obtain $[K,K]\subseteq H$, which implies normality. In $K^{\rm ab}$ the vertex diagonals span the coboundaries after reversing the sign of the variables on one shore. Hence
$$
K/H\simeq H^1(\Gamma;G^{\rm ab}),\qquad [K:H]=|G^{\rm ab}|^{\beta_1(\Gamma)} .
$$
Indeed one can kill the values on a spanning forest by vertex potentials, leaving the other edge values free. The single-cell convention matters for the isolated-edge commutator argument.

Write $X=\bigoplus_{\pi\in\Sigma}V_\pi\otimes U_\pi$ with $U_\pi\ne0$, and $n_{\eta\pi}=\dim\operatorname{Hom}_H(V_\eta,V_\pi|_H)$. Apply Theorem 1 with rows the represented $H$-types, $M_{\eta\pi}=n_{\eta\pi}$, $w_\eta=\dim\eta$, and $s_\pi=\dim\pi$ by restriction. Then
$$
\boxed{I_c(E)=\max_{\eta\ \mathrm{represented}}
\frac{\sum_{\pi\in\Sigma} n_{\eta\pi}\dim\pi}{\dim\eta}
\le [K:H].}
$$
For the bound, a $K$-map from $\mathbb C[K]\otimes_{\mathbb C[H]}V_\eta$ to $V_\pi$ is uniquely specified by its $H$-map on $1\otimes V_\eta$, extended by $g\otimes v\mapsto g f(v)$. Complete reducibility and the coset basis give $\sum_{\pi\in\operatorname{Irr}K}n_{\eta\pi}\dim\pi=[K:H]\dim\eta$. Omitted terms are nonnegative. Equality holds exactly when at least one represented $\eta$ has every constituent of its induction in $\Sigma$.

On the four-cycle with $G=\mathbb Z_3$ and $1\oplus\chi$ on each edge, the support $\{0,1\}^4$ contains each coordinate character, so the representation is faithful. The annihilator of $H$ is generated by $(1,-1,1,-1)$. Only $(1,0,1,0)$ and $(0,1,0,1)$ collide. There are fourteen singleton fibers and one doubleton. The index is **2** and the quotient order is **3**. For a perfect group or a forest, $K=H$ forces index one for every nonzero representation.

## Theorem 5. The attaining operational test

Use the ordinary, unnormalized trace on the reference and the weighted trace on $R$. Choose a maximizing row $i$, $k=\max_a M_{ia}$, orthonormal $e_t$ in the reference, and unit $u_a\in U_a$. Set
$$
\xi_{at}=\sqrt{s_a/S_i}\ e_t\otimes u_a,\qquad
P=|\xi\rangle\langle\xi|,\qquad \rho=P/w_i
$$
on row $i$, zero elsewhere. The squared slot norms sum to one, so $P$ is a projection and $\rho$ has weighted trace one in $M_k(\mathbb C)\otimes R$. The reduced density in column $a$ is
$$
E_k(\rho)_a=S_i^{-1}\sum_{t=1}^{M_{ia}}
|e_t\otimes u_a\rangle\langle e_t\otimes u_a|.
$$
On $\xi$ the eigenvalues before and after reduction are $1/w_i$ and $1/S_i$. Testing $P$ has acceptance probabilities $1$ and $w_i/S_i$. This proves the lower bound and attains $D_{\max}(\rho\|E_k\rho)=\log_2 I_c$ by the order definition. The upper bound in Theorem 1 applies at every reference size.

For ordinary abstract block densities multiply the $i$th block by $w_i$. On the original represented Hilbert space the corresponding density is $(I_k\otimes D)\rho$ with the represented multiplicity factors restored. The two probabilities quantify a reference-assisted test. No classical message count follows from this argument.
