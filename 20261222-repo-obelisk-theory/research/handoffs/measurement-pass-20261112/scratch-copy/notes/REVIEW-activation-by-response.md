# Review: "activation by response" design and its simulation (reviewer-written, 2026-11-11)

Independent review. I did not write the design or the script. Tags: RAN = I ran it; READ = I read the code or text; ARGUED = reasoning only.
Reviewer scripts: `/private/tmp/claude-501/-Users-will-Developer-obelisk/86df4ae0-0580-43bb-8d0c-9276b92c0719/scratchpad/tools/review/rsim.py` (the same estimator and constants, generalised) and `.../tools/review/exps.py`; raw outputs are in `.../tools/review/out_*.txt`. The original script was not edited.

## Verdict

1. The arithmetic is correct and the design's table matches the output file (RAN, READ). The headline claims, though, hold mostly by construction: opponents are the same controller as supporters with the sign of the reference flipped, and the B placebo is matched exactly, with the same arousal, the same push sizes and no cross-talk between the channels.
2. **Breadth is a detection count, not a property of the system.** Adding one enforcer to 23 supporters drops it from 0.97 to 0.59. Growing the population of supporters from 24 to 96 drops it to 0.56 (RAN).
3. **Absorbed share measures how firmly the variable is held, which is close to "success/capacity", which the settled meaning rules out.** It is not a 0-to-1 number: it reads -1.77 for amplifiers, and 0.02 when all 24 actors are engaged and their effects cancel (RAN).
4. The unsigned route is fragile. Its magnitude ranks "5 of 24" above "24 of 24" at every push count. One asymmetry in salience makes apathy read like full support. One effort-diversion rule erases real holders (RAN).
5. The design is worth keeping as an instrument for "A figures in the actors' control loops". Before any real leg runs, it needs sham pushes, a matched rival statement as the placebo, and a correction for total gain.

## Code findings (all READ, with consequence checked where marked RAN)

- **L106, the opponent model.** The target is `gx*(rx - x)`, so the change in an actor's target per unit change in x is `-gx` whatever `rx` is. Opponents therefore answer pushes exactly as supporters do, by construction, and in a linear model absorbed share is identical for 12/12, 19/5 and 24/0 (0.92 each = 12/13). Result 1 of the design ("opposition reads as high as support") is a restatement of the model, not a finding.
- **L91-93 with L98-99, the arousal window.** For both A and B pushes `arousal_until = t_ev+200`. POST (60..160) always lies inside it; PRE (-100..-1) never does, because the previous event's arousal ends exactly at `t_ev-100` and the comparison is strict. Quiet slots ("p") never arouse. So the placebo matches the confound perfectly, and the quiet null fails perfectly, both by construction. Result 5 ("the placebo is necessary") shows only that a symmetric confound is removed by a symmetric control. Arousal touches only observation noise, which has zero mean, so the *signed* route is unbiased by it anyway; only its variance changes.
- **L84-85, the sign-reverting push rule.** Push sign is set by `d` when |d|>1.5. Pushes stay exogenous to the actions, so this is harmless in the linear windows. Under nonlinear actors (cap, dead zone) it ties push sign to state, and the slope then mixes regimes. Minor.
- **L157-167, the split-half estimator.** `g1*g2` over odd and even events is a correct bias-free square. It is used only in `sum|gain|` and `std sq`, neither of which is in the design's table. Fine.
- **L164, the breadth test.** |g| / sqrt(v_pl/S2) > 3 is a z-test with the variance taken from K placebo events, so at small K it is really a t-test with K degrees of freedom: apathy shows 0.02-0.04 false breadth at K=6. It assumes equal noise at A and B events. With 3x arousal at A and 1.5x at B it gives 0.09 false breadth (RAN).
- **L173-176, the absorbed computations.** `-sum_g` and `1 - slope_state` are correct for this plant because x = sum(actions) + d with unit weights, and the true push sizes are known with no error. Both facts are ground truth handed to the estimator: real systems give neither unit-weight actions nor exactly sized pushes. Absorbed share also assumes the loop settles inside POST. That holds for alpha=0.04 and G>=2.4 but not for slow loops. With alpha ten times slower, "5 of 24" reads 0.54 instead of 0.72 (RAN). With amplifiers at G=-0.72 the steady state should be G/(1+G) = -2.57, and the window reads -1.77 (RAN). The windows are tuned to the toy's speed.
- **L103-104, the copier rule.** Copiers track the mean *action* of the holders, not x. They count fully in breadth (0.97 in window 8). The design flags this. The concept problem is below.
- **L110, the saturation cap.** It is correct. Note that the "full stretch" response at L46-47 comes only from extreme d, where the target re-enters the cap: what gets measured there is the excursions of the push process.
- **L123, L144-145, the effort comparator.** "Effort" is the mean |observed action|, and that includes observation noise (sig times arousal). In apathy, 0.14 is pure noise. The real |output| is about 0 under apathy and about 0.04 under support. Result 3 ("it is not effort") rests on a comparator that is mostly noise.
- **Leakage.** No gains are read by the estimator. What it is handed: exact event times, exact signed sizes, the same size distribution for A and B, no coupling between channels, actions in the variable's units, and windows matched to the dynamics.
- **Table vs output file (READ).** All 10 rows of the K=48 table match the file, as do the numbers in results 5, 7, 8 and 9 (0.68/0.77/0.88/0.97; 0.70/0.51; 0.10/0.31; 3.5-5; 15-18%). Two omissions:
  - (a) The output's unsigned columns `exc.var` and `std sq` rank "5 of 24" (43.5) above "24 of 24" (24.0) at K=48, and the inversion holds at every K. Section 3 offers the unsigned route as the dates-only fallback and never mentions this.
  - (b) "Absorbed share steady from 6 pushes (within about 0.08)" is true of means across seeds. A single window at K=6 has a standard deviation of 0.08-0.15 across seeds. The full-stretch mean moves 0.09 (0.42 to 0.51).

## Experiments run (all RAN; K=48 pushes, 8 seeds unless stated; mean +- sd across seeds)

Columns: breadth (signed) / breadth_unsigned (a per-actor F-test v_own/v_pl at a one-sided 0.99865 level, matching 3 sigma) / absorbed (actions) / absorbed (state). My copy reproduces the original: apathy 0.00/0.00/0.00; thin 0.21/0.21/0.71; broad 0.98/0.66/0.94; conflict 0.97/0.64/0.92.

**1. Limited capacity.**
- A shared budget |tx|+|ty| <= 0.45 on actors who hold both A and B: 0.98/0.67/0.92, the same as without the budget. The budget barely binds, because outputs are small when the loop is strong.
- A diversion rule instead: during the 200 steps after a B-push, 50% of A-channel effort, including routine A work of 0.2, goes elsewhere.
  - 24 apathetic actors: breadth 0.00, unsigned 0.00, excess variance -0.008. No false activation, but the unsigned reading goes negative.
  - 5 holders plus 19 apathetic: **signed breadth 0.21 (correct); unsigned breadth 0.00, down from 0.21; excess variance -0.015.** Diversion of capacity at B makes the placebo subtraction *hide* real activation on the unsigned route. The signed route survives, because diversion is uncorrelated with the sign of the A-push.
- If diversion happened at A-pushes instead, it would create false activation on the unsigned route. See 5a.

**2. Pushes not from outside.** Push sign follows the recent trend in summed A-action with probability 0.8.
- Independent per-actor drift (OU, sd 0.05): no effect on apathy (breadth 0.00, absorbed 0.05). But drift alone, with random pushes, collapses **unsigned breadth under full support to 0.06**.
- A shared mood across actors (common OU, sd 0.05):
  - Apathy, pushes following the trend: **absorbed 0.32+-0.11**, breadth 0.03.
  - Apathy, pushes against the trend: **absorbed -0.25+-0.24**.
  - Support: unaffected (0.92).
- Regression to the mean of the shared mood mimics resisting the push. Per-actor biases fall below the breadth threshold but add up in the absorbed share. Absorbed share is the summary that endogeneity corrupts.

**3. Dead zone** (no response until |reference - x| > dz):

| dz | Broad 24/24: breadth | Broad 24/24: absorbed | Conflict 12/12: breadth | Conflict 12/12: absorbed |
|---|---|---|---|---|
| 0 | 0.98 | 0.93 | 0.98 | 0.94 |
| 0.3 | 0.94 | 0.84 | 0.99 | 0.93 |
| 0.6 | 0.93 | 0.76 | 0.96 | 0.89 |
| 1.0 | 0.80 | 0.56 | 0.96 | 0.87 |

The more successfully consensus holds the variable near A, the more it sits inside the dead zone and the less it reads. Conflict keeps everyone far from their reference and reads high. With the cap result, this means the instrument under-reads *both* ends: saturated conflict, and settled consensus with tolerances.

**4. Amplifiers (positive feedback, stable).**
- 24 actors at g=-0.03 (G=-0.72): breadth 1.00, unsigned 0.89, **absorbed -1.77** (steady state -2.57).
- 24 actors at g=-0.015: breadth 0.83, absorbed -0.53.
- 12 resisting at 0.5 and 12 amplifying at 0.5: **breadth 1.00, unsigned 1.00, absorbed 0.02.**
- 12 resisting at 0.5 and 12 amplifying at 0.45: breadth 1.00, absorbed 0.37.

Absorbed share is unbounded below. It reads zero when every actor is engaged and the two sides cancel. The design should say that absorbed share is a property of the variable (net loop gain), not of the actors, and that its sign carries information breadth discards.

**5. Common outside driver at A-pushes only.** 50% extra "sham" A-slots carry the signal but no displacement.
- 5a. Apathy, arousal 3x at A and 1.5x at B: signed breadth 0.09 (false), **unsigned breadth 0.69, equal to real full support (0.69).** Unsigned route completely fooled.
- 5b. Apathy, but actors move -0.038 x push size while the signal lasts: **breadth 0.97, absorbed 0.91, against real support at 0.96/0.93.** Indistinguishable from support on every column of the design.
- 5c. The same with +0.038: breadth 0.97, absorbed -0.89.
- **The sham push separates them:** absorbed computed at the sham events reads -0.01 for real holders and 0.90 for signal-followers. This is the single cheapest guard I found.
- Whether 5b is a false positive is ARGUED in the concept section: it is real when the signal is *about A*, false when it merely coincides with A-pushes.

**6. Observation noise that varies with gain.** Graded gains, total 12, all 24 actors truly respond:

| Noise allocation | Signed breadth | Unsigned breadth |
|---|---|---|
| Uncorrelated with gain | 0.86 | 0.63 |
| Rises with gain | 0.96 | 0.33 |
| Falls with gain | 0.76 | 0.49 |

- Detection rate by gain quartile, low to high: [0.52, 0.92, 1, 1], [0.85, 1, 1, 1] and [0.15, 0.90, 1, 1] respectively.
- Truth is 1.0 in every row. Breadth swings 0.76-0.96 on noise allocation alone.
- "Strongest holders are busiest" biases signed breadth *up* here, because the weak holders then become quiet and visible. The strong holders are detected anyway.

**7. Unsigned route only.** Thin (5/24) against broad (24/24), unsigned breadth:

| K | Thin 5/24 | Broad 24/24 | Separable? |
|---|---|---|---|
| 6 | 0.17 | 0.16+-0.14 | No |
| 12 | 0.19 | 0.39+-0.10 | Marginally |
| 24 | 0.21 | 0.55+-0.11 | Reliably |
| 48 | 0.21 | 0.66 | Yes |
| 96 | 0.21 | 0.76 | Yes |
| 192 | 0.21 | 0.80 | Yes |

- About 24 pushes are needed to separate them.
- Unsigned breadth never reaches the truth (0.80 at K=192).
- The unsigned magnitude (mean excess variance) reads 0.005 for thin against 0.002 for broad at every K. **It ranks them the wrong way round at any sample size**, because each actor's answer is g/(1+G), and that is larger when fewer actors hold.

**Extra M. Masking by total gain.**

| Window | Signed breadth | Unsigned breadth | Absorbed |
|---|---|---|---|
| 24 supporters | 0.97 | 0.70 | 0.93 |
| One enforcer (gain 30) + 23 supporters | **0.59** | 0.19 | 0.98 |
| N=96, all supporting | **0.56** | 0.11 | |
| N=96, 24 supporting | 0.25 | | |

Per-actor answer = g_i/(1+G). Anything that stiffens the variable (an enforcer, more holders) shrinks every individual answer, so breadth *falls when activation rises*. The 96-actor "all supporting" window reads 0.56 against a truth of 1.0, and "24 of 96" reads its true 0.25. A design correction: test per-actor answers relative to 1/(1+G_hat), with G_hat taken from the absorbed share, or measure each actor's answer to the *variable* (dl against the change in X) rather than to the push.

## Concept findings (ARGUED unless tagged)

**(i) Responsiveness is often compliance or rule-use.** The instrument detects any actor whose action is a function of the A-variable. Some examples:
- An arbitrageur keeping a token at $1 answers every push, because the redemption rule makes the deviation profitable. That is rule-use plus resources, which the settled meaning excludes.
- A compliance officer correcting deviations from a written rule answers pushes because the rule says so.
- A reward-trained agent in Leg 1 holds name X because matching pays.

In each case A figures as a *variable in someone's payoff or procedure*, not necessarily as recognised to be "existential and consequential to the system, a guiding reference for co-actors". The design's limit 5 concedes this. My point is that in two of the three real legs it is the *dominant* mechanism, not a residual.

**(ii) Absorbed share does collapse.** It does not collapse into "A in force" in sign, because it is sign-blind. It collapses into "the variable is stiff", which is an outcome: success and capacity of holding.
- One enforcer gives 0.98 (RAN).
- Endogenous pushes with a shared mood give 0.32 with nobody holding anything (RAN).
- A balanced resist-and-amplify population gives 0.02 with everyone engaged (RAN).
- A slow loop gives a lower reading for the same gains (RAN).

It should not be offered as an activation candidate on equal footing with breadth. It is a context quantity.

**(iii) "Opponents respond just as supporters do" is an artefact of the modelling.** It holds only for opponents who are controllers with a flipped reference and the same gain. Other kinds of opposition read differently:
- **Saboteurs or amplifiers**, who push further whenever the variable moves away from A: breadth high, absorbed negative (RAN, experiment 4).
- **Constant opponents** (the design's limit 2): read zero.
- **Exit or withdrawal**, opposing by disengaging: reads as apathy, although it is a stance toward A.
- **One-sided opponents**, who resist only moves toward A: half the slope, and a sign-dependent slope that the linear fit averages away.
- **Opponents who are the source of the pushes.** In real conflict the opposition's acts *are* the disturbances. The design's requirement of outside pushes excludes exactly the actors who define the conflict, and treats their actions as the push (RAN analogue, experiment 2).
- **Opponents who attack the comparison or the record** (B, or the observability of their own actions).

So "friction and contribution both read high" holds for one kind of friction.

**(iv) "Natural 0-to-1" fails for both summaries.**
- Absorbed share is G/(1+G). It is below 0 for any net amplification, unbounded as G approaches -1, and compressive above G of about 10: an enforcer at gain 30 and 24 holders at total 12 differ by 0.06. It depends on the units of the push and on the timing of the windows (RAN).
- Breadth is a share of significance tests. It depends on K, noise, N and total gain (RAN, experiments 6, 7 and M). As K grows it converges to "share of actors with any nonzero coupling", a binary per actor, which discards degree. It is bounded, but it is not a quantity of the system.

**Copiers and second-order activation.** A copier responds to co-actors, not to A. Breadth counts it fully (0.97). Under the settled meaning, "a guiding reference for co-actors" arguably makes *the holders'* A a reference for the copiers. That favours counting the holders' guidance, not the copiers' own recognition. As built, the instrument cannot tell an actor who recognises A from one who imitates whoever does.

**The 5b driver.** If the coinciding signal is news *about A* ("the pledge is under attack") and actors respond to that news, the reading is arguably real activation, and arguably closer to "recognition" than the controller picture. If the signal is incidental (a scheduled event that happens to coincide), the reading is a false positive. Only sham pushes and silent pushes (signal without displacement, displacement without signal) separate the two, and the design has neither.

**Where a zero would hide activation.** The cases are:
- Constant opponents.
- Saturated actors.
- Actors with a dead zone in settled consensus.
- Free-riders who recognise A but leave the holding to an enforcer (masking, RAN M).
- Windows with no pushes.
- Actors whose recognition shows in *what kind* of action they take rather than in how much of a scalar they do.

## Real legs (ARGUED)

**Leg 1, the language-model naming game.**
- *Most likely misleading result:* language models change their outputs after *any* edit to their context. Overwriting remembered partner names is a salient, game-relevant edit, while the placebo "token that plays no part" is not. The "apathetic by construction" agents will then read above zero: the asymmetry of experiment 5a/5b. Also, "exact reruns" are exact only if inference is deterministic, and hosted inference often is not.
- *Guard:* make the placebo a matched rival name of equal role, frequency and position, not an inert token. Add sham edits that rewrite memory with the same content. Check determinism by rerunning the twin with no push and confirming identical logs before trusting any twin difference.

**Leg 2, the baboon troop.**
- *Most likely misleading result:* the "push" (another animal moving away) is made by the actors themselves, and the response is mechanical neighbour-following. Against a fake centre from a time-shifted track, any spatially coupled animal reads higher at the real centre, whether or not "the troop stays together" is a reference. The placebo is too weak.
- *Guard:* estimate each animal's response to displacement of the group centre conditional on its nearest neighbours' motion, which partials out copying. Use as placebo a real but non-reference point that the animals can perceive (the centre of a random subgroup, or one non-leader's position), not a time-shifted ghost.

**Leg 3, the dollar-pledged token.**
- *Most likely misleading result:* readings track arbitrage profitability and liquidity. Price moves are largely caused by the measured addresses' own trades, which is endogenous and corrupts the absorbed share (experiment 2). Many addresses belong to one bot, which inflates breadth. After a collapse, speculators keep trading the deviation and read above zero. A volatile unpledged token's "minus one dollar" is meaningless as a placebo variable.
- *Guard:* use only pushes the measured addresses did not cause, such as market-wide or collateral shocks and oracle or venue events, identified before the data are opened. Cluster addresses into entities before computing breadth. As the placebo, use the same addresses' answers to the same token's deviation from a matched non-pledged level (for example $1.02), so salience and liquidity are held fixed.

## What I did not check

- Statistical calibration of the breadth test at small K beyond the apathy false-positive rate, and multiple-testing control across actors.
- The design's proposed split of answers into direct and through-co-actor parts. It is untested by its author and by me.
- Nonlinear or state-dependent actors beyond a cap, a dead zone and the sign of the gain. Learning actors whose gain changes within a window.
- Cross-talk between the channels, where A and B share a variable or the action units differ.
- Measurement error in push sizes or dates, and pushes whose timing is uncertain.
- The external sources cited (Powers 1978; Ashery, Aiello and Baronchelli 2025; the baboon dataset; ledger data access). No network was used.
- Whether my generalised copy is bit-identical to the original: it reproduces the original's means to within seed noise, but its random stream differs.
- Seeds were 8 (6 for N=96 and the slow-alpha run), so the standard deviations quoted are rough.
