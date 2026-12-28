# L3: activity-gated persuadability and a travelling meld — what the literature says

Agent-written 2026-11-09, strand L3. Literature only; nothing was computed, fitted or run on data.

Tags on every source: [full] = I read the full text; [section] = I read the passage quoted, through an extraction tool, not the whole paper; [abstract] = abstract only; [memory] = from my training, not re-checked today. Quotes are under 15 words and located. Searches: 82 Emergent Mind queries (logged in `em-calls.jsonl`, strand L3), PubMed (search, metadata, one PMC full text), OpenAlex (until its daily budget ran out), Crossref reference check of 24 citations, alphaXiv, and WebFetch of the Frontiers full text of TAME. Firecrawl was out of credits.

---

## 1. The answer in plain words

- **The owner's sentence is a simplification that gets the direction wrong at the front.** Gap junctions are voltage-gated, yes. But the gate senses the voltage *difference* between the two cells. It closes when the two cells differ and stays open when they match. At a wave front one cell is lit and its neighbour is at rest, so the difference is largest there. A faithful gate therefore tends to *close* at the front, not open. It closes slowly, so a fast front usually gets through before it shuts.
- **Measured during real action potentials:** Cx43 conductance falls 50 to 60% from its peak while the cell is depolarised, and recovers during repolarisation (Lin, Crye and Veenstra 2003). That is "dip at and behind the front, reopen in the wake", the opposite of "open at the front, close in the wake".
- **What does close junctions after activity** is chemical gating (intracellular Ca2+ through calmodulin, and low pH) and, in neurons, activity-dependent long-term depression of electrical synapses (Haas, Zavala and Landisman 2011). So "closing in the refractory wake" has real biological backing. "Opening at the front" does not.
- **Levin's "mind meld" passage is real and located** (TAME 2022, section "A Bioelectric Model of the Scaling of the Self"). He says junctions wipe ownership of signals and enable "a partial 'mind meld' between the cells". He also says junctions are voltage-sensitive. I found no passage where he says junctions open at a wave front.
- **Cervera, Mafe and Levin model the gate correctly, and their models use it to hold patches still.** Their gate is a bell-shaped function of the voltage difference. They use it to keep regions at distinct potentials (regionalisation). In their hands voltage gating pins domains; it does not make them travel.
- **A faithful gate still gives you a meld inside the lit block.** Cells that are lit together have no voltage difference, so the junctions between them are fully open. The meld is real *within* a co-active patch. What moves it is not junction opening at the front but ordinary excitable propagation plus closure after activity.
- **Design points (1)–(3) are, mathematically, the Greenberg–Hastings excitable automaton** (rest, excited for h moments, refractory for q moments) with the conductance tied to the phase. The zero-noise travelling block and the re-entry condition h + q < N are standard for that automaton. Calling it new would be wrong; calling it the GH automaton written in persuadability language is right.
- **Design point (4), the co-moving frame, is correct and standard.** If the whole update commutes with the ring rotation S, then Q = S⁻¹P is a valid Markov matrix and its eigenvalues are P's eigenvalues times a unit phase. So the co-moving frame does not create metastability; it turns a slowly rotating eigenvalue into a near-1 real one. In the lab frame the same structure is found directly by PCCA+ for complex eigenvalues, which was built for "circular chains" (2206.14537), or by G-PCCA (Reuter et al. 2018, 2019).
- **Point (4) needs one condition the design does not state:** exact rotation symmetry. Any fixed heterogeneity (static unpersuadable gaps as in P6, cell-specific drives, the record) breaks it. Then the co-moving chain is time-periodic, not time-homogeneous, and the right tool is the finite-time / periodic coherent-set framework (Froyland 2013; Koltai, Ciccotti and Schütte 2016). A cleaner exact route is the quotient chain on rotation orbits, which needs no assumption about wave speed.
- **Design point (5), "persuasiveness requires having been persuaded", has no gap-junction counterpart.** In real tissue, what stops a single spontaneous firing from spreading is source–sink mismatch (one cell cannot depolarise its many coupled neighbours), not closed junctions. Resting junctions are open. The rule is a defensible modelling choice, but it should not be sold as Levin biology.
- **Closest prior art for a coupling that is switched by the units' own activity:** Adamatzky's semi-memristive excitable automata (1111.3525), where resting means low resistance and recovery is excitation-controlled; synaptic depression supporting travelling pulses in neural fields (Kilpatrick and Bressloff 2010); activity-driven temporal networks (only active nodes make links, 1203.5351); and adaptive dynamical networks in general (Berner et al. 2023).
- **What seems genuinely new** is the combination: a kinetic Ising ring whose coupling is a product of two excitable gates, a theorem that a PCCA+ cluster in the rotation quotient is the travelling meld, and the reading of refractoriness as "unpersuadable for a while". I found no paper that states this combination.

---

## 2. Topic by topic

### 2.1 Gap-junction biology

**Established results.**

- **Direction of transjunctional (Vj) gating.** Spray, Harris and Bennett 1981, J Gen Physiol 77:77–93 [abstract]. Amphibian blastomere pairs: "steady-state junctional conductance decreases as a steep function of transjunctional voltage of either polarity". Half-maximal at about 15 mV. A residual conductance under 5% remains. In that system the conductance was "insensitive to the potential between the inside and outside" of the cells, i.e. no Vm gating. Modelled as a reversible two-state system.
- **Two gates per hemichannel.** Bukauskas and Verselis 2004, BBA 1662:42–60 [abstract]. A fast gate, sensitive only to Vj, moves between open and a residual substate. A slow ("loop") gate, also Vj-sensitive, may mediate gating by Vm, intracellular Ca2+, pH and chemical uncouplers.
- **Polarity is connexin-specific; Vj gating does not fully close.** Harris 2001, Q Rev Biophys 34:325–472 [abstract]. Vj gating closes "with depolarization for some connexins and with hyperpolarization for others". The Vj-gated state is a substate that blocks molecules but leaves some electrical coupling. The slow gate transition takes about 10–30 ms per channel and is triggered by voltage, pH and lipophiles.
- **During a real action potential.** Lin, Crye and Veenstra 2003, Circ Res 93:e63–73 [abstract]. Cx43 under ventricular action-potential waveforms: conductance shows "a 50% to 60% decline from peak to near constant plateau values". "Junctional conductance recovers during phase 3 repolarization and early diastole". Decay takes tens of milliseconds at Vj of 130 mV.
- **Effect on propagation.** Henriquez et al. 2001, Biophys J 81:2112–21 [abstract], using the Vogel and Weingart 1998 four-state gate model. With tight coupling "little change occurs in the gap junction resistance during propagation". With poor coupling the resistance rises during propagation, delays lengthen, and block occurs sooner than with static junctions. Their reading: dynamic gating helps *isolate* injured cells. Brown, Krogh-Madsen and Christini 2016, Biophys J 111:785–97 [abstract]: gating reduces junctional current during the upstroke but does not significantly change conduction velocity relative to static coupling. Santos-Miranda et al. 2020, J Mol Cell Cardiol 143:71–84 [abstract]: Cx45 has the fastest and deepest Vj gating with slow recovery, making it vulnerable to "dynamic uncoupling" when delay lengthens or rate rises.
- **Chemical gating after activity.** Peracchia 2021 (Methods Mol Biol 2346:207–14) and 2024 (Int J Mol Sci 25:9789) [abstract]: junctions are closed by cytosolic Ca2+ in the high-nanomolar to low-micromolar range, most likely through calmodulin; pH also gates (Harris 2001). Activity that loads a cell with Ca2+ or acid therefore tends to uncouple it afterwards.
- **Activity-dependent plasticity of electrical synapses.** Haas, Zavala and Landisman 2011, Science 334:389–93 [abstract]: coordinated burst firing in coupled thalamic reticular neurons causes long-term depression of the electrical synapse. The change was asymmetric: "regulation of connectivity depends on the direction of use". Haas and Landisman 2012, Brain Res 1487:140–9 [abstract], review. Pernelle, Nicola and Clopath 2018, PLoS Comput Biol 14:e1006025 (arXiv 1707.02324) [abstract]: activity-dependent gap-junction plasticity acts as a homeostat between asynchronous and oscillatory network states.
- **Nonlinear junctions can be needed for waves.** Goldberg, De Pittà, Volman, Berry and Ben-Jacob 2010, arXiv 1009.2243 [abstract; authors from memory]: in astrocyte IP3/Ca2+ waves, "long-distance regenerative signaling requires nonlinear coupling in the gap junctions". This is a chemical, not a voltage, route.

**What Levin's group models and claims.**

- **TAME** (Levin 2022, Front Syst Neurosci 16:768201; arXiv 2201.10346) [section, read through WebFetch of the Frontiers full text, about 200k of 373k characters; quotes should be re-checked against the PDF before publication]. In "A Bioelectric Model of the Scaling of the Self":
  - "This wiping of ownership information for GJ signals as they propagate"
  - "enabling a partial 'mind meld' between the cells"
  - "GJ-mediated signals are unique because they give each cell immediate access" (to the internal milieu of other cells)
  - The downstream effects are called "a kind of false memory for the recipient cell". The extraction tool cut this sentence, so I have not seen its end.
  - Box 1 ("Stress as the glue of agency") repeats "wiping of ownership".
  - In "Non-neural Bioelectricity" he states "both ion channels and gap junctions are themselves voltage sensitive".
  - Table 2 lists "Vmem's regulation of gap junctional connectivity".
  - He describes closure, e.g. in cancer, where GJs close after oncogene expression. Nowhere in the part I read does he say junctions open at a travelling front.
- **The Computational Boundary of a "Self"** (Levin 2019, Front Psychol 10:2688) [abstract]: cells forming electrical networks are the route from single-cell homeostasis to larger selves. I did not read the full text.
- **BETSE** (Pietak and Levin 2016, Front Bioeng Biotechnol 4:55) [abstract]: ion channels and gap junctions "both determine, and are themselves gated by, cellular resting potential".
- **BIGR networks** (Pietak and Levin 2017, J R Soc Interface 14:20170425) [abstract]: Vmem coupled to gene and reaction networks, giving memory, hysteresis and spot and stripe patterns. Nothing on travelling clusters.
- **Cervera, Mafe and Levin.** Riol, Cervera, Levin and Mafe 2021, Cancers 13:5300 [full]: "vertebrate gap junctions are usually voltage-gated" and depend on the intercellular difference. "high conductances are obtained when the two neighboring cells have similar cell potentials", and low ones when they differ. Their gate (their Eq. 3) is bell-shaped in V_i − V_j. They use it so that "a dynamic voltage-gated intercellular connectivity" can permit or suppress local heterogeneity, i.e. keep a depolarised patch distinct from the bulk. The cells are non-excitable; system times are 10–100 s.
  - Cervera, Pietak, Levin and Mafe 2018, Bioelectrochemistry 123:45–61 [abstract], review.
  - Cervera, Meseguer, Levin and Mafe 2019, Bioelectrochemistry 132:107410 [abstract]: head–tail patterning with voltage-gated junctions and bistability.
  - Cervera, Manzanares, Mafe and Levin 2019, J Phys Chem B (doi 10.1021/acs.jpcb.9b01717): synchronisation of oscillations in non-excitable cell networks. Title and authors only; not read.
- **Fields and Levin:** not checked.

**Verdict on the owner's sentence.**
- "Gap junctions are voltage-gated": correct.
- "By the wave itself": partly. Their conductance does change during a propagating action potential (Lin et al. 2003).
- "Opening at the coherent wave front": not supported. The Vj gate is open at rest and between matched cells, and dips when neighbours differ, which is at the front and through the plateau. Some connexins also have Vm gates (Bukauskas and Verselis 2004), which could in principle open with depolarisation, but I found no source showing a front-opening junction in a propagating wave.
- "Closing in the refractory wake": supported in kind by chemical (Ca2+ and pH) gating and by activity-dependent depression, on slower time scales.

**Bearing on the design points.**
- (1) Refines. The excitable gate is fine as an abstraction. A pi that is *small at rest and opens on firing* contradicts Vj gating, where rest is open. It is closer to an activity-gated synapse than to a gap junction.
- (2) Supports, with a mechanism swap. "Refractory = unpersuadable" matches post-activity chemical uncoupling and LTD, not Vj gating, and not cardiac refractoriness. Cardiac refractoriness is sodium-channel inactivation; junctions stay coupled.
- (3) No biological bearing; this is mathematics.
- (4) No biological bearing.
- (5) Contradicts the biology as a gap-junction claim. Resting junctions are open (pi_r is near 1, not small). What really stops noise from spreading is the excitability threshold and source–sink load [memory: the liminal length or critical-mass idea in cardiac and nerve excitation].

### 2.2 Activity-dependent coupling in excitable media

**Established results.**
- **Greenberg and Hastings 1978**, SIAM J Appl Math 34:515 (doi 10.1137/0134040) [memory, citation checked in Crossref]: the discrete rest–excited–refractory automaton; persistent patterns need closed excitation paths of adequate length.
- **Durrett and Steif 1991**, J Theor Probab (doi 10.1007/bf01259549) [memory, citation checked]: rigorous fixation and clustering results for the GH model.
- **Fisch, Gravner and Griffeath 1991**, Stat Comput (doi 10.1007/bf01890834) [memory, citation checked]: threshold–range scaling of excitable CA.
- **On a ring of N cells with h excited and q refractory states**, a single pulse circulates forever iff N ≥ h + q + 1. This is elementary and folklore for GH; I found no single paper to cite for it [memory].
- **Adamatzky's "retained refractoriness"**, arXiv 1111.3525 [abstract]: a three-state excitable CA read as a semi-memristive medium. Resting means low resistance and refractory means high resistance. Return to rest is controlled by local excitation. Eleven behaviour classes, including "travelling localisations". This is the closest CA prior art to "coupling tied to the excitable phase".
- **Neural fields with synaptic depression or adaptation.** Pinto and Ermentrout 2001, SIAM J Appl Math (doi 10.1137/s0036139900346453) [memory, citation checked]: travelling pulses need slow negative feedback. Kilpatrick and Bressloff 2010, Physica D (doi 10.1016/j.physd.2009.06.003) [memory, citation checked]: synaptic depression, i.e. outgoing coupling that weakens after use, shapes or supports travelling pulses and breathers. Bressloff 2011/12 review, J Phys A 45:033001 [memory]. Stochastic wandering of bumps and fronts: 1205.3072, 1406.2675, 1506.08644 [abstract].
- **Adaptive dynamical networks.** Berner, Gross, Kuehn, Kurths and Yanchuk 2023, Phys Rep (arXiv 2304.05652) [abstract], review. Multi-clusters under adaptive coupling: 1809.00573, 1912.03922, 1306.4114 [abstract].
- **Cardiac dynamic junctions**: see 2.1 (Henriquez 2001; Lin 2003; Brown 2016). Kucera, Rohr and Rudy 2002, Circ Res (doi 10.1161/01.res.0000046237.54156.0a) [memory]: sodium-channel localisation at the intercalated disc modulates conduction (the ephaptic line). Not about junction gating.

**Bearing on the design points.**
- (1) Refines. Known as GH with a phase-dependent conductance. The memristive-CA and depression literatures already have "conductance follows activity".
- (2) Supports. In GH a refractory cell neither excites nor is excited, which is exactly "takes nothing in, passes nothing on".
- (3) Supports; known. Your inequalities just make the GH rule emerge from a thresholded kinetic Ising update at zero noise.
- (5) Refines. In GH, spontaneous excitation (the stochastic GH of Durrett and Steif) does propagate. Your rule removes that by gating, which is a real difference from GH. It protects the pulse from annihilation by counter-propagating noise pulses, which is the usual way 1-D pulses die.

### 2.3 Metastable sets that move

**Established results.**
- **PCCA+**: Deuflhard and Weber 2005, Linear Algebra Appl (doi 10.1016/j.laa.2004.10.026) [memory, citation checked]. Fuzzy membership from the dominant eigenvectors of a reversible chain.
- **Non-reversible chains.**
  - G-PCCA: Reuter, Weber, Fackeldey, Röblitz and Garcia 2018, J Chem Theory Comput (doi 10.1021/acs.jctc.8b00079) [memory, citation checked]. It replaces eigenvectors with a real Schur basis.
  - Reuter, Fackeldey and Weber 2019, J Chem Phys (doi 10.1063/1.5064530) [memory, citation checked].
  - Complex-eigenvalue PCCA+: arXiv 2206.14537 [abstract]. It replaces a complex conjugate pair by its real and imaginary parts. It gives the same result as GenPCCA and is demonstrated on "circular chains". This is the direct lab-frame tool for a rotating cluster.
  - 0810.1127 [abstract]: a robust spectral lumping for noisy non-reversible chains.
- **Coherent sets.**
  - Froyland, Santitissadeekorn and Monahan 2010, Chaos (doi 10.1063/1.3502450) [abstract].
  - Froyland 2013, Physica D (arXiv 1210.7418) [abstract]: coherent sets are "a time-parameterised family of minimally dispersive sets". They come from singular vectors of a transfer operator, with spectral gap scaling with noise.
- **Non-stationary MSMs.**
  - Koltai, Ciccotti and Schütte 2016, J Chem Phys (doi 10.1063/1.4966157) [memory, citation checked]: metastability for time-dependent and time-periodic forcing via coherent sets.
  - Koltai, Wu, Noé and Schütte 2018, Computation 6:22 (arXiv 1801.04254) [abstract]: both equilibrium and non-equilibrium cases are optimal low-rank approximations of transfer operators.
- **Symmetry reduction and freezing.** Beyn and Thümmler 2004, SIAM J Appl Dyn Syst (doi 10.1137/030600515) [memory, citation checked]: split an equivariant evolution into a group (position) part and a shape part with a phase condition; travelling waves become equilibria. SO(2) reduction for extended systems: 1405.1096 [abstract].
- **Lumping by symmetry.** If P commutes with a permutation group, the chain on orbits is exactly Markov (strong lumpability). Kemeny–Snell type result [memory]; orbital Markov chains 1206.5396 [abstract].
- **Quasi-stationarity.** Collet, Martínez and San Martín; Méléard and Villemonais 2011, arXiv 1112.4732 [abstract]: QSDs describe a process conditioned not to hit an absorbing set. Use it if "no wave" is absorbing at the noise level you take.

**Bearing on the design points.**
- (4) Supports, with three refinements.
  - (a) Q = S⁻¹P is stochastic because S is a permutation. If PS = SP, then P and S share eigenvectors, so Q's eigenvalues are λ·ω̄ with |ω| = 1. Metastability, measured by |λ|, is the same in both frames. The co-moving frame only rotates the eigenvalue onto the real axis.
  - (b) Exactness needs PS = SP for the *full* state, cell activities and pi phases together. Static heterogeneity (P6's fixed gaps, any cell-specific drive) breaks it. Then use the time-periodic or coherent-set framework (Koltai et al. 2016; Froyland 2013).
  - (c) A fixed-speed co-moving frame assumes the pulse moves exactly one cell per moment. Under noise it jitters. The orbit quotient (lump states by rotation) is exact for any speed and is the discrete analogue of Beyn–Thümmler freezing. The PCCA+ cluster then lives in the quotient (the shape), and position is a separate neutral coordinate.
- (3) Refines. At finite noise the pulse has a finite lifetime. State it as a metastable or quasi-stationary time, not "forever".

### 2.4 Synchrony clusters with edges

- **Master stability function**: Pecora and Carroll 1998, PRL 80:2109 [memory, citation checked]. Cluster synchronisation from symmetries: Pecora et al. 2014, Nat Commun 5:4079 [memory, citation checked]; 1309.6605, 1608.04283 [abstract]. MSF extensions to state-dependent or multiplex coupling exist (1611.09110, 1810.00135 [abstract]), but none I found treat coupling switched by an excitable phase.
- **Chimeras and moving coherent domains**: Abrams and Strogatz 2004, PRL [memory, citation checked]; Omel'chenko, Wolfrum and Laing 2014, Chaos [memory, citation checked]; review 1403.6204 [abstract]; moving bumps in theta-neuron networks 2004.00699 [abstract]; solitary states in adaptive networks 1911.00320 [abstract]. Kuramoto and Battogtokh 2002 could not be verified in Crossref, so I do not cite it.
- **Bearing.**
  - (4): the cluster-sync literature treats a fixed partition. The travelling meld is a partition that rotates. The symmetry tools (orbits of the rotation group) are the same ones the cluster-sync papers use, so the language transfers.
  - P3, the anonymity of the meld: matches the equitable-partition condition of cluster sync. Inside a cluster a node sees only how many neighbours are in each class.

### 2.5 Social and cognitive analogues

- **Awareness coupled to contagion**: Granell, Gómez and Arenas 2013, PRL 111:128701 (arXiv 1306.4136) [abstract].
- **Adaptive susceptibility**: the SIRI model, arXiv 1907.08829 [abstract]. Agents change their susceptibility after first infection, giving a bistable regime with sudden resurgence.
- **Interventions on susceptibility to persuasion**: arXiv 1801.07863 [abstract]. Susceptibility is a static, per-agent parameter there.
- **Activity-driven temporal networks**: Perra et al. 2012, arXiv 1203.5351 [abstract; authors from memory]. Only active nodes create links, so transmission is gated by activity. This is the closest social analogue of g_ij ∝ activity.
- **Memory and complex contagion**: 1507.04062 [abstract]; Centola and Macy 2007 [memory].
- **SIRS with temporary immunity**: refractory immunity gives excitable, GH-like waves (1201.4587, 1503.07576 [abstract]).
- **Bearing.**
  - (2) "Refractory = unpersuadable for a while" is exactly temporary immunity in SIRS. It is known there.
  - (5) "Persuasiveness requires having been persuaded" resembles models where spontaneously activated agents are less influential than socially activated ones. I found no paper stating that rule, so treat it as apparently new in this field.
  - A susceptibility that is itself contagious and travels with the wave: not found.

---

## 3. What I got wrong or missed (things the design should change or condition)

1. **The front.** Real junctions do not open at the front. Under Vj gating they are open at rest and between matched cells, and partly close where neighbours differ, which is across the front and through the plateau. A faithful rule would be:
   - g_ij = c_i · c_j · v_ij.
   - v_ij relaxes slowly toward a bell-shaped function of |x_i − x_j|: open when the two cells match, residual when they differ.
   - c_i is a chemical gate that drops after the cell fires (Ca2+ or pH load) and recovers over q moments.
   - Under this rule the meld inside a lit block is automatic, since matched cells are fully coupled.
   - The front passes only if it is faster than the v-gate closes, which is the "tight coupling" case in Henriquez et al. 2001.
   - The wake closes through c.
   - This keeps your points (2)–(4) but replaces (1)'s "open on persuaded firing" with "open unless recently fired or mismatched".
2. **Rest is open, not nearly closed.** Biologically pi_r should be near 1. Your point (5) then fails as a gap-junction statement: with open resting junctions, pi_r² w > θ. If you keep (5), call it a modelling choice about persuasion, not bioelectric fidelity. Alternatively, use source–sink load: a single firing cell spreads its current over several resting neighbours.
3. **Voltage gating pins patches in Levin-group models.** Cervera et al. use it to regionalise, i.e. to hold depolarised patches still. If the owner cites Levin for a *travelling* meld, the closest Levin-group models argue the other way. Travel has to come from excitability plus refractory closure, not from Vj gating.
4. **Point (3) is the GH automaton.** The travelling block and h + q < N are known. The contribution is the derivation from the kinetic Ising margins, not the travel itself.
5. **Point (4) needs exact rotation symmetry.** It also has a gentler, speed-free form (the orbit quotient). Without symmetry you need time-periodic coherent sets. And the co-moving frame does not *create* slowness; |λ| is frame-invariant.
6. **"Fires because of uptake" must be made a state condition.** For example, the cell's received current was positive at the moment it fired. A stochastic update does not label causes. Noise firings that coincide with positive current will be counted as persuaded.
7. **Haas et al. 2011 found the depression is asymmetric.** It depends on direction of use. That is a possible biological hook for the chiral part, if the owner wants one. I have not checked it beyond the abstract.

---

## 4. Is it new?

| Point | Status | Closest prior work |
|---|---|---|
| (1) pi as an excitable GH variable, opened by uptake, pi = 0 absorbing | GH and memristive CA are known; the product-form, uptake-driven opening with absorbing zero apparently new as stated | Greenberg and Hastings 1978; Adamatzky 1111.3525; Kilpatrick and Bressloff 2010; activity-driven networks 1203.5351 |
| (2) refractory = unpersuadable for a while | Known in other fields (GH refractory state; SIRS temporary immunity; post-activity chemical uncoupling) | Greenberg and Hastings 1978; Peracchia 2024; SIRS literature |
| (3) zero-noise travelling block, re-entry if h + q < N | Known (GH folklore); the derivation from kinetic Ising inequalities is routine but not found written | Greenberg and Hastings 1978; Durrett and Steif 1991 |
| (4) co-moving conjugacy Q = S⁻¹P; PCCA+ cluster of Q = travelling coherent set | Known in pieces (equivariance, symmetry reduction, coherent sets, complex PCCA+ on circular chains). Applying it to name a travelling meld is apparently new | Beyn and Thümmler 2004; Froyland 2013; Koltai et al. 2016, 2018; 2206.14537; Reuter et al. 2018 |
| (5) noise does not propagate, persuaded firing does | Apparently new as a gating rule; biologically it is played by source–sink load, not by junctions | Complex contagion (Centola and Macy 2007 [memory]); liminal-length idea [memory] |

---

## 5. Sources

PubMed records were retrieved through the PubMed tool; DOIs come from those records. Citations marked "Crossref-checked" were matched in Crossref today. arXiv records came through Emergent Mind.

**Gap junctions and bioelectricity**
- Spray DC, Harris AL, Bennett MV. 1981. Equilibrium properties of a voltage-dependent junctional conductance. J Gen Physiol 77:77–93. PMID 6259274, doi 10.1085/jgp.77.1.77.
- Harris AL. 2001. Emerging issues of connexin channels: biophysics fills the gap. Q Rev Biophys 34:325–472. PMID 11838236, doi 10.1017/s0033583501003705.
- Bukauskas FF, Verselis VK. 2004. Gap junction channel gating. Biochim Biophys Acta 1662:42–60. PMID 15033578, doi 10.1016/j.bbamem.2004.01.008.
- Vogel R, Weingart R. 1998. Mathematical model of vertebrate gap junctions derived from electrical measurements on homotypic and heterotypic channels. J Physiol. doi 10.1111/j.1469-7793.1998.177bz.x (Crossref-checked).
- Henriquez AP, Vogel R, Muller-Borer BJ, Henriquez CS, Weingart R, Cascio WE. 2001. Influence of dynamic gap junction resistance on impulse propagation in ventricular myocardium: a computer simulation study. Biophys J 81:2112–21. PMID 11566782, doi 10.1016/S0006-3495(01)75859-6.
- Lin X, Crye M, Veenstra RD. 2003. Regulation of connexin43 gap junctional conductance by ventricular action potentials. Circ Res 93:e63–73. PMID 12946947, doi 10.1161/01.RES.0000093379.61888.35.
- Brown TR, Krogh-Madsen T, Christini DJ. 2016. Illuminating myocyte-fibroblast homotypic and heterotypic gap junction dynamics using dynamic clamp. Biophys J 111:785–97. PMID 27558722, doi 10.1016/j.bpj.2016.06.042.
- Santos-Miranda A, Chen H, Chen RC, Odoko-Ishimoto M, Aoyama H, Bai D. 2020. The amino terminal domain plays an important role in transjunctional voltage-dependent gating kinetics of Cx45 gap junctions. J Mol Cell Cardiol 143:71–84. PMID 32325151, doi 10.1016/j.yjmcc.2020.04.004.
- Peracchia C. 2021. Chemical and voltage gating of gap junction channels expressed in Xenopus oocytes. Methods Mol Biol 2346:207–14. PMID 32548808, doi 10.1007/7651_2020_291.
- Peracchia C. 2024. Calcium role in gap junction channel gating: direct electrostatic or calmodulin-mediated? Int J Mol Sci 25:9789. PMID 39337278, doi 10.3390/ijms25189789.
- Haas JS, Zavala B, Landisman CE. 2011. Activity-dependent long-term depression of electrical synapses. Science 334:389–93. PMID 22021860, doi 10.1126/science.1207502.
- Haas JS, Landisman CE. 2012. Bursts modify electrical synaptic strength. Brain Res 1487:140–9. PMID 22771703, doi 10.1016/j.brainres.2012.05.061.
- Pernelle G, Nicola W, Clopath C. 2018. Gap junction plasticity as a mechanism to regulate network-wide oscillations. PLoS Comput Biol 14:e1006025. PMID 29529034, doi 10.1371/journal.pcbi.1006025, arXiv 1707.02324.
- arXiv 1009.2243 (2010). Nonlinear gap junctions enable long-distance propagation of pulsating calcium waves in astrocyte networks. Authors not verified today.
- Kucera JP, Rohr S, Rudy Y. 2002. Localization of sodium channels in intercalated disks modulates cardiac conduction. Circ Res. doi 10.1161/01.res.0000046237.54156.0a (Crossref-checked).

**Levin and colleagues**
- Levin M. 2022. Technological Approach to Mind Everywhere: an experimentally-grounded framework for understanding diverse bodies and minds. Front Syst Neurosci 16:768201. PMID 35401131, doi 10.3389/fnsys.2022.768201, arXiv 2201.10346.
- Levin M. 2019. The computational boundary of a "self": developmental bioelectricity drives multicellularity and scale-free cognition. Front Psychol 10:2688. PMID 31920779, doi 10.3389/fpsyg.2019.02688.
- Pietak A, Levin M. 2016. Exploring instructive physiological signaling with the bioelectric tissue simulation engine. Front Bioeng Biotechnol 4:55. PMID 27458581, doi 10.3389/fbioe.2016.00055.
- Pietak A, Levin M. 2017. Bioelectric gene and reaction networks: computational modelling of genetic, biochemical and bioelectrical dynamics in pattern regulation. J R Soc Interface 14:20170425. PMID 28954851, doi 10.1098/rsif.2017.0425.
- Cervera J, Pietak A, Levin M, Mafe S. 2018. Bioelectrical coupling in multicellular domains regulated by gap junctions: a conceptual approach. Bioelectrochemistry 123:45–61. PMID 29723806, doi 10.1016/j.bioelechem.2018.04.013.
- Cervera J, Meseguer S, Levin M, Mafe S. 2019. Bioelectrical model of head-tail patterning based on cell ion channels and intercellular gap junctions. Bioelectrochemistry 132:107410. PMID 31821903, doi 10.1016/j.bioelechem.2019.107410.
- Cervera J, Manzanares JA, Mafe S, Levin M. 2019. Synchronization of bioelectric oscillations in networks of nonexcitable cells: from single-cell to multicellular states. J Phys Chem B. doi 10.1021/acs.jpcb.9b01717 (OpenAlex record; not read).
- Riol A, Cervera J, Levin M, Mafe S. 2021. Cell systems bioelectricity: how different intercellular gap junctions could regionalize a multicellular aggregate. Cancers 13:5300. PMID 34771463, PMC8582473, doi 10.3390/cancers13215300.
- Manicka S, Levin M. 2022. Minimal developmental computation: a causal network approach to understand morphogenetic pattern formation. Entropy 24:107. PMID 35052133, doi 10.3390/e24010107. Found but not used.

**Excitable media and adaptive coupling** (all Crossref-checked unless stated)
- Greenberg JM, Hastings SP. 1978. Spatial patterns for discrete models of diffusion in excitable media. SIAM J Appl Math. doi 10.1137/0134040.
- Durrett R, Steif JE. 1991. Some rigorous results for the Greenberg-Hastings model. J Theor Probab. doi 10.1007/bf01259549.
- Fisch R, Gravner J, Griffeath D. 1991. Threshold-range scaling of excitable cellular automata. Stat Comput. doi 10.1007/bf01890834.
- Ermentrout GB, Edelstein-Keshet L. 1993. Cellular automata approaches to biological modeling. J Theor Biol. doi 10.1006/jtbi.1993.1007.
- Adamatzky A (author from memory). 2011. Phenomenology of retained refractoriness: on semi-memristive discrete media. arXiv 1111.3525. Not Crossref-checked.
- Pinto DJ, Ermentrout GB. 2001. Spatially structured activity in synaptically coupled neuronal networks: I. Traveling fronts and pulses. SIAM J Appl Math. doi 10.1137/s0036139900346453.
- Kilpatrick ZP, Bressloff PC. 2010. Effects of synaptic depression and adaptation on spatiotemporal dynamics of an excitatory neuronal network. Physica D. doi 10.1016/j.physd.2009.06.003.
- Bressloff PC. 2011/2012. Spatiotemporal dynamics of continuum neural fields. J Phys A 45:033001. doi 10.1088/1751-8113/45/3/033001.
- Berner R, Gross T, Kuehn C, Kurths J, Yanchuk S. 2023. Adaptive dynamical networks. Phys Rep. doi 10.1016/j.physrep.2023.08.001, arXiv 2304.05652.
- Not Crossref-checked: arXiv 1809.00573 (multi-clusters in adaptively coupled phase oscillators); 1306.4114; 1205.3072 (wandering bumps in stochastic neural fields).

**Metastability, coherent sets, symmetry** (all Crossref-checked unless stated)
- Deuflhard P, Weber M. 2005. Robust Perron cluster analysis in conformation dynamics. Linear Algebra Appl. doi 10.1016/j.laa.2004.10.026.
- Reuter B, Weber M, Fackeldey K, Röblitz S, Garcia ME. 2018. Generalized Markov state modeling method for nonequilibrium biomolecular dynamics. J Chem Theory Comput. doi 10.1021/acs.jctc.8b00079.
- Reuter B, Fackeldey K, Weber M. 2019. Generalized Markov modeling of nonreversible molecular kinetics. J Chem Phys. doi 10.1063/1.5064530.
- arXiv 2206.14537 (2022). Spectral clustering of Markov chain transition matrices with complex eigenvalues. Authors not verified today.
- arXiv 0810.1127 (2008). A robust spectral method for finding lumpings and meta stable states of non-reversible Markov chains.
- Froyland G, Santitissadeekorn N, Monahan A. 2010. Transport in time-dependent dynamical systems: finite-time coherent sets. Chaos. doi 10.1063/1.3502450.
- Froyland G. 2013. An analytic framework for identifying finite-time coherent sets in time-dependent dynamical systems. Physica D. doi 10.1016/j.physd.2013.01.013, arXiv 1210.7418.
- Koltai P, Ciccotti G, Schütte C. 2016. On metastability and Markov state models for non-stationary molecular dynamics. J Chem Phys. doi 10.1063/1.4966157.
- Koltai P, Wu H, Noé F, Schütte C. 2018. Optimal data-driven estimation of generalized Markov state models for non-equilibrium dynamics. Computation 6:22. doi 10.3390/computation6010022, arXiv 1801.04254.
- Beyn W-J, Thümmler V. 2004. Freezing solutions of equivariant evolution equations. SIAM J Appl Dyn Syst. doi 10.1137/030600515.
- Not Crossref-checked: arXiv 1405.1096 (reduction of SO(2) symmetry); 1206.5396 (Markov chains on orbits of permutation groups); 1112.4732 (quasi-stationary distributions and population processes).

**Synchrony** (Crossref-checked)
- Pecora LM, Carroll TL. 1998. Master stability functions for synchronized coupled systems. PRL. doi 10.1103/physrevlett.80.2109.
- Pecora LM, Sorrentino F, Hagerstrom AM, Murphy TE, Roy R. 2014. Cluster synchronization and isolated desynchronization in complex networks with symmetries. Nat Commun. doi 10.1038/ncomms5079.
- Abrams DM, Strogatz SH. 2004. Chimera states for coupled oscillators. PRL. doi 10.1103/physrevlett.93.174102.
- Omel'chenko OE, Wolfrum M, Laing CR. 2014. Partially coherent twisted states in arrays of coupled phase oscillators. Chaos. doi 10.1063/1.4870259.
- arXiv 2004.00699 (moving bumps in theta neuron networks); 1403.6204 (chimera review). Not Crossref-checked.

**Social analogues**
- Granell C, Gómez S, Arenas A. 2013. Dynamical interplay between awareness and epidemic spreading in multiplex networks. PRL 111:128701. doi 10.1103/physrevlett.111.128701 (Crossref-checked), arXiv 1306.4136.
- arXiv 1907.08829. Adaptive susceptibility and heterogeneity in contagion models on networks.
- arXiv 1801.07863. Opinion dynamics with varying susceptibility to persuasion.
- arXiv 1203.5351. Activity driven modeling of time varying networks.
- arXiv 1507.04062. Dynamics of social contagions with memory of non-redundant information.

**Not verified, and not relied on:** Kuramoto and Battogtokh 2002 (Crossref found no match); Fields and Levin (not searched); the end of the TAME "false memory" sentence (cut by the extraction tool).
