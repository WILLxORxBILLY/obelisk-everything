# VERIFY — p08 "Held far from equilibrium" (independent check)

Agent-written, 2026-11-11, by the checker for package `p08-far-from-equilibrium`. I did not write
`RESULT.md` and I am not its owner. I wrote nothing outside this `verify/` folder. Nothing here is
adopted or theory text.

How everything below was produced. I re-ran all five package scripts. They reproduce their saved
`.out` files to the printed digits (the stochastic parts use fixed seeds). I then wrote my own
scripts, each using a different method from the package's script:

    cd /private/tmp/claude-501/-Users-will-Developer-obelisk/d4e1903d-3bf1-4bc1-9d3d-f31bea4fa4ad/scratchpad/swarm/p08-far-from-equilibrium/verify
    PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python v1_frame.py      # -> v1_frame.out
    PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python v1b_metastable.py # -> v1b_metastable.out
    PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python v2_wobble.py     # -> v2_wobble.out
    PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python v3_r4.py         # -> v3_r4.out

- `v1_frame.py` rebuilds the geometry from the stated rule. It finds rest points by Newton's
  method (`scipy.optimize.root`) where the package used gradient descent. It finds the steady
  state of the recast by integrating the ODE where the package used a linear solve. It checks
  the entropy-production formula against the exact entropy production of the *stochastic*
  particle system, computed from a truncated master equation for 2 places. It checks the
  cross-correlation claim with a Gillespie run on 3 places.
- `v1b_metastable.py` looks for rest points of the bargain when c < q1.
- `v2_wobble.py` uses exact Poisson enumeration in place of simulation, and scipy's Lyapunov
  solver in place of the closed form.
- `v3_r4.py` eliminates S and ρ algebraically and finds every fixed point of the R4 toy. It
  classifies them with an analytic Jacobian. The package integrated forward from one start.

I opened the source myself. Deacon & García-Valdecasas (2023), "A thermodynamic basis for
teleological causality", Phil. Trans. R. Soc. A 381: 20220282, doi:10.1098/rsta.2022.0282. I read
the full text and abstract (sections 1–8), retrieved from PubMed Central (PMC10277768,
PMID 37334452). The citation and the quoted sentence "each produces the supportive and limiting
boundary constraints for the other" (section 8) are exact. The Lean names the package cites
(`drift_settled`, `drift_settled_log_gradient` in `theory/proofs/lean/Obelisk/DriftDiffusion.lean`)
exist, and they say what the package says: the settled profile is ∝ exp(βΦ), i.e. exp(−V/T) with
V = −Φ, β = 1/T. I only read them.

## Outcomes per claim

| id | outcome | one line |
|---|---|---|
| T7-a (i–iii) | confirmed | Proof re-derived. Newton rest point identical (max u 0.03493, Jacobian max real eig −7.6295, no imaginary part, corr with top mode 0.960). |
| T7-a (iv) | confirmed with correction | "c < q1 ⇒ no rest state at all" is false in general. F is unbounded below, but a metastable local minimum exists when T is large enough (found at T = 5 and 10). It is true for the package's T = 0.05. |
| T7-b | confirmed with correction | σ = 2.957 (1.6938 + 1.2633) reproduced. The formula equals the exact stochastic entropy production (0.878890 = 0.878890). But the recast keeps K, Φ_A and T only. It drops the bargain's sharing term −½uᵀQu, and T plays no role in the computed case (π uniform). |
| T7-c | confirmed | Equivalences re-proved. Ratio range 0.7959–4.6372 reproduced. The control gives σ = 0. |
| T7-d | confirmed | Slope = net flow (rel. error 4.2e-5 at τ = 1e-5). Gillespie: C01 − C10 = 0.2149 sampled against 0.2151 exact. |
| S8-a | confirmed | Trivial from the summed mean equation. |
| S8-b | confirmed with correction | The math is right. But the verdict "FAILS AS STATED" is too strong: S8 says "n *units*", and for n units of expression 1/sqrt(n) is exact. For n *places* it is 1/sqrt(n·m̄). |
| S8-c | confirmed | Exact Poisson enumeration gives 0.4995/0.4999/0.4995 at n_min and 0.978 at 4·n_min. The false-alarm rate is 0.023. |
| S8-d | confirmed | Re-proved. In the toy, W' ≤ −0.05 W when P = 0. |
| S8-e | confirmed | Re-proved. The Lean match holds. The package rightly makes no "apathy" identification. |
| R4 (a) | confirmed | Closed loop with losses runs down. Lossless gives relaxation to a flat, balanced state (package Part D). |
| R4 (b) | confirmed with correction | The numbers reproduce. But C3 ("limiting") is not met in the source's sense: coupling *lowers* the outside's own gradient by 90.9 %. The window is about 0.25 ≲ P < 2.5, not 0.3 ≲ P ≤ 2. Score: 3 criteria met (C2, C4, C5), C1 half met, C3 only in its "prevents termination" half, C6 not tested. |
| T8 | confirmed with correction | The math is right (Spearman 1.0000 at every field scale > 0; max/min 2.2638 … 1.0000). Reading W8 as the marginal cost relative to a held field is [INFERENCE], not [PROVED]. |
| Labels (rule 6) | confirmed with correction | Two over-labels: T8's resolution and T7-a(iii)'s "single-bath" reading are interpretations labelled [PROVED]. The [MEMORY] tags (Schnakenberg, Kolmogorov, Maas/JKO, critical slowing down, Schrödinger) are honest. |
| Rules 7, 8 | confirmed | No banned subject words. Activation is not defined. No "activation energy". No cylinder. Cone shape untouched. Nothing legislated about casts landing on nothing. |

## Details

**T7-a.** I re-derived the proof. dF/dt = −|∇F|². Hess F = cI − Q + T diag(1/u), and this is
⪰ (c − q1)I ≻ 0 when c > q1. The boundary is repelling because T ln u → −∞. The linearisation is
symmetric. The Gibbs density makes the Fokker–Planck current J = −p∇F − θ∇p vanish. All steps are
correct.

The step that fails is (iv): "the flow runs away (no rest state at all)". Being unbounded below
does not exclude a local minimum. Reduce F to the top mode: f(u) = ½(c − q)u² + T u ln u, so
f'(u) = (c − q)u + T(ln u + 1). Its maximum value is T ln(T/(q − c)), reached at u = T/(q − c).
So a local minimum (a metastable rest) exists in this reduction exactly when T > q − c [PROVED,
here]. In the full 115-place model at c = 0.5 q1 (q1 = 5.763218), `v1b_metastable.py` finds no
rest point for T = 0.05, 1, 2 or 3. It finds a local minimum for T = 5 (max u 0.7872, smallest
Hessian eigenvalue 5.37) and for T = 10 (smallest eigenvalue 18.93).

Corrected statement: if c < q1, F is unbounded below and solutions started far enough along the
top overlap mode run away. For T small against q1 − c (as in the package's run) there is no rest
point at all. For T large enough a metastable rest point exists, which a large enough push
escapes.

**T7-b.** I rebuilt the geometry independently and confirmed n = 115. The ODE steady state gives
supply 53.8391 = loss 53.8391 and σ = 1.6938 + 1.2633 = 2.9571.

The package labels the formula as Schnakenberg [MEMORY]. I checked it a different way. For a
2-place linear system I computed the exact entropy production of the stochastic particle
process from its truncated master equation:
- s = (3, 1): 0.878890 stochastic against 0.878890 from the mean-field formula;
- s = (2, 2): 0 against 0;
- the stationary law is the product of Poissons to 4e-16, which also confirms P6.

Correction on scope. The recast keeps K, Φ_A and T. It does not keep the bargain's payoff term
−½ Σ_s Φ_A(s) I(s)², so it is linear and has no self-reinforcement. T enters only through
π ∝ exp(−V/T), and in the computed case π is uniform, so T does nothing there. The S2 second sink
and the ρ-part of B appear in the statement but not in the computation. "The same ingredients"
should read "the same geometry, field and temperature, without the sharing payoff".

**T7-c.** I re-derived each implication. The cycle affinity ln[(s_i λ_j π_j)/(s_j λ_i π_i)] is
right. The grid is connected (115 places, staircase a + b ≥ 10).

**T7-d.** The covariance formula C_ij(τ) = m_i P_ij(τ) holds for independent particles in the
product-Poisson state, and symmetry under balance follows from diag(π)G being symmetric. I got
relative error 4.2e-5 at τ = 1e-5; the package got 4.2e-4 at 1e-4, consistent with O(τ). An
independent Gillespie run on 3 places (s = 4, 1, 0.2; λ = 0.5) gave C01 − C10 = 0.2149 at τ = 0.2
against the exact 0.2151. This is a stochastic confirmation, which the package had not done on
the cone geometry.

**S8-b.** My exact region values 0.5478, 0.3086, 0.2101, 0.1237 equal the package's predictions.
The near-threshold mode variances are 1, 2, 10, 100. The plain-sum n_eff is 60, 30.90, 6.44, 0.65
against n(1 − gμ/λ) = 60, 30, 6, 0.6. Note that n_eff "for the mode" is a definition, not a
result. Note also that part 3 is a separate Gaussian model, not the Poisson world.

Corrected statement: for units of expression that are independent at rest, a region whose
expected count is N wobbles by exactly 1/sqrt(N). Over n places with mean m̄ that is
1/sqrt(n m̄). Near a loop threshold, the pattern mode's variance is multiplied by
λ/(λ − gμ).

**R4.** I checked the source criteria against the text (sections 5–8 and abstract):
- C1–C6 are a fair extraction.
- The task's "three levels" correspond in the source to: (1) terminal near-equilibrium processes
  (the second law); (2) far-from-equilibrium self-organizing processes, which are still terminal
  and self-undermining; (3) linked target-directed processes. `RESULT.md` does not name the
  levels explicitly, but its C1 and C5 cover them.

C3 does not hold as claimed. In the source, "limiting" means each process prevents the other
from reaching its own terminal state. For the self-organizing side, that terminal state is
depleting the gradient that drives it: "prevent these processes from depleting the very gradients
that drive them" (section 6). In the toy, the outside's gradient S sits at 20.0 in the dark state
and 1.824 at the lit target, so the coupling *deepens* depletion by 90.9 %.

The package compares the actual draw, 1.82, with a hypothetical 35.3. That is not a relevant
counterfactual: the outside alone cannot hold any lit state at P = 2. What the interior does is
cut the outside's loss across the surface. That is supply (C2), not a brake. Nothing in the toy
stops either process short of exhausting its own gradient. What holds is the weaker half: each
prevents the other's running down to zero (the outside alone goes dark; the interior alone
decays).

What must additionally hold for C3: a term by which the interior's structure throttles the
outside's draw on S. An example is an intake or emission that falls as S nears depletion, so that
the lit target keeps S well above zero.

Window. All fixed points:
- the coupled lit state exists and is stable from P = 0.25 (x = 0.946);
- none exists at P = 0.2;
- the outside alone first holds a stable lit state between P = 2.0 (0.744, unstable, +0.074) and
  P = 2.5 (0.99, stable, −0.288).

So mutual necessity holds for about 0.25 ≲ P < 2.5, for these parameters. Other values reproduced:
target (16.8186, 0.9872, 1.8240), ignition seed 0.0831, energy book.

**T8.** The mathematics is right: P2 and P3, and the monotone link of u with Qu (Spearman 1.0000).
"W8 = the marginal cost relative to a held field" is a reading of the owner's sentence, so it should
be [INFERENCE]. Part (iii), that the field runs down when its supply stops, rests on the R4 toy,
since Φ_A is fixed in the bargain.

## Not done

- I did not reopen Schrödinger. The package labels it [MEMORY], which is honest.
- I did not check Schnakenberg, Kolmogorov or Maas/JKO against sources. I checked the facts used
  numerically instead.
- I could not audit the package's outside queries for rule 4. Its stated sources are clean.
- R4: I checked one parameter set only, and only the plain mode with my own fixed-point solver.
  The self-catalysing results are reproduced from the package's own script only.
