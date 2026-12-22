# Turn 3

durationMs: 227292

## User 3

Continue independently from your operational-state result, using your existing canonical invariants and no other lane’s findings.

Your next question is: **When can finitely many independently admissible experiments represent everything the permitted future can reveal, and remain sufficient after interventions and observations?**

Distinguish three requirements: separating operational classes, supporting recursive prediction updates, and recovering those predictions stably from finite noisy data. Establish one substantive sufficient-condition theorem in a clearly declared model class, with an explicit example and an obstruction showing why your assumptions matter. A smaller rigorous result is preferable to a universal framework.

Keep experiments fixed before selecting the hidden distinctions. Preserve the deterministic/stochastic distinction; do not infer a stochastic quotient kernel from equality of observable laws. Treat conditioning on rare observations explicitly if you claim stability.

Retain configuration-only endpoint gap measurement, external L2, undefined readings, and nonadditivity of V. Do not assume differentiability or quantitative conditioning of n without declaring it. Keep physical state distinct from an observer’s predictive representation.

Deliver the strongest finite-realizability result you can establish, its precise added assumptions, and the single next obstacle. Do not move into simulation or broad synthesis.

## Agent · commentary

I’ll pursue a finite-state stochastic result, separating exact representation and recursive updates from recovery under measurement noise. I’ll keep the experiment family fixed and make explicit which assumptions support a finite representation.

## Reasoning

**Building finite-state theorem**

**Bounding conditional prediction error**

## Reasoning

**Deriving the reset test**

**Finalizing the test basis**

## Reasoning

**Selecting latent Markov state**

**Refining state-separation distinction**

## Reasoning

**Modeling instrument rows**

## Agent · commentary

The finite-state argument now gives more than separation: a finite basis of future-test probabilities supports exact updates and controls errors across all finite future experiments. The stability bound depends on calibration and repeatable preparation, and it worsens when conditioning on rare outcomes. Resetting configuration alone does not supply repeatable preparation of hidden trace.

## Reasoning

**Computing determinant example**

## Agent · final

**A finite representation is guaranteed when the permitted experiments generate a finite-dimensional space of response functions. In a finite-state controlled model, this space is automatically finite—and the same basis that separates observable futures also supports recursive prediction. Stability requires additional assumptions.**

The substantive result below applies to stochastic systems. Its deterministic specialization is simpler, but I do not obtain it by assuming a stochastic kernel exists on operational equivalence classes.

**The model class and added assumptions.**

Fix the admissible interventions and observation rules first. Consider a time-homogeneous controlled Markov model with \(N\) possible physical states. Each state \(x\) has configuration \(q(x)\), trace, and gap

\[
g(x)=G(q(x)).
\]

The finite-state assumption is an additional restriction on the realization, not a consequence of the Obelisk invariants.

There is a finite action menu. Each action specifies an intervention and its observation window. The observation is the configuration-only endpoint reading

\[
V=\ell_a\,n\!\left(g(x)-g(x')\right),
\]

when defined, with externally supplied, known \(\ell_a=L2\). Undefined readings receive no numerical value. Where observable, their occurrence is represented by a separate symbol \(\bot\). All actions preserve the fixed axiom \(A\); validity conditions remain those of the canonical invariants.

Because there are finitely many states and action settings, there are finitely many possible observation symbols. The experiment family contains all finite action sequences and finite adaptive policies using these observations.

Nothing here allows direct observation of trace.

For action \(a\) and observation symbol \(o\), define the nonnegative matrix

\[
M_{ao}(i,j)
=
\Pr(x'=j,\ o\mid x=i,\ a).
\]

These matrices describe the physical transition and observation together:

\[
\sum_o M_{ao}\mathbf 1=\mathbf 1.
\]

A belief \(\mu\) is an observer’s probability distribution over physical states. It is not an additional physical state variable.

---

**Finite realization theorem.**

For a finite action–observation test

\[
t=(a_1,o_1,\ldots,a_k,o_k),
\]

define its response vector

\[
v_t=M_{a_1o_1}\cdots M_{a_ko_k}\mathbf 1.
\]

Its \(i\)-th entry is the probability of that observation sequence when the specified interventions are applied from physical state \(i\). Include the empty test, with \(v_\varnothing=\mathbf1\).

Let

\[
\mathcal U=\operatorname{span}\{v_t:t\text{ is an admissible finite test}\},
\qquad r=\dim\mathcal U\le N.
\]

Then:

1. **Finite separation.** There are \(r\) tests, including the empty test, whose probabilities determine every permitted finite future observation law. They can be chosen with lengths at most \(r-1\).
2. **Recursive sufficiency.** Their probabilities admit exact updates after each intervention and observed outcome of positive probability.
3. **Conditional finite-data stability.** With known model coefficients, a quantitatively conditioned test basis, repeatable preparation, and reliably classified outcomes, these probabilities can be estimated from finitely many trials with an explicit bound on every finite future prediction. Conditioning on a history requires a lower bound on that history’s probability.

The first two conclusions require no differentiability, reversibility, or quantitative regularity of \(n\).

**Proof of finite separation and the length bound.**

Let

\[
\mathcal U_k=\operatorname{span}\{v_t:|t|\le k\}.
\]

Initially \(\dim\mathcal U_0=1\). If \(\mathcal U_{k+1}=\mathcal U_k\), then this space is invariant under every \(M_{ao}\), so no longer test can enlarge it. Otherwise its dimension increases by at least one.

It therefore reaches its final dimension \(r\) by depth \(r-1\).

Choose a basis of response vectors and assemble them as columns of an \(N\times r\) matrix \(B\), with \(\mathbf1\) first. Define the observer’s predictive representation by

\[
p=\mu B.
\]

For any test \(t\), there is a coefficient vector \(c_t\) satisfying

\[
v_t=Bc_t,
\qquad
\Pr_\mu(t)=pc_t.
\]

Thus

\[
\boxed{
\mu B=\nu B
\iff
\mu,\nu\text{ have identical laws under every permitted finite experiment}.
}
\]

Adaptive experiments are included: each terminal transcript follows a specified action–observation path, and event probabilities are sums of its path probabilities.

The \(r\) coordinates include the constant \(1\), so at most \(r-1\) probabilities vary. This is a linear representation bound, not a claim about the dimension of physical trace.

**Proof of recursive sufficiency.**

Invariance gives matrices \(C_{ao}\) such that

\[
M_{ao}B=BC_{ao}.
\]

Let \(e_1\) select the constant coordinate. After action \(a\) and observation \(o\),

\[
\boxed{
p'=\frac{pC_{ao}}{pC_{ao}e_1},
\qquad
pC_{ao}e_1=\Pr(o\mid p,a)>0.
}
\]

This follows directly from conditioning the physical belief:

\[
\mu'=\frac{\mu M_{ao}}{\mu M_{ao}\mathbf1}.
\]

The predictive update depends only on \(p\), even when different physical beliefs share that representation. No transition kernel on equivalence classes of hidden physical states has been assumed.

For deterministic physical dynamics and a known physical starting state, test probabilities are zero or one. The earlier deterministic operational quotient then carries induced transitions. Stochastic prediction instead uses the conditional update above.

These algebraic ingredients are established in [predictive-state representations](http://proceedings.neurips.cc/paper_files/paper/2001/file/1e4d36177d71bbb3558e43af9577d70e-Paper.pdf). The result here restricts their observation interface to Obelisk’s endpoint measurement and makes the separate stability requirements explicit.

---

**Separation is weaker than usable finite-data recovery.**

There are two distinctions worth preserving.

First, separating individual physical states does not necessarily separate distributions over them. For example, a single test with success probabilities \(0,\frac12,1\) distinguishes three pure states. But it cannot distinguish the middle state from an equal mixture of the other two. If repeated successes are conditionally independent given the persistent state, a two-success test distinguishes them: its probabilities are \(\frac14\) and \(\frac12\).

Second, knowing that some exact update exists does not imply that its inputs can be recovered accurately from noisy observations.

Here is a sufficient quantitative result for the model above.

Assume:

- \(B\) and the transition coefficients are known.
- Its smallest singular value satisfies \(\sigma_{\min}(B)\ge s>0\).
- For each selected test, we can perform \(m\) independent trials from the **same initial distribution \(\mu\)**.
- The observed outcome symbols are classified correctly.

The preparation assumption is substantial. Resetting configuration alone does not generally reset or independently resample trace.

For confidence \(1-\alpha\), empirical test probabilities have simultaneous error at most

\[
\varepsilon_m=
\sqrt{\frac{\log(2r/\alpha)}{2m}}.
\]

Project the estimated vector onto the feasible predictive set

\[
\mathcal P=\{\mu B:\mu\text{ is a probability distribution}\}
\]

using minimum maximum-coordinate error. The resulting feasible estimate \(\widetilde p\) obeys

\[
\|\widetilde p-p\|_2\le 2\sqrt r\,\varepsilon_m.
\]

For any event \(E\) in any finite future experiment, its response vector \(v_E\) lies in \(\mathcal U\) and has entries in \([0,1]\). Consequently,

\[
v_E=Bc_E,
\qquad
\|c_E\|_2\le \frac{\sqrt N}{s}.
\]

Therefore, simultaneously for every such event,

\[
\boxed{
\left|\Pr_{\widetilde p}(E)-\Pr_p(E)\right|
\le
\Delta_m
:=
\frac{2\sqrt{Nr}}{s}
\sqrt{\frac{\log(2r/\alpha)}{2m}}.
}
\]

This also bounds total variation between the predicted transcript laws for each finite experiment.

A useful feature is that the unconditional bound does not grow with the experiment’s horizon. It follows from bounded event probabilities and a single feasible predictive-state error, rather than multiplying approximate update matrices.

This is a calibrated-model result. It does not establish recovery of unknown transition operators from those same data.

**Rare observations change the conclusion.**

Suppose an observed history \(H\) has true probability at least \(\rho>0\), and \(\Delta_m<\rho\). The estimated history probability is then positive, and for every future event,

\[
\boxed{
\left|
\Pr_{\widetilde p}(E\mid H)
-
\Pr_p(E\mid H)
\right|
\le \frac{2\Delta_m}{\rho}.
}
\]

The bound concerns conditioning on the whole history. Lower bounds on individual observation probabilities can still permit exponentially rare long histories.

There can be no uniform conditional stability without controlling rarity.

---

**An explicit Obelisk-compatible finite sector.**

Take four physical states

\[
(q,z)\in\{0,1\}^2,
\]

where \(q\) is a configuration expression and \(z\) is trace. Put

\[
g(q)=1+q.
\]

As in the preceding investigation, this can be realized geometrically by

\[
S(q)=
\left\{
0\le h\le1,\quad
0\le r\le
\sqrt{(1-h)^2+\frac{1+q}{\pi}}
\right\},
\]

with the full angular range. Its volume is \(\pi/3+1+q\), so its gap is \(1+q\). The cells remain fixed. This specifies a finite response-relevant sector; the required interior, exterior and boundary fields may remain at fixed configurations in this example.

Fix the following action menu:

| Action | Physical transition |
|---|---|
| Reset | Set \(q'=0\); retain \(z\). |
| Write | Set \(z'=1-z\); retain \(q\). |
| Probe | Retain \(z\); draw \(q'\sim\mathrm{Bernoulli}(\theta_z)\). |

Choose

\[
\theta_0=\frac14,\qquad \theta_1=\frac34.
\]

Every action is observed through its endpoint gap change, with fixed externally supplied positive \(L2\). Hence valid observation labels correspond to contractions \(-1,0,1\).

Consider the following fixed experimental events:

\[
\begin{aligned}
b_0(q,z)&=1,\\
b_1(q,z)&=\Pr(\text{Reset contracts gap by }1)=q,\\
b_2(q,z)&=\Pr(\text{Reset, then Probe expands gap by }1)=\theta_z,\\
b_3(q,z)&=\Pr(\text{Reset contracts by }1
\text{ and subsequent Probe expands by }1)=q\theta_z.
\end{aligned}
\]

In \(b_2\), the reset outcome is ignored. These are probabilities of recorded events, not sums of \(V\)-readings.

The four functions

\[
1,\quad q,\quad \theta_z,\quad q\theta_z
\]

are linearly independent. Their response matrix has determinant magnitude

\[
(\theta_1-\theta_0)^2=\frac14.
\]

They therefore represent all future experimental laws and support exact recursive updates.

For example, writing \(p_1=\mathbb E[q]\), \(p_2=\mathbb E[\theta_z]\), and \(p_3=\mathbb E[q\theta_z]\),

\[
\Pr(z=1)=2\left(p_2-\frac14\right),
\]

\[
\Pr(q=1,z=1)=2\left(p_3-\frac14p_1\right).
\]

The other joint probabilities follow. In this example the predictive representation happens to recover the entire physical-state distribution; the theorem does not require that in general.

The Write action has zero gap change and thus zero valid \(V\), yet it changes future probe probabilities. It moves the system between operational classes at unchanged configuration.

Reset demonstrates why an observable configuration reset is not an independent preparation of trace.

---

**Three obstructions delimit the result.**

**Unbounded memory can defeat every finite test collection.**  
Let trace be an infinite binary sequence. A fixed action copies its next bit into a configuration expression \(q\), then removes that bit from trace. Measure through \(g=1+q\).

Any finite collection of finite-horizon experiments examines only a bounded prefix. Two traces agreeing on that prefix but differing later have identical selected-test predictions and distinguishable permitted futures.

Thus finite experiments need not separate operational classes under the canonical invariants alone.

**Rare conditioning can amplify a small error to certainty.**  
Consider two initial distributions that both put mass \(1-\epsilon\) on a common state and mass \(\epsilon\) on different rare states. A fixed experiment produces a rare observation exactly from those rare states; its continuation distinguishes them perfectly.

The unconditional transcript laws differ by only \(\epsilon\). Conditional on the rare observation, their future predictions differ by one. This is a finite-state obstruction to uniform conditional stability.

**Strict monotonicity supplies distinguishability, not a noise margin.**  
For exact readings, strict monotonicity makes distinct gap contractions distinct observations. No derivative of \(n\) is needed.

To justify reliable classification under bounded measurement error, an additional sufficient assumption is

\[
\gamma
=
\min_a\min_{d\ne d'}
\left|\ell_a n(d)-\ell_a n(d')\right|>2b,
\]

where \(b\) bounds the reading error and the minima range over attainable, distinct valid contractions for each action. Undefined readings remain separate.

A finite calibrated model has positive separation between its distinct exact levels, but the invariants provide no uniform lower bound. For example,

\[
n_\eta(d)=\eta\tanh(d),\qquad 0<\eta\le1,
\]

is permitted while compressing all reading separations as \(\eta\to0\). Under sufficiently large unknown bounded errors, different levels can become indistinguishable even with arbitrarily many repetitions.

Thus the finite-data theorem covers stochastic sampling error and measurement errors small enough to preserve labels. Broader sensor noise requires an explicitly specified, identifiable observation channel.

**The strongest result established is this:** in a finite-state controlled realization with a fixed finite endpoint-measurement interface, at most \(N-1\) nonconstant test probabilities suffice to represent every finite observable future and update recursively. A calibrated, well-conditioned basis makes unconditional prediction uniformly stable from repeated finite data; conditional prediction additionally requires control of observation rarity.

**The single next obstacle is learning this finite representation without an oracle:** determine conditions under which admissible preparation and experiment alone can identify a well-conditioned separating basis and its update operators, when neither the physical state labels nor the transition model are known.
