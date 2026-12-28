# R2. The repository and his own words (local; no outside service)

Head agent, 2026-11-27. Second pass. The first pass read none of this.

## Read in full

| What | Where |
|---|---|
| Shared-factspace evolution: protocol and results | `obelisk-v2/lab/boundary_babbling/shared-protocol.md`, `shared-results.md` |
| Evolution from sampled replies: results | `obelisk-v2/lab/boundary_babbling/reply-learning-results.md` |
| Boundary babbling pilot: results (first 60 lines) | `obelisk-v2/lab/boundary_babbling/results.md` |
| Two Bell-type games in the simulator: results | `obelisk-v2/lab/saved-scratch/2026-11-20/epr-bell/games_results.md` |
| Earlier literature note on games and "the bar" (sections 1.5 to 1.7, 4, 5, 6, closing) | `obelisk-v2/lab/saved-scratch/2026-11-21/sorting/readers/G1-literature-games-and-bar.md` |
| History of the quantum turn, section 2 | `obelisk-v2/lab/saved-scratch/2026-11-21/sorting/readers/D1-quantum-history.md` |
| Canon: two fields; agent; rulings R-007, R-014, R-020, R-021, R-031, R-038 | `canon/fields_and_state.md`, `canon/rulings.jsonl` |
| Prior-runs ledger rows 9, 27, 50, 52; dead end `single-relay-entanglement-penalty` | `lab/PRIOR_RUNS_LEDGER.md`, `theory/DEAD_ENDS.md` |
| His typed messages matching simulat*, thomas, rabbit, hoffman, since 2026-11-14 | `tools/will_said.py search` |

Not read: the run scripts themselves (`shared.mjs`, `reply-learning.mjs`, `shared-game.mjs`);
nothing was re-run; `lab/population_swings` is a spectrum probe, not a predator–prey run; the
2026-11-19 Codex session where he asked about simulations of quantum game theory (only his
messages were read, not the replies); the pasted reply of 2026-11-22 on "quantum babbling".

## 1. Words of his that note A does not have

- 2026-11-25, two minutes after "the exterior field is where simulations happen ...": "or i
  should really say that the expression space which is a hilbert space is the probabilistic
  REPRESENTATION of the simulations and cycles and loops that lie an order beneath it in some
  sense. or at least if not ordinal, it is just a different dimension of the same simulations"
- 2026-11-15, the message right after his von Neumann question, correcting the agent he was
  talking to: "no, it does not run the other way. the asymmetries are the signals. the symmetry
  is the substrate."
- 2026-11-15, the whole sentence of which note A has the second half: "lo and behold it is the
  most foundational theory of everything of our time. it's a good trend to hop on, just like he
  hopped on gibbs/von neuman wave, because lo and behold the game theory primitive is indeed a
  theory of everything, which is that simulations are on loop everywhere all the time." The
  messages before it are about Shannon, so "he" is Shannon.
- 2026-11-18: "if we were to simulate agents, honestly it would be right to simulate work on a
  shared project. that would actually match the distribution ebbing and flowing towards the
  cone." And: "i wanna see you simulate it out in full. 48 agents. ... also don't forget that
  interior is thermonuclear and so so whatever small extent it is also expended by proximal
  thermodynamics from outside"
- 2026-11-26, the sentences around "simulation on both levels": "right now we are talking about
  within-expression simulation. 'activated' is thus fake ... on every level"
- 2026-11-22: "FIND A ... WAY FOR OBELISK TO WIN AND THEN WE WILL USE THAT AS SIGNAL FOR WHAT IT
  IS GOOD AT. ... FIGURE OUT WHERE OBELISK IS GOOD. THEN WE WILL FIGURE OUT WHAT OTHER TESTS IT
  WINS AT. AND THEN THAT WILL ... REVEAL WHERE IT HAS AN EDGE."
- "thomas" occurs once in everything he has typed: the 2026-11-25 sentence. Nothing in the
  archive says which Thomas.

## 2. Canon's names for the two places he speaks of

"Each reference space has two distinct fields: the **interior field** (historically
*factspace*) and the **exterior field** (historically *expressionspace*). Each has its own
dynamics" (`canon/fields_and_state.md` section 2). So in his 2026-11-21 request, "put multiple
agents in the same factspace", the shared thing is the interior field; and in "the exterior
field is where simulations happen. the interior feeds into those dyamics" the two fields are
canon's two.

## 3. His shared-factspace runs (2026-11-21, v2 simulator)

Set-up, from the protocol: one exterior cell, its interior partner, two setpoints (ports:
radial, vertical). Two agents take alternate turns on the same cell, three probes each. "Both
can see where the other probed, and each keeps its own replies private. The shared interior
state persists across their turns". A strategy is a first port plus four follow-up choices
(by own last reply and the opponent's last port): 32 strategies. Payoff is `0.25 − Brier loss`
of the agent's forecast of its own second and third replies: "selection on how strategies make
their own future returns predictable". Each generation frequencies are multiplied by
`exp(16 × expected payoff)` and 1% mutate. Four pulse gains; classical and quantum state models;
a control with separate interior copies for the two agents; a control with full dephasing.

Results, as the results file states them (nothing re-run here):
- **Different strategies evolved under the two state models when the interior was shared.** At
  gain 0.5 the classical population kept probing vertically (3.2% radial follow-ups); the
  quantum population used the port opposite the opponent's last probe on 83.9% of follow-ups.
  At gain 1 the dominant pure strategy was always-vertical classically and always-radial
  quantum-mechanically.
- **With private interiors the difference largely went away.** "With private factspaces, the
  direct effect on the next agent's reply was zero throughout. At gain 0.5, the quantum tendency
  to alternate ports largely disappeared." Opposite-port play fell from 83.9% to 9.7%.
- **Full dephasing gave back the classical game exactly**: "Complete dephasing reproduced
  classical payoffs, moves, and effects on the next reply to within `1e-12` in every tested
  matchup."
- **No stable pure strategy at one setting.** "All 32 pure quantum residents at this gain
  [0.5] could be invaded." The most common strategy reached 42.1% of the population.
- **History decided the outcome at another.** "At gain 1.5, the shared quantum game had
  multiple outcomes", depending on the starting population; the classical game converged to
  one from all five starts.
- **One agent's choice moved the other's reply**: at gain 1, switching port changed the next
  agent's probability of plus by 18.94 points (classical) and 27.13 (quantum).
- **Neither model was simply better at forecasting.** Brier at gain 1: classical 0.2453,
  quantum 0.2329; at gain 1.5: classical 0.2085, quantum 0.2283.
- The file's own limits: "The strategy ranking depends on pulse strength, where the population
  starts, and the predictive payoff. The comparison uses one cell, one interior mode,
  co-located agents, and exact forecasts calibrated separately for each matchup."

Second run, "make the agents learn from the replies they actually get, without knowing the
matchup": learners started empty, opponents were sampled anonymously from the population.
"Both strategy differences survived without matchup-specific forecasts." Shared quantum runs
at gain 0.5 used the opposite port on 71.2% to 82.1% of follow-ups across ten runs; with
private factspaces that fell to 10.3%.

## 4. The Bell-type games in the simulator (2026-11-21)

Classical run: never above the 75% ceiling (best 75.04% mean in played rounds). Quantum run:
2.64% of linked pairs exceed it; best pair 79.59% after one update, 83.79% after two. "90% of
winning pairs are a cell and its own reflection." "the gain falls steadily with depth and stays
under the ceiling" the cone sets for that depth. One of seven calls made in advance failed (the
claim that a fixed number of links decides it). The file's own limit: "This tests the
simulator's rules, not the model. The link between cells was supplied."

## 5. Earlier results on record

- Relay game: "the quantum rule lost to the classical rule on 30 of 30 layouts" (D1, row 18;
  ledger row 52, marked unverified, fixtures missing). Dead end recorded: in a single-hop relay
  with local scoring "entanglement/coherence is punished ... because local marginals look
  maximally mixed".
- D1's summary of the whole quantum turn up to 2026-11-21: not found by anyone, "a result in
  which the quantum version of anything does better than its classical version at a task". The
  shared-factspace run's Brier at gain 1 (0.2329 against 0.2453) is dated the same day and is
  not in D1's table.
- The assignment of a qubit state to a cell is an assignment, "not derivable" (D1 rows 1, 2).

## 6. What an earlier reader already found on Hoffman (2026-11-21, v2)

From `G1-literature-games-and-bar.md`, at that reader's own marks; it used one web search and
three primary sources:
- It "did not find a statement by Hoffman that game theory is the best available tool 'in
  quantum' for showing predictability".
- Nearest: in *Fusions of Consciousness* sections 1 and 3, evolutionary game theory's
  simulations and theorems are cited as agreeing with physics that spacetime is not
  fundamental; in a 2022 interview transcript he calls evolution "the best account we currently
  have, not the final word" and says his own theory must make predictions that can be shown
  wrong (that reader's paraphrases).
- Berke et al. 2022 reran the same kind of simulation with one change: with one payoff function
  92% of runs ended non-veridical; with 2000, 97% ended veridical (section 3.1, Fig. 3 of that
  paper, per the reader's `[read]`).
- Games on fixed structures: for weak selection on any graph the direction of selection is
  computable from the graph alone given the update rule (Allen et al. 2017), and it flips with
  the update rule (Hindersin and Traulsen 2015).
- Quantum games: the clean quantum advantage is in nonlocal games (separated players, private
  questions, no communication); "quantised" games with a referee who gathers the systems are
  open to the objection that they are a classical game with extra moves.

## 7. Beside his words (all `[mine]`)

- "ok now put multiple agents in the same factspace so their probes change what the others get
  back. keep the geometry fixed and see what strategies actually evolve, classical vs quantum."
  Section 3 is that run. In it the geometry was one fixed cone and one cell; what was varied was
  the state model, the gain, whether the interior was shared, and the starting population.
- "the exterior field is where simulations happen. the interior feeds into those dyamics, and
  then also is sorted inherently based on outcomes of simulations." In the run, agents act at an
  exterior cell; each move "wrote to the interior"; "The next agent read that updated state."
- "there is no conflict. there is no 'resolution'." In the run nothing ruled between two
  agents. Each was scored on its forecast of its own replies, and frequencies moved by that
  score.
- "die out or evolve". At gain 0.5 no pure strategy held; at gain 1.5 the end depended on the
  start.
- "the expression space which is a hilbert space is the probabilistic REPRESENTATION of the
  simulations and cycles and loops that lie an order beneath it". No file found treats this
  sentence.
