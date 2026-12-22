# Mathematical adversary and source-faithfulness audit

## 0. Verdict

The frozen semantics support a coherent **parameterized framework**, several exact representation and accounting constructions inherited from the earlier proof, and a small set of definitional invariants. They do **not** support a predictive universal social law.

The strongest unconditional claims supported by the current semantics are:

1. relative to a declared gap measurement, shrinking gap is growth and expanding gap is decay;
2. the ideal is excluded from realized states, so the selected gap is strictly positive at every realized time;
3. beliefs may affect the worked surface, but mere presence, adoption, rotation, or school membership does not force any surface movement;
4. measurement and dynamics may be supplied application by application, and conditional theorems may hold uniformly over a declared admissible class;
5. required-energy density means required input per unit residual region removed, not stored energy, emitted energy, or automatically literal joules;
6. semantic membership is nonrejection, not deductive consequence, and coarse geometry may lose distinctions.

Almost every stronger directional claim is independent of these commitments. In particular, with unrestricted interaction rules **every positive gap trajectory is representable**. With an unrestricted hidden state, this remains true even if the law is called autonomous. With post-hoc time-dependent measurement, every positive trajectory can also be manufactured without changing the underlying surface history. These universality results establish expressive completeness and predictive vacuity at the same time.

This audit uses `SOURCE_CONTRACT.md` as the governing source. The old `obelisk-proof-followup-2026-09-19/proof.md` is context only. Its exhausted-work phase is not imported into the current model. The earlier report's valid constructions remain candidate witnesses, not founder-ratified universal dynamics.

---

## 1. Provenance and claim classes

Labels used below:

- **AS** — author-stated or frozen by the source contract;
- **AP** — author-proposed mechanism, still empirical or tentative;
- **EA** — editor-added mathematical assumption needed to state a theorem;
- **EMP** — empirical/measurement claim requiring evidence outside pure mathematics;
- **DEF** — definition, not a prediction;
- **EX** — existence/coherence result;
- **NE** — non-entailment or non-identifiability result.

No theorem below treats an AP or EMP claim as derived from the cone, logic, Bayesian syntax, or thermodynamics.

---

## 2. Minimal semantic model

A **minimal application** is a tuple

\[
\mathcal M=(T,\Sigma,A,S,m,\mathcal B,I,\mathcal G,\rho),
\]

where:

- \(T\) is an ordered set of realized times (EA formalization);
- \(\Sigma\) is a class of worked surfaces or surface states (EA);
- \(A\) is the unoccupied ideal boundary (AS);
- \(S:T\to\Sigma\) is the realized worked-surface history (EA typing of AS imagery);
- \(m\) is a declared application-dependent measurement and
  \(q(t)=m(S(t),A)>0\) is its gap (AS positivity and measurement dependence; EA typing);
- \(\mathcal B\) is a set of discrete beliefs and \(I\) is an optional belief-to-surface interaction relation or rule (AS: interaction may occur or not);
- \(\mathcal G\), if present, is a school-grouping rule (unresolved, not required by AS);
- \(\rho\), if present, is required input per unit residual region removed (AS meaning; its domain, units, regularity, and aggregation are EA choices).

For \(s<t\):

\[
\text{growth on }[s,t]\iff q(t)<q(s),\qquad
\text{decay on }[s,t]\iff q(t)>q(s).
\]

These are the author's stipulated meanings, written mathematically. Equality means neither strict growth nor strict decay under this convention. When \(T\subset\mathbb R\) and \(q\) is differentiable, \(\dot q<0\) and \(\dot q>0\) give the corresponding local classifications.

This definition intentionally does not identify \(q\) with membership, funding, adoption, organizational capacity, utility, correctness, probability, confidence, T3, L3, or thermodynamic entropy.

### Theorem S1 — strongest semantic invariant (DEF)

**Statement.** For every minimal application and every realized \(t\), \(q(t)>0\). For every \(s<t\), the signs above classify growth and decay relative to the declared \(m\). No direction, rate, turning point, or dependence on beliefs follows without further assumptions.

**Proof.** Positivity and the two classifications are clauses of the frozen semantics. None of the remaining tuple entries imposes an equation for \(S\) or \(q\). The explicit models in §§4–8 satisfy all clauses while realizing opposite directions, rates, and causal structures. Therefore any stronger universal directional conclusion fails. ∎

This is not a triviality to hide: it is the exact boundary between what was defined and what was predicted.

### Theorem S2 — strongest measurement-robust order in a residual-set realization

**Statement.** Add the EA realization that residual space at two times is represented by measurable sets \(\Omega_0,\Omega_1\) in a sigma-finite measure space \((X,\Sigma,\nu)\). For every bounded, nonnegative, measurable weight \(w\) with finite-measure support, define \(G_w(\Omega)=\int_\Omega w\,d\nu\). Then

\[
\Omega_1\subseteq\Omega_0\pmod\nu
\quad\Longleftrightarrow\quad
G_w(\Omega_1)\le G_w(\Omega_0)\text{ for every such }w.
\]

If both \(E_+=\Omega_1\setminus\Omega_0\) and \(E_-=\Omega_0\setminus\Omega_1\) have positive measure, there are strictly positive bounded local weights that give opposite signs to \(G_w(\Omega_1)-G_w(\Omega_0)\).

**Proof.** Inclusion makes \(1_{\Omega_1}\le1_{\Omega_0}\) almost everywhere; multiplying by \(w\ge0\) and integrating proves universal decrease. Conversely, if \(E_+\) has positive measure, sigma-finiteness gives \(A\subseteq E_+\) with \(0<\nu(A)<\infty\). The allowed test \(w=1_A\) has positive integral on \(\Omega_1\) and zero integral on \(\Omega_0\), contradicting universal decrease. For mixed change on a finite relevant region, let \(a=\nu(E_+)>0\), \(b=\nu(E_-)>0\). A weight equal to 1 on \(E_+\) and \(\varepsilon>0\) elsewhere gives difference \(a-\varepsilon b>0\) for small \(\varepsilon\); reversing the roles gives \(\varepsilon a-b<0\). Exhaust a sigma-finite region if localization is needed. ∎

**Boundary.** This is stronger than S1 but conditional on a residual-set and measure realization. It identifies a genuine measurement-robust partial order—one-sided removal of residual space—not a universal scalar metric or causal social law. One scalar weight cannot establish inclusion, and mixed local movement has no sign shared by every localizable positive measurement.

---

## 3. Universality of unrestricted interaction rules

### Theorem U1 — discrete trajectory universality (EX and vacuity)

**Statement.** Let \(\gamma:\mathbb N\to(0,\infty)\) be any positive sequence. There is a minimal application with fixed ideal \(A=0\), ordinary gap measurement, and an interaction/update rule whose realized gap is exactly

\[
q_n=\gamma(n)\quad\text{for every }n.
\]

**Construction and proof.** Take surface-state space \(\Sigma=(0,\infty)\), ideal \(A=0\), and \(m(x,0)=|x|=x\). Let beliefs be \(b_0,b_1,\ldots\). Define the unrestricted update

\[
U(x,b_n)=\gamma(n+1).
\]

Start at \(S_0=\gamma(0)\) and expose \(b_n\) at step \(n\). Induction gives \(S_n=\gamma(n)\), hence \(q_n=\gamma(n)>0\). The ideal is never occupied. ∎

**Consequence.** If a rule is allowed to encode time, belief labels that encode time, or the target record itself, no finite or infinite positive gap sequence can refute “there exists an interaction rule.” Existence of a fitting rule has no out-of-sample content.

### Theorem U2 — continuous nonautonomous universality (EX and vacuity)

**Statement.** For every \(C^1\) function \(\gamma:[0,\infty)\to(0,\infty)\), there is a nonautonomous scalar law with unique solution \(q(t)=\gamma(t)\).

**Proof.** Define

\[
\dot q=F(t,q):=\dot\gamma(t),\qquad q(0)=\gamma(0).
\]

Integration gives \(q(t)=\gamma(0)+\int_0^t\dot\gamma(s)ds=\gamma(t)\). Because the right side is independent of \(q\), any two solutions with the same initial value have zero difference and uniqueness follows. ∎

### Theorem U3 — hidden-clock autonomous universality (EX and vacuity)

**Statement.** Every positive \(C^1\) gap trajectory is the visible coordinate of an autonomous two-state system.

**Proof.** Introduce an unmeasured clock \(c\) and define

\[
\dot c=1,\qquad \dot q=\dot\gamma(c),\qquad(c(0),q(0))=(0,\gamma(0)).
\]

This vector field is autonomous on the enlarged state \((c,q)\). Its solution has \(c(t)=t\), and U2 then gives \(q(t)=\gamma(t)\). ∎

Thus requiring the word “autonomous” does not restore falsifiability if arbitrary latent state is permitted.

### Corollary U4 — what must be restricted

A predictive model class must restrict at least one of: time dependence, latent-state dimension/content, functional complexity, parameter dependence on the observed record, or admissible inputs. Merely demanding that a rule exist is universally satisfiable.

### Theorem U5 — Bayesian path universality

**Statement.** Let \(p_0,p_1,\ldots\in(0,1)\) be any desired finite or countable posterior trajectory for a binary hypothesis. There are sequential Bayes factors that produce it exactly.

**Proof.** Write odds \(O(p)=p/(1-p)\), and set

\[
L_n=\frac{O(p_{n+1})}{O(p_n)}>0.
\]

For evidence item \(e_n\), choose

\[
P(e_n\mid H)=\frac{L_n}{1+L_n},\qquad
P(e_n\mid\neg H)=\frac{1}{1+L_n}.
\]

Both are valid probabilities and their ratio is \(L_n\). Bayes' odds rule yields \(O(p_{n+1})=L_nO(p_n)\) at every step. ∎

**Boundary.** “Receptivity can invoke Bayes” is coherent but has no directional prediction until priors, evidence channels, likelihoods, and the link from posterior to adoption or surface movement are constrained independently of the posterior record.

---

## 4. Existence/coherence is not a predictive social law

### Countermodel pair C1 — growth and decay under the same framework semantics (NE)

Use \(T=[0,\infty)\), \(\Sigma=(0,\infty)\), \(A=0\), ordinary gap, one belief, and no required grouping.

- Model \(M_G\): \(q_G(t)=e^{-t}\). It has growth at all positive times and never reaches the ideal.
- Model \(M_D\): \(q_D(t)=1+t\). It has decay at all positive times and never reaches the ideal.

In both, the ideal is approachable in the configuration space: the admissible states contain \(1/n\to0\). “Approachable” does not require every realized trajectory to approach it. A belief may be declared noninteracting in both models, as explicitly allowed.

Both satisfy the frozen semantic commitments; their predictions have opposite signs. Therefore coherence of the parameterized framework entails neither universal progress nor universal decay.

### Countermodel pair C2 — identical observations, different belief causation (NE)

At times \(0,1\), observe belief/adoption \(B_0=0,B_1=1\) and gaps \(q_0=2,q_1=1\).

- Causal model: \(q_1=2-B_1\).
- Epiphenomenal model: \(q_1=1\) by a time update that ignores \(B\).

They have exactly the same observational record. Under intervention \(do(B_1=0)\), the first gives \(q_1=2\) and the second gives \(q_1=1\). Hence observed co-movement does not identify belief-to-surface causation. Interventions, exogenous variation, or additional causal restrictions are needed.

---

## 5. Domain-dependent measurement is not permission for post-hoc fit

The source correctly permits different applications to measure different things. That is a statement about model architecture, not a waiver of measurement discipline.

### Countermodel C3 — two legitimate metrics reverse the same movement (NE)

Let the state set be \(X=\{A,x,y\}\), with ideal \(A\), and observed movement \(x\to y\). Define two metrics by their nonzero distances:

\[
\begin{array}{c|ccc}
 &d(A,x)&d(A,y)&d(x,y)\\\hline
 d_1&1&2&2\\
 d_2&2&1&2
\end{array}
\]

Each is a metric: positivity and symmetry are immediate, and each triangle has side lengths \(1,2,2\), which satisfy all triangle inequalities. Under \(d_1\), the gap grows from 1 to 2 (decay); under \(d_2\), it shrinks from 2 to 1 (growth). The physical/state history is unchanged.

Therefore “growth occurred” is not measurement-invariant until the admissible measurement is fixed or the theorem quantifies over a restricted class whose members agree on the relevant ordering.

### Theorem M1 — post-hoc measurement universality (NE)

**Statement.** Let \(S_0,\ldots,S_N\) be pairwise distinct observed states, and let \(\gamma_0,\ldots,\gamma_N>0\) be arbitrary. There exists a time-independent measurement on the observed states such that \(m(S_i,A)=\gamma_i\). If repeated states are allowed and the measurement may depend on time, the same result holds for every record.

**Proof.** For distinct states, define \(m(S_i,A)=\gamma_i\) on the observed set and extend it arbitrarily with positive values elsewhere. If \(S_i=S_j\) but \(\gamma_i\ne\gamma_j\), a state-only measurement is impossible because a function must take one value at one argument. Allowing \(m(i,S_i,A)=\gamma_i\) removes even that restriction. ∎

The construction need not be a metric; C3 shows that even metric choice can reverse a finite movement. To make a domain-dependent measurement scientific rather than post-hoc, fix its construct, population, time window, invariances, calibration, and error model before using the trajectory to test a directional law.

---

## 6. Surface movement is not group membership or adoption

### Countermodels C4a–C4c (NE)

Let the sole person be \(p\), the ideal be 0, and all gaps remain positive.

1. **Movement without membership change:** membership is \(M_0=M_1=\{p\}\), while \(q:2\to1\).
2. **Opposite movement with the same membership history:** membership is again \(M_0=M_1=\{p\}\), while \(q:2\to3\).
3. **Membership change without movement:** \(M_0=\varnothing\), \(M_1=\{p\}\), while \(q:2\to2\).

All are permitted because presence/adoption need not move the surface and the gap is the definition of growth/decay. Therefore no function from membership history alone to surface direction is entailed. The same witnesses apply to endorsement, funding, morale, or school capacity unless an application supplies and validates a coupling.

### Grouping non-identifiability

With people \(\{1,2\}\) having individual values \(0\) and \(2\), one grouping treats them as one school with mean 1; another treats them as two schools with means 0 and 2. A claim about the number, ordering, or variance of “schools” changes while individual data do not. School-level theorems therefore require a grouping rule and an invariance or robustness analysis. The open school-boundary question does not block local belief–surface models that do not aggregate by school.

---

## 7. Representation geometry is not measured reality

### Countermodel C5 — equally valid encodings reverse geometric proximity (NE)

Take abstract contents \(\{A,x,y\}\) with no stipulated metric. Encoding \(r_1\) places them at \(0,1,2\) on a line; encoding \(r_2\) places them at \(0,2,1\). Both are injective Euclidean representations and preserve every property that depends only on distinctness. Yet \(x\) is closer to \(A\) in the first and \(y\) is closer in the second.

More generally, scaling an embedding by any \(\lambda>0\) multiplies all Euclidean lengths by \(\lambda\) without altering the represented logical relations. A nonrejection-preserving or distinction-preserving representation does not thereby identify empirical units, semantic potency, causal influence, or required energy.

The older finite-resolution cone construction is therefore correctly read as an existence theorem for a lossy carrier. Its chosen sentence order, sectors, cone dimensions, and Euclidean metric are representation data. They are not observations of social reality. Stone-style nonrejection regions and a 3D drawing can be mathematically coherent without the drawing's lengths being calibrated measurements.

---

## 8. Rising conversion cost does not force global density divergence

Let residual coordinate \(x\in(0,1]\) measure distance from the ideal and let \(\rho(x)>0\) be required input per unit residual amount removed. If the current frontier is \(q\), the marginal shell cost is \(\rho(q)\), while remaining total work in this one-dimensional witness is

\[
C(q)=\int_0^q\rho(x)\,dx.
\]

### Countermodel C6 — strict last-mile increase with bounded density (NE)

Set \(\rho(x)=2-x\). As \(q\downarrow0\), the marginal cost rises strictly from 1 toward 2, but it never diverges. Moreover

\[
C(q)=2q-\frac{q^2}{2}<\infty.
\]

Thus diminishing marginal returns need not mean unbounded marginal cost.

### Countermodel C7 — holdout selection with no continuum divergence (NE)

There are two belief changes with fixed conversion costs 1 and 2. If the easier case converts first, observed marginal costs are \(1,2\). No individual's resistance changes, there is no infinite population, and no density diverges. This exactly isolates the proposed compositional mechanism: rising cost can result from selection among persistently heterogeneous cases.

For \(n\) cases with fixed costs \(c_1\le\cdots\le c_n\), easiest-first conversion yields a nondecreasing marginal sequence. It can never prove divergence for finite \(n\). For an infinite sequence \(c_n=2-1/n\), costs rise but remain bounded by 2.

### Countermodel C8 — divergent marginal density with finite total work (NE)

Set \(\rho(x)=x^{-1/2}\). Then \(\rho(x)\to\infty\) as \(x\downarrow0\), but

\[
C(q)=\int_0^q x^{-1/2}dx=2\sqrt q<\infty.
\]

So pointwise divergence does not imply infinite total work.

### Countermodel C9 — divergence does not force infinite arrival time (NE)

With the same \(\rho(q)=q^{-1/2}\), choose

\[
\dot q=-\sqrt q,\qquad q(0)=q_0>0.
\]

For \(0\le t\le2\sqrt{q_0}\),

\[
q(t)=\left(\sqrt{q_0}-t/2\right)^2,
\]

so arrival occurs at finite time \(2\sqrt{q_0}\). The required power is

\[
P=\rho(q)(-\dot q)=q^{-1/2}\sqrt q=1
\]

before arrival. Divergent density is therefore compatible with finite total work and finite arrival time. The current author semantics exclude realized arrival; that exclusion must come from the admissible-state definition or a kinetic restriction, not from divergence alone.

### Countermodel C10 — local/path divergence is not global divergence (NE)

Take two residual channels. In channel 1 let \(\rho_1(x)=x^{-1/2}\); in channel 2 let \(\rho_2(x)=1\). A process constrained to channel 1 encounters an unbounded last mile, while an entire positive-measure channel remains bounded. No global statement follows from the selected path without assumptions about spatial uniformity, accessibility, and how paths aggregate.

### Exact implication ledger for density

- “Marginal cost rises” means monotonicity along a specified order or path. It does not imply unboundedness.
- “Marginal cost diverges” means an unbounded limit along a specified approach. It does not imply divergence everywhere.
- Infinite total work requires nonintegrability after shell geometry/Jacobians are included.
- Infinite arrival time additionally requires a kinetic or power restriction.
- A finite holdout population can generate rising observed conversion cost without any continuum density field.

---

## 9. Minimal restrictions that create falsifiable, nontrivial results

There is no unique minimal package under set inclusion: different restrictions rule out different universal constructions. The following are individually necessary for the corresponding claim and jointly sufficient for useful tests.

### R1. Freeze the observable

Pre-specify state space, ideal, measurement map, units/ordering, population, time window, missingness, and error model. For cross-domain theorems, state an admissible measurement class and prove the conclusion is invariant over it. This blocks M1 and makes the sign of measured movement testable.

### R2. Restrict dynamics independently of the fitted path

Disallow record-indexed update tables, unrestricted time forcing, and arbitrary hidden clocks. Specify a finite-dimensional state, inputs, regularity, parameter family, and a complexity bound before testing. Require shared parameters or hierarchical restrictions across multiple trajectories if the claim is cross-school or cross-locale.

### Theorem F1 — scalar-autonomy falsification criterion

**Statement.** If \(q\) satisfies \(\dot q=f(q)\) for a single-valued function, then any two observations at the same gap must have the same instantaneous derivative. If \(f\) is locally Lipschitz, a nonconstant solution cannot leave a gap value and later return to it.

**Proof.** The equation itself gives \(\dot q(t)=f(q(t))\), so equal \(q\) values force equal derivatives. Under local Lipschitzness, the initial-value problem through any state has a unique local solution. If \(f(q_*)=0\), the constant solution through \(q_*\) is unique, so a nonconstant solution cannot pass through it. If \(f(q_*)\ne0\), continuity gives one derivative sign near \(q_*\), preventing an immediate reversal; the one-dimensional autonomous flow cannot cross the same state twice without producing two solution continuations through that state. ∎

**Falsifier.** \(q(t)=1+(t-1)^2\) has the same value at \(t=1/2\) and \(3/2\), but derivatives \(-1\) and \(+1\). It cannot satisfy any single-valued scalar autonomous law. This is a real excluded observation, unlike unrestricted U2/U3.

### R3. State a mechanism-level holdout model

Let fixed resistances satisfy \(c_1\le\cdots\le c_n\), and assume easier cases convert first. Then the observed marginal conversion costs are nondecreasing. The conclusion is not assumed directly; it follows from fixed heterogeneity plus the selection rule. Failure of the ordering is a counterexample to at least one of those hypotheses.

In a continuum with resistance distribution \(F\), easiest-first selection gives threshold cost

\[
c(a)=F^{-1}(a)
\]

at converted fraction \(a\). Quantile monotonicity proves \(c(a)\) is nondecreasing. It diverges as \(a\uparrow1\) **iff** the relevant upper support is unbounded (with the usual generalized-inverse interpretation). Bounded-support populations yield a bounded last mile.

This theorem concerns conversion cost only. It does not yet move the worked surface.

### R4. Add an independently measurable conversion-to-surface bridge

One simple, falsifiable candidate—not an author-ratified universal law—is

\[
\frac{da}{dt}=\frac{P(t)}{c(a)},\qquad
\frac{dq}{dt}=d(t)-\lambda\frac{P(t)}{c(a)},
\]

with \(P\ge0\) measured conversion expenditure, \(c>0\) measured conversion cost, \(\lambda>0\) a calibrated conversion-to-gap coefficient, and \(d(t)\ge0\) independently measured outward/maintenance-loss drift.

Then

\[
\text{growth}\iff \lambda P/c(a)>d,
\quad
\text{decay}\iff \lambda P/c(a)<d.
\]

If \(d=0\), rising \(c\) only slows growth; it never causes decay. A flip requires the ratio to cross a nonzero outward benchmark (or another signed term). If \(P\) reallocates downward, that can help produce a crossing, but the allocation response is a separate empirical law. This formulation makes the proposed mechanism testable instead of deriving decay from cost by verbal substitution.

### R5. Identify causal influence rather than fit association

To distinguish the two models in C2, require an intervention, a valid instrument/natural experiment, randomized exposure, or a defensible structural causal model with testable conditional independences and explicit exogeneity assumptions. Measurement choice alone cannot supply causality.

### R6. Fix grouping only when the claim aggregates by school

Specify membership weights or a partition, overlap rules, time dependence, and aggregation. Test robustness to plausible regroupings. Local surface claims need not wait for a global school partition.

### R7. Separate geometry, cost, and empirical calibration

Specify which representation properties are preserved, then separately provide a calibration map from representational coordinates to observations. If \(\rho\) is integrated, specify its base measure, shell geometry, units, path/history dependence, and transformation rule. Otherwise length, volume, and density values are coordinate artifacts.

---

## 10. Non-entailment table

| Stronger proposed conclusion | Status from current semantics | Small witness / reason |
|---|---|---|
| A coherent parameterized framework predicts one social trajectory | Not entailed | C1: \(e^{-t}\) and \(1+t\) |
| Belief adoption causes surface movement | Not identified | C2: observationally equal causal/noncausal models |
| Presence or school membership determines growth/decay | Not entailed | C4a–C4c |
| A domain-dependent measurement can be chosen after seeing results without loss of testability | False | M1 gives arbitrary fit; C3 reverses sign |
| Lossy representation geometry measures real semantic/social distance | Not entailed | C5 reverses proximity; scaling gauge |
| Bayes alone predicts receptivity direction | Not entailed | U5 realizes any interior posterior path |
| Rising last-mile cost requires unbounded density | False | C6, C7 |
| Pointwise density divergence requires infinite total work | False | C8 |
| Density divergence requires infinite arrival time | False | C9 |
| Pathwise divergence is global divergence | False | C10 |
| Reallocation necessarily expands the gap | Not entailed | set \(d=0\) in R4: lower \(P\) slows growth only |
| The cone/thermodynamic account chooses a belief–surface law | Not entailed | U1–U3 plus prior opposite-law constructions |
| T3 is the gap or its derivative | Unresolved; do not identify | frozen source explicitly leaves mapping unconfirmed |

---

## 11. Assumption ledger

| ID | Assumption or status | Class | What it licenses | What it does not license |
|---|---|---|---|---|
| A1 | Schools of thought interact with espoused ideals; institutions optional | AS | model scope | fixed institutions or universal school partition |
| A2 | Ideal is unoccupied and approachable; realized separation is nonzero | AS | \(q(t)>0\) | a rate law, infinite work, or infinite time from density |
| A3 | Worked surface/scaffolding and ideal bound a gap; shrink=growth, expand=decay | AS/DEF | sign classification after measurement | funding, membership, or capacity as the gap |
| A4 | Discrete beliefs may interact with the surface or may not | AS | optional coupling | adoption implies movement |
| A5 | Surface mechanism depends on what is measured | AS | parameterized application models | post-hoc arbitrary fit or causation by measurement choice |
| A6 | Required density is input per residual region removed | AS | conditional cost accounting | stored/emitted energy, joules, path independence, global divergence |
| A7 | Infinite marginal density near the ideal is tentative | AP | a hypothesis to test | a premise of the current theory |
| A8 | Receptivity is provisional; Bayesian priors/updating are candidates | AS/AP | candidate probabilistic model | receptivity=posterior=adoption=openness |
| A9 | Persistent heterogeneity plus easier-first adoption leaves harder cases | AP/EMP | holdout-selection theorem under R3 | universal ordering, divergence, or all surface progress |
| A10 | People vary in progress maximization across people/locales | AS/AP/EMP | heterogeneous allocation models | common utility, representative mean, perfect optimization |
| A11 | Allocation follows perceived returns relative to alternatives | AP/EMP | conditional comparative-return model | guaranteed reallocation or decay |
| A12 | Effort may move while endorsement persists | AS/AP | separates variables | membership loss or ideal abandonment |
| A13 | Semantic height is resolution; membership is nonrejection | AS | nonrejection representations | correctness, probability, proof depth, deductive closure |
| A14 | Individually nonrejected beliefs can be jointly inconsistent | AS | requires joint-consistency checks | intersection inferred from coarse overlap |
| A15 | Adoption distribution should be preserved | AS | distribution-valued state | silent replacement by mean |
| A16 | T3/L3 mapping unconfirmed | AS | exact token preservation | equations identifying either with \(q\) or \(\dot q\) |
| E1 | A particular state space, metric, gap map, and units | EA | a mathematical application | empirical validity without calibration |
| E2 | Smoothness, autonomy, latent dimension, and update family | EA | existence/uniqueness/falsifiers | universality across unmodeled applications |
| E3 | A school partition or membership weights | EA/EMP | school aggregates | boundary-independent conclusions |
| E4 | Density base measure, shell geometry, integration, and kinetics | EA/EMP | total-work/time theorems | conclusions from pointwise density alone |
| E5 | Likelihood model, priors, evidence independence | EA/EMP | Bayesian predictions | implications from Bayes' theorem alone |
| E6 | Causal graph/exogeneity/intervention semantics | EA/EMP | causal identification | causality from observed association |

---

## 12. Exact success criteria for a completed mathematical proof package

A package should be called complete **for a frozen specification**, not “the entire social theory,” only if every item below passes.

### SC1 — frozen semantic target

A versioned source contract lists every primitive, latest correction, unresolved token, and prohibited identification. The package states which edition it proves. No exhausted-work phase is required unless newly adopted.

### SC2 — typed formal specification

Give domains and types for ideals, surfaces, gaps, beliefs, interactions, measurements, grouping, adoption distributions, receptivity, expenditures, densities, and time. Mark optional components. State whether time is discrete/continuous, whether laws are autonomous, and what is observed versus latent.

### SC3 — provenance-classified assumptions

Every assumption is labeled AS, AP, EA, or EMP. No theorem may cite an AP/EMP premise as if it followed from geometry, logic, Bayes, or thermodynamics. Every introduced metric, aggregation, likelihood, utility, and causal law has an owner and status.

### SC4 — theorem inventory with exact quantifiers

For every theorem provide: identifier; exact quantifiers; assumptions; conclusion; complete proof; at least one nontrivial witness where appropriate; and a failure example for each consequential assumption. Definitions and existence statements are not labeled predictions.

### SC5 — expressivity/vacuity closure

Include and prove U1–U3 or an equivalent universality theorem for the chosen broad class. Then state explicit restrictions that defeat the construction. Demonstrate at least one trajectory that the restricted class cannot fit (for example F1's reversal).

### SC6 — identification closure

For every causal claim, state the observational equivalence class and the extra intervention/exogeneity assumptions that identify the effect. Include a paired causal/noncausal model like C2. For every school aggregate, state the grouping rule and test sensitivity to regrouping.

### SC7 — measurement closure

A measurement protocol is fixed before evaluation, including construct, population, window, units/order, calibration, missingness, uncertainty, and invariances. If the theorem is intended to be measurement-robust, prove it over the declared measurement class. Include a reversal witness like C3 when robustness fails.

### SC8 — representation fidelity

For every map into a cone or other geometry, list exactly what it preserves and loses. Prove those properties. Separately state and validate any map from representation geometry to measured reality. No raw Euclidean length or volume is interpreted empirically without calibration.

### SC9 — cost/density closure

Define marginal cost, density, base measure, shell Jacobian, total work, power, and arrival time separately. Prove any claimed implication among monotonicity, divergence, integrability, and time. The package must survive C6–C10 or explicitly exclude them by hypotheses.

### SC10 — mechanism-level social theorem

At least one nontrivial result must derive a testable conclusion from a mechanism weaker than the conclusion itself—for example easiest-first selection implies nondecreasing marginal conversion cost. A decay theorem must include and independently motivate a signed bridge such as an outward benchmark; it cannot assume “rising cost causes decay” under a renamed coefficient.

### SC11 — executable verification with bounded claims

Finite witnesses, symbolic identities, and numerical edge cases are exercised by a deterministic script. The resulting JSON records command, exit code, and checks. The report says plainly that these checks support but do not replace the written proofs, are not a proof-assistant certificate, and are not empirical validation.

### SC12 — empirical validation remains separate

Any claimed social regularity has preregistered data definitions, sampling, out-of-sample tests, uncertainty, alternatives, and failure thresholds. A framework that can fit every positive trajectory is not empirically confirmed by in-sample fit.

### SC13 — end-to-end adversarial acceptance

The final audit must be able to answer “yes” to all of these:

1. Can every universal claim be traced to its exact assumptions?
2. Are opposite-sign small models impossible under those assumptions, rather than merely omitted?
3. Is every measurement fixed or quantified over before observing the result?
4. Are group membership, adoption, surface location, representation coordinates, and empirical quantities kept distinct?
5. Are marginal rise, unbounded divergence, nonintegrability, and infinite time separately proved?
6. Is T3 left unmapped unless a source correction resolves it?
7. Does the stated conclusion remain true after removing all merely illustrative geometry?
8. Does at least one possible observation refute each predictive model class?

If any answer is no, the package may still contain valid conditional theorems, but it is not a completed predictive proof package.

---

## 13. Strongest surviving theorem package

The strongest source-faithful package currently available is:

1. **Semantic theorem:** positive gap plus exact growth/decay classification relative to a declared measurement (S1); under a measurable residual-set realization, one-sided set inclusion is exactly the order agreed on by every localizable nonnegative weighted gap (S2).
2. **Coherence theorem:** explicit conical/nonrejection/work-accounting realizations exist under declared mathematical assumptions (earlier proof and current kernel context).
3. **Universality theorem:** unrestricted interactions, hidden states, likelihoods, or post-hoc measurements can represent arbitrary trajectories (U1–U5, M1).
4. **Independence theorem:** current semantics do not select growth versus decay, causation versus association, membership versus movement, or representation distance versus empirical distance (C1–C5).
5. **Density separation theorem:** rising marginal cost, divergence, infinite total work, global divergence, and infinite arrival time are pairwise nonidentical claims; C6–C10 separate the key implications.
6. **Restricted falsifiable theorem:** easiest-first fixed heterogeneity implies nondecreasing marginal conversion cost, while a fixed scalar autonomous surface law forbids derivative reversals at the same gap (F1 and R3).
7. **Conditional bridge theorem:** under the explicit R4 law, the growth/decay sign is exactly the comparison \(\lambda P/c(a)\) versus \(d\); rising cost alone does not force decay.

That is a mathematically substantive result. It proves the framework can be coherent, proves why unrestricted versions are predictively vacuous, identifies exact non-entailments, and supplies minimal kinds of restrictions that generate refutable claims. It does not claim the proposed social mechanisms are empirically true.

## 14. Verification scope

`check_countermodels.py` deterministically checks the finite trajectory construction, both three-point metrics and their reversed classifications, the observational/interventional causal pair, the bounded and divergent density examples, finite-time arrival, arbitrary Bayesian posterior reconstruction, holdout monotonicity, and the scalar-autonomy derivative contradiction. `verification.json` records the actual run. These checks are supporting calculations, not empirical evidence or a machine proof of all quantified theorems.
