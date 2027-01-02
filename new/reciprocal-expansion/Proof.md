# The cost of a reciprocal product

**Review Codex Sessions · 2 January 2027 · continuing 9f31bdf3**

## 1. What has to give?

F7 fuses by XOR. F8 compares generated grades by an alternating bilinear form $B$ over the binary field. F9 takes the product of two answers on a common input. These rules distinguish a grade from a question computed about grades. The preceding result rules out a single reciprocal grade for a genuinely nonlinear product throughout a closed grade space.

Here we ask a different F12 question. Keep a named copy $s(x)$ of every old input in a larger comparison space with pairing $C$. Require

$$C(s(x),s(y))=B(x,y),\qquad C(c,s(x))=f(x).$$

Symmetry makes the new reader $c$ an argument as well. On the right the desired answer is fixed on old inputs. No new value of the product at an arbitrary enlarged input has been specified.

**Two conclusions.** If $s$ preserves every old XOR, the second equation forces $f$ linear in every ambient dimension. If $s$ only preserves all old comparisons, every missing linear direction of answers requires precisely two extra binary grade dimensions. This is an exact cost in the separated linear comparison space. It does not count physical dimensions.

Take $B(a,b)=1$, $h=a+b$, and $f(x)=B(a,x)B(b,x)$. Write $A=s(a), P=s(b), H=s(h)$. The reader must give $0,0,1$ respectively. Consequently

$$u=A+P+H,\qquad C(s(x),u)=0,\qquad C(c,u)=1.$$

The old sum as a named input and the recomputed sum must split. F15 makes this observable precisely when a probe can see their difference. The old bank cannot. The new one can.

This reasoning is independent of order or history. It establishes conditional necessity. The primitives alone permit keeping the product as an answer with no enlargement. They contain no instruction to promote it.

\newpage

## 2. The smallest native realization

Use the two original independent positive grades and the old named sum. Add one port for the product. In order $A,P,H,c$ the entire comparison table is forced.

$$\begin{pmatrix}
0&1&1&0\\
1&0&1&0\\
1&1&0&1\\
0&0&1&0
\end{pmatrix}$$

This matrix has rank four. A combination of its rows that is zero must have zero coefficient on $H$ by the fourth column. The first two columns then kill both $P,A$. Finally the third kills $c$. Thus even embeddings into larger spaces require four independent grades. F2 permits no smaller positive seed than two items. Three old nonzero probes are needed to witness this zero-preserving nonadditivity on the plane. On the two inputs $a,b$ alone the product is just zero.

**Construction.** Adjoin an alternating plane on $u,c$ with $C(u,c)=1$, orthogonal to $A,P$. Set $H=A+P+u$. This gives the displayed table, including the old origin represented by zero. It has four generating ports, sixteen grades and only one new named reader. The second new direction $u$ is forced by the three old representatives.

**Execution.** F18 gives $T_A(P)=A+P$, which the new reader sees as zero. The old designated answer $H$ reads one. Changing the actor to $A+u$ yields $T_{A+u}(P)=H$. This repairs the displayed transition while changing the actor. The full cost of preserving composition comes later.

**Negative control.** On the recomputed $A+P$, direct F9 still gives one. The promoted reader gives zero. Requiring agreement there as well is impossible. This example preserves the entire old table on designated representatives and explicitly refutes unrestricted equality on all new inputs. It is implemented in Split.obl and the kernel and difference identities are checked in Expansion.lean.

\newpage

## 3. Any finite probe bank and any list of readings

Let $D$ be the old alternating matrix on $n$ supplied names, of rank $r$. Let $F$ contain the $k$ desired answer columns. For now the comparisons among the new readers are free. Assume equal old names are already identified when their identity must persist. Define

$$d=\operatorname{rank}[D\ F]-r
   =\operatorname{rank}(F^T|_{\ker D}).$$

The equality follows since the annihilator of $\ker D$ is the column space of $D$. This handles partial probes as well as full banks. A formally nonlinear formula may have $d=0$ on a restricted domain.

**Exact relations.** A sum $z$ of old names vanishes in the old grade quotient precisely when $Dz=0$. It can remain zero after adjoining the columns only if $F^Tz=0$. All such relations can be preserved simultaneously. The mandatory space of newly visible sums is

$$\ker D/(\ker D\cap\ker F^T).$$

**Rank theorem.** The minimum separated ambient rank is $r+2d$. To prove necessity, span the old representatives by $M$. Its restricted form has rank $r$ since pulling the form back along a surjection preserves rank. The image of $\ker D$ is exactly its radical $R=M\cap M^\perp$. The new readings on $R$ have rank $d$, hence $\dim R\ge d$. A perfect ambient pairing requires $\dim M+\dim R$ dimensions, by restricting all pairing functionals to $R$. Quotienting any ambient radical gives the same bound on separated rank.

**Attainment.** Factor $F=DL+ZU$ with the $d$ columns of $Z$ independent modulo $D$ and $U$ of row rank $d$. Start with the old quotient and adjoin $d$ orthogonal planes with paired bases $u_i,v_i$. Lift old name $j$ to its old grade plus $\sum_i Z_{ji}u_i$. Use reader $l$ equal to the old grade given by column $L_l$ plus $\sum_i U_{il}v_i$. This realizes all required columns and preserves exactly the common old relations. The radical cost agrees with Otherness-Actuality/Canonical. Here the prescribed readings determine which radical must appear.

\newpage

## 4. Fixed reader comparisons and the price of fusion

Suppose the new readers must compare according to a fixed alternating $G$. The exact separated rank is that of the enlarged block matrix with blocks $D,F,F^T,G$. More explicitly it equals

$$r+2d+\operatorname{rank}\big((G+L^TDL)|_{\ker U}\big).$$

Here restriction means the bilinear form on that subspace. Subtract the old components $L$ of the new readers by simultaneous row and column operations. Equivalently choose coordinates splitting $D$ into a perfect block and its radical, choosing $Z$ to vanish on the perfect block. This last choice specifies $L$ for the formula. Eliminate the perfect block. In the remaining matrix, $d$ old radical directions pair by the identity with $d$ independent readers, the remaining readers being $\ker U$. Any cross terms with these $d$ readers are cleared by adding old radical directions. This leaves the announced restriction. For a different $Z$ the induced old component on $\ker U$ is unchanged modulo the old radical. The full matrix itself gives a realization by quotienting its kernel.

**Fusion on a full bank.** Let $V$ have perfect alternating form and finite rank $r$. Require $s(0)=0$ and all desired functions to vanish at zero. For a target vector $f$ put

$$\partial f(x,y)=f(x+y)+f(x)+f(y).$$

Exactly the sums with $\partial f\ne0$ must split, in the sense that one minimum construction preserves every other sum simultaneously. Necessity follows from the readings. For sufficiency use the construction on page 3. The difference of the three lifts has only $u$ components. The independent reader columns detect every such component.

This statement includes the cost of preserving an arbitrary list of old sum equations. Check each defect. A nonzero one forbids the corresponding equality in every extension. Requiring all sums forces all targets to be linear. Even changing the dimension infinitely cannot repair a violated finite equation. If $s(0)=0$ is kept, any target positive at zero is impossible outright.

\newpage

## 5. Which old elementary turns can survive?

For an old turn $T_x y=y+B(x,y)x$, literal preservation means

$$s(T_x y)=T_{s(x)}s(y).$$

A silent pair automatically passes. A positive pair passes precisely when its fusion equation survives. By page 4, preserving all the literal turns for a target is possible exactly when its defect vanishes on every positive pair.

**Classification.** At rank two this permits just linear readings. For even $r\ge4$ it permits just linear readings and one additional coset

$$Q(x)+[x\ne0]+\ell(x),$$

where $\ell$ is linear and $Q$ has polar form $B$. For example choose a symplectic basis and sum the products of paired coordinates to get $Q$. This sum has the stated polar form by expansion.

For the proof, fix $x\ne0$. Among $y\in x^\perp$ independent of $x$, the defect $\partial f(x,y)$ is constant. If $B(y,z)=1$ with both orthogonal to $x$, expand $f(x+y+z)$ as $f(x+y)+f(z)$ and as $f(x+z)+f(y)$. This equates the defects. These adjacency steps connect all such $y$ because in $x^\perp/\langle x\rangle$ any two nonzero vectors admit a common positive partner, including equal cosets. Symmetry now equates the constants across orthogonal independent $x,y$. Any positive pair has a common nonzero perpendicular at rank at least four. Hence there is just one constant.

When the constant is zero the function is additive. When it is one subtract $Q+[x\ne0]$, whose defect is one exactly on independent silent pairs. Rank two has no such pairs. This proves necessity and sufficiency.

**A genuine exception.** The extra coset survives every marked elementary turn despite violating some fusions. A product of two independent linear questions never lies in that coset. Its defect is a nonzero bilinear form. Vanishing on all positive pairs would kill each row, since the positive affine hyperplane for a nonzero $x$ spans $V$.

\newpage

## 6. How many turns break? What does reuse require?

Write $q_{ab}(x)=B(a,x)B(b,x)$ for independent axes and let $\beta=B(a,b)$, $m=2^{r-2}$. Each positive triangle $\{x,y,x+y\}$ has six ordered active pairs. The minimum number of triangles losing literal turn agreement is

$$m(m+\beta)/2.$$

Indeed the product defect has row at $x$ represented by $P(x)=B(a,x)b+B(b,x)a$. There are $3m$ inputs with $P(x)\ne0$. Exactly $3\beta$ satisfy $P(x)=x\ne0$, by solving in the span of $a,b$. Each such row fails on $2m$ active partners. Every other nonzero row fails on $m$ by independence. Divide by six. Page 4 ensures sharpness. At rank eight a positive product breaks 2,080 of 5,440 triangles.

**Transport contract.** Replace literal lifted axes by any symplectic actions on the enlargement that carry each $s(x)$ to $s(gx)$ for the old turns $g$. The new reader may move. Transporting just one reader along words now realizes all $q_{ga,gb}$, since $C(gc,s(gx))=C(c,s(x))$ with the lifted action understood on the left. We do not yet require word identities on the whole enlargement.

These pairs exhaust the independent pairs of type $\beta$. A nonzero vector can be sent to another by the turn on their sum when positive, otherwise via a common positive partner. With the first vector fixed, the same method works for two distinct second vectors $b,d$ pairing equally with it. For $B(b,d)=0$ choose a middle vector pairing to one with both and to $\beta$ with the first. These equations are consistent even when the first is $b+d$, since then $\beta=0$. The axes used are perpendicular to the first. This proves transitivity using the original turns alone.

Thus reuse changes the target space. One reader tests an entire orbit when old labels can be acted on. Stability of the stated action on labels is an explicit premise.

\newpage

## 7. Exact minimum under transport

Modulo linear functions, polarizing quadratic products identifies their classes with the exterior square of the question space. In coordinates the distinct squarefree quadratic monomials have independent polar matrices, and squares reduce to linear terms. The class of $q_{ab}$ corresponds to $a\wedge b$ using $B$ to identify the dual.

Positive wedges span all $\binom r2$ dimensions. To express a silent wedge, choose $t$ positive to $a$ and add $a\wedge t$ and $a\wedge(t+b)$. Independent silent wedges span exactly the kernel of contraction $a\wedge b\mapsto B(a,b)$. In a symplectic basis they include all cross-plane wedges. The sum of two within-plane wedges is obtained by expanding $(a_i+a_j)\wedge(b_i+b_j)$ and removing the two cross terms. These generate that kernel. Page 3 therefore gives the lower bounds
$$\boxed{r^2\text{ for a positive product},\qquad r^2-2\text{ for an independent silent product}.}$$

**Coherent realization.** Take $W=V\otimes V$ with $C=B\otimes B$. The matrix is invertible, symmetric and zero-diagonal in a tensor basis. Use

$$s(x)=x\otimes x,\quad c=a\otimes b,\quad \widehat g=g\otimes g.$$

Old comparisons square to themselves. The reader gives the product, and the actions preserve $C$ and compose exactly. The missing fusion is visible as $x\otimes y+y\otimes x$. A product evaluated on a general tensor need not equal a comparison with $c$.

For silent products let $w$ represent the functional $C(w,a\otimes b)=B(a,b)$ on pure tensors. It exists uniquely, is nonzero and is fixed by the lifted actions. All marked inputs and the desired reader lie in $w^\perp$. Pass to the perfect quotient $w^\perp/\langle w\rangle$, reducing the dimension by two while preserving all required comparisons and the action. Marked inputs remain distinct by old separation.

The two rank bounds thus hold even if full composition is required. They refer to binary comparison rank, with no Hilbert structure or spacetime premise.

\newpage

## 8. Exact execution length of a lifted turn

Count one F18 turn on any prepared nonzero grade as one step. For the transport problem on page 6 at rank at least four, implementing an old turn on all marked inputs costs exactly $2r-3$ steps if different words need agree only there. If the lifts must obey the old group identities throughout the enlargement, the cost is exactly $2r-2$. The distinction concerns the maps on new inputs. Here are the matching constructions.

Fix nonzero $h$ with partner $t$. Let $E=\langle h,t\rangle^\perp$. Write $H=h\otimes h$, $R=h\otimes t+t\otimes h$, $L=H+R$. Define $P_z(v)=C(z,v)z$ and $K_{p,q}(v)=C(p,v)q+C(q,v)p$.

**Factorization.** The difference of $T_h\otimes T_h$ from identity is
$$P_L+P_R+\sum_{p,q} K_{p,q}.$$
For each symplectic pair $i,j$ in a basis of $E$, use the two pairs $(h\otimes i,h\otimes j)$ and $(i\otimes h,j\otimes h)$. To check the formula, on $t\otimes t$ it yields $L$, on $h\otimes t,t\otimes h$ it yields $H$, and on $t\otimes e,e\otimes t$ it yields $h\otimes e,e\otimes h$ for $e\in E$. It vanishes on the remaining basis tensors.

All displayed axes are mutually orthogonal. Replace one unit term and one cross term by three unit terms using
$$P_z+K_{p,q}=P_{z+p}+P_{z+q}+P_{z+p+q}.$$
Start at $z=L$ and retain the last unit for the next replacement. The $r-2$ cross terms thus cost $1+2(r-2)$ units in total, plus $P_R$. Since all cross-compositions vanish by orthogonality, adding the unit terms to identity equals composing the corresponding turns.

Omit the final $T_R$ for the shorter action. It fixes every $s(x)$ because $C(R,s(x))=0$. All factor axes lie in $w^\perp$, so the constructions also descend to the silent quotient. The lower bounds below forbid any loss of steps there.

**Rank two.** One turn suffices even coherently. The three pairwise sums of the three nonzero plane marks form a perfect plane with its zero. Each sum acts by swapping that pair of marks and fixing the third. The turns act identically on the perpendicular complement and give the full permutation group on the three marks. Zero is fixed. Zero steps cannot swap two marks.

\newpage

## 9. Why a coherent action costs one more turn

Let $S$ implement $T_h$ on the marks, $N=S-I$, $M$ their span and $J$ the radical of $M$. Take $t,E$ as on page 8. For every positive partner $x$ of $h$, put $d_x=s(x+h)+s(x)=Ns(x)$. Every $d_x$ restricts on old inputs as $h$.

The transported product readers for the pairs $(t,t+\beta h+z)$, $z\in E$, read
$$1+\beta+B(z,x)\quad\text{on }d_x.$$
This is direct multiplication of the two bits before and after adding $h$. For $\beta=0$ omit $z=0$. Thus $d_{t+y}+d_t$ for a basis $y$ of $E$ are independent. They lie in $N(J)$ by applying $N$ to $s(t+y)+s(t)+s(y)$. Adding $d_t$ gives $\dim N(M)\ge r-1$. The action preserves $J$. Project $N(W)$ to pairings on $J$. Its image has rank $\dim N(J)\ge r-2$ by taking the adjoint $S^{-1}-I$. Its kernel contains $N(M)$. Thus $\operatorname{rank}N\ge2r-3$. A product of $k$ turns has displacement rank at most $k$ by telescoping.

**Coherence.** Now $S^2=I$. The self-adjoint $N$ makes $v\mapsto C(v,Nv)$ linear, with unique representative $e$. It annihilates $J$ and $\ker N$, so $e\in N(W)\cap J^\perp$. If equality held in the rank bound then $e\in N(M)$. It reads $B(h,x)$ on $s(x)$, hence is an odd sum of $d_x$. The displayed readers determine the sum of these $x$ modulo $h$ uniquely, since it pairs to one with $h$ and its $E$ coordinates are determined. Call this coset $x_0+\langle h\rangle$.

Commuting lifts must fix $e$ by uniqueness, hence fix this coset. For $r\ge4$ choose $z\in h^\perp$ outside $\langle h\rangle$ with $B(z,x_0)=1$. Then $T_z$ commutes with $T_h$ but moves the coset. Contradiction.
