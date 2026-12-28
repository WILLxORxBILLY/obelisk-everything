# D4: Movement cycles. What the literature says a movement's dynamics are, and how Black Lives Matter goes round the compass

Agent-written 2026-11-08, strand D4 of research pass 5 (brief: `BRIEF.md` in this folder). The model is `THE-SPACE.md` version 8 and `PROOF-HORIZONTAL-PLANE.md`. Nothing was fitted. All numbers below are published figures, or arithmetic and closed forms computed from them and from stated parameters (`python3 -I`, standard library; the script stayed in the session scratchpad). Source marks: **full** (read in full), **section** (the relevant section was read), **abstract** (only the abstract or a summary was read), **memory** (from prior knowledge). Every citation of a paper was checked against Crossref or Semantic Scholar with `check_references` unless it is marked otherwise.

## 1. The answer

The literature does not describe a movement as an oscillator with its own period. It describes an **excitable system with memory**:
- a quiet rest state;
- an outside shock (here, a police killing on video) that tips a threshold;
- one fast excursion through a fixed sequence of phases;
- a refractory lull;
- a new baseline that is higher than the old one.

The sequence is what Tarrow, Koopmans and Downs each describe: a trigger, rapid diffusion, innovation and identity formation, demands and institutional response, then countermovement, exhaustion and institutionalisation. On the compass that sequence is one turn, outer → input → inner → output → outer. The countermovement sits at the half-turn image of the movement's output: "Blue lives matter" mirrors "Black lives matter", as Proposition 2's input/output swap would put it.

The quantitative models support this reading:
- **Thresholds and complex contagion** (Granovetter; Centola and Macy) supply the tipping.
- **Self-exciting (Hawkes) and epidemic models** give one peak per shock that decays, with no recurrence unless the shock recurs.
- **Heavy-tailed waves** (Biggs) and **punctuated equilibrium** (Baumgartner and Jones; Jones et al. 2009, leptokurtic change distributions) predict that most transitions are near zero and a few are huge. This explains why "stays put" beat every fitted rule on the 40-transition BLM record.
- **Predator–prey models.** A movement–countermovement pair with any self-limitation is a damped focus: complex eigenvalues with a negative real part. It is not a sustained cycle. I found no quantitative predator–prey fit to a movement–countermovement pair in the literature; that link is a proposal.

For Black Lives Matter, the honest model is two full excursions round the compass, 2014–2016 and 2020–2023. Each was set off by an outer event. Each laid down sediment at the material floor (state statutes, Juneteenth). Each raised the claim of systemic injustice: more facts rest on it, so it rises in height. The motion is a helix, not a circle. A closed-form result (Barato and Seifert 2017) shows that a ring of only four compass cells can carry at most about 0.16 coherent cycles per decay time. Phase, meaning where the movement is in its cycle, is therefore measurable. A recurring period is not to be expected.

## 2. Established results that bear on it

### 2a. Protest cycles and their phases

- **Tarrow 1993 (Social Science History 17(2); memory) and 1998, *Power in Movement* (memory).** A "cycle of contention" has these marks:
  - heightened conflict;
  - rapid diffusion from early risers to later joiners;
  - innovation in tactics and in "master frames";
  - organised and unorganised participation together;
  - intensified interaction between challengers and authorities.

  The cycle ends through some mix of exhaustion, radicalisation (often violence), institutionalisation, repression and facilitation. The order is trigger → diffusion → innovation and new identity → interaction with the state → demobilisation, which leaves a changed repertoire behind.
- **Koopmans 2004, "Protest in time and space", in the *Blackwell Companion to Social Movements* (memory; the volume was verified).** Waves have expansion, transformation and contraction phases. Their shape comes from the interaction of challengers with authorities and with each other (competition, radicalisation), not from any single actor.
- **Oliver and Myers 2003, in *Social Movements and Networks*, OUP (memory; verified).** Cycles of collective action emerge from simple diffusion processes plus the responses of the state and the media. A wave's rise-and-fall shape does not need a separate cause for its fall.
- **McAdam 1983 (ASR 48(6); memory; verified).** Tactical interaction is a move and countermove game. A tactical innovation raises the pace of insurgency, authorities adapt, the tactic's effect decays, and a new innovation is needed. This is a refractory mechanism: the same move does not work twice in a row.
- **Meyer and Staggenborg 1996 (AJS 101(6); memory; verified).** Countermovements arise when three things hold: the movement shows signs of success, established interests are threatened, and political allies are available to the opposition. The countermovement responds to the movement's output reaching the outside. That timing is a lag, which is what a predator–prey reading needs.
- **Downs 1972, "Up and down with ecology: the issue-attention cycle", *The Public Interest* 28 (section, via the search snippets and the Hogwood 1985 test; the five stage names were partly confirmed).** The five stages:
  1. pre-problem;
  2. alarmed discovery and euphoric enthusiasm;
  3. realising the cost of significant progress;
  4. gradual decline of intense public interest;
  5. post-problem.

  Downs adds that after the cycle an issue keeps "a higher average level of attention" than before. That is a ratchet: the system does not return to its old state.
- **Baumgartner and Jones 1993, *Agendas and Instability* (memory; the 2nd edition, 2009, was verified), and Jones et al. 2009, "A general empirical law of public budgets", AJPS 53(4) (memory; verified).** Policy change is punctuated: long stasis and rare large shifts. Distributions of change are leptokurtic, meaning many near-zero changes and fat tails.
- **Biggs 2005, "Strikes as forest fires", AJS 110(6) (memory; verified).** Strike waves have heavy-tailed size distributions, consistent with self-organised criticality, and are not a sum of independent events. **Biggs, "Size matters", Sociological Methods & Research** (memory; verified; online 2016, issue 2018) argues that protest should be measured by participants, not by event counts.

**Which phases recur, and in what order.** Every source has the same skeleton:
1. an outside trigger or opportunity;
2. fast diffusion, which is input and mobilisation;
3. a new collective identity, frame or organisation, which is inner;
4. claims on authorities: speech, demands, protest acting outward;
5. an institutional response: reform, concession or repression;
6. a countermovement or backlash;
7. contraction, with a residue that remains.

None of the sources reports a fixed period. Recurrence depends on new triggers and on opportunities that open again.

### 2b. Contagion, thresholds, self-excitation, predator–prey: their eigen-structure

- **Granovetter 1978, AJS 83(6) (memory; verified).** Each person joins once the number already acting passes their own threshold. The equilibrium is a fixed point of the cumulative threshold distribution, and small changes in that distribution can switch the outcome from nothing to everything. This is tipping, a saddle-node structure, not oscillation.
- **Centola and Macy 2007, AJS 113(3) (memory; verified).** Costly behaviours such as protest need reinforcement from several contacts (complex contagion). They spread through clustered, wide bridges, not through long weak ties. Participation therefore spreads through dense local networks: it fills the inner and input cells before it spreads outward.
- **Epidemic models of unrest.**
  - Burbeck, Raine and Stark 1978, J. Math. Sociology 6(1) (memory; verified) is the original epidemiological model of riot growth.
  - Bonnasse-Gahot et al. 2018, Scientific Reports 8:107 (memory; verified) fit a spatial SIR-type model with contagion to the 2005 French riots. The wave spreads, peaks once and decays. I could not reach their parameter values, so none are quoted.
  - Caroca et al. 2020, Chaos 30:073129 (abstract; verified) studied the 2019 Chilean unrest. A basic epidemic model gives "a single peak followed by exponential decay". The richer observed shape needs added perturbations (forcing).
  - Braha 2012, PLoS ONE 7(10) (memory; verified) reports that global civil unrest shows contagion, self-organisation and heavy tails.

  The structure shared by all of these: SIR with no replenishment of susceptibles has one peak, then decay to a new fixed point. Only with replenishment (SIRS, births, waning immunity) does it gain complex eigenvalues and damped recurrence.
- **Hawkes processes.** Hawkes 1971, Biometrika 58(1) (memory; verified). The intensity is λ(t) = μ(t) + Σ α g(t − tᵢ). With branching ratio n = α∫g < 1, each outside shock μ produces a cluster of expected size 1/(1 − n) that then decays. Near n → 1, cluster sizes become heavy-tailed, which links to Biggs. A multivariate Hawkes process is stationary when the spectral radius of its excitation matrix is below 1.
  - Mohler et al. 2011, JASA 106(493) (memory; verified) is the standard self-exciting model of crime.
  - **Lindström, Lindgren and Sainudiin 2023, DATA 2023 (SciTePress) (abstract via search; verified).** A bivariate Hawkes model of #BlackLivesMatter activity on social media and mass-media protest reports, summer 2020. Social-media activity Granger-caused the mass-media reports. That is a directed output → outer link.
- **Predator–prey (Lotka–Volterra).** The classic model u′ = u(a − bv), v′ = v(−g + du) has a centre at the coexistence point, with eigenvalues ±i√(ag). Its period is 2π/√(ag) for small orbits, and it is structurally unstable. Computed here: with self-limitation e, u′ = u(a − bv − eu), the eigenvalues at a = b = g = d = 1 are:

  | e | eigenvalues |
  |---|---|
  | 0 | ±1.00i |
  | 0.1 | −0.05 ± 0.95i |
  | 0.5 | −0.25 ± 0.66i |

  Any self-limitation makes the cycle a damped spiral. My searches found no paper that fits a Lotka–Volterra model to a movement–countermovement pair; the closest is Caroca et al., where the constant-forcing case reduces to a periodic Lotka–Volterra special case that the authors reject as unrealistic. Meyer and Staggenborg give the qualitative coupling. The predator–prey link is therefore my proposal (§3, L3), not an established result.
- **Ring Markov chains.** This is a closed form, not literature. On a ring of N cells with forward rate k, the slowest non-trivial eigenvalue is λ = k(e^(−2πi/N) − 1), so the phase advanced per e-fold of decay is |Im λ|/|Re λ| = cot(π/N):

  | N | cot(π/N) | coherent cycles per e-fold |
  |---|---|---|
  | 4 | 1.0 | 0.16 |
  | 8 | 2.4 | 0.38 |
  | 24 | 7.6 | 1.21 |

  With a backward rate as well (k_f = 1, k_b = 0.2), the 4-ring gives λ = −1.2 ± 0.8i, a ratio of 0.67. Barato and Seifert 2017, PRE 95:062409 (memory; verified) prove that oscillator coherence in Markov networks is bounded by the network's size and its driving force (affinity). Schnakenberg 1976, Rev. Mod. Phys. 48(4) (memory; verified) is the cycle-current decomposition behind "probability circulates round the loop".
- **Noisy excitable systems.** Lindner et al. 2004, Physics Reports 392 (memory; verified). Noise plus an excitable rest state gives irregular, refractory-separated excursions, and an optimal noise level gives maximal regularity (coherence resonance). This is the class the movement literature describes qualitatively.

### 2c. BLM data: which public series exist and how many observations they give

| Series | What is published (verified here) | Observations | Compass channel |
|---|---|---|---|
| Pew, support for BLM (at least somewhat) | Aug 2017 (phone, not comparable) 55%; June 4–10 2020 67% (strong 38%); Sept 8–13 2020 55% (strong 29%); Sept 13–19 2021 55%; Mar 2022 56%; Apr 10–16 2023 51% (strong 22%). Pew 2016: 65% of Black and 40% of White adults; no all-adult figure confirmed (section) | about 6 comparable national points | outer (E): the polity's stance |
| Pew, by party | Rep/lean about 40% (June 2020) → 19% (Sept 2020) → about 18% or less (2023: 82% oppose). Dem/lean 88% (Sept 2020) → 85% (2021) → 84% (2023) (section) | 3–4 points per party | outer; the split is the countermovement channel |
| Civiqs daily tracking | Since Apr 2017. Net about −5 (Aug 2017) → about +25 to +28 (June 2020) → lower afterwards (abstract, via press; exact values disputed between reports) | about 3,000 daily points, heavily smoothed | outer |
| Nationscape weekly (used by Reny and Newman 2021) | Weekly surveys of about 6,000 respondents, July 2019 to early 2021 (memory for the size; abstract for the design) | about 80 weeks | outer and inner (attitudes) |
| Crowd Counting Consortium | About 12,000 anti-racism events since May 25 2020, over 3,110 locations in about 8 months. Peak June 6 2020, with more than 700 events in more than 600 places. About 2.7 million participants as a conservative floor; a 15–26 million estimate is unverified (abstract, Harvard Ash summary) | daily since 2017, about 3,000 days | output (O): street action |
| Twitter #BlackLivesMatter (Pew) | 2020 count: 47.8 million uses May 26 – June 7 2020 (3.7 million a day) and 8.8 million on May 28. 2023 count: about 44 million tweets over 10 years, median day about 3,000, peak more than 1.2 million a day, 5.8 million first-time users May–Sept 2020 (section). The two Pew counts differ by definition (the 2020 count appears to include retweets) | daily 2013–2023; the X API is now closed | output and inner (identity uptake) |
| Freelon, McIlwain and Clark 2016 (SSRN/CMSI; memory; verified); Ince, Rojas and Davis 2017, Ethnic and Racial Studies 40(11) (memory; verified); Bonilla and Rosa 2015, American Ethnologist (memory; verified) | Hashtag networks 2014–2015 | tens of millions of tweets, one window | output and inner |
| State police legislation (NCSL) | Since May 2020: at least 30 states plus DC enacted 63 certification bills; at least 39 plus DC enacted 95 training laws; 26 states enacted 46 data and transparency bills; at least 25 plus DC limited neck restraints. The Howard Center counts about 300 reform bills (abstract) | yearly by session, 50 states × about 6 sessions | outer (policy sediment) |
| Juneteenth federal holiday | Signed June 17 2021 (memory) | 1 event | outer |
| Police killings (Mapping Police Violence; Washington Post Fatal Force) | About 1,000 a year since 2013/2015 (memory) | daily events | input (S): the trigger channel |
| Google Trends: "black lives matter", "defund the police", "blue lives matter", "back the blue" | Weekly since 2004 (memory) | about 650 weeks for 2013–2025 | input and output; countermovement |

Descriptive arithmetic on the published figures:
- Support fell 12 points in three months (June to September 2020), then held at 55% for a year, then fell to 51% by April 2023. The drop was a step followed by a plateau, not a smooth return.
- Almost the whole 2020 fall is on the Republican side: about 40 → 19, against Democrats near 88 → 84. That is polarisation, with the decline concentrated where the countermovement recruits. Reny and Newman 2021, APSR 115(4) (abstract; verified) find the protests "swiftly" lowered favourability to police and raised perceived discrimination among low-prejudice and liberal Americans only. The opinion effect sorted people along existing lines.
- Timescales after the trigger (May 25 2020):
  - hashtag peak in 3 days (May 28);
  - street peak in 12 days (June 6);
  - opinion peak at about 2 weeks (the June 4–10 survey);
  - opinion plateau within about 3.5 months;
  - laws over the 2020–2021 sessions, about 6 to 13 months;
  - Juneteenth at about 13 months;
  - rollbacks and pushback over 2021–2023 (abstract, press).

  Each quarter of the turn takes roughly 3 to 10 times longer than the one before. The cycle's phase speed is not uniform; it slows as the cycle moves outward.

### 2d. The collective mind as a dynamical system: what is measurable and what is metaphor

- **Durkheim 1912, *Les formes élémentaires* (memory).** In collective effervescence, a gathering's shared emotion renews the group's sacred representations. **Páez, Rimé, Basabe, Wlodarczyk and Zumeta 2015, JPSP 108(5) (memory; verified).** In several field studies of gatherings, perceived emotional synchrony predicted stronger collective identity and efficacy and more positive affect afterwards. **Measurable:** with a synchrony scale in surveys of participants. For BLM it is measurable only with new data.
- **Woolley et al. 2010, Science 330 (memory; verified).** A collective-intelligence factor *c* exists in small lab groups. **Measurable** for small groups; not transferable to a national movement.
- **Group-level active inference.** Kaufmann, Gupta and Taylor 2021, Entropy 23(7) (memory; verified) and Friston et al. 2024, "Federated inference and belief sharing", Neurosci. Biobehav. Rev. 156 (memory; verified). Agents with Markov blankets that share beliefs act as a higher-level inferring agent. **Mostly simulation and theory.** It supplies the form of a drift: free-energy descent toward the group's preferred state, which here would be A's balance. It supplies no measured parameter for a movement.
- **Synergy and emergence.** Rosas, Mediano, Jensen, Seth, Barrett, Carhart-Harris and Bor 2020, PLoS Comp. Biol. 16(12) e1008289 (memory; verified): the causal-emergence criterion Ψ = I(V_t; V_{t+1}) − Σ_k I(X_{k,t}; V_{t+1}) > 0 for a macro variable V. Also O-information (Rosas et al. 2019) and Hoel, Albantakis and Tononi 2013, PNAS 110(49) (memory; verified). **Measurable** on multivariate time series. Given city-level weekly protest counts as X_k and a national activation as V, Ψ > 0 would be the one operational sense in which BLM is "a collective mind": the whole predicts its own future better than the parts do. Integrated information Φ is not computable at this scale; for a movement it is **metaphor**.
- **Plural subject.** Gilbert, *On Social Facts* (1989, memory; the reference checker failed to match this book, which is real) underlies the record's "BLM as a plural subject" fact. It is the movement's inner cell.

## 3. Proposed laws, what each term means in the model, and what they predict

### 3a. The BLM cycle as passage round the compass (dates are from memory unless a source above gives them)

Loop order is E (0°) → S (270°) → I (180°) → O (90°) → E. The movement is the local system. Its outer part is the polity, police institutions, public opinion and the countermovement. Its input is what acts on it: triggering events, media coverage reaching participants, repression, and inflows of recruits. Its inner part is its identity, organisations and the frames it holds. Its output is its protest, speech and demands.

| Phase | Compass | Cycle 0 (2013) | Cycle 1 (2014–2019) | Cycle 2 (2020–2025) |
|---|---|---|---|---|
| outer event | E | Zimmerman acquittal, July 2013 | Michael Brown killed, Ferguson, Aug 9 2014 | George Floyd killed, May 25 2020 |
| input and mobilisation | E→S→I | the hashtag coined by Garza, Cullors and Tometi | Ferguson, then the Garner and grand-jury protests of Nov–Dec 2014 | the video; hashtag peak May 28 (8.8 million) |
| inner: plural subject | I | founders | chapters, the Movement for Black Lives, Campaign Zero (2015) | 5.8 million first-time hashtag users May–Sept 2020; chapters swell |
| output: speech, streets, demands | O | the slogan | street waves 2014–2016; the 2016 platform | street peak June 6 (more than 700 events a day); "defund" |
| outer change | O→E | — | local reforms; consent decrees | state laws 2020–21 (NCSL counts); Juneteenth June 2021; opinion peak 67% |
| countermovement and backlash | E→S (half-turn of O) | — | "Blue Lives Matter" (Dec 2014); Louisiana's 2016 law; Dallas, July 2016 | Republican support 40 → 19%; "back the blue"; "defund" turned against the movement; rollbacks 2021–23 |
| refractory lull and sediment | (back towards A) | — | 2017–2019 | 2023–2025; support 51% |

### 3b. Recoding the 7 facts into the new axes (all labelled estimates)

**Height.** Height is h = (number of the system's facts that rest on f at that moment) / 7, drawn as y = 2h − 1. The system is A plus the 7 facts, so f has 7 possible dependents.
- **[D] Fixed denominator.** I chose it so that height grows only when more comes to rest on a fact, not when the record adds rows.
- **The alternative,** a per-moment denominator, makes 2013 degenerate (n = 2) and moves heights when unrelated facts are added.

The "rests on" relation (would become undefined, not false, if f failed) is estimated and transitive:
- the plural subject rests on the claim;
- the speech norm rests on the claim and the plural subject;
- the statutes rest on the claim (as the movement's outcome; they are its stated rationale);
- "defund" rests on the claim and the plural subject;
- the countermovement rests on the speech norm and the plural subject (it is defined in reaction to them), on "defund" from 2020, and through these on the claim;
- Juneteenth rests on nothing in this set (its federal adoption was occasioned by 2020 but does not presuppose these facts).

**Shares.** Shares are (E, S, I, O), with x = p_E − p_I and z = p_O − p_S. I checked Reach with c = 1/2 (ρ ≤ c(1 − y)) at every moment, and it holds in all 47 cells. The old JSON's partisan halves are not a coordinate any more: who holds a fact becomes the **weight and activation** of the cloud's components, not position. Components can still carry their own shares; for example, for Republican-leaning holders the speech norm reads more as input, pressure from outside. Below are the means only.

| Fact | Moments | y | Shares E, S, I, O (estimate) | Lean ρ, θ | Reason |
|---|---|---|---|---|---|
| Systemic injustice (claim) | 2013 | −0.71 | .30 .15 .40 .15 | .10, 180° | only the founders build on it |
| | 2014–18 | −0.14 | .30 .20 .30 .20 | 0, — | the speech norm, the plural subject and the countermovement rest on it; balanced |
| | 2020-06 | +0.43 | .30 .20 .20 .30 | .14, 45° | 5 of 7 rest on it; broadcast outward |
| | 2020-09 to 2023 | +0.43 | .30–.35 .20–.25 .20–.25 .20–.25 | .10, 0° | becomes part of the polity's vocabulary |
| | 2025 | +0.43 | .30 .25 .25 .20 | .07, 315° | contested from outside |
| "Black lives matter" speech norm | 2014–18 | −0.71 | .10–.15 .10–.15 .30 .40–.50 | .29–.45, 113–121° | the movement's speech, going out |
| | 2020-06 | −0.71 | .35 .10 .10 .45 | .43, 54° | adopted by firms and the public: output reaching the outside |
| | 2020-09 to 2025 | −0.71 | drifts to .20 .20 .30 .30 | .14, 135° by 2025 | retreats inward as the outside withdraws |
| State use-of-force statutes | 2020-06 | −1 | .45 .05 .05 .45 | .57, 45° | the output-to-outer link: demands turned into law |
| | 2021 | −1 | .65 .05 .05 .25 | .63, 18° | settled into the polity |
| | 2023–25 | −1 | .65 .15–.20 .05 .10–.15 | .60, 0–351° | rollbacks press back in |
| Juneteenth holiday | 2021 → 2025 | −1 | .70 → .80, .05 → .10, .05, .20 → .05 | .67 → .75, 13° → 356° | pure outer sediment |
| BLM as a plural subject | 2013 | −1 | .05 .10 .75 .10 | .70, 180° | the inner cell; nothing yet rests on it |
| | 2014–18 | −0.43 | .05 .15–.20 .55–.60 .20 | .50–.55, 175–180° | chapters; the speech norm and the countermovement rest on it |
| | 2020-06 | −0.14 | .05 .35 .40 .20 | .38, 203° | influx of recruits: input |
| | 2021–25 | −0.14 | .15 .15–.20 .50–.60 .10–.15 | .35–.45, 186–188° | consolidates; under outside scrutiny |
| Police to be defended (countermovement) | 2014–2025 | −1 | E .35–.55, S .35–.55, I .05, O .05 | about .57, 301–329° | for the movement-system it is outside acting in: the half-turn image of O. Most input-leaning in 2020-09 (301°) |
| "Defund the police" | 2020-06 | −0.71 | .10 .10 .25 .55 | .47, 108° | the movement's demand, output |
| | 2020-09 | −0.71 | .10 .25 .25 .40 | .21, 135° | |
| | 2021 | −0.71 | .10 .35 .20 .35 | .10, 180° | |
| | 2023–25 | −0.71 | .10 .45–.50 .25 .15–.20 | .29–.38, 239–247° | the frame is turned back against the movement (input). It travels O → I → S, the reverse of the loop |

**The record's centroid** is the equal-weight mean of the existing facts at each moment. It is an estimate built from estimates.

| Moment | θ | ρ |
|---|---|---|
| 2013 | 180° | .40 |
| 2014 | 153° | .06 |
| 2016 | 191° | .06 |
| 2018 | 198° | .08 |
| 2020-06 | 49° | .15 |
| 2020-09 | 9° | .10 |
| 2021 | 2° | .19 |
| 2023 | 340° | .19 |
| 2025 | 324° | .20 |

From 2018 to 2025 the centroid travels forward round the loop, I → O → E → toward S, through about 234°. **Warning:** I coded these shares with the cycle in mind, so this trace illustrates the hypothesis; it does not test it. Only shares coded blind, or activations measured from the series in §2c, can test it.

### 3c. The activation measure

There is one activation per compass channel per week. With c_k(t) the raw count for channel k, the activation is a_k(t) = log(1 + c_k(t)) / log(1 + max_t c_k), or the rank (empirical CDF) of c_k(t) within its own series, which is robust to heavy tails. The channels:
- **S, input:** police-killing events (Mapping Police Violence) times their coverage (GDELT or Media Cloud mentions), plus Google Trends for "blue lives matter" and "back the blue" as the countermovement's pressure.
- **I, inner:** first-time hashtag users and chapter counts where available. Failing those, the Nationscape or Civiqs share who *strongly* support, taken as a share of the identity core.
- **O, output:** CCC events weighted by participants (Biggs: count people, not events), plus hashtag volume.
- **E, outer:** Civiqs net support, interpolated with Pew as the anchor, plus state bills enacted (NCSL, by session, spread across weeks).

The movement's phase is θ(t) = atan2(Σ_k a_k u_k) and its lean is ρ(t). This supplies Obelisk's L2. L3, the normalised change in the gap around the cone, is then Δθ and Δρ per week.

Sample: about 650 weeks for 2013–2025 (daily CCC from 2017 gives about 3,000 days). The Pew points (about 6) serve only as calibration anchors.

### 3d. The laws

**L1. An excitable, non-equilibrium Markov chain on compass cells** (it supports the coordinator's hypothesis, with a correction). The state is a probability vector π(t) over N sectors × height bands. It evolves as dπ/dt = π [Q₀ + μ(t) Q_S]:
- Q₀ relaxes toward the rest distribution centred on A, satisfying detailed balance with no circulation;
- Q_S is the drive injected through the input channel by triggers μ(t), with forward rates k_f > k_b along E → S → I → O → E.

The cycle is the probability current J = π_i Q_ij − π_j Q_ji ≠ 0 (Schnakenberg). Phase is the argument of the slowest complex eigenmode. **Prediction:** with the 4 compass cells as states, at most cot(π/4)/2π ≈ 0.16 coherent cycles per decay time. With finer sectors, N = 8 to 24, at most 0.38 to 1.2. So there is **no intrinsic period**. Inter-wave intervals follow the trigger statistics: 2014 → 2020 is about 6 years, with smaller pulses in 2016, 2021 and 2023. Each trigger produces at most one excursion, and the excursion has a refractory tail. The bound holds whatever the rates (Barato and Seifert).

**L2. Multivariate Hawkes excitation along the loop.** λ_k(t) = μ_k(t) + Σ_j Σ_i α_kj g_kj(t − t_i^j). Here k, j ∈ {S, I, O, E}. The excitation matrix α is expected to be dominated by its loop-ordered entries S→I, I→O, O→E, and E→S (backlash). **Prediction:**
- the spectral radius r(α) < 1, giving a stationary, decaying wave;
- n close to 1 in 2020, giving heavy-tailed cluster sizes;
- the peak lags grow outward round the loop: in 2020, 3 days → 12 days → about 2 weeks → months.

The Lindström et al. finding (social media drove mass-media protest reports) is one entry, α_{E←O} > 0. I found no published parameter values specific to BLM; ranges are not given.

**L3. Movement–countermovement as a damped predator–prey pair on antipodal cells.** u is the movement's activation on the O side and v is the countermovement's on the S side, its half-turn image:
- u′ = u(a − b v − e u) + μ(t);
- v′ = v(−g + d u).

At coexistence the eigenvalues are −e u*/2 ± i√(g d u* v* b/d − e²u*²/4). For small e that is about −e u*/2 ± i√(ag), a damped spiral with period about 2π/√(ag) and a countermovement lag of about a quarter period.

**Predictions:**
- the countermovement series peaks after the movement's: Republican support fell over June–September 2020, after the June peak;
- a second, smaller rebound of the movement is possible only if the damping e is small, and otherwise none.

The literature gives no numerical ranges for a, g or e. Meyer and Staggenborg give only the sign structure: v grows when u succeeds.

**L4. Sedimentation (the ratchet).** Each excursion deposits material outer facts (statutes, holiday) at y = −1. It also adds facts that rest on the claim, so the claim's height rises by Δh = Δ(number of dependents)/7. In the record the claim goes from −0.71 (2013) to −0.14 (2014–18) to +0.43 (2020–), and it stays put between cycles. With L1–L3 this makes the motion a helix:
- rotation in the plane, damped;
- a slow upward drift of the claim;
- accumulation at the floor.

Downs's post-problem baseline and Baumgartner and Jones's leptokurtic changes are this ratchet.

**Prediction:** the distribution of weekly changes in every channel is leptokurtic (kurtosis well above 3). Most transitions are about zero, which is why "stays put" wins on sparse moments. The 9-moment record samples mainly the quiet stretches between jumps.

## 4. How to test it on data (every fit below needs Billy's gate approval; none was run)

1. **Circulation.** Build θ(t) from the §2c series (650 weeks). Count transitions between adjacent sectors forward against backward. The null hypothesis is detailed balance, equal counts. With 8 sectors and perhaps 60 to 150 sector-crossings, a sign test detects a forward/backward ratio of about 1.7:1 or more at the 5% level. Weaker circulation is not detectable on this record.
2. **Order and lags (L2).** Fit a multivariate Hawkes or VAR model on 2013–2019 and hold out 2020–2025. Check:
   - that the loop-ordered entries of α dominate;
   - that r(α) < 1;
   - the size of the 2020 cluster against the 2014 one.

   Score against stays-put, and against a univariate Hawkes model without the loop, on the held-out weeks.
3. **Countermovement lag (L3).** Cross-correlate Google Trends for "blue lives matter" and "back the blue", the Republican-support series (Pew and Civiqs), and the movement's O activation. L3 predicts a positive lag: the countermovement follows. With about 650 weeks this is well powered for the lag's sign, but not for the period, because only two cycles are observed.
4. **Ratchet (L4).** Compute the kurtosis of the weekly changes, and check that the post-wave baseline in each channel sits above the pre-wave one (Downs). Use the 2014 and 2020 waves: only n = 2 waves, so this is descriptive only.
5. **Collective mind.** Compute Ψ (Rosas et al. 2020) with city-level weekly CCC counts as the parts and national O activation as the macro variable. Roughly 100+ cities × 400 weeks is enough to estimate it. Ψ > 0 is the one measurable sense of "collective consciousness" here.
6. **Re-scoring the 7-fact record.** Have a second coder, blind to this report, assign the shares in §3b. Compare inter-coder agreement on θ before using the record for any dynamics. Freeze the coding before scoring (S6 red-team, point 5).

## 5. What would make it wrong

- **No circulation.** Forward and backward sector transitions come out equal: detailed balance holds, the cycle is a reading imposed on the data, and L1's drive term is empty.
- **The order is not the loop's.** If opinion (E) moves before triggers and streets (S, O), or if inner identity follows output instead of preceding it, the compass order E → S → I → O is wrong for movements.
- **An intrinsic period.** Waves recur at regular intervals independent of triggers. Then the movement is a limit-cycle oscillator, not an excitable medium, and the 4-cell bound shows the cells are too coarse.
- **The countermovement leads or ignores the movement.** A zero or negative lag removes L3's predator–prey reading. Meyer and Staggenborg would then be wrong for this case.
- **Gaussian changes and no ratchet.** If baselines return to pre-wave levels, L4 fails and Downs's post-problem stage does not hold here.
- **Stays-put still wins on held-out weekly data.** Then none of L1–L3 adds predictive content at the timescale measured, and the dynamics remain decorative, as the free wave was.
- **Coding artefact.** If blind coders do not reproduce the §3b shares (for example, if their θ disagree by more than 45° on most cells), the recoding is the author's hypothesis, not a measurement.

## 6. Sources

| Source | Used for | Mark | Verified |
|---|---|---|---|
| Tarrow 1993, Social Science History 17(2):281–307 | cycle phases | memory | yes (10.2307/1171283) |
| Tarrow 1998, *Power in Movement*, CUP | cycle phases | memory | yes |
| Koopmans 2004, in *Blackwell Companion to Social Movements* | wave phases | memory | volume yes |
| Oliver and Myers 2003, in *Social Movements and Networks*, OUP | diffusion produces cycles | memory | yes |
| McAdam 1983, ASR 48(6) | tactical interaction, refractoriness | memory | yes |
| Meyer and Staggenborg 1996, AJS 101(6) | countermovement conditions | memory | yes |
| Downs 1972, The Public Interest 28 | five stages, ratchet | section (snippets) | reprint matched (1998 copy) |
| Baumgartner and Jones 1993/2009, *Agendas and Instability* | punctuated equilibrium | memory | 2nd ed. yes |
| Jones et al. 2009, AJPS 53(4) | leptokurtic change | memory | yes |
| Biggs 2005, AJS 110(6) | heavy-tailed waves | memory | yes |
| Biggs 2016/2018, Sociological Methods & Research 47(3) | count participants | memory | yes (online 2016) |
| Granovetter 1978, AJS 83(6) | thresholds | memory | yes |
| Centola and Macy 2007, AJS 113(3) | complex contagion | memory | yes |
| Burbeck, Raine and Stark 1978, J. Math. Sociol. 6(1) | epidemic riot model | memory | yes |
| Bonnasse-Gahot et al. 2018, Sci. Rep. 8:107 | SIR wave in riots | memory | yes |
| Caroca et al. 2020, Chaos 30:073129 | single peak; forcing needed | abstract | yes |
| Braha 2012, PLoS ONE 7(10) | unrest contagion | memory | yes |
| Hawkes 1971, Biometrika 58(1) | self-exciting process | memory | yes |
| Mohler et al. 2011, JASA 106(493) | self-exciting social events | memory | yes |
| Lindström, Lindgren and Sainudiin 2023, DATA 2023 | BLM Hawkes, social → mass media | abstract (search) | yes |
| Barato and Seifert 2017, PRE 95:062409 | coherence bound on Markov cycles | memory | yes |
| Schnakenberg 1976, Rev. Mod. Phys. 48(4) | cycle currents | memory | yes |
| Lindner et al. 2004, Phys. Rep. 392 | noisy excitable systems | memory | yes |
| Freelon, McIlwain and Clark 2016, CMSI/SSRN | hashtag data | memory | yes |
| Ince, Rojas and Davis 2017, ERS 40(11) | hashtag data | memory | yes |
| Bonilla and Rosa 2015, American Ethnologist 42(1) | #Ferguson | memory | yes |
| Reny and Newman 2021, APSR 115(4) (corrigendum 2022) | opinion effect sorted by prejudice and ideology | abstract | yes |
| Pew Research Center, 2016-06-27, 2020-06-10, 2020-09-16, 2021-09-27, 2023-06-14, 2023-07-12 | support and hashtag figures | section (fetched summaries) | web pages |
| Harvard Ash Center, CCC "Contours of the George Floyd uprising" | event counts, peak | abstract (search summary) | web page |
| NCSL 2022 law-enforcement legislation trends; Howard Center (via press) | state law counts | abstract (search summary) | web page |
| Civiqs tracking (via FiveThirtyeight, CSMonitor and Daily Kos reports) | daily support series | abstract; values disputed | not primary |
| Durkheim 1912 | effervescence | memory | reprint matched |
| Páez et al. 2015, JPSP 108(5) | emotional synchrony | memory | yes |
| Woolley et al. 2010, Science 330 | *c* factor | memory | yes |
| Kaufmann, Gupta and Taylor 2021, Entropy 23(7) | collective active inference | memory | yes |
| Friston et al. 2024, Neurosci. Biobehav. Rev. 156 | federated inference | memory | yes |
| Rosas et al. 2020, PLoS Comp. Biol. 16(12) e1008289 | Ψ causal emergence | memory | yes (10.1371/journal.pcbi.1008289) |
| Hoel, Albantakis and Tononi 2013, PNAS 110(49) | causal emergence | memory | yes |
| Gilbert 1989, *On Social Facts* | plural subject | memory | checker failed to match; a real book |
| Mazumder 2018, AJPS 62(4); Wasow 2020, APSR 114(3); Gillion 2013, CUP | protest effects persist and move elites (background) | memory | yes |

Not cited: one candidate reference (Lewis et al. 2012, on self-exciting models of deaths in Iraq) was not found by the checker and is left out.
