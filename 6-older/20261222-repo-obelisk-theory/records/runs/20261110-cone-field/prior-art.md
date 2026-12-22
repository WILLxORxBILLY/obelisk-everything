# Prior art: how a field acts on the state at a fixed place, whether the medium acts back, and what a field reveals of its source

Cone-field research, session 62d1a55c, 2026-11-10. **No tracker issue**: the brief (`brief.md` in this
folder) says Will's rules for this line of work do not use the tracker, and gives this citation line
instead. Agent-written by the sources subagent (Skyfire role). Prior art only: it can motivate a
candidate law, it adopts none and selects none. Not reviewed. Nothing committed.

The two layers being compared (the session's reading in `brief.md`, a candidate that adopts nothing):
(1) **source**: the cone's shape is fixed, and its innards (factspace) generate a field over the whole
space; (2) **response**: expressionspace is a fixed lattice of places in the cylinder, each with a state
of expression that the field acts on, and "position" is a reading of that state against the field. The
Lean candidate `theory/proofs/lean/Obelisk/ConeField.lean` (read for its header only) already encodes
innards as weighted points, a generator from innards to fields, a free response law `resp`, and a free
back-action `upd`. Where a mapping below names a Lean declaration, it refers to that header.

## How this was done, and how to read the entries

Discovery used web search (standard mode) for: Briscoe and Small on morphogen rules; Schweitzer and
Hołyst on the communication field; Hołyst, Kacperski and Schweitzer on social impact; Perdomo et al. on
performative prediction; Latané 1981 and Nowak, Szamrej and Latané 1990; Lewin's field theory and
the principle of contemporaneity; Burnes and Cooke on Lewin; nonradiating sources and inverse-source
non-uniqueness; Helmholtz and the EEG/MEG inverse problem; Manski's reflection problem; Green and
Sharpe on positional information and reaction–diffusion; Pietak and Levin on bioelectric networks;
Soros on reflexivity; Tkačik et al. on positional information; self-enhanced morphogen degradation.
Search snippets were used only to find documents. Each source cited as evidence below was opened, and
the entry says how. Labels:

- **[primary]** the source's own text, read in full or in the sections named.
- **[secondary]** a review or later paper describing someone else's work; the original is named and
  marked "not opened".
- **[tertiary]** an encyclopedia page (English Wikipedia). Used only for standard textbook results, with
  the page section named. Standard physics is often only available to me this way today because the
  open textbook I would have used (the Feynman Lectures site) was not read (see the conduct record).
- **[agent]** my own derivation, arithmetic or mapping. Every "Maps:" line is agent's.

Each entry gives the citation, **Says** (the source, with a locator), and **Maps** (mine).

---

## A. The response law: how a field changes the state at a fixed site

### A1. Physics

**A1a. Linear response and susceptibility, with memory in the kernel.** [tertiary] English Wikipedia,
"Linear response function" (revision 1310093097, last edited 7 Sept 2025), §"Mathematical definition"
and §"Kubo formula"; and "Electric susceptibility", §"Definition for linear dielectrics", §"Nonlinear
susceptibility", §"Dispersion and causality". Primary named there, not opened: Kubo, R. (1957),
*J. Phys. Soc. Japan* 12, 570–586.
Says: "the value of x(t) will depend not only on the present value of h(t), but also on past values";
x(t) = ∫₋∞ᵗ χ(t−t′) h(t′) dt′ + ⋯, the leading term of a Volterra expansion (Linear response function,
§Mathematical definition). Causality puts the poles of χ̃(ω) in the lower half-plane, giving the
Kramers–Kronig relations (§Kubo formula). For a dielectric, P = ε₀χₑE in the linear case, and in
general "a material cannot polarize instantaneously in response to an applied field", so
P(t) = ε₀∫₋∞ᵗ χₑ(t−t′)E(t′)dt′ (Electric susceptibility, §Dispersion and causality). Beyond linearity,
P = P₀ + ε₀χ⁽¹⁾E + ε₀χ⁽²⁾E² + ⋯, and "Except in ferroelectric materials, the built-in polarization is
zero, P₀ = 0" (§Nonlinear susceptibility).
Maps: the state is the local polarization; the law reads the field **value at the site only**, but
over the site's past (memory lives in the kernel χ). P₀ ≠ 0 is a state the present field does not set.
This is the simplest precedent for `resp` reading `placeValue` with a history.

**A1b. Relaxation toward the field: Debye.** [tertiary] English Wikipedia, "Debye relaxation"
(redirects to "Dielectric"), §"Debye relaxation".
Says: "the dielectric relaxation response of an ideal, noninteracting population of dipoles to an
alternating external electric field", ε̂(ω) = ε∞ + Δε/(1 + iωτ), with Δε = εₛ − ε∞ and τ "the
characteristic relaxation time of the medium".
Maps [agent]: for ωτ ≪ 1 the medium follows the field (static permittivity εₛ); for ωτ ≫ 1 it cannot
follow and the orientational part drops out (ε → ε∞), while the loss ε″ peaks near ωτ = 1. So a field
can change faster than the state can respond: the state is then always behind the field, which is a
physical precedent for a stale state that needs no special "staleness" variable.

**A1c. Relaxation plus precession: Bloch.** [tertiary] English Wikipedia, "Bloch equations", §"In the
laboratory (stationary) frame of reference" and §"Physical background". Primary named there, not
opened: Bloch, F. (1946).
Says: dMₓ/dt = γ(M×B)ₓ − Mₓ/T₂, dM_y/dt = γ(M×B)_y − M_y/T₂, dM_z/dt = γ(M×B)_z − (M_z − M₀)/T₁; "the
magnetization vector M relaxes to its equilibrium configuration while precessing around the magnetic
field"; with no relaxation, dM/dt = γM×B, Larmor precession.
Maps [agent]: for a static field, d(M·B)/dt = γ(M×B)·B = 0, so precession moves the state strongly while
leaving its component along the field unchanged; only the T₁ term moves that component, toward M₀, and
the transverse part decays on a different clock T₂. This is the cleanest physical precedent for "a cell
can be highly excited and still not update": the field drives one part of the state (the transverse,
"excited" part) without changing the part that records alignment with the field, and the two settle on
different timescales.

**A1d. Threshold and hysteresis: Stoner–Wohlfarth.** [tertiary] English Wikipedia, "Stoner–Wohlfarth
model", §"Equations", §"Hysteresis loops", §"Dependence on field direction". Primary named there, not
opened: Stoner, E. C. and Wohlfarth, E. P. (1948).
Says: energy E = K_uV sin²(φ−θ) − μ₀M_sVH cos φ (eq. 1); equilibrium where ∂η/∂φ = 0 (eq. 3), stable
where ∂²η/∂φ² > 0 (eq. 4). In a range of fields there are "two stable directions. This is the region
where hysteresis occurs"; when the field reverses "the magnetization cannot immediately jump to this new
direction because there is an energy barrier in between", and jumps only at the switching field hₛ
(eq. 5; the astroid h∥^{2/3} + h⊥^{2/3} = 1, eq. 7). "In general, the larger the angle, the more
reversible rotation occurs."
Maps: the state is which energy minimum the site sits in, plus a reversible tilt. The law reads the
field value (and its direction relative to the site's own easy axis). Memory is the choice of minimum.
Below the switching field the site is stressed and tilts, then returns: pushed hard, no switch.

**A1e. Mean field (the effective local field).** [tertiary] English Wikipedia, "Mean-field theory",
opening, §"Origins", §"Formal approach (Hamiltonian)", §"Ising model".
Says: "The main idea of MFT is to replace all interactions to any one body with an average or effective
interaction, sometimes called a molecular field"; the self-consistency equations P₀⁽ⁱ⁾ ∝ e^{−βhᵢ^MF},
with hᵢ^MF a sum over neighbours weighted by their own distributions; for the Ising model,
m = tanh(zJβm + h) (as printed on the page; the usual form is tanh(β(zJm + h))). Origins: Curie and
Weiss.
Maps: the state is a site's mean alignment; the law reads one effective field = external field plus the
neighbours' average. Here "the field" a site responds to already contains the other sites (see B1).

### A2. Developmental biology

**A2a. Wolpert's French flag: thresholds on a concentration.** [tertiary] English Wikipedia, "French
flag model", opening and §"Overview". Primary not opened: Wolpert, L. (1969), "Positional information
and the spatial pattern of cellular differentiation", *J. Theor. Biol.* 25, 1–47 (as cited by
Tkačik et al., A2b).
Says: a morphogen "acts directly on cells (not through serial induction) to produce specific cellular
responses dependent on morphogen concentration"; "high concentrations activate a "blue" gene, lower
concentrations activate a "white" gene, with "red" serving as the default state in cells below the
necessary concentration threshold".
Maps: state = which of a few discrete fates; law reads the local value only, through fixed
thresholds; no memory in the bare model.

**A2b. Positional information as decoding: position is read from the state against the profile.**
[primary] Tkačik, G., Dubuis, J. O., Petkova, M. D. and Gregor, T., "Positional information, positional
error, and read-out precision in morphogenesis: a mathematical framework", arXiv:1404.5599 (read in the
ar5iv HTML: Introduction, §II.1 including eqs. (10)–(17), §II.3.3; the journal version, *Genetics*
199(1), 39–59 (2015), is from the search summary, not opened).
Says: "cells acquire knowledge about their location by measuring local concentrations of various
form-generating molecules, called "morphogens"" (Introduction). Positional information is the mutual
information I({gᵢ}; x) = S[Pₓ(x)] − ⟨S[P(x|{gᵢ})]⟩ (eq. 10); the decoding rule is
x*({gᵢ*}) = argmax P({gᵢ*}|x) (eq. 12); the positional error obeys σₓ² ≥ 1/ℐ(x) (eq. 13), and for one
gene with small noise σₓ²(x) ≈ (dḡ/dx)⁻² σ_g²(x) (eq. 17): "the transformation of the variability in
gene expression ... into an effective variance in the position estimate ... related by slope of the
input/output relation". Single gap genes carry "substantially more than 1 bit", more than a
"decision threshold" would (§II.3).
Maps: this is the closest precedent in the whole search to "position is a reading of a state against
the field". The place is fixed (a nucleus in a row); its state is a vector of expression levels;
position is an estimate x* computed from that state against the known mean profile; and how well a
position can be read is set by the **gradient** of the profile relative to the noise. Where the profile
is flat, position is unreadable.

**A2c. Reaction–diffusion: the field is made by the cells.** [tertiary] English Wikipedia, "Turing
pattern", opening and §"Overview". Primary not opened (its host refused this session; see conduct
record): Turing, A. M. (1952), "The chemical basis of morphogenesis", *Phil. Trans. R. Soc. B* 237.
Says: patterns "arise naturally and autonomously from a homogeneous, uniform state" through "the
interplay between differential diffusion of chemical species and chemical reaction"; two diffusible
substances "able to generate a spatially periodic pattern even from a random or almost uniform initial
condition".
Maps: the state at each site is a set of concentrations; the law reads the local values and, through
diffusion, the neighbours (a Laplacian). There is no outside source: the field and the responding medium
are the same thing. In Obelisk terms this is the case where the response layer makes its own field,
which the two-layer reading does not have.

**A2d. Morphogen readout with a localized source, bistability and memory.** [primary, a review] Nie, Q.,
Qiao, L., Qiu, Y., Zhang, L. and Zhao, W., "Noise control and utility: from regulatory network to
spatial patterning", arXiv:2001.06773 (ar5iv HTML; read §3.1, §3.2 and §4; the journal is not given in
a form I could check).
Says: morphogen formation is modelled by reaction–diffusion with "a localized source", the synthesis
term given by a Heaviside step (eqs. 16–17); "The final readout of morphogen [M]signal is the signal
cells receive" (§3.1). For a genetic switch read by the morphogen: "With high or low level signal, there
is only a single state. Within a medium range of signaling level, called transition region,
bistability appears. In the transition region, the cell fate highly depends on initial gene
expressions" (§3.2).
Maps: a fixed source, a field over space, and fixed cells whose state is read through thresholds with a
bistable middle band, so the same field value gives different states depending on history. This is the
biological twin of A1d. (Back-action from the same review is in B2.)

**A2e. Levin's bioelectric fields: state set by local voltage, excitation separate from the resting
state.** [primary] Pietak, A. and Levin, M. (2016), "Exploring instructive physiological signaling with
the Bioelectric Tissue Simulation Engine", *Frontiers in Bioengineering and Biotechnology* 4:55,
doi:10.3389/fbioe.2016.00055 (Frontiers HTML; read the abstract, Introduction, §2.8–2.9, §3.1 Simulations
2 and 4, §3.2 Simulation 5, §3.3.3 Simulation 8, Discussion opening). Retained sources 16 and 17
(`theory/REFERENCES.md`) were not re-opened today.
Says: "Ion channels and electrical synapses (gap junctions) both determine, and are themselves gated
by, cellular resting potential" (abstract); "endogenous patterns of Vmem and electric fields provide
positional information and achieve long-range coordination of cell activity" (Introduction); Simulation
2 "explored resting Vmem as a dynamic systems attractor state, reaching a characteristic value even with
highly divergent initial conditions"; in Simulation 4, for cells at −70 mV "the forced depolarization
leads to the firing of four action-potential-like signals, with excitable activity ceasing with the
forced depolarization after 200 ms", whereas at −18 mV it "leads to a periodic self-excitation ... which
lasts long after the forced depolarization ceases" (§3.1, Figure 7).
Maps: the state is a resting voltage (an attractor) with a fast excitable part on top. The law reads
local voltage and voltage differences with neighbours (gap junctions), so it is local but not
single-site. Two regimes appear in one model: excitation that leaves the resting state unchanged, and
excitation that becomes a lasting new behaviour. That is the formal content of "highly excited and
still not update" versus "excited and changed".

### A3. Social science

**A3a. Lewin: behaviour is a function of the present field.** [primary, OCR text] Lewin, K. (1951),
*Field Theory in Social Science: Selected Theoretical Papers*, ed. D. Cartwright, Harper & Brothers;
read in the Internet Archive's OCR text of a Digital Library of India scan (item `dli.ernet.503983`;
rights status not checked); chapter III, "Defining the 'Field at a Given Time'" (reprinted from
*Psychological Review* 50 (1943), 292–310), pp. 44–47, and chapter "Behavior and Development as a
Function of the Total Situation", pp. 238–240.
Says: "Any behavior or any other change in a psychological field depends only upon the psychological
field at that time" (p. 45); in physical terms dx/dt = F(Sᵗ), "It does not depend, in addition, on past
or future situations" (p. 47, eq. 1); a link to a past situation is possible only when the intervening
laws of a closed system are known (pp. 47–48). "Field theory is probably best characterized as a
method" (p. 45). "Behavior (B) is a function (F) of the person (P) and of his environment (E),
B = F(P, E)"; "the state of the person (P) and that of his environment (E) are not independent of each
other ... E = F(P). The reverse is also true ... P = F(E)"; the totality is the life space, B = F(P, E)
= F(LSp), and "This function (F) is what one usually calls a law" (pp. 239–240).
Maps: the law reads the whole present field; memory is allowed only as part of the present state
(contemporaneity). For a response layer this is a methodological rule, not a law: whatever history a
place carries must be written into its present state of expression.

**A3b. Social impact theory as a field: strength, immediacy, number.** [secondary] Castellano, C.,
Fortunato, S. and Loreto, V., "Statistical physics of social dynamics", arXiv:0710.3256 (ar5iv HTML;
read §III.4; published in *Reviews of Modern Physics* 2009, volume and pages not checked). [tertiary]
English Wikipedia, "Social impact theory", §§ on the three principles, the psychosocial law and
multiplication/division of impact. Primary not opened: Latané, B. (1981), "The psychology of social
impact", *American Psychologist* 36(4), 343–356; Nowak, A., Szamrej, J. and Latané, B. (1990),
*Psychological Review* 97, 362–376.
Says (Castellano et al. §III.4): "The impact of a social group on a subject depends on the number of the
individuals in the group, on their convincing power, and on the distance from the subject";
Iᵢ = Σⱼ (pⱼ/dᵢⱼ^α)(1 − σᵢσⱼ) − Σⱼ (sⱼ/dᵢⱼ^α)(1 + σᵢσⱼ) (eq. 16), persuasive minus supportive impact; the
update σᵢ(t+1) = −sgn[σᵢ(t)Iᵢ(t) + hᵢ] (eq. 17), "a spin flips if the pressure in favor of the opinion
change overcomes the pressure to keep the current opinion"; with individual fields minority domains
"remain stationary for a very long time, then they suddenly shrink" ("staircase dynamics"). The
Wikipedia page (tertiary) gives the psychosocial law as impact proportional to a power t of the number
of sources, with a scaling constant, and impact divided among targets.
Maps: impact is a superposition over sources weighted by a decreasing function of distance, which is
exactly the form of a kernel generator (`kernelGen`). The response is a threshold on that impact, so a
site can be under large opposing impact and not flip if its supportive impact is larger.

**A3c. The strong leader on a fixed grid, with self-support and hysteresis.** [primary] Hołyst, J. A.,
Kacperski, K. and Schweitzer, F., "Phase transitions in social impact models of opinion formation",
arXiv:cond-mat/0004026 (ar5iv HTML; read §1–§2.4; *Physica A* 285(1), 199–210 (2000) per the RePEc
listing seen in search, not opened).
Says: Iᵢ = −sᵢβ − σᵢh − Σⱼ sⱼσᵢσⱼ/g(dᵢⱼ) (eq. 1), β "a so-called self-support parameter", h "an
additional (external) influence"; individuals "on the nodes of a quadratic grid" in a disc with a
"leader" at the centre; at T = 0, σᵢ(t+1) = −sign(Iᵢσᵢ) (eq. 3). Stationary states are unification or "a
circular cluster of individuals who share the opinion of the leader"; with self-support "The states
within the bands are "frozen" due to the self–support which may be regarded as an analogy of the dry
friction"; "the system shows multistability in a certain range of s_L and h. It depends on the history
which of the states is realized, so we can observe a hysteresis phenomenon" (§2.2). Noise induces the
transition from cluster to unification at a temperature T_c (§2.3).
Maps: geometrically the nearest precedent found: a fixed lattice of places, one strong source at the
centre, impact falling with distance, and the response a threshold with friction. "Frozen" states are
sites under nonzero impact that do not change. Memory is hysteresis in the source strength and the
external field.

**A3d. A communication field that agents make, that persists, and that they read.** [primary]
Schweitzer, F. and Hołyst, J. A., "Modelling collective opinion formation by means of active Brownian
particles", arXiv:adap-org/9911005 (ar5iv HTML, revised 26 Jan 2000; read §1–§3.3; *Eur. Phys. J. B*
15(4), 723–732 (2000) per the search summary, not opened).
Says: the authors list as drawbacks of social impact theory that impact is "instantaneously updated",
that "the individuals are not allowed to move", and that "no memory effects are considered" (§2). Their
field: ∂h_θ/∂t = Σᵢ sᵢ δ_{θ,θᵢ} δ(r − rᵢ) − βh_θ + D_h Δh_θ (eq. 5), with "a certain life time 1/β".
Opinion change: w(θ′|θ) = η exp{[h_θ′(rᵢ,t) − h_θ(rᵢ,t)]/T} (eq. 7), reading the two field components
at the agent's own place. Motion: drᵢ/dt = αᵢ ∂h_e/∂r|_{rᵢ} + √(2Dₙ)ξ(t) (eq. 8), "the response of the
individual to the gradient of the field", optionally only "if the absolute value of the effective field
is locally above a certain threshold h_thr" (αᵢ = Θ[|h_e| − h_thr]).
Maps: two response laws side by side: the internal state (opinion) reads the **value** at the place;
motion reads the **gradient**. For fixed places, motion is not available, but in a fixed frame it
becomes a change of occupancy (the `occ` translation in `ConeField` §4). Memory sits in the **field**, not
in the agent: an agent reacts to a field that still carries past opinions for a time 1/β, so a stale
response can come from a stale field.

### Table A

| Source | What the state is | What the law reads | Memory | Back-action | How it might map onto the two layers (agent) |
|---|---|---|---|---|---|
| Linear response, susceptibility (A1a) [tertiary] | polarization at a point | field value at the point, over its past | in the kernel χ(t−t′) | none at this order | `resp` reading `placeValue` with a history kernel |
| Debye (A1b) [tertiary] | orientational polarization | field value; relaxation time τ | lag: state trails a fast field | none | a state that is stale by physics, no version counter |
| Bloch (A1c) [tertiary] | magnetization vector | field value and direction | relaxation on two clocks T₁, T₂ | none | an "excited" part and an "aligned" part of one state |
| Stoner–Wohlfarth (A1d) [tertiary] | which minimum, plus tilt | field value vs the site's own axis | hysteresis; switching field | none | threshold response; pushed but not switched |
| Mean field (A1e) [tertiary] | mean alignment | external field + neighbours' mean | none in the static form | built in (B1) | response to field plus the lattice's own contribution |
| French flag (A2a) [tertiary] | discrete fate | local concentration via thresholds | none | none | discrete states of expression set by bands of the field |
| Positional information (A2b) [primary] | vector of expression levels | the state, against the known profile | none in the framework | none | "position" = x* decoded from state; readable only where the field has slope |
| Turing (A2c) [tertiary] | local concentrations | local values and neighbours (diffusion) | none beyond the state | the medium is the source | outside the two-layer reading: no separate source |
| Morphogen switch (A2d) [primary review] | bistable gene state | local signal level | bistable band: history decides | self-enhanced degradation (B2) | thresholds with a hysteretic middle band |
| Bioelectric (A2e) [primary] | resting Vmem + excitable part | local voltage, neighbours via gap junctions | attractors; persistent self-excitation | channels gated by the voltage they set | excitation without update vs excitation that persists |
| Lewin (A3a) [primary OCR] | life space | the whole present field | only as present state | P = F(E), E = F(P) | history must be part of the present state of expression |
| Social impact (A3b) [secondary/tertiary] | ±1 opinion | weighted sum over sources (strength, distance, number) | metastable domains | sources are agents | impact = kernel superposition; flip by threshold |
| Strong leader (A3c) [primary] | ±1 opinion on a fixed grid | leader + neighbours + external field | hysteresis; frozen states | majority can flip a weak leader (B3) | central source, fixed lattice, threshold with friction |
| Communication field (A3d) [primary] | opinion and position | opinion: field values here; motion: gradient | field lifetime 1/β (stale field) | agents generate the field | value-reading vs gradient-reading; staleness in the field |

---

## B. Back-action: the responding medium acts on the source

### B1. Physics

**B1a. Self-consistent field (Hartree).** [tertiary] English Wikipedia, "Hartree–Fock method", opening
and §"History". Primary named there, not opened: Hartree (1927/1928).
Says: "Hartree required the final field as computed from the charge distribution to be
"self-consistent" with the assumed initial field. Thus, self-consistency was a requirement of the
solution"; each particle is "subjected to the mean field created by all other particles"; the
equations are solved by iteration, the orbitals "optimized iteratively until the change in total
electronic energy falls below a predefined threshold".
Maps: the source (charge distribution) and the field are solved together, as a fixed point of
"distribution → field → distribution". This is the template for `FollowsCoupled` when the back-action is
strong: the innards would be whatever is consistent with the field they produce through the response.

**B1b. Mean-field self-consistency and lock-in.** [tertiary] "Mean-field theory" (A1e), §"Ising model":
m = tanh(zJβm + h).
Maps [agent]: with h = 0 the right side has slope βzJ at m = 0, so nonzero solutions exist exactly when
βzJ > 1. Below that the self-consistent state is unique; above it there are two ordered states and the
one reached depends on history (lock-in). The loop gain (here βzJ) decides between a unique fixed point
and multiple ones.

**B1c. The local field and runaway: Clausius–Mossotti.** [tertiary] English Wikipedia,
"Clausius–Mossotti relation", opening; "Electric susceptibility", §"Molecular polarizability".
Says: (εᵣ − 1)/(εᵣ + 2) = Nα/(3ε₀); "only if the local field equals the ambient field can we write
χₑ = Nα. Otherwise, one should find a relation between the local and the macroscopic field."
Maps [agent]: solving gives εᵣ = (1 + 2x)/(1 − x) with x = Nα/(3ε₀), which diverges as x → 1: each
induced dipole adds to the field the others feel, and when that loop gain reaches 1 the response runs
away. (The name "polarization catastrophe" is standard but is not in the pages I read.)

**B1d. Induced charges.** [tertiary] English Wikipedia, "Method of image charges", opening and
§"Reflection in a conducting plane".
Says: a charge q above a grounded plane gives the same field in z > 0 as q plus a charge −q at the
mirror point; "The total charge induced on the plane turns out to be simply −q"; the image charge "does
not actually exist, but is rather "standing in" for the surface charge densities induced".
Maps: the medium (conductor) rearranges in response to the source and its rearrangement changes the
field everywhere on the source's side. That the source then feels the image's pull is the standard
consequence; the page sections I read do not state the force, so I do not cite it from them.

**B1e. Radiation reaction.** [tertiary] English Wikipedia, "Abraham–Lorentz force", opening and the
paragraph on pre-acceleration.
Says: "the reaction force on an accelerating charged particle caused by the particle emitting
electromagnetic radiation by self-interaction ... also called the radiation reaction force, the
radiation damping force, or the self-force"; in a cyclotron it acts as "a braking action"; there are
"pathological solutions ... so-called pre-acceleration solutions".
Maps: a back-action on the source from its own radiation, without any responding medium. It bears on
Will's "it's about the radiation of the information" only as a distinct form of coupling: the source
pays for radiating, whoever receives it.

### B2. Developmental biology

**B2a. Cells that read the morphogen also degrade it.** [primary review] Nie et al. (A2d), §3.1 and
§4. Primary named there, not opened: Eldar, A., Rosin, D., Shilo, B.-Z. and Barkai, N. (2003),
"Self-enhanced ligand degradation underlies robustness of morphogen gradients", *Dev. Cell* (title as
in the review's reference list).
Says: "The self-enhanced degradation, where morphogen up-regulates its own degradation makes gradient
level insensitive to synthesis and contributes robustness" (§3.1); "Self-enhanced degradation
contributes to robust morphogen gradient formation" (§4).
Maps: negative back-action from the responding tissue onto the field. Its effect is robustness: the
field stops depending much on the source's output rate. That is also a result about question C: this
back-action makes the field reveal **less** of the source's strength.

**B2b. Bioelectric feedback and spontaneous pattern.** [primary] Pietak and Levin 2016 (A2e), abstract
and §3.3.3, Simulation 8.
Says: ion channels and gap junctions "both determine, and are themselves gated by, cellular resting
potential" (abstract); in Simulation 8 a gating ligand moves toward depolarized cells and opens a sodium
channel, so "Positive feedback results ... As voltage gradients develop between cells, GJ close, further
reinforcing the development of two regions of highly distinguished Vmem"; "it is possible for positive
feedback mechanisms to generate strong Vmem gradients" (§3.3.3); in Simulation 5 voltage-sensitive gap
junctions closed and isolated two regions of differing Vmem (§3.2.1).
Maps: positive back-action that ends in lock-in: once regions differ, their coupling closes and the
difference is held. A later paper, Pietak and Levin (2017), "Bioelectric gene and reaction networks",
*J. R. Soc. Interface* 14, reports Vmem memory and hysteresis according to a search summary; I could not
open it (its host refused), so nothing is claimed from it.

### B3. Social science

**B3a. Circular causation through the communication field.** [primary] Schweitzer and Hołyst (A3d),
§2 (Fig. 1) and §3.2–3.3.
Says: "The individuals generate the field, which in turn influences their further movement and their
opinion change. In terms of synergetics, the field plays the role of an order parameter" (§2). In the
mean-field limit κ = 2sn̄/(βT); "For κ < 2, x₊₁ = 0.5 is the only stationary solution", for κ > 2 "two
stable solutions", and which is reached "depends in a deterministic approach on the initial fraction"
(§3.2, eqs. 22–24); an external support or strong leader shifts the stationary fractions, "until above
a critical external support the supported subpopulation exists always as a majority" (abstract, §3.3).
Maps: the same loop-gain picture as B1b, now with a social reading: below a critical gain one mixed
state; above it, majority and minority, with history deciding which.

**B3b. The medium can overturn a weak source.** [primary] Hołyst et al. (A3c), §2.2.
Says: "If, on the other hand, the leader's strength is too weak, it may be impossible for him/her not
only to form a cluster but also to maintain his/her own opinion"; s_L,min = (2πR − √π − h)/β (eq. 6),
from the condition that the impact on the leader is zero.
Maps: a direct precedent for the responding layer acting on the source's own state: the lattice exerts
impact back on the central source and can flip it, unless the source is strong enough (given its
self-support).

**B3c. Lewin's mutual dependence.** [primary OCR] Lewin (A3a), p. 239: "E = F(P). The reverse is also
true ... P = F(E)".
Maps: a statement that the person and the field are mutually dependent, without a dynamical law. It
names back-action; it does not say what form it takes.

**B3d. Reflexivity (Soros).** [primary, author-hosted] Soros, G., "Fallibility, reflexivity, and the
human uncertainty principle", text posted at georgesoros.com on 13 January 2014 and headed *Journal of
Economic Methodology* (the journal issue is 20(4), 309–329 (2013) per the RePEc listing seen in search,
not opened); read §"Fallibility and reflexivity" (subsections "Reflexivity", "Lack of an independent
criterion of truth", "Self-reference", "Objective and subjective aspects of reality"), §"Philosophy of social science" subsection "The structure
of events", and §"Financial markets" subsections "Negative versus positive feedback loops" and
"Boom–bust processes".
Says: "The participants' thinking serves two functions. One is to understand the world in which we
live; I call this the cognitive function. The other is to make an impact on the world ... I call this
the manipulative function"; "In the cognitive function ... the direction of causation is from the world
to the mind. In the manipulative function ... from the mind to the world"; "The independent variable of
one function is the dependent variable of the other, thus neither function has a genuinely independent
variable – the relationship is circular or recursive"; "if there is interference from the manipulative
function, the facts no longer serve as an independent criterion". "Negative feedback brings the
participants' views and the actual situation closer together; positive feedback drives them further
apart ... a negative feedback process is self-correcting ... it may eventually lead to an equilibrium";
"a positive feedback process is self-reinforcing ... we are faced with a dynamic disequilibrium"; a boom–
bust process "is set in motion when a trend and a misconception positively reinforce each other".
Maps: the cognitive function is the response layer reading the field; the manipulative function is
back-action on the source. Soros gives a sign (negative or positive feedback) and its consequence
(equilibrium or far-from-equilibrium), but no law.

**B3e. Endogenous social effects as a reflection (Manski).** [primary, working paper] Manski, C. F.
(1991), "Identification of endogenous social effects: the reflection problem", Social Systems Research
Institute Working Paper 9127, University of Wisconsin–Madison (AgEcon Search PDF; read the abstract,
pp. 1–8). The published version, *Review of Economic Studies* 60(3), 531–542 (1993), was not opened.
Says: the linear model y = βE(y|x) + z′γ + u (eq. 1); in general E(y|x,z) = f[E(y|x), z] (eq. 5), so
E(y|x) must solve E(y|x) = ∫f[E(y|x), z]dP(z|x) (eq. 6); "E(y|x,z) provides a higher-resolution image of
the random variable y than does E(y|x). So (5) can be interpreted as saying that a higher-resolution
image varies with its reflection in a lower-resolution mirror"; "a social equilibrium exists if there is
a value of E(y|x) solving (6). If no social equilibrium exists, the reflection regression model is not
coherent" (pp. 7–8).
Maps: the individual responds to an aggregate that is itself made of the responses; the aggregate is a
fixed point. Manski's word "reflection" for this is a coincidence of vocabulary with Will's "reflection
of that projection", not a shared idea; the structural parallel (a response to an image of oneself) is
my reading.

### B4. Epistemics: predictions that change what they predict

**B4a. Performative prediction.** [primary] Perdomo, J. C., Zrnic, T., Mendler-Dünner, C. and Hardt, M.,
"Performative prediction", arXiv:2002.06673 (ar5iv HTML; read the abstract, §1, §2, §3.1–3.2 including
Definitions 2.1, 2.3, 3.1, Theorem 3.5, Proposition 3.6 and Example 3.4; published at ICML 2020 per the
arXiv comment seen in search).
Says: each deployed model θ "induces a potentially different distribution 𝒟(θ)" (§2.1); a model is
performatively stable if it minimizes expected loss on 𝒟(θ_PS), the distribution its own deployment
creates (Definition 2.3): "Performatively stable models are fixed points of risk minimization";
"Performative stability implies that the predictions are calibrated not against past outcomes, but
against the future outcomes that manifest from acting on the prediction" (abstract). 𝒟(·) is
ε-sensitive if it is ε-Lipschitz in Wasserstein distance (Definition 3.1). Theorem 3.5: with a β-jointly
smooth, γ-strongly convex loss, if ε < γ/β repeated retraining converges at a linear rate to a unique
stable point; the result is "tight": dropping any assumption allows a counterexample where retraining
diverges (Proposition 3.6), e.g. iterates "1, −1, 1, −1" (in the discussion of Proposition 3.6); a discontinuous 𝒟 can have
no stable point at all (Example 3.4).
Maps: a formal version of a "self-referential projection of truth": a projection of the facts that is
judged against the facts it helps produce. The convergence threshold ε < γ/β is the same kind of loop-
gain condition as B1b, B1c and B3a. It also adds the third failure mode, oscillation, beside lock-in
and runaway.

### Table B

| Source | What the state is | What the law reads | Memory | Back-action (form) | What the coupling implies | How it might map (agent) |
|---|---|---|---|---|---|---|
| Hartree (B1a) [tertiary] | orbitals / charge distribution | the field of all others | none | source ↔ field solved jointly | a self-consistent fixed point, found by iteration | innards as a fixed point of innards → field → state → innards |
| Mean field (B1b) [tertiary] | mean alignment | external + neighbours' field | history picks a branch | lattice contributes to the field it reads | unique if gain < 1; two ordered states (lock-in) if > 1 | the gain of `upd ∘ resp` decides uniqueness |
| Clausius–Mossotti (B1c) [tertiary] | induced dipoles | local field | none | each dipole adds to the others' field | divergence as gain → 1 (runaway) | strong positive back-action has no bounded state |
| Image charges (B1d) [tertiary] | induced surface charge | the source's field at the boundary | none | medium rearranges, alters field near source | a new field on the source's side | a responding layer that reshapes the field it reads |
| Radiation reaction (B1e) [tertiary] | the source's motion | its own emission | jerk-dependent | self-force from radiating | damping; pathological runaway/pre-acceleration | cost to the source of "radiating", independent of receivers |
| Self-enhanced degradation (B2a) [primary review] | morphogen level | local morphogen | none stated | readers degrade the signal | robustness; field insensitive to source rate | negative back-action that hides source strength |
| Bioelectric feedback (B2b) [primary] | Vmem, gap-junction state | local voltage, ligands | attractors; closed junctions | channels gated by the voltage they set | spontaneous pattern; isolated regions (lock-in) | positive back-action → held differences between places |
| Communication field (B3a) [primary] | opinion fractions | field values | field lifetime | agents make the field | bifurcation at κ = 2; majority/minority by history | as mean field, with a social reading |
| Strong leader (B3b) [primary] | leader's and others' opinions | impact | hysteresis | the lattice acts on the source | a weak source is overturned (s_L,min) | expressionspace could change the innards' own state |
| Lewin (B3c) [primary OCR] | person, environment | life space | via present state | P = F(E), E = F(P) | not specified | names mutual dependence only |
| Soros (B3d) [primary] | views; events | each other | historical, path-dependent | cognitive vs manipulative functions | negative: equilibrium possible; positive: boom–bust | sign of back-action decides settling vs disequilibrium |
| Manski (B3e) [primary WP] | individual behaviour | group mean behaviour | none | the mean is made of the responses | equilibrium must exist (eq. 6) or the model is incoherent | a response to an aggregate image of the lattice |
| Performative prediction (B4a) [primary] | model parameters | data the model induces | iterated retraining | prediction shifts the distribution | converges if ε < γ/β; else may oscillate or have no fixed point | factspace judged against facts it helps produce |

---

## C. What the field reveals of the source

### C1. Physics

**C1a. The forward problem is unique.** [tertiary] English Wikipedia, "Uniqueness theorem for Poisson's
equation", opening; "Method of image charges", opening.
Says: "for a large class of boundary conditions, the equation may have many solutions, but the gradient
of every solution is the same. In the case of electrostatics, this means that there is a unique electric
field"; "the electric potential in a volume V is uniquely determined if both the charge density
throughout the region and the value of the electric potential on all boundaries are specified".
Maps: innards plus boundary data fix the field; this is `determined` in `ConeField` §1 (with the
cone's shape as fixed data).

**C1b. Outside a symmetric body, only the total is seen.** [tertiary] English Wikipedia, "Shell
theorem", opening and §"Derivation using Gauss's law".
Says: Newton: "A spherically symmetric body affects external objects gravitationally as though all of
its mass were concentrated at a point at its center"; it "can also be used to describe the electric
field generated by a static spherically symmetric charge density"; it is "an immediate consequence of
Gauss's law".
Maps: every spherically symmetric arrangement with the same total gives the same outside field: the
outside sees one number.

**C1c. Exterior multipole moments.** [tertiary] English Wikipedia, "Multipole expansion", opening and
§§ on exterior moments and applications.
Says: the expansion "generally converges ... if the sources (e.g. charges) are localized close to the
origin and the point at which the potential is observed is far from the origin ... the coefficients ...
are called exterior multipole moments"; "The multipole moments of the nuclei report on the distribution
of charges within the nucleus".
Maps [agent]: the outside field of a bounded source is fixed by its exterior moments; two sources with
the same moments are indistinguishable from outside, and the moments report on the distribution only
partly. The `ConeField` pairing kernel is a much coarser case: there the field shows exactly a
three-component resultant (`pairGen_eq_iff`, `outside_sees_exactly_resultant`,
`one_field_three_innards`). How much the field reveals is a property of the kernel, so the choice of
generator is a substantive choice, not a technicality.

**C1d. Nonradiating sources: parts of the source that make no field outside.** [primary] "Nonradiating
sources of Maxwell's equations", arXiv:2402.10407v1 (arXiv HTML; read the abstract, §1 and the
definition in §2; authors' names did not survive my text extraction and are not given here).
Says: "surface measurements of electromagnetic fields cannot uniquely determine volume sources, mainly
because nonradiating sources are inherently present"; "Because of the presence of nonradiating sources,
the inverse source problem at a specific frequency is inherently ill-posed. Consequently, it becomes
impossible to deduce the wave source uniquely based solely on a single far-field pattern or boundary
data at a fixed frequency" (§1); a source is nonradiating "if the solution E ... is identically zero
outside of the ball B_R" (§2).
Maps: a source can have whole components that are invisible from outside. For innards that generate a
field, "what the field reveals" is the innards modulo such invisible parts.

**C1e. The MEG inverse problem: what can and cannot be recovered.** [primary] Fokas, A. S., Kurylev, Y.
and Marinakis, V., "The unique determination of neuronal currents in the brain via
magnetoencephalography", arXiv:physics/0412028 (ar5iv HTML; read the abstract and §1).
Says: "the part of the current which can be reconstructed from the measurements is precisely
determined. This actually consists of only certain moments of one of the two functions specifying the
tangential part of the current. The other function specifying the tangential part of the current as
well as the radial part of the current are completely arbitrary. However, it is also shown that with
the assumption of energy minimization, the current can be reconstructed uniquely" (abstract); "The main
difficulty with the above inverse problem is that it is not unique. This fact was already known to
Helmholtz since 1853" (§1; Helmholtz's paper not opened).
Maps: the outside field determines a precisely describable part of the inside (some moments of one
component), leaves the rest arbitrary, and a unique answer needs an added criterion (minimum energy).
That is the general shape of an answer to "what determines the properties of factspace" from outside:
the field fixes a quotient, a prior picks a representative.

**C1f. Observability.** [tertiary] English Wikipedia, "Observability", opening and §"Unobservable
subspace".
Says: "Observability is a measure of how well internal states of a system can be inferred from
knowledge of its external outputs" (introduced by Kálmán); a linear system is observable iff the
observability matrix has full rank, and "the unobservable subspace N ... is the kernel" of the output
map.
Maps: the control-theory form of C1c–C1e: what outside observation misses is a kernel, and it can be
computed for a given model.

### C2. Biology

**C2a. Decoding position is the inverse problem at the receiving end.** [primary] Tkačik et al. (A2b),
eqs. (10)–(17) and §II.1.
Says: "the same mathematical framework of positional information places precise constraints on how well
the cells can infer their positions"; "regardless of how complex the mechanistic details of the cells'
readout ... the expression level variability prevents the cells from decreasing the positional error
below" the bound (end of §II.1).
Maps: here the inference goes from field to the receiver's own place, not to the source. It still
says something for C: a place can only learn about its relation to the source what the field's slope
carries above the noise.

**C2b. Back-action that hides the source.** Nie et al. (B2a): self-enhanced degradation "makes gradient
level insensitive to synthesis".
Maps: when the responders act back, the field can be designed (by evolution, in the biology) to carry
less information about the source's strength.

### C3. Social and cognitive

**C3a. What an outside observer cannot infer about social influence (Manski).** [primary WP] Manski
(B3e), abstract and pp. 3–4 (printed page numbers).
Says (abstract; repeated on p. 3): "a researcher who does not a priori know how individuals form their reference groups cannot
infer this from data on actual behavior and cannot determine whether social effects really are
present"; the effect of reference-group behaviour "is not identified if x and z are either functionally
dependent or statistically independent"; "these drastically different perspectives are able to
persist, with no convergence, because the available data on behavior cannot readily distinguish among
alternative hypotheses" (p. 4).
Maps: an observer who sees only responses cannot tell whether the responses come from a field set by a
source or from the responders reflecting each other. For Obelisk: from expressionspace alone, "the
innards act on the lattice" and "the lattice acts on itself" may not be distinguishable.

**C3b. The minimal sufficient picture of a source seen from outside.** [primary, abstract only]
Shalizi, C. R. and Crutchfield, J. P. (2001), "Computational mechanics: pattern and prediction,
structure and simplicity", arXiv:cond-mat/9907176 (abstract page read today; retained source 84).
Says: "the causal-state representation – an ε-machine – is the minimal one consistent with accurate
prediction".
Maps: the most an outside observer can recover from a source's output is its predictive equivalence
classes, not its mechanism; two different innards with the same outputs are one causal state.

**C3c. Facts that do not serve as an independent criterion.** Soros (B3d): under the manipulative
function "the facts no longer serve as an independent criterion", while "In natural science, the outside
observer is engaged only in the cognitive function, and the facts provide a reliable criterion".
Maps: if expressionspace acts back on the innards, what an outside observer reads from the field is
partly its own doing, so the field is not an independent window on factspace.

### Table C

| Source | What the state is | What the law reads | Memory | Back-action | What the field reveals | How it might map (agent) |
|---|---|---|---|---|---|---|
| Uniqueness theorem (C1a) [tertiary] | potential | charge + boundary | none | none | forward: source → field is unique | `determined`: innards fix the field |
| Shell theorem / Gauss (C1b) [tertiary] | field outside | total enclosed | none | none | the total only, for symmetric sources | a field that shows one number |
| Multipole moments (C1c) [tertiary] | exterior field | exterior moments | none | none | the moments, not the distribution | the kernel sets how much shows (`ConeField`: a 3-component resultant) |
| Nonradiating sources (C1d) [primary] | far field | the current | none | none | nothing of the nonradiating part | invisible components of innards |
| MEG (C1e) [primary] | outside magnetic field | the current | none | none | certain moments of one component; rest arbitrary; unique only with a prior | field fixes a quotient; a prior picks one |
| Observability (C1f) [tertiary] | outputs | internal state | dynamics | none | all but the unobservable kernel | computable for any given generator |
| Positional decoding (C2a) [primary] | expression | the profile | none | none | the place's position, to σₓ ∝ noise/slope | places read only what the slope carries |
| Self-enhanced degradation (C2b) [primary review] | gradient | source + degradation | none | readers degrade | less of the source's rate | back-action can hide innards |
| Manski (C3a) [primary WP] | behaviour | group behaviour | none | reflection | social effects not identified in general | source-driven vs self-reflecting lattice may be indistinguishable |
| Shalizi–Crutchfield (C3b) [abstract] | process output | the past | causal states | none | predictive classes only | innards known only up to what they predict |
| Soros (C3c) [primary] | facts | views | historical | manipulative function | facts not an independent criterion | with back-action, the field is partly the lattice's own image |

---

## What this suggests and what it rules out (agent's weighing; nothing here is adopted)

**1. The response law comes in four families, and they can be combined.** (a) An instantaneous
function of the field value at the place (French flag, the deterministic social impact rule, static
susceptibility, Lewin's contemporaneity). (b) Relaxation toward a field-set target on a timescale
(Debye, Bloch's T₁, the rate equations of the communication-field model). (c) Thresholds with
multistability, where the same field value gives different states depending on history (Stoner–
Wohlfarth, self-support in social impact, the bistable genetic switch, the strong-leader hysteresis).
(d) Responses that read the gradient (migration in Schweitzer–Hołyst; positional decoding, where the
gradient sets how readable a place's position is). For fixed places, family (d) cannot mean moving up
the gradient; it means either occupancy changing between places (which `ConeField` §4 already shows to
be the fixed-frame picture of motion) or the gradient setting how well "position" can be read. The
`resp` parameter in `ConeField` reads the value (or value and derivative) at a place; prior art supports
both, and adds that most real laws also carry the place's own past state.

**2. "Highly excited and still not update its priors" has at least three distinct formal precedents,
and they are not the same claim.** (i) Two parts of one state on two clocks: a driven, fast part and a
slowly relaxing part that records alignment (Bloch's transverse versus longitudinal magnetization;
the excitable part versus the resting voltage in Pietak and Levin). (ii) A stressed state below a
threshold: large pressure, no switch (Stoner–Wohlfarth below the switching field; "frozen" states under
self-support, which Hołyst et al. compare to dry friction). (iii) A field acting on a part of the state
orthogonal to the part that is read (precession leaves M·B unchanged). Every precedent represents the
excitation by some quantity (a transverse component, an impact, a transient voltage); none has
excitation with no representation at all. So if this reading is pursued, the state of expression at a
place would need at least two parts, or an excitation quantity beside the state. Excitation in this
sense is not activation: by Will's rulings W-082 and W-083, activation (L2) is how strongly actors
recognize A as existential and consequential, it stays given from outside, and its relation to shape is
unspecified. Nothing here ties the two together.

**3. Memory can live in three places, and prior art uses all three.** In the response kernel (linear
response), in multistability (hysteresis), or in the field itself (the communication field's lifetime
1/β, so agents respond to a field that still carries old states). The third is worth noting next to
Will's stale-factspace hypothesis: staleness need not be a property of the place; it can be a property
of the field the place reads. Lewin's contemporaneity is compatible with all three only if the history
is carried in the present state of the place or the field.

**4. Back-action: the precedents agree that the outcome is decided by a loop gain, and they name the
regimes.** Mean field (βzJ), Clausius–Mossotti (Nα/3ε₀), the communication field (κ against 2) and
performative prediction (ε against γ/β) all have the same structure: below a threshold, one stable
self-consistent state reached from anywhere; at or above it, several states with history deciding
(lock-in), unbounded response (runaway), or no settling at all (oscillation, or no fixed point when the
map is discontinuous). Negative back-action gives robustness and can hide the source (self-enhanced
degradation); positive back-action gives spontaneous pattern and held differences (bioelectric
feedback, boom–bust). A response layer can also overturn a weak source (the strong-leader bound
s_L,min). So any candidate for Will's "reflection of that projection" would need to say which regime it
is in; leaving `upd` free, as `ConeField` does, leaves all of these open, which is the honest state.

**5. What the field reveals: the generic answer is "a quotient of the innards", and the size of the
quotient is set by the kernel.** Forward, innards determine the field (uniqueness). Backward, the
field never determines the innards except in special cases: symmetric sources show only a total;
bounded sources show only exterior moments; nonradiating parts show nothing; the MEG problem shows
certain moments of one component and leaves the rest arbitrary, and needs an added criterion
(minimum energy) to pick one answer. The `ConeField` pairing kernel sits at the coarse end (a
three-component resultant), and its theorem that no response law on any lattice can tell apart innards
with the same resultant (`expressionspace_cannot_tell`) is exactly what this literature would predict
for any response that reads only the field. Against Will's "something has to determine the properties
of the factspace", prior art offers three non-exclusive answers: the innards determine the field
(forward); the field determines only a quotient of the innards, plus a prior (backward); and, if there
is back-action, the innards are partly fixed by a self-consistency condition with expressionspace
(Hartree, Manski, Perdomo et al.), so the properties of factspace might be a fixed point of both layers
rather than of either alone. That last possibility is my inference from the pattern, not something any
source says about anything like Obelisk.

**What this rules out, as far as precedent goes.**
- A response that reads only the field cannot let expressionspace learn more about the innards than
  the field carries. Nothing in the search contradicts this; it is the shared lesson of C1 and C3.
- "Position" read from a state cannot be sharper where the field is flat: by Tkačik et al. eq. 17 the
  error grows as the slope falls. Any candidate that makes position readable everywhere needs a field
  with slope everywhere the lattice is.
- Strong positive back-action cannot be assumed to settle. Every formal precedent that settles has a
  contraction or gain condition.
- Under back-action, an outside observer cannot in general separate "the source drives the lattice"
  from "the lattice reflects itself" (Manski). If Obelisk wants these to be distinguishable, it would
  have to say how.
- An "excited but not updated" place with no quantity that records the excitation has no precedent.

**What it does not decide.** Which family of response law, which regime of back-action, which kernel,
or whether back-action exists at all. Prior art can motivate a candidate; it adopts none.

---

## Not covered, or not read

- **Not opened, and named only:** Wolpert (1969); Turing (1952) (host refused); Latané (1981) and
  Nowak, Szamrej and Latané (1990) (not openly available as far as I found); Lewin (1943) in
  *Psychological Review* (read instead as reprinted in the 1951 book); Burnes and Cooke (2013)
  (embargoed per the repository record seen in search); Kubo (1957); Bloch (1946); Stoner and
  Wohlfarth (1948); Hartree (1927/28); Helmholtz (1853); Eldar et al. (2003); Manski (1993) published
  version; Soros (2013) journal version; MacKenzie, Muniesa and Siu on performativity (in Perdomo et
  al.'s reference list); Simon (1954) and Grunberg and Modigliani (1954) on self-fulfilling election
  forecasts; Brock and Durlauf on social interactions; Gbur and Devaney–Wolf on nonradiating sources.
- **Wanted but refused this session, not retried by any route or name:** Briscoe, J. and Small, S.
  (2015), "Morphogen rules", *Development* 142(23), 3996–4009 (PMC served a browser check); Green, J. B.
  A. and Sharpe, J. (2015), "Positional information and reaction-diffusion", *Development* 142(7),
  1203–1211 (publisher refused); Pietak and Levin (2017), *J. R. Soc. Interface* (publisher refused);
  Davis, J. B. (2013) on Soros's reflexivity (CORE refused). These were the best sources for temporal
  integration in morphogen reading, for combining Wolpert and Turing, and for bioelectric hysteresis; the
  biology here is thinner than it should be because of that.
- **Not searched:** Levin's later papers on setpoints and on the "bioelectric code" beyond the 2016
  paper; Dessaud et al. on temporal adaptation to Sonic hedgehog; ferroelectric and spin-glass
  memory; Preisach models (covered in the factspace-version round); opinion-dynamics "zealot" models;
  inverse problems in social network inference beyond Manski; the psychology of "audience effects".
- The Lean module `ConeField.lean` was read for its header and declaration names only; no Lean claim
  here was checked against proofs.
- "Not found" above means not found in what I searched, not that it does not exist.

## Conduct record (web)

- Every request carried the user-agent `ClaudeCode-research-subagent/1.0 (automated literature lookup
  by an AI agent)`; no browser-style string was used. Each host's robots file was fetched and read
  before the first scripted request to it (feynmanlectures.caltech.edu, arxiv.org,
  ar5iv.labs.arxiv.org, pmc.ncbi.nlm.nih.gov, en.wikipedia.org, plato.stanford.edu,
  journals.biologists.com, royalsocietypublishing.org, www.frontiersin.org, ageconsearch.umn.edu,
  jneuroengrehab.biomedcentral.com, archive.org, www.georgesoros.com, core.ac.uk), and every URL was
  checked against it with a wildcard-aware matcher. Delays: arXiv and ar5iv 16 s (arXiv's 15 s, applied
  to its mirror too), Wikipedia 6 s, AgEcon Search 6 s, at least 4 s elsewhere. Nothing was signed into,
  no terms accepted, no corpus downloaded, nothing spent. Single documents went to the session
  scratchpad, not the repository. Nothing in the repository was written except this file.
- **Not fetched, by robots:** the Feynman Lectures site bans `ClaudeBot`, `anthropic-ai` and
  `Claude-Web` and states that accessing the site is agreement to its content signals; I treated that
  as a ban on Anthropic agents and as a terms condition, and requested nothing beyond its robots file.
  BioMed Central (`jneuroengrehab.biomedcentral.com`) disallows all paths for all agents and bans
  `anthropic-ai` and `ClaudeBot`; nothing requested beyond its robots file.
- **Refusals, final for this session, none retried by another route or name:** pmc.ncbi.nlm.nih.gov
  (HTTP 200 carrying a "Checking your browser – reCAPTCHA" page, treated as a refusal; no further PMC
  requests); royalsocietypublishing.org (403); journals.biologists.com (403); core.ac.uk (403). The
  earlier session refusal by queue.acm.org was respected (no request).
- **Lapse, recorded 2026-11-10 at about 16:40 CST.** I sent one HEAD request to `doi.org` (to resolve
  the DOI 10.1242/dev.114991) after a robots request whose response I did not check: it was a 301
  redirect with no body, and I took the empty output as an empty robots file. Checked afterwards:
  `www.doi.org/robots.txt` returns a 404 page, so no rule was broken, but the check came after the
  request rather than before. The brief limits this run to `prior-art.md`, so the lapse is recorded
  here; the lead should copy it into `RESULTS.md` if one is written.
