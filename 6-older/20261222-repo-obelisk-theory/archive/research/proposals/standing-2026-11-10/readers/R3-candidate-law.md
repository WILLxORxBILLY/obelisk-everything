# R3: the candidate law of motion in `research/handoffs/cone-dynamics-20261109/`, first-hand

Read-only survey, 2026-11-10. Paths are relative to `/Users/will/Developer/obelisk/`. `H/` = `research/handoffs/cone-dynamics-20261109/`. "UNIFIED" = `H/proofs/UNIFIED-MODEL-20261109.md`. "SPEC" = `H/DYNAMICS-SPECIFICATION.md`. Nothing in the repository was written, run or staged. The only command run inside it was `shasum -a 256 -c` on `H/CHECKSUMS.sha256` (read-only): all 10 listed files OK. The checksum file does not cover `H/proofs/*.md`, which were bundled later (branch `eval/cone-dynamics`, commit 6266cdf "bundle foundational proofs ... into handoff dossier").

---

## 1. The law, stated completely

### 1.1 What it is, structurally

It is a 24-unit-pair stochastic binary recurrent network (kinetic Ising / Glauber dynamics, updated all at once, with refractoriness and adaptation) on a ring of fixed cells, plus a Poisson clock that gates when it steps, plus an optional per-cell "level motion" that is a function of the network's exchange current. The cone enters as (i) the source of each cell's half-width, which decides the link graph, and (ii) the coordinates in which level motion is expressed. Code: `ConeField(IntegratedField)` (`H/py/cone_3d_law.py:197`) subclasses `IntegratedField(StochasticThresholdField)` (`H/py/integrated_law.py:45`), which subclasses `ThresholdField` (`H/py/field_law.py:112`). With uniform half-widths in (pi/24, pi/12] and eta_g = 0 (the default, `cone_3d_law.py:201`, SPEC:99) the cone field is the ring law "firing for firing" (SPEC:56; test C3D1, `H/py/test_cone_3d_law.py:101-132`). The outside audit's description ("a gated kinetic Ising ring of 24 cells with the cone attached afterwards") matches the code's inheritance and the default.

### 1.2 State (per cell i, per pole X in {M, K})

SPEC:39-46; UNIFIED:350-357; code `field_law.py:125-130`, `integrated_law.py:52-66`, `cone_3d_law.py:213-215`.

- activity a_X(i,s) in {0,1}
- refractory count r_X(i,s) in {0..R}
- fatigue F_X(i,s) >= 0
- persuadability pi_i(s) in [0,1], shared by both poles
- place (h_i, d_i, theta_i); the code holds (D = 1 - h, rho = D + d, theta) and keeps sigma_i (the level) and g_i = d_i/sqrt2 (`cone_3d_law.py:42-102`, `214-215`)
- the order: A's imprint Q_A = 1 plus every deposit dep_X(j,u), only gaining (SPEC:46; UNIFIED:357; `field_law.py:73-109`)
- what each cell has read of the order so far (`read_prev`, `field_law.py:130`, `integrated_law.py:65`)

Per-cell constants theta_i (threshold), G_i (load), pi0_i (resting gate) may be one value, four quadrant values or 24 (UNIFIED:339, 355; `field_law.py:43-58`).

### 1.3 Geometry read off each cell (no further choice)

SPEC:24-35; UNIFIED:538-548; `cone_3d_law.py:6-18, 42-126`.

- sigma_i = sqrt(d_i(d_i + 2(1-h_i))) (the "level"); 4·Area(A, s*_i, q_i) = sigma_i^2
- setpoint s*_i = ((2(1-h_i)+d_i)/2)(1, u_theta_i), on A's cone
- setpoint distance g_i = d_i/sqrt2 (UNIFIED calls this "the gap"; SPEC:16-17 says it is distinct from Obelisk's drawing gap `unionGap`)
- setpoint depth |A s*_i| = (d_i + 2(1-h_i))/sqrt2, with g_i·|A s*_i| = sigma_i^2/2
- half-width alpha_i = arccos((1-h_i)/((1-h_i)+d_i)) = 2·arctan(sqrt2·g_i/sigma_i); 0 on or inside the cone (`Wedges.lean halfWidth`)

### 1.4 Links (who exchanges with whom)

SPEC:50-56; UNIFIED:552-557; `cone_3d_law.py:223-247`.

- i and j linked iff not WedgesApart(i,j): angle(theta_i, theta_j) < alpha_i + alpha_j.
- The cell ahead in angle (counter-clockwise) sends with w_f = w(1+chi); the one behind with w_b = w(1-chi); w = 1 (SPEC:51; UNIFIED:407). Every link carries the same (w_f, w_b) whatever its length (SPEC:52, marked agent's choice).
- Conductance g_ij(s) = pi_i(s)·pi_j(s) (SPEC:53; UNIFIED:403; `integrated_law.py:41-42`).
- Exchange current into i from pole X: u_i^X(s) = sum_{j linked} g_ij·w_ij·a_X(j,s); uptake u_i = u_i^M + u_i^K (SPEC:54; `cone_3d_law.py:252-270`).
- The order is NOT read through the links. It is read retarded by cell-index ring distance |i-j| (one cell per moment) regardless of geometry (SPEC:46; `field_law.py:100-109` uses `ring_dist(i, j, n)`).

### 1.5 The order, read retarded

UNIFIED:361-369; `field_law.py:100-109`; `integrated_law.py:187-198`.

Q_read(i,s) = Q_A + sum_j C^all_j(s - d(i,j)); Q^M_read, Q^K_read likewise without Q_A. Newly read: n_all(i,s) = Q_read(i,s) - Q_read(i,s-1), n_M, n_K likewise.

Finding from the code: `read_prev["all"]` starts at Q_A (`field_law.py:130`) and every read includes Q_A (`field_law.py:103`), so Q_A cancels in every n_all. A's imprint never enters any margin, excitation, gate or motion. A acts on the dynamics only through the cone's shape (half-widths, setpoints).

### 1.6 Persuadability (each moment, before any cell decides)

SPEC:58-66; UNIFIED:373-380; `integrated_law.py:124-185`.

- Excitation E_i(s) = (number of lit units, either pole, among cells linked to i + I_i(s))·(1 + kappa_pi·n_all(i,s)), I_i = amplitude of any outside event or trigger at i (multiplicative form; `integrated_law.py:146-148`).
- close: pi_b = pi_i(s-1)·exp(-gamma(F_M(i,s) + F_K(i,s)))
- relax: pi_r = pi_b + lambda(pi0_i - pi_b)
- open: pi_i(s) = pi_r + (1 - e^(-alpha·E_i(s)))·(1 - pi_r)

### 1.7 Margin and firing

SPEC:68-78; UNIFIED:412-437; `integrated_law.py:99-122`; `field_law_stochastic.py:27-34`.

m_X(i,s) = u_i^X(s) + G_i + pi_i(s)·ext_X(i,s) - theta_i - F_X(i,s)

- ext_M = kappa_E·n_all + kappa_MK·n_K + I^M
- ext_K = kappa_K·n_M + I^K
- kappa_MK = kappa_K by default ("symmetric poles"). G is not gated (UNIFIED:423).
- A unit with r_X = 0 fires at s+1 with probability sigma(beta·m_X), sigma(z) = 1/(1+e^-z); beta = infinity means fire iff m >= 0. A unit with r_X > 0 does not fire.

### 1.8 Deterministic updates given the firings

SPEC:80-84; UNIFIED:439-446; `integrated_law.py:204-224`.

- refractory: r <- R on firing, else max(0, r-1)
- fatigue: F_X(i,s+1) = F_X(i,s)(1 - 1/tau_F) + phi·a_X(i,s)
- deposits: each firing deposits 1 unit tagged with its pole into the order at its cell; by default even an unpersuadable cell's firing registers (`register_unpersuadable=True`, `integrated_law.py:47, 221`)

### 1.9 Level motion

SPEC:86-99; UNIFIED:559-567; `cone_3d_law.py:279-301`.

g_i(s+1) = g_i(s)·exp(-eta_g·pi_i(s)·u_i(s)), with sigma_i and theta_i held. New place: d_i = sqrt2·g_i, 1 - h_i = (sigma_i^2 - d_i^2)/(2d_i).

Consequences:
- g only shrinks and stays positive; alpha only narrows; links only close (SPEC:93-95).
- As d falls on a level, 1 - h grows without bound: the cell goes below the slab (h < 0). SPEC:96 example: h = 0.5, d = 0.25 moves to h ≈ -0.51 by d = 0.1.
- From the same formulas, rho = D + d = (sigma^2 + d^2)/(2d) also grows as d falls (in that example rho goes 0.75 -> 1.61). The cell moves away from the axis and below the base while its departure shrinks. The dossier does not state this; it follows from SPEC:92.
- eta_g = 0 is the default; "No value of eta_g is declared" (SPEC:99).

### 1.10 The clock and calendar relaxation

SPEC:101-114; UNIFIED:448-463; `clock_gate.py:37-84`.

- Uptake in window t: U_t = sum_i u_i(s) + sum_{waiting events} pi_c·a.
- N_t ~ Poisson(k0 + kappa·U_t) with k0 = 0; moments run = min(S_max, N_t). Events wait and are delivered at the first moment ticked.
- With U_t = 0 nothing ticks: a quiet system has no moments (START-HERE:38).
- After each window, whether or not anything ticked: F_X(i) <- F_X(i)(1 - 1/tau_F^cal); pi_i <- pi0_i + (1 - lambda^cal)(pi_i - pi0_i) (`integrated_law.py:232-246`).
- The calendar relaxation is added to the per-moment one, not substituted (SPEC:114, marked agent's reading).

### 1.11 Every constant and its declared value

SPEC:122-136; UNIFIED:465-486; `clock_gate.py:23-34`.

| Symbol | Value |
|---|---|
| N | 24 (cell j at 15°·j; global j=0, output 6, local 12, input 18) |
| theta | 0.9 |
| G | 0 or 0.3 |
| R | 3 moments |
| tau_F, phi | 100, 0.15 |
| kappa_E, kappa_K, kappa_MK | 0.05, 0.5, 0.5 |
| chi | 0.5 (w_f 1.5, w_b 0.5) or 0 |
| pi0, alpha, kappa_pi | 0.3, 3, 0.1 |
| (gamma, lambda) | slow (0.05, 0.05); fast (0.2, 0.2) |
| kappa, S_max, k0 | 0.25, 6, 0 |
| tau_F^cal, lambda^cal | 100 windows, 0.05 per window |
| beta | 20, 10, 6, 4 (noisy runs); infinity (deterministic) |
| eta_g | none declared; 0 by default |
| Q_A | 1 (UNIFIED:475) |
| trigger | 2.0 into M at cell 0 at moment 10 (UNIFIED:478) |
| links | [(1, w_f, w_b)] (UNIFIED:486) |
| perception (not in the cone field) | r_c 2, lambda_1 0.5, pi-hat_0 0.9, rho 0.999 (UNIFIED:530) |

"none fitted" (SPEC:122).

### 1.12 What is random

- each eligible unit's firing, Bernoulli(sigma(beta·m)) (`field_law_stochastic.py:27-34`);
- the number of moments per window, Poisson(kappa·U_t) (`clock_gate.py:47-55, 62-63`).

Everything else is deterministic given the firings (UNIFIED:441). At beta = infinity only the clock is random. Trigger placement and constants are drawn at random only in the sweeps (`H/proofs/REFUTATION.md:68-73`).

### 1.13 What the law excludes

SPEC:150-156; UNIFIED:577-580:
- cells do not enter or leave;
- the order's field E does not drive motion;
- departure does not oscillate;
- no phase;
- no depth dimension;
- not fitted to any data.

---

## 2. Whose is each ingredient

### 2.1 The dossier's source for the owner's words

The dossier cites `notes/reconciliation-20261107/DECISIONS.md` on another machine (`/Users/wrm/...`; START-HERE:3; UNIFIED:31). That file is not in this repository. A search found no `DECISIONS.md` with these entries, and no file containing the 23:05 words "most fucking certainly". So every attribution below is as the dossier reports it and cannot be checked here.

### 2.2 (a) Attributed to the owner, with the dossier's quote and location (all 2026-11-09 CST unless dated)

- **Reality is the outside:** "The outside" (08:44, "his pick of a button"). ASSUMPTIONS:47; UNIFIED:82.
- **The order is deterministic:** "the inside and the cone itself is deterministic" (09:10). ASSUMPTIONS:48; UNIFIED:83.
- **Light-cone reading:** 2026-11-08 16:12, "as recorded in THE-THREAD-PROVED §1". ASSUMPTIONS:49; UNIFIED:81. No quote is given.
- **Cross-section open:** "Still to be chosen" (00:44). UNIFIED:84.
- **Moments:**
  - "we're modeling across moments (of ____) rather than definitionally across time" (10:58);
  - the blank filled by "persuasive information uptake / active firing" (12:52). UNIFIED:87; ASSUMPTIONS:75.
- **Quiet freezes:** "when only unpersuadable noise occurs, Δs_t → 0 and the wave state freezes in moment-space without decaying across quiet calendar time" (12:52). REFUTATION:47; UNIFIED:455.
- **Network form:** "You wrote a Recurrent Neural Network and didn't recognize it ... IS a kinetic Ising / asymmetric Hopfield-Boltzmann recurrent neural network" (12:52). ASSUMPTIONS:64.
- **Persuadability gates exchange:** "Fold persuadability π_i(s) ∈ [0, 1] directly into the neural coupling weights" (12:52 item 2). ASSUMPTIONS:68.
- **Persuadability has its own law:** "13:56 message" (opens on excitation and new order, closes on fatigue, relaxes to a baseline). Junctions are "voltage-gated and fatigue-gated". ASSUMPTIONS:70; UNIFIED:393. Fatigue's form is explicitly not his (ASSUMPTIONS:62).
- **Close-then-open:**
  - "fatigue-closing and relaxation toward baseline act on the cell's prior/resting state (closing the wake when E = 0), and arriving excitation E at moment s opens the gate from that resting state toward 1" (14:13). UNIFIED:380.
  - "with close_then_open as the canonical persuadability order" (14:26). UNIFIED:88.
- **Declared clock constants:** "Declare default values for the clock constants" (15:00 item 3). The values themselves are the agent's. ASSUMPTIONS:76.
- **Multiplicative excitation (about 15:56):** the "and" reading of his 2026-11-08 23:49 premise "it is only through persuasion that they are activated to orient around an updated projection of order". UNIFIED:89; `integrated_law.py:128-131`.
- **Sender's gate kept** (about 15:56). UNIFIED:90. No quote is given.
- **Lattice question:** "Have you considered that the cells are just lattice coordinates sort of?" (10:24). ASSUMPTIONS:54.
- **Waves:**
  - "consider that the expression space is akin to electron waves ..." (10:41);
  - "it is not dotted with occupancy per se rather it's waves and clusters of activation" (10:41);
  - "the right data would reveal this" (10:48, H-M).
  ASSUMPTIONS:55; UNIFIED:589.
- **Triangulation (basis of R9):** "triangulation between position in the excitement space, A, and a point on the surface of the cone" (09:24). UNIFIED:304.
- **Standards he set:**
  - "this model is going in front of a panel of phds to be defended. your bar is entirely too low for just updating it" (08:54);
  - "Prove whether you should or shouldn't. That is the standard" (10:29);
  - "table stakes" (11:24).
  UNIFIED:100-102.
- **Data:** "Rethink first" (D-1, 00:33); "Does not stand" (D-3, 00:35). UNIFIED:105-106.
- **18:08 rulings 1-4** (two timescales, symmetric poles, cells may differ, longer links). Paraphrased; fragments quoted:
  - "tau_F_cal=..., lam_cal=..." (UNIFIED:483; ASSUMPTIONS:77);
  - "kM_K defaulting to kK when symmetric_poles=True" (UNIFIED:484).
  - The four rulings in full are not quoted anywhere in the dossier.
- **20:13 order:** place the cells in the cone. His written range "π/N < 2α₀ ≤ 2π/N (i.e. π/24 < α₀ ≤ π/12)". The agent notes that the first form gives no links and uses the second (UNIFIED:556).
- **Process remarks:**
  - 17:45: "who ever even said that all of these cases are mediated by region? ... idk why we would expect this to be some sort of variable that travels" (REFUTATION:12);
  - 17:55: "i'm not gonna sit here and just sign off on token usage when retarded assumptions are snuck in ..." (ASSUMPTIONS:3).
- **2026-11-08:**
  - "if there is no rule of motion then you should absolutely figure out what the rules of motion are ..." (PROOF-DYNAMICS:3);
  - "i'm already certain that "moments" in the model do not necessarily represent moments across time" (PROOF-DYNAMICS:33);
  - "consistent with relativity in timespace" (PROOF-DYNAMICS:36);
  - "Wave amplitude" (2026-11-07, PROOF-DYNAMICS:38).

### 2.3 (b) Agent's choices

ASSUMPTIONS ledger, `H/proofs/ASSUMPTIONS.md:45-79`:
- locality, one cell per moment: an agent's choice, though nearest-neighbour is now his default (:52);
- the ring N = 24 at one level (:53);
- fixed cells, waves over them (:54);
- a fixed population: "Not ruled" (:34, :57);
- two units per cell, the movement and the counter (:59);
- binary firing with refractoriness R (:61);
- fatigue as spike-frequency adaptation, tau_F and phi (:62);
- the load G common to every cell and ungated (:66);
- the retarded read at one cell per moment (:67);
- the product gate pi_i·pi_j (:69);
- the perception design (:74);
- Poisson ticks, kappa = 0.25, S_max = 6 (:76);
- the calendar values, and the reading that calendar relaxation is added to the per-moment one (:77);
- every firing registers, including an unpersuadable cell's (:78);
- all other declared values: "chosen to display the law and not fitted" (:79);
- the Hopfield / chiral split, "named in his 12:52 message" (:65);
- the loop's direction E -> S -> I -> O: "Premise only" (:58).

Elsewhere in the dossier:
- equal weights on every link whatever its length (SPEC:52);
- the rate eta_g, with no value declared (START-HERE:67);
- P8, excitable cells, "the one premise taken from the literature rather than from Billy" (PROOF-DYNAMICS:39-41).

**UNIFIED §10's own list "Still agent choices after 18:08"** (UNIFIED:1507): "the fixed population of cells, binary firing with refractoriness, the form of fatigue, the retarded read at one cell per moment, the product gate, and every declared value." The items next to it:
- UNIFIED:1505, "(20:13) The cone field's choices: whether cells move by §5.13's level motion at all (W-050 keeps the theory silent on motion), and what each window link carries. The code gives every link the law's (w_f, w_b), an agent's choice."
- UNIFIED:1506, "[R] Agent's reading of Ruling 1 (18:08), not ruled: the calendar relaxation is added to the relaxation inside moments rather than replacing it."

### 2.4 (c) Taken from Obelisk's existing objects

- `cone`, `Geometry.lean:179`;
- the slab, `Interior.lean:189`;
- `shadowOf`, `Interior.lean:1403`;
- `halfWidth`, `Wedges.lean:197`;
- `mem_wedge_iff_angle`, `Wedges.lean:211`;
- `WedgesApart`, `Wedges.lean:261`;
- `unionGap` / `unionGap_union`, `Wedges.lean:420, 442`;
- `segA`, `CircleSegment.lean:28`;
- `interior_share_single`, `CircleSegment.lean:632`;
- `positive_gap_barrier`, September archive `DynamicsCertificate.lean:85`;
- Obelisk's (h, d, theta) coordinates and the compass poles global 0°, output 90°, local 180°, input 270°.

Sources: SPEC:9-20, 32-35; VERIFICATION:54-71. The level, setpoint and triangle (R9) are the dossier's own derivations (UNIFIED:301-318), not Obelisk objects. The motion rule, firing law, gate, clock and two poles have no Obelisk source.

---

## 3. What the law says about each Obelisk object

### The axiom A

- A is the cone's apex. The cone's interior is "the order", which holds A's imprint Q_A and every deposit (UNIFIED:54; SPEC:13, 46).
- In the dynamics, Q_A cancels from every newly-read quantity (§1.5 above; `field_law.py:103, 130`). So A has no causal role in firing, gating, the clock or motion beyond the cone's shape.
- The counter K is counter to the movement M (it reads n_M), not to A (SPEC:73-74).

### L1

Silent. No variable is L1, and no "A operative" condition appears in SPEC or `cone_3d_law.py`.

### L2 / activation

Here is what the dossier itself says.
- R7, "Activation is the signal's size, a separate quantity" (UNIFIED:275).
- R8, "[R] One candidate for E is W-082 activation, the salience of A, read as the strength of A's imprint at a cell" (UNIFIED:299). E does not enter the motion (SPEC:153).
- Measurement: "Activation. W-082: how strongly cells recognize A. ... Given from outside in the minimal law (W-055); in the field law it is the units' firing." (UNIFIED:1296).
- Stance, "For or against A, coded separately from departure" (UNIFIED:1281), is a ruling item, open.

What plays the role:
- The only candidates are firing (both poles) and uptake U.
- Two features are formally parallel to W-082's "friction against or contribution towards the salience of the A": firing of either pole raises uptake, and motion depends on the sum of both poles (SPEC:117-120; Lean `move_swap_poles`, `ConeDynamics.lean:609`).
- But nothing that fires is about A: A's imprint cancels.
- W-082's binding says "effort or resources, and successful effects do not by themselves establish activation".
- Apathy has no counterpart that refers to A. A dark cell is simply unexcited, and a fully dark system has no moments at all (START-HERE:38; SPEC:112).
- The dossier's "in the field law it is the units' firing" computes activation from cells.

### The gap and L3

- The law's "gap" (UNIFIED) is the per-cell setpoint distance g = d/sqrt2, explicitly not Obelisk's gap (SPEC:16-17).
- The drawing gap `unionGap` is computed only on a grid inside the slab, and the code refuses cells below h = 0 (SPEC:35, 98; `cone_3d_law.py:178-180`).
- L3 (normalized signed change in residual volume, S27/S45) is never computed.
- The law has no term that increases any cell's departure (SPEC:155), and no cell appears.
- Whether residual volume then only shrinks is not established: moved cells leave the slab, and rho grows (§1.9).

### Height

- Height changes only as a by-product of level motion, and only downward, without bound (SPEC:96).
- No independent height dynamics exists.

### Direction (azimuth)

- Fixed for every cell (SPEC:92; UNIFIED:564; Lean `azimuth_invariant`, `ConeDynamics.lean:1028`, and `cell_azimuth_wind_zero`, :1032).
- What turns is activation over fixed cells (CONJECTURE-RESOLUTIONS:32).

### Departure

- Only decreases, by g <- g·exp(-eta_g pi u); never oscillates (SPEC:95, 155).

### Agents

- No object in the law is "whatever moves cells toward a target pattern and back to it when disturbed".
- Cells move only toward their own geometric setpoint, monotonically. Nothing returns anything when disturbed.
- UNIFIED:195: "On a fixed ring, an agent is a pattern over cells (§6.4, P4; §6.6, π-E2)."
- PROOF-DYNAMICS:38 adopts "an agent is 'a cluster of content whose expressions form a pattern...'".

### Work / energy

- Silent. No work, capacity, density or energy variable.
- The only resource-like quantity is fatigue F, which accrues with firing (phi·a) whether or not anything moves (SPEC:83).
- Motion has no cost.

### Cells appearing and leaving

- Excluded: "fixed; it does not enter or leave" (SPEC:11, 152).
- The fixed population is an agent choice, "Not ruled" (ASSUMPTIONS:33-34).

---

## 4. What it predicts that could be checked, and what its own tests found

### 4.1 Predictions as stated

- **With no constant fitted** (UNIFIED:1289-1293):
  - between looks with no persuasive uptake, place must not change (C3D4);
  - a cell's gap never grows (C3D3);
  - cells whose windows miss exchange nothing directly;
  - links close in the order the windows set.
- **Forbidden outright** (REFUTATION:93-147):
  - E2, spread faster than one cell per moment / S_max per window (beta = inf, G < theta);
  - E3, more firings than refractoriness allows;
  - E4/SP2, the untriggered pole firing before the triggered pole's first firing reaches it;
  - E1, no change across a quiet gap, which since 18:08 holds for the wave state only.
- **Since 18:08:** repeat-response size should depend on quiet-gap length. A monotone rise is not proved (REFUTATION:37; UNIFIED:936, 1364).
- **Direction:** "That the reverse never occurs noise-free is the one direction result strong enough to state as a prediction. It is not proved." (REFUTATION:205).
- **Not predicted** (REFUTATION:207-214): ignition, whether an episode ends, the counter/movement order within a quadrant, first-surge size.

### 4.2 Its own tests (all simulated; none on data)

- **E2:** 0 violations in 1,507 noise-free waves; 41 of 744 noisy waves outran the cone (REFUTATION:128).
- **E3:** 0 forbidden firings in 2,251 waves (REFUTATION:135).
- **E4:** 1,505/1,505 noise-free; 742/744 noisy (REFUTATION:140).
- **E5 (law before 18:08):** in runs with more than 120 first firings the median repeat/first was 0.004, with 439 of 481 under 10% (REFUTATION:158).
- **Since 18:08:**
  - arm E after 400 quiet windows: median 1.035 [0.917, 1.275], 100 of 125 at 90% or more;
  - arm E after 40 windows: 0.071;
  - arm F at 400 windows: 0.793;
  - only 54 of 240 first episodes under every 18:08 default ended within 150 windows.
  (REFUTATION:180-192; UNIFIED:941-953)
- **E6:** 100 of 150 waves still running at 1,500 windows, median 1.8 firings per window (REFUTATION:194-197).
- **E7:** strictly reversed 0/1,507 (noise-free) and 8/744 (noisy); strict loop order 768/1,507; summed phase in loop order 1,270/1,507 (REFUTATION:199-203).
- **Symmetric poles at the declared constants:** 1,702 movement firings in 300 moments against 290 before, near the ceiling of 6 per moment (UNIFIED:968-977). 20 of the 138 earlier tests fail under the 18:08 defaults (UNIFIED:978).
- **Rerun status:** none of the [N] figures used for C-007, C-011, C-035 and C-037 has been rerun under the symmetric poles (CONJECTURE-RESOLUTIONS:5; UNIFIED:1047).
- **Quadrant score check 4:** Q2 failed in both sets (UNIFIED:1211-1218). Bias falls with particles (UNIFIED:1221-1230).
- **Declared failures over the day:**
  - persistence under load failed three times (F3, A4, S1);
  - the symmetric null failed (S2a);
  - P2 failed;
  - PP4 and PP7 fail under the law;
  - CE7b placed 0.875 against a declared 0.9.
  (UNIFIED:1487-1488, 1483)
- **The cone field's 9 tests:** all pass by VERIFICATION:78. Not rerun by me.

---

## 5. Every statement about real data and its outcome

**The current law (UNIFIED §5 / §5.13) has never touched data.**
- UNIFIED:29, "Nothing in this document was fitted to data, no data were touched".
- UNIFIED:1489, "Nothing here is about reality."
- SPEC:156, "Not fitted to any data."
- VERIFICATION:84, "No data: nothing was fitted or tested on any record."
- CONJECTURE-RESOLUTIONS:13, W-050 "not tested on data".

**Real-data tests in the dossier are all of the superseded 2026-11-08 law** (Wilson–Cowan rate network plus probability clouds, PROOF-DYNAMICS §5).

- **Black Lives Matter weekly split, 2017–2025.** "the law reduced to stays-put. Nothing beat stays-put." Closed by "Yes, redesign" (PROOF-DYNAMICS:229-232).
- **Event study, 31 episodes, 2012–2025** (PROOF-DYNAMICS:234-248):
  - directed law 0.797 (validation) / 0.961 (holdout); undirected 0.751 / 0.820; persistence 0.594 / 0.894; average response 0.857 / 1.015;
  - countermovement searches peaked after attention in 5 of 5 holdout episodes, and pro-police events after protests in 4 of 5;
  - the loop's direction was not supported, since the undirected law did better;
  - decay after a surge was not supported.
- **Earlier remark:** "stays put" beat every rule on the sparse BLM record (PROOF-DYNAMICS:23).
- **Tension (exploratory, episodes already used)** (PROOF-DYNAMICS:291-308):
  - rank correlation with surge length +0.56 over 15 episodes (+0.51 without Floyd), and +0.66 with size;
  - the EPU index runs the wrong way;
  - critical-slowing specifics not supported;
  - inside the law: directed 0.797 -> 0.628, undirected 0.751 -> 0.756, persistence 0.594 still wins;
  - normalized: directed 0.663, undirected 0.682 / 0.641, "Persistence (0.594) still wins."
- **Generalization, 142 episodes across four movements** (PROOF-DYNAMICS:314-321):
  - countermovement does not lag (26 after, 29 before);
  - tension rho -0.22 for size and -0.07 for persistence;
  - frozen law worse than persistence (better on 61, worse on 81);
  - "not general laws of movements".
  - The owner later ruled this test "Does not stand" (UNIFIED:106, 1357).
- **Holdouts:** the BLM holdouts are used up; confirmatory tests need new episodes and his go-ahead on downloads (UNIFIED:1357-1358).

---

## 6. What ConeDynamics.lean proves versus what the dossier claims proved

**Status.** The file is untracked (git status) and is wired into `Obelisk.lean` and `reproduce.sh` as uncommitted diffs. It contains no `sorry`. `check/ConeDynamicsAxioms.lean` prints axioms for 70 declarations. I did not build it.

**What it proves:**
- **Dictionary for one Cell** (depth >= 0, lean > depth):
  - sigma^2 = d(d + 2D) (:77) and sigma^2 = rho^2 - D^2 (:82);
  - 4·Area = sigma^2, with Area defined as the handoff codes it (:86-99);
  - g·sqrt2 = d (:102);
  - g·|A s*| = sigma^2/2 (:111);
  - the setpoint lies on the generatrix (:125);
  - halfWidth = arccos(D/rho) (:134), = arccos segA (:143), = 2·arctan(sqrt2 g/sigma) (:169);
  - halfWidth = 0 inside (:153);
  - the interior-share identity with `interior_share_single` for 0 < D <= 1 (:251);
  - `tentGap_adds`, a direct re-export of `unionGap_union` (:283-287).
- **Level motion** as a function `Cell.move` with an arbitrary nonnegative rate r (:298):
  - theta held (:323); g multiplied by exp(-eta r) (:328); sigma held (:335);
  - r = 0 leaves the cell unchanged (:350);
  - halfWidth does not increase (:393); links only close (:454); setpoint depth does not decrease (:472);
  - over a list of rates, g = g0·exp(-eta·sum) > 0 (:487, :497); theta invariant (:502).
- **Quiet windows**, `Field.quietStep` (:520):
  - defined to leave `cell` unchanged and to relax fatigue and pi;
  - `quiet_cell`, `quiet_halfWidth`, `quiet_links` and the closed forms for fatigue and pi (:537-583) follow from that definition.
- **Toy definitions:**
  - `conductance` = product, zero when pi_i = 0 (:586-590);
  - `uptake` defined as sum of pi_i·t, zero when pi_i = 0 (:593-598);
  - `move_eq_of_product_zero` (:601);
  - `move_swap_poles`, which is commutativity of uM + uK (:609-614).
- **Ring geometry:**
  - equal-spaced cells of one half-width are linked iff the shorter arc times pi/N is less than alpha (:798);
  - C3D1's link half: for pi/N < alpha <= 2pi/N, linked iff neighbours (:828);
  - no link at alpha = pi/N (:870);
  - C3D2's link count, five each side (:905).
- **C-035, "structural half":** two MomentStates with the same cell and different rate have different next cells (:982). The rate is an arbitrary field of the structure.
- **Azimuth winding of a cell's own direction is zero** (:1028-1034).

**What it does not contain:**
- no activity, firing, margin, refractoriness, fatigue update from firing, persuadability law, order, deposits, retarded read, clock or Poisson ticks;
- no link between u in the motion and the network's exchange current;
- nothing about the network's dynamics;
- the quiescence theorems hold because `quietStep` is defined not to touch cells; "no moment ticks when U = 0" (C7/T9/TT1) is not formalized.

**Dossier [M] claims with no Lean counterpart:**

*Geometry and the thread results*
- Theorem C (a), (b) and its corollary (UNIFIED:167-175).
- R1 to R8 (UNIFIED:203-299).
- R9(a), (b) the window and horizon, (e), (f), and R9 in Minkowski form. Lean has only the algebraic identities in (D, rho) coordinates.
- The W1/W2 wave-pass theorems (UNIFIED:593-603).

*The law's machinery*
- Propositions 1, 2, Fix 2 and 3 (UNIFIED:609-624).
- M1 to M6, M3 and the coherence-bound statements (UNIFIED:626-662).
- N1, N2 (exact concave likelihood), N3, N4(a,b), N5 / T8 (UNIFIED:675-683, 1090-1136).
- P1, P2, P3, P6 (UNIFIED:691-712).
- C1 to C10 including C4 and C5 (UNIFIED:721-747).
- T1 to T5 (UNIFIED:767-822).
- pi-E1 and pi-E4 (UNIFIED:828, 869).

*Perception and inference*
- PP1, PP2, PP6, PP9, PP10, PP11 to PP14 (UNIFIED:889-912).
- QI1, QI2, QI7, QI8, QI10 (UNIFIED:1153-1204).
- Encoder E3 to E5, E8, E10 (UNIFIED:1254-1259).

*Rulings and the cone field*
- TT1 and its corollary (UNIFIED:930-936).
- SP2, SP3 (UNIFIED:956-959); HC1, HC3, CP1, CP3 (UNIFIED:987-997).
- E1 to E4 of REFUTATION (:97-147).
- CD2 (WedgesApart iff no shared direction).
- CD3 as a grid fact (Lean re-exports the measure-theoretic lemma, not the grid count).
- C3D1's claim that "the field is §5's law firing for firing".
- C3D5's claim that an unpersuadable cell takes nothing up under the law's exchange (Lean proves it only for its own toy `uptake`).
- C3D6's claim that a counter-triggered run moves cells exactly as a movement-triggered one.

VERIFICATION:82 says it outright: "The law's own theorems (C3D1 to C3D6) are proved on paper in UNIFIED §6.9 and checked in Python. They are not in Lean." START-HERE:65 defines "[M] means proved, in UNIFIED or in Obelisk's Lean". Many [M] proofs in UNIFIED are one-line arguments about code behaviour: for example C3D4, "the motion acts only inside a moment (§5.13), and the calendar step touches only F and π (TT1). ∎" (UNIFIED:1034).

---

## 7. Conflicts with rulings in theory/APPROVALS.jsonl

Each entry gives the `verbatim` field, then the dossier line, then whether the conflict is with his words or with the agent's `binding`.

### W-016 (line 51)

- **Verbatim:** "no, nothing can be placed inside the cone."
- **Dossier:**
  - "Below it opens a cone. The cone is the order: everything that follows from A." (UNIFIED:54);
  - "The order keeps A's imprint Q_A and every deposit made so far, and only gains" (SPEC:46);
  - "each firing deposits one unit ... into the order" (SPEC:84).
- **Whose:** against his words, the law places content (deposits) in the cone's interior. The binding's scope ("Occupants lie on or outside the lateral surface") limits the ruling to occupants. Cells themselves are kept outside (d > 0, `cone_3d_law.py:47`), so there is no conflict on cells.

### W-020 (line 55)

- **Verbatim:** "In theory, sliding straight out would constitute another A altogether"
- **Binding scope:** "the cell domain is ... height < 1 for every cell."
- **Dossier:**
  - `ConeCell` accepts D = 0, i.e. h = 1, off-axis (`cone_3d_law.py:47`);
  - Lean `Cell` has depth_nonneg 0 ≤ depth (`ConeDynamics.lean:32`);
  - "At D = 0 the window is a half circle" (UNIFIED:312);
  - CD1 samples D from 0.0 (`test_cone_3d_law.py:33`).
- **Whose:** a conflict with the binding's domain. Since motion only increases D, motion never creates such cells; initial placement allows them.

### W-024 (line 59)

- **Verbatim:** "Can change"
- **Binding:** "Azimuth is free per cell across moments ... Supersedes the lead session's fixed-azimuth default."
- **Dossier:**
  - "The cell keeps its level σ_i and direction θ_i" (SPEC:92);
  - "Motion in direction θ is not part of the law" (CONJECTURE-RESOLUTIONS:45);
  - Lean `azimuth_invariant`.
- **Whose:** his words permit change. A law that never changes azimuth does not contradict a permission, but it excludes what he permitted. It collides directly with the binding's withdrawal of the fixed-azimuth default.

### W-025 (line 60)

- **Verbatim:** "Different heights at different moments"
- **Whose:** no conflict. Heights change (SPEC:92, 96), but only downward and only coupled to departure along a level.

### W-054 (line 89)

- **Verbatim:** "3" (selecting "An agent is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell"; the option text is the head's).
- **Dossier:**
  - "On a fixed ring, an agent is a pattern over cells" (UNIFIED:195);
  - P7 adopts "an agent is 'a cluster of content whose expressions form a pattern with a reference state as an attractor...'" (PROOF-DYNAMICS:38);
  - C-037 reading: "A persuadable patch melds into one slow metastable unit" (CONJECTURE-RESOLUTIONS:71).
- **Whose:** conflicts with the option he picked, and with the binding's "not one cell and not a cluster of cells". He rejected option 2 (a cluster).

### W-055 (line 90)

- **Verbatim:** "Keep it given from outside"

### W-077 (line 123)

- **Verbatim:** "Both hold. Focusing on measuring L2 is a research priority: finding a justified way to obtain activation. Obelisk then receives that value from outside; the theory itself does not calculate it from the cells. This approves no particular measurement method, way of combining cell values, or new equation."
- **Dossier (against W-055 and W-077):** "Activation. ... Given from outside in the minimal law (W-055); in the field law it is the units' firing." (UNIFIED:1296).
- **Whose:** this is the dossier's own statement and conflicts with both verbatims. The law itself never names an L2 variable, so the conflict is in the dossier's reading, not in the equations.

### W-082 (line 128)

- **Verbatim (excerpt):** "how strongly the actors (cells agents whatev) across the system recognizes or observes A as existential, nontrivial to the system ... it is about a cell or agent's friction against or contribution towards the salience of the A. low activation = something like apathy towards the A or not ever considering it in within-system engagement"
- **Dossier:**
  - activation as "the units' firing" (UNIFIED:1296);
  - activation as "the signal's size" (UNIFIED:275);
  - firing driven by neighbours, load and newly read deposits, in which A's imprint Q_A cancels (§1.5).
- **Whose:**
  - Against his words: nothing a unit does refers to A, so "the units' firing" is not recognition of A.
  - Against the binding's "effort or resources, and successful effects do not by themselves establish activation": firing is effort-like.
  - Not a conflict: UNIFIED:299 offers W-082 only as an [R] candidate for E, which does not enter the motion.

### W-083 (line 129)

- **Verbatim:** "remember we're not necessarily talking about social systems here. nothing in the theory requires human domain"
- **Dossier:** the poles are named "movement" and "counter"; P8 excitability is grounded in social-movement sources (PROOF-DYNAMICS:39-41); all data tests are on US social movements (PROOF-DYNAMICS §12-14).
- **Whose:** the equations are domain-free. The motivation and every data test are social. No conflict with the words in the law's form.

### S27 (line 12)

- **Verbatim:** "L3 is the normalized signed change in residual volume (S26). The governing dynamics are a separate object: the law that drives that change."
- **Dossier:** the law drives per-cell setpoint distance g, not residual volume. Residual volume is computable only for cells in the slab, and moved cells leave it (SPEC:96-98).
- **Whose:** the law does not drive "that change" in a form S27's L3 can read once cells move below h = 0. It is a candidate for the slot S27 names, but it does not connect to L3.

### S29 (line 14)

- **Verbatim:** 'Section 4 is accurate. One wording change: "A relation between activation and change" becomes "A relation between L2 and L3".'
- **Whose:** no L2 or L3 appears in the law. No conflict, and no relation supplied.

### S46 (line 26)

- **Verbatim:** 'The general theory uses moments in order and nothing more; each application chooses continuous or step-by-step. Moments are not a fourth axis. My words: "i think the general theory should be independent of 'time' itself. it should be moments, so yes, 1 is correct."'
- **Dossier:**
  - a second, calendar timescale on which state changes with no moment: "Fatigue and the resting gates also relax per calendar window" (UNIFIED:337);
  - "the calendar step changes only F and π" (UNIFIED:934);
  - "a quiet system has no moments" (START-HERE:38).
- **Whose:** in tension with "moments in order and nothing more" and "independent of 'time' itself". State changes across calendar windows in which no moment exists. The dossier attributes this two-clock structure to his 18:08 Ruling 1, which I cannot check. As an application/hypothesis it is permitted to choose its clock, so this is not a contradiction at the level of the general theory.

### Others checked

- **W-050 (line 85),** verbatim "The second". The dossier presents the law as a hypothesis under test (SPEC:5; CONJECTURE-RESOLUTIONS:25-27): consistent with his word. The binding adds "No motion rule enters CURRENT-POSITION, RULES or CLAIMS". The uncommitted Lean file puts the motion rule into `theory/proofs/lean/` and the root import (`Obelisk.lean` diff), which the binding does not list. The file says "Nothing here adopts it" (`ConeDynamics.lean:13`). The owner's 2026-11-09 23:05 ruling quoted in the brief is not in the repository.
- **S50 (line 30),** verbatim includes "The state space surrounds the cone and the state's expressions, stays between base and apex levels". Level motion takes cells below the base (h < 0) without bound (SPEC:96). This conflicts with the approved item text (not his quoted "My words" part, which defines residual volume).

---

## 8. The owner's own hypotheses

- **"it is activation converted to progress, and for the system to maintain stability, activation would need to be lower in response or else it exhausts energy without progress"** (`origin/origin-2026-09/proof-bundle-and-session-seal/obelisk-session-seal-2026-09-23-v2/prior-seal/audit/DIALOGUE.md:457`).
  - Touched only partly.
  - Firing accrues fatigue regardless of whether any cell moves (SPEC:83). Fatigue closes persuadability (SPEC:62), which reduces both exchange and motion (eta_g·pi·u). Before 18:08 this produced "exhaustion" (REFUTATION:47-58).
  - There is no progress variable feeding back on activation. "Lower activation in response" to progress does not exist.
  - At the default eta_g = 0 there is no progress at all.
- **"the closer to zero shrinkage (axiomatic cone), the greater the effort per unit of progress"** (same DIALOGUE.md:386).
  - Touched incidentally, not by design. With g' = g·exp(-eta pi u), the uptake needed per unit of absolute g reduction is about 1/(eta·pi·g), which grows as g -> 0, and g never reaches 0 (SPEC:93).
  - Uptake carries no cost, and the dossier never links this to his words.
- **"loops all the way down" (C-036:20; "people still go to work and go through the motions and run their progrommatic loops").**
  - The law's quiet is the absence of all firing and all moments (START-HERE:38; SPEC:112). Persistence is non-change, not maintenance by running loops.
  - The dossier recasts part 2 as "[R] maintenance is the cells' standing state between moments, which nothing erodes" (CONJECTURE-RESOLUTIONS:62).
  - Part 3 is not modelled (CONJECTURE-RESOLUTIONS:63).
  - C-036's prediction assumes "a steady regime with L2 > 0" (C-036:33). The law's quiet state has no activity, so under the dossier's "activation is the units' firing" it would read L2 = 0, which CURRENT-POSITION:183 calls an incompatible pairing for a reading.
- **Clustering of cells that activate as a mini collective; a charge as catalyst (C-037:12).**
  - Touched numerically: a persuadable patch melds into one slow metastable unit (690 against 6.9 steps, P4) and travels with the wave (pi-E2) (UNIFIED:697-704, 831-846). Both are [N], from the law before 18:08.
  - The charge correspondence is a reading only: "[R] Persuadability raises conductance as charge raises coupling" (CONJECTURE-RESOLUTIONS:73). C-037:22 defines charge as a latent factor with no position, entering only the transition law. Persuadability is per-cell state with its own dynamics.
  - The oscillating departure (C-037 part 1) is not represented (SPEC:155).
- **A pulsating envelope in equilibrium "until it's very evidently not" (C-038:16).**
  - Not touched in geometry: departure is monotone non-increasing and cells cannot appear or cease (SPEC:152-155).
  - Activity does circulate (E6) but leaves the envelope unchanged at eta_g = 0, and only contracting at eta_g > 0.
  - No regime shift or rearrangement is possible.
  - Critical slowing appears only in the superseded tension term (PROOF-DYNAMICS:263-298).
- **Disruption should leave residue rather than "the baseline just defaults back to the cone" (TC-016:18).**
  - At eta_g = 0 a disruption leaves no geometric residue. The residue sits in the order (permanent deposits) and in fatigue and gates, which relax per calendar window.
  - At eta_g > 0 the only geometric residue is movement toward the cone, kept permanently. Nothing ever moves a cell away from the cone.
- **"when we have an unfinished shared project that is when social cohesion is best"** (`sources/primary/shared-project-open-mechanism.md:27`).
  - Silent. The law has no project, no remaining-work quantity and no cohesion variable.
  - The superseded law called the symmetric weights "each cell's cohesion" (PROOF-DYNAMICS:111), but that is a weight, not a state.

---

## 9. What I did not read

- Lines 1678–2023 of UNIFIED were read; that part is the test index, citations and Appendices A–B, read in full.
- **The dossier's cited sources, not in this repo:**
  - `notes/reconciliation-20261107/DECISIONS.md` (the owner's verbatim rulings, including 18:08 and 20:13 in full);
  - LAW-AS-NETWORK, MOTION-INTEGRATION, THE-THREAD-PROVED, DECISION-FIXED-CELLS, FIELD-SIMULATION-PLAN, the wave-pass reports;
  - the other py files: `kinetic_ising.py`, `perceived_law.py`, `quadrant_inference.py`, `sweep.py`, `recovery.py`;
  - the run logs.
- **Lean dependencies:** `Wedges.lean`, `Interior.lean`, `CircleSegment.lean`, `Geometry.lean` were not read; their line citations were not rechecked.
- **Lean build:** not built; `ConeDynamicsAxioms.lean` was read only to line 60. The September `DynamicsCertificate.lean` was not read.
- **Other conjectures and positions:** C-007 and C-011 not read. CURRENT-POSITION was read only at lines 100-140, 180-200 and 255-293.
- **The brief's quotes:** the 23:05 ruling ("a law of motion can most fucking certainly be part of obelisk") was not found in the repo. Neither was the outside audit.
- **Not run:** none of the Python; the tests' pass status is the dossier's own claim.
