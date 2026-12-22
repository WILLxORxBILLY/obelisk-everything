# The five-state transfer and the three-column obstruction

**11 December 2026.** Two supplementary mathematical arguments. There is no identification of hidden-state count with heat, categorical index or channel capacity.

## 1. The Fibonacci matrix is present in the hidden transition tables

The [60° derivation](../SixtyDegreeMemory.md), §§3–6, gives the critical four- and five-state tables up to relabeling. They are complementary mixtures $pJ+(1-p)K$ and $(1-p)J+pK$ of reversals $J:j\mapsto-j$ and $K:j\mapsto1-j$ in cyclic order. In the other orientation shift both images by $-1$, which gives the same unordered pair after relabeling. Therefore the sum $Q=T_A+T_B=J+K$ is independent of $p$. The coin-flip transition is $Q/2$.

In the orders $(0,1,3,2)$ and $(0,1,4,2,3)$ respectively, $Q$ is the adjacency of a path with a loop at each endpoint. For successive differences $(Df)_i=f_{i+1}-f_i$, cancellation gives
$$
DQ=A_{k-1}D
$$
where $A_{k-1}$ is the adjacency of the open path on $k-1$ vertices. At the ends the missing difference is zero. Thus the action modulo constants is exactly the open-path adjacency. Restrict to differences symmetric under reversal. For four states the pattern $(v,u,v)$ maps to $(u,2v,u)$, squaring to twice identity. For five, $(v,u,u,v)$ maps to $(u,u+v,u+v,u)$. In inner and outer coordinates this is
$$
N_\tau=\begin{pmatrix}1&1\\1&0\end{pmatrix}.
$$
This is exactly multiplication by $\tau$ in the Fibonacci ring, ordered $(\tau,1)$. Its squared spectral radius is $\varphi^2$. On the visible plane $A+B$ has eigenvalues $\pm\sqrt3\,a$ and the positive one at the five-state cutoff equals $\varphi$. The second eigenvalue of the folded transfer is $-1/\varphi$. The visible plane alone does not contain that whole transfer.

With initial path values $(-1,-1,0,1,1)$, after $L-1$ applications of $Q$ the inner and outer differences are $(F_L,F_{L-1})$. For the averaged transition they are both scaled by $2^{1-L}$. Their ratio times $L$ is the singleton contribution to the cable index and equals the full index for $L=2$ and $L\ge4$ in the specified model. This is a precise mathematical connection via hidden differences. It requires access to the hidden representation to prepare or measure those differences directly. The actual cable restriction matrix has squared norm $L+1$ for $L\ge4$.

[Transfer.lean](Transfer.lean) checks the five-state identity and recurrence for every real mixture parameter. Its final ratio theorem uses Lean's totalized division. The cable interpretation uses $L\ge2$. Deriving the forced tables and identifying the categorical model are separate paper proofs.

## 2. Three columns and a larger family with index six

Follow [the six-strand conventions at 14b1973](/Users/will/.codex/worktrees/categorical-overlap/obelisk-v6/research/categorical-overlap/three-columns.md). Write $O=\mathbb Z[\zeta]$, $\zeta=e^{2\pi i/5}$, $\epsilon=\zeta-1$, $a=\zeta+\zeta^{-1}=\varphi^{-1}$, $r=-\zeta^{-1}$. Here $a$ is the Fibonacci scalar, unrelated to visibility in §1. Normalize exchanges by dividing by the $\tau$ phase. Use the scaled lexicographic basis $(010,011,101,110,111)$, the coordinate input $e_0=(0,0,1,0,0)^t$ and write the output as $(p,x,y,u,z)^t$. The test is $\alpha=y-z$. The physical overlap for normalized physical input has modulus $\sqrt a\,|\alpha|$ by the gauge change. Vanishing is equivalent to index 11 in the stated model.

**Residue constraint.** Any matched braid has $x,u$ both nonzero modulo $\epsilon$. Indeed the reduction factors through permutations. The shuffle $S=\sigma_4\sigma_2\sigma_3$, acting rightmost first, gives $(2,4,3,4,3)$ modulo $\epsilon$. Every matched permutation is this shuffle preceded by row-internal permutations and followed by within-pair flips. Row-internal generators fix $e_0$. Pair flips change $x,u$ only by units. This also gives $\alpha\equiv0\bmod \epsilon$.

**Proposition.** Every matched braid $C_2R_2UR_1$ has index 6 when $U$ is an arbitrary braid on the first four strands or on the last four. The $R$ factors allow internal row braids and whole-row exchanges, and $C_2$ allows internal pair braids and whole-pair exchanges. In particular this covers the entire recursive commutator construction of the supplied report at every precision.

Remove $C_2$ and $R_1$ since they preserve matching and the output test and input lines up to phases. For the first four strands $U$ preserves vectors of the form $(0,X,y,0,Z)$ by the generator matrices. Absorb the left internal action of the first row into $U$. Put any whole-row swap last by naturality. Before that swap the other row acts on its two-coordinate factor by a matrix preserving $H=\operatorname{diag}(a,1)$ with last column $(c,d)^t$. The vector becomes
$$
(cX,dX,y,cZ,dZ),\qquad
a|c|^2+|d|^2=1,\qquad a|X|^2+a|y|^2+|Z|^2=a .
$$
A whole-row exchange swaps the two middle computational coordinates $x,u$ and adds phases of modulus one in both embeddings to the computational block and the row-vacuum line. Thus a zero would require $|y|^2=|dZ|^2$. All scaled entries lie in $O$. Dividing the norm by $a$ gives
$$
|X|^2+(\varphi^2-a|c|^2)|Z|^2=1.
$$
Physically, $|c|^2\le\varphi$ and $|Z|^2\le a$, so $|cZ|^2\le1$. In the other complex embedding, denoted by primes and given by $\zeta\mapsto\zeta^2$, conjugation commutes with the embedding. The same identity gives
$$
|X'|^2+(a^2+\varphi|c'|^2)|Z'|^2=1.
$$
Hence $|(cZ)'|^2\le a<1$. The nonnegative integer norm $|cZ|^2|(cZ)'|^2$ must vanish. This contradicts the matched residue constraint on $u$ or on $x$ after a swap. Reversing the strand order interchanges $x,u$ and the first and last four strands, as seen directly on the normalized matrices. Finally each recursive correction in the supplied report uses $\sigma_2,\sigma_3$, so the corrected shuffle is $\sigma_4 U$ of the required form.

## 3. A nonzero physical overlap can mimic zero at every prescribed finite modulus

**Theorem.** For every nonzero ideal $\mathfrak j$ of $O$ there exists a *pure correction on strands 123 alone*, $B=R_A S$, with
$$
\alpha(B)\in\mathfrak j,\qquad |\alpha(B)|\ge a^3,\qquad
|\langle v,B e\rangle|\ge a^{7/2}.
$$
The word can depend on the ideal. Taking the product of finitely many ideals gives simultaneous divisibility. Consequently no fixed finite collection of scalar residue tests can exclude a zero for all matched words. The theorem leaves exact nonvanishing for arbitrary braids open.

**Reduction to a row.** In the scaled gauge put
$$
D=a^2(r-1)=\zeta+\zeta^3,\quad b=a(r-1)=\zeta^2,\quad c=1+b=a\zeta,\quad
X=\begin{pmatrix}1+D&b\\ D&c\end{pmatrix}.
$$
This is the normalized $\sigma_2$ action on the first row qubit and the $\sigma_4$ action on the other one. It preserves $H$, has determinant $r$ and fixes the row-vacuum state when extended by that line. The $\sigma_3$ step puts $1+D$ on $e_0$ and $D$ on the last coordinate. A first-row correction with qubit matrix $W$ therefore gives
$$
\alpha=(1+D)-D c\,(WX)_{22}=D(-\zeta-c (WX)_{22}).
$$
Here the qubit indices are 1,2. Since $|D|=|c|=a$ and $|(WX)_{22}|\le1$ at the physical embedding, $|\alpha|\ge a(1-a)=a^3$. To mimic zero one needs $(WX)_{22}\equiv-\varphi$. A physical complex matrix could never meet that equality.

**Local solutions.** Let $F=\mathbb Q(\sqrt5)$, $K=\mathbb Q(\zeta)$, and let the bar denote the involution of $K/F$. At each required finite place of $F$ choose an integral solution of $t\bar t=-1$ in the completed quadratic algebra. Away from 5 the norm of $x+y\zeta$ is $x^2+a xy+y^2$, whose discriminant $a^2-4$ has absolute norm 5. Modulo the place it is a split or quadratic field norm, surjective on nonzero values (multiplication in the split case, the cyclic finite-field norm in the field case). The gradient matrix is invertible even in characteristic two, so a solution lifts one digit at a time by varying a coordinate with unit derivative. At the place over 5 solve $t^2=-1$ in the base field with $t\equiv2$ by the same lifting argument.

Set $d=-\varphi$, $b_0=\varphi t$. Then $a b_0\bar b_0+d\bar d=1$. The local matrix
$$
U=\begin{pmatrix}r\bar d&b_0\\-ra\bar b_0&d\end{pmatrix}
$$
preserves $H$ and has determinant $r$. Thus $W=UX^{-1}$ lies in $G=\operatorname{SU}(H)$ and is integral. At 5 the last column of $U$ reduces to $(1,2)$, the last column of $X$. The determinant and the unitary relation determine the first column, giving $W\equiv I\bmod\epsilon$. Impose this condition even if $\mathfrak j$ is prime to 5.

**One global matrix.** Over an algebraic closure the quadratic algebra splits and the unitary relation determines one factor from the other. Thus $G$ is a form of $\mathrm{SL}_2$, connected, simply connected and absolutely almost simple. At the conjugate real place $a\mapsto-\varphi$ the form has signature $(1,1)$ and the group is noncompact. The [strong approximation theorem, Rapinchuk, Theorem 2.3](https://arxiv.org/pdf/1207.4425v1#page=12) with both real places omitted gives a global $W\in G(F)$ integral at every finite place, arbitrarily close to the specified local matrices at finitely many places. Indeed the integral matrix subgroups away from those places and the prescribed neighborhoods form an open adelic set. Use sufficient precision at both primes of any split place. This gives $W\in G(F)\cap M_2(O)$, $W\equiv I\bmod\epsilon$ and $\alpha\in\mathfrak j$.

**One pure braid, including its relative phase.** Such a matrix has the form $W=\left(\begin{smallmatrix}u&-\bar v\\ a v&\bar u\end{smallmatrix}\right)$ with $u,v\in O$ since $a$ is a unit. Conjugating by $\operatorname{diag}(\sqrt a,1)$ gives the exact unitary of [Kliuchnikov, Bocharov and Svore, equations (2),(4), Lemma 3 and Theorem 6](https://arxiv.org/pdf/1310.4150v1#page=3) with their $\tau=a$ and $k=5$. Their tenth-root ring equals $O$. Thus a normalized three-strand braid realizes $\xi W$ with $\xi$ a tenth root of unity. The phase must be resolved relative to the fixed row-vacuum line.

Modulo $\epsilon$ the normalized qubit generators are $\operatorname{diag}(4,1)$ and $\left(\begin{smallmatrix}3&1\\2&2\end{smallmatrix}\right)$. They are distinct involutions with product of order three, giving a faithful $S_3$ representation with trivial scalar intersection. Since $W\equiv I$, the word is pure and $\xi\equiv1$, hence $\xi$ is a fifth root. The normalized full twist $(\sigma_1\sigma_2)^3$ is $\zeta^2 I$ on the qubit and 1 on the vacuum. A power removes $\xi$ without changing purity. This proves the theorem.

**Explicit test.** Starting with the chronological letters $3,2,4$, use alternating generators $1,2$ with exponents
$$4,2,2,2,4,-4,-2,-4,4,-2.$$
This 33-letter word gives $\alpha=30(-21+34\zeta-34\zeta^2+21\zeta^3)\ne0$. It vanishes modulo 2, 3 and 5 simultaneously. The exact checks include this word, all 720 permutations and the row phase. The unbounded result uses the preceding argument. It places no restriction on tests with precision increasing with word length or tests using more than the scalar.

### Source and verification boundary

Checked on 11 December 2026. The two external inputs are *On strong approximation for algebraic groups*, A. S. Rapinchuk, arXiv:1207.4425v1, p. 12, which states the Kneser–Platonov theorem, and *Asymptotically Optimal Topological Quantum Compiling*, V. Kliuchnikov, A. Bocharov and K. M. Svore, arXiv:1310.4150v1, pp. 3–5, which proves the exact synthesis criterion. The local lifts, congruence, relative phase and application to the six-strand scalar are arguments here. Sections 2–3 have no Lean certification. No publication priority claim is made.

