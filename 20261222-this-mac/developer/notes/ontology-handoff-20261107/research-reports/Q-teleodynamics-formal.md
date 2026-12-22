# Q. Formalising teleodynamics: making "A is the balance the loop keeps" a property of the dynamics

Agent-written, 2026-11-08. Billy, verbatim: "what about homeodynamics and teleodynamics?" then "Do an emergent mind and deep research pass on these".

Advisory; nothing in `../../cone-model/` was edited. "Verified live" means the DOI or arXiv id was resolved this session (OpenAlex, Emergent Mind); content is from memory unless marked "abstract read live". Emergent Mind: 6 calls.

## Findings first

1. **Every formal criterion of self-maintenance is closure.** Each is a set of constraints, each one produced by processes the others constrain. None is a stability theorem by itself; each needs a dynamics added.
2. **Exact return needs an integrator.** Sontag's internal-model result: a system that returns exactly to its setpoint after any step disturbance must contain an integral of the error. "Returns when disturbed" therefore forces a slow variable that integrates (activation minus reference). The model has none; θ is a constant.
3. **Self-maintenance and ratchet are different properties.**
   - One self-maintained state predicts the floor *returns to the same level* after a wave. That is homeostasis, teleodynamic in Deacon's sense, but no ratchet.
   - A floor that settles higher needs a ladder of self-maintained states: many bistable units that each flip once and then sustain themselves.
   - Benna and Fusi's chain gives a third curve: power-law return.
4. **There is a stability price.** Homeostasis stable for one unit can make a recurrent network oscillate. The stronger the recurrence, the slower the homeostasis must be, and extra stages make it worse (Harnack et al. 2015, abstract read live). The model's loop drive is strong (w_f = 9), so its threshold integrator must be slow and single-stage.
5. **No published simulation of Deacon's autogen was found** in OpenAlex keyword and semantic search, Lune, or Emergent Mind. This is not a claim that none exists.
6. **A coupled law is written at the end:** net +8 parameters, A a stable self-maintained rest under three conditions, and a signature (a dip, then a higher floor that holds) testable once a gate decides which weeks may be used.

## 1. Deacon

*Incomplete Nature* (2012), chs. 8 to 10 (from memory): homeo-, morpho- and teleodynamics, as in `../IDEA-deacon-dynamics.md`.

**Papers (all verified live):**
- Deacon 2006, *Biological Theory*, doi 10.1162/biot.2006.1.2.136, the autogen: autocatalysis makes a self-assembling shell that keeps the catalysts together and is rebuilt by them when it breaks. The criterion is verbal: each process supplies the constraint that stops the other dissipating.
- Deacon and Sherman 2008, the autocell, doi 10.1007/978-1-4020-6706-8_5.
- Deacon 2014, constraint to regulation, doi 10.2741/4259.
- Deacon 2021, "How molecules became signs", *Biosemiotics*, doi 10.1007/s12304-021-09453-9 (abstract read live). The autogen is the simplest interpreter.
- Kauffman 2021, autogen as a Kantian whole, doi 10.1007/s12304-021-09466-4.

**Nearest computational relatives (verified live):** Hordijk et al. 2018, doi 10.3390/life8030033; Beer 2004, doi 10.1162/1064546041255539.

## 2. Criteria for "the system maintains its own constraints"

DOIs verified live; criteria from memory.

| Framework | Criterion |
|---|---|
| Rosen's (M,R) systems: Letelier et al. 2006, doi 10.1016/j.jtbi.2005.07.007; Cárdenas et al. 2010, doi 10.1016/j.jtbi.2009.11.010 | Closure to efficient causation: every map is made inside the system. f: A → B, Φ: B → H(A,B), β: H(A,B) → H(B, H(A,B)), with β(f) = Φ and the fixed-point condition Φ(f(a)) = f. |
| Autopoiesis: Varela, Maturana and Uribe 1974, doi 10.1016/0303-2647(74)90031-8; McMullin 2004, doi 10.1162/1064546041255548 | The boundary is made by the components, and the components by reactions inside it. |
| Closure of constraints: Montévil and Mossio 2015, doi 10.1016/j.jtbi.2015.02.029; Mossio, Montévil and Longo 2016, doi 10.1016/j.pbiomolbio.2016.07.005 | A constraint acts on a process at timescale τ and is conserved at τ. A set C is closed when each member depends on, and helps maintain, at least one other member of C. |
| Kauffman; RAF sets: Hordijk and Steel 2004, doi 10.1016/j.jtbi.2003.11.020; 2017, doi 10.1016/j.biosystems.2016.12.002 | The reactions R are catalysed from the closure of the food set F under R, and every reactant is buildable from F. Polynomial-time to detect. |
| Free energy principle: Friston 2013, doi 10.1098/rsif.2013.0475; Ramstead, Badcock and Friston 2017, doi 10.1016/j.plrev.2017.09.001; Kirchhoff et al. 2018, doi 10.1098/rsif.2017.0792 | A steady density p*, flow f = (Q − Γ)∇ln p*, and a Markov blanket (internal states independent of external states given the blanket). Critics: Biehl, Pollock and Kanai 2021, doi 10.3390/e23030293; Aguilera et al. 2021, doi 10.1016/j.plrev.2021.11.001. It does not separate a rock from a cell. |

The model's W = S + K is already the Friston split; by the table, that split alone is not self-maintenance.

## 3. Normativity and standing

Sources (DOIs verified live):
- Mossio, Saborido and Moreno 2009, *BJPS*, doi 10.1093/bjps/axp036: a trait has a function when it contributes to the organisation that maintains it. Dysfunction is possible because that organisation is the norm.
- Christensen and Bickhard 2002, doi 10.5840/monist20028516, and Bickhard 2009, doi 10.1007/s11229-008-9375-x: function is a contribution to far-from-equilibrium self-maintenance.

**Bearing on standing.** Here a standard, now declared outside the cone, has content only as the system's own maintenance condition. In the law below, that condition is the edge of the self-maintained state's basin: the activation below which constitutive units stop regenerating. One candidate: read cell J's expression off its constitutive state, for example the mirror of its reference lean, tightening as c_J rises. Failing a standard then becomes something the dynamics can do.

## 4. Thresholds set by the network's own slow state

**Mechanisms (verified live):**
- Turrigiano et al. 1998, doi 10.1038/36103: synaptic scaling.
- Abraham and Bear 1996, doi 10.1016/s0166-2236(96)80018-x: metaplasticity.
- Triesch 2005, doi 10.1007/11550822_11: intrinsic plasticity.
- Abbott and LeMasson 1993, doi 10.1162/neco.1993.5.6.823, and O'Leary et al. 2014, doi 10.1016/j.neuron.2014.04.002: integral control by a slow sensor.
- Fusi, Drew and Abbott 2005, doi 10.1016/j.neuron.2005.02.001, cascades; Benna and Fusi 2016, doi 10.1038/nn.4401 (arXiv 1507.07580): the chain C_k du_k/dt = g_(k−1)(u_(k−1) − u_k) + g_k(u_(k+1) − u_k), with decay about t^(−1/2).
- Exact adaptation needs integral feedback: Sontag 2003, doi 10.1016/s0167-6911(03)00136-1; Yi et al. 2000, doi 10.1073/pnas.97.9.4649; Briat, Gupta and Khammash 2016, doi 10.1016/j.cels.2016.01.004.

**Stability:**
- Harnack et al. 2015, doi 10.1371/journal.pcbi.1004357 (abstract read live).
- Cannon and Miller 2017, doi 10.1186/s13408-017-0043-7 (abstract read live): two slow feedbacks can hold both the mean and the variance stably, under derived conditions.
- From memory: the BCM threshold must slide faster than weights grow; Tikhonov's theorem (contraction version: Del Vecchio and Slotine 2013) gives fast-slow stability when the fast layer contracts at each frozen slow value and the reduced slow law is stable.

## 5. Institutional analogues

DOIs verified live:
- **Ostrom's robustness.** Anderies, Janssen and Ostrom 2004, doi 10.5751/es-00610-090118. Ostrom's constitutional rules set other rules' thresholds: the constitutive layer.
- **Pierson's lock-in.** Pierson 2000, doi 10.2307/2586011: increasing returns, with the Pólya urn as the formal model.
- **Ratchets.** Weitzman 1980, doi 10.2307/3003414: the ratchet principle. Tennie, Call and Tomasello 2009, doi 10.1098/rstb.2009.0052: the cultural ratchet.
- Hiedanpää et al. 2015, doi 10.1016/j.jnc.2015.04.001, applies teleodynamics to institutions.

From memory:
- Peacock and Wiseman 1961: the displacement effect. Crisis spending does not return: the floor signature.
- Ashby 1952 ultrastability, with Di Paolo 2000, doi 10.7551/mitpress/3120.003.0047 (verified live).

## The coupled law the model could adopt

**Equations.** For each cell J ∈ {E, S, I, O, C}, the fast law is kept, with θ_J now a state.
- Activation: τ_J da_J/dt = −a_J + σ(Σ_K W_JK a_K + u_J − g v_J − θ_J)
- Recovery: τ_v dv_J/dt = a_J − v_J
- Threshold, an integrator over months: τ_θ dθ_J/dt = a_J − r_J
- Reference, set by the constitutive layer: r_J = r_0 + ρ c_J
- Constitutive layer, over years: c_J = (1/M) Σ_m b_Jm, with each unit b_Jm in [0, 1] (a constraint resting on the cell: a statute, a holiday, a presupposed fact) obeying
  τ_c db_Jm/dt = η a_J (β_0 + b_Jm^n / (K_m^n + b_Jm^n)) (1 − b_Jm) − ε b_Jm.

Units are bistable for n ≥ 2 and ε/(η r) in a window; spread K_m means bigger waves flip more. Deacon's reciprocity is the loop: activation builds c, and c sets r and θ, the boundary conditions that keep activation in its regime.

**Parameters.**

| | Count | Which |
|---|---|---|
| Kept (declared) | 12 | w_f, w_s, w_c, w_i, g, τ_v, five τ_J |
| New (shared) | 9 | τ_θ, r_0, ρ, τ_c, η, ε, β_0, n, the K_m spread (mean, width) |

- Net +8, since θ is now a state; ×5 if each cell gets its own.
- Fit ρ, ε/η and the mean of K_m; declare the rest.

**Stability condition.** With τ_J ≪ τ_v, τ_θ ≪ τ_c, the integrator forces quiet mean activity to r_J. Each unit then reduces to db/ds = F(b; r) = η r(β_0 + bⁿ/(Kⁿ + bⁿ))(1 − b) − εb. V(b) = −∫F db gives dV/ds = −F² ≤ 0, so every unit settles at a zero of F.

The rest (a*, v*, θ*, c*) is locally asymptotically stable, and is A, when:
1. the fast Jacobian at quiet rest is Hurwitz, roughly σ′(h*)‖W‖ < 1: the threshold keeps rest in the low-gain tail;
2. τ_θ is above a critical value that rises with recurrence (Harnack), with one integrator stage;
3. the reduced feedback c* = Φ(r_0 + ρc*) contracts, ρΦ′(r*) < 1, including in the half-turn-odd mode (δc_E = −δc_I, δc_S = −δc_O). That keeps the rest at the compass centre, by the argument of PROOF-HORIZONTAL-PLANE Theorem 3. The directed part K may break it, so check numerically.

Failure is formal: activation held below the regeneration level drops units to their low zero, and c dissolves.

**Predicted signature.** After each wave, the quiet-week floor:
1. dips below the old floor for about τ_θ, because the raised threshold lags;
2. then settles at r_0 + ρ(c + Δc), with Δc increasing in ∫(a − r)₊ dt over the wave;
3. then holds until the next wave.

The rival curves:

| Reading | After the wave |
|---|---|
| Morphodynamic | exponential return to the old floor |
| One self-maintained state | return to the same floor |
| Benna and Fusi chain | power-law return, about t^(−1/2) |

**Test on about 470 weekly observations.** `dynamics-test/ml_pipeline/weekly.csv` has 469 weeks.
- **Floor:** the 26-week rolling 20th percentile of output and of counter.
- **Waves:** from the declared event list.
- **Fit to each post-wave floor path:** step-and-hold (1 parameter), exponential return (2) and power-law return (2), compared by held-out likelihood.
- **Yes:** step-and-hold wins with Δ > 0 and the dip present. **No:** a return model wins.

**Testable: yes, in principle; not yet decisively here.**
- The training weeks (2017 to 2019) contain no qualifying wave.
- The 2020 wave sits in validation and is confounded by the 2021 CCC coverage change; check within a phase or on Trends.
- 2022 to 2025 is the untouched holdout. Gate C was not approved, and Billy ordered "Yes, redesign" (an event study across 2012 to 2025).

Running it is a scoring step needing his gate; a decisive verdict needs about three waves under stable coverage.
