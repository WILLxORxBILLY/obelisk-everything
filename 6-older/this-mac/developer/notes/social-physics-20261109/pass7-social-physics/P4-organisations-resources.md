# P4: Organisations and resources, the slow variables between triggers (agent-written 2026-11-09)

Strand P4 of research pass 7. Question: what slow variables keep a movement going between triggers, and what laws do they follow? Covers organisational ecology, resource mobilisation, protest cycles, abeyance, spillover, formal models of mobilisation and demobilisation, and how to measure movement infrastructure. Read-only looks at BLM data on hand are reported in section 3.4. Nothing was fitted. The five held-out movements were not opened.

Search record: 16 Emergent Mind calls. They returned arXiv physics and computing work (Lang & De Sterck, Xie et al., Hawkes, threshold models) but none of the sociology classics, which are not on arXiv. Those classics were checked against OpenAlex (41 references, all found; one uncertain match, Piven & Cloward, cited from memory) and read through OpenAlex and Semantic Scholar abstracts. I read three key papers in their sections (PDFs converted to text on this machine): Oliver & Myers 2003, Madestam et al. 2013 and Lang & De Sterck 2014. Each source's reading level is marked in section 7.

---

## 1. The answer

1. **The slow state is a set of discrete organisations, not a smooth reservoir.** Each organisation is born, emits events at its own routine rate, and dies. Its main effect is to keep a floor of activity going and to raise how much a trigger produces. It is not a drive that pushes the network back over its threshold.
2. **The law that covers it is an organisational birth-death process.** Births come in pulses tied to triggers and big turnouts, and slow as density nears a carrying capacity. Deaths follow a hazard that falls with age ("liability of newness"), rises with density (competition), and rises as resources fall. Hannan & Freeman's density dependence is the template, and SMO populations follow it (Minkoff 1997; Soule & King 2008; Larson & Soule 2009).
3. **The best causal number found** is Madestam et al. 2013 (QJE). Rain on Tax Day 2009 cut Tea Party rallies by about half. Each extra 1 percentage point of the population protesting in 2009 produced:
   - 0.093 points more local organisers;
   - 0.79 points more protesters at the 2010 rallies.
   The year-on-year carry-over is real and below 1, so the process is subcritical. Protest builds organisations and future protest, but each round returns less than it got.
4. **Why the current law locks on.** A reservoir fed by protest, which then feeds a threshold cell, is bistable whenever the reservoir a fully-on movement can build, times its drive, exceeds the threshold: roughly a·κ·τ_K > θ. The pre-registered grid has κ·τ_K in the tens to thousands (κ 2 to 20, τ_K 26 to 104), so it sits far inside the lock-on region. The resource term M lowers the on-state by roughly 1/(1+c)² but cannot remove it at c ≤ 2. A small simulation confirms this (section 4.1).
5. **Real movements avoid lock-on through five mechanisms, each with evidence:**
   - **Subcritical carry-over:** each round returns less than one (Madestam's 0.79).
   - **Organisations emit at fixed routine rates or turn to non-protest tactics**, rather than turning their capacity into more protest (Staggenborg 1988; Minkoff 1999; Koopmans 1993; Andrews 2001).
   - **Births need triggers and favourable conditions**, not just ongoing protest (Minkoff 1997).
   - **Finite carrying capacities** in money and attention (Hilgartner & Bosk 1988; racial-justice grants fell about 90% from 2020 to 2023).
   - **Failure counts as much as success, and movements compete for scarce wins.** Oliver & Myers 2003 show in their own models that success tied to the level of action locks on, while success tied to change, plus symmetric failure and competition, does not.
6. **Abeyance (Taylor 1989) and spillover (Meyer & Whittier 1994) are the qualitative names for this:**
   - Abeyance is a small, committed, exclusive core that carries the movement through hostile periods at low output.
   - Spillover is that core's personnel, frames and organisations seeding the next movement.
   Neither has a published equation. Both fit as terms in the birth-death law: low-hazard survivors, and cross-movement birth terms.
7. **The current NGO measure is mostly lagged protest.** On BLM, log active organisations (8 weeks) correlates 0.94 with log events over the same 8 weeks. The organisations-per-event ratio jumps from 0.33 (2020) to 0.80 (2021) at the CCC coding break. A regression on it is in effect an autoregression on protest, which is why the plain regression beat the law.
8. **A less circular measure exists in the data on hand: "standing groups".** These are named groups that protest at least weekly; there are 51 on the BLM side. They were born in a pulse (23 first seen in 2020), stayed at 36 to 39 active each year from 2021 to 2024, and carried 35 to 41% of organisation-days in those years. That is an abeyance structure you can see, and it is the slow state to model.
9. **On whether organisations predict persistence, the evidence is real but conditional.** Organisations are where diffusion starts (Andrews & Biggs 2006: a cadre of activists, not mass membership). They shape outcomes after the peak (Andrews 2001). Earlier movements' organisational density spreads protest to new constituencies, but only under favourable politics (Minkoff 1997). None of these papers forecasts protest weeks ahead from organisational counts. That test has not been done anywhere I found.

## 2. What our approach missed

- **The slow variable was treated as a single continuous "capacity" that feeds the threshold loop.** In the literature, and in our own CCC data, it is a population of discrete organisations with births, deaths, ages and routines. 76.5% of BLM-side named organisations appear at exactly one event. A few dozen produce a third or more of all organisation-days.
- **The law has no carrying capacity on organisations and no density dependence**, the core of organisational ecology. M wears down protest but caps nothing.
- **The K→protest path was a positive-feedback drive into the loop**, with gain far above 1. The causal evidence (Madestam) puts the carry-over below 1. The sociology says organisations often turn protest into other things (lobbying, services, elections, policy work), so the fitted negative readout gain may be real, not a bug. More organisations can mean less street protest at a given level of grievance (Piven & Cloward; Staggenborg 1988; Koopmans 1993 on institutionalisation at the end of waves).
- **Organisation births were driven by output level O·M**, so ongoing protest alone keeps building organisations. Minkoff 1997 and the BLM standing-group births say births come in pulses tied to triggers and political openings.
- **Circularity: K was measured from the outcome.** Organisations named at protests exist in the data only when they protest. Newspaper-based event data also over-report organised events (Earl et al. 2004), so K partly measures what gets recorded.
- **Coding breaks were treated as nuisance windows to exclude**, not as observation-model changes. The 2021 switch from `actors` to `organizations` more than doubles organisations per event. It will show up as a burst of organisation "births", and the 2025 break as a burst of "deaths".
- **No competition between movements for the same resources** (attention, funders, activists). Hilgartner & Bosk's public-arena carrying capacity and Oliver & Myers' scarce "success" both make competition a leading mechanism for ups and downs.
- **No heterogeneity in actors and no stochastic small-number effects.** Oliver & Myers show the look of the series depends on how many independent actors are summed. A national weekly count adds up a few dozen routinised groups and thousands of one-off ones, two very different processes.

## 3. Established results

### 3.1 Organisational ecology and resource mobilisation
- **McCarthy & Zald 1977 (memory of text; verified citation).** Resource mobilisation: movements are carried by social movement organisations (SMOs) that compete within a social movement industry (SMI) and sector (SMS). They draw on conscience constituents and outside money. Supply of resources, not grievance, governs SMO numbers and growth. No equations.
- **Hannan & Freeman 1977, 1989; Hannan & Carroll 1992 (memory of the functional forms).** Density dependence. Founding rate λ(N) rises with density N at low N (legitimation) and falls at high N (competition). The usual form is λ(N) = exp(θ₁N + θ₂N²) with θ₁>0 and θ₂<0, or the "generalised" form a·N^α·exp(βN²). Mortality μ(N) is U-shaped, so the population settles at a carrying capacity. Age dependence: liability of newness (hazard falls with age).
- **Minkoff 1997, ASR (abstract).** Women's and civil rights organisations, 1955 to 1985. "Organizational density promotes the diffusion of protest." Protest stirs activism in other groups "only under favorable political conditions". So the spread of protest needs an "enduring organizational niche and political allies in power."
- **Minkoff 1999, AJS (abstract).** Changing strategy raises the risk of organisational failure, and that risk does not fade over time. Older, more formal organisations change more readily. The system drifts toward legitimacy and away from building infrastructure for future mobilisation.
- **Soule & King 2008, AJS (abstract).** Peace, women's and environmental SMOs. Competition leads organisations to specialise; specialised organisations survive less well unless the industry is concentrated. Competition between SMOs works as organisational ecology predicts.
- **Larson & Soule 2009, Mobilization (abstract).** US SMO collective action, 1965 to 1975. Strong support for legitimacy, competition and embeddedness at the level of the whole movement sector; mixed support for resources and political opportunity.
- **Walker, McCarthy & Baumgartner 2011, AJS (abstract).** Professional advocacy organisations without members have not displaced membership groups. The density of membership groups raises their founding rate: mutualism, a cross-population density term.
- **Edwards & Marullo 1995, ASR (citation and title only).** Peace-movement organisations dying as the movement declined after the Cold War: organisational mortality as the movement's slow decline.
- **Edwards & McCarthy 2004, Social Forces (abstract).** Mothers Against Drunk Driving (MADD) chapter survival. Outside patronage at founding and many weak ties help survival. Chapters that grew out of existing groups, or whose leaders already knew each other, survived less well: bloc recruitment helps a group start, not last.
- **Hedström 1994, AJS (abstract).** Swedish local union foundings, 1890 to 1940. Spatial contagion of foundings: an alternative reading of density-dependent founding, as a network process.

### 3.2 Protest cycles and their decline
- **Tarrow (memory).** Cycles of contention: rapid spread across sectors, new forms and frames, then exhaustion. The decline splits into institutionalisation and radicalisation.
- **Koopmans 1993, ASR (abstract, in French).** West German waves 1965 to 1989, compared with the Netherlands, Italy and the US. Strong similarities in how repertoires, repression and facilitation, and the organisations involved develop. External constraints (facilitation, repression, chances of success) shape three strategic options: innovation, larger turnout, or more militancy. (The earlier survey 02 recorded "moderate forms expand first, radical forms peak late.")
- **Oliver & Myers 2003, Mobilization (read in sections: models and discussion).** The most directly relevant formal work. Key results:
  - "the one certain thing we know about protest is that it always goes down after it goes up". Explaining the decline is "one of the most difficult" problems.
  - Simple diffusion, even when actors respond to changes in others' actions (their equation 1), settles to an equilibrium with oscillations around it. It "cannot alone account for" protest cycles.
  - Adaptive learning (their equation 2: p ← p + αSA(1−p) − αν(1−S)Ap) produces cycles only if failure (ν > 0) lowers the chance of acting.
  - **Lock-on, in their words:** if success depends on the total amount of prior action, "the system must evolve to a limit in which both action and success have probability 1". They remove it by making success respond to the *change* in protest, with negative effects "as strong as" positive ones.
  - Competition among five actors for a regime that rewards one at a time makes each actor dominant in turn, which looks like movement and countermovement taking turns.
  - Conclusion: dynamics are "shaped more by interactions with other actors than by processes internal to a movement", and the analysis must respect how many actors are being added together.
- **Myers 2000, AJS (abstract).** Riot diffusion 1964 to 1971. Riots are not independent events. Cities differ in their own propensity and in how readily they respond to diffusion. Diffusion runs along mass-media market networks.
- **Biggs 2005, AJS (abstract).** Strike sizes in Chicago 1881 to 1886 and Paris 1890 to 1899 follow a power law over two to three orders of magnitude, illustrated with a forest-fire model.
- **Andrews & Biggs 2006, ASR (abstract).** 1960 sit-ins, event-history analysis across Southern cities. Movement organisations mattered: "a cadre of activists rather than mass membership." Social networks between cities mattered little and news media a great deal. More likely with many college students, an independent Black community, and favourable opportunities.

### 3.3 Abeyance, spillover, exit
- **Taylor 1989, ASR (abstract).** The US women's movement, 1945 to the 1960s, did not die after 1920. "Abeyance structures" carry challengers through hostile climates. Five traits: temporality, purposive commitment, exclusiveness, centralisation, culture. They are "bridges between different upsurges of activism by the same challenging group." Rupp & Taylor 1987 is the book-length history.
- **Sawyers & Meyer 1999, Social Problems (abstract).** Abeyance has a cost. The women's movement's lower profile in the 1980s kept its identity alive but lost it policy influence (family leave, fetal protection). Their model of abeyance also includes coalition fragmentation.
- **Holland & Cable 2002 (abstract).** A local SMO (SICK, Knoxville, 18 years) went through two cycles of abeyance and resurgence driven by internal culture, not only the external climate.
- **Meyer & Whittier 1994, Social Problems (abstract).** Spillover from the women's movement into the 1980s peace movement through frames, tactics, leadership and organisational form. Four channels: organisational coalitions, overlapping movement communities, shared personnel, and changes in the wider environment.
- **Exit and burnout:**
  - Chen & Gorski 2015 (abstract): 22 activists; a "culture of martyrdom" speeds burnout.
  - Corrigall-Brown 2011 (memory): individual paths include persisting, transferring, abeyance and disengagement.
  - Fillieule 2010 (citation): an interactionist account of disengagement.
  - None of the three gives rates.
- **Repression and how movements die:**
  - Davenport 2014 (abstract): death of a movement comes from challenger and state shaping each other, from the inside and outside together.
  - Lichbach 1987 (citation): the deterrence-or-escalation puzzle; repression can lower or raise dissent.

### 3.4 Formal mobilisation models (beyond survey 02)
- **Lang & De Sterck 2014 (read in sections).** ṙ = c₁·v(r;α)·(1−r) − c₂·p(r;β)·r, with step functions for visibility v (growth only once r > 1−α) and policing p (decay only while r < β). Both r=0 and r=1 are equilibria: a revolution model built to lock on. It is a useful contrast. Regime-change cases need absorbing states; movements in democracies do not show them.
- **Kuran 1991; Lohmann 1994 (abstracts; survey 02).**
  - Kuran: hidden thresholds and preference falsification, so a cascade is a jump.
  - Lohmann: turnout as a signal that reveals hidden information. Leipzig 1989 to 1991 had five cycles and 42 demonstrations, which "died a slow death as their informational role declined". This is a decline law: protest has no reason to continue once the information it carries has been revealed. It is a demobilisation mechanism with no reservoir at all.
- **Xie et al. 2011, PRE (memory and arXiv record).** Committed minorities: past a critical committed fraction (about 10% in their binary agreement model), consensus flips quickly. This is the physics version of an abeyance core: a small, committed, unconvertible group. It acts as a zealot fraction, not as a protest generator.

### 3.5 Causal evidence that protest builds organisations (and how much)
- **Madestam, Shoag, Veuger & Yanagizawa-Drott 2013, QJE (read in sections).** Rain on Tax Day 2009:
  - It cut attendance by about 51% (mean of sources) to 58% (highest report).
  - Rain-free counties had 0.0077 points more of their population as local organisers, about 13% above the mean of 0.058%.
  - Per protester: +1 point protesting gives +0.093 points of organisers.
  - In 2010, rain-free counties had 0.065 points more protesting, about double the 2010 mean of 0.070%.
  - Per protester: +1 point in 2009 gives **+0.79 points in 2010**.
  - Nationally: 25,000 to 46,000 extra organisers and 170,000 to 310,000 extra 2010 protesters from 440,000 to 810,000 protesters in 2009.
  - The authors' reading: protests change "citizens' social contexts in ways such that a movement for political change persists autonomously."

  This is the one quasi-experimental estimate of the K-building rate and of the carry-over to the next cycle. The carry-over is below 1 per year.
- **Gose & Skocpol 2019 (abstract).** Thousands of grassroots groups formed after the 2016 election through friendships and social media, and lasted by moving into electoral and party work, not street protest.

### 3.6 Resources and carrying capacities
- **Hilgartner & Bosk 1988, AJS (abstract).** Public attention is scarce. Growth is limited by "finite carrying capacities" of public arenas, competition, and the need for continued drama. The tension produces successive waves.
- **BLM-era funding (web pages; numbers as reported, not checked against Candid's raw data).**
  - Philanthropic Initiative for Racial Equity, *Derailed* (Candid data): grants using the term "racial justice" fell from $926M (382 grants or pledges, 2020) to $86.29M (303, 2023), a 90% drop.
  - Funding for grassroots racial-justice organising never exceeded $900M in a year and fell to about $500M in 2023.
  - Candid/ABFE (2026 press): the rise went mostly to Black-led organisations with over $1M in expenses (2020 to 2022), then fell in 2023. Small organisations saw little change.
  - So the resource M is concentrated in a few organisations and decays over 2 to 3 years, not 26 weeks.

### 3.7 Read-only looks at BLM data on hand (descriptive, no fitting)
Scripts in my scratchpad. Sources: `persistence/ngo_weekly.csv`, and the CCC raw files with the BLM rule (valence 0 or 1). Figures:

| Look | Result |
|---|---|
| log distinct organisations vs log events, same week | r = 0.956; log-log slope 0.93 |
| log active organisations over 8 weeks vs log events over the same 8 weeks | r = 0.944; residual sd 0.50 vs raw sd 1.51, so about 89% of the variance is shared |
| organisations per event by year | 0.70, 0.32, 0.59, **0.33 (2020), 0.80 (2021)**, 0.90, 1.07, 1.22, 1.15: a step at the 2021 coding break |
| distinct named organisations 2017 to 2025 | 11,163; 76.5% seen at one event; 10.7% span 52 weeks or more |
| organisations first seen 25 May to 31 Jul 2020 (n 1,572) still seen on or after 2021 / 2022 / 2023 / 2024 | 13.1% / 8.0% / 6.2% / 3.9% |
| organisations first seen before 25 May 2020 (n 661), same years | 15.7% / 12.0% / 10.4% / 5.0% |
| "standing groups" (50+ events, median gap 7 days or less) | 51; first seen: 23 in 2020, 12 in 2021, 5/4/2 in 2022 to 2024; active per year 2021 to 2024: 38, 36, 39, 36; 23 in 2025 |
| standing-group share of BLM-side organisation-days | 0.22 (2020), 0.36, 0.41, 0.37, 0.35, 0.59 (2025) |
| "veteran" organisations (first seen 26 weeks or more earlier) active in a week, vs log events | r = 0.69, against 0.85 for all organisations: less circular |
| mean BLM-side events per week by year | 8.6, 16.0, 12.9, 271.7, 124.5, 86.4, 88.8, 70.4, 26.8 |

Readings:
- (a) The NGO regressor is close to lagged protest.
- (b) After 2020, BLM sat on a plateau of about 70 to 90 events a week for four years, and much of it came from a few dozen groups holding daily or weekly vigils. Examples: "The Valley of Change", a median gap of 1 day over 2,036 events from June 2020 to Dec 2025; "Solidarity Bucksport", weekly from 2020 to 2025.
- (c) Organisations born in the surge die over a few years; standing groups die much more slowly.
- (d) Both coding breaks line up with jumps (births in 2021, deaths and drops in 2025), so part of the plateau's edges may be measurement.

## 4. The laws proposed

### 4.1 Why the current law locks on (closed form plus check)
Reduce it to one threshold cell with a reservoir: p = f(aK + s), K̇ = κp − K/τ, with f sigmoid with threshold θ and saturating at 1. Fixed points solve K = κτ·f(aK).
- If aκτ·max f′ > 1, there are three fixed points: off, unstable, and on with K_on ≈ κτ.
- So any trigger that pushes K past the unstable point locks the movement on for good. On-state output then depends only on a·κ·τ, not on the trigger.

Add M (τ_M Ṁ = 1 − M − c·p·M). The on-state becomes K*·M* with M* = 1/(1 + c·p). Lock-on remains whenever aκτ/(1+c)² > θ, roughly; for c ≤ 2 that only divides by 9 at most.

Check, with stated parameters (my scratchpad `lockon.py`): a = 2, θ = 1, gain 8, κ = 0.2, τ = 52; triggers of 1, 2 or 4 weeks.

| Law | Outcome |
|---|---|
| (A) reservoir only | locks at p = 1.00 for a 2- or 4-week trigger |
| (B) with a logistic cap of 0.6 | still locks at 0.71 for a 4-week trigger |
| (C) with M, c = 2, τ_M = 26 | still locks at about 1.00 |
| (E) linear and subcritical: rate = 0.05 + 0.5K + s, K̇ = (0.8/(0.5·52))·rate − K/52 | spikes, then falls fast to a raised plateau that decays with time constant τ/(1−G) = 260 weeks; no lock-on |

A carrying capacity or depletion only lowers the on-state. **Only a loop gain below 1 everywhere removes lock-on**, along with births tied to change rather than level (Oliver & Myers).

### 4.2 The proposed slow law: organisational birth-death with a subcritical link to protest
State: a set of live organisations i, each with age aᵢ and routine rate ρᵢ (0 for one-off groups, about 1 per week or more for standing groups); a resource pool R shared across movements; event intensity λ(t).

1. **Event intensity (fast):**
   λ(t) = μ₀ + Σ_{i live} ρᵢ + Σ_k h(t − T_k)·S_k·(1 + b·N(T_k)) + Σ_{j<t} g(t − t_j)
   - μ₀: unorganised baseline.
   - Σρᵢ: the routine floor (abeyance output).
   - h: trigger response kernel; S_k: trigger size.
   - b·N: organisations raise how much a trigger produces (Andrews & Biggs; Minkoff 1997). N is the number of live organisations.
   - g: self-excitation, with branching ratio n_g < 1 (other strands).
2. **Births:**
   B(t) = φ·ΔP(t)·ψ(N)·r(R), where:
   - ΔP is the **surge** in participation above its recent baseline, not the level (Oliver & Myers' change rule; Minkoff's pulses).
   - ψ(N) = N^α·exp(−βN²) (Hannan & Carroll; legitimation and then competition).
   - r(R) rises with free resources.
   - Madestam fixes the order of magnitude: about 0.09 organisers per protester in a quiet first year.
3. **Deaths:**
   hazard μᵢ = μ₀·aᵢ^(−γ)·exp(δN)·(R₀/R)^ε, with:
   - γ > 0: liability of newness;
   - δ > 0: competition;
   - ε > 0: starvation as resources fall.

   Standing groups have a separate, much lower baseline hazard. Taylor's exclusive, committed core is the low-hazard class.
4. **Resources:**
   Ṙ = inflow(t) − Σ_movements use, with inflow pulsed by triggers and decaying over 1 to 3 years (the funding numbers). R is shared, so movements compete (Hilgartner & Bosk; Oliver & Myers). Spillover enters as cross-movement terms in ψ and b (Minkoff 1997; Meyer & Whittier; Walker et al. mutualism).
5. **Loop gain condition:**
   G = (organisations born per extra event) × (expected lifetime events per organisation, including the b-multiplier on future triggers) < 1.
   Madestam's year-on-year 0.79 is a direct estimate of G on one movement and one cycle.

### 4.3 What the law predicts
- **Post-trigger shape:** two parts. A fast decay in weeks (attention and self-excitation), then a plateau carried by live routinised groups, decaying with the organisational survival curve: hazard falling with age, so slower than exponential. Not a single exponential and no lock-on. BLM 2020 to 2024 fits this shape descriptively.
- **Plateau height** ∝ organisations born in the surge, sublinear in surge size (competition), and larger when resources are high at the trigger.
- **Births bunch in trigger waves and fall off sharply after them**: 23 of 51 standing groups are first seen in 2020. Some of the 2021 births are probably the coding break.
- **The routine floor does not respond to triggers; organised capacity raises how much triggers produce.** So the same trigger after a long run of organisation-building yields a bigger response: the testable "standing" effect.
- **Across movements:** founding per unit surge falls as density nears carrying capacity; movements sharing a resource pool alternate in prominence.
- **Organisations can lower street protest.** Ageing, more formal organisations move to non-protest tactics (Staggenborg; Minkoff 1999), so b can fall with age. A negative relation between K and later protest is allowed.

### 4.4 Where it sits in the cone model
- **K does not belong on the loop E→S→I→O→E as a drive.** At most it is (i) an additive source on O (the routine floor, Σρᵢ) and (ii) a multiplicative gain on S's response to triggers (1 + bN).
- **Abeyance is "standing" without output:** the cone kept open at low activation by a few low-hazard units.
- **A (attention)** enters through births (surge) and the trigger kernel, not as a constant drive.
- **The countermovement cell C** fits as a competing population drawing on its own resources, with rewards rationed in turn (Oliver & Myers' competition model).
- **The five-cell continuous network does not represent discrete organisational births and deaths.** To keep the cone language, cell I should become a population (counts by age class), not one activation.

## 5. How to test it on the data on hand

- **Observable** (weekly; BLM for design, the four earlier movements for development; the five held-out movements untouched until a new pre-registration). Split CCC movement events into:
  - (a) standing-group events;
  - (b) other named-organisation events;
  - (c) events with no named organisation.

  Definitions use only data before the forecast origin. A standing group has 50 or more events in total, a median gap of 7 days or less over the prior 26 weeks, and a sighting in the last 8 weeks.
- **Slow state measures, from least to most circular:**
  1. Organisation events in the independent chronology (`dynamics-test/chronology/organisation.csv`: foundings, finance, leadership). No CCC involved.
  2. Births as first appearances of a name: an event, dated, counted once.
  3. The count of live standing groups at the origin.
  4. Veteran organisations active.
  5. The current active-organisations-over-8-weeks measure.

  Report every forecast with each measure, so circularity is visible.
- **Non-circular outcome:** forecast (b)+(c), events by groups outside the slow state, from measures 1 to 3. Forecast (a) separately with a survival model (a sanity check: it should be close to mechanical).
- **Likelihood and scoring:** negative-binomial weekly counts; logarithmic score and the continuous ranked probability score (CRPS) over weeks +1 to +12 and +13 to +52 (the plateau lives at the longer horizon). Use proper scores, not mean squared error on logs.
- **Baselines:**
  - stays-put;
  - per-lag regression B2;
  - negative-binomial AR(1) on own counts;
  - self-excitation plus trigger kernel without N.

  The law must beat the AR(1) to show organisations add anything beyond lagged protest.
- **Organisation-level test:** survival of named organisations. Each organisation is one unit: 11,163 on BLM, of which 51 are standing groups. The hazard should fall with age, rise with same-movement density, and differ by cohort (surge-born vs quiet-born). Censoring rules are fixed in advance, and the 2021 and 2025 coding breaks enter as observation-model changes. Do not drop them silently: births in the first 8 weeks after 2021-01-01 and deaths in the last 8 weeks before 2025-01-01 get a declared adjustment, or are reported both with and without.
- **Unit of generalisation:** the movement. Use a hierarchical model with movement-level φ, γ, δ, b drawn from shared priors. The claim "organisations carry persistence" generalises only if b > 0 and the plateau-from-births relation hold in most movements under a pre-registered rule.
- **Sample sizes:**
  - BLM: about 470 weekly origins; 31 episodes; about 2,233 dated organisation cohorts (pre- and post-Floyd as above); 51 standing groups.
  - The four earlier movements add their own; I have not counted them.
  - Episodes are few, so the organisation-level survival test has the most power.
- **Natural experiment (needs a download, so needs Billy's yes):** Madestam's design on CCC. Rain at trigger-day events (CCC has latitude, longitude and date) as an instrument for turnout, then the count of organisations born and of standing groups 6 to 24 months later. This is the one design that measures the K-building rate without circularity.
- **What a pre-registration fixes in advance:**
  - all definitions above (standing group, alive, veteran, births, coding-break handling);
  - the forms of h, g, ψ and the hazard;
  - the horizons and scores;
  - the baselines;
  - the rule for generalisation across movements;
  - the claim that loop gain G < 1, and how it is estimated (organisation births per extra event × mean lifetime output).

## 6. What would make it wrong
- Standing-group or birth measures add no skill over a negative-binomial AR(1) for non-standing events, at either horizon. Then organisations only mark protest and carry no persistence of their own.
- The plateau after a big trigger is as strong in events with no named organisation (c) as in organised ones. Then persistence is attention or culture, not organisations.
- Estimated loop gain G ≥ 1 in some period (organisation births per event × lifetime output). Then lock-on is real and the subcritical claim fails.
- Births follow the protest *level* smoothly rather than surges and trigger pulses, against Minkoff and Oliver & Myers.
- Organisational hazard does not fall with age and does not rise with density. Then ecology's laws do not hold for these groups.
- The plateau's edges (the 2021 births, the 2025 deaths) disappear once coding-break adjustments are applied. Then the "abeyance structure" seen in the data is partly an artefact of CCC's organiser field.
- Across movements, the level of organisational density predicts nothing about later persistence once trigger size is controlled. Organisations would then be an effect, not a cause, as the critics of resource mobilisation argue.

## 7. Sources

| Source | What it gives here | Read |
|---|---|---|
| McCarthy & Zald 1977, AJS, doi:10.1086/226464 | SMO, SMI, SMS; resources govern SMOs | memory (citation verified) |
| Hannan & Freeman 1977, AJS, doi:10.1086/226424; 1989, Harvard, doi:10.4159/9780674038288 | population ecology, inertia, selection | abstract (1977); memory |
| Hannan & Carroll 1992, OUP, doi:10.1093/oso/9780195071917.001.0001 | density-dependence functional forms | memory |
| Minkoff 1997, ASR, doi:10.2307/2657360 | density promotes protest diffusion; favourable politics needed | abstract |
| Minkoff 1999, AJS, doi:10.1086/210220 | strategic change raises failure; legitimacy vs infrastructure | abstract |
| Soule & King 2008, AJS, doi:10.1086/587152 | competition, specialisation, survival in three SMIs | abstract |
| Larson & Soule 2009, Mobilization, doi:10.17813/maiq.14.3.h67h423m0864672h | sector-level legitimacy and competition drive SMO action | abstract |
| Walker, McCarthy & Baumgartner 2011, AJS, doi:10.1086/655753 | mutualism: membership-group density raises professional-group founding | abstract |
| Edwards & Marullo 1995, ASR, doi:10.2307/2096432 | peace-movement organisation mortality in decline | title and citation only |
| Edwards & McCarthy 2004, Social Forces, doi:10.1353/sof.2005.0009 | MADD chapter survival; patronage, weak ties | abstract |
| Hedström 1994, AJS, doi:10.1086/230408 | spatial contagion of union foundings | abstract |
| Koopmans 1993, ASR, doi:10.2307/2096279; Koopmans 2004/2007 chapter, doi:10.1002/9780470999103.ch2 | wave dynamics; facilitation and repression | abstract (French); citation |
| Oliver & Myers 2003, Mobilization, doi:10.17813/maiq.8.1.d618751h524473u7 | formal cycle models; the lock-on and its fixes | sections (models, competition, conclusion) |
| Myers & Oliver 2008, Dyn. Asymmetric Conflict, doi:10.1080/17467580802616947 | opposing-forces diffusion model | citation |
| Myers 1997, ASR, doi:10.2307/2657454; Myers 2000, AJS, doi:10.1086/303110 | riot hazard, diffusion through media networks | abstract |
| Biggs 2005, AJS, doi:10.1086/427675; Biggs 2003, Theory & Society, doi:10.1023/a:1023905019461 | power-law strike sizes; positive feedback | abstract; citation |
| Andrews & Biggs 2006, ASR, doi:10.1177/000312240607100503 | organisations (cadre) and media drive sit-in diffusion | abstract |
| Andrews 2001, ASR, doi:10.1177/000312240106600105 | movement infrastructure model | abstract |
| Andrews, Ganz et al. 2010, AJS, doi:10.1086/649060 | committed activists and capacity drive effectiveness | abstract |
| Taylor 1989, ASR, doi:10.2307/2117752; Rupp & Taylor 1987/88, doi:10.2307/1901715 | abeyance structures, five traits | abstract; citation |
| Sawyers & Meyer 1999, Social Problems, doi:10.2307/3097252 | the costs of abeyance | abstract |
| Holland & Cable 2002, Sociological Focus, doi:10.1080/00380237.2002.10570705 | local abeyance and resurgence cycles | abstract |
| Meyer & Whittier 1994, Social Problems, doi:10.2307/3096934 | spillover, four channels | abstract |
| Meyer & Staggenborg 1996, AJS, doi:10.1086/230869 | countermovements | citation (survey 02) |
| Staggenborg 1988, ASR, doi:10.2307/2095851 | professionalisation sustains, moderates | memory |
| Piven & Cloward 1977, *Poor People's Movements* | organisation dampens disruption | memory (citation uncertain in OpenAlex) |
| Lohmann 1994, World Politics, doi:10.2307/2950679 | informational cascade; decline once information is revealed | abstract |
| Kuran 1991, World Politics, doi:10.2307/2010422 | preference falsification | abstract (survey 02) |
| Granovetter 1978, AJS, doi:10.1086/226707 | threshold model | citation |
| Lang & De Sterck 2014, Math. Soc. Sci., doi:10.1016/j.mathsocsci.2014.01.004 (arXiv 1210.1841) | bistable revolution ODE | sections (model) |
| Xie et al. 2011, PRE, doi:10.1103/physreve.84.011130 (arXiv 1102.3931) | committed-minority tipping | memory and arXiv record |
| Madestam et al. 2013, QJE, doi:10.1093/qje/qjt021 | causal protest→organisers; 0.79 carry-over | sections (results V.A, Table IV text, conclusion) |
| Gose & Skocpol 2019, Mobilization, doi:10.17813/1086-671x-24-3-293 | post-2016 grassroots groups persist through electoral work | abstract |
| Hilgartner & Bosk 1988, AJS, doi:10.1086/228951 | carrying capacity of public arenas | abstract |
| Davenport 2014, CUP, doi:10.1017/cbo9781139649728 | how movements die: coevolution with the state | abstract |
| Lichbach 1987, JCR, doi:10.1177/0022002787031002003 | repression: deterrence or escalation | citation |
| Chen & Gorski 2015, J. Human Rights Practice, doi:10.1093/jhuman/huv011 | activist burnout | abstract |
| Corrigall-Brown 2011, Stanford, doi:10.1515/9780804778190; Fillieule 2010, doi:10.1080/14742830903442436 | participation paths, disengagement | memory; citation |
| Earl, Martin, McCarthy & Soule 2004, Ann. Rev. Soc., doi:10.1146/annurev.soc.30.012703.110603 | newspaper event-data selection biases | memory |
| Olzak & Uhrig 2001, ASR, doi:10.1177/000312240106600504; Zald & McCarthy 1979/80 | tactical niche overlap; SMI competition | citation |
| Fisher et al. 2019, Science Advances, doi:10.1126/sciadv.aaw5461 | contemporary US protest data (CCC context) | citation |
| PRE, *Derailed* (racialequity.org/derailed), Candid data | racial-justice funding: $926M (2020) to $86M (2023) by grant term; grassroots about $500M (2023) | web page |
| Candid/ABFE press (candid.org/press/new-report-details-lack-of-support-for-black-led-nonprofits) | rise went to large Black-led organisations; decline in 2023 | search summary only |
| BLM CCC data on hand (`persistence/ngo_weekly.csv`, `dynamics-test/ml_pipeline/raw/ccc/*`) | section 3.7 figures | read-only computation, BLM rows only |
