# Geometry and measurement core: fixed ideal, moving scaffolding

## Verdict

A rigorous core exists, but it is conditional on an explicitly supplied measurement.

* With a fixed ideal region and residual region between it and the scaffold, **residual-set inclusion is the measurement-independent order**: shrinkage of the residual set is growth, and enlargement is decay.
* For a sufficiently rich class of all localized nonnegative weights, every weighted gap decreases **if and only if** the later residual set is contained in the earlier one modulo null sets.
* If both newly added and newly removed residual regions have positive measure, strictly positive admissible weights can give opposite aggregate signs. The analogous statement for a smooth moving boundary says that all positive surface weights agree on the instantaneous sign exactly when the outer normal speed has one sign almost everywhere.
* A scalar weighted volume is therefore an application-specific reading of the geometry, not the geometry itself. It can hide mixed local growth/decay, relocation, topology, extrema, and nonattainment.
* The exact transport formula has an outer-boundary term and no moving inner-boundary term because the ideal is fixed.

These statements do **not** select an author-ratified metric, weight, causal update law, or empirical measurement. In the author's semantics, vertical/semantic height remains **resolution**, not correctness, probability, confidence, or authority.

---

## 1. Assumption and meaning ledger

### Author-stated semantics preserved

1. There is a fixed, unoccupied, approachable ideal/axiomatic boundary or core.
2. The worked surface is scaffolding around that ideal.
3. Shrinking intervening space is growth/progress; expanding intervening space is decay.
4. Exact arrival is not required and is to be excluded in the limiting witnesses below.
5. What is measured is application-dependent. No universal belief-to-surface causal law or metric has been selected.
6. Semantic height means resolution. Membership in the semantic space means nonrejection, not deductive consequence.

### Editor-added mathematical assumptions

Each theorem states its own assumptions. The main added primitives are a measure space, measurable residual sets, a class of weights, and—only for the differential version—regular boundaries and a normal velocity. These are candidate formal realizations, not claims that the author selected Lebesgue volume or Euclidean distance as the intended semantic metric.

### Empirical assumptions

None. In particular, no theorem below says that a belief, adoption distribution, receptivity mechanism, funding change, or rotation must move the scaffold. Such a law would be an application-specific additional premise.

---

## 2. Measurable-set framework

Let \((X,\Sigma,\nu)\) be a sigma-finite measure space. Let \(I\in\Sigma\) be the fixed ideal region and let \(B_t\in\Sigma\) be a scaffold-enclosed region with \(I\subseteq B_t\) modulo \(\nu\)-null sets. The **residual region** is

\[
\Omega_t:=B_t\setminus I.
\]

Only \(\Omega_t\) is treated as occupied residual space; including \(I\) in \(B_t\) is set-theoretic bookkeeping for an enclosure, not occupation of the ideal. For a nonnegative measurable weight \(w\), define, whenever the integral is meaningful,

\[
G_w(t):=\int_{\Omega_t}w\,d\nu.
\]

This is a proposed scalar gap reading. For \(s<t\), define

\[
\Delta_w(s,t):=G_w(t)-G_w(s).
\]

Thus \(\Delta_w<0\) is aggregate growth, \(\Delta_w>0\) is aggregate decay, and \(\Delta_w=0\) is only a zero reading for this measurement—not proof of no local movement.

### Definition G0 (set-valued growth and decay)

For \(s<t\):

* **everywhere/nonlocal growth:** \(\Omega_t\subseteq\Omega_s\) modulo null sets;
* **everywhere/nonlocal decay:** \(\Omega_s\subseteq\Omega_t\) modulo null sets;
* **mixed change:** both \(\Omega_t\setminus\Omega_s\) and \(\Omega_s\setminus\Omega_t\) have positive measure.

The words “growth” and “decay” retain the author's direction: growth removes residual gap; decay adds residual gap.

---

## 3. Universal weighted decrease exactly characterizes inclusion

### Theorem G1 (universal nonnegative-weight theorem)

Let \((X,\Sigma,\nu)\) be sigma-finite and let \(\Omega_0,\Omega_1\in\Sigma\). Let

\[
\mathcal W_0=\{w:X\to[0,\infty): w\text{ is bounded, measurable, and supported on a set of finite measure}\}.
\]

Then the following are equivalent:

1. \(\Omega_1\subseteq\Omega_0\) modulo \(\nu\)-null sets.
2. For every \(w\in\mathcal W_0\),
   \[
   \int_{\Omega_1}w\,d\nu\leq\int_{\Omega_0}w\,d\nu.
   \]

Hence a theorem of the form “universal nonnegative-weight decrease iff residual-set inclusion a.e.” **is valid**, provided “universal” includes localized indicator tests (or an equivalently measure-determining class) and both readings use the same base measure.

#### Proof

If (1) holds, then \(1_{\Omega_1}\leq1_{\Omega_0}\) almost everywhere. Multiplication by \(w\geq0\) and integration prove (2).

Conversely, suppose (1) fails. Then

\[
E:=\Omega_1\setminus\Omega_0
\]

has positive measure. Sigma-finiteness supplies a measurable \(A\subseteq E\) with \(0<\nu(A)<\infty\). Take \(w=1_A\in\mathcal W_0\). Then

\[
\int_{\Omega_1}w\,d\nu=\nu(A)>0
\quad\text{but}\quad
\int_{\Omega_0}w\,d\nu=0,
\]

contradicting (2). Therefore \(\nu(\Omega_1\setminus\Omega_0)=0\). ∎

### Why the measurement class matters

The result is false if “universal” means only a non-determining class. For example, on \([0,2]\) with Lebesgue measure, let

\[
\Omega_0=[0,1],\qquad \Omega_1=[1,2].
\]

Every constant weight gives equal readings even though neither residual set contains the other. Localized weights are what recover the set order. A single author-selected or editor-selected scalar cannot establish inclusion.

### Corollary G1a (strictly positive weights on a finite relevant region)

Assume \(Y:=\Omega_0\cup\Omega_1\) has finite measure, and let

\[
\mathcal W_+=\{w\in L^\infty(Y): w>0\text{ almost everywhere}\}.
\]

Then

\[
\int_{\Omega_1}w\,d\nu\leq\int_{\Omega_0}w\,d\nu
\quad\text{for every }w\in\mathcal W_+
\]

if and only if \(\Omega_1\subseteq\Omega_0\) a.e.

#### Proof

The forward implication under inclusion is immediate. Conversely let

\[
E_+=\Omega_1\setminus\Omega_0,\qquad E_-=\Omega_0\setminus\Omega_1.
\]

If \(a:=\nu(E_+)>0\), set \(w_n=1\) on \(E_+\) and \(w_n=1/n\) on \(Y\setminus E_+\). Each \(w_n\) is strictly positive and bounded, while

\[
\Delta_{w_n}=a-\frac{\nu(E_-)}{n}>0
\]

for all sufficiently large \(n\), contradicting universal decrease. Thus \(a=0\). ∎

The same conclusion holds for normalized positive densities because multiplying a weight by a positive constant does not change the sign.

---

## 4. Complete sign classification and opposing measurements

### Theorem G2 (sign invariance over all positive measurements)

Assume \(\nu(Y)<\infty\), with \(Y=\Omega_0\cup\Omega_1\), and use \(\mathcal W_+\) from Corollary G1a. Put

\[
a=\nu(\Omega_1\setminus\Omega_0),\qquad
b=\nu(\Omega_0\setminus\Omega_1).
\]

Then:

1. If \(a=0<b\), then \(\Delta_w<0\) for every \(w\in\mathcal W_+\): all admissible measurements report growth.
2. If \(b=0<a\), then \(\Delta_w>0\) for every \(w\in\mathcal W_+\): all report decay.
3. If \(a=b=0\), then \(\Delta_w=0\) for every \(w\in\mathcal W_+\).
4. If \(a>0\) and \(b>0\), there are \(w^{(+)} ,w^{(-)}\in\mathcal W_+\) with
   \[
   \Delta_{w^{(+)}}>0,
   \qquad
   \Delta_{w^{(-)}}<0.
   \]

Consequently, agreement of the sign across **all** positive, spatially localizable measurements occurs exactly for one-sided set change (including equality). Mixed addition/removal has no measurement-independent aggregate sign.

#### Proof

Because the common part cancels,

\[
\Delta_w=\int_{E_+}w\,d\nu-\int_{E_-}w\,d\nu.
\]

Cases 1–3 follow because a strictly positive function has positive integral over every positive-measure set.

For case 4, choose \(0<\varepsilon<\min\{a/b,b/a,1\}\) and define

\[
w^{(+)}=1_{E_+}+\varepsilon 1_{Y\setminus E_+},
\qquad
w^{(-)}=1_{E_-}+\varepsilon 1_{Y\setminus E_-}.
\]

Both are strictly positive. Directly,

\[
\Delta_{w^{(+)}}=a-\varepsilon b>0,
\qquad
\Delta_{w^{(-)}}=\varepsilon a-b<0.
\]

∎

### Restricted measurement families

For an arbitrary declared family \(\mathcal W\), the exact criterion is the dual-cone condition

\[
\Delta_w=\int_Y (1_{\Omega_1}-1_{\Omega_0})w\,d\nu\leq0
\quad\text{for every }w\in\mathcal W.
\]

No simpler inclusion conclusion follows unless \(\mathcal W\) is rich enough to separate positive-measure sets. For example, if all weights obey common bounds \(0<m\leq w\leq M<\infty\), a mixed change can retain one sign when one changed region is sufficiently larger than the other. Thus “sign invariance” must always name the admissible measurement class.

---

## 5. Smooth moving-boundary version

Let \(I\subset\mathbb R^3\) be a fixed compact region. On an open time interval \(J\), assume:

1. \(B_t\) is a bounded region containing \(I\), and its outer boundary \(\Gamma_t=\partial B_t\) is a compact oriented \(C^2\) surface varying \(C^1\) in time;
2. \(I\) is time-independent and, when its boundary is used, \(\partial I\) is at least Lipschitz;
3. \(\rho(x,t)\geq0\) is \(C^1\) on a neighborhood of the spacetime residual region;
4. \(V_n\) is the velocity of \(\Gamma_t\) dotted with the outward unit normal of \(B_t\), so \(V_n>0\) means outward scaffold motion and gap expansion.

Set \(\Omega_t=B_t\setminus I\) and

\[
G_\rho(t)=\int_{\Omega_t}\rho(x,t)\,dx.
\]

### Theorem G3 (fixed-inner-boundary transport formula)

Under the preceding assumptions,

\[
\boxed{
\frac{dG_\rho}{dt}
=
\int_{\Omega_t}\partial_t\rho\,dx
+
\int_{\Gamma_t}\rho V_n\,dA.
}
\]

There is no nonzero inner-boundary transport term. If one writes Reynolds transport over the full boundary of \(\Omega_t\), then \(\partial I\) has transport velocity zero because the ideal is fixed.

#### Proof

Apply Reynolds transport directly to \(\Omega_t\). Its boundary consists of the moving outer component \(\Gamma_t\) and the fixed inner component \(\partial I\). The boundary form of the theorem gives

\[
\frac d{dt}\int_{\Omega_t}\rho\,dx
=
\int_{\Omega_t}\partial_t\rho\,dx
+\int_{\Gamma_t}\rho V_n\,dA
+\int_{\partial I}\rho V_{I,n}\,dA.
\]

The inner-boundary transport velocity is \(V_{I,n}=0\) because \(I\) is fixed. This remains true even though the outward normal of the residual region on \(\partial I\) points into \(I\). The last integral therefore vanishes, proving the formula. ∎

### Consequences for static measurements

If \(\partial_t\rho=0\), then

\[
\dot G_\rho(t)=\int_{\Gamma_t}\rho V_n\,dA.
\]

* \(V_n\leq0\) a.e. gives \(\dot G_\rho\leq0\): local inward motion gives aggregate growth.
* \(V_n\geq0\) a.e. gives \(\dot G_\rho\geq0\): local outward motion gives aggregate decay.
* If \(V_n\) changes sign, the aggregate sign depends on \(\rho\).

If \(\rho\) itself changes, its bulk term can reverse the sign even under purely inward geometric motion. This does not reverse the geometry; it says that changing a measurement or required-energy density is distinct from moving the scaffold.

### Theorem G4 (instantaneous surface sign theorem)

Fix a time and let \(\Gamma\) have finite surface measure \(\sigma\). Let \(v=V_n\in L^1(\Gamma)\). For all bounded surface weights \(h>0\) a.e.:

* \(\int_\Gamma hv\,d\sigma\leq0\) for every such \(h\) iff \(v\leq0\) a.e.;
* \(\int_\Gamma hv\,d\sigma\geq0\) for every such \(h\) iff \(v\geq0\) a.e.;
* if \(\{v>0\}\) and \(\{v<0\}\) both have positive surface measure, positive bounded weights exist giving opposite signs.

#### Proof

The easy directions follow by integration. If, for example, \(v>0\) on a set of positive measure, then some level set \(A_n=\{v\geq1/n\}\) has positive measure. Weights equal to one on \(A_n\) and \(\varepsilon>0\) elsewhere make the positive contribution dominate for sufficiently small \(\varepsilon\), contradicting universal nonpositivity. The opposing-sign claim follows by localizing in turn on positive and negative level sets. ∎

For smooth compact \(\Gamma\) and continuous sign-changing \(v\), smooth positive weights suffice: choose smooth bump functions in open subsets where \(v>0\) or \(v<0\), add a small positive constant, and make the localized contribution dominate. Such boundary weights extend to positive smooth volumetric weights in a tubular neighborhood. Thus the result is not an artifact of allowing discontinuous weights.

---

## 6. Exact smooth mixed-motion witness in three dimensions

Let the fixed ideal be the closed ball \(I=\overline B_a(0)\), with \(0<a<R\). For sufficiently small \(|t|\), define a smooth star-shaped scaffold by

\[
\Gamma_t=\{(R+t\cos\theta)e_r(\theta,\phi):0\leq\theta\leq\pi,\ 0\leq\phi<2\pi\}.
\]

At \(t=0\), the normal is radial and

\[
V_n(\theta,\phi)=\cos\theta.
\]

The northern hemisphere moves outward (local decay) and the southern hemisphere moves inward (local growth). For \(0<\lambda<1\), define positive weights on the spherical boundary

\[
h_+(\theta)=1+\lambda\cos\theta,
\qquad
h_-(\theta)=1-\lambda\cos\theta.
\]

Using

\[
\int_{S_R}\cos\theta\,dA=0,
\qquad
\int_{S_R}\cos^2\theta\,dA=\frac{4\pi R^2}{3},
\]

we get the exact opposite signs

\[
\int_{S_R}h_+V_n\,dA=\frac{4\pi\lambda R^2}{3}>0,
\qquad
\int_{S_R}h_-V_n\,dA=-\frac{4\pi\lambda R^2}{3}<0.
\]

The unweighted aggregate derivative is zero. Thus the same smooth mixed motion is reported as decay, growth, or zero by three admissible positive measurements. This is a geometric non-identifiability result, not an empirical claim.

---

## 7. Exact finite-cone/parallel-body witness

Let the fixed ideal body be the solid right circular cone

\[
I=\operatorname{conv}\bigl(\{(x,y,0):x^2+y^2\leq R^2\}\cup\{(0,0,H)\}\bigr),
\qquad R,H>0.
\]

Its volume, lateral slant length, surface area, and cone angle are

\[
V=\frac{\pi R^2H}{3},\qquad
L=\sqrt{R^2+H^2},\qquad
S=\pi R^2+\pi RL,\qquad
\alpha=\arctan(H/R).
\]

For \(r>0\), let the scaffold-enclosed body be the outer parallel body

\[
B_r=I\oplus \overline B_r(0),
\qquad
\Omega_r=B_r\setminus I.
\]

Every point of \(\partial B_r\) has distance \(r\) from \(I\), and \(d_H(B_r,I)=r\). Thus \(r\) is an exact Euclidean witness of a positive gap, while the weighted residual volume is a separate reading.

For a convex body in \(\mathbb R^3\), Steiner's formula gives

\[
|B_r|=|I|+Sr+Mr^2+\frac{4\pi}{3}r^3.
\]

For this cone the mean-curvature coefficient is exactly

\[
M=\pi H+\pi R(\pi-\alpha).
\]

One direct derivation uses the support function. With the apex at height \(H\),

\[
h_I(u)=\max\{H u_z,\ R\sqrt{u_x^2+u_y^2}\}.
\]

The switch occurs at polar angle \(\alpha\). Hence

\[
\begin{aligned}
M
&=\int_{S^2}h_I(u)\,d\sigma(u)\\
&=2\pi\left[
\int_0^\alpha H\cos\theta\sin\theta\,d\theta
+\int_\alpha^\pi R\sin^2\theta\,d\theta
\right]\\
&=\pi H+\pi R(\pi-\alpha).
\end{aligned}
\]

(The integral is translation-invariant because the integral of a linear function over the sphere is zero.) Therefore the exact residual volume is

\[
\boxed{
|\Omega_r|=Sr+Mr^2+\frac{4\pi}{3}r^3.
}
\]

For a constant positive weight \(\rho\),

\[
G_\rho(r)=\rho\left(Sr+Mr^2+\frac{4\pi}{3}r^3\right),
\qquad
\frac{dG_\rho}{dr}=\rho(S+2Mr+4\pi r^2)>0.
\]

### Growth without attainment

Choose

\[
r(t)=r_0e^{-kt},\qquad r_0,k>0.
\]

Then \(r(t)>0\) for every finite \(t\), so the scaffold never reaches the ideal, but

\[
\dot G_\rho(t)
=\rho(S+2Mr+4\pi r^2)(-kr)<0.
\]

The exact gap and every static positive set measurement decrease: this is growth with nonattainment.

### Decay

Choose \(r(t)=r_0e^{kt}\). Then \(\dot G_\rho(t)>0\): the residual region expands and the model reports decay. More generally, \(r_1<r_0\) gives \(\Omega_{r_1}\subsetneq\Omega_{r_0}\), while \(r_1>r_0\) reverses the inclusion, so Theorems G1–G2 apply to **every** admissible positive weight, not merely constant volume density.

### Boundary regularity of the cone witness

The cone has an apex and a circular rim, so it is not a globally \(C^2\) ideal body. Its parallel bodies are convex with enough regularity for the Steiner identity and weak/Lipschitz transport, but this witness should not be smuggled into the classical \(C^2\) theorem without qualification. A globally smooth exact parallel-body witness is the ball:

\[
I=\overline B_a(0),\quad B_r=\overline B_{a+r}(0),\quad
|\Omega_r|=\frac{4\pi}{3}[(a+r)^3-a^3],
\]

and

\[
\frac d{dt}|\Omega_{r(t)}|=4\pi(a+r)^2\dot r,
\]

which exactly equals \(\int_{\partial B_{a+r}}V_n\,dA\).

---

## 8. Local versus aggregate growth

There are at least three distinct orders:

1. **Pointwise/local boundary order:** the sign of \(-V_n(x,t)\). Inward motion is local growth; outward motion is local decay.
2. **Set order:** inclusion of \(\Omega_t\) at two times. This is independent of a scalar weight.
3. **Aggregate scalar order:** the sign of \(\Delta_w\) or \(\dot G_w\) for a specified measurement.

Pointwise one-signed motion implies the corresponding aggregate sign for every positive static weight. The converse from one scalar is false. The smooth sphere witness has inward and outward motion simultaneously while its unweighted aggregate is zero. It also shows that a zero scalar derivative need not mean stasis.

Likewise, aggregate decrease does not imply residual inclusion: a large removed region can outweigh a smaller added region for one selected weight. G1 requires all localized nonnegative weights precisely to rule this out.

---

## 9. Topology change and boundary regularity

* Theorems G1–G2 need only measurable sets. Components may split, merge, appear, or disappear; boundaries may be rough; the result remains valid.
* The classical formula G3 assumes a regular moving surface on the time interval in question. At a pinch-off, merger, nucleation event, or other topology change, a single classical material parametrization and normal velocity may fail.
* One can then retain the measurable-set comparison, or introduce an explicitly chosen weak framework (finite-perimeter sets, distributional indicator evolution, varifolds, or level-set/viscosity evolution). Those frameworks require additional hypotheses and may carry multiplicity or singular terms. They are not consequences of the visual metaphor alone.
* A topology change can be invisible to total weighted volume. Equal-volume residuals can have different component counts, connectivity, holes, or boundary area.

Thus smooth transport is a local-in-time differential tool; measurable inclusion is the more robust order statement.

---

## 10. Nonattainment and singular required-energy density

Nonattainment is separate from both the sign of change and the value of an aggregate. In the cone witness, \(r(t)>0\) at every finite time while \(r(t)\downarrow0\). If a static density \(w\) is integrable on one enclosing residual shell, continuity from above gives

\[
\Omega_{r(t)}\downarrow\varnothing
\quad\Longrightarrow\quad
G_w(t)\downarrow0.
\]

But a density can diverge toward the ideal. Near a smooth ideal surface, a candidate density

\[
w(x)=d(x,I)^{-p}
\]

has leading shell integral proportional to \(\int_0^r s^{-p}ds\). Thus:

* for \(0<p<1\), marginal density diverges but the total last-shell cost is finite and tends to zero like \(r^{1-p}/(1-p)\);
* for \(p\geq1\), the improper shell integral diverges for every \(r>0\).

Therefore “infinite marginal density” alone implies neither infinite total required work nor infinite arrival time. Kinetics and integrability must be separately stated. No exponent is selected here on the author's behalf.

---

## 11. What one scalar necessarily loses

The map \(\Omega\mapsto G_w(\Omega)\) is generally many-to-one. One number cannot, without strong restrictions, recover:

* where residual space was removed or added;
* simultaneous inward and outward boundary motion;
* component count, holes, or connectivity;
* maximum, minimum, or directional separation from the ideal;
* boundary roughness or surface area;
* the semantic-resolution distribution along height;
* whether the ideal is attained, unless the measurement is known to be faithful and zero is actually observed under its assumptions.

Even the whole family of all localized weights recovers only the residual set modulo the base measure; it does not recover null-set geometry or a unique metric. Euclidean cone radius, Hausdorff distance, weighted volume, required-energy integral, and a distribution over semantic resolution are different observables. The proofs establish relations conditional on each observable; they do not ratify one.

---

## 12. Scope of what is proved, refuted, and open

### Proved

1. Universal localized nonnegative-weight decrease is equivalent to residual-set inclusion a.e.
2. Across all strictly positive localizable weights, a nonzero sign is invariant exactly for one-sided residual change; mixed change admits opposing signs.
3. The fixed-inner-boundary transport formula and its sign consequences.
4. The analogous universal sign theorem for normal velocity.
5. Exact smooth and exact finite-cone/parallel-body witnesses, including nonattainment and both growth/decay directions.

### Refuted as unconditional statements

1. “A decrease in one scalar gap implies residual-set inclusion.”
2. “Mixed local motion has a measurement-independent aggregate sign.”
3. “Zero aggregate derivative means the scaffold did not move.”
4. “Divergent marginal required-energy density by itself implies infinite total work or infinite arrival time.”
5. “Volume alone preserves topology, localization, or semantic-height distribution.”

### Open/application-specific

1. Which ambient geometry, metric, base measure, and admissible weight family best instantiate the author's semantic space.
2. How discrete beliefs or their rotations cause, sustain, or fail to cause scaffold motion.
3. How semantic resolution is operationally measured while preserving its distinction from correctness, confidence, probability, and authority.
4. Any empirical calibration of required-energy density or causal dynamics.

The mathematical core is therefore proved as a parameterized framework, not as a complete empirical proof of the wider model.
