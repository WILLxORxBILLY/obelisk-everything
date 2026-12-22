# Kernel specification for the current Obelisk framework

**Workstream:** 01-kernel  
**Version boundary:** frozen author contract dated 2026-09-20  
**Result type:** a minimal parametric mathematical framework, an explicit relative consistency/existence witness, uniform conditional theorems, and countermodels to stronger claims  

## 0. Verdict and scope

The current framework can be specified non-vacuously without choosing a universal social law. The specification below admits discrete beliefs; nonrejection distinct from deduction or truth; individually permitted but jointly incompatible beliefs; optional and overlapping schools; belief orbits and contacts; an unoccupied ideal boundary; surrounding scaffolding; a residual region; measurement-dependent growth and decay; required-work densities; and domain-specific interaction laws.

The main result, **Theorem E1**, constructs an explicit model in ordinary three-dimensional Euclidean space with all of the following at once:

1. a genuine finite 3D conical ideal body and ideal boundary;
2. a worked surface strictly outside that boundary at every finite time;
3. convergence toward, but no finite-time attainment of, the ideal;
4. three discrete, individually nonrejected beliefs, two of which are jointly incompatible;
5. two overlapping schools;
6. literal rotating contact points for all three beliefs;
7. a nonzero inward interaction and a nonzero outward interaction at every finite time;
8. an inactive belief that remains in contact but contributes zero surface motion;
9. a nonempty residual region and a finite required-work integral at every finite time; and
10. no identification of semantic truth, correctness, probability, confidence, or authority with a coordinate.

This is **consistency by construction relative to the ordinary finite-set and real-analysis background used in the proof**. It is not a proof of the formal consistency of all mathematics, not a proof that the construction is empirically true, and not a proof that the author uniquely intended these coordinates or dynamics. The constitutive interaction law in the witness is selected to demonstrate coexistence; it is not advertised as a derived social law.

The strongest uniform conclusions are deliberately conditional. A barrier inequality yields nonattainment; a chosen differentiable gap measurement converts the sign of a net interaction into growth or decay; and the compatibility complex distinguishes singleton nonrejection from joint compatibility. The framework does not determine which domain law, measurement, school grouping, orbit, or cost density nature selects.

---

## 1. Status labels and truth boundary

Every component below carries one of these labels.

- **[DEF] Definition.** A convention fixing the meaning of a symbol inside this specification. A definition has no empirical force.
- **[AS] Author-stated framework commitment.** A mathematical rendering of a current semantic constraint in the frozen contract. Treating it as part of the framework is an assumption of this formalization, not a theorem about society.
- **[REP] Representation assumption.** Extra mathematical structure chosen to realize or display the framework. It is not claimed to be uniquely intended.
- **[APP] Application/constitutive assumption.** A domain-specific measurement, causal rule, calibration, or empirical hypothesis. It must be supplied and tested in an application.
- **[THM] Uniform consequence.** A statement proved for every instance satisfying the hypotheses explicitly named in that theorem.

The key separation is:

- the framework fixes **types, admissibility conditions, and meanings of signs**;
- an application supplies **measurements and interactions**;
- a theorem derives only what follows from the declared conditions;
- empirical work decides whether an application is a useful description of any real school of thought.

No coordinate below is called truth. No interaction coefficient is inferred from nonrejection. No school grouping is forced to be a partition. No energy-density integral is called stored energy or thermodynamic entropy.

---

## 2. Minimal parametric interface

### 2.1 Belief layer: discrete contents and nonrejection

**Definition B1 (compatibility system) [DEF, AS].** A belief layer is a pair

\[
  \mathcal B=(B,\mathcal C),
\]

where:

1. \(B\) is a finite or countable set of **belief tokens**; and
2. \(\mathcal C\subseteq [B]^{<\omega}\) is a nonempty, downward-closed family of finite subsets:
   \[
   \varnothing\in\mathcal C,\qquad
   A\in\mathcal C,\ A'\subseteq A \Longrightarrow A'\in\mathcal C.
   \]

Elements of \(\mathcal C\) are the finite **jointly compatible** sets. A belief \(b\in B\) is **nonrejected** exactly when \(\{b\}\in\mathcal C\), and rejected otherwise.

Downward closure is the only logical structural axiom needed here: if a finite package is allowed, each subpackage is allowed. No closure under unions is imposed. Therefore

\[
\{b\}\in\mathcal C\text{ and }\{c\}\in\mathcal C
\quad\not\Rightarrow\quad
\{b,c\}\in\mathcal C.
\]

This exactly accommodates individually permitted but jointly incompatible beliefs.

**Why this is minimal.** One may obtain \(\mathcal C\) from classical satisfiability, a modal semantics, a database of forbidden combinations, or another domain logic, but the kernel does not require any of them. In a classical application with background theory \(T\), one possible [APP] choice is

\[
  A\in\mathcal C_T \iff T\cup A\text{ is satisfiable}.
\]

That is an implementation of the interface, not the definition of semantic truth and not an assumed algorithm for deciding satisfiability.

**Definition B2 (assertion, endorsement, and truth are separate) [DEF].** The predicates

- \(\operatorname{Asserted}(b,t)\),
- \(\operatorname{Endorsed}(b,t)\), and
- any domain interpretation or truth valuation \(v(b)\)

are optional application data. None is defined by \(\{b\}\in\mathcal C\), by a coordinate, by school membership, or by contact with scaffolding. The kernel can be instantiated without any truth valuation at all.

### 2.2 Schools: optional, overlapping groupings

**Definition S1 (school presentation) [DEF, AS].** A school presentation is an optional indexed family

\[
  \mathfrak S=(S,(w_s)_{s\in S}),
  \qquad w_s:B\to[0,1].
\]

Here \(w_s(b)\) is an application-defined degree of association of belief \(b\) with school \(s\). Crisp schools are the special case \(w_s\in\{0,1\}^B\), identified with subsets \(B_s\subseteq B\).

The interface imposes none of the following:

- \(S\) need not be nonempty;
- schools need not cover \(B\);
- a belief may have positive weight in several schools;
- schools need not be disjoint;
- the school presentation need not be unique;
- compatibility is not determined by school co-membership.

Thus unresolved school boundaries do not block local belief–surface modeling. An aggregate that uses a school must state which \(w_s\) it uses.

### 2.3 Ideal, scaffolding, and residual region

**Definition G1 (geometric carrier) [DEF, AS].** A geometric carrier consists of:

1. an ambient space \(X=\mathbb R^3\) with its Euclidean topology [REP];
2. a compact reference body \(K\subset X\) with nonempty interior [REP];
3. the **ideal/axiomatic boundary** \(I=\partial K\) [DEF];
4. a configuration set \(Q\) that excludes the ideal configuration;
5. for each \(q\in Q\), a compact worked body \(W(q)\) such that
   \[
   K\subset\operatorname{int}W(q);
   \]
6. the **worked surface/scaffolding** \(\Sigma(q)=\partial W(q)\); and
7. the **residual region**
   \[
   \Omega(q)=W(q)\setminus K.
   \]

A trajectory is a map \(t\mapsto q(t)\in Q\). **Finite-time nonattainment** means

\[
  W(q(t))\ne K \quad\text{for every finite }t\ge0.
\]

**Interpretive boundary [AS].** Shrinking separation between \(\Sigma(q(t))\) and \(I\) is called growth/progress; expanding separation is called decay. Funding, membership, morale, adoption, or institutional capacity may influence a domain law, but none replaces geometric separation as the kernel definition.

**Important convention.** \(K\) and \(I\) are reference geometry. Calling \(I\) “unoccupied” means no admissible finite-time material configuration equals the ideal boundary/body. It does not mean points of \(I\) cannot be used in a coordinate formula.

### 2.4 Orbit and contact representation

**Definition O1 (belief orbit) [DEF, AS].** For each \(b\in B\), an orbit representation is a continuous map

\[
  o_b:[0,\infty)\to X.
\]

It may be generated by an angular action, a periodic path, or another declared orbit family. The word “orbit” imposes no empirical law unless the application chooses one.

**Definition O2 (contact channel) [DEF].** A contact channel is a measurable gate

\[
  \chi_{d,b}(t,q)\in[0,1]
\]

for domain/measurement channel \(d\) and belief \(b\). For literal point contact one may choose

\[
  \chi_{d,b}(t,q)=1_{\{o_b(t)\in\Sigma(q)\}}.
\]

Soft proximity kernels are also admissible if stated. Contact does not entail causation: an interaction can still be zero when \(\chi_{d,b}>0\).

This separation formalizes “interact with the worked surface—or do not.” Orbit, contact, and causal effect are three different data fields.

### 2.5 Measurements

**Definition M1 (admissible gap measurement) [DEF, AS].** For a domain \(d\), an admissible gap measurement is a declared map

\[
  g_d:Q\to(0,\infty)
\]

with a continuous extension to the excluded ideal configuration satisfying \(g_d(K)=0\). Its units, observation window, aggregation, missing-data rule, and calibration are part of its metadata.

For ordered one-parameter scaffold families \(W(q)\), the useful subclass of **oriented radial measurements** is

\[
  g_d(q)=\psi_d(q),
  \qquad \psi_d(0)=0,
  \quad \psi_d(q)>0\ (q>0),
  \quad \psi_d'(q)>0.
\]

Examples include a calibrated scalar gap, Hausdorff distance when computable, residual volume, or required-work remaining. These are different measurements; equality among them is never presumed.

**Definition M2 (growth and decay relative to a measurement) [DEF].** At a differentiability time,

\[
\begin{array}{lll}
\dot g_d<0 &\Longleftrightarrow& d\text{-growth/progress},\\
\dot g_d>0 &\Longleftrightarrow& d\text{-decay},\\
\dot g_d=0 &\Longleftrightarrow& d\text{-stationarity at that instant}.
\end{array}
\]

This is a sign convention, not a theorem about causes. Different non-order-equivalent measurements can disagree and must not be silently aggregated.

**Definition M3 (required-work density) [DEF, AS].** A domain may supply a measurable field

\[
  \rho_d(x,q,t)\ge0\quad (x\in\Omega(q))
\]

whose declared meaning is required input per unit residual model volume removed. When integrable, the remaining required work is

\[
  C_d(q,t)=\int_{\Omega(q)}\rho_d(x,q,t)\,dV.
\]

This is not by definition stored energy, emitted energy, entropy, Euclidean distance, or realized expenditure. A static integral is an additive one-pass cost model; path dependence requires a path functional or extra state.

### 2.6 Domain-specific interactions and the family of laws

**Definition D1 (interaction channel) [DEF, AS].** For a scalar radial configuration \(q>0\), a domain-specific interaction contribution is a measurable quantity

\[
  u_{d,b}(t,q,z;\theta_d)
  =\chi_{d,b}(t,q)\,F_{d,b}(t,q,z;\theta_d),
\]

where \(z\) denotes optional application state (adoption distributions, receptivity data, effort allocations, evidence histories, or other measured covariates) and \(\theta_d\) denotes parameters.

Its geometric sign is defined by

\[
 u_{d,b}<0:\text{ inward contribution},\qquad
 u_{d,b}>0:\text{ outward contribution},\qquad
 u_{d,b}=0:\text{ inactive contribution}.
\]

The radial dynamics of a chosen model instance is

\[
  \dot q(t)=U_d(t,q,z):=u_{d,0}(t,q,z)+\sum_{b\in B_d}u_{d,b}(t,q,z),
  \tag{D}
\]

where \(B_d\subseteq B\) is finite or the series is absolutely convergent, and \(u_{d,0}\) collects nonbelief drivers.

**Definition D2 (the framework is a family) [DEF].** For each domain \(d\), the kernel exposes a class \(\mathscr F_d\) of candidate functions \(F_{d,b}\) satisfying whatever regularity and invariance conditions that application declares. The Obelisk framework is the family of model instances obtained by choosing

\[
  (g_d,\rho_d,\chi_d,F_d,z_0,\theta_d)
\]

from their admissible classes. The kernel does **not** select one universal \(F\).

Possible Bayesian updating, persistent receptivity differences, progress-seeking, and resource reallocation belong in \(z\) and \(F\) only when an application specifies them. Their origins, scales, distributions, and causal coefficients are not kernel axioms.

### 2.7 Well-posedness and nonattainment conditions

A particular dynamical application must supply enough regularity for its claimed solution concept. For the scalar results here, local absolute continuity of \(q\) and local integrability of the right-hand side suffice for the barrier proof; local Lipschitz continuity in \(q\) is a standard sufficient condition for uniqueness but is not built into every model.

**Admissibility condition NA [APP].** A selected radial law is nonattaining if along its trajectory there exists a nonnegative \(k\in L^1_{\mathrm{loc}}([0,\infty))\) such that

\[
  \dot q(t)\ge-k(t)q(t)
  \quad\text{for almost every }t,
  \qquad q(0)>0.
  \tag{NA}
\]

This is a kinetic assumption. It is not derived from the cone, nonrejection, work density, thermodynamics, or the word “ideal.”

---

## 3. Uniform theorems

### Theorem U1 — singleton nonrejection does not force joint compatibility

**Statement.** For every compatibility system \((B,\mathcal C)\), every jointly compatible finite set consists of nonrejected beliefs:

\[
 A\in\mathcal C\Longrightarrow (\forall b\in A)\ \{b\}\in\mathcal C.
\]

The converse does not hold uniformly, even for two beliefs.

**Proof.** If \(A\in\mathcal C\) and \(b\in A\), then \(\{b\}\subseteq A\); downward closure gives \(\{b\}\in\mathcal C\). For failure of the converse, take \(B=\{p,n\}\) and

\[
 \mathcal C=\{\varnothing,\{p\},\{n\}\}.
\]

Both beliefs are nonrejected, while \(\{p,n\}\notin\mathcal C\). ∎

This is a structural result about permission. It does not say either belief is true.

### Theorem U2 — barrier nonattainment

**Statement.** Let \(q:[0,T)\to\mathbb R\) be locally absolutely continuous, let \(q(0)=q_0>0\), and suppose (NA) holds with \(k\ge0\), \(k\in L^1_{\mathrm{loc}}\). Then for every finite \(t<T\),

\[
 q(t)\ge q_0\exp\!\left(-\int_0^t k(s)\,ds\right)>0.
\]

Consequently any scaffold family for which \(q>0\) means \(K\subset\operatorname{int}W(q)\) cannot attain \(K\) at finite time.

**Proof.** Define

\[
 y(t)=q(t)\exp\!\left(\int_0^t k(s)\,ds\right).
\]

The product is locally absolutely continuous. For almost every \(t\),

\[
 \dot y(t)=e^{\int_0^t k}\bigl(\dot q(t)+k(t)q(t)\bigr)\ge0.
\]

Hence \(y(t)\ge y(0)=q_0\), yielding the displayed bound. The exponential is finite and positive on every finite interval because \(k\) is locally integrable. Thus \(q(t)>0\). ∎

**What follows uniformly:** finite-time positivity.  
**What does not:** convergence to zero. For that, additional long-time information is needed. Equality \(\dot q=-kq\) converges to zero exactly when \(\int_0^\infty k=\infty\).

### Theorem U3 — measurement-relative sign transfer

**Statement.** Let \(g_d(q)=\psi_d(q)\) be an oriented radial measurement with \(\psi_d\in C^1\) and \(\psi_d'(q)>0\). Along any differentiable solution of (D),

\[
 \dot g_d(t)=\psi_d'(q(t))
 \left(u_{d,0}(t)+\sum_{b\in B_d}u_{d,b}(t)\right).
\]

Therefore the sign of measured growth/decay equals the sign of the **net** interaction, not the sign of every component. Inward and outward components may be simultaneously active.

**Proof.** Apply the one-variable chain rule to \(g_d(t)=\psi_d(q(t))\). Since \(\psi_d'>0\), multiplication by \(\psi_d'\) preserves the sign of the net sum. ∎

This theorem does not determine any \(u_{d,b}\). It only translates a selected law into the selected measurement.

### Theorem U4 — contact and causation are independent in the interface

**Statement.** The interface permits each of the four combinations

\[
 (\chi_{d,b},u_{d,b})\in
 \{(0,0),(1,0),(1,u>0),(1,u<0)\}.
\]

In particular, orbiting contact does not entail surface movement.

**Proof.** By Definition D1, \(u=\chi F\). Choose respectively \((\chi,F)=(0,F),(1,0),(1,F_+),(1,F_-)\) with \(F_+>0\) and \(F_-<0\). All satisfy the type signature. ∎

This is an admissibility fact, not an empirical assertion that every combination occurs in a real domain.

---

## 4. Explicit three-dimensional construction

### 4.1 Data

All values in this section are explicit.

#### Beliefs and compatibility

Let

\[
 B=\{b_{\mathrm{in}},b_{\mathrm{out}},b_0\}
\]

and

\[
 \mathcal C=
 \{\varnothing,
   \{b_{\mathrm{in}}\},\{b_{\mathrm{out}}\},\{b_0\},
   \{b_{\mathrm{in}},b_0\},
   \{b_{\mathrm{out}},b_0\}\}.
 \tag{C}
\]

Every belief is nonrejected. The two active beliefs are jointly incompatible because
\(\{b_{\mathrm{in}},b_{\mathrm{out}}\}\notin\mathcal C\).

Use two crisp schools

\[
 S_1=\{b_{\mathrm{in}},b_0\},\qquad
 S_2=\{b_{\mathrm{out}},b_0\}.
\]

They overlap at \(b_0\) and do not form a partition.

#### Ideal cone and scaffold

Let

\[
 K=\{(x,y,z)\in\mathbb R^3:
       0\le z\le1,
       x^2+y^2\le(1-z)^2\}.
 \tag{K}
\]

This is a compact solid circular cone of radius and height one. Its ideal boundary is \(I=\partial K\). Set

\[
 c=(0,0,1/4)\in\operatorname{int}K.
\]

For \(q>0\), define

\[
 W(q)=c+(1+q)(K-c),
 \qquad \Sigma(q)=\partial W(q),
 \qquad \Omega(q)=W(q)\setminus K.
 \tag{W}
\]

Let time \(t\ge0\), initial gap \(q(0)=1\), and interaction contributions

\[
 u_{b_{\mathrm{in}}}(t,q)=-2q,
 \qquad
 u_{b_{\mathrm{out}}}(t,q)=+q,
 \qquad
 u_{b_0}(t,q)=0.
 \tag{I}
\]

Thus

\[
 \dot q=-2q+q+0=-q,
 \qquad q(t)=e^{-t}.
 \tag{Q}
\]

The coefficients in (I) are a [REP] witness law. They are not inferred from labels such as “in” or “out,” from school membership, or from compatibility.

#### Literal rotating contacts

Choose phase offsets

\[
 \phi_{\mathrm{in}}=0,
 \quad \phi_{\mathrm{out}}=2\pi/3,
 \quad \phi_0=4\pi/3.
\]

For each belief \(b\), define a rotating base-rim anchor on \(\partial K\),

\[
 a_b(t)=(\cos(t+\phi_b),\sin(t+\phi_b),0),
\]

and an orbit point

\[
 o_b(t)=c+(1+q(t))(a_b(t)-c).
 \tag{O}
\]

Use literal contact gates \(\chi_b(t)=1_{\{o_b(t)\in\Sigma(q(t))\}}\).

#### Measurements and required-work density

Take the scalar gap measurement

\[
 g(q)=q
\]

and the constant required-work density

\[
 \rho(x,q,t)=1
\quad\text{for }x\in\Omega(q).
\]

Since \(\operatorname{Vol}(K)=\pi/3\), homothetic volume scaling gives

\[
 C(q)=\int_{\Omega(q)}1\,dV
      =\frac\pi3\bigl((1+q)^3-1\bigr).
 \tag{R}
\]

This \(C\) is a model-volume removal cost in chosen units. No thermodynamic meaning is attached.

### Theorem E1 — non-vacuous existence and relative consistency by construction

**Statement.** In the ordinary Euclidean/real-analysis background, the data (C)–(R) define a model instance satisfying properties 1–10 listed in §0. More explicitly, for every finite \(t\ge0\):

1. \(K\subset\operatorname{int}W(q(t))\), hence \(\Sigma(q(t))\cap I=\varnothing\) and \(W(q(t))\ne K\);
2. \(d_H(W(q(t)),K)>0\), while \(d_H(W(q(t)),K)\to0\) as \(t\to\infty\);
3. all three beliefs literally contact the worked surface and rotate about its axis;
4. \(u_{b_{\mathrm{in}}}<0\), \(u_{b_{\mathrm{out}}}>0\), and \(u_{b_0}=0\);
5. net measured motion is inward, \(\dot g=-q<0\);
6. \(\Omega(q(t))\) is nonempty and \(0<C(q(t))<\infty\);
7. the two active beliefs are individually nonrejected but jointly incompatible; and
8. the construction supplies no semantic truth coordinate.

**Proof.**

**Step 1: the ideal is a genuine 3D compact body and \(c\) is interior.**  
The set \(K\) is closed and bounded, hence compact. For every \(z\in(0,1)\), its horizontal section is the disk of radius \(1-z\); therefore \(K\) has nonempty 3D interior. At \(c=(0,0,1/4)\), both height inequalities are strict and radial distance \(0\) is strictly below \(3/4\), so \(c\in\operatorname{int}K\).

**Step 2: every positive homothetic scaffold strictly contains \(K\).**  
Translate by \(-c\), writing \(K'=K-c\). Since \(c\in\operatorname{int}K\), there is \(\varepsilon>0\) with the closed ball \(\overline B_\varepsilon(0)\subset K'\). Convexity of the cone gives, for each \(x\in K'\) and every \(v\in B_\varepsilon(0)\),

\[
 x+qv
 =(1+q)\left(\frac{x}{1+q}+\frac{qv}{1+q}\right).
\]

The parenthesized point is a convex combination of \(x\in K'\) and \(v\in K'\), hence lies in \(K'\). Thus

\[
 K'+qB_\varepsilon(0)\subset(1+q)K'.
\]

Every point of \(K'\) consequently has a neighborhood inside \((1+q)K'\), proving
\(K\subset\operatorname{int}W(q)\) for every \(q>0\). Boundaries of a set and of a strict interior subset are disjoint, so \(I\cap\Sigma(q)=\varnothing\). In particular \(W(q)\ne K\) and \(\Omega(q)\ne\varnothing\).

**Step 3: the selected law exists globally and never attains \(q=0\).**  
Summing (I) gives \(\dot q=-q\). Direct differentiation verifies that the unique solution with \(q(0)=1\) is \(q(t)=e^{-t}\). It is strictly positive for every finite \(t\) and tends to zero as \(t\to\infty\). Theorem U2 also applies with \(k=1\). Step 2 therefore proves strict finite-time geometric nonattainment.

**Step 4: positive finite-time separation and asymptotic approach.**  
For any \(x\in K\), the corresponding point

\[
 y=c+(1+q)(x-c)\in W(q)
\]

satisfies \(\|y-x\|=q\|x-c\|\). Since \(K\subset W(q)\), this gives

\[
 d_H(W(q),K)
 \le q\max_{x\in K}\|x-c\|.
 \tag{H}
\]

The maximum is finite by compactness, and (H) tends to zero with \(q(t)\). For strict positivity at finite time, take \(x_*=(1,0,0)\in K\) and

\[
 y_*=c+(1+q)(x_*-c)=
 (1+q,0,-q/4)\in W(q).
\]

Since every point of \(K\) has \(z\ge0\), \(y_*\notin K\); as \(K\) is closed, \(\operatorname{dist}(y_*,K)>0\). Hence \(d_H(W(q),K)>0\).

**Step 5: literal orbit and contact.**  
Each \(a_b(t)\) lies on the base rim of \(K\), hence on \(\partial K\). An invertible affine map sends the boundary of a compact convex body to the boundary of its image. The map

\[
 h_q(x)=c+(1+q)(x-c)
\]

is invertible for \(q>0\), so \(o_b(t)=h_{q(t)}(a_b(t))\in\partial W(q(t))=\Sigma(q(t))\). Therefore \(\chi_b(t)=1\) for all three beliefs and all finite times. Their first two coordinates are

\[
 (1+q(t))(\cos(t+\phi_b),\sin(t+\phi_b)),
\]

which rotate about the vertical axis; the radial contraction reflects scaffold motion and does not erase the angular orbit.

**Step 6: inward, outward, and inactive interactions coexist.**  
Because \(q(t)>0\), (I) gives

\[
 -2q(t)<0,\qquad q(t)>0,\qquad 0=0.
\]

Thus the inward and outward channels are both active while \(b_0\) is inactive despite literal contact. Their sum is \(-q(t)\), and with \(g(q)=q\), Theorem U3 gives \(\dot g=-q<0\). This is net growth under the sign convention, not the claim that the outward interaction vanished.

**Step 7: residual work is positive and finite.**  
Homothety in three dimensions multiplies volume by \((1+q)^3\). Since \(K\subset W(q)\) and \(\operatorname{Vol}(K)=\pi/3\),

\[
 \operatorname{Vol}(\Omega(q))
 =\operatorname{Vol}(W(q))-\operatorname{Vol}(K)
 =\frac\pi3((1+q)^3-1).
\]

For finite \(t\), \(0<q(t)\le1\), so this quantity is strictly positive and finite. Constant \(\rho=1\) makes it exactly the required-work integral (R).

**Step 8: logical requirements.**  
Inspection of (C) shows every singleton is in \(\mathcal C\), while the active pair is absent. Downward closure holds because every subset of either listed two-element set is listed. Hence \((B,\mathcal C)\) is a compatibility system, and the required individual/joint distinction is realized. The school sets overlap at \(b_0\).

**Step 9: coordinates do not encode semantic truth.**  
The only maps from beliefs to points are the freely selected phase labels \(b\mapsto\phi_b\) and orbit maps (O). No valuation \(v:B\to\{0,1\}\) occurs in any definition or proof. The compatibility relation is specified independently in (C). Permuting the three phase offsets leaves (C), all interaction signs, \(q(t)\), and every geometric conclusion unchanged. Conversely, changing \(\mathcal C\) while holding every coordinate fixed changes compatibility without changing geometry. Thus semantic truth is neither defined nor inferable from coordinates in this construction.

All listed properties have now been established. ∎

### Corollary E1.1 — finite total removal cost can coexist with infinite arrival time

Along the construction,

\[
 C(q(t))\downarrow0,
 \qquad
 \int_0^\infty -\frac{d}{dt}C(q(t))\,dt=C(1)=\frac{7\pi}{3}<\infty,
\]

while \(q(t)>0\) for every finite time.

**Proof.** The formula for \(C\) is differentiable and strictly increasing in \(q\); \(q(t)=e^{-t}\downarrow0\). The fundamental theorem of calculus gives the integral as \(C(1)-\lim_{t\to\infty}C(q(t))=C(1)\). Since \((1+1)^3-1=7\), \(C(1)=7\pi/3\). Nonattainment was proved in E1. ∎

This refutes any attempted inference “finite total required work implies finite-time arrival.”

---

## 5. Assumption ledger

### 5.1 Author-stated commitments rendered as framework assumptions [AS]

1. The unit of analysis may be one or more schools of thought interacting with espoused ideals.
2. Beliefs are discrete items and may belong to one or multiple schools.
3. School boundaries are optional/open, not a mandatory fixed partition.
4. Membership of the axiomatic space means nonrejection, not deduction.
5. Individually nonrejected beliefs need not be jointly compatible.
6. Beliefs may orbit and may interact with the worked surface—or not.
7. The ideal is approachable and unoccupied; separation does not reach zero at finite time.
8. The worked surface is scaffolding around an ideal edge/core, with an intervening residual region.
9. Shrinking gap is growth/progress and expanding gap is decay.
10. Measurements and belief-to-surface interactions are domain-specific.
11. Required-work density means required input per unit residual region removed.
12. Semantic height/organization is not correctness, probability, confidence, or authority.

These commitments delimit the requested current framework. They are not derived empirical facts.

### 5.2 Representation choices [REP]

1. Euclidean \(\mathbb R^3\) as carrier.
2. A compact solid circular cone as the reference body.
3. Homothetic scaffolds indexed by one scalar \(q\).
4. Euclidean topology and Hausdorff distance.
5. Circular angular orbits with unit angular speed.
6. Crisp rather than weighted schools in the witness.
7. A constant required-work density in the witness.
8. Interaction coefficients \((-2q,+q,0)\).

The theorem proves that these choices coexist. It does not prove that they are unique, canonical, semantically intrinsic, or empirically calibrated.

### 5.3 Application/empirical assumptions [APP]

An actual use must supply or justify at least:

1. the belief-tokenization rule and evidence for rejection/joint compatibility;
2. school weights or grouping rules if school aggregates are used;
3. the chosen measurement, units, window, and observational procedure;
4. the orbit/contact interpretation if it is claimed to describe behavior rather than visualize it;
5. the constitutive functions \(F_{d,b}\), covariates, delays, noise, and initial data;
6. any Bayesian prior/update model, receptivity measure, and link to adoption;
7. any progress-seeking or resource-allocation response;
8. the required-work density and whether costs are additive or path-dependent;
9. well-posedness and nonattainment conditions for the selected dynamics; and
10. evidence connecting predictions to a real domain.

Measurement choice alone does not supply item 5. A theorem conditional on item 5 does not validate item 5.

### 5.4 What follows uniformly [THM]

1. Downward closure makes joint compatibility imply singleton nonrejection (U1).
2. Singleton nonrejection does not imply joint compatibility (U1 counterexample).
3. Barrier condition (NA) guarantees finite-time nonattainment (U2).
4. For strictly oriented radial measurements, the sign of measured change is the sign of the net interaction (U3).
5. Contact can coexist with inactivity, inward effect, or outward effect (U4).
6. The explicit 3D instance realizes all requested coexistence properties (E1).

Nothing stronger is claimed uniformly across every admissible measurement and interaction family.

---

## 6. Minimal counterexamples to overclaims

Each item is a mathematical countermodel to an inference, not an empirical counterexample to the author's proposed mechanisms.

### C1. “Individually nonrejected” does not mean “jointly compatible”

Take \(B=\{p,n\}\) and \(\mathcal C=\{\varnothing,\{p\},\{n\}\}\). Both singletons are allowed; the pair is not. This is the two-belief minimum.

### C2. Pairwise compatibility does not guarantee full joint compatibility

Take \(B=\{a,b,c\}\) and let \(\mathcal C\) contain every proper subset of \(B\), but not \(B\) itself. Every pair is compatible, while the triple is not. Any aggregate that checks only pairwise conflicts can therefore overstate joint admissibility.

### C3. Presence, adoption, orbit, or contact does not force motion

Use one belief with \(\chi=1\), \(F=0\), and \(q(t)=q_0>0\). The belief can orbit on \(\Sigma(q_0)\) forever while the scaffold is stationary. This is also realized by \(b_0\) in E1 even while other beliefs move the surface.

### C4. Geometry and measurement do not select a causal sign

Fix the same cone, scaffold family, measurement \(g(q)=q\), and initial \(q_0>0\). The two locally Lipschitz laws

\[
 \dot q=-q
 \quad\text{and}\quad
 \dot q=+q
\]

produce respectively shrinking and expanding gaps. Both retain \(q(t)>0\) for every finite time. Therefore the geometry and measurement do not determine growth rather than decay.

### C5. Simultaneous inward and outward interactions do not determine the net sign

With \(q>0\):

- \((-2q,+q)\) gives net inward motion;
- \((-q,+2q)\) gives net outward motion;
- \((-q,+q)\) gives stationarity.

The mere existence of opposing active channels yields no aggregate conclusion.

### C6. A divergent marginal density need not imply infinite total work

In a unit-area planar shell at normal distance \(s\in(0,\varepsilon]\) from an ideal surface, let \(\rho(s)=s^{-1/2}\). Then \(\rho(s)\to\infty\) as \(s\downarrow0\), but

\[
 \int_0^\varepsilon s^{-1/2}\,ds=2\sqrt\varepsilon<\infty.
\]

Hence “last-mile density diverges” does not by itself establish infinite total required work. Shell geometry and the divergence exponent matter.

### C7. Positive work density does not guarantee nonattainment

Take \(q(0)=1\), constant positive density, and

\[
 \dot q=-\sqrt q
\]

until arrival. Solving gives \(q(t)=(1-t/2)^2\) for \(0\le t\le2\), so the ideal is reached at finite time \(2\). The failure is exactly the absence of a barrier such as (NA); indeed \(-\sqrt q\) is more negative than \(-kq\) near zero for every fixed finite \(k\).

### C8. Finite required work does not imply finite arrival time

The E1 trajectory has total remaining initial work \(7\pi/3\) and yet takes infinite time to approach \(q=0\). Cost and kinetics are distinct inputs.

### C9. Coordinates do not determine truth or compatibility

Keep three geometric orbit points fixed. Equip their labels first with the compatibility system (C), then with the full simplex \(2^B\). The coordinates are identical, but one model has an incompatible pair and the other does not. Conversely, permuting orbit phases preserves compatibility. Therefore no compatibility or truth relation follows from coordinates alone.

### C10. Overlapping schools cannot be treated as a partition without loss

Let \(S_1=\{a,c\}\) and \(S_2=\{b,c\}\). Counting by disjoint partition either double-counts \(c\), drops one association, or invents a tie-breaking rule. The kernel therefore accepts weighted/overlapping membership and requires an aggregator to state how overlaps are handled.

### C11. A mean adoption level does not identify an adoption distribution

The distributions \(\tfrac12\delta_0+\tfrac12\delta_1\) and \(\delta_{1/2}\) have the same mean \(1/2\) but different dispersion and no identical individual states. Any interaction sensitive to thresholds can distinguish them. Thus an application may pass a distribution in \(z\); the kernel does not silently replace it with a mean.

### C12. Full collapse cannot both erase and retain rejection information

Map every belief state, including a rejected marker and a permitted marker, to one geometric point. That map is coherent as a lossy representation but cannot recover which source marker was rejected. If rejection status must remain queryable, it must be retained in \(\mathcal C\), another channel, or a finer representation. Geometric coincidence is not semantic equality.

---

## 7. Interface for other workstreams

The following contract is sufficient for another workstream to build a representation, dynamics, inference, or empirical layer without changing the kernel.

### 7.1 Required inputs

```text
BeliefLayer:
  beliefs: discrete IDs B
  compatible(finite_set_of_beliefs) -> bool
  invariant: downward closed; empty set compatible

SchoolPresentation (optional):
  school_ids: S (possibly empty)
  membership_weight(s, b) in [0,1]
  no cover/disjointness assumption

Geometry:
  ideal_body K subset R^3
  ideal_boundary I = boundary(K)
  configuration q in Q, with ideal excluded
  worked_body W(q), with K subset interior(W(q))
  scaffold Sigma(q) = boundary(W(q))
  residual Omega(q) = W(q) minus K

BeliefRepresentation:
  orbit o_b(t)
  contact gate chi[d,b](t,q) in [0,1]

DomainMeasurement[d]:
  gap g_d(q) > 0, ideal extension g_d(K)=0
  metadata: units, orientation, window, aggregation, missingness
  optional work density rho_d(x,q,t) >= 0

DomainDynamics[d]:
  optional state z and parameters theta_d
  interaction F[d,b](t,q,z;theta_d)
  u[d,b] = chi[d,b] * F[d,b]
  nonbelief term u[d,0]
  q_dot = u[d,0] + sum_b u[d,b]
  solution concept and regularity assumptions
  if nonattainment is claimed: barrier or another proved invariant
```

### 7.2 Required outputs and checks

A conforming workstream should report:

1. which fields are definitions, representational choices, or empirical assumptions;
2. whether each belief is rejected/nonrejected and whether claimed combinations are jointly compatible;
3. how school overlap is aggregated;
4. whether orbit, contact, and interaction are separately represented;
5. which measurement defines each growth/decay statement;
6. signs of individual interactions and their net sum;
7. the proof or test that solutions stay in \(Q\);
8. whether nonattainment is assumed or derived from a named condition;
9. units and meaning of \(\rho\) and \(C\);
10. what remains invariant under coordinate relabeling; and
11. empirical claims separately from mathematical consequences.

### 7.3 Safe theorem-use rules

- Use U1 only for compatibility/nonrejection; it gives no truth valuation.
- Use U2 only after verifying its differential inequality and regularity along the selected trajectory.
- Use U3 only for an oriented radial measurement with \(\psi'>0\); do not transfer its sign claim to an arbitrary statistic.
- Use E1 only as an existence/coherence witness; do not cite its coefficients as the social law.
- A new domain law should be added as another member of \(\mathscr F_d\), not silently promoted to a universal primitive.

---

## 8. Exact limits of this result

### Proved here

- A minimal typed family of current Obelisk models is mathematically specifiable.
- Optional/overlapping schools and individually permitted but jointly incompatible beliefs fit the same model.
- Orbit, contact, and causal interaction can be kept distinct.
- Ideal, scaffold, residual region, measurements, and required-work density can be typed without conflating their meanings.
- A standard 3D cone admits an explicit nonattaining trajectory with inactive, inward, and outward belief interactions.
- The requested coexistence conditions are non-vacuous in the stated mathematical background.
- Barrier nonattainment and measurement-relative sign results hold uniformly under their named hypotheses.

### Not proved, and intentionally not assumed

- that every school of thought is well represented by this family;
- that a circular cone, homothety, Euclidean distance, or the selected orbits are canonical;
- that semantic truth, potency, correctness, or authority has a Euclidean coordinate;
- that nonrejection is computably decidable in every application;
- that Bayesian updating is the unique account of receptivity;
- that receptivity has a selected scale, distribution, or biological origin;
- that adoption equals progress or that a mean summarizes adoption adequately;
- that resource reallocation necessarily causes geometric decay;
- that required-work density is physical energy density or that it diverges near the ideal;
- that energy, entropy, Gödel incompleteness, or cone geometry selects the interaction law;
- that every admissible measurement agrees on growth/decay;
- that the entire mathematical background is formally consistent; or
- that the current framework is a universal empirical theory.

The result is therefore a complete proof of the stated **existence/coherence and uniform conditional claims**, not a disguised proof of a universal social law.

---

## 9. Source boundary

The semantic constraints were taken from:

- `/Users/founder/exports/obelisk-proof-2026-09-20_072235/SOURCE_CONTRACT.md`;
- the read-only prior proof at `/Users/founder/exports/obelisk-proof-followup-2026-09-19/proof.md`;
- the read-only earlier formal research at `/Users/founder/exports/obelisk-formal-research-2026-09-19/formal-research.md`; and
- the source-faithful editorial reference `semantic-geometry-and-limits.md`.

The earlier artifacts supplied useful constructions and warnings. This report changes the target to the latest framework: it does not require an exhausted-work phase, does not make institutions the unit of analysis, and treats interactions as a parameterized application family.
