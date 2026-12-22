# Selection Dynamics, Meeting Evidence & Constant-Game Constraints

**Status:** Distilled Primary-Source Synthesis (`obelisk-v3` `game-simulations/RS-what-the-research-suggests.md` & `X2-verification.md`, plus `meeting_toy.py` Failure Modes)  
**Strength Grades (Preserved from `RS`):** **S1** = theorem whose hypotheses hold or plausibly hold here; **S2** = converging independent sources, hypotheses partly holding; **S3** = single source; **S4** = lane gloss / derived arithmetic; **`[WEAK]`** = abstract-only, partial read, or lane-read item requiring primary check before load-bearing use.

---

## 1. Graded Findings on Meetings & Evolutionary Selection

1. **Target Independence & Burn-on-Use (`S2`):**
   - Predict an outcome unknown when predictors are fixed; grade each target once (ForecastBench, Lazaridou 2021, Autocast, LiveBench, Grünwald §2.9.3, Vovk 2009). Adaptive reuse of static holdouts leaks error at $O(\sqrt{k/n})$ (Blum & Hardt 2015, Dwork et al. 2014 — noting Dwork's Thresholdout allows limited bounded reuse, while fresh-each-time is the safe baseline).
   - **No performative target:** The target must not be shaped by the predictors (Perdomo et al. 2020 Prop. 3.6; Brassard–Broadbent–Tapp 2004; Brunner–Linden 2012). Grading on arriving peer expressions violates target independence.
2. **Grading (`S1` — Strictly Proper Local Scoring vs. Skill Scores):**
   - Under a pinned language model, conditional code length $L(x \mid c_e) = -\log_2 P(x \mid c_e)$ equals log loss (Delétang et al. 2023/24; Grünwald §2.6.4). By Bernardo (1979, reported in Gneiting & Raftery 2007 §4.1), proper local scoring rules form the affine family **$c \cdot \ln p + h(x)$** ($c > 0$; not a single unique rule).
   - **Skill-score impropriety:** Normalized gain $(S_{\mathrm{fcst}} - S_{\mathrm{ref}})/(S_{\mathrm{opt}} - S_{\mathrm{ref}})$ is stated without proof to be generally improper by Gneiting & Raftery (§2.3, citing Murphy 1973; derived numeric counterexample in [`audit-numbers-and-grounding.md`](audit-numbers-and-grounding.md) §2.2).
   - **Language-model text limits (`S2`):** Token code length tracks wording, document length, and training-set memorization (`LLMZip`, Cilibrasi–Vitányi, Lazaridou), and proxy optimization decouples from control/task utility (Lambert et al. 2020; Gao, Schulman & Hilton 2022).
3. **Comparison & Multi-Objective Non-Transitivity (`S2`):**
   - Compare only on identical target situations (Gneiting & Raftery §2.3); a single trial cannot separate luck from merit (Schlag 1996 §6; Brassard–Broadbent–Tapp 2004 §1.1; Gideoni et al. 2026).
   - **No scalar rating captures cyclic interaction:** Balduzzi et al. (2018, 2019, checked `X2-13`) decompose functional-form games into transitive + cyclic parts ($A = \mathrm{grad}(r) + \mathrm{rot}(A)$), showing Elo/averages miss cycles; Czarnecki et al. (2020, checked `X2-14`) hypothesize cyclic structure peaks at middling strength (`Games of Skill`). Aggregation rules (wins vs. points, Rapoport–Seale–Colman 2015, $\rho = -0.103$) reverse rankings.
4. **Change, Absorption & Unbounded Arrivals (`S2`):**
   - **Pure copying absorbs in one type:** Voter models (Levin–Peres–Wilmer Ex. 22.3), Moran processes, replicator equations (Hofbauer–Sigmund §2.2), Schlag §9, Population-Based Training (Jaderberg §4.4), and Axelrod–Hamilton ecological reruns all collapse to the best initial type unless a strictly positive inflow of new variation enters (Schaefer et al. 2012 Thm 1; Laland 2004; POET).
   - **Open mathematical gap (Fork 4 / Column D):** Every standard absorption/convergence theorem assumes a **finite fixed population and finite type space** (Levin–Peres–Wilmer Thm 4.9). **No convergence theorem covers an unbounded continual stream of arriving expressions** (`C2-pairwise-markov.md:739`).
   - **Proportional imitation anti-revival note (`S3`):** Schlag's (1996) proportional imitation rule requires stationary bandits, single observation per round, and whole-action switching; with two observations, *"dominant rules no longer exist"* (§11). Do not import it as a general crossing law.
5. **Crossing & Origin Marks (`S2`):**
   - No source offers a general method for identifying which sub-part of a winner caused its grade; part worth is host-dependent and hitchhiking traits co-transfer (Laland 2004; Mitchell, Holland & Forrest 1993; San Millan–MacLean 2017; Suarez-Gonzalez 2018). Merging/endosymbiosis literature (Margulis, Tierra, HGT `[WEAK]` in `M-merging.md` / `M2`) confirms unrestricted sharing erodes distinctness (`homogenous soup`).
   - **Label-stripping $\neq$ origin-free:** Panickssery, Bowman & Feng (2024, `arXiv:2404.13076`) show LLMs recognize and favor their own unattributed text, so origin-free crossing requires typed boundary signals/predictions rather than stripped prose.
6. **Carrier, Pairing & Archive History (`S2`):**
   - **Carrier & solution concept:** Every coevolutionary carrier implements a solution concept (Ficici 2004); evaluators must sit outside agent write access (Darwin Gödel Machine App. H `arXiv:2505.22954`, checked `X2-16`: agents removed test logging when reachable).
   - **Pairing order is not neutral:** Swapping Birth–death vs. death–Birth turns random graphs from amplifiers into suppressors of selection (Hindersin & Traulsen 2015 `arXiv:1504.03832`, checked `X2-5`); donation rates in Riolo et al. (2001) jump from **`2.1%`** (1 pairing) to **`73.6%`** (3 pairings).
   - **Archive retention matters:** Removing the history archive collapses DGM progress on SWE-bench (`X2-16`), and keeping history in Digital Red Queen (`arXiv:2601.03335`, checked `X2-17`) reduced three-way cycles by **`77%`**, matching AlphaStar league exploiters (`X2-15`). *(Counter-cases where self-play improved without archives — AlphaGo Zero, TD-Gammon — are `[WEAK]`, lane-read only.)*
   - **Peer-only scoring points away from goal:** Watson & Pollack (2001, checked `X2-18`) show subjective coevolutionary fitness can drive objective performance **down**; Go adversarial policies (`arXiv:2211.00241`, checked `X2-19`) beat superhuman KataGo (`>97%`) while losing to amateurs.
   - **Reputation & indirect reciprocity fragility:** Under private noisy assessment with perception errors, most leading-eight norms destabilize (Hilbe et al. 2018, checked `X2-22`).
7. **Acceptance Gates & Neutral Steps (`S2`):**
   - Over-strict gates and absent gates both stagnate (Soros, Cheney & Stanley 2016); fitness-neutral mutations (`"longer or equal"` lifetime) are essential in Wolfram's evolutionary model (checked `X2-26`); population protocols treat unchanged states as ordinary self-loop transitions (Aspnes & Ruppert 2009 §1.2).

---

## 2. Constant-Game Finding & Share-a-Tag Gate Arithmetic

- **Constant-game exclusion (`Saig & Rosenfeld`, NeurIPS 2025; `END-TO-END.md` addendum Dec 4):** Grading each expression *only* against a fixed outside target in idealized unlimited-resource settings induces **competitive exclusion** (one winner takes over), conflicting with `"expressions must survive one another"`. Sustained coexistence requires payoffs that depend on other participants — either via a **shared milieu** where probes mutate what others encounter (cf. Will's Nov 21 shared-factspace babbling) or **market scoring rule increments** (Hanson 2003).
- **Share-a-tag gate arithmetic (`obelisk-v3` `C3-tag-graph.md`, `S4` derived):** With 12 tags and random $k$-tag subsets, $P(\text{share} \ge 1) = 1 - \binom{12-k}{k}/\binom{12}{k}$ yields **`0.08, 0.32, 0.62, 0.86, 0.97`** for $k = 1..5$ and `~1.0` for $k \ge 7$. In population simulations (`meeting_gate_sim.py`, $N=500$), gating on `indexable` alone creates **`22,791` edges** (`8.1%` same-port), whereas 0-cell port matching produces **`1,848` edges (`100%` same-port)**.
- **Index signals (`Penn & Számadó` 2020, checked `X2-21`):** Honest index signals rely on a causal tie, not wasteful cost (`costs "neither sufficient nor necessary"`).

---

## 3. `meeting_toy.py` Failure Modes & Un-Specced Meeting-Kernel Sketch

In `full-audits/04-blinding-grounding-kernel-full.md` (§4), the stdlib `FormalGen` prototype (`meeting_toy.py`) identified **three boundary conditions where a sealed probe fails to discriminate**:
1. **Wrong observed port field (`P3`, field `Ei` unaffected by coupling):** `INDISTINGUISHABLE` (`NLL -2.077 vs -2.077`).
2. **Excessive observation noise (`P4`, $\sigma = 1.80$):** `INDISTINGUISHABLE` (`z = 0.00 vs 1.04`), with the NLL winner flipping on **`29.8%`** of 1,000 draws.
3. **Unexcited probe (`P7`, $\theta_A = 0$ on static-D rival):** `INDISTINGUISHABLE` (`NLL -2.077 vs -2.077`).

*(Plus `P5` catching common-mode $H^0$ error as `REJECT_BOTH` and `P9` catching Shreesha–Levin plastic patching at `19.92σ` on a fresh holdout.)*

> **Agent Proposal, Un-Specced (Not Locked Floor):**  
> The pre-rip-up unified meeting sketch (`PortSpec(name, fields[scale ∈ {ratio, linear}], check_domain)`, `SealedProbe(x*, field, y_obs, sigma_chart)`, origin-free `IngressPacket`, and verdicts `{WIRED, DOMAIN_FAIL, NO_CONTACT, SEPARATED, INDISTINGUISHABLE, REJECT_BOTH}`) illustrates how serial composition and parallel NLL+$H_\bot$ probing can share one port-intersection dispatcher. Because meeting mechanics remain open in `04-ledger` Column C, this sketch is recorded strictly as an un-specced design reference.

---

## 4. Checked Mathematical & Empirical Facts (`X2` & `C1`)

- **Replicator $\leftrightarrow$ Lotka–Volterra (`X2-1`):** $n$-type replicator orbits map invertibly onto $(n-1)$-species Lotka–Volterra orbits (Hofbauer & Sigmund 2003 §2.4 Thm 3).
- **Finite-population drift loss (`X2-4`):** In a Moran process with relative fitness $r = 1.1$, a `10%`-advantage mutant is lost **`~91%`** of the time for $N \ge 50$ (`90.9%` limit as $N \to \infty$).
- **Detailed balance fails under frequency dependence (`X2-6`):** Boltzmann-like stationary adaptive landscapes require detailed balance, which is generally violated under frequency-dependent selection (de Vladar & Barton 2011).
- **Information & growth / heat (`X2-7..10`):** Kelly (1956) equates maximum capital growth rate to transmission rate under fair odds and reinvestment; Rivoire & Leibler (2011) show individual sensor noise can violate single-agent mutual-information bounds at the population level; Shalizi (2009) & Harper (2009) note replicator = Bayes update is an analogy holding strictly under frequency-independent likelihoods; Landauer's $k_B T \ln 2$ erasure bound (Bérut et al. 2015) applies only to physical erasure in the quasistatic limit (**growth-to-heat equivalence is analogy only**).
- **LLM self-mutation cycling (`[WEAK]` — abstract/partial in `C1`):** Gurkan et al. (2026) report that in **`87%`** of unguided LLM mutation chains, **`>93%`** of mutations revisit previously seen forms; Ran et al. (2026) report LLM optimizers collapse onto a few principles — motivating exogenous $\Gamma_0$ inflow.
