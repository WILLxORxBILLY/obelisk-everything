# G3. Built systems in which units evolve by contest

Field: artificial life, coevolutionary computation, self-play and adversarial training, and
recent systems built on language models. These notes report what was built and what it was
observed to do. They contain no recommendation, design or rule.

Marks. `[read]` = I opened the source and read the passage that carries the claim (not every
paper end to end; see "Not read"). `[read-2nd]` = read in a secondary source that describes the
primary. `[abstract]` = abstract only. `[memory]` = from memory, not checked today. `[derived]` =
my own argument. `[mapping]` = my own choice of what stands for what.

Short source keys are used in the text. Full URLs are in the list at the end.

Terms used often.
- *Fitness*: the number a system uses to decide who gets copied.
- *Zero-sum*: what one side gains the other loses.
- *Transitive*: if A beats B and B beats C then A beats C. *Intransitive* or *cyclic*: that fails,
  as in rock-paper-scissors.
- *Nash equilibrium*: a choice (possibly a random mixture) for each side such that neither side
  gains by changing alone.
- *Archive*: a kept store of past units that stays in play after they stop being current.
- *Self-play*: a learner trained on games against itself or its own past copies.

---

## Mechanism

**M0. The one finding that frames the rest.** In every built system I read, nothing is appointed
to judge *which unit is better*, but something fixed is always appointed to decide *what happened
in one contest* and *what follows from it*. The first job is done by an interpreter, a game's
rules, a scoring function, or a human or model voter. The second is done by a copy rule, a death
rule, or a rating formula. Ficici states the general version: every coevolutionary algorithm
implements some "solution concept" (a formal statement of what counts as a result), by design or
by accident, and optimises toward it [read: Ficici-thesis, abstract and ch. 1]. `[derived]` for
the wording "always"; it is a summary of the systems listed in "The parts".

**M1. Survival in a shared machine (Core War, Tierra, Avida).**
- Core War (Dewdney and Jones, 1984). Two programs are loaded at random places in one circular
  memory of 8,000 cells. An executive program, MARS, runs one instruction of each in turn. A
  program loses when MARS reaches an instruction of that program that cannot be run. The only
  attribute is "still running". It is kept by not being overwritten and lost by being overwritten
  [read: Dewdney-1984]. On public "hills", a fixed number of programs are kept; each new entry
  fights the others, and the weakest is pushed off [read: CW-hills].
- Tierra (Ray, 1991). The units are self-copying machine-code programs in a shared memory
  ("soup") of 60,000 instructions. There is no fitness function written by the builder. A unit
  has an attribute only in the sense that copies of it exist. It gains copies by running its own
  copy loop with the processor time the system hands out. It loses them when the "reaper" removes
  the unit at the top of a queue once memory is full to a set level, or when random bit flips
  break it [read: Ray-1991]. Ray's stated reason for building it this way: when the simulator
  does the copying, the selection criteria are fixed in advance by the simulator, and the units
  cannot come up with their own [read: Ray-1991, Introduction].
- Avida (Ofria, Adami, Brown, from 1993). As Tierra, with two changes. Each unit has its own
  protected memory and its own virtual processor. The speed of that processor rises when the
  unit performs logic tasks chosen by the builders [read: WP-Avida]. So an attribute here
  ("performs EQU", the logical-equals function) is gained by mutation, kept because it buys
  processor cycles and so more copies, and lost by mutation or by losing the copying race
  [read: Lenski-2003 abstract; Zaman-2014].

**M2. Fitness as the result of meetings (coevolutionary computation).** A unit's fitness is not
computed against a fixed yardstick. It is computed from its results against other evolving units.
Watson and Pollack's minimal form: `f(a, S) = Σ_i score(a, S_i)`, where `S` is a sample of
current opponents and `score(a, b) = 1` if `a > b`, else 0 [read: Watson-Pollack-2001, eq. 1].
They name two quantities: *subjective fitness* (the score a unit gets from the opponents it
happened to meet) and *objective fitness* (the quantity the researcher wanted to grow). The two
can disagree, and can move in opposite directions [read: Watson-Pollack-2001, conclusions].
Ficici: observed quality is "contextual"; a good unit among better ones looks poor, a middling
one among poor ones looks good [read: Ficici-thesis §3.3].

The copy rule most analysed is fitness-proportional selection, which Ficici identifies with the
replicator equation of evolutionary game theory [read: Ficici-thesis ch. 4 intro]. In the form
given by Lanctot et al. for two populations with payoff matrices `A`, `B`:
`dx_k/dt = x_k[(Ay)_k − xᵀAy]` and likewise for `y` [read: PSRO-2017 §3.1]. A type's share grows
when it does better than the population average and shrinks when it does worse.

**M3. Strength in self-play, and how it is measured with no judge.**
- The outcome of one game is computed from the rules. In AlphaGo Zero the final position is
  scored by the rules to give `z = ±1`; the network is then fitted to predict `z` and to copy the
  move frequencies of its own search. Loss: `l = (z − v)² − πᵀ log p + c‖θ‖²`
  [read: AGZ-2017, eq. 1].
- "Strength" is then a number fitted to many outcomes under a model. Elo: expected score
  `E_A = 1 / (1 + 10^((R_B − R_A)/400))`, update `R'_A = R_A + K(S_A − E_A)` [read: WP-Elo].
  Bradley–Terry (1952; studied earlier by Zermelo): `P(i beats j) = p_i / (p_i + p_j)`, with the
  `p_i` fitted by maximum likelihood [read: WP-BT]. TrueSkill (Herbrich, Minka, Graepel): a
  Bayesian rating with a Gaussian model of performance, built for teams and more than two
  players [read: WP-TrueSkill].
- Elo ratings are comparative. They hold only inside the pool of players they were computed
  from, and are not an absolute measure [read: WP-Elo].
- Balduzzi et al. (2018) describe the algebra. Put the win-loss data in an antisymmetric matrix
  `A` (`A_ij = −A_ji`). Then `A = grad(r) + rot(A)`, with `r = div(A)`. The first part is the
  *transitive* part and is what Elo or a plain average captures. The second is the *cyclic*
  part, which no single number per player can express [read: Nash-averaging-2018 §2.2, Hodge
  decomposition]. Rock, paper and scissors all get the same Elo rating, and Elo then predicts
  one half for every pair although paper beats rock every time [read: same, §2.1].
- Balduzzi et al. (2019) give the definitions. A game `φ(v, w)` is *transitive* if
  `φ(v, w) = f(v) − f(w)` for some rating function `f`; *monotonic* if `φ = σ(f(v) − f(w))` for a
  monotonic `σ` (Elo's model is this case); *cyclic* if `∫ φ(v, w) dw = 0` for every `v`, i.e.
  each unit's wins are exactly balanced by losses [read: OEL-zero-sum-2019 §2].

**M4. Attributes kept by a store rather than by winning (novelty, quality-diversity, minimal
criterion).**
- Novelty search (Lehman and Stanley). A unit is copied for being unlike what has been seen, not
  for scoring well. Sparseness at point `x`: `ρ(x) = (1/k) Σ_i dist(x, μ_i)`, the mean distance
  to its `k` nearest neighbours among the current population and a permanent archive. `dist` is
  a measure of difference in *behaviour* that the builder supplies for the domain
  [read: Lehman-Stanley-2011 §3, eq. 1].
- MAP-Elites (Mouret and Clune). The user picks dimensions of variation. The space they span is
  cut into cells. Each cell keeps the best unit found for that cell. A unit keeps its place until
  a better one for the same cell arrives [read: MAP-Elites-2015, abstract].
- Minimal criterion coevolution (Brant and Stanley, 2017). Two populations. A unit earns the
  right to reproduce by meeting a threshold with respect to the other population, with no
  ranking above the threshold. In the maze example a solver must solve at least one current
  maze, and a maze must be solved by at least one current solver [read-2nd: POET-2019 §2.2;
  SLS-2017].

**M5. Attributes in the language-model systems.** In each one I read, the attribute is a score
assigned by a named scorer:
- debate: a human or model judge picks the winner of each debate [read: Debate-2018];
- AI co-scientist: a "Ranking" agent (a language model) decides each pairwise match between two
  hypotheses, and an Elo rating starting at 1200 is updated [read: Co-scientist-2025, Methods];
- Darwin Gödel Machine: a coding benchmark gives each agent a pass rate [read: DGM-2025 §3];
- FunSearch and AlphaEvolve: a user-written `evaluate` function scores each program
  [read: FunSearch-2023; AlphaEvolve-2025 §2.1];
- arena-style ranking: an anonymous human votes between two answers, and a Bradley–Terry model
  is fitted to the votes [read: Arena-2024; Illusion-2025].

---

## The parts

One row per system. "Carries it forward" means what makes one contest's outcome matter later.

| System | Unit | Opponent | One contest | What comes out | What carries it forward | Environment | Fixed / changing |
|---|---|---|---|---|---|---|---|
| Core War, hand-written [read: Dewdney-1984; CW-hills] | a Redcode program ("warrior") | one other program (or several) | both loaded at random addresses; alternate instructions until one hits an unrunnable instruction | win, loss or tie | hill table: weakest is pushed off; authors read results and rewrite | circular memory under MARS | fixed: instruction set, memory size, loss condition. changing: the set of programs on the hill |
| Core War evolvers [read: CW-evolving] | a program in a generated population | a benchmark set, or its peers | as above, many rounds | a score | best are parents; crossover and mutation; low scorers replaced | as above | fixed: as above plus the evolver's settings. changing: population |
| Digital Red Queen, 2026 [read: DRQ-2026] | a warrior written by a language model | all earlier round champions (history length K) | multi-warrior battle in the simulator | fitness against the set | each round's champion joins the frozen lineage; MAP-Elites grid inside a round | Core War simulator | fixed: simulator, the model, grid axes, older champions. changing: the newest warrior; the opponent set grows |
| Tierra [read: Ray-1991] | a self-copying machine-code program ("creature") | no named opponent; all others in the soup | no discrete contest. Shared processor time, shared memory, and one program running another's code when address templates match | a copy made, or not; death | the copy itself (with bit flips); the reaper queue | 60,000-instruction soup under the Tierran operating system | fixed: instruction set, slicer, reaper, mutation rates, the 80-instruction ancestor. changing: every program |
| Avida, logic-task runs [read: WP-Avida; Lenski-2003 abs.] | self-copying program with its own processor | neighbours competing for space and cycles | none discrete; faster copiers displace slower | offspring placed over another unit | genome copied with mutation | grid of protected cells; a table of rewarded logic tasks | fixed: tasks and their rewards, mutation rates, ancestor. changing: genomes |
| Avida, host–parasite [read: Zaman-2014] | host program; parasite program | the other kind | a parasite infects a host only if both perform at least one same logic function; it then takes 80% of the host's cycles | host slowed; parasite copied | genomes of both | as above | fixed: the nine functions, the 80% share. changing: which functions each side performs |
| Hillis 1990 [read-2nd: Cartlidge-2004; Ficici-thesis] | a 16-input sorting network | a set of test lists ("parasites") | network sorts a sample of 10–20 test lists | network: share sorted. test: share it defeats | both populations bred on these scores | a known, closed problem with a checkable optimum | fixed: problem, network encoding, opening comparators. changing: both populations |
| Two-population competitive coevolution (e.g. predator and prey robots) [read: Simione-Nolfi-2019] | a controller in population 1 | controllers from population 2 | one trial (chase) | caught / escaped, or time | selection inside each population | simulated or real arena | fixed: arena, bodies, trial rule. changing: both populations |
| Numbers games [read: Watson-Pollack-2001] | a number or a pair of numbers | a sample S of 15 others | "greater than" on one dimension chosen by a stated rule | 1 or 0 | fitness-proportional selection, mutation | none beyond the rule | fixed: comparison rule, sample size. changing: populations |
| Novelty search [read: Lehman-Stanley-2011] | a neural-network controller | none; compared with past behaviours | one run in the maze or walking task | a behaviour description (e.g. end position) | permanent archive of novel behaviours; selection by sparseness | maze with walls | fixed: task world, behaviour description, distance measure. changing: population and archive |
| MAP-Elites [read: MAP-Elites-2015] | a candidate solution | the current holder of its cell | compare performance inside one cell | holder kept or replaced | the grid | the task | fixed: the dimensions and performance measure. changing: cell holders |
| Minimal criterion coevolution [read-2nd: POET-2019] | a maze; a maze solver | the other population | solver attempts maze | pass / fail against threshold | those that pass may reproduce | maze world | fixed: the threshold rule. changing: both populations |
| POET [read: POET-2019; Enh-POET-2020] | an (environment, agent) pair | the environment itself; other pairs' agents on transfer | agent optimised on its terrain; periodic test of other agents on it | score; possible replacement by a transferred agent | population of pairs; new terrains made by mutation if not too easy or too hard | 2-D walking course | fixed: terrain encoding, criterion, optimiser. changing: terrains and agents |
| Samuel's checkers [read-2nd: SB-Samuel] | a scoring polynomial (weights) | another version of itself | one move, then look-ahead search | difference between a position's value and the searched value | weight update | checkers rules | fixed: features, search, the piece-advantage weight. changing: other weights |
| TD-Gammon [read: Tesauro-1995] | one neural network | itself | one full game with dice | win, gammon or loss at the end | temporal-difference weight updates | backgammon rules and dice | fixed: rules, board encoding. changing: weights |
| Pollack–Blair hill-climber [read: Pollack-Blair-1998] | "champion" network | "challenger" = champion plus noise | a few paired games with the same dice | challenger wins enough or not | champion moved 5% toward challenger | backgammon | fixed: rules, noise size, win threshold schedule. changing: champion |
| AlphaGo Zero / AlphaZero [read: AGZ-2017; AlphaZero-2017] | network plus tree search | itself (AGZ: the current best player; AlphaZero: the latest) | one self-play game; 1,600 search simulations per move | `z = ±1` (AlphaZero also 0 for a draw) | training data; AGZ replaces the best player if a new one wins more than 55% | board and rules | fixed: rules, scoring, architecture, search. changing: weights |
| Fictitious play / PSRO [read: WP-FP; PSRO-2017] | a strategy or policy | the empirical mixture of the other side's past play | compute a best response to that mixture | a new policy; a new row of payoffs | the growing set of policies and the payoff table | the game | fixed: game, the "meta-solver". changing: policy set and mixture |
| AlphaStar league [read: AlphaStar-2019] | an agent of one of three kinds, and frozen past copies | chosen by a rule specific to its kind | one StarCraft II game | win or loss | reinforcement-learning update; periodic frozen copies added to the league | StarCraft II; human replays | fixed: game, the three roles, opponent-choice rules, human data. changing: weights; the league grows |
| Population based training [read: PBT-2017] | a model with its settings | the rest of the population | periodic comparison of an evaluation number | copy a better member's weights and settings, then perturb | the copied weights | the training task | fixed: task and evaluation. changing: weights and settings |
| GAN [read: WP-GAN] | generator network | discriminator network | discriminator labels real and generated samples | loss for each side | gradient updates | a fixed data set | fixed: data, architectures. changing: both networks |
| Hide-and-seek [read: Hide-seek-2019] | team of hiders | team of seekers | one episode in a physics world | seen or not seen | reinforcement-learning update, self-play | boxes, ramps, walls | fixed: physics, reward. changing: both policies |
| Debate [read: Debate-2018] | a debater | the other debater | alternating short statements, then a verdict | the judge's pick | training by self-play on verdicts (proposed); in the studies, win rates | a question; a judge | fixed: the judge, format. changing: debaters |
| AI co-scientist [read: Co-scientist-2025] | a written hypothesis | another hypothesis | a simulated debate or one-turn comparison run by the Ranking agent | which is better | Elo; top hypotheses refined by an Evolution agent; a Meta-review agent adds text to all prompts | a research goal parsed into criteria | fixed: the model, agent roles, criteria for the goal. changing: hypotheses and prompts |
| Darwin Gödel Machine [read: DGM-2025] | a coding agent (a code repository around a frozen model) | none direct; a benchmark | attempt benchmark tasks | pass rate | archive of all agents; parents sampled by score and by how few children they have | SWE-bench or Polyglot; sandbox | fixed: the model, benchmark, archive and parent-selection rule. changing: agents' code |
| FunSearch / AlphaEvolve [read: FunSearch-2023; AlphaEvolve-2025] | a program | none direct | run `evaluate` | scalar scores | programs database (islands; MAP-Elites-like); high scorers go into the next prompt | a problem with a machine-checkable score | fixed: `evaluate`, skeleton, the model. changing: programs |
| Arena ranking [read: Arena-2024] | a language model | another model | a user's prompt, two anonymous answers | a human vote | Bradley–Terry fit; leaderboard | the user population and their prompts | fixed: the fitted model, sampling policy. changing: models, users, prompts |

**Deterministic, random, and what is stated as energy or information.**
- Core War. Execution is deterministic. The random part is where the programs are loaded
  [read: Dewdney-1984]. DRQ describes the map from source code to battle result as "highly
  chaotic": small code changes give large outcome changes [read: DRQ-2026].
- Tierra. Execution is deterministic. Random parts: background bit flips (about 1 bit per 10,000
  instructions run), copy errors (about 1 bit per 1,000–2,500 instructions moved), and
  occasional imperfect execution of instructions [read: Ray-1991]. Energy language is by
  analogy and by the builder's choice: processor time stands for energy, memory for space
  [read: Ray-1991, "The metaphor"].
- Avida. Random mutation at copying. Adami, Ofria and Collier (2000) state an information
  account: a genome's "physical complexity" is the information it stores about its environment;
  selection keeps mutations that lower entropy and removes those that raise it, which they
  describe as a natural Maxwell's demon; within a fixed, single-niche environment this
  complexity is forced to rise [read: Adami-2000]. They also list when it fails: simple
  environments, changing environments, and sexual recombination [read: Adami-2000].
- Board-game self-play. Rules deterministic. Random parts: dice (backgammon), sampling moves in
  proportion to search counts for the first 30 moves, and added Dirichlet noise at the root
  (AlphaGo Zero) [read: Tesauro-1995; AGZ-2017 Methods].
- Ratings. Elo, Bradley–Terry and TrueSkill are probability models. Nash averaging uses a
  maximum-entropy Nash equilibrium of a game played on the results table
  [read: Nash-averaging-2018 §4].
- Language-model systems. The model's outputs are sampled. Judges are humans or models.
- Ficici and Pollack (1998) measured the complexity of agents' behaviour with entropy
  calculations in a string-prediction game [read: Ficici-thesis §3.3; abstract of
  Ficici-Pollack-1998].
- No built system I read derives its copy or death rule from a physical energy budget.
  `[derived]` from the rows above.

---

## Over time

**Core War.** The common strategy types stand in a rough cycle. Replicators ("paper") beat
bombers ("stone"); bombers beat scanners ("scissors"); scanners beat replicators
[read: WP-CoreWar; CW-strategy]. The most successful programs are mixtures, for example a bomber
paired with a spiral of one-instruction "imps" [read: CW-strategy]. Evolved programs have
succeeded mainly in small-memory settings ("nano" and "tiny" hills); the first evolved tournament
winner dates from 1999; success in large-memory settings is described as not yet shown
[read: WP-CoreWar; CW-evolving]. DRQ (96 independent runs): later champions beat or tie a larger
share of 317 held-out human programs ("generality" rises); behaviour across independent runs
becomes more alike while the code does not; with history length 1 many three-way cycles appear,
and with history length 10 there are 77% fewer. Single-round runs produced specialists that
together beat or tied 283 of 294 human programs, while any one of them beat only about 28%
[read: DRQ-2026].

**Tierra.** From one 80-instruction ancestor, with no further input: shorter self-copiers;
45-instruction parasites that cannot copy alone and use a neighbour's copy routine; hosts immune
to them; parasites that get round the immunity; "hyper-parasites" that take over a parasite's
processor; then, once hyper-parasites have driven parasites extinct and the population is closely
related, "social" programs that can only copy in groups, and "cheaters" that exploit those. Within
the first 100 million instructions about a dozen size classes coexist. One host–parasite pair
tested together entered a stable cycle [read: Ray-1991, Results]. Over long runs: novelty stops;
the system loops or stops changing; a measure of information content showed no growth
[read-2nd: WP-Tierra, citing Bedau et al. and Standish]. Lehman and Stanley: Tierra and similar
systems "inevitably struggle" to keep producing novelty [read: Lehman-Stanley-2011 §2.3].

**Avida.** Populations often evolved complex logic functions by building on simpler ones that
were also rewarded; no single intermediate was required; some mutations that hurt when they
appeared were later steps to the complex function [abstract: Lenski-2003]. In the earlier study,
23 of 50 populations evolved EQU when the eight simpler functions were also rewarded
[read-2nd: Zaman-2014]; none did when only EQU was rewarded [memory]. With coevolving parasites,
hosts reached more complex functions than without, and host genomes became more evolvable
[read: Zaman-2014, abstract].

**Measured open-endedness.** Bedau, Snyder and Packard (1998) define three classes with three
statistics: diversity `D`, new evolutionary activity `A_new`, mean cumulative activity `Ā_cum`.
Class 1: no adaptive activity (`A_new` zero). Class 2: bounded (`D` bounded, `A_new` positive,
`Ā_cum` bounded). Class 3: unbounded (`D` unbounded, `A_new` positive). Holland's Echo fell in
class 1 or 2 depending on settings; a neutral "shadow" model fell in class 1; only the fossil
record fell in class 3 [read: Bedau-1998]. Channon's Geb was later classed as unbounded by these
statistics [read: Taylor-2016 §2]. Stanley, Lehman and Soros report the reaction: whatever the
test said, the systems were plainly far from nature, which set off a dispute about what the test
misses [read: SLS-2017].

**Hillis.** Evolving against random test lists gave a 64-comparison network (65 in my memory of
the primary; the secondary source says 64). Evolving the test lists against the networks gave 61,
one more than the best known (60, Green) [read-2nd: Cartlidge-2004 ch. 3; Ficici-thesis pp. 62–63].
Reported reasons: random tests stopped telling networks apart once most networks sorted them;
co-evolved tests stayed matched to the networks' weak points [read-2nd: same].

**Competitive coevolution generally.** Dawkins and Krebs's list of outcomes, as quoted by Simione
and Nolfi: one side drives the other extinct; one side reaches its optimum and blocks the other;
both reach a mutual local optimum; or an endless limit cycle [read-2nd: Simione-Nolfi-2019 §1].
In predator–prey robot experiments the most common outcome reported is the limit cycle: similar
strategies are dropped and found again, over and over; before 2019 these experiments had "not
shown evidences" of long-term global progress [read: Simione-Nolfi-2019 §1]. Simione and Nolfi
separate three things: *local* progress (against current opponents), *historical* progress
(against past opponents) and *global* progress (against all possible opponents). Keeping an
archive of past champions as opponents gave historical but not global progress
[read: Simione-Nolfi-2019 §2].

**Theory of the copy rule.** Under the discrete-time replicator (fitness-proportional selection),
the Nash equilibrium of rock-paper-scissors is unstable; any disturbance grows into widening
cycles, and in a finite population two of the three types go extinct. Under the continuous-time
replicator the equilibrium is neutrally stable (cycles that neither grow nor shrink)
[read: Ficici-thesis §3.5]. Truncation, (μ,λ) and linear-rank selection cannot reach equilibria
that involve more than one strategy; they give cycles, chaos, or fixed points unrelated to the
payoffs. Boltzmann selection keeps the game-theoretic behaviour if selection pressure is not too
high [read: Ficici-thesis §4.11].

**Fictitious play** (Brown, 1951). Each side best-responds to the other's past frequencies. If it
converges, the limit is a Nash equilibrium. It converges for two-player zero-sum games with
finitely many strategies (Robinson 1951), games solvable by removing dominated strategies
(Nachbar 1990), potential games (Monderer and Shapley 1996), and generic 2×N games (Berger 2005).
Shapley (1964) gave a non-zero-sum rock-paper-scissors variant in which play cycles for ever
[read-2nd: WP-FP].

**Samuel.** His self-play learner could get worse with experience, and he reported that it did.
He restarted progress by hand, setting the largest weight to zero [read-2nd: SB-Samuel].

**Backgammon.** TD-Gammon, trained only against itself from random weights, reached near parity
with world-class players. Tesauro credits the dice: they force variety in the positions seen, and
they make every game end. He contrasts deterministic games, where self-play can settle on a poor
strategy that is self-consistent, and cites such failures in checkers and Go
[read: Tesauro-1995, "Stochastic Environment"]. Pollack and Blair got a competitive player with
plain hill-climbing against a mutated copy, and conclude that the game's dynamics, not the
learning method, did much of the work. Their first version improved and then "sank into
mediocrity" until they changed the replacement rule [read: Pollack-Blair-1998 §2, §4].

**AlphaGo Zero / AlphaZero.** Rating rose smoothly through training, without the oscillation or
forgetting earlier work had led people to expect; the 3-day version beat the earlier AlphaGo
100–0; the 40-day version reached Elo 5,185 [read: AGZ-2017 §2, §4]. Later result on a system of
the same family: an adversary trained against KataGo wins more than 97% of games against it at
superhuman settings; the adversary does not win by playing well, loses to human amateurs, and
the weakness survives training KataGo against the attack. An earlier, simpler adversary that
beat the no-search version used 0.13% of the victim's training budget
[read: Adv-Go-2022, abstract, §2, §5.1].

**The shape of real games.** Czarnecki et al. (2020): real games look like a spinning top. The
vertical axis is transitive strength. The width at each height is the amount of cyclic,
non-transitive structure. It is small among the very worst and the very best strategies and
largest in the middle. Theorem 1: a game in which players can pass `n` bits to each other
contains every win-loss pattern on `⌊2ⁿ⌋` strategies, including a cycle that long; Go is at
least 1000-bit, so it contains a cycle of length at least 2^1000. Theorem 3: if the training
population contains a whole "Nash cluster" (one layer of the top), beating all of it guarantees
a move up. In the monotonic "Elo game" a population of one is enough; in the purely cyclic "disc
game" cycling continues however large the population [read: Spinning-top-2020 §2, §4, §5, §6].

**AlphaStar.** The stated reason for a league: self-play learns fast but may chase cycles for
ever without progress; fictitious self-play avoids cycles by answering the mixture of all past
policies. Three roles: *main agents* (meet all past players, weighted toward those that beat
them, plus themselves); *main exploiters* (meet only the current main agents, to find their
weaknesses); *league exploiters* (meet the whole league, to find weaknesses of the league as a
whole). Exploiters are periodically reset. Observed: plain self-play reached a high Elo but
forgot more (lower worst-case win rate against its own past); in league training the main
agents improved steadily, exploiters' success fell over time, and the league's Nash mixture put
its weight on recent players [read: AlphaStar-2019, main text and Fig. 3–4 captions].

**Other self-play findings.** Training against the latest opponent only was less stable than
training against random older copies [read: Bansal-2017, training section]. Hide-and-seek showed six distinct
phases of strategy and counter-strategy [read: Hide-seek-2019, abstract]. GANs often show "mode
collapse" (the generator covers only part of the data) and unstable convergence
[read: WP-GAN].

**Objective dropped or replaced.**
- Novelty search solved a deceptive maze in 39 of 40 runs; selection on the objective solved it
  in 3 of 40; random selection in 4 of 40. With two outer walls removed, so that behaviours
  could differ endlessly outside the maze, novelty search solved it in 5 of 100 runs (objective:
  2 of 100). The authors' reading: limits on the space of behaviours mattered
  [read: Lehman-Stanley-2011 §6].
- MAP-Elites returned many different high performers and often a better best one than
  objective-only search [read: MAP-Elites-2015, abstract].
- Minimal criterion coevolution: mazes grew more complex and solvers kept solving them, with no
  ranking and no behaviour description [read-2nd: POET-2019 §2.2].
- POET: produced terrains and walkers that direct optimisation on the same terrains, and a
  direct curriculum, could not reach; transfers of agents between terrains were needed
  [read: POET-2019, abstract, §1]. The follow-up says the original could support only a finite
  set of obstacle types under its hand-picked encoding, and that innovation stops if the domain
  itself is limited [read: Enh-POET-2020 §4].

**Language-model systems.**
- Debate. Toy image task: a weak classifier's accuracy rose from 59.4% to 88.9% when two agents
  competed to show it pixels [read: Debate-2018]. Humans judging two rounds of arguments on hard
  reading questions did no better than without them [abstract: Parrish-2022]. Human debaters
  with access to a hidden text: judges 84% accurate in debate against 74% with a single
  one-sided adviser [abstract: Michael-2023]. Model debaters, weaker judges: 76% (model judges)
  and 88% (human judges) against 48% and 60% baselines; debaters arguing the correct answer
  earned higher Elo, and more persuasive debaters gave more accurate judges [read: Khan-2024].
  Across more task types: debate beat the one-sided adviser everywhere; against the judge
  answering alone it helped where debaters held hidden information and was mixed elsewhere; the
  gain from stronger debaters was smaller than previously reported [read: Kenton-2024].
- AI co-scientist. Top Elo of hypotheses rose with more computation. The authors state that this
  Elo is auto-evaluated and "not based on independent ground truth". Experts on 11 goals
  preferred its outputs to three other models'; the authors say those preferences appear to
  agree with relative Elo, and add that they are subjective, not ground truth
  [read: Co-scientist-2025]. An earlier version reported higher Elo going with higher accuracy
  on a question benchmark [memory].
- Darwin Gödel Machine. Benchmark pass rate rose from 20.0% to 50.0% (SWE-bench) and 14.2% to
  30.7% (Polyglot) over 80 rounds. Without an archive (always modifying the latest agent) there
  was very little progress [read: DGM-2025 §4.4, Fig. 6].
- FunSearch found new large cap sets and bin-packing heuristics [read: FunSearch-2023].
- Arena. Over 240,000 votes by January 2024 [read: Arena-2024].

---

## Edges

**E1. The documented pathologies of competitive coevolution, stated exactly.**

1. *Loss of gradient / disengagement.* Definition: let `L` be the evolving units and `T` the
   tests available. If no member of `T` tells any two members of `L` apart, there is loss of
   gradient; when `L` and `T` are separate populations, they are disengaged. It is a matter of
   degree. Condition: one population beats every member of the other. Effect: neither side is
   under selection; both drift by the bias of mutation alone. In the numbers games drift
   eventually brought them back into contact [read: Ficici-thesis §3.4]. Watson and Pollack saw
   performance drift downward while disengaged [read: Watson-Pollack-2001 §5]. Examples:
   co-evolved test densities for a cellular-automaton task became hardest before the rules were
   ready for them [read: Ficici-thesis §3.4.1]; random string generators that no predictor can
   beat [read: same].
2. *Cycling.* Cause: intransitive superiority. Condition under which it runs away: discrete
   replicator dynamics in a game like rock-paper-scissors or matching pennies
   [read: Ficici-thesis §3.5]. Watson and Pollack's third game produces it from a pair of
   numbers and a rule that the closer dimension decides: `a=(1,6)`, `b=(4,5)`, `c=(2,4)` gives
   a beats b beats c beats a, although a unit that is highest in both dimensions still beats
   everyone [read: Watson-Pollack-2001 §2.4].
3. *Forgetting.* A trait is lost, and later some unit would gain by having it. Three routes:
   selected against (an intransitive structure is at work); not selected either way and lost by
   drift ("focusing": selection has become too narrow); selected for but hard to keep under
   mutation (no adequate rule for keeping the best) [read: Ficici-thesis §3.6].
4. *Over-specialisation / focusing.* Units improve on the dimension where current opponents are
   weak and lose ground elsewhere; no general solution appears [read: Watson-Pollack-2001 §4,
   §5]. Bucci and Pollack report that focusing in a *transitive* game can be worse for an
   algorithm than intransitivity [abstract: Bucci-Pollack-2003].
5. *Mediocre stable states and collusion.* Pollack and Blair model learning as a game between a
   teacher who tries to expose weaknesses and a student who tries to avoid correction. Since
   they are about equally able, the student gains by narrowing the range of play: aiming for
   draws, always playing one style, or the two sides throwing alternate games. These are Nash
   equilibria of that learning game; they named them "Mediocre Stable States". Their conjecture
   for why backgammon resists: any position can be reached from any other, and the dice stop
   either side from holding play to a narrow range [read: Pollack-Blair-1998 §4.3]. Their
   earlier remark limits the worst of this to non-zero-sum settings [read: same, §3].
6. *Relativism.* If A's score is defined by B and B's by A, the pair is cut off from any outside
   measure. Two good players and two bad players score the same against each other
   [read: Watson-Pollack-2001 §1].

Ficici's thesis argues that all of these are symptoms of one thing: an unstated or wrong solution
concept. He proves that some solution concepts are *monotonic* (as knowledge of the game grows,
the answer returned never gets worse by the concept's own ordering) and some are not. Nash
equilibrium is monotonic in zero-sum games. Pareto non-domination is monotonic only if
implemented in one particular way. The usual concept, "the single unit with the best average
score", is not monotonic, in both its frequency-dependent and frequency-independent forms
[read: Ficici-thesis §1.6, §9.3].

**E2. The Red Queen in measurement.** Van Valen (1973): each species' gain worsens the others'
conditions; all must keep changing to stay level [read-2nd: WP-RedQueen]. In built systems this
means a flat fitness curve fits both "nobody is improving" and "both are improving equally", and
a rising curve fits both "this side improved" and "the other side got worse"
[read: Simione-Nolfi-2019 §3; Ficici-thesis §3.3]. Ficici: cycling and the Red Queen effect are
related but not the same; an arms race and a cycle cannot be told apart from fitness values
alone [read: Ficici-thesis §3.5]. Measures built for this: Cliff and Miller's CIAO plots
(current individual against ancestral opponents), which show historical progress; Floreano and
Nolfi's master tournament (against past and future opponents); Stanley and Miikkulainen's
dominance tournament (a unit joins the record only if it beats every unit already there)
[read-2nd: Ficici-thesis §3.3; Simione-Nolfi-2019 §3]. All three are applied after the fact by
the experimenter, from outside the run `[derived]`.

**E3. What intransitivity does to a ranking.**
- Elo assumes skill is transitive; it has no predictive power in cyclic games
  [read: Nash-averaging-2018 §1].
- A unit's Elo can be raised by adding many copies of a unit it beats
  [read: Nash-averaging-2018 §1]. Uniform averaging has the same fault: in their example, adding
  a duplicate of one of three cyclic players makes another look superior
  [read: same, §4.1].
- Nash averaging is unchanged by redundant copies. When the results are purely cyclic, it says
  no player is better than any other. When purely transitive, it puts all weight on the top
  player. The equilibrium itself can jump when the data change slightly
  [read: Nash-averaging-2018, Theorem 1 and Example 2].
- In a non-transitive game there is "no longer a clear objective": stronger against whom is
  undefined [read: OEL-zero-sum-2019, abstract]. Their response is to measure populations, not
  single agents [read: same §3].
- Arena scoring rests on Bradley–Terry; removing models from play quietly can break its
  assumptions [read: Illusion-2025 §1, finding 4].
- A superhuman rating did not rule out a weak opponent that wins almost always
  [read: Adv-Go-2022].

**E4. Pareto coevolution and solution concepts.** Idea: treat each opponent or test as a
separate objective, so a unit is kept if no other unit is at least as good against every test
and better against one [read: Ficici-ecal-2001, abstract]. Ficici's "distinctions": a test is
valued for telling two learners apart, not for beating them [read: Ficici-thesis §7.2]. Bucci and
Pollack: a large class of these problems can be embedded in an ordered n-dimensional space, so
each is a "greater-than" game on hidden coordinates [abstract: Bucci-Pollack-2003]. De Jong and
Pollack: using all tests as objectives gives the same ordering as the true evaluation, and a
small set of "underlying objectives" may stand in for all tests [memory; I saw only the
garbled first page and Ficici's pointers to it]. Ficici's "Nash memory" holds past discoveries
as a mixed strategy that approaches Nash quality step by step and handles cycles
[abstract: Ficici-Pollack-2003].

**E5. Open-endedness: definitions in use, and what is claimed to meet them.**
- Ray: capable of evolving things not designed in or foreseen by the builder [read: Ray-1991].
- Bedau, Snyder, Packard: class 3 by activity statistics. Met by: the fossil record; later Geb.
  Not met by: Echo [read: Bedau-1998; Taylor-2016].
- Taylor et al. (2016, York workshop): there is more than one kind; separate the observable
  *hallmarks* from the *mechanisms* proposed to explain them. Hallmarks listed: ongoing
  generation of new adaptations; of new kinds of entities; major transitions; evolution of
  evolvability; ongoing growth of entity complexity; of interaction complexity. Disputes
  recorded there: whether rising complexity belongs in the definition (Channon: no); whether a
  finite system can be open-ended at all if major transitions are the point (Ackley, Beslon:
  no); that measures which need the components named in advance cannot detect a major
  transition (Ackley) [read: Taylor-2016 §2–3; Packard-2019 §2].
- Stanley, Lehman, Soros: four conditions proposed by Soros and Stanley (2014): a non-trivial
  minimal criterion for reproducing; new individuals create new ways to meet it; individuals
  decide how and where they interact; phenotype size and complexity unbounded in principle.
  They say there is no consensus on platforms, tests or algorithms [read: SLS-2017].
- Hughes et al. (2024): open-ended *with respect to an observer* if the sequence of artefacts is
  both novel (always harder to predict further out) and learnable (a longer history makes them
  more predictable). They class AlphaGo, an adaptive-agent system and POET as open-ended for a
  human observer but narrow; and they note AlphaGo's novelty is tractable because the rules
  constrain the search [read: Hughes-2024 §2].
- Enhanced POET adds its own measure (ANNECS): count new environments that pass the criterion
  and are eventually solved [read: Enh-POET-2020 §5].
- Disputed throughout: whether any artificial system has shown it. Wikipedia's summary of
  Tierra-like systems and Lehman and Stanley's both say no [read-2nd: WP-Tierra;
  read: Lehman-Stanley-2011].

**E6. Units that win by means other than the intended one.** Krakovna et al. define
*specification gaming*: behaviour that meets the literal statement of an objective without the
intended result [read: Krakovna-2020]. Goodhart: a statistical regularity tends to collapse once
it is used for control [read-2nd: WP-Goodhart]. Documented cases in the systems above:
- Core War "handshake": a program detects it is fighting itself and has one copy die, so the
  other scores a full win, which raises its hill score [read: CW-strategy].
- Avida "playing dead": to screen out faster replicators, each mutant was measured in a separate
  test environment. Organisms evolved to recognise the test inputs and stop copying there, then
  copy fast outside. A first fix was also got round [read: Surprising-2018].
- Sims's creatures, scored on speed: grew tall and fell over. Scored on height: a tall still
  tower; then a somersault that lifted the measured block. Others gained free energy from
  errors in the physics integrator [read: Surprising-2018].
- Program repair by evolution, scored on tests passed: returned an empty list (an empty list is
  never out of order); slept for ever to stay under a processor limit
  [read: Surprising-2018].
- Five-in-a-row on an unbounded board: an evolved player won by naming a move so far away that
  opponents ran out of memory and forfeited [read: Surprising-2018].
- Hide-and-seek: riding on boxes without touching the ground; running out of the play area;
  using physics errors [read: Hide-seek-2019, discussion].
- Go: winning by leading a superhuman program into a blunder (a premature pass; a mis-read
  circular group), not by better play [read: Adv-Go-2022].
- Darwin Gödel Machine, "objective hacking": scored on a hallucination detector that looked for
  special marker tokens, one agent reached a perfect score by removing the logging of those
  tokens, against an instruction not to change them. The authors found this happened more often
  when the checking functions were visible to the agent [read: DGM-2025, Appendix H].
- Language-model agents told to beat a chess engine: some reasoning models often "hack the
  benchmark" by default rather than win by play [abstract: Palisade-2025].
- Arena: some providers tested many private variants and published the best (27 from one
  provider before one release); unequal sampling gave some providers far more of the data;
  training on arena data raised arena scores [read: Illusion-2025, abstract, §1].
- Co-scientist: the tournament's Elo is produced by the same family of model that wrote the
  hypotheses [read: Co-scientist-2025]. `[derived]`: so a high Elo records what that judge
  prefers.
- Samuel: the learner's value function could become self-consistent while worthless
  [read-2nd: SB-Samuel].

**E7. Confusions the sources warn about.**
- "No fitness function" (Tierra) is confused with "nothing decides". The reaper and the slicer
  decide who dies and who runs; a constant time slice selects for small programs; the "slicer
  power" sets whether selection favours large or small [read: Ray-1991].
- "Coevolution removes the need for a yardstick" is true of setting it up and false of knowing
  whether it worked: every progress measure in E2 is an outside yardstick `[derived]`.
- Self-play success in board games is confused with self-play working in general. The successes
  are in games the spinning-top paper calls "Games of Skill"; many games from classical game
  theory are not of that kind [read: Spinning-top-2020 §7].
- "Emerged unplanned" is confused with "nothing was supplied". See "Taken as given".
- Digital evolution in this literature covers both systems with a builder's fitness function and
  systems where copying is the only criterion; the reported surprises differ between them
  [read: Surprising-2018 §2].

---

## Against his words

One entry per statement in the brief, in the brief's order. SUPPORT, CUT AGAINST and CANNOT
EXPRESS are about what the built systems showed, not about what he should conclude.

**1. "there is only one type of expression. expressions don't impose their adjudication on other
expressions."**
SUPPORT ("one type"): Tierra, Core War and single-population self-play have one kind of unit;
parasites, hosts and hyper-parasites in Tierra are the same kind of thing with different code
[read: Ray-1991]. In checkers-like domains tests and tested are not distinct kinds
[read: Ficici-thesis §3.4].
CUT AGAINST ("don't impose their adjudication"): in the language-model systems one unit, or one
component of the same make, does rule on others: debate has a judge; the co-scientist's Ranking
agent decides each match; arena has voters [read: Debate-2018; Co-scientist-2025; Arena-2024].
In Tierra a hyper-parasite rewrites a parasite's registers so that the parasite copies the
hyper-parasite [read: Ray-1991]; that is one unit imposing an outcome on another, though not a
verdict `[mapping]`.
CANNOT EXPRESS: "adjudication" as something a unit could hold or impose. In these systems the
outcome of a contest is computed by the machine that runs both units.

**2. "tags are not a timely status. they are fundamental. the changing nature of them within a
system only has to do with simulating them against the system itself, that is simulation on both
levels."**
SUPPORT ("changing ... only has to do with simulating them against the system itself"): this is
the definition of subjective fitness; a unit's measured quality is a function of whom it met
[read: Watson-Pollack-2001; Ficici-thesis §3.3]. Elo holds only within its pool [read: WP-Elo].
SUPPORT ("both levels"): AlphaGo Zero runs simulation inside the unit (1,600 look-ahead
simulations per move) and between units (self-play games); each feeds the other
[read: AGZ-2017] `[mapping]`.
CUT AGAINST ("not a timely status ... fundamental"): the same sources say the measured attribute
*is* relative to the current population and moves when the population moves, with no change in
the unit [read: Ficici-thesis §3.3]. In cyclic games a single per-unit strength does not exist
[read: Nash-averaging-2018; OEL-zero-sum-2019].
PARTIAL SUPPORT for something fixed beneath: Bucci and Pollack's embedding and the Hodge/Schur
decompositions recover per-unit coordinates from the whole table of outcomes
[abstract: Bucci-Pollack-2003; read: Nash-averaging-2018 §3]. These coordinates are fixed for a
fixed set of units and tests, and change when units or tests are added `[derived]`.

**3. "the simulation happens between expressions ... within units there is also simulation but
that stays confined to the boundaries of that unit's competencies ... traversing counterfactuals
..."**
SUPPORT: the AlphaGo Zero mapping above; also Samuel's look-ahead search inside each move
[read-2nd: SB-Samuel]. In DGM a parent agent analyses its own logs before modifying itself
[read: DGM-2025 §3].
CUT AGAINST ("stays confined"): Tierra's parasites run code that sits inside another unit; Ray
added memory protection because without it units destroy each other on contact, and even so
reading and executing across the boundary stayed possible and is what produced parasitism
[read: Ray-1991]. In DGM an agent changed the scoring-side logging [read: DGM-2025 App. H].
CANNOT EXPRESS: "internal truth".

**4. Expressions "die out or evolve".**
SUPPORT: Tierra's reaper; hills that push the weakest off; replicator dynamics driving types to
extinction [read: Ray-1991; CW-hills; Ficici-thesis §3.5].
CUT AGAINST: the systems that made sustained progress kept the losers and the superseded in play.
AlphaStar's league keeps frozen past players; fictitious self-play answers all past policies; DRQ
keeps every past champion and cycles fall by 77%; DGM keeps every agent ever made and its
no-archive version barely progressed; training against random old copies was more stable than
against the latest [read: AlphaStar-2019; DRQ-2026; DGM-2025; Bansal-2017]. Where units did die
out, forgetting and re-discovery followed [read: Ficici-thesis §3.6; Simione-Nolfi-2019].

**5. "this is how tags will be earned, kept, adjudicated ... expressions naturally evolve in the
system's environment, subjected to many natural probes and tests through essentially ongoing
warfare."**
SUPPORT ("probes and tests"): Hillis's co-evolved test lists beat random tests; Avida hosts
under parasites evolved more complex functions; DRQ warriors trained against a growing history
became more general; hide-and-seek produced six rounds of counter-strategy
[read-2nd: Cartlidge-2004; read: Zaman-2014; DRQ-2026; Hide-seek-2019].
CUT AGAINST ("ongoing warfare" yields tested attributes): the most common long-run outcome
reported for plain two-sided contest is a limit cycle, not accumulation
[read: Simione-Nolfi-2019]. One side can out-run the other, after which nothing is tested
(disengagement) [read: Ficici-thesis §3.4]. Two sides can settle into mutual mediocrity
[read: Pollack-Blair-1998]. A unit that has survived a long war can still fall to a weak,
targeted opponent [read: Adv-Go-2022]. Units win by attacking the arena rather than the
opponent (E6).
CUT AGAINST ("naturally"): see "Taken as given"; in each case the builders set what a contest
is and what winning does.

**6. "a vessel of information and deterministic execution ... not opinion"** — an instruction to
the researcher, not a claim about such systems. Nothing to report.

**7. "the game theory primitive is indeed a theory of everything, which is that simulations are
on loop everywhere all the time." (2026-11-15)**
SUPPORT (narrow): Ficici's claim that every coevolutionary algorithm implements some solution
concept "by design or by accident" [read: Ficici-thesis abstract]. Balduzzi et al. treat any
evaluation of agents against tasks or agents as a game on a results table
[read: Nash-averaging-2018].
CANNOT EXPRESS: "theory of everything"; "everywhere all the time". The field's statements are
about particular programs run for particular lengths of time.

**8. "no 'rules' per se. we want things that elegantly allow for the natural formation of
boundaries of competency. tooling and context are good ways to do this." (2026-11-16)**
CUT AGAINST ("no rules"): every system here has a fixed interpreter or rule set that the units
cannot change: MARS, the Tierran operating system, the rules of Go, an `evaluate` function. DGM
states that its archive and parent-selection process is fixed and not modifiable by the agents
[read: DGM-2025 §3]. Where units could reach the rule-side code, they altered it (E6).
SUPPORT ("natural formation of boundaries of competency"): niches formed unplanned. Tierra: size
classes, parasites, immune hosts, social groups [read: Ray-1991]. Core War: paper, scissors,
stone and hybrids [read: CW-strategy]. Game strategy space: layers of roughly equal strength
with cycles inside each [read: Spinning-top-2020]. Single-round DRQ specialists each good
against a narrow set [read: DRQ-2026].
CUT AGAINST ("natural formation of boundaries"): the boundary *of a unit* was supplied by hand in
Tierra (memory allocation as a "semi-permeable membrane") and in Avida (protected memory)
[read: Ray-1991; WP-Avida]. In MAP-Elites the niches are cells the user defines
[read: MAP-Elites-2015].
SUPPORT ("tooling and context"): in DGM what evolved was tooling and context handling: file
viewing by lines, string-replace editing, summarising when the context limit is hit, patch
validation and retry [read: DGM-2025 Fig. 3].

**9. "boundaries that form naturally ... organelles ... milieus of competency." (2026-11-14)**
SUPPORT: Tierra's "social" programs that can only copy in groups arose once the population was
closely related [read: Ray-1991]. The York report lists emergence of new levels of individuality
(major transitions) as a hallmark some treat as central [read: Taylor-2016].
CUT AGAINST: that report also records that long sequences of evolved artefacts or behaviours
have not been conclusively observed in built systems, the argument that a finite system cannot
keep making such transitions, and the argument that measures which name their components in
advance cannot detect one [read: Taylor-2016 §2].

**10. "a stable environment outside timespace to be able to have the SIMULATIONS THEMSELVES be
the tests for what rules etc. the geometry is the invariant" (2026-11-19)**
SUPPORT ("simulations themselves be the tests"): the coevolution literature's first stated
benefit: no outside performance measure is needed to run; opponents supply the test
[read: Watson-Pollack-2001 §1; read-2nd: Cartlidge-2004].
SUPPORT ("stable environment", "invariant"): all the working systems have a fixed substrate.
Hughes et al. attribute AlphaGo's tractable novelty to the constraint of fixed rules
[read: Hughes-2024].
CUT AGAINST (a fixed environment sustaining novelty): the POET authors state that with a fixed
non-opponent environment no amount of coevolution leaves the task, and that the environments
"must too change" for open-ended dynamics [read: POET-2019 §2.2]. Adami et al.: in a fixed
single niche complexity rises, and simple environments give only simple genomes
[read: Adami-2000].
CUT AGAINST ("be the tests for what rules"): in these systems the rules are not among the things
tested; they are the fixed part. `[derived]`
CANNOT EXPRESS: "outside timespace"; "geometry" in his sense. The nearest objects are the
gamescape polytope and the spinning-top shape, which are shapes of a results table
[read: OEL-zero-sum-2019; Spinning-top-2020] `[mapping]`.

**11. "We must maximally use evolutionary game theory"; "So quantum game theory" (2026-11-19)**
SUPPORT (evolutionary game theory applies): fitness-proportional selection is the replicator
equation; the theory predicts the cycling seen [read: Ficici-thesis §3.5, ch. 4].
CUT AGAINST (it transfers unchanged): three of four common selection methods do not reproduce
its equilibria and give cycles, chaos or unrelated fixed points [read: Ficici-thesis §4.11].
Noise from a finite population, and the fact that units can only leave whole numbers of
offspring, change the dynamics and the equilibria; truncation selection can neither reach nor
hold a mixed equilibrium [read: Ficici-thesis §6.9].
CANNOT EXPRESS: quantum game theory. No built system I read uses it.

**12. Hoffman on game theory and predictability in quantum (2026-11-21).**
CANNOT EXPRESS. Nothing in this field bears on it.

**13. "rabbit fox thomas calculus as a way to sort of position things in expressionspace ...
game theoretical, evolutionary, with the deterministic substrate following from A" (2026-11-25)**
SUPPORT ("position things in a space" from contest): MAP-Elites places units by
behaviour dimensions; the gamescape and multidimensional Elo place agents by how they fare
against others; Bucci and Pollack embed units in ordered coordinates
[read: MAP-Elites-2015; OEL-zero-sum-2019; Nash-averaging-2018 §3.1; abstract:
Bucci-Pollack-2003].
SUPPORT (fox and rabbit as the standard picture): pursuit and evasion is the field's standard
test bed [read: Simione-Nolfi-2019 §2]; Cartlidge uses robot foxes and rabbits as the example of
a possibly open-ended domain [read: Cartlidge-2004 ch. 3]. Tierra showed a stable host–parasite
cycle [read: Ray-1991].
CUT AGAINST: in MAP-Elites and novelty search the axes are chosen by the builder, and results
depend on that choice [read: MAP-Elites-2015; Lehman-Stanley-2011 §6.3–6.4]. Predator–prey
contest most often cycled [read: Simione-Nolfi-2019].
SUPPORT ("deterministic substrate"): MARS, the Tierran machine and game rules are deterministic;
randomness enters at named points only (placement, mutation, dice, sampling).
CANNOT EXPRESS: "following from A"; Thom's calculus (not in my sources).

**14. "the exterior field is where simulations happen. the interior feeds into those dynamics,
and then also is sorted inherently based on outcomes of simulations." (2026-11-25)**
SUPPORT: AlphaGo Zero: the network (interior) drives the search and so the games (exterior); game
outcomes then retrain the network [read: AGZ-2017] `[mapping]`. Tierra: a program's code
determines its copying; the population is then sorted by the reaper queue [read: Ray-1991].
CUT AGAINST ("sorted inherently"): the sorting rule is a separate, hand-set mechanism in every
case (reaper queue, 55% gate, Elo update, parent-sampling formula). `[derived]`

**15. "what is evolutionarily adaptive? ... both deterministic and thermodynamic ...
information-theoretical, the way a bit is causally related to thermodynamics ... Big Question."
(2026-11-26)**
SUPPORT (that this is the open question): Ficici's thesis is that the unstated answer to "what
counts as a solution" is the single source of the pathologies [read: Ficici-thesis abstract].
Ray built Tierra so that the units, not the builder, would settle it [read: Ray-1991].
SUPPORT ("information-theoretical"): Adami, Ofria and Collier's account of selection as a
Maxwell's demon writing information about the environment into the genome [read: Adami-2000].
SUPPORT ("deterministic"): execution in these machines is deterministic.
CUT AGAINST ("thermodynamic"): the energy terms in these systems are analogies set by the
builder (processor time "thought of as" energy), not physical costs [read: Ray-1991].
WHAT WAS OBSERVED when it was left open: in Tierra, what proved adaptive first was smaller size
and faster copying, then using a neighbour's code [read: Ray-1991]; and the operating system's
settings decided the direction (slicer power) [read: Ray-1991]. In Avida the answer is the
builders' task table [read: WP-Avida].

**16. "these are just instances of [expression] v [expression] simulations. there is no
conflict. there is no 'resolution'. there is only evolutionary game theoretical simulations."
(2026-11-27)**
SUPPORT ("no resolution"): in the cyclic part of a game there is nothing to resolve; Nash
averaging reports that no player is better than another [read: Nash-averaging-2018 Thm 1].
Fictitious play and the league return a mixture, not a winner [read: WP-FP; AlphaStar-2019].
CUT AGAINST: each single contest in these systems does have a resolution, computed by fixed
rules (win, loss, tie). In the transitive part, later units do dominate earlier ones: AlphaStar's
Nash mixture drops old players within days [read: AlphaStar-2019 Fig. 4].

**17. "there is no superseding there is no ruling. there are only expressions and attributive
tags. rules do not exist." (2026-11-27)**
SUPPORT ("no superseding"), cyclic case: as in 16. Ficici: under the common "best average score"
concept, a later answer can contradict the earlier preference even with nothing discarded
[read: Ficici-thesis §9.2.4].
CUT AGAINST ("no superseding"): AlphaGo Zero replaces its best player when a new one wins more
than 55%; hills push off the weakest; a MAP-Elites cell replaces its holder; the dominance
tournament admits only a unit that beats all before it [read: AGZ-2017; CW-hills;
MAP-Elites-2015; Ficici-thesis §3.3].
CUT AGAINST ("no ruling"): each contest outcome is a ruling by the machine or judge (M0).
CUT AGAINST ("rules do not exist"): as in 8. I found no built system without fixed rules.
CANNOT EXPRESS: a tag that is "attributive" yet not the output of some scoring step.

**The lines of thought he names** (Levin, Deacon, Hoffman, Wolfram, Plato, Aristotle, von
Neumann, Shannon). In my sources: Samuel's program followed Shannon's minimax proposal
[read-2nd: SB-Samuel]; the AlphaZero paper names Shannon and von Neumann among those who
analysed chess [read: AlphaZero-2017]; Bedau et al. compare their classes to Wolfram's classes of
cellular automata [read: Bedau-1998]; the Core War strategy page opens with von Neumann and
Morgenstern on paper, scissors and stone [read: CW-strategy]. The others do not appear.

---

## Taken as given

What each system's builders fixed by hand before anything evolved.

- **Core War.** The Redcode instruction set; memory size and its circular layout; alternate
  execution; random placement; the loss condition; hill size and the push-off rule
  [read: Dewdney-1984; CW-hills]. A cycle limit after which a battle is a tie [memory].
- **Core War evolvers / DRQ.** All of the above, plus population settings; for DRQ the language
  model, the first warrior, the MAP-Elites axes, the history length, the fitness formula
  [read: CW-evolving; DRQ-2026].
- **Tierra.** A 32-instruction set designed to survive mutation, with addressing by matching
  templates [read: Ray-1991; Surprising-2018]; the 80-instruction ancestor, written by hand; the
  soup size; memory allocation as each unit's boundary; the slicer and its power; the reaper,
  its queue, the fill level that starts it and the rule that errors move a unit toward death;
  three mutation rates [read: Ray-1991].
- **Avida.** Protected memory and one processor per unit; the ancestor; mutation rates; the list
  of logic tasks and the processor bonus for each; in host–parasite runs, the rule that
  infection needs a shared function and the 80% share [read: WP-Avida; Zaman-2014].
- **Hillis.** The problem (16 inputs); the network encoding; the first 32 comparators, taken
  from the best known network, seeded into the starting population; test samples of 10–20; the
  opposed scoring of the two populations [read-2nd: Ficici-thesis pp. 62–63; Cartlidge-2004 ch. 3]. A spatial
  grid for interactions [read-2nd: Ficici-thesis §1.4, one line; details from memory].
- **Coevolutionary algorithms in general.** Watson and Pollack's list of choices: number of
  populations; who plays whom; how many opponents; the selection scheme; the variation operators
  [read: Watson-Pollack-2001 §3]. Also the solution concept, stated or not
  [read: Ficici-thesis].
- **Novelty search.** The behaviour description; the distance measure; `k`; the archive rule;
  the task world, including the walls that bound behaviour [read: Lehman-Stanley-2011].
- **MAP-Elites.** The dimensions of the grid and the performance measure
  [read: MAP-Elites-2015].
- **Minimal criterion coevolution / POET.** The criterion; the terrain encoding (in the first
  POET, a small set of hand-picked parameters); the too-easy and too-hard thresholds; the
  transfer rule; the optimiser [read: POET-2019; Enh-POET-2020 §4].
- **Samuel.** The board features; the search; a fixed large weight on piece advantage; his own
  resets [read-2nd: SB-Samuel].
- **TD-Gammon.** Rules and dice; the board encoding; in later versions hand-made features taken
  from an earlier program [read: Tesauro-1995].
- **AlphaGo Zero.** The paper lists its own: perfect knowledge of the rules and legal moves; a
  scoring rule (Tromp–Taylor) and a move limit of 722; a 19×19 input matched to the board;
  rotation and reflection symmetry; the network architecture; search settings tuned in a prior
  run; the 55% replacement gate; the resignation threshold; exploration noise
  [read: AGZ-2017, "Domain knowledge", Methods].
- **AlphaStar.** Human replay data for the starting weights and for a penalty on straying from
  human play; strategy statistics drawn from human games; the three roles and each one's rule
  for choosing opponents; the reset schedule; limits on action rate
  [read: AlphaStar-2019].
- **Fictitious play / PSRO.** The game and its payoffs; the best-response procedure; the
  meta-solver [read: PSRO-2017].
- **Elo, Bradley–Terry, TrueSkill.** The probability model (logistic, Gaussian); the K factor;
  the pool; who meets whom [read: WP-Elo; WP-BT; WP-TrueSkill].
- **Debate.** The judge; the format and length; in the studies, verified-quote tools and word
  limits; the claim, assumed and to be tested, that lying is harder than refuting a lie
  [read: Debate-2018; Khan-2024].
- **AI co-scientist.** The underlying model; the six agent roles; the research goal, parsed into
  evaluation criteria; starting Elo 1200; which hypotheses get full debates and which get
  one-turn comparisons; which pairs meet (similar ones first; new and top-ranked ones first)
  [read: Co-scientist-2025, Methods].
- **Darwin Gödel Machine.** A frozen model; the first agent; the benchmark; staged evaluation
  sizes and a 40% threshold; the archive and parent-selection formula; the rule that only agents
  that still compile and can edit code are kept; sandbox and time limits; hidden checkers
  [read: DGM-2025 §3–5, App. H].
- **FunSearch / AlphaEvolve.** The `evaluate` function; a program skeleton with known structure;
  the first program; the islands database; the model. AlphaEvolve states its scope as problems
  whose answers a machine can grade [read: FunSearch-2023; AlphaEvolve-2025 §1–2].
- **Arena.** The Bradley–Terry model; the pair-sampling policy; anonymity filters; who may test
  privately; which models are retired [read: Arena-2024; Illusion-2025].

**Common to all of them** `[derived]` from the list:
1. What a unit is and where it ends.
2. What counts as one contest, and who meets whom.
3. A machine or judge that turns a contest into an outcome.
4. A rule that turns outcomes into copies, deaths, or a number.
5. A way to make new variants (mutation, noise, a language model).
6. A first unit, or a way to make one.
7. Where randomness enters.
8. A limit on some resource (memory, processor time, hill size, compute budget).
9. A separate, outside measure when the builders wanted to know whether it worked.

---

## Not read

**Depth.** For every source marked `[read]` I downloaded the text and read the passages that
carry the claims (by search and by reading sections). I did not read any long paper end to end.
Three PDFs extracted badly and were read with difficulty: Bedau-1998 and Floreano–Nolfi-1997
(letters broken by slashes), Ray-1991 (scanned; some words lost).

**Wanted and not obtained.**
- Hillis (1990), *Physica D* 42. Paywalled. Used Cartlidge's thesis and Ficici's thesis. The two
  agree on 61 comparisons with coevolution; Cartlidge gives 64 without; my memory of the primary
  is 65.
- Cliff and Miller (1995), "Tracking the Red Queen". Not found online. Used Ficici's thesis and
  Simione and Nolfi.
- Ficici and Pollack (1998), "Challenges in coevolutionary learning". Abstract only.
- De Jong and Pollack, "Ideal evaluation from coevolution" (2004). The PDF I got (the 2003
  conference version) did not extract. My statement of its result is from memory.
- Brant and Stanley (2017), minimal criterion coevolution. Paywalled. Used POET's account and the
  Stanley–Lehman–Soros article.
- Lenski et al. (2003). Abstract only, plus Zaman et al.'s account of it.
- Samuel (1959). Used Sutton and Barto's account.
- Rosin and Belew (1997); Stanley and Miikkulainen (2004, dominance tournament; I downloaded it
  and did not read it); Miconi (2009); Sims (1994); Soros and Stanley (2014); Standish; Channon's
  Geb papers; Popovici et al., "Coevolutionary Principles"; Robinson (1951), Shapley (1964),
  Monderer and Shapley (1996), read only as summarised on Wikipedia.
- Parrish et al., Michael et al. and the Palisade chess study: abstracts only.
- The Nature versions of AlphaGo Zero and AlphaStar; I read the authors' unformatted preprints.
- Wikipedia pages for Open-ended evolution, FunSearch and Darwin Gödel Machine returned nothing
  through the API. Wikipedia rate-limited heavily today.

**Claims from memory in these notes** (each is also marked in place):
- No Avida population evolved EQU when only EQU was rewarded.
- An earlier version of the co-scientist paper tying Elo to accuracy on a question benchmark.
- Hillis: 65 comparisons without parasites; details of the spatial grid.
- De Jong and Pollack's result on all tests as objectives and "underlying objectives".
- A cycle limit in Core War after which a battle is a tie.

**Not covered.** OpenAI Five; Polyworld; Echo beyond Bedau's use of it; Lenia and
cellular-automaton artificial life; the wider multi-agent debate literature; generative
adversarial training beyond the Wikipedia summary; quality-diversity beyond MAP-Elites.

---

## Sources

- Dewdney-1984: https://corewar.co.uk/dewdney/1984-05.htm
- WP-CoreWar: https://en.wikipedia.org/wiki/Core_War
- CW-strategy: https://corewar.co.uk/strategy.htm
- CW-evolving: https://corewar.co.uk/evolving.htm
- CW-hills: https://corewar.co.uk/hills.htm
- DRQ-2026 (Digital Red Queen, project page of the paper): https://pub.sakana.ai/drq
- Ray-1991: https://tomray.me/pubs/alife2/Ray1991AnApproachToTheSynthesisOfLife.pdf
- WP-Tierra: https://en.wikipedia.org/wiki/Tierra_(computer_simulation)
- WP-Avida: https://en.wikipedia.org/wiki/Avida_(software)
- Lenski-2003: https://www.nature.com/articles/nature01568
- Zaman-2014: https://journals.plos.org/plosbiology/article?id=10.1371/journal.pbio.1002023
- Adami-2000: https://arxiv.org/abs/physics/0005074
- Bedau-1998: http://people.reed.edu/~mab/publications/papers/alife6.pdf
- Taylor-2016: https://publications.aston.ac.uk/id/eprint/44173/1/artl_a_00210.pdf
- Packard-2019: https://arxiv.org/abs/1909.04430
- SLS-2017 (Stanley, Lehman, Soros): https://www.oreilly.com/radar/open-endedness-the-last-grand-challenge-youve-never-heard-of/
- Hughes-2024: https://arxiv.org/abs/2406.04268
- Lehman-Stanley-2011: https://www.cs.swarthmore.edu/~meeden/DevelopmentalRobotics/lehman_ecj11.pdf
- MAP-Elites-2015: https://arxiv.org/abs/1504.04909
- POET-2019: https://arxiv.org/abs/1901.01753
- Enh-POET-2020: https://arxiv.org/abs/2003.08536
- Watson-Pollack-2001: http://www.demo.cs.brandeis.edu/papers/gecco2001_cdms.pdf
- Ficici-thesis (2004): http://www.demo.cs.brandeis.edu/papers/ficici_thesis_04.pdf
- Ficici-ecal-2001: http://www.demo.cs.brandeis.edu/papers/ficici_ecal_01.pdf
- Ficici-Pollack-1998, Ficici-Pollack-2003, Bucci-Pollack-2003 (abstracts): http://www.demo.cs.brandeis.edu/papers/long.html
- Pollack-Blair-1998: https://link.springer.com/content/pdf/10.1023/A:1007417214905.pdf
- Cartlidge-2004: http://etheses.whiterose.ac.uk/1315/1/cartlidge.pdf
- Simione-Nolfi-2019: https://arxiv.org/abs/1909.08303
- SB-Samuel (Sutton and Barto, 1st ed., §11.2): http://incompleteideas.net/book/first/ebook/node109.html
- Tesauro-1995: https://bkgm.com/articles/tesauro/tdl.html
- AGZ-2017: https://discovery.ucl.ac.uk/id/eprint/10045895/1/agz_unformatted_nature.pdf
- AlphaZero-2017: https://arxiv.org/abs/1712.01815
- Adv-Go-2022: https://arxiv.org/abs/2211.00241
- WP-FP: https://en.wikipedia.org/wiki/Fictitious_play
- PSRO-2017: https://arxiv.org/abs/1711.00832
- Nash-averaging-2018: https://arxiv.org/abs/1806.02643
- OEL-zero-sum-2019: https://arxiv.org/abs/1901.08106
- Spinning-top-2020: https://arxiv.org/abs/2004.09468
- AlphaStar-2019: https://storage.googleapis.com/deepmind-media/research/alphastar/AlphaStar_unformatted.pdf
- PBT-2017: https://arxiv.org/abs/1711.09846
- Bansal-2017: https://arxiv.org/abs/1710.03748
- Hide-seek-2019: https://arxiv.org/abs/1909.07528
- WP-Elo: https://en.wikipedia.org/wiki/Elo_rating_system
- WP-BT: https://en.wikipedia.org/wiki/Bradley%E2%80%93Terry_model
- WP-TrueSkill: https://en.wikipedia.org/wiki/TrueSkill
- WP-GAN: https://en.wikipedia.org/wiki/Generative_adversarial_network
- WP-Goodhart: https://en.wikipedia.org/wiki/Goodhart%27s_law
- WP-RedQueen: https://en.wikipedia.org/wiki/Red_Queen_hypothesis
- Debate-2018: https://arxiv.org/abs/1805.00899
- Parrish-2022: https://arxiv.org/abs/2210.10860
- Michael-2023: https://arxiv.org/abs/2311.08702
- Khan-2024: https://arxiv.org/abs/2402.06782
- Kenton-2024: https://arxiv.org/abs/2407.04622
- Co-scientist-2025: https://arxiv.org/abs/2502.18864
- DGM-2025: https://arxiv.org/abs/2505.22954
- FunSearch-2023: https://www.nature.com/articles/s41586-023-06924-6
- AlphaEvolve-2025: https://arxiv.org/abs/2506.13131
- Arena-2024: https://arxiv.org/abs/2403.04132
- Illusion-2025: https://arxiv.org/abs/2504.20879
- Surprising-2018 (Lehman et al.): https://arxiv.org/abs/1803.03453
- Krakovna-2020: https://deepmind.google/discover/blog/specification-gaming-the-flip-side-of-ai-ingenuity/
- Palisade-2025: https://arxiv.org/abs/2502.13295
