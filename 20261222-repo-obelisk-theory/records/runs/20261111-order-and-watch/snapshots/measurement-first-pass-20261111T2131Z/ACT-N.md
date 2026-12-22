# ACT-N: activation and the operative reference in systems without human respondents

Reader ACT-N, agent-written, 2026-11-11. Cluster: physical, biological, neural and artificial systems.
Emergent Mind queries run by this reader: 36 (30 in `../em/q_actn.txt`, 6 in `../em/q_actn2.txt`;
listings in `../raw/em_actn.out`, `../raw/em_actn2.out`). The first-battery run `em_H_nonhuman` timed out
after 9 of 12 queries; my file re-ran the 3 it missed. Nothing downloaded, nothing spent.

## Findings

1. **The closed-loop trap decides which sign-blind quantity can stand for activation.** In a system
   that actively holds a variable near a reference, the better the holding, the *less* that variable
   varies and the *less* it correlates with what the actors do. The actions instead track the
   disturbances. This is the core point of perceptual control theory (Powers; Marken). So mutual
   information, transfer entropy or correlation between "the state of A" and actors' behaviour can
   read near zero in exactly the case where A matters most. A usable stand-in has to measure how
   actors' behaviour depends on **disturbances to the A-variable** (or on deliberate perturbations),
   not on the A-variable itself. [Marken 2014 ABSTRACT; Marken 2013 ABSTRACT; Parker et al. 2020 ABSTRACT; the closed-loop argument itself MEMORY of Powers.]

2. **Best candidate (1): sign-blind response gain, written as a Fisher information.** For actor i,
   the Fisher information of its action distribution with respect to a disturbance d of the
   A-variable, conditioned on what its neighbours do: I_i = E[(d/dd log p(a_i | d, s_i))^2]. It is
   squared, so pushing toward A and pushing against A count the same; it is zero exactly when the
   actor's behaviour does not depend on A's state (apathy). Daniels, Krakauer & Flack showed in a
   captive macaque group that the collective version (susceptibility of mean fight size to a uniform
   "agitation" field) is identical to a Fisher information and can be computed from fitted
   maximum-entropy models of observed participation records. [Daniels et al. 2016 PART: main text pp.1-5.]

3. **Best candidate (2): intersection information, for systems whose inner states can be read.**
   Pica et al. define the part of the information about a stimulus S carried by an internal response R
   that also informs the choice C. Read S = state of the system relative to A, R = an actor's
   internal representation, C = its action. This splits the brief's "recognises A" (R carries S)
   from "as consequential" (that information reaches C), and is sign-blind. It needs R. R is
   available in neural recordings, and in language-model agents, where activations can be read
   and patched exactly. [Pica et al. 2017 ABSTRACT; patching/steering: Turner et al. 2023 ABSTRACT.]

4. **Biology keeps a separate sign-blind channel next to the signed one.** Some midbrain dopamine
   neurons encode motivational *value* (up for good, down for bad). Others encode motivational
   *salience* (up for both rewarding and aversive events). Pearce-Hall associability (attention set
   by the unsigned prediction error) is the learning-theory twin. This is a working precedent for
   "mattering, whatever the sign" as a measurable variable distinct from value. The catch is that
   unsigned surprise decays as A becomes predictable, so it is a poor stand-in for steady activation.
   [Bromberg-Martin et al. 2010 ABSTRACT; Pearce-Hall, Roesch et al. MEMORY.]

5. **Best operational test that "A is in force": the test for the controlled variable (TCV).**
   Name a candidate variable q and its reference value. Apply or find disturbances whose effect on q
   is computable if nothing resisted. Compare expected and observed variance of q (stability
   factor). Then check that the resistance disappears when the actors cannot sense q. The method is
   sound and needs no respondents. Its empirical record is thin: a 2020 systematic review found 13
   tracking studies with 53 human participants, and few field or non-human applications. [Parker et al. 2020 ABSTRACT; Marken 2014 ABSTRACT; Mansell et al. 2019 ABSTRACT.]

6. **Collective control turns "friction counts as activation" into mechanics.** When several
   controllers hold the same variable toward different references, the result is a "virtual
   reference": the variable is held stiffly at a compromise, and every party puts out large
   opposing effort. Supporters and opponents both have high loop gain on the variable; apathetic
   actors have zero. That is the brief's activation, made from control theory and not invented
   here. [McClelland 2004 TITLE AND VENUE ONLY; argument is mine and needs his text checked.]

7. **Non-human systems already show clean "reference switches".** Two examples. In planarian
   regeneration, a brief bioelectric perturbation permanently rewrites the body plan that fragments
   regrow toward: cut them again with no further treatment and they still regrow two-headed. The
   target changed and stays in force. In LLM agent populations, committed minorities flip an
   established naming convention past a model-dependent critical mass (2% to 46%). Both are
   series with exactly known switch times on which a detector of "which reference is in force"
   can be calibrated. [Durant et al. 2017 ABSTRACT; Ashery, Aiello & Baronchelli 2025 PART: AI-generated full-text report.]

8. **Activation is not coupling: the observational split exists and is standard.** Conditional
   transfer entropy and causation entropy measure the influence of one source given the others.
   Applied to fish, midges and meerkats, they separate "responds to neighbours" from "responds to a
   common driver". Local transfer entropy can be *negative* ("misinformative" flow in fish U-turns).
   That sign is about prediction, not about opposing A. Do not read it as friction. [Crosato et al. 2018 PART: abstract, intro, methods, first two results sections; Lord et al. 2016 ABSTRACT; Richardson et al. 2013 ABSTRACT.]

9. **Animal groups regulate their own sensitivity with context.** Midge swarms adjust so that
   susceptibility scales with size. Fish schools sit subcritical and shift their distance to the
   critical point with perceived risk. So a collective response gain does move over time windows
   for ecological reasons. That makes it a live series, and also a confound: a gain change can be
   context or arousal, not a change in how much A matters. [Attanasi et al. 2014 ABSTRACT; Poel et al. 2022 ABSTRACT.]

10. **A strand of evidence the dynamics owners should see.** Starling flocks pass a turn across the
    flock linearly in time with negligible attenuation (a conserved "spin current"). Fish escape
    waves also propagate as waves. All three candidate lattice laws in the brief only relax. These
    are real non-human series that show wave-like transport, the case the brief says would rule them
    out. [Attanasi et al. 2014 Nat Phys ABSTRACT; Herbert-Read et al. 2015 ABSTRACT.]

## Stand-ins

| model variable | source family | observable | extraction method | evidence it measures what it claims | main distortion | time grain, depth | outside humans? | test it enables |
|---|---|---|---|---|---|---|---|---|
| activation | animal tracking (troops, schools, flocks) | each individual's movement response to disturbances of a group-level variable (spacing, heading, cohesion) | conditional response gain or Fisher information of a_i wrt disturbance d, given neighbours s_i; GLM/max-ent fits | collective susceptibility = Fisher information shown on macaque fight data (Daniels 2016 PART); flock max-ent couplings predict order (Bialek 2012 ABSTRACT) | measures responsiveness; cannot alone tell recognition of A from reflex or arousal; needs disturbances whose size is known | 1 Hz (baboon GPS) to 30-100 Hz (fish video); days to weeks | yes | gain across travel vs rest; supporters vs resisters; apathetic controls |
| activation | collective-control reading | loop gain of each actor on the A-variable, sign of reference ignored | fit a control model per actor (TCV-style), take abs(gain) | conceptual (McClelland TITLE ONLY); TCV method (Marken ABSTRACT) | gain conflates capacity with engagement; brief excludes capacity | depends on series | yes | friction-equals-contribution test |
| activation | neural and LLM inner states | intersection information II(S;R;C); abs effect of patching the A-representation on output | PID on (S,R,C); activation patching / steering magnitude | II applied to two cortical datasets (Pica ABSTRACT); steering changes output properties (Turner ABSTRACT) | probe direction chosen by the analyst; linear-representation assumptions fail in part (Gao et al. 2026 ABSTRACT) | per token / per trial; exact | yes (machines, animals) | recognised-but-inert vs recognised-and-used |
| activation (precedent only) | neural recordings | salience-coding vs value-coding neuron responses; unsigned prediction error | regress firing on reward and on punishment; sign of response | Bromberg-Martin 2010 ABSTRACT; Pearce-Hall MEMORY | surprise decays as A is learned, so it tracks novelty | ms; sessions | yes | none direct; supports that sign-blind mattering is a separate measurable quantity |
| A in force | any closed-loop system | variance of hypothesised variable q under disturbance, expected vs observed | TCV stability factor; check that blocking perception removes control | Parker 2020 review ABSTRACT (13 studies, 53 people); Marken 2014 ABSTRACT | needs a model of how d would move q without control; small record | any | yes | switch-on/off windows for the model |
| A in force / which A | development, regeneration | anatomy regrown after cut; bioelectric state | perturb-and-regenerate; repeat cut without treatment | Durant 2017 ABSTRACT | lab system; the "reference" is inferred from outcomes | days per cycle; months | yes | calibrating a reference-switch detector |
| which A | multi-agent behaviour | inferred cost/reward function | Bayesian inverse RL on trajectories (guppies) | Schafer et al. 2021 ABSTRACT | IRL objectives are not unique; they fit any behaviour | per frame | yes | candidate references ranked by fit; non-uniqueness must be controlled |
| A in force (end) | any series | change in loop gain or governing equation | change-point on fitted couplings; equation discovery on moving windows | Iacopini/Ashery tipping record; method papers TITLE ONLY | false alarms from context shifts | any | yes | switch-off detection |

## Candidate tests

**T1. Troop cohesion as a controlled variable, with sign-blind activation (wild baboons).**
- Hypothesis: within daytime travel, "the troop stays together" is a reference in force for the
  troop. Each individual's sign-blind gain on its displacement from the troop is a stand-in for
  activation.
- Data: Movebank, "Shared decision-making drives collective movement in wild baboons",
  doi 10.5441/001/1.kn0816jn and an updated larger version, doi 10.5441/001/1.3q2131q5. These are
  GPS fixes every second for 25 collared individuals, about 80% of the adults and subadults in one
  troop in Kenya [paper FULL main text]. About two weeks, 2012 [MEMORY]. Access terms not checked.
- Method: disturbances are the automatically extracted "pulls" and "anchors" of the paper, which
  move individuals off the centroid. Compute (a) the TCV stability factor for troop dispersion: the
  dispersion expected if displacements were not corrected, against the dispersion observed; and
  (b) for each individual, the Fisher information of its next move with respect to its displacement
  from the centroid, conditioned on its three nearest neighbours' moves.
- Prediction: stability factor clearly above 0 during travel. Gain is high both for individuals that
  follow (contribution) and for those that anchor and resist (friction). Gain is near zero during
  resting at sleeping sites. Activation is the mean of that gain over a window. Its scale is not
  approved; report it raw.
- Rival prediction: dispersion stays bounded only because each animal copies its nearest neighbours
  (coupling). Then conditioning on neighbours removes all residual gain on the centroid, and the
  troop-level reference is not operative. Second rival: terrain constrains spacing. Then the
  stability factor is the same in open and closed habitat patches, and gain does not rise after
  pulls.
- Why it is testable or geometric: it gives the model's "in force" switch an operational on/off
  over time windows, and gives activation a computable series. No placement of anything into the
  cone is needed. **Outside human society.**

**T2. Activation versus compliance in an LLM agent population (naming game with a committed minority).**
- Hypothesis: let A be "the population uses name X". Sign-blind activation then stays high or
  rises while a committed minority attacks X, even as compliance (the share choosing X) falls.
- Setup: the published protocol: N=24, 10 names, memory 5, pairwise play, open-weight 70B models
  [Ashery et al. 2025, PART: AI report]. Every record is exact. Measures: (a) behavioural Fisher
  information of each agent's choice with respect to the share of X in its memory, by perturbing the
  memory; (b) with open weights, intersection information and the absolute effect of patching a
  probed "X-convention" direction on the choice.
- Prediction: activation rises through symmetry breaking and plateaus. Under minority pressure,
  compliance drops but activation does not drop until the flip completes. It falls only if agents
  stop conditioning on X at all. Control: a fresh agent with empty memory has activation 0.
- Rival prediction: the stand-in is only compliance in disguise. Then it tracks the share choosing X
  step for step and falls as soon as the minority grows.
- Data needed: runs, which cost compute; this pass spent nothing. Running them needs the owner's word
  on spending. I did not find the authors' code or data repository (search 2026-11-11; the arXiv
  "Code, Data and Media" links were not checked).
- Why: it is the one setting where "recognises A" (an inner representation) and "consequential"
  (causal effect on action) can both be measured exactly and separately. No hand placement. **Outside human society (artificial).**

**T3. Calibrating a "reference switched" detector on systems where the switch time is known.**
- Hypothesis: a change-point detector run on fitted loop gains (T1-style) or on the TCV stability
  factor recovers known reference switches without being told when they happen.
- Ground-truth series: (i) T2 runs, where the minority's entry time is known; (ii) planarian
  regeneration under bioelectric editing (Durant et al. 2017). The intervention is known, and the new
  target persists across repeated cuts. A public experiment database exists, "Planform" [MEMORY,
  not checked]. (iii) Mouse decision tasks with unannounced switches of the prior: the International
  Brain Laboratory public data [MEMORY, not checked; trial grain, many sessions].
- Prediction: the detector flags the switch within a few windows, with false alarms at a stated rate.
- Rival: the detector fires on any arousal or context change. Then it fires as often at matched
  non-switch times.
- Why: rule (i) of the brief (whether A is in force) needs a detector with a known error rate
  before it is used on any social series. **Outside human society.**

**T4 (weaker; data access unclear). Context-tuned susceptibility in fish schools.** Poel et al.
(2022) report that schools shift their distance to criticality with perceived risk. Prediction: the
gain stand-in rises with risk level while polarisation (alignment) does not. Rival: both move
together, so the gain is only alignment. Data availability not checked. **Outside human society.**

## What should change how the theory is built

- **Define activation's stand-in against disturbances, not against the A-variable.** Finding 1 is a
  general property of closed loops. Any proposal (in any domain) that obtains activation from
  correlation or information between "how close things are to A" and "what actors do" will read
  low where A is most firmly held. Pairing activation with disturbance series is the fix.
- **The in-force switch and activation may be two readings of one fitted control model.** The TCV
  tells whether a variable is held (in force). The per-actor abs(gain) tells how much it figures in
  each actor's engagement. Both come from the same fit, but they are different quantities: in
  conflict, gains are high while the held level sits away from either party's reference. This
  keeps the brief's separation between "in force" and "activation" intact.
- **Flag for the dynamics owners (not my cluster):** propagating, low-loss turning waves in
  starlings and escape waves in fish are documented non-human series with transport that does not
  relax. They are a ready falsification target for "only relaxes" (Finding 10).
- Normalisation of any gain or Fisher information to [0,1] is not given by the literature I read.
  Any squashing function would be a new, unapproved choice.

## Sources

- Ashery, Aiello & Baronchelli, "Emergent social conventions and collective bias in LLM populations", Science Advances 11(20) eadu9368 (2025); arXiv 2410.08948. [PART: AI-generated full-text report via alphaXiv; original text not read line by line]. Conventions emerge; collective bias without individual bias; critical mass 2% to 46% by model.
- Daniels, Krakauer & Flack, "Control of critical behavior in a small-scale social system", arXiv 1601.03449 (Nat Commun 2017). [PART: main text pp.1-5]. Pigtailed macaque fight records; susceptibility = Fisher information; forcing a few individuals raises sensitivity.
- Crosato et al., "Informative and misinformative interactions in a school of fish", arXiv 1705.01213 (Swarm Intelligence 2018). [PART: abstract, intro, methods, first two results sections]. Local TE in groups of 5 rummy-nose tetras, 455 U-turns over 10 one-hour trials; negative local TE = misinformative.
- Strandburg-Peshkin, Farine, Couzin & Crofoot, Science 2015, doi 10.1126/science.aaa5099; data doi 10.5441/001/1.kn0816jn. [FULL main text, supplement not read]. 25 baboons, 1 Hz GPS; pulls and anchors; followers choose vs compromise around 90 degrees.
- Pica et al., "Quantifying how much sensory information in a neural code is relevant for behavior", arXiv 1712.02449 (NeurIPS 2017). [ABSTRACT]. Intersection information.
- Bromberg-Martin, Matsumoto & Hikosaka, Neuron 68:815 (2010), doi 10.1016/j.neuron.2010.11.022. [ABSTRACT; detail MEMORY]. Value vs salience dopamine neurons.
- Marken, "Testing for controlled variables", Atten Percept Psychophys 76:255 (2014), doi 10.3758/s13414-013-0552-8. [ABSTRACT]. Model-based TCV.
- Marken, Psychol Rep 113:1269 (2013), doi 10.2466/03.49.pr0.113x14z0. [ABSTRACT]. TCV as an objective inference of goal states.
- Parker et al., Neurosci Biobehav Rev 112:616 (2020), doi 10.1016/j.neubiorev.2020.02.030. [ABSTRACT]. Systematic review: 13 studies, 53 participants.
- Mansell, Curtis & Zink, J Exp Psychol Gen 148:e23 (2019), doi 10.1037/xge0000590. [ABSTRACT]. Observers miss control; TCV catches it.
- McClelland, "The collective control of perceptions: constructing order from conflict", Int J Hum-Comput Stud (2003/4), doi 10.1016/j.ijhcs.2003.08.003. [TITLE AND VENUE ONLY; content MEMORY]. Virtual reference under conflict.
- Durant et al., Biophys J (2017), doi 10.1016/j.bpj.2017.04.011. [ABSTRACT]. Permanent rewrite of planarian target anatomy.
- Couzin et al., "Uninformed individuals promote democratic consensus", Science 334:1578 (2011), doi 10.1126/science.1210280. [ABSTRACT]. Weak-preference individuals restore majority control against an opinionated minority. Couzin et al. 2005 Nature (informed individuals) [MEMORY].
- Bialek et al., "Statistical mechanics for natural flocks of birds", arXiv 1107.0604 (PNAS 2012). [ABSTRACT]. Max-ent alignment model, topological neighbours.
- Attanasi et al., "Superfluid transport of information in turning flocks of starlings", arXiv 1303.7097 (Nat Phys 2014). [ABSTRACT]. Linear, low-loss propagation.
- Attanasi et al., "Finite-size scaling ... natural swarms", arXiv 1412.6975. [ABSTRACT]. Swarms tune control parameter with size.
- Poel et al., "Subcritical escape waves in schooling fish", arXiv 2108.05537 (Sci Adv 2022). [ABSTRACT]. Distance to criticality regulated by risk.
- Herbert-Read et al., "Initiation and spread of escape waves", arXiv 1409.6750. [ABSTRACT].
- Calovi et al., "Collective response to perturbations in a data-driven fish school model", arXiv 1409.6430. [ABSTRACT]. Responsiveness peaks near the milling-schooling transition.
- Lord et al., "Inference of causal information flow in collective animal behavior", arXiv 1606.01932. [ABSTRACT]. Causation entropy on midge swarms.
- Richardson et al., "Dynamical coupling during collective animal motion", arXiv 1311.1417. [ABSTRACT]. Meerkat GPS, driver/responder.
- Prokopenko, Lizier, Obst & Wang, "Relating Fisher information to order parameters", Phys Rev E 84:041116 (2011). [ABSTRACT]. Fisher information elements = rates of change of order parameters.
- Schafer, Wikle & Hooten, "Bayesian inverse reinforcement learning for collective animal movement", arXiv 2009.04003. [ABSTRACT]. Guppy costs inferred.
- Šošić et al., "Inverse reinforcement learning in swarm systems", arXiv 1602.05450. [ABSTRACT].
- Turner et al., "Steering language models with activation engineering", arXiv 2308.10248. [ABSTRACT].
- Gao et al., "The cylindrical representation hypothesis for language model steering", arXiv 2605.01844. [ABSTRACT]. Steering sensitivity is sample-specific.
- Riedl, "Emergent coordination in multi-agent language models", arXiv 2510.05174. [ABSTRACT]. PID test for higher-order structure in LLM groups.
- Iacopini, Petri, Baronchelli & Barrat, arXiv 2103.10411. [ABSTRACT]. Critical mass depends on group interactions.
- Zhu, Zhang & Wang, "Language models represent beliefs of self and others", arXiv 2402.18496. [ABSTRACT]. Linearly decodable, causally manipulable belief representations.
- Feldman & Friston 2010 (precision as attentional gain), Pearce & Hall 1980, Roesch et al. 2010, Powers 1973. [MEMORY, not opened].

## Not done

- Not opened: Feldman & Friston 2010, Pearce-Hall/Roesch, Couzin 2005, McClelland's text, Durant 2017 full text, Bialek 2012 full text, Rosenthal et al. 2015 PNAS (startle cascades; PMID 25825752 found, not read).
- Data access and size not verified for: the baboon set's duration and terms, starling 3D data (likely not public), the macaque fight data, Crosato's fish data, idtracker.ai datasets, Planform, IBL, and Ashery et al.'s code.
- Quorum sensing, bacterial chemotaxis adaptation, ant response thresholds, Edwards-Anderson/nematic order: searched, nothing read. My judgement, not checked: chemotaxis adaptation is a clean single-cell set-point system (perfect adaptation), but it has no "co-actors", so it serves the in-force test better than activation.
- Order-parameter and collective-variable discovery (time-lagged autoencoders, VAMPnets, conservation-law learning): listed in the first battery, not read; I did not assess their use for "which A".
- No test runs; T2 would need spending approval.
