# REP-001 — Operational reconstruction from reciprocal binary probabilities

**Owner:** operational_reconstruction. **Date:** 2026-12-11. **Evidence:** complete elementary proofs below, with a separate adversarial self-review; fresh independent audit is still to be supplied by the coordinator. **Write scope:** this file only.

This packet proves the operational ball characterization specified in the REP-001 contract, including a formulation that derives the common neutral state. It classifies repeatable binary instruments and affine reversibles on that operational state space and records exactly which histories are represented. It makes no claim of historical priority and no claim that these assumptions are absent from, or newly established for, the current Obelisk v6 baseline. The newly supplied `upload/ORIENTATION(2).md` was read during this task; comparison with the current `WALL.md`, `THEORY.md`, `OPEN.md`, and closed-route witnesses belongs to the coordinator's baseline reconciliation.

## 0. Frozen inputs and precise scope

The input bytes read for this packet were:

| Input | SHA-256 |
|---|---|
| `representation-research-1/target-contract.md` | `2dc2bd73dd18eabf15f9bb8bac76fc355d54cf4b6c4e6647e7d1f9433c3f3b5e` |
| `boundary-orthogonality-theorems.md` | `28b3e18c6b09f3f0ddc719361e41f5199eb6787866e6fc526b2667fba8beae54` |
| `orthogonality-cone-cylinder.md` | `6d52efda43014dce36dd98dec2567f8ac549a2b5be8cafb548a608d996e585dc` |
| `upload/ORIENTATION(2).md` | `0ce205d05bee12683e3dc8b4982ff83a8ca99e14187d51f9feb731f85785b971` |

The target contract identifies the preceding frozen archive by SHA-256 `aa121df9cf769185e9f89f522d857b5cbaf8876ee8e5650142e9e2a657fc964e`. That is ancestry metadata from the contract, not a claim that this route reopened every archive member. No predecessor file, canonical repository, or old proof was edited. No experiment or numerical search was run.

Three obligations were pursued: direct reconstruction with a specified neutral state; removal of that specified neutral state from the assumptions; and classification of sequential operations after reconstruction. The first uncertain steps were, respectively, descent of the reciprocal pairing through linear dependencies, removal of a possible null space in the uncentered construction, and uniqueness of the repeatable outcome face. All three are resolved below. Primary-source comparison confirms substantial overlap with established spin-factor reconstructions; exact priority is not asserted.

All state spaces in this note are finite-dimensional real compact convex sets, considered in their affine hulls. “Pure” means extreme. An effect is an affine function into `[0,1]`; its unique affine extension to the affine hull is understood. Affine structure describes probabilistic preparation mixtures. There is no initial metric, Hilbert space, operator algebra, cone angle, reversible transitivity, or assumed tomography.

## 1. The centered operational theorem

Let `Ω` affinely span an affine space `A`, let `P = ext Ω`, and suppose:

1. **Common midpoint.** A point `c` exists such that for every `p ∈ P`, the point `p̄ = 2c − p` is pure.
2. **Binary spectrality about that midpoint.** For every `x ∈ Ω`, some `p ∈ P` and `λ ∈ [0,1]` satisfy `x = λp + (1−λ)p̄`.
3. **Sharp affine tests.** Each `p ∈ P` has an affine effect `e_p` with `e_p(p)=1` and `e_p(p̄)=0`.
4. **Reciprocity.** For all pure `p,q`, `e_p(q)=e_q(p)`.

### Theorem 1 — Canonical ball and recovered pairing

These assumptions force positive affine dimension. Put `V=A−c`. There is a unique positive-definite symmetric bilinear form `g` on `V` such that

\[
g(p-c,q-c)=2e_p(q)-1\qquad(p,q\in P).
\tag{1.1}
\]

Moreover,

\[
\Omega=c+\{v\in V:g(v,v)\le1\},\qquad
P=c+\{v:g(v,v)=1\},
\tag{1.2}
\]

and for every `x ∈ Ω`,

\[
e_p(x)=\frac{1+g(p-c,x-c)}2.
\tag{1.3}
\]

The common midpoint, the complementary pure state, and the sharp test at each pure state are unique. The sharp tests separate all states. The converse holds for every nonzero finite-dimensional real inner-product space with its closed unit ball and the effects (1.3).

### Proof

**Step 1: the origin and spanning facts precede the pairing.** A complementary midpoint belongs to `Ω`, so `c∈Ω`. Affinity gives `e_p(c)=1/2`. In particular, no pure state equals `c`: otherwise its effect would have both values `1` and `1/2` there.

Write `K=Ω−c` and `S=P−c`. Spectrality says every `v∈K` is `s n` with `n∈S` and `s∈[−1,1]`. Hence `S` spans `V`, and `S=−S`. Choose a basis from `S`. Its symmetric convex hull lies in `K` and is a neighborhood of zero, so `c` is an interior point relative to `A`. This establishes interiority without using any recovered inner product.

For `n=p−c∈S`, define the real-linear functional

\[
f_n(v)=2e_p(c+v)-1.
\]

It is linear because `e_p(c)=1/2`. Its defining properties are

\[
f_n(n)=1,\quad f_n(-n)=-1,\quad
f_n(m)=f_m(n)\quad(n,m\in S).
\tag{1.4}
\]

**Step 2: reciprocity annihilates every dependency.** Suppose a finite relation `Σ_i a_i n_i=0` holds among members of `S`. For each `m∈S`,

\[
\Big(\sum_i a_i f_{n_i}\Big)(m)
=\sum_i a_i f_m(n_i)
=f_m\Big(\sum_i a_i n_i\Big)=0.
\]

Since `S` spans `V`, the functional `Σ_i a_i f_{n_i}` is zero on all `V`. Thus the rule `n↦f_n` extends uniquely to a linear map `J:V→V*`. Define

\[
g(v,w)=J(v)(w).
\]

This is bilinear, and reciprocity on the spanning set makes it symmetric. We have `g(n,n)=1` for every `n∈S`. No positive definiteness, tomography, or metric was used in this extension.

**Step 3: spectrality proves positive definiteness.** Let `v≠0`. Because zero is interior to `K`, some `ε>0` has `εv∈K`. By spectrality, `εv=s n` for a pure direction `n` and `s∈[−1,1]`. Since `v≠0`, `s≠0`. Therefore

\[
g(v,v)=s^2/\varepsilon^2>0.
\]

This is the step that excludes both indefinite and null directions. The positivity is not inferred merely from the pure values `g(n,n)=1`.

**Step 4: the entire unit ball is recovered.** Spectrality already gives `K⊂{g(v,v)≤1}`. Conversely, let `w` be any vector of `g`-norm one. Choose `ε>0` with `εw∈K`, and write `εw=s n`. Norms give `|s|=ε`, so `w=±n∈S`. Thus every unit vector is pure, and all its scalar multiples of norm at most one belong to `K`. This proves (1.2). Equation (1.3) is the definition of `J`.

**Step 5: uniqueness.** Values on `S×S` determine a bilinear form, since `S` spans `V`. If there were two centers of the compact body, composing their two central reflections would give a nonzero translation preserving the body; iteration would contradict boundedness. Complements are consequently fixed by `p̄=2c−p`.

To see uniqueness of the sharp effect, write any affine effect `f` on the recovered ball as `f(c+v)=α+g(a,v)`. Its range condition is

\[
\|a\|_g\le\alpha,\qquad \|a\|_g\le1-\alpha.
\tag{1.5}
\]

If `f(p)=1` and `f(p̄)=0`, adding and subtracting these equalities gives `α=1/2` and `g(a,p−c)=1/2`. Equation (1.5) and equality in Cauchy–Schwarz force `a=(p−c)/2`. Hence `f=e_p`.

Finally, if every `e_p` takes the same values at `x,y`, then `g(n,x−y)=0` for every `n∈S`; spanning and positive definiteness give `x=y`. Thus tomography follows. ∎

### Converse and boundary cases

Let `V` have dimension `d≥1` and positive-definite `g`. Its unit ball has pure states exactly the unit sphere. Set `c=0`, `p̄=−p`, and `e_p(v)=(1+g(p,v))/2`. Cauchy–Schwarz gives the probability range; endpoint sharpness and reciprocity are immediate. For `v≠0`, set `r=||v||`, `n=v/r`, and

\[
v=\frac{1+r}{2}n+\frac{1-r}{2}(-n).
\tag{1.6}
\]

At zero any antipodal pair with weights `1/2` works. This verifies every assumption.

For `d=1`, the model is the classical line-segment bit. For `d≥2`, nonneutral states have a unique unordered spectral pair and weights `(1±||v||)/2`; the neutral state has multiple antipodal decompositions. A singleton (`d=0`) does **not** satisfy the displayed binary axioms: its sole pure state would be its own complement, requiring one effect to be both zero and one there. A unary model can be included only by an explicit amended convention omitting nontrivial binary tests; its contrast space is zero-dimensional and it has no unit contrast or nontrivial contact construction.

### Consequences and redundancies, without a minimality claim

The proof also establishes the following points.

* `e_p̄=1−e_p`, first on pure states by reciprocity and the common midpoint, and then everywhere by affinity. This need not be a separate axiom.
* The bodies are strictly convex and have a unique supporting hyperplane at each boundary point. These properties follow from (1.2); they were not used as premises.
* A basis of pure directions is a finite tomographic set. If `n_i=p_i−c` is such a basis, the Gram matrix is `G_ij=2e_{p_i}(p_j)−1`. It is positive definite, and the coordinates of `x−c=Σ_j z_j n_j` solve `Gz=(2e_{p_i}(x)−1)_i`.
* The separate existence of a complement for every pure state is already included if spectrality is stated for **all** states as decomposition into pure pairs with the specified midpoint: a pure state must be an endpoint of its decomposition.
* The centered proof does not use the bounds `[0,1]` after endpoint normalization. If real-valued affine functions satisfy the other displayed assumptions, those bounds follow from the recovered ball and Cauchy–Schwarz. Keeping the bounds in the operational statement identifies the functions as observable probabilities.

These are precise redundancies. No independence or minimal-axiom classification is claimed.

## 2. Deriving the common neutral state from weaker frame data

The common midpoint need not be supplied. The following statement starts with pairwise distinguishability data and no center or assumed tomographic separation.

### Theorem 2 — Uncentered reciprocal binary spectrality

Let `Ω` be a finite-dimensional compact convex set. Suppose:

**U1.** For every pure `p`, an affine effect `e_p` satisfies `e_p(p)=1`.

**U2.** For all pure `p,q`, `e_p(q)=e_q(p)`.

**U3.** Every state `x`, including each pure state, has a representation

\[
x=\lambda p+(1-\lambda)q,\qquad
0\le\lambda\le1,\quad p,q\in P,\quad e_p(q)=0.
\tag{2.1}
\]

Then every zero-transition pair has the same midpoint `c`, each pure state has a unique zero-transition partner, and Theorem 1 applies. In particular, `Ω` is the ball of a uniquely recovered inner product, and the effects are tomographically separating.

The word “weaker” concerns the data supplied to the theorem: common midpoints and complementary effects are not assumed. The resulting class is equivalent to the centered class. This is not an independence theorem.

### Proof

**Step 1: homogenize only the affine structure.** Choose any temporary affine origin and write `x̂=(1,x)` in a real vector space `E` of dimension `dim Ω+1`. Let `u:E→ℝ` be its first-coordinate functional, and let `V=ker u`. Effects extend to real-linear functionals on `E`.

Pure state representatives span `E`, because pure states affinely span a finite-dimensional compact convex body. This last standard convex fact can equivalently be obtained from the finite-dimensional theorem that each state is a convex combination of extreme points; here U3 already gives those combinations with two terms.

Reciprocity supplies a unique symmetric bilinear form `B` on `E` with

\[
B(\widehat p,\widehat q)=e_p(q).
\tag{2.2}
\]

Indeed, for any relation `Σ_i a_i p̂_i=0`, evaluating `Σ_i a_i e_{p_i}` on a pure `q` gives `e_q(Σ_i a_i p̂_i)=0`. Pure representatives span `E`, so the functional vanishes identically. This is precisely the descent argument of Theorem 1, now before any centering. In the remaining proof hats are suppressed on normalized states.

**Step 2: every normalized quadratic value is known.** In a decomposition (2.1), U1 and U2 give

\[
B(x,x)=\lambda^2+(1-\lambda)^2\in[1/2,1].
\tag{2.3}
\]

Moreover,

\[
B(x,x)=1\quad\Longleftrightarrow\quad x\text{ is pure}.
\tag{2.4}
\]

For a pure state this is U1. Conversely, (2.3) equals one only when `λ=0` or `1`, so `x` is a pure endpoint. Zero-transition endpoints are distinct, since `e_p(p)=1`.

The axioms exclude a singleton. Choose an interior state `x`; its spectral weights are strictly between zero and one. If an open chord in a convex body contains an interior point, every point of that open chord is interior: express any other such point as a mixture with positive weight on the interior point and the appropriate endpoint. Consequently, the spectral midpoint

\[
c=(p_0+q_0)/2
\tag{2.5}
\]

of this interior state's pair is itself interior.

**Step 3: minimization gives a positive-semidefinite form, not yet a metric.** Equation (2.3) shows that `B(c,c)=1/2` is a global minimum on `Ω`. For each `v∈V`, the points `c+tv` belong to `Ω` for sufficiently small positive and negative `t`. Expanding their quadratic values gives

\[
B(c,v)=0,\qquad G(v,v):=B(v,v)\ge0.
\tag{2.6}
\]

Thus `G=B|_{V×V}` is positive semidefinite. Every pure state satisfies

\[
G(p-c,p-c)=1/2,
\tag{2.7}
\]

and for normalized states,

\[
B(x,y)=\frac12+G(x-c,y-c).
\tag{2.8}
\]

A null vector of a positive-semidefinite bilinear form pairs to zero with every vector, as follows by requiring `G(z+tv,z+tv)≥0` for every real `t`. We use this elementary fact without quotienting the operational state space.

**Step 4: pure endpoints cannot hide in the null space.** If pure states `p,r` satisfy `e_p(r)=1`, then

\[
B\left(\frac{p+r}{2},\frac{p+r}{2}\right)=1.
\]

By (2.4) their midpoint is pure; extremality forces `p=r`. Hence

\[
e_p(r)=1\quad\Longleftrightarrow\quad p=r.
\tag{2.9}
\]

If `e_p(q)=0`, equations (2.7)–(2.8) imply

\[
G\big((p-c)+(q-c),(p-c)+(q-c)\big)=0.
\tag{2.10}
\]

Two zero-transition partners `q,r` of `p` therefore have null difference. Equations (2.7)–(2.8) then give `e_q(r)=1`, so (2.9) makes `q=r`. Thus partners are unique even before positive definiteness has been proved.

**Step 5: all spectral midpoints are actually equal.** Let `c′` be any zero-transition midpoint. Equation (2.3) gives `B(c′,c′)=1/2`; by (2.8), `z=c′−c` is a null vector for `G`.

Fix the pair `p_0,q_0` in (2.5), and put

\[
y=\frac{p_0+c'}2.
\]

Using (2.7), nullity of `z`, and (2.8), we get

\[
B(y,y)=\frac12+G\left(\frac{p_0-c+z}{2},\frac{p_0-c+z}{2}\right)
=\frac58.
\tag{2.11}
\]

Take a U3 decomposition `y=λr+(1−λ)s`, with `e_r(s)=0`, and interchange the endpoints if needed so `λ≥1/2`. Equations (2.3) and (2.11) force `λ=3/4`. Let `a=p_0−c`, `b=r−c`, and `d=s−c`. By (2.10), `b+d` is null. Comparing the two expressions for `y−c`, and pairing with `a`, yields

\[
\frac14
=G(a,y-c)
=\frac34G(a,b)+\frac14G(a,d)
=\frac12G(a,b).
\]

Thus `G(a,b)=1/2`, so `e_{p_0}(r)=1` by (2.8). Equation (2.9) gives `r=p_0`. Uniqueness of the zero-transition partner gives `s=q_0`. Consequently

\[
\frac{p_0+c'}2=y=\frac34p_0+\frac14q_0
=\frac{p_0+c}{2},
\]

which proves `c′=c`.

**Step 6: finish without assuming tomography.** Every pure state occurs as an endpoint in a U3 decomposition of itself and hence has its unique partner. Step 5 puts all those midpoints at `c`; U3 is exactly binary spectrality about `c`. The remaining centered hypotheses already hold. Theorem 1 now proves positive definiteness, full-ball equality, uniqueness, and tomography.

The recovered inner product is explicitly `g=2G`. In these canonical coordinates the previously constructed homogeneous form is

\[
B((t,v),(s,w))=\frac12\big(ts+g(v,w)\big).
\tag{2.12}
\]

It is therefore positive definite on all `E`, although that fact was deliberately not assumed in Steps 1–5. ∎

### What is and is not assumed in Theorem 2

The zero relation in U3 refers to the assigned effect `e_p`, not merely to the existence of an unrelated distinguishing effect. Affinity of that assignment and reciprocity link the chosen frame data globally. Replacing U3 by an unrelated notion of pair distinguishability requires a separate comparison theorem; it is not silently included here.

No a priori equality `e_p+e_q=1`, common frame midpoint, uniqueness of sharp tests, smoothness, strict convexity, or separation of states was used. All are consequences. As in Theorem 1, the proof also works for real affine functions satisfying the numerical endpoint and reciprocity conditions; the probability bounds then follow from the conclusion. This observation does not establish minimality of the remaining assumptions.

## 3. Effects, distinguishability, and reversible maps

Use the canonical coordinates `Ω={v:||v||_g≤1}`, with neutral state zero. A general affine functional is

\[
f(v)=\alpha+g(a,v).
\]

It is an effect precisely when

\[
\|a\|_g\le\min\{\alpha,1-\alpha\}.
\tag{3.1}
\]

This follows by maximizing and minimizing over the ball. The inequality classifies all **mathematically possible** affine effects; it does not declare every such effect operationally available. If randomized choices of available tests and constant outcomes are permitted, they generate every such effect, since for `a≠0`, `r=||a||`, `n=a/r`,

\[
f=2r\,e_n+(\alpha-r)\,1+(1-\alpha-r)\,0,
\tag{3.2}
\]

and all three weights are nonnegative and sum to one. The case `a=0` is a randomized constant outcome.

If an effect has value one at a pure `p` and zero at a pure `q`, its full range has width one. By (3.1), `||a||≤1/2`, while

\[
1=g(a,p-q)\le\|a\|\,\|p-q\|\le\frac12\cdot2.
\]

Equality throughout forces `q=−p`, `α=1/2`, and `a=p/2`. Thus all perfectly distinguishable pure pairs are antipodes, and their sharp test is unique. No measurement made from affine effects can perfectly distinguish three different pure states: an effect selecting the first would have to vanish at both others, although its zero face has only one point. The declared sharp tests attain capacity two.

### Proposition 3 — Affine reversibles

The affine automorphism group of the full state body is exactly `O(V,g)` in centered coordinates. Indeed, an affine automorphism sends the unique center to itself and hence is linear after centering. It maps the unit ball onto itself, so preserves its norm; polarization then gives preservation of `g`. Conversely every `g`-orthogonal map preserves the ball.

Its action is covariant:

\[
e_{Rp}(Rv)=e_p(v).
\tag{3.3}
\]

The actual group of physically declared reversible operations may be any specified subgroup of this group. The theorem does not manufacture operational access to every mathematical automorphism, or impose connectedness or an orientation choice.

### Uniqueness up to isometry

Suppose another affine representation has neutral state zero, has its full accessible state body equal to a real inner-product unit ball, and preserves the assigned pure transition probabilities. Its linear part `L` satisfies `g′(Ln,Lm)=g(n,m)` on all pure directions and hence on all `V×V`. If the representation is onto that ball, `L` is an isometric isomorphism. If it embeds into a larger space, it is an isometry onto its span; inaccessible additional dimensions are not fixed by the operational probabilities. This is a uniqueness statement for the recovered real boundary geometry, not uniqueness of a complex-operator dilation or internal realization.

## 4. Homogenization and repeatable affine binary instruments

Let

\[
E=\mathbb R\oplus V,\qquad
\widehat v=(1,v),\qquad u(t,w)=t.
\]

The positive cone of unnormalized states is defined by homogenizing preparation weights:

\[
C=\{s\widehat v:s\ge0,\ v\in\Omega\}
=\{(t,w):t\ge\|w\|_g\}.
\tag{4.1}
\]

The subnormalized states are its slice `0≤u≤1`, and zero is the only cone element of weight zero. A subnormalized outcome map is an affine map `T:Ω→C` with output weights at most one; it has a unique real-linear extension to `E`, positive on `C`. Its outcome probability is `uT(v̂)`. A binary instrument consists of two such maps whose probabilities sum to one.

For a unit direction `n`, let `a∈{+1,−1}` and define

\[
E_{a,n}(t,w)=\frac{t+a\,g(n,w)}2,
\qquad \widehat p_{a,n}=(1,an).
\tag{4.2}
\]

Here `E_{a,n}(v̂)=e_{an}(v)`.

### Theorem 4 — Repeatability forces the boundary update

Suppose a binary instrument has outcome effects `E_{+,n}` and `E_{−,n}`. Assume **outcome repeatability**: whenever outcome `a` has positive probability, immediately repeating the same test on its normalized output gives `a` with probability one. Then each outcome map is necessarily

\[
\boxed{T_{a,n}(z)=E_{a,n}(z)\,\widehat p_{a,n}.}
\tag{4.3}
\]

Conversely, these maps form a positive, normalized, repeatable binary instrument.

### Proof

For normalized input `v`, let `λ=E_{a,n}(v̂)`. If `λ=0`, the output has weight zero and is zero. If `λ>0`, its normalized output `w` lies in the face

\[
F_{a,n}=\{w\in\Omega:e_{an}(w)=1\}
=\{an\}.
\]

The last equality follows from equality in Cauchy–Schwarz on the unit ball. Hence the output is `λ(1,an)`. This proves (4.3) on all normalized states, and affine spanning proves it on `E`. Positivity, the effect formula, and repeatability of (4.3) are immediate; the two output weights sum to `u(z)`. ∎

In particular,

\[
T_{a,n}^2=T_{a,n},\qquad T_{-a,n}T_{a,n}=0,
\tag{4.4}
\]

and discarding the outcome gives the affine channel

\[
\Phi_n(t,w)=\sum_aT_{a,n}(t,w)
=(t,g(n,w)n).
\tag{4.5}
\]

Thus the normalized output of each nonzero branch is forced to be the corresponding pure boundary state. No choice of disturbance remains on this operational state space.

More generally, this classifies **all nontrivial outcome-repeatable affine binary instruments** on the ball: if both outcomes occur for some inputs, repeatability makes the first effect attain one and zero somewhere. Equation (3.1) then forces it to be one of the sharp effects `e_n`, and Theorem 4 applies. In the degenerate deterministic case `f≡1` or `f≡0`, the sole nonzero branch may be any normalized affine channel; its outcome repeats automatically and its state update need not be idempotent. This distinguishes outcome repeatability from imposing idempotence as a separate definition.

The hypothesis is about maps on the declared operational state space. If different internal states with the same displayed boundary label produce different later accessible probabilities, that label is not the `Ω` state used here. An instrument on a larger internal space can preserve or transform internal information while inducing (4.3) on the boundary quotient. Conversely, if it does not descend to a well-defined affine map on `Ω`, Theorem 4 cannot be applied to it. This is an exact domain condition, not a general claim about any concrete substrate.

## 5. Every finite adaptive history in the generated operational class

Let the initial normalized state be `v∈Ω`. Allow the following declared operations: preparation mixtures, the repeatable instruments (4.3), any selected affine reversibles, classical randomized control, and classical feed-forward of recorded outcomes. Their full finite-history laws are determined by `g`.

For fixed settings and reversibles, let `R_0` act before the first test. After outcome `a_{j−1}` at setting `n_{j−1}`, let `R_{j−1}` act before the next test `n_j`. Then

\[
\begin{aligned}
\Pr(a_1,\ldots,a_k\mid v)
={}&\frac{1+a_1g(n_1,R_0v)}2\\
&\times\prod_{j=2}^k
\frac{1+a_ja_{j-1}g(n_j,R_{j-1}n_{j-1})}2.
\end{aligned}
\tag{5.1}
\]

The proof is induction. The first factor is the first effect. Each positive-probability branch ends at state `a_{j−1}n_{j−1}`; the reversible sends it to `a_{j−1}R_{j−1}n_{j−1}`, and evaluating the next effect gives the displayed factor. If a factor is zero, the whole branch is zero and no conditional state on that branch is required.

The formula remains valid for adaptive deterministic settings: at step `j`, substitute the setting and reversible actually chosen as functions of the previous record `(a_1,…,a_{j−1})`. For a randomized controller, condition on its classical random choices and average, or multiply by its branch-selection probabilities in the corresponding decision tree. Marginal probabilities, coarse-grained outcomes, and finite stopping rules are sums of the resulting leaf probabilities. The proof applies to each finite tree without a fixed horizon restriction.

Equivalently, every branch weight is

\[
u\,T_{a_k,n_k}R_{k-1}\cdots T_{a_1,n_1}R_0\widehat v,
\tag{5.2}
\]

where each reversible is homogenized as `(t,w)↦(t,Rw)`. The conditional postmeasurement state depends only on the latest setting and outcome; a controller's selection of the next setting may retain the entire previous record. No claim that the full controlled process has a two-state memory follows.

A probability-preserving affine representation that intertwines the generators preserves (5.2), hence all these finite and adaptive histories exactly. This includes arbitrary classical mixtures and discarded outcomes. It does not establish a tensor-product composition rule, identify hidden internal states, or automatically include undeclared transformations. Infinite histories can be specified from consistent prefix laws under usual measurability assumptions, but no such measure-theoretic extension is needed for this finite-protocol theorem.

For the two-test case without an intervening reversible, the conditional binary entropy is `h₂((1+g(n,m))/2)`. It equals one bit precisely when `g(n,m)=0`. This is a Shannon entropy statement about the specified outcomes; it is not by itself a thermodynamic or von Neumann entropy identity.

## 6. The cone, positive pairing, and conditional cylinder consequence

The homogenized state cone (4.1) is exactly the Lorentz cone in the recovered metric. Define

\[
Q((t,v),(s,w))=ts+g(v,w).
\tag{6.1}
\]

It is positive definite. The normalization `u(1,0)=1` fixes the neutral unit `e=(1,0)`; a unit contrast `(0,n)` is `Q`-orthogonal to `e` and has the same `Q`-norm one. The cone is self-dual for `Q`: if `t≥||v||` and `s≥||w||`, then `ts+g(v,w)≥ts−||v||||w||≥0`; conversely, testing a dual-positive vector against `(1,0)` and against `(1,−v/||v||)` yields `t≥||v||`.

For the uncentered reconstruction, `Q=2B` by (2.12), so this extension of the contrast pairing is also fixed by the transition-probability normalization. A boundary ray `(1,n)=e+(0,n)` has angle `45°` to those two axes in `Q`. The indefinite quadratic form `t²−g(v,v)` defines the cone's null boundary but is not the positive pairing in which the orthogonality and angle are being measured.

The cone determines none of the following actions merely by existing. To obtain the specific normalized two-contact construction, explicitly choose:

1. the normalized input section `t=1`;
2. a nonnegative parameter `h` interpreted algebraically as removal of `h` copies of the neutral element;
3. the residual `(1−h,v)` and the positivity test that it belong to `C`;
4. at fixed contrast direction, two independently checked boundary contacts, one changing only the contrast magnitude and one changing only `h`;
5. if desired, the exterior and strict-top conventions stated below.

With these choices, residual positivity is exactly

\[
\|v\|_g\le1-h.
\tag{6.2}
\]

Fix a unit direction `n` and write `v=rn`, `r≥0`. The truncated positive boundary has `r=1−h`, `0≤h≤1`. The two contacts of a putative point `(rn,h)` are

\[
((1-h)n,h),\qquad (rn,1-r).
\tag{6.3}
\]

The first lies on that truncated boundary exactly when `0≤h≤1`; the second does so exactly when `0≤r≤1`. Requiring their independent admissibility therefore yields

\[
\boxed{\{v:\|v\|_g\le1\}\times[0,1].}
\tag{6.4}
\]

This is the normalized cylindrical envelope. In contrast dimension two it is an ordinary solid circular cylinder; in general it is a ball times an interval. Restricting to exterior cells and excluding the top gives

\[
0\le h<1,\qquad 1-h\le\|v\|_g\le1.
\tag{6.5}
\]

For such a cell, let `d=r+h−1≥0`. The changes from the two contact residuals to its residual are `d(0,n)` and `−d(1,0)`, respectively. They have equal `Q`-norm and are orthogonal. The contact residuals themselves are `(1−h)(1,n)` and `r(1,n)`, on the **same** positive ray.

At zero contrast, a direction is not determined; the directional contact rule therefore needs a convention there. Formula (6.5) avoids that ambiguity, and the product envelope (6.4) has an unambiguous closure. Equivalently, the orthogonal projections of the truncated cone `0≤t≤1, ||v||≤t` onto its neutral and contrast components have ranges `[0,1]e` and the unit ball; the smallest product of those ranges is the same envelope. Selecting this independent-component closure is an additional rule.

These contact maps are not derived repeatable instruments. In particular, for fixed `h>0`, the map sending every normalized state `(1,v)` to `(1−h,v)` is not positive on the whole ball: it fails positivity for every pure `v`. Neutral subtraction can therefore be a restricted admissibility calculation, but it is not a globally allowed positive state transformation merely by virtue of the reconstruction. This precisely separates the cone theorem from the extra operational meaning of the two contacts.

## 7. Prior-art overlap and present baseline limit

The mathematical target is in an established family. Niestegge's *Non-symmetric transition probability in generalized qubit models*, arXiv:2208.07135v1, Theorem 7.1, proves that symmetric transition probabilities characterize the Hilbert case among generalized spin factors. Theorem 9.1(iv) obtains a spin factor from an order-unit formulation with atomic binary spectral decompositions and symmetric transitions; Theorem 9.2 relates its state bodies to smooth strictly convex compact sets. Our initial assumptions concern affine state decompositions and assigned reciprocal effects, so an exact hypothesis translation is required before identifying the statements. The proofs here supply that translation to a ball directly, including smoothness, rather than citing the external theorem as an unexplained leaf. The recovered object and basic symmetry-to-Hilbert mechanism substantially overlap this prior work.

Primary text inspected: [Niestegge, arXiv:2208.07135v1, Sections 7 and 9](https://arxiv.org/html/2208.07135v1).

Barnum and Hilgert's *Strongly symmetric spectral convex bodies are Jordan algebra state spaces*, arXiv:1904.03753v1, Theorem 6.1 and Appendix A, prove that strongly symmetric spectral bodies of maximal frame size two are balls. Their route assumes transitivity on ordered distinguishable frames; this packet instead assumes reciprocity for a globally affine sharp-effect assignment. Once the ball has been reconstructed, its full mathematical automorphism group has the strong symmetry property. That does not force the physically declared reversible subgroup to act transitively.

Primary text inspected: [Barnum and Hilgert, arXiv:1904.03753v1, Theorem 6.1 and Appendix A](https://arxiv.org/html/1904.03753v1).

The uploaded current orientation reports kernel-checked information-to-Clifford, chart, cone, and other results in Obelisk v6. Those statements prevent treating the older local synthesis as a complete description of that current baseline. This packet makes no claim that the operational assumptions above are a missing theorem of v6; that requires exact comparison with the current theorem signatures and closed routes. It also makes no new claim about SymTFT, spacetime, empirical agent behavior, an implementation advantage, or a universal entropy law.

## 8. Adversarial self-review and handoff

The following potential circularities were checked in the written proof.

| Risk | Resolution |
|---|---|
| Defining a pairing on pure labels might ignore linear dependencies. | Sections 1 and 2 annihilate every finite dependence before defining the bilinear form. |
| Pure diagonal values might be mistaken for positive definiteness. | Section 1 uses interiority and radial spectrality on every direction. Section 2 first obtains only semidefiniteness and removes its null space separately. |
| A supplied neutral state might be silently assumed interior. | The centered proof puts a spanning symmetric crosspolytope inside the body. The uncentered proof uses an interior spectral chord. |
| State tomography might be used to identify equal frame midpoints. | Section 2 proves equality using the `3/4,1/4` decomposition of `(p+c′)/2`; tomography appears only afterward. |
| Sharpness might already assume singleton outcome faces. | Only endpoint values are assumed. Singleton faces follow from the ball, and in the uncentered argument pure transition value one is analyzed explicitly. |
| Positive zero-probability outputs could be left unconstrained. | The homogenized cone contains no nonzero element of weight zero. |
| “All reversibles” might declare unattested physical operations. | Proposition 3 classifies mathematical automorphisms and retains the declared subgroup as separate data. |
| A finite history calculation might ignore adaptive controls. | Section 5 substitutes branch-dependent generators in each finite decision tree. |
| Cone geometry might already imply the contact protocol. | Section 6 lists the extra choices and demonstrates that neutral subtraction is not a global positive map. |
| “Metric-free” might hide an initial metric in compactness. | Only finite-dimensional affine topology is used until the pairing is constructed. No physical or spatial metric is chosen. |
| The trivial system might satisfy contradictory binary endpoint conditions. | The zero-dimensional singleton is explicitly excluded by the axioms and described only under an amended unary convention. |

**Resolved within this packet:** centered and uncentered ball reconstruction; uniqueness and converse; derived tomography and complementary effects; classification of affine reversibles and repeatable binary instruments; every finite adaptive history in the declared generated class; the Lorentz cone; the cylinder under explicit contact choices.

**Outside this route's established conclusion:** class membership of a particular current Obelisk operational model; comparison with current v6 theorem signatures and closed witnesses; operator realization and its internal degrees of freedom; gluing separately specified contexts; independent parallel composites; physical implementation of neutral subtraction/contact actions; infinite-dimensional extensions. The corresponding coordinator and sibling packets own these comparisons or composition questions. None is evidence against the proved characterization.

**Review status:** complete proof and adversarial self-review, not yet a fresh independent fixed-revision audit. The final byte hash is supplied to the coordinator outside this file, avoiding a self-referential hash. No extension beyond the assigned obligations was started after the current orientation arrived.
