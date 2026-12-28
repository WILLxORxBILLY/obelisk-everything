# VERIFY-N: second reading of ACT-N's key sources

Second reader, agent-written, 2026-11-11. Repository untouched. No sub-agents, no downloads to disk
other than tool-cached text, nothing spent. Outside queries contained only paper titles, author
names of the cited papers and generic terms.

Read depth per source:
- Daniels, Krakauer & Flack, arXiv 1601.03449 v1 (2016; published as Nat Commun 2017 "Control of
  finite critical behaviour in a small-scale social system"). [FULL: arXiv v1 main text and SI
  sections I-VII; the published Nat Commun version not opened, so wording or numbers there may differ.]
- Ashery, Aiello & Baronchelli, arXiv 2410.08948 (the version with the Zenodo data DOI, i.e. the
  accepted text). [FULL main text and Materials and Methods; Fig. 3 panel values read; supplementary
  tables only grepped.]
- Powers 1978, Psychol Rev 85:417-435, IAPCT-hosted PDF. [PART: pp.417, 422-423, 425-426, 429-433,
  returned by a page-ranked reader; that covers the quasi-static analysis, Experiments 1-6 and the TCV.]
- Parker et al. 2020, Neurosci Biobehav Rev 112:616. [PAGE: Manchester repository record, 2026-11-11;
  the accepted manuscript returned HTTP 403. Abstract-level only.]
- McClelland 2004 (Int J Hum-Comput Stud 60:65-99). [COULD NOT OPEN: closed access, no open copy
  found.] Secondary: M. M. Taylor, "Powers of Perceptual Control", vol. 3 (IAPCT PDF), Chapter III.1
  and III.2. [PART: pp.13-14, 18-19, 25-26, 28, 36-37, 57, 210 note 42.]
- Pica et al. 2017, arXiv 1712.02449. [FULL main text; Supplementary Info not opened.]
- Bromberg-Martin, Matsumoto & Hikosaka 2010, Neuron, PMC3032992, doi 10.1016/j.neuron.2010.11.022.
  [PART: full text retrieved from PubMed Central; read by keyword passages, not end to end.]
- Durant et al. 2017, Biophys J, PMC5443973, doi 10.1016/j.bpj.2017.04.011. [FULL text from PubMed
  Central; figures and supplement not seen.]
- Attanasi et al., arXiv 1303.7097 ("Superfluid transport of information in turning flocks of
  starlings"; published Nat Phys 2014 as "Information transfer and behavioural inertia in starling
  flocks"). [PART: full text retrieved, read by keyword passages covering results, theory, Table I,
  Methods, Appendix E.] Rosenthal et al. 2015 not opened.

## Claim by claim

### 1. Daniels, Krakauer & Flack: susceptibility = Fisher information. CONFIRMED, with three corrections.

- Equality, not a bound. Main text p.4: the susceptibility "can also be interpreted as a Fisher
  information"; SI VII: for a Boltzmann model, I(mu) = d<x_mu>/d mu, "the generalized
  susceptibility". The definitions: Fisher information I(mu) = integral (d log p(x)/d mu)^2 p(x) dx
  (SI eq. 37); equivalently Var(dL/dmu) (eq. 42). The equilibrium model is the pairwise maximum-entropy
  (spin-glass) fit L(x) = -sum x_i J_ij x_j, plus a uniform field term -h_ext sum x_i read as raising
  every individual's "agitation". Sensitivity chi = (1/n) d<s>/dh_ext (eq. 2), s = fight size.
  The equality holds inside the fitted equilibrium model, because the field enters L linearly; it is
  a model quantity, not something read off the raw records. A second, dynamic measure (branching
  process) chi_dyn = (1/(n(n-1))) d<s>/dp, perturbing all redirection probabilities, has no Fisher
  identity claimed.
- Correction to ACT-N Finding 2: Daniels' Fisher information is of the **whole group's fight
  distribution** with respect to a **uniform field**, i.e. how visible a push on individuals is at
  the group level. SI VII: I "measures the degree of control individuals have on group behavior".
  It is not a per-actor response to a disturbance of a reference variable. ACT-N's per-actor
  formula I_i is the reader's own construction, not in the paper.
- Data: pigtailed macaques (Macaca nemestrina), captive group at Yerkes, data collected 1998 by
  one observer; n = 48 socially mature individuals (84 in the group); about 150 hours over twenty
  weeks, June to October 1998; N = 994 fights with two or more mature individuals; only fight
  composition (and order of joining for the dynamic model) is used. Fight sizes 2 to 31.
- Distance from criticality (DFC): defined operationally as **the number of individuals that must
  be forced (simulated) to join every fight to reach the peak in sensitivity**. Found: 3 to 5
  ("The system begins to saturate in sensitivity after 3-5 individuals are simultaneously forced").
  At the fitted parameters the model sits near the susceptibility peak, and chi is "about twice"
  that of a non-interacting system with the same frequencies (SI II B).
- Sensitivity concentrated: yes. "forcing participation of individuals with the top two to three
  sensitivity scores is sufficient to move the system close to a critical point" (main text p.6).
  SI VI B: the high-sensitivity individuals are among the weakest, lowest 10 percent of the power
  distribution. Policing by powerful third parties damps them.

### 2. Ashery, Aiello & Baronchelli. Protocol CONFIRMED; critical-mass range CORRECTED; code FOUND.

- Protocol: pairwise naming (coordination) game; random pairs; payoff +100 match, -50 mismatch;
  memory of the last H interactions (own choice, partner's choice, outcome, cumulative score);
  memory starts empty. Defaults "W = 10 ... H = 5 for populations of N = 24 agents"; robustness
  checked up to N = 200 and W = 26 (Fig. S2). Models: Llama-2-70b-Chat (4-bit, run locally),
  Llama-3-70B-Instruct, Llama-3.1-70B-Instruct, Claude-3.5-Sonnet. Note for ACT-N's T2: Claude is
  not open-weight, so "open-weight 70B models" fits only the three Llama models.
- Conventions emerge: confirmed; consensus by population round 15 for all but Llama-2.
- Collective bias: confirmed; with W = 2 agents are individually unbiased in round 1 yet the
  population converges preferentially on a "strong" name. Mechanism: agents keep a successful name
  (99.4%) and switch after failure (97.3%); asymmetric responses to relabelled memory states appear
  by the third interaction (e.g. 0.848 vs 0.451).
- Critical mass: **CORRECTED. The range is 0% to 67%, not 2% to 46%.** Text: committed groups "as
  small as 2% (Llama-3-70B-Instruct) or as large as 67% (Llama-2-70b-Chat)". Fig. 3 values per
  model (weak-name majority / strong-name majority where both given): Llama-3-70B 0.02 / 0.12;
  Llama-3.1-70B 0.0 / 0.42 (the weak convention flips spontaneously with no committed agents);
  Claude-3.5-Sonnet 0.21; Llama-2-70b 0.46 / 0.67. The 46% ACT-N quoted is one of Llama-2's two
  values. Also: the committed-minority runs use **W = 2**, not W = 10, and Llama-3-70B used N = 48,
  H = 3. A "flip" is 95% success over the last 3N interactions; threshold = minimum share that flips
  within 30 population rounds.
- Code and data: public. "available in the following GitHub repository:
  https://github.com/Ariel-Flint-Ashery/AI-norms", Zenodo doi 10.5281/zenodo.14937173. (Repository
  not opened; contents and licence not checked.)

### 3. Test for the controlled variable (TCV). Procedure CONFIRMED from Powers 1978; closed-loop point CONFIRMED with numbers; empirical-record framing CORRECTED.

- Procedure (Powers 1978, pp.432-433): treat output and disturbances as random variables; compute
  the expected variance V_exp of the hypothesised controlled quantity by adding in quadrature the
  contributions of observed output and observed disturbance (computed from the physical links);
  compare with observed variance V_obs; compute a stability factor S. Then: "Any version of the
  test ... must be followed by verifying that an apparent controlled quantity must be sensed"
  (covering the cursor with a card makes control vanish; covering others has no effect).
- Stability factor: the formula itself was an image and did not extract. Its stated properties:
  S = 0 not controlled; S positive, behaviour destabilises (positive feedback); S negative,
  stabilises. Controlled cursors gave S of about -4 to -9; uncontrolled +1 to -1 on short runs, near
  0 on 10-minute runs. These properties fit S = 1 - sqrt(V_exp / V_obs) (my reconstruction; not
  read in the source). **Sign note:** control gives a *negative* S, not "clearly above 0" as ACT-N's
  T1 prediction says. T1 must be rewritten with S < 0 (or use V_exp/V_obs).
- Closed-loop point, CONFIRMED (p.433): the correlation between a controlled quantity and either its
  disturbance or the handle "is normally lower than .1"; the correlation between disturbance and
  handle position "is normally higher than .99". Powers measured loop gain of at least about -30 in
  practised subjects; cursor stays within about 2% of full scale. Sign of the output-disturbance
  correlation is negative in the cursor setup (q_i = q_o + q_d, so q_o tracks -q_d); Powers states
  magnitudes.
- Which variable is in force: Experiments 5-6 show 16 candidate controllable aspects of one display,
  of which only one can be controlled at a time with one degree of freedom of output; the TCV tells
  which one. "What the person attends to becomes the controlled aspect."
- Parker et al. 2020: 13 studies, 53 participants CONFIRMED [PAGE only]. CORRECTED framing: it is a
  systematic review of **manual tracking studies that simulated the data with a PCT model**, not a
  census of TCV applications. So "the TCV's empirical record is 13 studies, 53 people" is not what it
  says; it says the PCT-model tracking literature is that size, with narrow task conditions.

### 4. McClelland 2004: virtual reference. COULD NOT OPEN the paper; CONFIRMED via a secondary source (Taylor, PPC vol. 3), with nuances.

- Taylor reports McClelland's demonstrations (1993 meeting; 2004 and later papers): an outside
  experimenter disturbing the shared variable sees "a virtual controller with a gain that was the sum
  of the two gains and a reference value between the two individual reference values in proportion to
  their individual gains" (p.14); note 42 (p.210): the apparent reference sits between the two
  "proportionately to their gains".
- Formula: not printed in the pages read. For proportional controllers o_k = G_k (r_k - x) on
  x = sum o_k + d, the steady state is x = (sum G_k r_k + d)/(1 + sum G_k), which tends to the
  gain-weighted average sum G_k r_k / sum G_k, with disturbance attenuation 1/(1 + sum G_k). This
  is my derivation, consistent with Taylor's statement, not quoted from McClelland.
- "Large opposing outputs": true for integrating output functions: the conflict "would escalate
  indefinitely until one of them reached the maximum available output" (p.14), after which the other
  controls alone and **the saturated one has no further influence**. With proportional outputs the
  outputs are finite but opposed. The virtual controller effect appeared "only during the escalating
  conflict". Tolerance zones: when all parties sit inside their tolerance zones there is no conflict
  and no output; the collective's effective gain is low until the variable leaves most zones, then
  rises sharply (pp.25-26).
- Collective gain is the **sum** of member gains whatever their references (p.36), which is direct
  support for "friction and contribution both count".

### 5. Pica et al. 2017: intersection information. CONFIRMED (definition) and data needs stated.

- Definition (eq. 3): I_II(S;R;C) = min{ SI(C:{S;R}), SI(S:{R;C}) }, where SI is the redundant
  information of the Bertschinger et al. partial information decomposition (eq. 2: the max over
  distributions with the same (S,C) and (R,C) pairwise marginals of the co-information). Properties:
  zero if S and R independent; bounded by I(S:R), I(R:C) and I(S:C); monotone in adding features.
- Data needed: the joint distribution p(s,r,c) estimated over many trials with discrete or binned R,
  and **behavioural error trials** ("These error trials were used to decouple in part choice from
  stimulus coding"); bias-corrected information estimates. Datasets: rat S1, 299 cells, texture task,
  76.9% correct; mouse AC 329 and PPC 384 neurons, sound-location task. Matlab code on Zenodo
  (doi 10.5281/zenodo.850362).
- Limits the authors state: it "cannot distinguish" causal involvement of R from mere correlation
  with causal areas; they propose pairing it with interventions.
- Bearing ACT-N missed: property 3 means I_II <= I(S:C). In a closed loop that holds S near a
  reference, S varies little and is driven by the actors' own output, so I(S:C) can be small and
  I_II small exactly when A is held well. Intersection information inherits the closed-loop trap of
  Finding 1 unless S is replaced by the **disturbance** (an exogenous variable), not the state.

### 6. Bromberg-Martin, Matsumoto & Hikosaka 2010. CONFIRMED, with one correction to ACT-N's caveat.

- Two types: value-coding neurons "excited by rewarding events and inhibited by aversive events";
  salience-coding neurons "excited by both rewarding and aversive events". Both types also carry an
  alerting signal "triggered by unexpected sensory cues of high potential importance". Anatomical
  gradient: value signals more in ventromedial SNc and lateral VTA, salience in dorsolateral SNc.
- Correction to ACT-N Finding 4 ("unsigned surprise decays as A becomes predictable"): the review
  separates these. Salience-coding neurons respond to cues according to the *predicted* salient
  outcome and "respond when salient events are present but not when they are absent" (no omission
  response), unlike value neurons, which carry an accurate signed prediction error. What habituates
  with familiarity is the **alerting** response to novel stimuli ("These responses habituate as the
  novel stimulus becomes familiar"). So a salience channel need not vanish when A is predictable; the
  alerting channel does.

### 7. Durant et al. 2017, planarian regeneration. CONFIRMED with numbers; one wording corrected.

- Perturbation: 48 h (treatment replaced daily for the first three days, then plain water) in
  8-OH (octanol, gap-junction blocker, washes out within 24 h) after cutting trunk fragments.
- First regeneration (n = 593): 25% double-headed, 72% normal-looking single-headed ("cryptic"),
  about 3% eyeless. Recutting the normal-looking ones in plain water up to eight weeks later: 23%
  (n = 155) regenerate double-headed. A second 8-OH exposure gives the same ratio: 24.5% DH, 75%
  normal (n = 439). Across experiments the DH:cryptic ratio is "close to 25:75%".
- Correction: the **stable rate across repeated cuts belongs to the cryptic, normal-looking line**
  (each cut gives about 25% DH again); the double-headed animals themselves stay double-headed "in
  perpetuity" (100%, n = 100) and are a terminal state unless reset. The decision is made
  independently by each fragment.
- Present anatomy unchanged: cryptic worms match wild type on anterior markers, early head
  specification gene, tail marker and neoblast distribution; they differ in a posterior region of
  depolarisation (DiBAC voltage dye, surface layers only, p = 0.025).
- Reset: hyperpolarising drug SCH-28080 returns 34% of DH worms (n = 102) to stable single-head
  form over at least four rounds; cryptic-to-DH conversion drops to 1% (n = 100); vehicle controls
  stay DH (100%, n = 102).

### 8. Attanasi et al. (starling turns). CONFIRMED.

- 12 flocking events, one collective turn each, 3D tracking at 170 Hz, Rome 2010-2012; flock sizes
  in Table I from about 130 to 595 birds. Turns start with a few spatially close birds.
- Propagation distance grows linearly in time, x = c_s t, with "negligible attenuation" of the
  turning acceleration peak across the rank; c_s "in the range 10-20 meters per second" (Table I
  values seen: 9.41 to 19.23).
- Law: second order (wave), d^2 phi/dt^2 = c_s^2 laplacian phi, c_s^2 = rho_s/chi, from a
  Hamiltonian with a kinetic term s_z^2/(2 chi) (chi = "behavioural resistance" to change turning
  radius, a social inertia) and a conserved spin current; the standard alignment (Vicsek-type)
  theory gives diffusion, omega = i k^2, x ~ sqrt(t), which the data reject. Speed relation:
  c_s = sqrt(epsilon/chi) a / sqrt(1 - Phi), Phi = polarisation; verified across flocks,
  R^2 = 0.74, P = 3.1e-4. Appendix E: adding friction eta gives
  chi omega^2 - i eta omega - rho_s k^2 = 0; the diffusive law is the overdamped limit; for
  k < k_0 = eta/(2 sqrt(rho_s chi)) waves become evanescent.
- Caution for ACT-N Finding 10: this is a single propagating front per turn over seconds, not a
  sustained oscillation. It falsifies a purely first-order relaxing law on that time scale, and the
  paper itself shows the relaxing (diffusive) law as the high-friction limit of the wave law, so a
  test should estimate the friction-to-inertia ratio rather than choose between laws by hand.

## What these full texts add on a sign-blind "how strongly a reference figures in what units do"

1. **State-side versus output-side sensitivity (Daniels vs Powers).** Daniels' Fisher information is
   the response of the *group state* to a push. In a closed loop the state's response to a
   disturbance is about 1/(1 + loop gain), small when the reference is firmly held, while the
   *output's* response is about -1 (Powers: output-disturbance correlation above .99). Ashery's data
   show the same thing from the other side: the more firmly held ("strong") convention needs the
   larger committed minority to flip, i.e. it has lower state susceptibility. So a sign-blind
   activation stand-in must be computed on outputs (efforts, actions) against disturbances, and a
   state susceptibility should be read as roughly inverse to it. ACT-N's Finding 2 cites Daniels for
   the right formula on the wrong side of the loop.
2. **Collective gain adds across friends and foes (Taylor on McClelland).** The virtual controller's
   gain is the sum of the members' gains whatever their references, and the held level is their
   gain-weighted average. That gives two separate readings from one fit: the summed gain (sign-blind,
   a candidate for activation) and the virtual reference (where the variable is held). Two traps
   the text points to: a saturated controller exerts maximal effort but has zero marginal influence,
   so effort and gain come apart; and actors inside their tolerance zone show zero output until
   pushed, so only perturbation reveals them.
3. **Which reference is in force is a selection among candidates (Powers Exp. 5-6).** With one
   output degree of freedom, one of 16 candidate variables is controlled at a time, and the TCV
   identifies it. The candidate-ranking logic for gap (i) is already in the 1978 paper.
4. **Hidden reference, revealed only by perturbation (Durant).** The cryptic planarians carry a
   changed target with unchanged anatomy, detectable only by cutting (or by a voltage readout). It is
   a clean case where present state says nothing about the reference in force and a disturbance
   test is the only behavioural readout.
5. **Sensitivity sits in a few weak units (Daniels).** The two or three individuals that move the
   group's sensitivity most are among the least powerful. This is a measured case where response
   gain and capacity or power diverge, which the settled meaning of activation requires.
6. **Speed of transmission rises with order (Attanasi).** c_s grows as 1/sqrt(1 - Phi). If
   alignment toward a shared heading counts as a reference figuring in engagement, propagation speed
   of a perturbation is another observable, sign-blind, output-side readout; but it conflates
   alignment strength with inertia (only epsilon/chi is identifiable).
