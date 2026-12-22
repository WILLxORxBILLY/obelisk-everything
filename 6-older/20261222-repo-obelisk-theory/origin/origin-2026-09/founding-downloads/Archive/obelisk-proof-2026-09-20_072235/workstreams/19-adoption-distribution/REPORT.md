# L2 distributional layer: typed adoption states, sufficiency, clustering, and dynamical non-entailment

**Workstream:** 19-adoption-distribution  
**Version boundary:** frozen author contract dated 2026-09-20  
**Status:** rigorous parametric extension with exact finite checks; no empirical calibration claimed

## 0. Result

The omitted L2 layer can be closed as a **distribution-valued, application-parameterized state** without choosing the earlier assistant's proposed mean or any numerical adoption scale.

The central object is a probability law on admissible joint adoption patterns. Its one-belief marginals, joint co-adoption structure, and network-relative edge structure are different derived objects. Dispersion requires a declared scale or dissimilarity; social clustering additionally requires relational data. Gap, effort, and sentiment remain separately typed state coordinates.

This report proves:

1. an inhabited finite discrete admissible-pattern space admits adoption laws, and a non-point-mass law exists exactly when at least two patterns are available; these laws coexist with the existing semantic-region and outer-scaffold constructions;
2. a declared scalar is sufficient for a declared interaction law exactly when that law is constant on the scalar's fibers;
3. for a finite pattern space and a linear population response, a mean is sufficient for all distributions exactly when the individual response is affine in the selected score;
4. a genuinely binary one-belief marginal is determined by its mean, while multiple beliefs, graded adoption, and network placement retain information not fixed by that mean;
5. exact same-mean, same-marginal/different-joint, and same-marginal/different-network-clustering counterexamples;
6. adoption distributions alone imply no universal growth/decay direction. A direction follows only after an application supplies a signed coupling, and the precise matched-state comparative result is stated below.

These are mathematical representation, existence, sufficiency, and non-entailment results. They do not validate an adoption instrument, select a population, infer school boundaries, or establish an empirical social law.

---

## 1. Provenance and claim status

### 1.1 Author commitments preserved `[AS]`

The controlling contract and source turns commit the current formalization to the following boundaries.

- L2 is associated with **adoption distribution**; dispersion and clustering are to be preservable rather than silently replaced by a mean (`SOURCE_CONTRACT.md:24`; recovered `part-05.txt:250–252`).
- Adoption is not to be defined by morale or material progress. The source distinguishes operative adoption from enthusiasm, professed allegiance, effort, and progress (`part-05.txt:240–248`).
- Discrete beliefs may occur in one or more schools and may interact with the scaffold or not. Individually nonrejected beliefs need not be jointly compatible (`SOURCE_CONTRACT.md:16,23`).
- Growth and decay are gap shrinkage and expansion. Which measurements and belief-to-surface dynamics apply is application-dependent; no universal application-independent causal update rule is required (`SOURCE_CONTRACT.md:15,17`).
- The ideal remains approachable and unoccupied in the selected model. Neither an exhausted-work phase nor arrival at zero is a mandatory stage (`SOURCE_CONTRACT.md:14–18,45`).

The user's historical T111 statement proposed a conditional empirical direction when productive work is exhausted. It is preserved here as a **candidate conditional hypothesis**, not promoted to a theorem and not made a required phase. T112's explanation of that direction and its preference for a mean were assistant suggestions, not author-ratified measurement or mechanism.

### 1.2 Added representations `[REP-ED]`

Everything in the following list is supplied by this report so that exact theorems can be stated. None is attributed to the author:

- a sampled population probability space and sampling weights;
- measurable per-belief adoption state spaces and active/inactive maps;
- a probability law on a finite observed joint-pattern space;
- optional numerical score maps, means, variances, dissimilarities, kernels, and network weights;
- the fiber criterion for sufficiency and the selected interaction functionals;
- all numerical values in the counterexamples;
- a multiplicative positive-gap dynamical interface used to prove non-entailment;
- any monotonicity or sign assumption connecting an adoption functional to gap velocity.

In particular, the values `0`, `1/2`, and `1` below are exact counterexample coordinates, not a proposed adoption instrument.

### 1.3 Empirical inputs left open `[EMP-OPEN]`

An application must still specify the population, time window, evidence of adoption, missing-data rule, sampling weights, adoption categories or measurement scale, school grouping if an aggregate needs it, network or subgroup relation if relational clustering is claimed, and the belief-to-scaffold transition law. Mathematics here proves consequences after such choices; it does not establish those choices.

---

## 2. Typed L2 state

### Definition D1 — admissible joint adoption pattern `[REP-ED; compatible with AS]`

Let `B` be the finite or countable set of discrete belief tokens and let

\[
 \varnothing\in\mathcal C\subseteq[B]^{<\omega}
\]

be the existing downward-closed family of jointly nonrejected finite packages. Fix a **finite observed panel** `F⊂B`; this avoids pretending that every conceivable belief has been measured.

For each `b∈F`, choose a measurable adoption state space `(A_b,\mathcal A_b)` and a measurable activity map

\[
 \alpha_b:A_b\to\{0,1\}.
\]

The value can be binary, ordinal, categorical, continuous, or missingness-augmented. No common numerical scale is presumed. Put

\[
 Z_F:=\prod_{b\in F}A_b,
 \qquad
 \operatorname{act}(z):=\{b\in F:\alpha_b(z_b)=1\},
\]

and define the admissible pattern space

\[
 Z_{\mathcal C,F}:=\{z\in Z_F:\operatorname{act}(z)\in\mathcal C\}.
 \tag{D1}
\]

Requiring the active package to belong to `C` is one conservative interface with the existing nonrejection model. An application that measures professed adoption even of mutually incompatible beliefs may instead keep the full product `Z_F` and record compatibility as a separate predicate; that alternative should not be silently conflated with (D1).

The chosen pattern space must be measurable and inhabited. For a finite panel, measurability follows from measurable activity maps and the finite Boolean pattern partition. Availability of an inactive state for every belief is one sufficient condition for inhabitation because the empty package is compatible. Nonemptiness of the compatibility family alone does not guarantee a non-point-mass observation law: a singleton admissible pattern space forces its unique point mass. For finite discrete pattern spaces, at least two patterns are necessary and sufficient for nondegeneracy. This parent correction supersedes the original overbroad result summary; the original report is retained in diagnostics/19-report-before-nondegeneracy-fix.md.

### Definition D2 — L2 distribution and its three levels

Let `(I,\mathcal I,\pi)` be a probability space of sampled participants or weighted units, and let

\[
 A_t:I\to Z_{\mathcal C,F}
\]

be the time-`t` adoption-pattern observation. Define the **L2 joint pattern law**

\[
 P_t:=(A_t)_\#\pi\in\mathsf{Prob}(Z_{\mathcal C,F}).
 \tag{D2}
\]

This yields three distinct objects.

1. **One-point, one-belief distribution.** For `b∈F`,
   \[
   P_{b,t}:=(\operatorname{pr}_b)_\#P_t\in\mathsf{Prob}(A_b).
   \]
   It describes a randomly sampled unit's state for one belief.
2. **Joint belief-pattern distribution.** `P_t` itself records dependence among beliefs within sampled units. The family of one-belief marginals generally does not determine it.
3. **Social-network clustering.** If an application supplies a symmetric measurable network weight `W:I\times I\to[0,\infty)` with positive finite total edge weight, define the edge law
   \[
   Q_t^W:= (A_t,A_t)_\#\left(\frac{W(i,j)\,d\pi(i)d\pi(j)}{\int W\,d(\pi\otimes\pi)}\right).
   \tag{D3}
   \]
   This is a distribution on **related pairs**. It is not recoverable from `P_t` without assumptions connecting network placement to adoption.

Thus “clustering” must name its level. Concentration or multiple modes of `P_{b,t}` is one-point distributional shape; co-adoption dependence lies in `P_t`; homophily, assortativity, connected components, or local pockets lie in `(W,A_t)` and `Q_t^W`.

### Optional summaries, not the L2 object

After supplying a measurable score `s_b:A_b→R` with the required integrability, an application may compute

\[
 m_b(P_t)=\int s_b(z_b)\,dP_t(z),\qquad
 v_b(P_t)=\int(s_b(z_b)-m_b)^2\,dP_t(z).
\]

A median requires an order; a mode requires a declared categorical or density convention; a dispersion functional requires a score or dissimilarity; multimodality depends on topology/binning/density choices. None exists canonically for arbitrary `A_b`. A mean does **not** assume normality, but treating it as sufficient can discard relevant information.

### Full model state and non-coercion

A typed application state may be written

\[
 \mathfrak S_t=(P_t,Q_t^W,\Omega_t,E_t,H_t,\sigma_t,\mu_t),
 \tag{D4}
\]

where:

- `P_t` is the adoption-pattern law;
- `Q_t^W` is optional relational edge data;
- `Ω_t` (or a declared scalar `q_t>0`) is the geometric residual gap;
- `E_t` is effort/resource allocation;
- `H_t` is sentiment/morale;
- `σ_t` is the existing semantic-content representation;
- `μ_t` is the existing outer-scaffold marker/contact representation.

There is no implicit cast among these coordinates. In particular, high adoption is not a small gap, effort is not adoption, and positive sentiment is not adoption. Any map among them is a separately declared measurement or transition law.

---

## 3. Nonvacuous joint existence

### Theorem DEX — canonical realization and scaffold compatibility

**Statement.** Let `(B,C)` be any nonempty compatibility complex, let `F⊂B` be finite, and suppose each active package used below has at least one representing point in `Z_{C,F}`. For every probability law `P` on `Z_{C,F}` there is a population probability space and adoption map whose pushforward is exactly `P`. If `P` has finite rational weights, a finite equally weighted population realizes it. This adoption layer can be combined by Cartesian product with every already-constructed positive-gap scaffold/content/contact state without changing either component's defining equations.

**Proof.** Take `I=Z_{C,F}`, `π=P`, and `A(i)=i`. Then `A_#π=P` by the definition of pushforward. If the support weights are `n_z/N`, use `N` equally weighted individuals and assign exactly `n_z` of them pattern `z`.

For composition, let `G` denote any existing scaffold state containing a positive residual state, semantic map, and contact map. The pair `(A,G)` lies in the Cartesian product of the adoption-state space and scaffold-state space. The compatibility condition in (D1) concerns only `A`; the scaffold equations concern only `G`. Hence both sets of constraints hold simultaneously. No equality between an adoption value, a semantic region, and a scaffold point is introduced. ∎

### Explicit nondegenerate witness

Use the existing compatibility complex

\[
 \mathcal C=\{\varnothing,\{p\},\{n\},\{r\},\{p,r\},\{n,r\}\}.
\]

Take four equally weighted people with active packages

\[
 \{p,r\},\quad\{p\},\quad\{n,r\},\quad\{n\}.
 \tag{W1}
\]

Every package belongs to `C`; each of `p,n,r` has marginal adoption `1/2`; and `p,n` are never jointly active. Pair this with any positive homothetic scaffold gap, for example `q(t)=e^{-t}>0`, the semantic regions from SC1–SC3, rotating marker paths from SC4, arbitrary separately typed effort and sentiment, and any zero/nonzero contact gates. This is a non-point-mass adoption law, a nontrivial compatibility structure, literal marker movement under the selected construction, and an unattained positive gap in one model. Adoption does not force scaffold movement because no such bridge was assumed.

---

## 4. Exactly when a scalar is sufficient

### Definition D3 — sufficiency for a selected law

Let `\mathcal P` be a declared class of adoption/network states, let `S:\mathcal P→R` be a scalar summary, and let `L:\mathcal P→Y` be a selected interaction law or law input. Say that `S` is **sufficient for `L` on `P`** when there is a function `\ell:S(\mathcal P)→Y` such that

\[
 L=\ell\circ S.
 \tag{S1}
\]

This is functional sufficiency, not statistical sufficiency for an unknown parameter.

### Theorem DS1 — complete fiber criterion

For arbitrary `S` and `L`, `S` is sufficient for `L` exactly when

\[
 S(P)=S(P')\Longrightarrow L(P)=L(P')
 \quad\text{for all }P,P'\in\mathcal P.
 \tag{S2}
\]

**Proof.** If (S1) holds, equal scalar values have equal images under `ℓ`. Conversely, if (S2) holds, define `ℓ(s)=L(P)` for any `P` with `S(P)=s`; (S2) makes this well-defined. ∎

This criterion prevents two opposite mistakes. A familiar mean is not automatically sufficient; but neither is every scalar automatically lossy, since a deliberately chosen scalar could encode the entire finite state. Sufficiency is always relative to the declared summary, state class, and interaction law.

### Theorem DS2 — mean sufficiency for a linear population response

Let `Z={z_1,…,z_N}` be a finite nonempty adoption-pattern space. Choose a numerical score `s:Z→R` and an individual interaction contribution `h:Z→R`. For `P∈Prob(Z)`, define

\[
 M_s(P)=\sum_zP(z)s(z),\qquad
 L_h(P)=\sum_zP(z)h(z).
\]

Then `M_s` is sufficient for `L_h` over **all** probability laws on `Z` if and only if there exist `a,b∈R` such that

\[
 h(z)=a+b\,s(z)\qquad\text{for every }z\in Z.
 \tag{S3}
\]

**Proof.** If (S3) holds, `L_h(P)=a+bM_s(P)`.

Conversely, sufficiency gives `L_h(P)=φ(M_s(P))`. Dirac laws first show that equal score values must have equal `h` values. Let `u=min s(Z)` and `v=max s(Z)`. If `u=v`, every law has the same mean, so sufficiency forces `h` constant, which is (S3) with `b=0`. If `u<v`, choose points attaining `u,v`. For every `x∈[u,v]`, the mixture with weights `(v-x)/(v-u)` and `(x-u)/(v-u)` has score mean `x`, so

\[
 φ(x)=\frac{v-x}{v-u}φ(u)+\frac{x-u}{v-u}φ(v).
\]

For each `z`, the Dirac law has `φ(s(z))=h(z)`. Thus `h(z)` lies on the affine line through `(u,φ(u))` and `(v,φ(v))`, proving (S3). ∎

The theorem is sharp. If the selected surface response is the expected selected score itself, the mean is sufficient by construction. If the response weights polarization, thresholds, tails, complementarity, or network location, sufficiency requires a separate proof and often fails.

### Pair-interaction law: sufficient family and exact failure

For a symmetric kernel `k:Z×Z→R`, define the independent-pair functional

\[
 R_k(P)=\sum_{z,z'}P(z)P(z')k(z,z').
 \tag{S4}
\]

DS1 is the complete characterization: the mean is sufficient exactly when `R_k` is constant over every mean fiber. A useful sufficient (not claimed necessary) kernel family is

\[
 k(z,z')=c+a(s(z)+s(z'))+b\,s(z)s(z'),
\]

because then `R_k(P)=c+2aM_s(P)+bM_s(P)^2`.

For the equality kernel `k(z,z')=1_{z=z'}` on score states `{0,1/2,1}`, the two laws in Counterexample C1 below have the same mean but `R_k=1` and `R_k=1/2`. Thus this selected pair interaction cannot use the mean as a sufficient state.

---

## 5. Exact information-loss and clustering examples

All probabilities and statistics below are rational and are rechecked by `exact_checks.py`.

### C1 — same mean, different one-point distributions and dispersion

On an **editor-selected** graded state set `A={0,1/2,1}`, let

\[
 P=\delta_{1/2},\qquad
 P'=\tfrac12\delta_0+\tfrac12\delta_1.
\]

Both have mean `1/2`. Their variances are

\[
 \operatorname{Var}_P=0,
 \qquad
 \operatorname{Var}_{P'}=\tfrac14.
\]

They are different distributions, and the equality-kernel pair functional is respectively `1` and `1/2`. This refutes sufficiency of that selected mean for that selected interaction law. It does not establish that adoption really has this scale.

### Binary exception — no false universal claim

If one belief has genuinely binary state `X∈{0,1}`, then

\[
 \mathbb E[X]=P(X=1)=p,
\]

and its one-point law is exactly `Bernoulli(p)`. Therefore the mean determines that **single-belief binary marginal**. There is no valid same-mean/different-one-point-distribution counterexample in this binary setting.

The exception does not recover joint co-adoption or network placement. Those failures are shown next.

### C2 — same binary one-belief marginals, different joint belief-pattern laws

Let two beliefs `a,b` be jointly permitted, with

\[
 \mathcal C=\{\varnothing,\{a\},\{b\},\{a,b\}\}.
\]

Define laws on active packages

\[
 P^+=\tfrac12\delta_{\varnothing}+\tfrac12\delta_{\{a,b\}},
 \qquad
 P^-=\tfrac12\delta_{\{a\}}+\tfrac12\delta_{\{b\}}.
\]

For each of `a,b`, both laws have Bernoulli marginal parameter `1/2`. Nevertheless,

\[
 P^+(a=1,b=1)=\tfrac12,
 \quad \operatorname{Cov}_{P^+}(a,b)=\tfrac14,
\]

while

\[
 P^-(a=1,b=1)=0,
 \quad \operatorname{Cov}_{P^-}(a,b)=-\tfrac14.
\]

Thus even the complete list of binary one-belief marginals does not generally determine the joint belief-pattern distribution.

### C3 — same one-point and pattern frequencies, different social-network clustering

Use the same four-cycle graph with edges `(1,2),(2,3),(3,4),(4,1)` and one binary belief. Compare two assignments:

\[
 x^{\rm adjacent}=(1,1,0,0),
 \qquad
 x^{\rm alternating}=(1,0,1,0).
\]

Both have exactly two adopters and two nonadopters, hence the same empirical one-point law `Bernoulli(1/2)`. Because there is only one binary belief, they also have the same multiset of individual pattern states. Yet the fraction of graph edges whose endpoints have equal states is

\[
 H(x^{\rm adjacent})=\tfrac24=\tfrac12,
 \qquad
 H(x^{\rm alternating})=0.
\]

The graph and marginal are fixed; only placement differs. Relational clustering therefore is not a histogram statistic. It requires participant-to-network incidence (or an equivalent edge law).

### C4 — the same word “clustering” can denote incompatible summaries

`P'` in C1 has two separated one-point masses and can be called distributionally polarized under the selected ordered scale. C3 concerns adjacency on a network and can change while the one-point law is identical. C2 concerns within-person co-adoption dependence and needs neither a numerical scale nor a network. Reporting any one of these as “the clustering” without its carrier loses type information.

---

## 6. Adoption does not determine decay

Let `q>0` be any selected positive scalar gap coordinate, where `q'>0` is the instantaneous decay direction and `q'<0` the growth direction. Let `R(P,Q^W)` be any nonnegative adoption/relational functional selected by an application. No such `R` is author-ratified by this construction.

### Theorem DN1 — paired positive-gap countermodels

Fix a constant adoption state `(P,Q^W)`, fixed effort and sentiment states, and let `c:=1+R(P,Q^W)>0`. From the same initial gap `q(0)=q_0>0`, consider

\[
 \text{Model +: }q'=cq,
 \qquad
 \text{Model −: }q'=-cq.
 \tag{N1}
\]

Both are compatible with the structural L2 layer and remain strictly positive at every finite time, but Model + decays geometrically (`q` expands) and Model − grows geometrically (`q` shrinks).

**Proof.** The exact solutions are `q_+(t)=q_0e^{ct}` and `q_-(t)=q_0e^{-ct}`. Both are positive for finite `t`; their derivatives have opposite signs. All adoption, network, effort, sentiment, compatibility, and marker data are identical. The only changed datum is the added constitutive sign in the gap law. Therefore no adoption-to-decay direction follows from the distributional state or scaffold representation alone. ∎

This countermodel does not invoke zero, completion, or exhaustion. It establishes logical non-entailment, not empirical evidence against the historical conditional proposal.

### Theorem DN2 — precise conditional interface

Let an application add the matched-state law

\[
 q'=q\,F(q,E,H,R,t),\qquad q>0,
 \tag{N2}
\]

where adoption enters only through a selected functional `R=R(P,Q^W)`. At a fixed `(q,E,H,t)`:

1. if `F` is nondecreasing in `R`, then `R_1≤R_2` implies
   \[
   \frac{q'_1}{q}\le\frac{q'_2}{q};
   \]
2. if `F` is strictly increasing and `R_1<R_2`, the inequality is strict;
3. if `F` is independent of `R`, adoption has no instantaneous effect in this interface;
4. if `F` is nonincreasing, the comparative direction reverses.

**Proof.** With positive matched `q`, divide (N2) by `q` and apply the declared monotonicity of `F` in its `R` argument. ∎

DN2 is an **instantaneous matched-state** comparison. A claim about whole trajectories additionally needs existence/uniqueness and comparison hypotheses and must control how `E,H,P,W` evolve. A claim that “higher adoption” raises `R` also needs an order on adoption laws and monotonicity of `R` under that order. Neither step follows merely from calling L2 an adoption distribution.

A particularly transparent optional law is

\[
 q'=q[\gamma(q,E,H,t)+\beta R(P,Q^W)].
\]

The adoption-to-decay comparative direction holds when `β>0`, reverses when `β<0`, and vanishes when `β=0`. The sign of `β` is a constitutive/empirical hypothesis. If an application wants the historical “productive work exhausted” condition, it may include a separately measured work-availability variable `U` and posit, for example, `β(U)>0` only on a declared low-`U` regime. That preserves the proposal as a testable conditional law without making exhaustion mandatory or defining adoption through effort.

### Positivity without mandatory arrival

For any locally integrable realized coefficient `t↦F(t)`, (N2) has

\[
 q(t)=q_0\exp\left(\int_0^tF(s)\,ds\right)>0
\]

on every finite interval where the integral is finite. Thus this interface is compatible with the current positive-gap semantics. It neither requires nor proves eventual zero, exhaustion, or decay.

---

## 7. What an application must declare

A use of this L2 extension is mathematically auditable only if it declares:

1. **Population:** units, inclusion rule, sampling/weights, locale and time window.
2. **Belief panel:** observed `F`, missingness and whether active packages are constrained by `C` or merely annotated by compatibility.
3. **Adoption evidence/state:** each `A_b`, activity rule `α_b`, and measurement reliability.
4. **Distributional target:** one-point marginals, full joint pattern law, subgroup-conditioned laws, or all of them.
5. **Dispersion:** score/dissimilarity and the exact statistic; no raw “variance” for an unscaled category.
6. **Clustering:** distributional multimodality, within-person co-adoption, subgroup concentration, or network relation `W` and edge statistic.
7. **Scalar summary:** the exact map `S`; if used as state compression, a DS1 fiber proof for the chosen interaction law.
8. **Separate coordinates:** gap measurement, effort, sentiment, and work availability must not be proxies silently substituted for adoption.
9. **Dynamics:** the signed transition law and all monotonicity/comparison assumptions.
10. **Validation:** empirical calibration and falsification criteria, which are outside this mathematical existence proof.

---

## 8. Scope and strongest conclusion

The author-level L2 commitment is faithfully represented by retaining a distribution-valued object and distinguishing it from its summaries. The extension is compatible with nonrejected discrete belief packages and with the existing scaffold/content/contact models. Exact witnesses show that it is nonempty and that dispersion, joint pattern dependence, and social-network clustering are genuinely separate.

A scalar can be sufficient for a selected interaction law, but only relative to that law. DS1 gives the exact general criterion; DS2 gives the sharp affine criterion for mean compression of finite linear population responses. The binary single-belief exception is explicit: its one-point law is determined by its mean. That fact does not determine multi-belief dependence or social placement.

No universal adoption-to-decay direction is proved or implied. DN1 supplies paired models with identical L2 and opposite gap directions while preserving positive nonattainment. DN2 identifies the exact additional interface under which a matched-state direction follows. The historical exhaustion-conditioned proposal remains available as an application-specific empirical hypothesis, not a mandatory zero/exhaustion premise.

This closes the omitted **distributional representation and its mathematical interfaces**, not the empirical measurement of adoption and not a universal causal theory.

## 9. Executable verification

`exact_checks.py` uses `fractions.Fraction` only. It verifies W1 compatibility and marginals, C1 means/variances/pair functional, C2 equal marginals/opposite covariance, C3 equal marginals/different edge homophily, an affine and non-affine DS2 instance, and opposite DN1 signs with a positive rational state. Its machine-readable output is `CHECK_RESULTS.json`.
