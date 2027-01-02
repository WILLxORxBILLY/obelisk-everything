# S5. Waves, quantum-like models and bounded-speed influence

Agent-written, 2026-11-08. These are findings, not decisions; Billy decides. This report builds on `ontology-handoff-20261107/research-reports/M-waves-hyperbolic-memory.md` (report M) and does not repeat its work on spectra and memory. It cites M where M already settled a point.

**How each source was read.** "Full" means the full text or the relevant sections were read this session. "Abstract" means only the abstract or a search summary was read. "Memory" means the claim was not checked this session. Every DOI in the table was resolved live against OpenAlex. Tools used: OpenAlex resolve_references and search_works, alphaXiv PDF reader, PMC, the arXiv abstract pages, and Emergent Mind (10 calls). Lune returned only computer-science venues on this topic and contributed nothing.

---

## 1. Verdict

1. **Quantum-like models give no licence for a decorative wave.** Quantum cognition is a real, tested field. Its successes all come from measurement order and interference: a first judgment changes the probabilities of a later one in a way no Markov chain can. The model's wave cannot produce that effect on the present record, because Stipulation 6C.2 zeroes the phases at every slice. The wave on the outside is also not tied to any recorded quantity. Colouring it by compatibility does not enter its law of motion, so as built the colouring is decorative.
2. **"Reach of A is a light cone" has real precedents, but only if depth counts local steps.**
   - Lieb-Robinson bounds give bounded-speed influence for any local update rule on a bounded-degree graph.
   - Bounded-confidence opinion models move an opinion at most ε per step.
   - Contagion becomes a constant-speed wavefront once distance is measured as effective distance.
   - Two published constructions put a growing hierarchy into de Sitter causal structure: network cosmology (Krioukov et al. 2012) and MERA (Bény 2013).

   Logical consequence itself has no speed. The cone's slope means something only if each level of depth is one act of norm-creation or delegation.
3. **Two points of the page's physics need separating.** The page shows a packet spreading and the room growing outward.
   - That behaviour is right for the free Schrödinger equation on a hyperbolic end.
   - It is also forced by the geometry for any spreading dynamics; Brownian motion on H² escapes at speed 1/2. So the outward drift is not evidence about A.
4. **The free Schrödinger equation is the wrong default in two ways.**
   - It has no finite propagation speed, which contradicts the light-cone reading (Premise L).
   - It never settles, which sits badly with entrenchment (Claim 6.2) and with the data, where nothing beat "stays put".

   The honest default when no law is ruled is the identity. If a wave is wanted, it should be a hyperbolic (finite-speed) equation: a wave or Klein-Gordon equation, or a local discrete walk.
5. **The empirical path is a forecasting comparison, which needs far more data.** Run it on hundreds of systems or thousands of transitions, score every model against persistence, and add a designed test of whether a recorded reading disturbs later readings. Seven facts and eight validation transitions cannot separate any of these models. A sign test on 8 transitions needs at least 7 wins to reach p < 0.05.

---

## 2. What the literature supports

### 2.1 Quantum-like models: what amplitudes and phases mean, and what has held up

**What the state is.** In Busemeyer and Bruza's framework the state is a unit vector in a finite-dimensional Hilbert space whose basis is the set of possible responses or belief levels. A question is a projector, and the probability of an answer is the squared length of the projected state (Busemeyer and Bruza 2012, book; memory for the details).

**What the phases do.** Phases are not free decorations. They come from a Hamiltonian, and they show up only as interference: cross terms that make P(B) differ from the sum over A of P(A)P(B|A) when A is measured first. Example: Busemeyer, Kvam and Pleskac (2019, full).
- The state is a vector of 99 amplitudes over belief levels on an evidence scale.
- It evolves as ψ(t) = e^{−itH}ψ(0). H is tridiagonal, with a drift term on the diagonal and a "diffusion" coupling σ off it.
- Ratings are projectors onto three bands of levels.
- The quantum model and the Markov model have two parameters each, matched one for one.

The first detail that matters for the cone model: the wave lives on the variable that is measured, and the measurement operators are explicit.

**What is tested, and how big the samples are.**

| Study | Test | Sample | Result | Read |
|---|---|---|---|---|
| Wang, Solloway, Shiffrin, Busemeyer 2014, PNAS | The QQ equality: a parameter-free prediction for how question order shifts the four answer cells | 70 national surveys of 651 to 3,006 respondents each, plus 2 lab studies; the test used 66 Pew surveys | Order effects significant (p = 0.0004); QQ deviation not significant (p = 0.46) | Full |
| Kvam, Pleskac, Yu, Busemeyer 2015, PNAS | Does a choice at t₁ change the confidence distribution at t₂? Markov chains predict no change | 9 participants × 2,688 trials each | Quantum walk favoured for 7 of 9 participants (group log Bayes factor 1,713). The interference is small: about 1.2 points on a 100-point scale | Full summary |
| Busemeyer, Kvam, Pleskac 2019, Sci. Rep. | Rating followed by rating; generalization criterion (fit on two timing conditions, predict a third) | 11 participants × about 1,000 trials | Quantum beat a plain Markov model. A Markov model with drift variability matched it, and beat it at high coherence. The authors conclude that features of both are needed and point to open-system (decohering) models | Full |
| Boyer-Kassem, Duchêne, Guerci 2016, Math. Soc. Sci. | "Grand reciprocity" equations implied by non-degenerate quantum-like order models | Existing data | Non-degenerate versions mostly fail; only degenerate (higher-dimensional) versions survive | Abstract |
| Boyer-Kassem, Duchêne, Guerci 2016, Theory and Decision | Quantum-like account of the conjunction fallacy | New experiment | Results at odds with the model | Title and abstract |
| Khrennikov, Basieva, Dzhafarov, Busemeyer 2014, PLoS ONE | Order effect together with response replicability (asking the same question twice gives the same answer) | Theory | Standard projective quantum models cannot produce both effects together | Abstract |
| Ozawa and Khrennikov 2020, Entropy | Quantum instruments as a repair for the 2014 problem | Theory | A more general measurement theory is needed | Abstract |
| Dzhafarov, Zhang, Kujala 2016, Phil. Trans. A | Contextuality-by-Default analysis of behavioural and social datasets | Polls, illusions, conjoint choice and others | "None of these data provides any evidence for contextuality." The context effects are explained as direct influences | Abstract |
| Cervantes and Dzhafarov 2018, Decision | A designed experiment for true contextuality | New experiment | First positive evidence of contextuality in human choice | Title (resolved); content from memory |
| Kellen, Singmann, Batchelder 2018, Decision | Classical accounts of the QQ-type mirrored order effects | Reanalysis | Classical models can also produce the pattern | Title only |

**What has held up.**
- The QQ equality on large survey samples.
- Small but real interference of a choice on later confidence, in dense within-person data.

**What has not held up.**
- The simplest (non-degenerate, low-dimensional) models.
- The claim that behavioural data are contextual in the strong, Bell-type sense. Mostly not, with one designed exception.

The field's own trend is toward open-system models, which start coherent and decohere into Markov behaviour. Report M §3 already lists the parameter-light versions of these.

**Social and political applications.** Khrennikova (2016, J. Math. Psych., resolved; abstract not read) models competition between political parties with quantum dynamics. Khrennikov's book (2010) gives the general programme, read here from its title and memory only. I found no study of a quantum model of social or legal facts, as opposed to individual judgments, that passed an out-of-sample test against persistence. Searches covered Emergent Mind ("quantum walk model of opinion dynamics", "quantum-like model social systems Khrennikov") and Lune. That absence is a finding.

### 2.2 Bounded-speed influence outside physics

**Lieb-Robinson bounds.** For local interactions on a lattice or a bounded-degree graph, the commutator of operators at distance R after time t is bounded by C e^{−(R − vt)/ξ}. Influence therefore has a speed limit and exponentially small leakage outside the cone.
- Lieb and Robinson 1972 (resolved; content from memory).
- Nachtergaele and Sims 2010, a review that covers general graphs (resolved; memory).
- Extensions to dissipative Markovian dynamics (Poulin 2010, arXiv 1003.3675, abstract) and to particle systems on arbitrary lattices (arXiv 1010.4576, abstract).
- Long-range interactions keep a strictly linear cone only if they decay fast enough: α > 2D + 1 (arXiv 1910.14477, abstract).
- Observed experimentally in a quantum gas (Cheneau et al. 2012, Nature, abstract).

**On hyperbolic lattices.** I found no paper that states a Lieb-Robinson bound specifically for {p, q} hyperbolic lattices (two Emergent Mind queries returned none). The general-graph bounds need only bounded degree, which hyperbolic lattices have. So the bound applies, but the number of sites inside the cone grows exponentially in t (memory and inference). This is the model's count law appearing as a light cone, not a contradiction of it.

**Bounded confidence.**
- In the Hegselmann-Krause model (2002, JASSS; resolved as the RePEc record), each opinion moves to the average of the opinions within ε of it.
- In the Deffuant model (2000, ACS; resolved), it moves by μ times a gap smaller than ε.

So, from the definitions (agent check), an opinion moves at most ε per step: a discrete light cone of slope ε in opinion space. This is the closest social-science analogue of a 45° cone of reach.

**Diffusion has no light cone.** The heat equation has infinite propagation speed: any positive initial data is positive everywhere at once (textbook; memory). Finite speed needs a hyperbolic PDE, such as the telegraph or Cattaneo equation, or discrete local steps. An Emergent Mind query returned the telegraph-versus-diffusion modelling literature in other fields, for example arXiv 1410.1225 (title only).

**Contagion.** Brockmann and Helbing (2013, Science, abstract) show that global epidemic and contagion patterns reduce to "simple, homogeneous wave" fronts that travel at constant speed once distance is measured as effective distance (minus the log of the flow fraction). This is the strongest empirical precedent for a light cone of social influence. Note that the cone is not in geographic coordinates: it is in a metric built from the network.

**Network cosmology** (Krioukov et al. 2012, Sci. Rep.; full text of §II.A, §II.C and Appendix B).
- Sprinkle points into de Sitter spacetime and link every causally related pair. The result is a causal set whose degree distribution is a power law with exponent 2.
- **The mapping.** The upper half of 1+1 de Sitter spacetime, the one-sheeted hyperboloid, is sent to the hyperbolic plane H², the upper sheet of the two-sheeted hyperboloid, by t = r with angles kept. Under this map, the past light cone of a new node is asymptotically the hyperbolic disc of radius r about it. The paper gives the same in any dimension (a = 2b).
- That disc is the connection rule of the popularity-similarity growth model (Papadopoulos et al. 2012, Nature), which fits the Internet and social-trust networks.
- So growth of those networks is asymptotically the growth of de Sitter causal sets.
- **Caveats.**
  - The equivalence holds at large t, against one specific growth model.
  - The exponent is exactly 2. Higher-dimensional causal sets of finite size come out slightly below 2.
  - Links in the causal set are causal relations between nodes, not reach from one apex.

**MERA** (Bény 2013, NJP, abstract). The multiscale entanglement renormalization ansatz, a coarse-graining hierarchy over scales, is exactly a causality constraint on discrete dynamics. Its causal structure is that of de Sitter spacetime with a flat spacelike boundary. The count of parameters in a region equals its spacetime volume. Swingle (2012, PRD; resolved, content from memory) connected MERA to hyperbolic geometry.

This is the most direct precedent for "depth behaves like time". A hierarchy of levels, read as scale, is a time-like coordinate with light cones. And its natural geometry is de Sitter on the causal side, hyperbolic on the spatial side.

**Lamport (1978).** Lamport's "happened-before" order is the computer-science precedent for treating "downstream of" as a causal partial order with no metric (resolved; content from memory). It supports §12's reading of the ordinal space as the order alone.

### 2.3 Waves on hyperbolic space and on a flat core with a hyperbolic exterior

Report M §1 to §2 settled the following:
- The spectrum of −Δ on H² starts at 1/4 (McKean 1970, resolved).
- The outside of version 4's cone is the funnel end of a hyperbolic cylinder for D > 1.
- With Neumann at the cone, there is no bound state.
- Dispersion on H² is faster than on flat space (Anker and Pierfelice 2009, resolved).

Added here:
- **Resonance theory exists.** For complete spaces that are asymptotically hyperbolic, the resolvent continues meromorphically (Mazzeo and Melrose 1987, JFA; resolved, memory). This is the framework in which the late decay of a wave on the glued surface is set by resonances. One rotationally symmetric funnel with f′ > 0 does not trap, so local energy decays.
- **The wave equation is shifted on H².** The natural wave equation is ∂²u = Δu + u/4, which subtracts the bottom of the spectrum (Tataru 2001, Trans. AMS, resolved; Anker, Pierfelice and Vallarino 2012, JDE, resolved; both memory for content). It has finite propagation speed 1, as any wave equation does. Huygens' principle fails on H² (report M), so waves leave tails.
- **Heat drifts outward too** (agent check; Grigor'yan 1999 for the general theory, resolved, memory).
  - Brownian motion on H² with generator ½Δ has radial drift ½ coth r. So r(t)/t → 1/2.
  - A simulation this session gave 0.54 at T = 40, with the bias expected at finite T.
  - Exponential volume growth makes every spreading process escape outward at linear speed.

**Answer to Q3, part 1.** The page's behaviour (the packet spreads, the room grows outward) is correct physics for a free wave. It is not special to waves: it is what curvature −1 does to anything that spreads. It therefore cannot serve as evidence for the wave facet, or for anything about A.

### 2.4 Testing dynamics: designs and sample sizes

- **Persistence is a serious benchmark.** Meese and Rogoff (1983, J. Int. Econ., resolved; memory) found that a random walk ("stays put") beat structural exchange-rate models out of sample. That became the standard warning that in-sample dynamics rarely beat persistence. The cone model's ML result is an instance of the same pattern.
- **Scale errors by the naive forecast.** Hyndman and Koehler (2006, IJF, resolved; memory) recommend MASE: error scaled by the in-sample naive forecast. Below 1 means better than stays-put. This is exactly the ratio the cone model's pipeline reports, so the pipeline's metric is already the standard one.
- **Compare forecasts with a test.** Diebold and Mariano (1995, JBES, resolved; memory) test equal predictive accuracy on loss differentials. In practice it needs dozens to hundreds of out-of-sample forecasts.
- **Predict new conditions, not just new rows.** The generalization criterion (Busemeyer and Wang 2000, JMP, resolved) fits on some conditions and predicts others; the 2019 dot-motion study is an example.
- **Social prediction is hard even with large data.** The Fragile Families challenge (Salganik et al. 2020, PNAS, resolved; memory): 160 teams with rich panel data barely beat simple baselines.
- **Opinion-dynamics validation needs real data.** The field's own reviews (Flache et al. 2017, JASSS; Peralta, Kertész and Iñiguez 2022, arXiv 2201.01322, abstract) say models are rarely validated. Where they are, it uses large observational data or controlled experiments (Chacoma and Zanette 2015, PLoS ONE, resolved).
- **Panel data for constitutive facts exist.**
  - The Comparative Constitutions Project: Elkins, Ginsburg and Melton 2009 (resolved), about 200 countries since 1789, by memory.
  - V-Dem: Coppedge et al. 2011 (resolved), country-years since 1789, by memory.

  Either would turn 7 facts into thousands of transitions of constitutive-level facts.

---

## 3. Where the model is contradicted or ungrounded

1. **The phase-zeroed octant wave cannot show the one thing that justifies a wave.** Every positive result in §2.1 is an interference effect from an intermediate measurement. Theorem 6C.6 and Stipulation 6C.2 remove exactly that effect at each slice. Report M finding 3 shows that keeping the phases removes the loss.

   As stated, the octant facet is a classical chain with a unitary parameterisation. Its validation score (2.03 times stays-put, against 2.21 for the classical twin) is what that predicts: no real difference.

2. **The outside wave has no measurement operators and no Hamiltonian term from A.**
   - In every quantum-cognition model, the observable is a projector on the space the wave lives on, and A-like content enters through H (the drift μ).
   - The outside wave is a free Schrödinger field (H = −½Δ, with no potential). Compatibility c_f enters only through where the packet starts, ρ₀ = D + Δ(c), and through the colouring.
   - Nothing maps ψ to a recorded quantity (report M says the same).

   So it is not a model of anything yet. It is an animation of the free propagator on a funnel.

3. **The Schrödinger equation contradicts Premise L.**
   - The free Schrödinger equation is the non-relativistic limit. Its kernel is non-zero everywhere at once, so it has no light cone.
   - §12 makes depth time-like and the cone A's light cone. A dynamics consistent with that must be hyperbolic: the wave or Klein-Gordon equation on the inside, or a local walk with a Lieb-Robinson bound.

   The page's wave also evolves in a separate parameter s at fixed depth, not along depth. Under Premise L, depth is the time, so evolving in s duplicates time.

4. **"The outside is hyperbolic" against the Lorentzian outside.** The open mismatch in BRIEF.md: in 2+1 Minkowski space the outside of A's cone is foliated by one-sheeted hyperboloids, which are de Sitter, not hyperbolic.
   - Krioukov et al. give the published bridge. The outside de Sitter sheet and the inside hyperbolic sheet are dual, by t = r with angles kept, and past light cones outside correspond asymptotically to hyperbolic discs inside.
   - That supports a reading in which the outside is de Sitter. Its exponentially growing space (circle length cosh t) is the "room outside", and it is dual to the hyperbolic levels inside.
   - It does not support a Riemannian curvature −1 annulus outside a Euclidean disc, which is version 4's Definition 11.1. That construction has no precedent I could find. Its one virtue is that it is a well-posed surface with a funnel end (report M).

5. **The light cone needs depth to count steps.** Lieb-Robinson bounds, bounded-confidence models and contagion fronts all give a cone because each step is local and takes one tick. Entailment is not like that: everything that follows from A follows at once. "Reach of A is a light cone" is grounded only if depth is read as the number of norm-creating or delegating acts (Kelsen's chain of authorisation) and departure can grow by at most a bounded amount per act. That premise is not stated anywhere in FORMAL-MODEL.

6. **Free waves never settle; the data say facts mostly stay put.**
   - A unitary free evolution is time-reversible and conserves energy, and on the funnel it disperses to infinity.
   - Expressions would drift ever further from the cone. That is the opposite of entrenchment (Claim 6.2) and of the ML finding that nothing beat stays-put.
   - The quantum-cognition field moved to open-system models for this reason: decoherence lets the state settle into classical behaviour.

---

## 4. Precedents to cite or borrow

- **The Busemeyer-Kvam-Pleskac template.** A wave on the measured variable, projectors for the recorded categories, a Markov twin with the same parameter count, a qualitative interference test, and a generalization test. This is the design the facet should copy.
- **The QQ equality** (Wang et al. 2014). A parameter-free signature of the order of two measurements. The analogue here: code the same fact under two coding orders, for example rating x then y against y then x. The QQ equality is then a test that costs no parameters.
- **Contextuality-by-Default** (Dzhafarov et al.). The tool for deciding whether apparent context effects in the record are anything more than direct influences.
- **Open-system and collision models.** Report M §3 covers these: the way to have a wave that settles.
- **Krioukov et al. 2012 and Papadopoulos et al. 2012.** The published duality of an outside de Sitter sheet with inside hyperbolic levels, where growth of the system equals growth of a causal set. Directly relevant to §12's open mismatch.
- **Bény 2013 and Swingle 2012.** A hierarchy of scales as a time-like coordinate with de Sitter causal structure and hyperbolic spatial geometry. The closest formal cousin of "depth behaves like time".
- **Lieb-Robinson bounds.** The general theorem behind "local steps give a cone". The cone model could state a Lieb-Robinson-type lemma: if each level changes departure by at most v, then reach after k levels is at most vk.
- **Hegselmann-Krause.** The social-science model whose update has a built-in cone of slope ε.
- **Brockmann and Helbing.** Light cones appear in a learned metric, not the raw one. A warning that the cone's metric must be stated.
- **Meese-Rogoff, MASE and Diebold-Mariano.** The standard framing and test for "does anything beat persistence".

---

## 5. Corrections to the model, ranked

1. **Make "stays put" the declared default dynamics.** Present the wave as a hypothesis that must beat it, as the forecasting literature does. Report errors as MASE with Diebold-Mariano or sign tests. *(Grounded in Meese-Rogoff, Hyndman-Koehler and the cone model's own result.)*
2. **Give the outside wave a readout and an A-dependent Hamiltonian before showing it as a model.** Concretely:
   - Measurement: projectors onto departure bands, Δ(c) bins, and onto direction sectors.
   - H = −½Δ + V(ρ), with V built from compatibility, for example V increasing in departure, so that A attracts.

   Otherwise label the page's wave "illustration of the free propagator, no content", in the page itself. *(Busemeyer-type models; report M.)*
3. **Under Premise L, replace the free Schrödinger equation with a finite-speed law.** Either the wave or Klein-Gordon equation, ∂²u = Δu + u/4 − μ²u on the levels (report M form 7), or a discrete local walk on a {7,3} patch. Evolve it along depth, or justify a second time parameter. If Billy rules a non-relativistic law instead, state that it breaks the light-cone reading. *(Tataru; Anker-Pierfelice-Vallarino; Lieb-Robinson.)*
4. **Keep phases at recorded slices, or drop the octant wave.** Report M finding 3 shows how to keep them at no cost in parameters. Without phases the octant facet is a reparameterised Markov chain, and should be called one. *(Theorem 6C.6; report M.)*
5. **State the step premise for the light cone.** Depth counts acts of delegation or norm-creation, and departure changes by at most a bounded amount per act. Then the 45° slope is a Lieb-Robinson-type velocity, and that velocity is testable on legal hierarchies. *(Lieb-Robinson; Hegselmann-Krause; Kelsen as already cited.)*
6. **Resolve the outside mismatch through Krioukov's duality.** Offer Billy a reading: the outside is de Sitter, a Lorentzian space with exponentially growing space, and it is dual to hyperbolic levels inside via t = r. Under this reading the exponential room is real, and it is "the outside", and Premise L holds. The Riemannian funnel of Definition 11.1 would then be a drawing device, not the geometry. *(Krioukov et al. 2012, full text of the mapping.)*
7. **Say on the page that outward spreading is forced by the curvature.** Any spreading law (heat, wave or Brownian motion) shows the same outward drift, so it is not evidence. *(Brownian escape speed 1/2; agent check.)*

---

## 6. The minimal honest empirical path (Q4)

**What the literature uses.** Quantum-versus-Markov dynamics have been separated only with:
- about 1,000 to 2,700 trials per person, in designs that manipulate whether an intermediate measurement occurs (Kvam 2015; Busemeyer 2019);
- tens of large surveys for parameter-free order tests (Wang 2014).

Forecasting comparisons against persistence use dozens to hundreds of out-of-sample points and a formal test.

**What the cone model has.** 7 facts and 40 transitions, with 8 for validation and 8 for holdout. That cannot separate any two of the candidates.
- With n = 8, a one-sided sign test needs 7 wins for p = 0.035, or 8 for p = 0.004. Six wins gives p = 0.14 (computed this session).
- The chosen operator lost 7 of 8.

**Recommended path, smallest first.**
1. **Freeze the comparison set now.** Stays-put, a per-axis Markov chain, the phase-kept wave (report M form 1), and one open-system wave (M form 4). Matched parameter counts. Pre-register the metric: MASE against stays-put, with Diebold-Mariano on the paired losses. The current 8-row holdout is spent; treat it as such.
2. **Get transitions, not features.** Code constitutive-level facts across many systems from an existing panel, so the count reaches hundreds to thousands of transitions:
   - CCP constitutional provisions, country-years;
   - V-Dem indicators;
   - or a second and third movement coded with the same rules as the BLM record.

   Hold out whole systems, not years, so the test is generalization (Busemeyer and Wang 2000).
3. **Test persistence first.** Ask whether anything beats stays-put on MASE at the 5% level. If nothing does, stop: the record supports no dynamics, and the wave stays an illustration.
4. **Only then test a wave signature.** The design must make the wave predict something a Markov model cannot:
   - (a) An order test. Two coders, or one coder in two orders, code x then y against y then x on the same facts. Check the QQ equality.
   - (b) An intermediate-record test. For a set of facts, compare the distribution at slice 3 when slice 2 was coded against when it was not. This is the analogue of Kvam's choice and no-choice conditions; a Markov model predicts no difference.

   Either needs dozens of facts × two conditions, not 7.
5. **Test the cone premise directly.** On a legal hierarchy with known delegation steps, check whether departure from the apex grows by at most a bounded amount per step. This is a Lieb-Robinson-type bound. The test does not need a wave at all, and it bears directly on "depth behaves like time".

---

## 7. Sources

| Citation | Id | How read |
|---|---|---|
| Busemeyer, Bruza 2012, *Quantum Models of Cognition and Decision*, CUP | 10.1017/CBO9780511997716 | Resolved; memory |
| Busemeyer, Wang, Townsend 2006, Quantum dynamics of human decision-making, J. Math. Psych. 50 | 10.1016/j.jmp.2006.01.003 | Resolved; memory |
| Pothos, Busemeyer 2009, A quantum probability explanation for violations of 'rational' decision theory, Proc. R. Soc. B | 10.1098/rspb.2009.0121 | Resolved; memory |
| Pothos, Busemeyer 2013, Can quantum probability provide a new direction for cognitive modeling?, BBS | 10.1017/S0140525X12001525 | Resolved; memory |
| Busemeyer, Pothos, Franco, Trueblood 2011, Psych. Rev. | 10.1037/a0022542 | Resolved; memory |
| Wang, Solloway, Shiffrin, Busemeyer 2014, PNAS 111 | 10.1073/pnas.1407756111 | Full (PMC4084470) |
| Kvam, Pleskac, Yu, Busemeyer 2015, PNAS 112 | 10.1073/pnas.1500688112 | Full summary (PMC4553814) |
| Busemeyer, Kvam, Pleskac 2019, Sci. Rep. 9, 18025 | 10.1038/s41598-019-54383-9; arXiv 1905.05288 | Full |
| Busemeyer, Wang 2000, generalization criterion, J. Math. Psych. | 10.1006/jmps.1999.1282 | Resolved; memory |
| Boyer-Kassem, Duchêne, Guerci 2016, Math. Soc. Sci. 80 | 10.1016/j.mathsocsci.2016.01.001 | Abstract |
| Boyer-Kassem, Duchêne, Guerci 2016, Theory and Decision | 10.1007/s11238-016-9549-9 | Abstract (search summary) |
| Khrennikov, Basieva, Dzhafarov, Busemeyer 2014, PLoS ONE | 10.1371/journal.pone.0110909 | Abstract |
| Ozawa, Khrennikov 2020, Entropy 22, 37 | 10.3390/e22010037 | Abstract (truncated) |
| Dzhafarov, Zhang, Kujala 2016, Phil. Trans. A | 10.1098/rsta.2015.0099; arXiv 1504.07422 | Abstract |
| Cervantes, Dzhafarov 2018, Decision | 10.1037/dec0000095 | Resolved; memory |
| Kellen, Singmann, Batchelder 2018, Decision | 10.1037/dec0000080 | Title only |
| Yearsley, Pothos 2014, Proc. R. Soc. B (Leggett-Garg in cognition) | 10.1098/rspb.2013.3056 | Resolved; memory |
| Leggett, Garg 1985, PRL 54 | 10.1103/PhysRevLett.54.857 | Resolved; memory |
| Martínez-Martínez, Sánchez-Burillo 2016, Sci. Rep. | 10.1038/srep23812 | Resolved; memory |
| Khrennikova 2016, J. Math. Psych. 71 | 10.1016/j.jmp.2016.02.009 | Resolved; abstract not read |
| Khrennikov 2010, *Ubiquitous Quantum Structure*, Springer | 10.1007/978-3-642-05101-2 | Resolved; memory |
| Kempe 2003, Quantum random walks, Contemp. Phys. | 10.1080/00107151031000110776 | Resolved; memory |
| Lieb, Robinson 1972, CMP 28 | 10.1007/BF01645779 | Resolved; memory |
| Hastings, Koma 2006, CMP | 10.1007/s00220-006-0030-4 | Resolved; memory |
| Nachtergaele, Sims 2010, Contemp. Math. 529 | 10.1090/conm/529/10429 | Resolved; memory |
| Poulin 2010, LR bound for Markovian dynamics | arXiv 1003.3675 | Abstract |
| Information propagation for interacting particle systems | arXiv 1010.4576 | Abstract |
| Strictly linear light cones in long-range systems | arXiv 1910.14477 | Abstract |
| Cheneau et al. 2012, Nature 481 | 10.1038/nature10748; arXiv 1111.0776 | Abstract |
| Hegselmann, Krause 2002, JASSS 5(3) | OpenAlex W2113096089 (RePEc record) | Resolved; definition from memory |
| Deffuant, Neau, Amblard, Weisbuch 2000, ACS 3 | 10.1142/S0219525900000078 | Resolved; memory |
| Brockmann, Helbing 2013, Science 342 | 10.1126/science.1245200 | Abstract |
| Krioukov, Kitsak, Sinkovits, Rideout, Meyer, Boguñá 2012, Network cosmology, Sci. Rep. 2, 793 | 10.1038/srep00793; arXiv 1203.2109 | Full (§II, App. B) |
| Papadopoulos et al. 2012, Popularity versus similarity, Nature 489 | 10.1038/nature11459 | Via Krioukov; memory |
| Ahmed, Rideout 2010, PRD 81, 083528 | 10.1103/PhysRevD.81.083528 | Abstract |
| Bombelli, Lee, Meyer, Sorkin 1987, PRL 59 | 10.1103/PhysRevLett.59.521 | Resolved; memory |
| Bény 2013, Causal structure of MERA, NJP 15, 023020 | 10.1088/1367-2630/15/2/023020; arXiv 1110.4872 | Abstract |
| Swingle 2012, PRD 86, 065007 | 10.1103/PhysRevD.86.065007 | Resolved; memory |
| Lamport 1978, CACM 21 | 10.1145/359545.359563 | Resolved; memory |
| McKean 1970, J. Diff. Geom. 4 | 10.4310/jdg/1214429509 | Resolved; memory (and report M) |
| Mazzeo, Melrose 1987, JFA 75 | 10.1016/0022-1236(87)90097-8 | Resolved; memory |
| Tataru 2001, Trans. AMS 353 | 10.1090/S0002-9947-00-02750-1 | Resolved; memory |
| Anker, Pierfelice 2009, Ann. IHP C | 10.1016/j.anihpc.2009.01.009 | Resolved; memory (and report M) |
| Anker, Pierfelice, Vallarino 2012, JDE | 10.1016/j.jde.2012.01.031 | Resolved; memory |
| Grigor'yan 1999, Bull. AMS 36 | 10.1090/S0273-0979-99-00776-4 | Resolved; memory |
| Meese, Rogoff 1983, J. Int. Econ. 14 | 10.1016/0022-1996(83)90017-X | Resolved; memory |
| Hyndman, Koehler 2006, IJF 22 | 10.1016/j.ijforecast.2006.03.001 | Resolved; memory |
| Diebold, Mariano 1995, JBES 13 | 10.1080/07350015.1995.10524599 | Resolved; memory |
| Salganik et al. 2020, PNAS 117 | 10.1073/pnas.1915006117 | Resolved; memory |
| Flache et al. 2017, JASSS 20(4) | 10.18564/jasss.3521 | Resolved; memory |
| Peralta, Kertész, Iñiguez 2022, Opinion dynamics in social networks: from models to data | arXiv 2201.01322 (OpenAlex dates the book chapter 2025) | Abstract |
| Chacoma, Zanette 2015, PLoS ONE | 10.1371/journal.pone.0140406 | Resolved; memory |
| Elkins, Ginsburg, Melton 2009, *The Endurance of National Constitutions*, CUP | 10.1017/CBO9780511817595 | Resolved; memory |
| Coppedge et al. 2011, Perspectives on Politics 9 | 10.1017/S1537592711000880 | Resolved; memory |

**Not found.**
- A Lieb-Robinson bound stated specifically for hyperbolic lattices.
- Any quantum model of social or legal facts tested out of sample against persistence.
- "Pothos and Busemeyer 2022, Annual Review of Psychology", which did not resolve in OpenAlex and is not cited.

**Agent checks this session.**
- Sign-test tails for n = 8.
- Brownian escape speed on H²: r/t ≈ 0.54 at T = 40, tending to 0.5.
