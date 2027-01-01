## 24.4 · The response and its exact dimensions

Write $e=(1,0)^t$. Take the following real matrices and use chronological words, so that $M_{uv}=M_v M_u$ and the empty product is identity.
$$
 U=\begin{pmatrix}1&1\\0&1\end{pmatrix},\quad
 V=\begin{pmatrix}1&0\\1&1\end{pmatrix},\quad
 A=U/R,\qquad B=\alpha V/R.
$$
Sections 24.9–14 construct **computable** constants $0.749<\alpha<0.750$ and $1<R<1.41$. The normalized family has joint spectral radius one, but $\rho(M_w)<1$ for every nonempty word. Define
$$
 x_w=M_w e,\qquad p(w)=\tfrac12+\tfrac18 e^t x_w,\qquad H_{u,v}=p(uv).
$$
Nonnegative matrices have diagonal entries at most their spectral radius. Thus $1/2<p(w)\le5/8$, including the empty word. The other effect is $1-p$. In particular both have margin $3/8$. Direct multiplication gives $p(BA)-p(AB)=\alpha/(8R^2)$.

**Exactly three.** The prefixes empty, A, B give affinely independent points $e,e/R,\alpha(1,1)^t/R$. The suffix tests empty, B, A give independent functionals on $(1,x)$ since the first two separate the offset and first coordinate and the last sees the second. Their $3\times3$ block is nonsingular. All rows factor in these coordinates, even including the complementary result and all constant tests. Hence word rank is three, difference rank two. Given public-frame indicators as tests, every open site contributes three independent dimensions and each closed site one. With 52 named entrances and outcomes the complete conditioned rank is 208. To isolate a site and gate, test its indicator first. Refusal preserves the frame. A legal move leaves exactly one closed row conditional on its result, so no longer test increases this bound.

<!-- page -->

## 24.5 · The static fit and the history

**An exact three-vertex fit, all depths at once.** Each attainable $x$ is in the triangle with vertices $0,Re_1,Re_2$ because the first diagonal entry of $A M_w$ bounds $(x_1+x_2)/R$ by one. For a suffix matrix $N$, $(N_{11}+N_{12})\alpha/R\le1$ by $NB$. Thus at all three vertices the binary affine tests are valid. The larger probability is at most $1/2+R^2/(8\alpha)<7/8$. Barycentric probabilities for each preparation and diagonal effects for each suffix give static classical dimension three, minimal by rank. This fits arbitrary prepare/test tables on these words. The triangle already leaks under A at $Re_2$, whose image sums to $2>R$. Excluding every possible dynamic enlargement takes a separate proof.

**A full word survives in two real coordinates.** Slope $x_2/x_1$ is always finite. A sends it below one, B to at least one. Reading the last letter and applying its formal inverse recursively identifies the word down to the initial string of A's. At slope zero the remaining amplitude is $R^{-j}$, uniquely identifying that string. Equivalently stop at $e$, unreachable by a nonempty word. Empty and A as suffixes recover the two coordinates from exact probabilities. No actual single draw supplies these probabilities.

Consequently exactly $2^n$ conditional rows occur at length $n$, and $2^{H+1}-1$ through depth $H$ when future tests remain unrestricted. This costs $n$ bits at a known length or $H+1$ pooled bits for $H\ge1$ with length private. Storing the word attains both. These are costs of a deterministic record predicting answers, not the dimensions of a stochastic simulator. Even arbitrarily long common suffixes leave distinct rows. Reset ends that obligation. Actual hidden chronology including earlier rounds cannot be inferred from the renewed row.

<!-- page -->

## 24.6 · A necessary norm on the predictive differences

**Descent lemma.** Any stationary finite-dimensional quantum realization on the given interface induces a common nonexpanding norm with a semialgebraic unit ball on the minimal real space of differences of continuation rows. A semialgebraic set is described by a finite Boolean combination of polynomial equalities and inequalities with real coefficients. Hidden classical sectors, ancillary dimensions and unreachable directions are allowed.

Fix one start. On reachable open states $\sigma_w$ the blank branches are linear completely positive maps $\Phi_i$ with $\Phi_i\sigma_w=\sigma_{wi}$. Even trace-nonincreasing branches suffice, since the blank is certain here. Set
$$
 L=\operatorname{span}_{\mathbb R}\{\sigma_u-\sigma_v\},\qquad
 P(\sigma_u-\sigma_v)=x_u-x_v.
$$
Every zero relation on the left gives zero under every suffix followed by the read effect. Thus each $e^t M_s$ annihilates the proposed image of that relation. Empty and A separate the plane, so $P$ is well defined. It is onto by 24.4, $L$ is invariant and $P\Phi_i=M_iP$ on $L$. In general take all suffix evaluations as the quotient itself.

The trace norm ball in $L$ consists of $X=Y-Z\in L$ with $Y,Z$ positive semidefinite and $\operatorname{tr}(Y+Z)\le1$ for some $Y,Z$. Use the spectral positive and negative parts for necessity, the triangle inequality for sufficiency. Each branch preserves this bound. Semidefiniteness uses finitely many principal minors in real coordinates. Projection preserves semialgebraicity by Tarski–Seidenberg. The image under $P$ is therefore a compact, convex, centrally symmetric semialgebraic set with interior around zero and is invariant under both waits. Its gauge is the required norm.

This argument never needs uniform noise on unreachable states. It excludes even a sharp quantum read producing the same probabilities on the reachable set.

<!-- page -->

## 24.7 · Planar recurrence forces a periodic survivor

**Lemma.** For a finite set of real planar contractions of one norm with semialgebraic ball, joint spectral radius one implies some nonempty product has spectral radius one.

Suppose all products of positive length have spectral radius below one. At every length some product has norm one. Otherwise submultiplication in blocks gives exponential decay. Compactness of the sphere and finite branching give an infinite unit trajectory $x_{j+1}=T_jx_j$ by taking limits of attaining paths. Every intermediate point is unit. No two of them agree up to sign, since the intervening word would have eigenvalue $1$ or $-1$. A singular letter has image at most a line and can occur at most once. Discard these finitely many steps. The maximum absolute determinant of the remaining letters is some $d<1$.

The sphere lies in finitely many zero sets of nonconstant irreducible real polynomials. Factor the nontrivial polynomials in a Boolean description of the ball. Away from their zeros membership is locally constant. Assign one vanishing factor to each trajectory point. Delete a finite prefix after which every encountered transition triple $(P,T,Q)$ occurs infinitely often. Then
$$
 Q(Tx)=cP(x) \qquad(c\ne0)
$$
as polynomials. Indeed the two irreducible polynomials have infinitely many distinct common real zeros. Coprime plane polynomials have only finitely many common points by elimination or Bézout. A common complex factor would also give a common real factor by including its conjugate. Invertibility preserves irreducibility.

Thus a segment returning to any polynomial label maps its **whole** real zero set into itself. It is important here that the boundary description need only be semialgebraic. No assumption that the algebraic curves avoid the origin has been made.

<!-- page -->

## 24.8 · Collapse of a returning curve

Choose a recurrent label $P$ with a subsequence $x_{i_j}\to z$. Take products $W_j$ along the segments from $i_j$ to $i_{2j}$. Their lengths go to infinity. Passing to a subsequence in the compact contraction ball gives $W_j\to W$ with
$$
 Wz=z,\qquad |\det W_j|\le d^{i_{2j}-i_j},\qquad \det W=0.
$$
Hence $W$ has rank one with image the line through $z$. It maps $P=0$ into itself by continuity. That line cannot lie in $P=0$. Otherwise irreducibility makes $P$ a linear form through the origin, which could contain only two points of the unit sphere.

The line therefore has just finitely many zeros of $P$. Their preimages under $W$ are parallel affine lines covering the real zeros of $P$. One line contains infinitely many of the trajectory points labelled $P$. Restriction to that line vanishes identically, forcing $P$ itself to be affine linear. The line avoids zero. A finite word returning to this label maps $\{x:f x=1\}$ into itself. Thus $f W_j=f$ for that word, giving eigenvalue one. This contradicts strict spectral decay and proves the lemma.

**Conclusion.** On any two-dimensional predictive difference space of a finite quantum realization, either all wait products decay uniformly exponentially or one periodic schedule has a nondecaying mode. This is an implication about that observable quotient. A periodic survivor alone does not certify a quantum realization. The pair in 24.4 violates the implication. No additional finite hidden space can repair it. Classical stochastic models are included by their diagonal quantum representation. This disproof already works before the first move. Ignoring reset, remembering discarded information internally or changing the post-read disturbance cannot fix the first-round obstruction.
