# Sweep 7: many valleys, scales and critical points (C3, C5, E2, with E6)

Agent-written 2026-11-11 by the `skyfire` agent, a subagent of the worker session on branch `claude/activation-l2-answer-0de6a4`. **Tracker: pending** (no issue exists yet; the owner started this by his own word). Nothing here is adopted, nothing is recommended, no law of change is put to anyone as a choice, and no other system is said to be Obelisk. Nothing here is read as activation or as its measure. "Activation", "switch-on" and "critical" in the sources below are the sources' words for units or patterns turning on. They are not Will's activation. This is research on mathematics for the theory, not advice on trading or investment. No claim is made about any market.

**Commit read.** Records C-040 to C-047 were read with `git show "claude/session-e13cf057-20261111:theory/conjectures/<name>.md"` at `13bbce4b79d07f8d6c68b7dc786b1f45d339f445`. The Lean structure `Response` was read from `theory/proofs/lean/Obelisk/SurfaceLoop.lean` at the same commit. Also read: `brief.md` and `QUEUE.md` in this folder; `records/runs/20261111-surface-questions/sweep-memory.md` sections B, C and G; `records/runs/20261111-surface-questions/interactions.md` sections 1 to 5; and `records/runs/20261111-surface-questions/FINDINGS.md` sections 1 to 6. Those findings were written against an earlier commit (`49b1d6c8`).

**How the sources were read.** The fetch tool returns a summary of a page, not its raw text. Every locator below (section, equation) is the one the summary reported. It should be re-read at the original before anything rests on it. Depths: ABSTRACT (from the search API only), PART (sections named), FULL (none here).

**Scratch arithmetic.** I ran one scratch script (`.../scratchpad/s7calc/fold.py`, outside the repository). It re-solved the worked example of `interactions.md` §1 over a range of gains and checked two elementary limits. That is arithmetic on a model, not an experiment on data. It is cited where used as "my check".

---

## 0. Sources opened

| # | arXiv | Title | Depth | Locators read |
|---|---|---|---|---|
| S1 | 0705.0010 | Critical phenomena in complex networks | PART | §II.2, §II.7, §III.1; §VI intro (Eq. 55); §VI.1.1 (Eqs. 63–66); §VI.3 (Eq. 84, Table 1, Fig. 24; Eqs. 89–90); §VI.3.4; §VI.5 (Eqs. 96–97, 100); §VI.5.2; random-field part (Eq. 113); §IX.2. Read in three passes. |
| S2 | 1301.2141 | Curie-Weiss magnet: a simple model of phase transition | PART | §§1–6, 8 and the Appendix, as summarised: Eqs. 22, 29, 31–34, 39–45, 61, 62 |
| S3 | 1707.00520 | Lectures on the Ising and Potts models on the hypercubic lattice | PART | §1.1.1–1.1.2, Exercise 1, the summary table, the §4 and §5 headings (first 100k characters only) |
| S4 | 1712.04628 | Balance and Frustration in Signed Networks | PART | definitions of balance, L(G) and F(G); complexity; the binary-programming method; the international-relations case; fullerenes; the biological networks remark |
| S5 | 1008.4844 | Mean field theory of spin glasses (lecture notes) | PART | §I.1, I.4, I.5, I.6; §II.1.1–II.1.7 (Eqs. 42, 45); §II.2.1 (Eqs. 55–61); first 100k characters only |
| S6 | 1112.1375 | Renormalization Group: Applications in Statistical Physics | PART | §2.2–2.6, 3.3, 4.1–4.2 (first 100k characters) |
| S7 | 1305.6700 | Early warning signals: The charted and uncharted territories | PART | all sections, as summarised |
| S8 | 1006.2010 | Prediction accuracy and sloppiness of log-periodic functions | PART | the function, the sloppiness analysis, the AR(1) test, the conclusions |
| S9 | 1008.0022 | Predicting criticality and dynamic range in complex networks | ABSTRACT | |
| S10 | 1909.12107 | Critical properties of the Ising model in hyperbolic space | ABSTRACT | |
| S11 | 1005.3378 | Phase Transition of the Ising model on a Hyperbolic Lattice | ABSTRACT | |
| S12 | 1003.2569 | Nature of the spin-glass phase at experimental length scales | ABSTRACT | |
| S13 | 1408.0438 | Evidence against a mean field description of short-range spin glasses | ABSTRACT | |
| S14 | 1002.0612 | Memory and rejuvenation in a spin glass | ABSTRACT | |
| S15 | 1803.02264 | Aging rate of spin glasses from simulations matches experiments | ABSTRACT | |
| S16 | 1204.6231 | Quantifying Limits to Detection of Early Warning for Critical Transitions | ABSTRACT | |
| S17 | 1210.1204 | Early Warning Signals and the Prosecutor's Fallacy | ABSTRACT | |
| S18 | 1908.08973 | No evidence for critical slowing down prior to human epileptic seizures | ABSTRACT | |
| S19 | 1803.09293 | Accelerated seismic release without critical failure in acoustic emissions of compressed nanoporous materials | ABSTRACT | |
| S20 | 1802.03096 | State transition graphs in hysteresis models with return point memory: I | ABSTRACT | |
| S21 | 1702.03092 | Real Space Migdal-Kadanoff Renormalisation of Glassy Systems | ABSTRACT | |
| S22 | 2411.16979 | Energy landscape analysis based on the Ising model: Tutorial review | ABSTRACT | |
| S23 | 1104.0591 | Emergent multistability and frustration in phase-repulsive networks of oscillators | ABSTRACT | |
| S24 | 1012.1213 | Analytical calculation of fragmentation transitions in adaptive networks | ABSTRACT | |
| S25 | 1809.05140 | Balance in signed networks | ABSTRACT | |

Also used, from files already on record (their sources were not re-opened here): Soulé 2003 and Richard & Comet 2011 on Thomas's rules; Keim et al. 2019 on memory in matter; and Bernstein 2007 on lag against hysteresis. All are as recorded in `sweep-memory.md` B, C and G1.

---

## 1. C5: Phase transitions in general, and the Ising picture

### 1.1 What the method is (sources)

**The model.** On a graph, each site carries a spin of +1 or −1. Each pair is coupled by J ≥ 0 (ferromagnetic), and there may be an outside field h. The Gibbs measure at inverse temperature β weights each configuration by exp(−βH). The order parameter is the spontaneous magnetisation: the mean spin left when the field is switched off after the volume has gone to infinity. The critical value β_c is the infimum of the β at which spontaneous magnetisation occurs (S3 §1.1.1–1.1.2).

**Dimension and range.**
- With nearest-neighbour coupling on a line there is no transition at any finite temperature: β_c = +∞ (S3, Exercise 1).
- On trees with no loops, ferromagnetic order "occurs only at zero temperature", and transitions are "often impossible" on perfect trees (S1 §III.1, §II.7).
- In d ≥ 2, discrete-spin models are expected to order at large β, and this can often be proved (S3 §1.1). The Peierls argument itself was not in the part read.
- Infinite range: the Curie–Weiss model couples every pair with J/N. Its self-consistency equation is y = tanh(Ky + h), with K = J/θ (S2 Eq. 22). The critical point is K = 1, i.e. θ_c = J (S2 Eq. 29).
- Long-range coupling on a line (strength falling as 1/r²) is said to allow a transition. I recall that result (Dyson; Thouless). The search found titles on it, but **none was opened**, so it is marked "recalled".

**Mean field and the exponents.**
- Simple mean-field theory on a graph of mean degree z₁ gives T_MF = J·z₁, with order-parameter exponent β = 1/2 and susceptibility exponent 1 (S1 §VI, Eq. 55).
- The Bethe–Peierls treatment is exact on tree-like graphs. On a regular Bethe lattice with branching B, the critical point is B·tanh(β_c J) = 1. It tends to mean field as the degree grows (S1 §VI.1.1, Eqs. 63–65).
- On uncorrelated random networks, T_c = 2J/ln[(z₂+z₁)/(z₂−z₁)] (S1 Eq. 84). It goes to zero at the percolation point.
- How the magnetisation grows below T_c depends on the degree distribution (S1 Table 1, Fig. 24):
  - for degree exponent above 5 it grows as τ^(1/2), the mean-field value;
  - for exponent between 3 and 5 it grows as τ^(1/(γ−3)), and the transition becomes of higher order below 4;
  - for exponent between 2 and 3 the transition is of infinite order.
- In Curie–Weiss, m ∼ |t|^(1/2), the susceptibility diverges with exponent 1, and at T_c the magnetisation grows as h^(1/3) (S2 Eqs. 32–33, 39–43, 41).
- Universality: for short-range interactions the exponents depend only on dimension and on the symmetry of the order parameter. The upper critical dimension is 4, and mean-field exponents hold above it (S6 §§2.2, 2.4, 2.6).

**Continuous against first-order.**
- At zero field the Ising transition is continuous: in d = 2 it is listed as "continuous and sharp" (S3, summary table). For d ≥ 3, S3 §4 is titled "Continuity of the phase transition"; its content was not in the part read.
- Below T_c, the switch as the field h crosses zero is first-order. In Curie–Weiss, for small |h| there is a stable root, a metastable root of the opposite sign, and an unstable root. The metastable branch ends at a limiting field, h_t = ±(2/3)|t|^(3/2) in the cubic approximation (S2 Eqs. 44–45). After the field is switched off below T_c, the system stays magnetised with the sign set by the earlier field (S2 §5, around Eq. 34).
- That is mean-field hysteresis. The tool flagged an internal inconsistency in S2 between its §5 and §6 counts of roots. S2 works only at N → ∞.
- Potts models with many states switch discontinuously even in zero field: in d = 2, continuously for q ≤ 4 and discontinuously for q ≥ 5 (S3 §5).

**Known failure modes (sources).**
- Mean field ignores the heterogeneity and the fluctuations of the graph. On some networks T_c grows like ln N, which mean field cannot explain (S1 §VI intro, Eqs. 89–90).
- The Curie–Weiss Hamiltonian does not depend on dimension, and its infinite range is "physically unrealistic" (S2 §2).
- Finite systems have no true singularity. Distributions of T_c narrow only as N grows (S1 §IX.2).

### 1.2 What it would need from an application

The method needs:
- a set of fixed sites;
- a state at each site;
- a declared coupling between pairs, with its sign;
- a control parameter (a gain or temperature) and an outside field.

The full model also needs fluctuations (a temperature), not just a fixed-point equation. The energy-landscape method fits a pairwise Ising model to multivariate time series binarised at each site, then reads basins and the moves between them (S22, abstract). That is the closest "record in, model out" use found.

What the theory's objects can supply:
- fixed places (W-090);
- non-negative amounts at them (C-046);
- a round trip T between places that is non-negative by construction (C-044);
- a gain γ (the response's slope at zero);
- a drive from inside f (C-044).

They do not supply spins of two signs, a temperature, or any negative coupling.

### 1.3 Where it meets the records

**C-044 items 4–5 against the mean-field ferromagnet: SPECIAL CASE (my derivation; not in Lean).** C-044's resting-state equation is e = g(Te + f). The Lean `Response g γ` requires g monotone, g(0) = 0, bounded above, g(y)/y strictly decreasing for y > 0, and slope γ at zero. g(y) = tanh(γy) satisfies all five. With that g, the relabelling is:

| Record | Ising, mean field |
|---|---|
| e (sending at each place) | magnetisation m_i |
| T (non-negative symmetric round trip) | ferromagnetic couplings J_ij |
| g = tanh(γ·) | tanh(β·) |
| f (drive from inside) | outside field h_i |

Under it, C-044's equation becomes the naive mean-field equation m = tanh(β(Jm + h)). Its switch-on γλ > 1 becomes βλ_max(J) > 1, i.e. T < λ_max(J). Two checks against the sources:
- For Curie–Weiss, λ_max = J, which gives θ_c = J (S2 Eq. 29).
- For a z-regular graph, λ_max = Jz, which gives T_MF = Jz (S1 Eq. 55).

So the mean-field Ising equation of state is one member of the record's class, and the record's threshold is its critical temperature. The excitable-network result that "a largest eigenvalue equal to one corresponds to a critical regime" (S9, abstract) is the same threshold in another model.

**C-044 item 6 (a driven loop is never silent): SAME within mean field.** In a positive field the magnetisation is positive at every temperature, with no threshold (S2 Eq. 34 and the field-dependent roots). The record does not prove the size of the response. Mean field supplies it: at threshold, m ∼ h^(1/3) for tanh (S2 Eq. 41).

**C-044 item 7 (taking in raises the threshold): SAME within mean field.** Weaker couplings lower λ_max(J) and so lower T_MF.

**C-044 item 8 (no coupling across directions): SAME.** A coupling matrix in disconnected blocks orders block by block. What is new is item 1.4(c) below.

**The full Ising model against C-044: RELATED, not the same.**
- The record is a deterministic fixed-point equation with no fluctuations. Mean field is "exact on the fully connected graph" and on trees only in the Bethe form (S1 §VI.1.1).
- On a line or a loopless tree the full model has no finite-temperature order (S3 Ex. 1; S1 §III.1). The mean-field equation with the same couplings predicts a switch-on anyway.
- On a regular graph of degree q, the Bethe point B·tanh(βJ) = 1 (with B = q − 1) needs larger β than mean field's βJq = 1. For q = 3: T_BP = 2J/ln 3 ≈ 1.82J against T_MF = 3J (my arithmetic from S1 Eqs. 55, 65).

So the record's threshold γλ = 1 is the mean-field place where a pattern switches on. In a system whose places fluctuate, the real switch needs more gain, and in low dimension it can vanish.

**The first-order switch and hysteresis against C-044: NOT available in the record's class (my reading of C-044 item 5).**
- Ising's sudden first-order flip in a field needs the other-signed branch (spins down).
- C-044 covers only non-negative states, and C-046 makes expression a non-negative amount. With T ≥ 0 and f ≥ 0, the argument Te + f is never negative, so how g behaves below zero never enters.
- Item 5 then gives at most one positive resting state, under connectivity and either a positive overlap entry or a positive drive.

So **the loop alone, in the records' class, has a continuous switch-on and no coexistence, no jump and no hysteresis.** It is a ferromagnet confined to its upper half: it keeps the continuous transition at T_c and loses the first-order one in the field.

**The two resting states of `interactions.md` §1 against a first-order transition: RELATED; a different switch (my check).** That example couples a hardening patch to one answering place. It gives three rests at γ = 3. My scratch re-solution over γ found:
- for γ = 2.0, 2.5, 2.7 and 2.73 there are no non-zero rests;
- the two non-zero rests are born together at γ = 1 + 2√(λ/κ) ≈ 2.732, at finite size, e = √(λ/κ) ≈ 0.866. That is a fold (saddle-node), not a switch from zero;
- the silent state is stable at every γ. At e = 0 the patch's rest is ρ = 0, so the loop gain there is γ·0 = 0 < 1.

So that switch has the shape of a first-order transition, with coexistence and a finite jump. It differs from Ising's in two ways. It comes from the patch's light rising with its store, not from a sign symmetry. And the silent state never becomes unstable, so silence is left only by a finite push. That matches C-045 item 4: steady stirring lowers the barrier but never crosses it.

**C-046 (unique settled pattern under a balanced law): RELATED, with a sharp contrast.**
- Ising dynamics such as Glauber also obey detailed balance (recalled; not opened here). They still have phase transitions, because the rates depend on the neighbours' states.
- C-046's rates depend on a field read at the two ends, not on the amounts. So the law is linear in u, and item 6 gives one settled pattern at every parameter value.
- So no Ising-type transition can occur inside the C-046 family as encoded. It would need rates that depend on the amounts themselves.

**C-040 (conservation): RELATED.**
- The Ising order parameter is not conserved. In critical dynamics this is "model A". A conserved order parameter is "model B" and belongs to a different dynamic class (S6 §4.2).
- C-046's flows conserve the total among places, and C-040 conserves at the surface. A transition among conserving places would be of the conserved kind, with slower relaxation (model B's exponent was not in the part read).

**C-041, C-042, C-043, C-045, C-047:** not touched by this item beyond what is said above and in §§2–3.

### 1.4 What the records do not yet have, and that this gives

**(a) How the pattern grows just above the switch.** C-044 says "how large the pattern is just above the threshold is not proved". Mean field and elementary bifurcation arithmetic give it (my derivation; checked numerically in the scalar case; not in Lean). Write ε = γλ − 1:
- If the response is odd at zero (g''(0) = 0, g'''(0) < 0, as tanh), the amplitude grows as ε^(1/2). The scalar check gave 0.172 against √(3ε) = 0.173 at ε = 0.01. This is S2's exponent 1/2.
- If g''(0) < 0 (for example g(y) = y/(1+y), which is in the record's class), the amplitude grows as ε^1. The scalar check matched (γ − 1)/γ exactly.

At threshold, the driven response scales as f^(1/3) in the first case and f^(1/2) in the second. Both g's are in the record's class, so the record's class has at least two kinds of onset (in the sources' word, two "universality classes" of onset) and the curvature of g at zero decides between them.

**(b) Slowing down at the switch.** See §4.

**(c) The dimension of the collective problem.**
- By C-041 item 5, places in different directions share no surface below A. If the inside does not join them, any collective behaviour mediated by the surface lives in one direction's half-plane.
- By C-041 item 4, a place at (r, h) with r ≤ 1 lights the surface radii ρ with 1 − h ≤ ρ ≤ r: an interval of length d, its departure (my reading). Two places share surface exactly when their intervals overlap.
- So the coupling through the surface is an interval-overlap graph whose reach grows with departure. Places far out couple to many others, which is a mean-field-like regime; places near the surface couple to few, which is a low-dimensional regime.
- This is a resemblance only. The weights are the medium's (C-042), and nothing here is proved.

### 1.5 What it cannot give

- It gives no law of change. The fixed-point equation and its threshold hold for any relaxation toward them.
- It does not say what e is, and it gives no sign to anything in the theory.
- The temperature, the source of fluctuations, has no counterpart in the records. Choosing one would be a new assumption.
- It leaves free the curvature of g (§1.4a), whether places fluctuate, and the dimension of the effective coupling.

### 1.6 Predictions that could fail

- **P1 (shape of onset).** Wherever a self-sustained pattern is seen to appear as a gain rises with no drive from inside, C-044's class predicts that it appears continuously from zero. Its size then grows as (gain − threshold)^b with b = 1/2 or b = 1. **A finite jump at onset, or two coexisting levels at the same gain, rejects the loop alone** and needs something beyond it, such as the coupled patch.
- **P2 (fluctuations lower the reach of mean field).** If the places' sending fluctuates, the gain at which a pattern is first seen exceeds the value predicted from γλ = 1 computed from the measured round trip. If coupling runs along a line of places only, no lasting pattern is seen at any finite gain. Failure: onset exactly at γλ = 1 in a noisy, sparsely coupled record.
- **P3 (hysteresis signature of the coupled patch).** Under the mechanism of `interactions.md` §1:
  - sweeping the places' gain slowly up and down without pushes never lights a silent patch;
  - with a push above the fold it lights, and it stays lit as the gain is lowered back down to the fold;
  - the loop between the up and down paths does not shrink as the sweep slows (the rate-independent test of `sweep-memory.md` G1).

  Failure: a loop whose area goes to zero as the sweep slows means lag, not two resting states.

### 1.7 Where the mapping breaks

- Spins are ±1; amounts are non-negative. The Ising up–down symmetry has no counterpart, so the "two valleys" of a ferromagnet below T_c are not available in the records.
- The paste's phrase "the Ising picture of a sudden collective switch" is loose. At zero field the Ising switch is continuous at T_c (S3 table; S2 Eqs. 32–33). The sudden snap is the first-order flip in a field below T_c (S2 §5), or a many-state Potts transition (S3 §5).
- The record's threshold is a mean-field threshold. The true Ising threshold depends on more than the largest characteristic value of the coupling: the Bethe point and the dependence on degree heterogeneity (S1 Eqs. 84, 89–90) show this.

---

## 2. C3 (first part): spin glasses and frustration; E2

### 2.1 What the method is (sources)

**Frustration and balance.**
- A signed graph has positive and negative edges. A cycle with an odd number of negative edges creates tension. A graph is *balanced* when it has no such cycle (S4, after Cartwright and Harary, not opened).
- S4 uses the friend–enemy reading in which balance corresponds to splitting the nodes into two groups, positive inside and negative between. The tool reports that S4 does not state that characterisation as a theorem.
- The **frustration index** L(G) is the least number of edges whose deletion, or equivalently whose sign flip, makes the graph balanced. Equivalently, it is the least number of frustrated edges over all two-colourings of the nodes. The normalised form is F(G) = 1 − 2L(G)/m, which lies in [0, 1] (S4).
- L(G) is an Ising ground state: frustrated edges contribute +1 and satisfied edges −1, so the minimum energy is 2L(G) − m (S4).
- Computing L(G) is NP-hard, and NP-hard to approximate within any constant factor. It is polynomial on planar graphs. S4 computes it exactly by binary linear programming. Its exact solve times on real signed networks of over 15,000 edges are under a minute (S4; the companion 1611.09030 abstract).
- S4 says heuristic estimates in the literature, including an earlier study of international alliances, were not optimal and led to different conclusions.
- **Partial-balance measures** other than L(G) exist, based on weak and strong balance. Real signed networks are significantly balanced by all of them, compared with a null model (S25, abstract).

**Spin glasses.**
- Quenched random couplings with random signs give frustration. A spin receives conflicting fields from its neighbours, and ground states are degenerate (S5 §I.5).
- The models are Edwards–Anderson (nearest neighbour on a lattice) and Sherrington–Kirkpatrick (all pairs) (S5 §I.4).
- Metastable states are the local minima of the non-convex TAP free energy (S5 §II.1, Eqs. 42, 45). Their number is exp(NΣ), where Σ is the complexity or configurational entropy (S5 §II.2.1, Eqs. 55–56).
- Dynamics: the system stays near one minimum for a time exponential in N (S5 §II.1.1). Below the dynamical temperature, correlations do not decay to their equilibrium value (S5 §II.2.1).
- Slow dynamics, history-dependent response and aging are cited as features, not derived (S5 §I.1, I.6).
- **Mean-field results are rigorous only in limits** (infinite connectivity, infinite range or infinite dimension). Extension to finite dimensions "is still debated" (S5 §I.4, I.6).
- Two published simulation studies of the three-dimensional Edwards–Anderson model, each stating its conclusion in its abstract, disagree on the low-temperature phase:
  - S12: replica symmetry breaking (many states) is "the appropriate theoretical framework" at experimental length scales;
  - S13: the data are incompatible with replica symmetry breaking and support the droplet picture (a single pair of states).

  This is a disagreement in the literature, not one I am inferring.
- **Experiments on memory.** In a Cu(Mn) spin glass, a long halt during cooling imprints a configuration that is recovered on return to that temperature (S14, abstract). The growth exponent of glassy domains depends on time, and simulations now match experiment (S15, abstract).

**On networks.**
- On locally tree-like networks frustration comes from long loops of length of order ln N (S1 §VI.5).
- The spin-glass transition satisfies B∫tanh²(βJ)P(J)dJ = 1 (S1 Eq. 96).
- For the antiferromagnet on random graphs (MAX-CUT), almost half the edges are frustrated at large degree (S1 Eq. 100).
- Random-field models, with non-negative couplings and random local fields, show hysteresis and jumps of magnetisation that depend on network structure (S1, random-field part, Eq. 113).

**Return-point memory without frustration.**
- Return-point memory follows from three conditions: a partial order, no-passing, and an adiabatic response to monotone driving (S20, abstract). Those conditions are sufficient, not necessary.
- On file: return-point memory holds "as long as the interactions are ferromagnetic" (Keim et al. §III.3, via `sweep-memory.md` C).

### 2.2 What it would need from an application

The frustration index needs a graph with a declared sign on every edge. A spin-glass reading also needs a state per node that can sit on either side of each coupling, plus an ensemble of disorder or one quenched sample. From records, the signs have to be declared or estimated (who suppresses whom). The theory's objects supply none: the round trip of C-044 is non-negative by assumption, and every factor in it is non-negative (cast shares, the share sent back, what is received).

### 2.3 Where it meets the records

**Frustration against C-044's non-negative round trip: NOT; excluded by assumption.** A non-negative T has no negative edge, so L = 0 for every round trip the records can build. This is the frustration-index form of C-044's assumption "the round trip ... is a non-negative linear map". It is not an extra result.

**Balanced signed couplings against the non-negative case (Mattis gauge): RELATED, and it does not carry over (my derivation).**
- If a signed coupling matrix is balanced, split the nodes into the two groups and set s_i = ±1 by group. Then s_i·J_ij·s_j ≥ 0 for all pairs. A balanced signed system is a non-negative one after flipping the sign of one group's states. This is the "Mattis" equivalence; the name is recalled, and S5 only remarks that all-same-sign couplings give an unfrustrated ground state.
- In Obelisk the states are non-negative amounts, so the flip is not available: a place cannot send a negative amount.
- So in the theory even a *balanced* pattern of suppression is genuinely different from non-negative coupling. Under the flipped partial order it is the kind of system S4 calls "close-to-monotone" for biological networks (a remark recorded in S4, not a theorem read).

**Are negative couplings needed? What the sources on file say (via `sweep-memory.md` B), joined to frustration (my joining):**

| What is wanted | Needs a negative sign? | Source |
|---|---|---|
| More than one resting state | No. A positive circuit suffices, and two negative edges make one. | Soulé Thm 1 (via `sweep-memory.md` B1) |
| Sustained oscillation, or lasting rotation at onset | Yes. A negative circuit of length at least two in the global interaction graph. | Richard & Comet (via B2); this session's earlier finding (FINDINGS §5) |
| A symmetric (energy-like) system that oscillates | Impossible at any sign pattern: a gradient flow has no closed orbits. | Durey (via B2) |
| Very many valleys (exponentially many in system size) | In the spin-glass route, yes: frustration from random signs (S5 §I.5). Not in the random-field route, where couplings are non-negative and disorder sits in the local fields (S1 random-field part). | S1, S5 |

A negative circuit in a directed interaction graph is exactly an unbalanced cycle in the sense of S4. So "rotation at onset needs one part suppressing another" (this session's finding) can be restated as follows: a lasting oscillation needs a frustrated directed cycle. Frustration in a *symmetric* system gives many valleys and never oscillation.

**Many valleys and memory against C-045 item 3 and `interactions.md` §1: RELATED, and the closer match is the random-field model, not the spin glass (my reading).**
- Each hardening patch coupled to answering places can be bistable (the worked example). Places shared between patches couple them, and shared places add, so the coupling is non-negative.
- A population of bistable elements with non-negative coupling and differing local thresholds has the structure of the random-field and Preisach models. Those have many metastable states, avalanches and return-point memory, all without frustration (S1 random-field part; S20; Keim via `sweep-memory.md` C2, C5).
- A spin glass would need suppression between patches, which the records do not have.

**Aging against C-045: RELATED.** Spin-glass aging, a response that depends on the time since preparation (S5 §I.1; S15), is the slow-relaxation route C3 of `sweep-memory.md`. It is a long transient, not a second rest. C-045's theorems are about rests, so they say nothing about aging.

**C-047 (hidden by counting): RELATED.** Reconstructing couplings from readings is the inverse Ising problem, and the energy-landscape method does it (S22, abstract). C-047 item 2 is the counting limit on any such inversion. It applies here: with fewer independent readings than couplings, the couplings are not determined.

### 2.4 E2: the second paste's claims, checked

| Claim | What the sources read say | Verdict (mine) |
|---|---|---|
| Sub-groups with conflicting aims are competing couplings | The signed-graph reading is standard (S4, S25). The signs are an input the analyst declares: in S4's international case, alliances are positive and wars or disputes negative. | A modelling choice, not a finding |
| A frustration index rises as contradictory parts are absorbed | Raw L(G) cannot fall when edges are added: L(G) ≤ L(G+e) ≤ L(G)+1, since a balancing deletion set for G+e minus e balances G (my two-line proof). So "rises" is almost automatic for the count. The normalised F(G) can move either way. In S4's 1946–1999 data, F stays above 0.86 with no monotone trend, and the network mostly moved closer to balance. | Near-tautological for L; unsupported as a regularity for F |
| An outside push fractures a long-lived state along its fault lines | S4 does **not** claim that frustration predicts splits. It presents the optimal two-group partition as a by-product. Network fragmentation (S24) is a transition of the graph itself, which is a different object from a switch of states on fixed couplings. In random-field models a push acts through avalanches whose shape depends on the structure (S1, Eq. 113). | A hypothesis; not tested in any source read |

**What E2 conflates (my judgment).** The paste mixes (i) states switching on fixed couplings (spin-glass valleys), (ii) the coupling graph itself breaking into components (fragmentation, S24), and (iii) a partition computed from signs (S4). Each is a different mathematical object with its own test.

### 2.5 What it cannot give

Without signed couplings, nothing in this section applies to the records except the random-field route. It does not say where signs would come from in the theory. It does not say which mean-field picture holds in finite dimension, since the literature itself is split (S12 against S13).

### 2.6 Predictions that could fail

- **P4 (signs).** For any application that declares the loop records' mapping, estimate the signed interaction graph between places. The loop records predict that it has no negative edge, and so frustration index 0. A record with a lasting oscillation or rotation and *no* negative directed cycle in its estimated graph contradicts the combination of C-044 with the Richard–Comet rule.
- **P5 (return-point memory).** Many coupled hardening patches under non-negative coupling predict return-point memory. Cycle the outside supply between two levels, add an inner sub-cycle, and return to the turning point: the configuration of lit and silent patches is the same as before the sub-cycle. Failure points to suppression between patches or to no-passing failing.
- **P6 (E2 as a hypothesis, stated for any system).** In a signed record network, after a large outside push the network splits along S4's optimal partition more often than along a random partition with the same group sizes. A second hypothesis: rising F(G), not L(G), precedes splits. Both could fail, and nothing read has tested either.

### 2.7 Where the mapping breaks

- The records have no negative coupling and no two-signed state. Frustration is therefore not merely unmeasured in them; it cannot occur.
- "Fault lines" in the paste has no exact counterpart in the spin-glass literature read. The nearest objects are the frustrated edges of the optimal partition and the weakest domain walls of the droplet picture (S13, abstract only).
- The many-valley results are mean-field (S5 §I.4), and they are disputed in finite dimension (S12 against S13).

---

## 3. C3 (second part): the renormalization group, and the cone's scales

### 3.1 What the method is (sources)

One renormalization step integrates out the short-wavelength modes, then rescales lengths and fields so that the remaining description has its original form. Repeated steps give scale-dependent couplings. The steps form a semigroup, because each step discards information and has no unique inverse (S6 §2.5).
- A **fixed point** is a set of couplings that the step leaves unchanged.
- **Relevant** couplings grow under repeated steps and have to be tuned to reach criticality. **Irrelevant** couplings shrink and do not affect the large-scale behaviour. **Marginal** couplings need further analysis (S6 §2.5–2.6, 3.3).
- **Universality**: exponents depend only on dimension, the symmetry of the order parameter and the range of the interaction (S6 §2.2–2.6).
- **Upper critical dimension 4**: mean-field exponents hold above it (S6 §2.4).
- Real-space versions coarse-grain blocks of lattice sites. The Migdal–Kadanoff version has limits where infinitely many pure states may be present (S21, abstract).

**Lattices dominated by their boundary.**
- On a Cayley tree a finite fraction of the sites are boundary "dead ends", and that border "essentially determines the physics" (S1 §II.2). Below a crossover temperature, reversing a domain costs energy growing with the log of its size, so relaxation is very slow (S1, finite Cayley tree; T_g → 0 as N → ∞).
- In hyperbolic space a finite fraction of the spins sit on the boundary. Boundary conditions matter even in the thermodynamic limit, and the bulk exponents are mean-field (S10, abstract). On one hyperbolic tiling the correlation length stays finite even at the transition (S11, abstract).

### 3.2 What it would need from an application

A family of descriptions at many scales, from a large system with no boundary or a controlled one, in which some quantities can be followed as the system is coarse-grained. From records: amounts at fixed places that can be grouped into blocks, over a range of block sizes large enough to see a trend.

### 3.3 Where it meets the records

**C-041 item 7 (the ratio of surface to bulk grows without bound toward A) against boundary-dominated lattices: RELATED; resemblance only.**
- Inside the cone, a slice at height h has surface per unit height over volume per unit height of 2√2/(1 − h).
- Like the tree and hyperbolic lattices, the region near A is dominated by its boundary. There, the sources read say boundary conditions are not washed out by taking the system large.
- Outside the cone, C-041 item 4 says the region lighting a surface point at radius ρ has area ρ(1 − ρ), which goes to zero at A and at the rim.

What it would mean to coarse-grain the places round the cone (my reading, resemblance only):
1. The cone has unit height and the places a fixed spacing. So there is no limit of infinite size in which a true singularity could form. Every switch in a finite record is a rounded crossover, as in S1 §IX.2.
2. Near A and near the rim, few places feed each patch. Any collective switch mediated by the surface should be most rounded there and sharpest at middle radii.
3. Coarse-graining blocks of places in one direction never mixes directions (C-041 item 5). So the coarse-grained description is a family of separate half-plane problems unless the inside joins them (C-044 item 8).

**Universality against C-044 near threshold: RELATED, not RG.** Near γλ = 1 only the leading pattern grows; every other pattern of the round trip decays. The behaviour just above the switch then depends only on ε and on the leading curvature of g (§1.4a). That is reduction to the critical mode and its normal form: a "relevant against irrelevant" split by analogy (my judgment). It is not a renormalization statement, since nothing is rescaled in space.

**C-043 (waves): NOT for this item.** C-046: NOT (linear, no fixed point to flow to). C-040, C-042, C-045, C-047: NOT.

### 3.4 What it cannot give

It does not say what the theory's quantities are at any scale. It does not apply to a bounded object of fixed spacing except as a guide to crossovers. It cannot supply exponents for the records, because no fluctuating model has been declared.

### 3.5 Predictions that could fail

- **P7 (rounding by position on the surface; resemblance-based).** Wherever a surface-mediated switch can be located by surface radius, the change from silent to lit is sharpest at middle radii and most gradual near A and near the rim. Failure: equally sharp everywhere, or sharpest near A.
- **P8 (directions coarse-grain separately).** Coarse-grained records in different directions show independent switching unless something inside couples them (a consequence of C-041 item 5 and C-044 item 8). This repeats the records' own test at block scale.

### 3.6 Where the mapping breaks

The renormalization group is about infinite or effectively infinite systems with a scale symmetry at criticality. The cone is bounded and the places have fixed spacing, so the only scale symmetry is the cone's own shape near A, and the lattice breaks it. The paste's "behaviour tracked from small scales to large" is a fair one-line description. Nothing in the records makes the theory a candidate for a fixed point of such a flow.

---

## 4. Critical slowing down and other early signs (part of C3 and C5)

### 4.1 What the method is (sources)

- As the dominant characteristic value of the linearised dynamics goes to zero, the recovery from small disturbances slows. Variance, lag-one autocorrelation and return time rise (S7 §1).
- Slowing down applies before a fold (saddle-node), before a transcritical exchange (non-catastrophic) and before a subcritical Hopf (S7 §1, as summarised).
- The renormalization view: relaxation time grows as ξ^z, with z = 2 for model A (S6 §4.1–4.2).
- **Experiments that confirmed it:** yeast with an Allee effect; cyanobacteria under light inhibition; a whole-lake manipulation with a control lake; Daphnia approaching a transcritical collapse. The confirmation holds when sampling, replicates and controls are adequate (S7 §4).

**What has failed or is unreliable:**
- Regime shifts occur with no slowing down: chaotic crises, large fast outside forcing, random switching, long transients, and spatial shifts past a Maxwell point far from the local threshold (S7 §2).
- Slowing down occurs with no shift (S7 §2).
- Indicators often fail at field levels of noise. No single indicator is consistently best, and results depend on detrending and window choices (S7 §3).
- Error rates "can be quite severe for common indicators even under favorable assumptions" (S16, abstract).
- Choosing systems because they transitioned inflates false positives (S17, abstract).
- In long multichannel recordings of 28 subjects, no evidence of slowing down was found before 105 epileptic seizures (S18, abstract).
- In compressed porous materials, accelerated energy release occurred without a singular critical point; the authors propose that dissipation and transient hardening suppress it (S19, abstract).

### 4.2 What it would need from an application

A long series of amounts at fixed places, with small disturbances or noise, ideally with replicates and a control, and a slowly moving parameter.

### 4.3 Where it meets the records

**C-044 switch-on: SPECIAL CASE once a law of change is added; the record itself has none (my derivation).** Add the simplest relaxation toward the record's resting state, de/dt = −e + g(Te + f). At the silent state, the recovery rate of the leading pattern is 1 − γλ, which goes to zero at the switch, and the static response to a small drive is 1/(1 − γλ) in the linear case (FINDINGS §3 already records the second). This is the transcritical case of S7 §1: slowing down before a non-catastrophic switch.

The relaxation law is my addition, not a record's, and it is not put forward as the theory's law. Any law whose linearisation at silence has the same leading value gives the same slowing.

**`interactions.md` §1: RELATED; a fold with a silent state that never weakens (my check).**
- Approaching the fold from the lit side (lowering γ toward ≈ 2.732), the lit state's recovery slows (standard for a fold, S7 §1).
- Approaching from the silent side, nothing slows: the silent state's loop gain is 0 at every γ.

So **switch-on from silence in that mechanism gives no early warning; switch-off from lit does.** This is the record-side instance of S7's "shifts without slowing down", here because the shift needs a finite push.

**C-046:** every run converges (item 6). The slowest relaxation is set by the spectral gap of the balanced law, and nothing in the record makes it close. NOT.

**The finding that the loop's response has no threshold of its own: consistent.** Because each place answers in proportion when little comes back, the only threshold is the whole loop's. So slowing down is predicted only as γλ → 1, a property of the whole loop, and not at any single place.

### 4.4 Predictions that could fail

- **P9.** Under C-044 with any relaxation law, as the loop approaches its switch from below, the recovery time after a small disturbance grows as 1/(1 − γλ), and the size of the response to a small inside drive grows the same way. Failure: no growth of recovery time as onset nears, in a record where onset is continuous.
- **P10.** Under the coupled-patch mechanism, no rise in variance or autocorrelation precedes lighting from silence. They do rise before the lit state goes out. Failure: warning signs before lighting point away from that mechanism.
- **Method warning, from the sources:** any test of P9 or P10 needs replicates or controls (S7 §4; S17), and has to report false-alarm rates (S16).

### 4.5 Where it breaks

The records are resting-state equations, and slowing down needs a dynamics. Field indicators are fragile (S7 §3; S16; S18), so a failure to see slowing down is weak evidence against anything.

---

## 5. C3 (third part): log-periodic signatures said to precede a break

### 5.1 What the method is (sources)

- A log-periodic power law is f(t) = A + B(t_c − t)^α[1 + C·cos(ω·log(t_c − t) + φ)], with seven parameters (S8). S8 says such functions occur in hierarchical networks that are discretely scale-free, and that they have been claimed in earthquakes, icequakes, forest fires and evolutionary trees, some of which claims have been challenged.
- In the sense of the method, discrete scale invariance means invariance only under rescaling by a fixed factor, which gives complex exponents. That is recalled background; S8 does not explain it in detail, and no review of it was opened.
- **Criticism (S8):**
  - the fit is "sloppy": the Hessian's eigenvalues span at least nine orders of magnitude, and t_c, the predicted break time, lies in a sloppy direction mixed with ω and φ;
  - on synthetic data built to contain the signal, a single run's t_c has a standard deviation about half the remaining time;
  - the 95% window runs from the present to t_c + (t_c − t), so the break could fall on any day in that range;
  - published probability windows are "likely over-optimistic".
- S19 (abstract) gives a laboratory case of accelerating release with no singular critical point. Releases that accelerate toward a break do not by themselves show approach to a critical point.

### 5.2 What it would need from an application

A long series before a known or suspected break, a declared scale ratio or a fitted ω, and surrogate tests.

### 5.3 Where it meets the records

NOT, for every record C-040 to C-047. The cone near A looks the same at every magnification, which is continuous, not discrete, scale invariance (a fact of its shape). The fixed spacing of the places breaks even that. Nothing in the records supplies a hierarchy with a fixed ratio, which is the stated origin of log-periodicity (S8). Resemblance and judgment only.

### 5.4 What it cannot give, and a prediction

- It cannot give a mechanism, and S8 shows its timing is unreliable even when the signal is present.
- **P11.** Before a sudden change in a record, a log-periodic fit is no better than the same fit to autoregressive surrogates with matched persistence. That is the null S8 uses. Failure of this null would be a finding about that record, not about the theory.

### 5.5 Where the paste is wrong or loose

"Log-periodic signatures said to precede a break" is reported as a claim, and the paste presents it as a method. The source read finds the break time poorly determined even on ideal synthetic data. The physical claims it lists are partly challenged, and the challenges were not opened.

---

## 6. E6 for these methods: "measure only the geometry of the network"

- **Frustration is not content-free.** The sign of each edge is a judgement about content: who opposes whom. S4's international case declares alliances positive and wars or disputes negative. A frustration index therefore fails the paste's "disregard the content" premise. In the approved text's terms, an application has to declare its mapping, signs included, before any index is read.
- **Phase transitions and slowing down need a declared control parameter and a time series.** Network shape alone gives a threshold only through a model: the largest characteristic value of the coupling (S9; C-044), or degree moments (S1 Eq. 84). Both are geometric. Whether the system sits near them is not a property of the shape.
- **The four diagnostic questions, for this sweep:**
  - "frustration rising" needs signs;
  - "phase-locked" belongs to sweep 6;
  - "hollow or cross-linked" belongs to sweep 5;
  - "constant outside input needed" maps onto C-040's supply, and onto the worked example whose lit state needs outside supply (`interactions.md` §1, assumption b). That gives one record-side check: a lit pattern that persists after the supply to the places stops contradicts C-040 item 3 for a closed system.
- The paste's sentences tying these tools to forecasting movements are its own. Nothing read tests them (§2.4).

---

## 7. Verdicts in one table

| Record item | Method | Verdict | Relabelling / what differs |
|---|---|---|---|
| C-044 items 4–5 | mean-field ferromagnet m = tanh(β(Jm + h)) | SPECIAL CASE (mean field is one g in the record's class) | e↔m, T↔J ≥ 0, γ↔β, f↔h, γλ = 1 ↔ T = λ_max(J). The record covers only non-negative states and has no fluctuations. |
| C-044 items 4–5 | full Ising model | RELATED | The true threshold needs more gain (Bethe) and is absent on a line or loopless tree |
| C-044 item 6 | magnetisation in a field | SAME (mean field) | Mean field adds the size, h^(1/3) at threshold |
| C-044 item 7 | weaker couplings lower T_c | SAME (mean field) | |
| C-044 item 8 | disconnected blocks order separately | SAME | |
| C-044, onset size (not proved there) | order-parameter exponent | gives what the record lacks | ε^(1/2) or ε^1 by the curvature of g at zero (my derivation) |
| C-044 non-negative T | frustration index | NOT (L = 0 by assumption) | Frustration needs negative couplings |
| C-044 + Richard–Comet | negative circuits | RELATED | Lasting oscillation needs a frustrated directed cycle |
| `interactions.md` §1 | first-order switch / fold | RELATED | Coexistence and a jump, with the silent state stable at every gain |
| C-045 item 3, `interactions.md` §1 | spin-glass many valleys | RELATED; the random-field / Preisach route fits better | Non-negative coupling, disorder in thresholds, return-point memory |
| C-045 (rests) | aging | RELATED | Aging is a long transient, not a rest |
| C-045 item 4 | metastability, finite push | RELATED | |
| C-046 item 6 | Ising transition under detailed balance | NOT possible in C-046 as encoded | Its rates do not depend on the amounts |
| C-040 / C-046 conservation | model A against model B | RELATED | A conserved order parameter is a different dynamic class |
| C-041 item 7, item 4 | boundary-dominated lattices (tree, hyperbolic) | RELATED, resemblance only | Bounded, fixed spacing: crossovers, not singularities |
| C-041 item 5 | coarse-graining by direction | RELATED | Half-plane problems unless the inside joins them |
| C-044 near threshold | universality | RELATED (normal form, not RG) | |
| C-044 + a relaxation law | critical slowing down (transcritical) | SPECIAL CASE once a law is added | Recovery rate 1 − γλ |
| C-047 item 2 | inverse Ising | RELATED | The counting limit applies |
| any record | log-periodic signatures | NOT | No discrete hierarchy in the records |
| C-042, C-043 | (all methods here) | NOT | |

**Nothing found contradicts a record inside its hypotheses.** Two points undercut readings:
1. The threshold γλ = 1 is a mean-field threshold. Wherever an application's places fluctuate, C-044's "switches on exactly when γλ > 1" will overstate where the switch is seen, and in low-dimensional coupling there may be no lasting switch at all. C-044 is proved for the deterministic equation, so this is a limit of application, not an error.
2. The records' class cannot produce frustration, a first-order switch or hysteresis from the loop alone. Any "sudden snap" or "many valleys" in an application has to come from elsewhere: the coupled patch, suppression from inside, or a response outside the class.

---

## 8. Queries run (25 of a cap of 25)

All through `em_search.py`, 12 results each:
1. Ising model on complex networks critical temperature largest eigenvalue of adjacency matrix mean-field
2. frustration index signed graph computation exact algorithm
3. structural balance theory signed networks review
4. spin glass aging memory rejuvenation experiments review
5. critical slowing down early warning signals regime shifts limitations false alarms
6. log-periodic power law singularity critique statistical significance
7. discrete scale invariance complex exponents log-periodic oscillations rupture precursors
8. Ising model on hyperbolic lattice boundary effects phase transition Cayley tree surface
9. renormalization group introduction relevant irrelevant operators universality pedagogical
10. spin glass theory review replica symmetry breaking many metastable states
11. first-order phase transition hysteresis metastability nucleation spinodal review
12. monotone cooperative dynamical systems no stable periodic orbits Hirsch
13. Mattis model gauge transformation unfrustrated spin glass equivalent to ferromagnet
14. dynamics of social balance triad dynamics jammed states signed networks
15. landscape theory of aggregation alliances Ising energy minimization frustration
16. Curie-Weiss model mean-field phase transition lecture notes magnetization tanh
17. one-dimensional Ising model long-range interactions 1/r^2 phase transition Dyson Peierls
18. random field Ising model hysteresis avalanches return point memory
19. log-periodic precursors material failure acoustic emission prediction time to rupture
20. critical phenomena in complex networks review Ising percolation
21. discrete scale invariance review renormalization group complex critical exponents
22. real-space renormalization group block spin decimation Migdal-Kadanoff
23. Hopfield network associative memory energy landscape spurious states spin glass
24. monotone systems sign-consistent interaction graph no negative cycles near-monotone
25. frustration signed network split fragmentation external shock coalition breakup

**Allowance printed after the last call:** 7932 of 10000.

**arXiv requests:** 12, each after its own grant from the shared gate, one at a time:
- the robots files of arxiv.org (crawl-delay 15 for generic agents; /abs and /html allowed) and of ar5iv.labs.arxiv.org (no crawl delay; only /log/ disallowed);
- 0705.0010, three passes at offsets 0, 100k and 200k, gated each time in case the tool's cache did not hold;
- 1712.04628, 1008.4844, 1305.6700, 1006.2010, 1112.1375, 1707.00520 and 1301.2141.

## 9. Not covered

- **Classic originals not opened:** Ising 1925, Onsager, Peierls, Dyson and Thouless on long-range chains, Cartwright and Harary, Edwards and Anderson, Sherrington and Kirkpatrick, Parisi, Wilson, Kadanoff, Sornette's reviews of discrete scale invariance, Scheffer et al. on early warnings, Hirsch and Smith on monotone systems, Mattis, Sethna on hysteresis, Antal–Krapivsky–Redner on balance dynamics, and Axelrod and Bennett on aggregation. Where their results are used they are marked recalled or cited through an opened source.
- No source read states the first-order flip in a field and its finite-range metastability (nucleation) beyond mean field. S3's continuity proofs for d ≥ 3 and its Peierls argument lay outside the part read.
- **No source opened on monotone systems.** The query for one returned no direct hit. The link between frustration and Thomas's negative circuits is my joining of S4 with `sweep-memory.md` B.
- **Not searched:** Hopfield-type storage of many valleys in signed symmetric couplings (one query, no paper opened); quantum phase transitions; percolation as a transition of the coupling graph itself (titles only).
- **Not tested in any source found:** the E2 forecasting claims (splits along fault lines; rising frustration before splits). "Not found" is not "doesn't exist".

## 10. Refusals, PDFs, lapses

- **Refusals:** none.
- **PDFs:** none opened.
- **Lapses:** none noticed.
  - The first gate call outran its foreground timeout and finished in the background. I made no request until it had granted.
  - The fetch tool sends its own user-agent string, which I did not set and cannot inspect. The search script identifies itself as an automated research script.
  - The search key was not printed or copied anywhere.
