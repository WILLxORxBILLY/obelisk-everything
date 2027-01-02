# Typed semantic/physical composition for the Obelisk kernel

**Workstream:** 11-semantic-composition  
**Version boundary:** frozen author contract of 2026-09-20  
**Result:** exact region theorem, lossy-resolution theorem, two-map composition theorem, required-work audit, and counterexamples

## 0. Verdict

The integration gap can be closed non-vacuously, but only by keeping two representations typed and separate.

1. A finite or countable downward-closed compatibility complex has an exact region semantics. Its “worlds” can be taken to be the compatible finite sets themselves. For each belief `b`, the region of worlds containing `b` represents nonrejection. For every finite package `F`, joint nonrejection is equivalent to nonempty intersection of the regions for its members.
2. Those worlds can be assigned nonempty, disjoint sectors of a disk and transported to slices of a genuine three-dimensional cone. This gives a geometric realization of the exact intersection theorem.
3. Declared quotient maps between world sets give lossy semantic-resolution levels. Direct image preserves emptiness/nonemptiness and arbitrary unions exactly. It does not generally preserve intersections, complements, or set differences. Joint nonrejection remains exact at every level only if the joint region is computed as the direct image of the fine joint region; overlap of separately coarsened individual regions is not enough.
4. Literal rotating contact markers can simultaneously live on an outer scaffold through a different map. A semantic content is a region of compatibility worlds; a marker is a physical/interaction point. Their common belief label relates them. They need not—and in the explicit construction cannot—be the same point.
5. “Required work remaining” is not automatically an admissible gap merely because it is written as an integral. Finiteness requires integrability. Vanishing at the ideal requires an absolute-continuity/uniform-integrability condition; a static integrable density on nested residual sets is a clean sufficient condition. Positivity and strict orientation require positive mass in every residual set and shell. Calling the integral path-independent remaining work additionally requires a static additive cost model. Without those hypotheses it can be infinite, fail to vanish, change while geometry is fixed, or vanish despite a positive geometric gap.

The exact region and composition results are mathematical existence/coherence theorems. They do not make any represented belief true. They do not provide a measured semantic metric, a canonical orientation, a canonical cone, or an empirical law.

## 1. Attribution and type boundary

### 1.1 Author-stated constraints `[AS]`

The frozen contract states that:

- membership in axiomatic semantic space means nonrejection, not deduction or truth;
- individually nonrejected beliefs need not be jointly compatible;
- semantic height means resolution, not correctness, probability, confidence, proof depth, or authority;
- discrete beliefs can rotate about the axiomatic surface and can interact with outer scaffolding or fail to do so;
- required energy density means required input per unit residual region removed;
- the ideal and scaffold remain distinct, and measurements/dynamics are application-dependent.

### 1.2 Editor-added representation choices `[REP-ED]`

The following are constructions supplied in this workstream. They are **not silently attributed to the author**:

- compatibility worlds `X = C`;
- regions `E_b = {A in C : b in A}`;
- a disk partition into world sectors;
- a conical carrier for the sector display;
- quotient partitions as semantic-resolution levels;
- existential direct image as the rule for accepted lossy abstraction;
- the separate semantic-region map and scaffold-marker map;
- angular phase choices and a homothetic outer scaffold;
- sufficient regularity conditions under which a required-work integral is a gap score.

The author has not ratified this two-map semantics, the sector ordering, the direction in which height displays coarsening, or a numerical spacing of resolution levels. The result proves that this interpretation is coherent and useful, not that it is uniquely intended.

### 1.3 Explicit types

Let

- `B` be a finite or countable set of belief tokens;
- `C ⊆ [B]^{<ω}` be a nonempty downward-closed compatibility complex;
- `X_sem := C` be the set of compatibility worlds;
- `D_R` be a geometric base disk;
- `K_sem` be the solid conical semantic carrier;
- `W(q)` be an outer worked body, with `K_sem ⊂ int W(q)`;
- `Σ(q) = ∂W(q)` be the physical/interaction scaffold.

A semantic interpretation has codomain `P(X_sem)` or, after drawing, `P(K_sem)`. A contact marker has codomain `Σ(q)`. A truth valuation, if an application supplies one, has a further and independent type. No equality between these codomains is used.

## 2. Exact semantic-content representation

### Definition 2.1 — compatibility complex `[DEF, AS]`

A compatibility complex is `(B,C)` where `B` is finite or countable and

\[
  \varnothing\in\mathcal C\subseteq[B]^{<\omega},\qquad
  A\in\mathcal C,\,A'\subseteq A\Longrightarrow A'\in\mathcal C.
\]

A finite package `F ⊆ B` is **jointly nonrejected** iff `F ∈ C`. A singleton belief `b` is nonrejected iff `{b} ∈ C`. These are permission/compatibility predicates only.

### Definition 2.2 — compatibility worlds and content regions `[REP-ED]`

Set

\[
  X:=\mathcal C,
  \qquad
  E_b:=\{A\in\mathcal C:b\in A\}\subseteq X.
\]

For a finite `F ⊆ B`, also put

\[
  E_F:=\{A\in\mathcal C:F\subseteq A\}.
\]

The elements of `X` are called **compatibility worlds** to avoid suggesting complete truth assignments. They are finite admissible packages, and can be nonmaximal.

### Theorem SC1 — exact finite joint-nonrejection theorem

**Statement.** For every finite or countable compatibility complex `(B,C)` and every finite `F ⊆ B`,

\[
  E_F=\bigcap_{b\in F}E_b
  \quad\text{and}\quad
  F\in\mathcal C
  \Longleftrightarrow
  E_F\ne\varnothing
  \Longleftrightarrow
  \bigcap_{b\in F}E_b\ne\varnothing.
  \tag{SC1}
\]

For `F=∅`, the intersection is `X=C`, which is nonempty.

**Proof.** For any `A∈X=C`,

\[
 A\in\bigcap_{b\in F}E_b
 \Longleftrightarrow
 (\forall b\in F)\ b\in A
 \Longleftrightarrow
 F\subseteq A
 \Longleftrightarrow
 A\in E_F.
\]

This proves the set equality. If `F∈C`, then `F∈E_F`, so `E_F` is nonempty. Conversely, if `A∈E_F`, then `F⊆A` and `A∈C`; downward closure gives `F∈C`. ∎

### Corollary SC1.1 — singleton permission and incompatibility coexist

`E_b≠∅` iff `{b}∈C`. It is possible that `E_b` and `E_c` are individually nonempty but disjoint: take

\[
 B=\{b,c\},\qquad
 \mathcal C=\{\varnothing,\{b\},\{c\}\}.
\]

Then `E_b={{b}}`, `E_c={{c}}`, and `E_b∩E_c=∅`.

### Why SC1 is non-vacuous and what it does not say

SC1 represents every finite compatibility query exactly, including higher-order failures not detected pairwise. It does not define truth. In particular:

- a region may be nonempty although the represented belief is false under some independently supplied valuation;
- no valuation is needed for SC1;
- a compatibility world is not asserted to be a possible physical world or a complete theory;
- countability is used for the disk-sector construction below, not for the set-theoretic proof of SC1.

## 3. Disk and cone realization

### Definition 3.1 — nonempty world-sector partition `[REP-ED]`

Because `B` is finite or countable and every member of `C` is finite, `X=C` is finite or countable. Enumerate it as `X={x_i}` with `x_0=∅`.

Fix `R>0`. If `X` has `N<∞` elements, partition the angular interval `[0,2π)` into `N` half-open intervals of width `2π/N`. If `X` is countably infinite, let the `i`th interval have width

\[
  \ell_i=2\pi 2^{-(i+1)};
  \qquad \sum_{i=0}^{\infty}\ell_i=2\pi.
\]

Let `I_i` be the resulting consecutive half-open intervals. In the disk

\[
 D_R=\{(u,v):u^2+v^2\le R^2\},
\]

define `P_i` to contain all nonzero polar points with angle in `I_i`, and assign the origin to `P_0` only. Then `{P_i}` is a disjoint Borel partition of `D_R`; every `P_i` is nonempty and has positive area.

Define the exact disk region

\[
  S_b:=\bigcup_{x_i\in E_b}P_i.
\]

### Definition 3.2 — cone transport `[REP-ED]`

Fix `H>0` and let

\[
 K_{\rm sem}=\{(x,y,z):0\le z\le H,\ x^2+y^2\le R^2(1-z/H)^2\}.
\]

For `p=(u,v)∈D_R` and `0≤z≤H`, define

\[
  \Phi_z(p)=((1-z/H)u,(1-z/H)v,z).
  \tag{1}
\]

For `z<H`, `Φ_z` is a bijection from `D_R` to the horizontal slice of `K_sem` at height `z`. At `z=H`, it maps every base point to the apex.

At an exact, nonapical display slice `z_*<H`, define

\[
  \widehat E_b(z_*):=\Phi_{z_*}(S_b).
\]

### Theorem SC2 — geometric realization of exact compatibility

**Statement.** At every fixed `z_*<H` and for every finite `F⊆B`,

\[
 F\in\mathcal C
 \Longleftrightarrow
 \bigcap_{b\in F}\widehat E_b(z_*)\ne\varnothing.
 \tag{SC2}
\]

Every nonrejected belief has a nonempty geometric region; every rejected belief has the empty region.

**Proof.** A disjoint partition induces an injective Boolean-algebra map

\[
 \Gamma:\mathcal P(X)\to\mathcal P(D_R),
 \qquad
 \Gamma(Y)=\bigcup_{x_i\in Y}P_i.
\]

Indeed, membership of any sector `P_i` recovers whether `x_i∈Y`. It follows directly from disjointness that `Γ` preserves arbitrary unions, intersections, and complements. The map `Φ_{z_*}` is injective, so direct image under it also preserves intersections. Applying these facts to SC1 gives

\[
 \bigcap_{b\in F}\widehat E_b(z_*)
 =\Phi_{z_*}\!\left(\Gamma\!\left(\bigcap_{b\in F}E_b\right)\right),
\]

which is nonempty exactly when `F∈C`. ∎

### Limits of the geometry

The enumeration, sector widths, angular orientation, `R`, `H`, and cone are drawing choices. Positive sector area is not probability, semantic weight, truth, adoption, or importance. Angular adjacency is not semantic similarity. Euclidean distance is not a measured semantic metric. The regions are representational subsets, not material occupants: drawing a content region in `K_sem` (or mapping a nonempty region to the apex) does not assert that a finite-time material configuration occupies or attains the ideal.

## 4. Declared semantic-resolution levels and lossy abstraction

### Definition 4.1 — accepted lossy abstraction `[REP-ED]`

For this workstream, an **accepted lossy abstraction** is a surjective map

\[
  q:X\twoheadrightarrow Y
\]

from compatibility worlds to declared resolution cells, together with the existential direct-image operator

\[
  D_q(U):=q[U]\subseteq Y.
\]

The coarse region for `b` is `E_b^q=D_q(E_b)`. For a finite package `F`, its correctly propagated joint region is

\[
  J_q(F):=D_q(E_F)
  =D_q\!\left(\bigcap_{b\in F}E_b\right).
  \tag{2}
\]

A hierarchy consists of levels `λ` with quotient maps `q_λ:X→Y_λ`. If level `μ` is coarser than `λ`, there is a surjection `r_{λμ}:Y_λ→Y_μ` satisfying

\[
  q_\mu=r_{\lambda\mu}\circ q_\lambda.
  \tag{3}
\]

This factorization, not Euclidean height by itself, is the definition of coarsening.

### Theorem SC3 — exact preservation and loss laws

**Statement.** For every accepted lossy abstraction `q:X→Y`:

1. **emptiness and nonemptiness:**
   \[
   D_q(U)=\varnothing\Longleftrightarrow U=\varnothing;
   \]
2. **monotonicity:** `U⊆V ⇒ D_q(U)⊆D_q(V)`;
3. **arbitrary unions:**
   \[
   D_q\!\left(\bigcup_iU_i\right)=\bigcup_iD_q(U_i);
   \]
4. **intersections only one way:**
   \[
   D_q\!\left(\bigcap_iU_i\right)\subseteq\bigcap_iD_q(U_i),
   \]
   and the inclusion can be strict;
5. **complements and differences are not preserved in general**;
6. if all relevant `U_i` are unions of whole `q`-fibers (equivalently, `q`-saturated), finite intersections, complements, and differences are preserved exactly;
7. for every finite `F⊆B`,
   \[
   F\in\mathcal C
   \Longleftrightarrow
   J_q(F)\ne\varnothing;
   \tag{4}
   \]
   but in general
   \[
   F\in\mathcal C
   \not\Longleftrightarrow
   \bigcap_{b\in F}E_b^q\ne\varnothing;
   \tag{5}
   \]
8. along a refinement hierarchy satisfying (3),
   \[
   r_{\lambda\mu}[D_{q_\lambda}(U)]=D_{q_\mu}(U)
   \]
   for every `U⊆X`, including every individual and joint region.

**Proof.** A function has an image point exactly when its source set has an element, proving item 1. Items 2 and 3 are elementary image laws. If `y` is the image of one point lying in every `U_i`, then `y` lies in every separate image, proving item 4's inclusion. The reverse can fail because different points in the same fiber can witness membership in different sets. The same fiber mixing causes failures of complement and difference.

If `U` is saturated, `U=q^{-1}(q[U])`; membership is constant on each fiber. Therefore ordinary Boolean operations can be performed cellwise, proving item 6. Item 7 follows from SC1 and item 1 applied to `E_F`. Equation (5) is refuted by Counterexample 6.1 below. Finally, (3) gives

\[
 r_{\lambda\mu}[q_\lambda[U]]
 =(r_{\lambda\mu}\circ q_\lambda)[U]
 =q_\mu[U].
\]

∎

### Corollary SC3.1 — cone display of levels

Assign each declared level `λ` a height `h_λ∈[0,H]`. Partition the base into its `q_λ`-fibers by taking unions of exact world sectors. At `h_λ<H`, carry those cell regions by `Φ_{h_λ}`. At the apex, direct image of a nonempty region is the apex and direct image of the empty region is empty.

If increasing height is chosen to mean coarsening, require `h_λ<h_μ` whenever `μ` is declared coarser than `λ`. This is a convention. The safe query rule at every level is:

> Test joint nonrejection through the propagated joint region `J_{q_λ}(F)`, or return “unresolved”; do not infer it from overlap of the separately coarsened individual regions.

### Height correction relative to the old proof

The old proof's explicit sentence enumeration did support eventual separation for that particular hierarchy: once a sentence's coordinate was observed, it was constant on cells. That conclusion depended on the enumeration being exhaustive and on the complete-theory construction. It is not a consequence of cone height alone and does not automatically transfer to an arbitrary compatibility complex or arbitrary declared hierarchy.

The corrected general statement is:

- height is a label attached to a declared quotient level;
- the factorization (3) establishes refinement/coarsening;
- Euclidean height difference does not measure how much semantic resolution was lost;
- eventual separation holds only if the hierarchy is explicitly **point-separating** (for distinct worlds `x,x'`, some level has `q_λ(x)≠q_λ(x')`) or reaches the identity partition;
- the apex can represent total existential collapse, preserving only empty versus nonempty, but it is not a nontrivial truth or conjunction evaluator;
- the orientation could be reversed in another drawing, although this cone's apex naturally visualizes maximal collapse. No orientation is canonical.

Thus this report does not claim a measured semantic metric or a canonical vertical direction.

## 5. Composition with rotating outer-scaffold markers

### Definition 5.1 — two maps `[REP-ED]`

At semantic level `λ`, define

\[
  \sigma_\lambda:B\to\mathcal P(K_{\rm sem}),
  \qquad b\mapsto\text{the geometric region representing }D_{q_\lambda}(E_b).
\]

For an outer configuration `q>0`, define independently

\[
  \mu_{t,q}:B\to\Sigma(q),
  \qquad b\mapsto\text{a literal scaffold contact marker}.
\]

The combined representation is the product-typed map

\[
  \kappa_{\lambda,t,q}:B\to
  \mathcal P(K_{\rm sem})\times\Sigma(q),
  \qquad
  b\mapsto(\sigma_\lambda(b),\mu_{t,q}(b)).
  \tag{6}
\]

The same token `b` keys two records; it does not identify their values.

### Theorem SC4 — simultaneous semantic and contact realization

**Statement.** Let `K_sem` be the cone above. Choose `c∈int K_sem` and, for `q>0`,

\[
 W(q)=c+(1+q)(K_{\rm sem}-c),
 \qquad \Sigma(q)=\partial W(q).
\]

For each belief choose a boundary anchor path `a_b(t)∈∂K_sem` and define

\[
 \mu_{t,q}(b)=c+(1+q)(a_b(t)-c).
 \tag{7}
\]

Then:

1. `K_sem⊂int W(q)`, so `K_sem∩Σ(q)=∅`;
2. every marker in (7) lies on `Σ(q)`;
3. every semantic region `σ_λ(b)` lies in `K_sem`;
4. the product map (6) exists simultaneously for every belief and requires no point to lie both in semantic space and on the scaffold;
5. compatibility/nonrejection, marker position, contact, and causal interaction remain independently variable data.

**Proof.** Translate `c` to the origin. Since `c` is interior to the compact convex body `K_sem`, some ball around the origin lies in the translate. Convexity then gives `K_sem⊂int(c+(1+q)(K_sem-c))` for every `q>0`, exactly as in the kernel's homothety argument. Hence its outer boundary is disjoint from `K_sem`, proving item 1.

The homothety `h_q(x)=c+(1+q)(x-c)` is an invertible affine map and maps the boundary of `K_sem` to the boundary of `W(q)`. Thus (7) belongs to `Σ(q)`, proving item 2. Item 3 holds by construction. The Cartesian product in (6) is therefore well typed even though its two coordinate values lie in disjoint geometric carriers. Items 4 and 5 follow: none of SC1–SC3 refers to `μ`, and neither (7) nor scaffold membership refers to `C`, a truth valuation, or an interaction coefficient. ∎

### Explicit rotating witness

Take `R=H=1`, `c=(0,0,1/4)`, and phases `φ_b`. The base-rim anchors

\[
 a_b(t)=(\cos(t+\phi_b),\sin(t+\phi_b),0)
\]

rotate around the cone axis. Equation (7) puts them on the homothetic outer scaffold. Their `z` coordinate is `-q/4`, so they are outside `K_sem`, while the semantic regions remain inside `K_sem`. This makes the type separation literal, not merely notational.

As a non-vacuous logical instance, take

\[
 B=\{p,n,r\},
 \quad
 \mathcal C=\{\varnothing,\{p\},\{n\},\{r\},\{p,r\},\{n,r\}\}.
\]

All three beliefs have nonempty semantic regions; `p` and `n` have disjoint exact regions and are jointly rejected; all three may nevertheless have simultaneous rotating contact markers. Set any contact gate or interaction coefficient independently to zero, inward, or outward. Contact is not truth and is not causation.

### Status warning

The two-map interpretation is an **editor-added compositional repair**. The author supplied both semantic-space and rotating-scaffold imagery, but did not explicitly state that they must be implemented by the product map (6). This theorem shows that such an interpretation resolves the type conflict without revising either image. It does not establish author ratification.

## 6. Required-work remaining as a gap score

The kernel defines, when meaningful,

\[
  C(q,t)=\int_{\Omega(q)}\rho(x,q,t)\,dV,
  \qquad \rho\ge0.
  \tag{8}
\]

There are three separate questions:

1. Is (8) finite?
2. Is it a positive, continuous quantity that vanishes only at the ideal and is oriented with geometric gap?
3. Does it represent path-independent **required work remaining**?

The displayed integral alone answers none of them.

### Theorem RW1 — sufficient conditions for a finite vanishing oriented score

**Statement.** Fix `q̄>0`. Let `Ω(q)` for `0<q≤q̄` be measurable residual sets satisfying:

- **nesting:** `q_1<q_2 ⇒ Ω(q_1)⊆Ω(q_2)`;
- **ideal exhaustion:** `1_{Ω(q)}→0` almost everywhere as `q↓0`;
- **set continuity:** `1_{Ω(q_n)}→1_{Ω(q)}` almost everywhere whenever `q_n→q>0`;
- **static integrability:** there is a fixed measurable `ρ:X→[0,∞)` with `ρ∈L^1(Ω(q̄))`;
- **positive residual mass:** `∫_{Ω(q)}ρ>0` for every `q>0`.

Define

\[
  C(q)=\int_{\Omega(q)}\rho(x)\,dV,
  \qquad C(0)=0.
\]

Then `C` is finite, positive for `q>0`, nondecreasing in `q`, continuous on `[0,q̄]`, and `C(q)→0` as `q↓0`. If additionally

\[
  \int_{\Omega(q_2)\setminus\Omega(q_1)}\rho\,dV>0
  \quad\text{whenever }0\le q_1<q_2\le\bar q,
  \tag{9}
\]

then `C` is strictly increasing and hence is an oriented gap score.

**Proof.** Since `0≤ρ1_{Ω(q)}≤ρ1_{Ω(q̄)}` and the dominating function is integrable, every `C(q)` is finite. Positive residual mass gives positivity. Nesting and `ρ≥0` give monotonicity. For `q_n→q>0`, set continuity and dominated convergence give `C(q_n)→C(q)`. Ideal exhaustion and dominated convergence give `C(q)→0` as `q↓0`. Finally,

\[
 C(q_2)-C(q_1)
 =\int_{\Omega(q_2)\setminus\Omega(q_1)}\rho\,dV,
\]

so (9) gives strict increase. ∎

For the kernel's homothetic compact cone and any `L^1` static density, set continuity holds because boundaries of the convex bodies have three-dimensional Lebesgue measure zero. Constant `ρ=1` yields the explicit finite score

\[
 C(q)=\operatorname{Vol}(K_{\rm sem})((1+q)^3-1).
\]

### Proposition RW2 — what staticity adds

Under RW1, if removing disjoint residual pieces incurs additive cost equal to their `ρ`-integral, and `ρ` is fixed independently of time, route, capability, and removal history, then `C(q)` is a path-independent one-pass remaining-cost potential. Along nested pure removal from `q_2` to `q_1`, the required cost is exactly `C(q_2)-C(q_1)`.

**Proof.** Additivity of the Lebesgue integral on disjoint sets gives

\[
 \int_{\Omega(q_2)}\rho
 =\int_{\Omega(q_1)}\rho
 +\int_{\Omega(q_2)\setminus\Omega(q_1)}\rho.
\]

Staticity makes the same density apply before and after removal, so the shell term depends only on endpoints. ∎

This proposition is constitutive. A changing capability or history-dependent resistance may be scientifically appropriate, but then remaining work needs extra state or a path functional. It is not represented by a static scalar of geometry alone.

### Exact audit of the kernel claim

- Kernel Definition M3 is correct in saying “when integrable” and warning that a static integral is an additive one-pass model.
- Kernel Definition M1 lists “required-work remaining” as a possible gap measurement. That listing is admissible only after the candidate is checked against M1: finite and positive off the ideal, continuous with zero ideal extension, and—if sign transfer is desired—strictly oriented/differentiable as required by U3.
- Pointwise finiteness of `ρ` does not establish integrability.
- Integrability for each fixed `q` does not by itself establish `C(q)→0` under a changing family `ρ(·,q,t)`.
- Staticity is a clean sufficient condition for the path-independent interpretation, not a logically necessary condition for a numerical family to happen to vanish. A carefully controlled dynamic density can also define a gap, but those controls must be stated.
- A finite vanishing score does not establish finite arrival time, actual expenditure, physical energy, thermodynamic entropy, or an empirical semantic metric.

## 7. Counterexamples and failure boundaries

### Counterexample 7.1 — coarse overlap falsely suggests conjunction

Let

\[
 B=\{p,n\},\qquad
 X=\mathcal C=\{\varnothing,\{p\},\{n\}\},
\]

and let `q:X→{*}` be constant. Then

\[
 D_q(E_p)=D_q(E_n)=\{*\},
 \qquad
 D_q(E_p\cap E_n)=\varnothing.
\]

Thus separately coarse regions overlap although `{p,n}∉C`. This proves that (5) cannot be strengthened.

### Counterexample 7.2 — pairwise checks miss a higher-order rejection

Let `B={a,b,c}` and let `C` contain every proper subset of `B`, but not `B`. Every pairwise region intersection is nonempty, while

\[
 E_a\cap E_b\cap E_c=\varnothing.
\]

SC1 handles this exactly; a pairwise-only implementation does not.

### Counterexample 7.3 — a non-point-separating hierarchy never gains full resolution

Let every level use the same constant quotient `q_λ:X→{*}`. Changing the assigned heights does nothing: distinct worlds remain merged at every level. Therefore “moving in height eventually resolves every distinction” is false without a point-separating/refining hierarchy.

### Counterexample 7.4 — geometry does not encode truth

Keep `C`, every sector, every height, and every scaffold marker fixed. Add one optional valuation with `v(p)=1`, and another with `v(p)=0`. All geometric and nonrejection data are identical. Therefore neither region occupancy nor contact determines truth.

### Counterexample 7.5 — contact does not imply semantic permission or effect

A rejected token `b` has `E_b=∅` but may still be assigned a marker `μ_{t,q}(b)∈Σ(q)`; the marker records a physical/interaction representation, not permission. Conversely, a nonrejected belief can have a nonempty semantic region and no marker or a zero interaction coefficient. The maps are independent unless an application supplies a linking law.

### Counterexample 7.6 — nonintegrable density gives infinite “remaining work”

On a unit-area shell parameterized by distance `s∈(0,q)`, take `ρ(s)=1/s`. Then

\[
 \int_0^q\frac{1}{s}\,ds=\infty.
\]

The residual geometric region is finite, but the proposed score is not finite.

### Counterexample 7.7 — integrable at each positive gap but not vanishing

Suppose `0<Vol(Ω(q))<∞` and define

\[
 \rho(x,q)=\frac{1}{\operatorname{Vol}(\Omega(q))}
 \quad(x\in\Omega(q)).
\]

For every `q>0`, the density is integrable and

\[
 C(q)=1.
\]

Thus per-configuration integrability does not give a zero ideal limit. Static domination/uniform integrability fails.

### Counterexample 7.8 — cost can change with no geometric progress

Fix `q(t)=q_0>0` and let `ρ(x,t)=e^{-t}` on `Ω(q_0)`. Then

\[
 C(t)=e^{-t}\operatorname{Vol}(\Omega(q_0))\downarrow0
\]

while the geometric gap does not move. A capability/difficulty change may be meaningful, but this `C` is not a geometry-only gap score.

### Counterexample 7.9 — zero or flat score away from the ideal

Take static `ρ=0`; then `C(q)=0` for every positive gap. More subtly, choose `ρ` supported only in an outer shell. Once that shell is removed, `C` is zero or flat while a nonempty inner residual remains. Positivity and shell condition (9) are therefore needed for strict orientation.

### Counterexample 7.10 — state integral cannot encode path-dependent work

Let a residual task have two pieces `A` and `B`. Suppose removing `A` first makes removal of `B` cost `1`, while removing `B` first makes removal of `A` cost `3`. The total cost depends on order. No scalar `∫_{Ω(q)}ρ(x)dx` with a fixed density can represent both routes, because a state function has the same endpoint difference along every path. Extra state or a path functional is required.

## 8. Strongest surviving theorem and limitations

### Proved

- Every finite/countable compatibility complex has an exact non-vacuous region representation with finite joint nonrejection iff finite region intersection is nonempty.
- The representation can be realized by nonempty world sectors in a disk and on nonapical slices of a 3D cone.
- For any declared quotient abstraction, nonemptiness and arbitrary unions survive exactly; intersections, complements, and differences survive only under stated fiber-saturation conditions.
- Joint nonrejection survives every accepted abstraction when represented by the direct image of the fine joint region, not when guessed from coarse individual overlap.
- A declared refinement hierarchy composes exactly through its quotient maps.
- Semantic regions and literal rotating scaffold markers admit a simultaneous two-map realization with disjoint values.
- Under RW1's hypotheses, the required-work integral is a finite positive continuous vanishing score; under shell positivity it is strictly oriented; under RW2's static additive assumptions it is a path-independent remaining-cost potential.

### Not proved or claimed

- that compatibility equals truth, correctness, entailment, probability, confidence, or authority;
- that compatibility worlds are complete theories or physically possible worlds;
- that the sector arrangement, cone, angular orientation, level order, or heights are canonical;
- that Euclidean height differences quantify semantic-resolution differences;
- that every lossy hierarchy eventually resolves every distinction;
- that coarse overlap certifies conjunction;
- that a semantic region and a scaffold marker are one object;
- that the two-map interpretation has been author-ratified;
- that contact causes motion or that semantic compatibility selects an interaction sign;
- that required-work density is measured physical energy, that its integral is empirically calibrated, or that it is path-independent without staticity/additivity;
- that a finite vanishing cost implies finite-time arrival or any thermodynamic result.

## 9. Executable checks

`check_semantic_composition.py` exhaustively checks the finite witness's SC1 equivalence, exact sector-set Boolean behavior, coarse-image preservation laws and strict intersection failure, refinement composition, cone slice/apex identities, the rotating outer marker witness, and finite-work/counterexample formulas. It writes `checks.json`.

These checks support the written proofs. They are not a proof-assistant certificate, an empirical validation, or a computation over every countable complex.

## 10. Source boundary

Read-only sources consulted:

- `/Users/founder/exports/obelisk-proof-2026-09-20_072235/SOURCE_CONTRACT.md`
- `/Users/founder/exports/obelisk-proof-2026-09-20_072235/workstreams/01-kernel/REPORT.md`
- `/Users/founder/exports/obelisk-proof-followup-2026-09-19/proof.md`
- `source-faithful-editing/references/proof-closure-and-lossy-abstraction.md`

No source file, prior proof, repository, profile, or other workstream was modified.
