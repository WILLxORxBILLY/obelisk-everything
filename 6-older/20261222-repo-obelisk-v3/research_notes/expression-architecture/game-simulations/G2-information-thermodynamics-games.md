# G2. Information theory, thermodynamics and game theory (von Neumann, Shannon, Kelly, Hoffman, quantum games)

Read on 2026-11-26. This file reports what the field says. It recommends nothing and designs nothing.

**Marks.** `[read]` = I opened the source and read the passage. `[abstract]` = I read only the abstract.
`[summary]` = a search summary of a page I did not open. `[memory]` = recalled, not checked today.
`[derived]` = my own argument. `[mapping]` = my own choice of what stands for what.
Source keys in square brackets, such as [Kelly56], are listed with URLs at the end.

**Words used.** *Payoff*: the number a unit gets from one contest. *Mixed strategy*: choosing among moves
by chance with fixed odds. *Growth rate*: the long-run average of the logarithm of the factor by which a
quantity multiplies per round. *Mutual information* I(X;Y): how many bits knowing Y removes from the
uncertainty about X. *Replicator equation*: the rule "a type's share grows at a rate equal to its payoff
minus the average payoff". *ESS* (evolutionarily stable strategy): a strategy that, once common, cannot be
invaded by a rare alternative. *kT*: Boltzmann's constant times temperature, the natural unit of thermal energy.

---

## Mechanism

Seven accounts in this field answer "how does a unit get, keep and lose an attribute with no judge". They
are not the same mechanism. Each is stated in its own terms.

### M1. Von Neumann: the attribute is "being part of a solution"

- **Minimax theorem (von Neumann 1928).** For a finite two-player zero-sum game with payoff matrix A,
  max over x of min over y of xᵀAy equals min over y of max over x of xᵀAy, where x and y are mixed
  strategies. `[read]` [W-Minimax] Von Neumann is quoted there as saying there could be "no theory of games"
  without it. `[read]` [W-Minimax]
- **Why mixed strategies.** Meyer restates the logic: a game such as matching pennies has "no deterministic
  solution", and von Neumann proved there "must be" a probabilistic one. `[read]` [Meyer99] Shannon gives
  the same definitions: a process that always picks the same move in the same position is a "pure" strategy;
  one with "statistical elements" is "mixed". `[read]` [ShannonChess]
- **What a "solution" is.** For two-player zero-sum games it is the pair of optimal mixed strategies and the
  value they guarantee. `[read]` [W-Minimax] For games of more than two players, von Neumann and Morgenstern's
  solution is the **stable set**: a set of payoff divisions such that none in the set is dominated by another
  in the set, and every division outside is dominated by one inside. `[read]` [W-Coop] They read it as the
  "acceptable behaviours in a society". `[read]` [W-Coop] A stable set may not exist and is typically not
  unique. `[read]` [W-Coop]
- **Utility.** Any agent whose preferences over lotteries obey four axioms (completeness, transitivity,
  continuity, independence) acts as if maximizing the expected value of a function u. u is fixed only up to
  adding a constant and multiplying by a positive number. "No claim is made" that the agent wants to maximize
  u, "only that u exists". `[read]` [W-VNM]
- **How an attribute is held or lost here.** A strategy "has" the attribute of being optimal relative to a
  fixed payoff matrix. Nothing in the theory changes over time. Gain and loss of the attribute happen only
  when the matrix or the strategy set is changed from outside. `[derived]`

### M2. Von Neumann's self-reproducing automaton: the attribute is carried by a description

- The machine has three parts: a "description" of itself, a universal constructor that builds what any
  description says, and a copier of descriptions. `[read]` [W-UC]
- It "can evolve by accumulating mutations of the description, not the machine itself". `[read]` [W-UC]
- Simpler self-copying patterns exist but "have very limited evolvability". `[read]` [W-UC] Von Neumann's
  question was the "threshold of complexity" above which machines can evolve. `[read]` [W-UC]
- Mechanism in one line: an attribute is kept because the description is copied; it changes because the
  copy of the description has an error; it is lost when the lineage carrying that description ends. `[derived]`

### M3. Shannon: information is selection from a set; play is search plus probing

- "The actual message is one selected from a set of possible messages." Meaning is "irrelevant to the
  engineering problem". `[read]` [Shannon48]
- Chess: because it is finite with perfect information, every position is a win, a draw or a loss, and with
  perfect play the game is "fully determined" from the first move. `[read]` [ShannonChess] Full look-ahead is
  "impractical", so the machine looks ahead a few moves and scores positions with an approximate evaluation
  function, by minimax. `[read]` [ShannonChess] [W-Shannon]
- A fixed machine "would always make the same move in the same position", so an opponent who wins once
  "could play the same variation and win continuously". Shannon's remedy is to "leave a statistical element
  in the machine". `[read]` [ShannonChess]
- The mind-reading machine (Bell Labs memo, 1953) plays matching pennies. It looks for patterns in the
  human's past play and plays at random until a pattern has repeated. `[summary]` [Search-MRM] I did not read
  the memo.
- Mechanism: a unit gains an edge over another by detecting regularity in it. It keeps from being exploited
  by being unpredictable. `[derived]` from the two sources above.

### M4. Kelly and its biological versions: the attribute is a higher long-run growth rate

- **Kelly (1956), exact statement.** A gambler bets on the input symbols of a noisy channel, sees the
  received symbol first, and reinvests. With fair odds, "the maximum exponential rate of growth of the
  gambler's capital is equal to the rate of transmission of information over the channel". With unfair odds
  the best growth rate is larger than without the channel "by an amount equal to" that rate. `[read]` [Kelly56]
- Growth rate is G = lim (1/N) log₂(V_N / V₀). `[read]` [Kelly56]
- **Conditions Kelly states.** Profits can be reinvested. The amount bet in each category can be varied.
  The same proportions are bet each time a given symbol is received. `[read]` [Kelly56]
- **Why the logarithm.** Not because of the gambler's taste for money, but because "it is the logarithm
  which is additive in repeated bets and to which the law of large numbers applies". `[read]` [Kelly56]
- **Biological version.** Bergstrom and Lachmann: a population faces environments with probabilities p. The
  "fitness value of information" is the gain in long-run log growth from a cue. In the simplest case it is
  "exactly the mutual information" between cue and environment, and the payoffs "have dropped out". In
  general it is a mix of mutual information and the ordinary decision-theory value of information, and the
  entropy of the environment is an upper bound. `[read]` [BL05]
- **Rivoire and Leibler (2011), exact conditions.** With (A1) no use of inherited information, (A2) all
  individuals receiving the same cue, and (A3) each type surviving in exactly one environment, the model is
  Kelly's horse race. The best strategy is "proportional betting", π(x) = p(x), which does not depend on
  the returns. `[read]` [RL11] The long-run growth rate is a Lyapunov exponent and is reached "with
  probability 1". `[read]` [RL11] They take "the long-term growth rate as a measure of fitness". `[read]` [RL11]
- When each individual senses for itself (A2 dropped), the mutual-information bound "can be violated": a
  population may "acquire, in a distributed form," more accurate information than any member. `[read]` [RL11]
- **Bet-hedging.** In varying environments long-run fitness "is best measured using the geometric mean".
  One zero-fitness year gives a geometric mean of zero. `[read]` [W-BetHedge]
- Mechanism: an attribute (a way of responding to cues, or a way of spreading risk) is gained by a lineage
  because lineages with it multiply faster in the long run. It is lost when its growth rate is lower. Nobody
  compares the lineages; their numbers do. `[derived]`

### M5. Selection as inference: the attribute is weight in a distribution

- **Shalizi (2009).** Bayesian updating "has the same form" as the discrete replicator equation once the
  population share is read as posterior probability and fitness as likelihood. It is "an extra simple case",
  since the fitness is frequency-independent. He calls the starting point an "analogy". `[read]` [Shalizi09]
  Under his conditions selection drives the population "to the peaks of the long-run fitness function, at
  the cost of reducing the diversity". `[read]` [Shalizi09]
- **Harper (2009).** A "formal similarity" and an "analogy": prior ↔ population state, evidence ↔ fitness
  landscape, normalizer ↔ mean fitness, posterior ↔ next population state. `[read]` [Harper09] Theorem 1:
  a state x̂ is an interior ESS of the replicator dynamic if and only if the Kullback–Leibler divergence
  D(x̂‖x) is a local Lyapunov function (it only goes down along the motion). `[read]` [Harper09]
- **Frank (2012).** "The change in the mean logarithm of fitness is the Jeffreys information divergence"
  between the population before and after selection. Fisher information is its limit for small changes.
  `[read]` [Frank12] He says the link between selection and information theory "has never been compelling"
  before, and that "controversy remains" about whether entropy and information are the same concept.
  `[read]` [Frank12]
- **Kimura (1961).** Genetic information is defined as the negative logarithm of the chance probability of
  a genetic constitution. Its rate of accumulation is "directly proportional to the substitutional load".
  With a load of 0.199 he estimates about 10⁸ bits since the Cambrian. `[abstract]` [Kimura61]
  0.199 / ln 2 ≈ 0.29 bits per generation. `[derived]` arithmetic; the formula itself was dropped from the
  abstract text I read, and I recall it as load divided by ln 2 `[memory]`.
- **Hledík, Barton, Tkačik (2022).** Information accumulated by selection is the KL divergence between the
  actual distribution of genotype frequencies and the neutral one. The accumulation rate is bounded above by
  population size times the cost of selection. The bound holds for Wright–Fisher, Moran and diffusion
  models and any form of selection, mutation and recombination. `[abstract]` [HBT22]
- **Adami.** "Information is also 'that which evolves'"; adaptation fixes information about the environment
  in the genome and environmental change can lose it. `[abstract]` [Adami12]
- **Baez and Pollard.** Under stated assumptions relative entropy is non-increasing in replicator dynamics,
  Markov processes and reaction networks; in chemistry this is a form of the second law, in ecology it
  "make[s] precise" that a population gains information as it nears equilibrium. `[abstract]` [BaezPollard]

**What is shown and what is analogy.**
- Shown: the discrete replicator update and Bayes' rule are the same algebraic map when fitness does not
  depend on frequencies. `[read]` [Shalizi09] [Harper09]
- Shown: KL divergence to an interior ESS is a Lyapunov function, and this property characterizes the ESS.
  `[read]` [Harper09]
- Shown: change in mean log fitness under selection equals a Jeffreys divergence between two population
  distributions. `[read]` [Frank12]
- Analogy, in the authors' own word: that the population is "inferring" something. `[read]` [Shalizi09] [Harper09]
- The divergences above compare the population with itself at another time, or with a neutral reference.
  None of them is a mutual information between the population and a separately defined environment variable.
  The phrase "information about the environment" is an interpretation laid on top. `[derived]`

### M6. The bit and thermodynamics, then selection and thermodynamics

**The bit.**
- **Szilard (1929).** One molecule in a box at temperature T. Measure which half it is in; let it push a
  piston. One measurement with two equally likely outcomes; entropy falls by k ln 2 per cycle; work is
  drawn from a single heat bath. `[read]` [Parrondo23]
- **Landauer (1961), as Bennett states it.** Any "logically irreversible" operation, such as erasing a bit
  or merging two computation paths, must come with an entropy increase in the parts of the device or
  environment that do not carry information. `[read]` [Bennett03] The reason given: the underlying dynamics
  conserves fine-grained entropy, so a drop in the entropy of the information-bearing parts must be made up
  elsewhere. `[read]` [Bennett03]
- **Bennett's qualification.** Erasing *random* data can be thermodynamically reversible: entropy is moved,
  not made. Erasing *known* data is irreversible. `[read]` [Bennett03] Bennett says the principle is "in a
  sense" a "consequence or restatement of the Second Law". `[read]` [Bennett03]
- **Modern form (Sagawa and Ueda).** Work for a feedback process obeys W ≥ ΔF − kT·I(X;M), where I is the
  mutual information between system state and measurement outcome. The ordinary second law returns once the
  cost of measuring and resetting the memory is counted. `[read]` [Parrondo23] In this framing "information
  appears as a novel thermodynamic resource". `[read]` [Parrondo23]
- **Experiments.** Erasing one bit held by a colloidal particle in a double well: mean heat "saturates at
  the Landauer bound" for long cycles. `[read]` [Berut15] Feedback-trap test: work of at least kT ln 2 is
  needed to halve the number of states; a control that does not reduce states is reversible; "in individual
  cycles, the work to erase can be below the Landauer limit". `[read]` [Jun14] Single-electron Szilard
  engine: kT ln 2 of heat extracted per bit created. `[read]` [Koski14] Brownian-rotor feedback engine:
  "information is converted to free energy". `[read]` [Toyabe10]
- At room temperature the bound is about 2.9 × 10⁻²¹ joule per bit. `[read]` [W-Landauer]

**Selection and thermodynamics.**
- **England (2013).** A lower bound on the heat produced during self-replication in a heat bath, set by
  "the growth rate, internal entropy, and durability of the replicator". Derived from microscopic
  reversibility after choosing a coarse-graining that says what counts as one replicator. `[read]` [England13]
  I recall the published form as β⟨Δq⟩ + ΔS_int ≥ ln(g/δ), g the growth rate and δ the decay rate
  `[memory]`; the version I read today does not print it in that form.
- **Perunov, Marsland, England (2015).** They "argue for a general tendency" of driven many-particle
  systems to organize into states formed through reliable absorption and dissipation of work. They stress
  that no self-replication or selection is assumed, and that dissipation is "sometimes, but not always"
  coupled to irreversible drift. `[read]` [PME15] This is an argument for a tendency, not a theorem that
  matter adapts. `[derived]` from their wording.
- **Haldane (1957).** A limit on the speed of beneficial substitution; about one gene substitution per
  300 generations. `[read]` [W-Haldane]
- **Mustonen and Lässig (2010).** Fitness flux is "the selective effect of [a population's] genotype
  frequency changes". The fitness-flux theorem "generalizes Fisher's fundamental theorem" to mutation,
  drift and time-dependent selection. Their Eq. 4 "belongs to a set of relations known as fluctuation
  theorems". Consequence: a lower bound on average fitness flux given by a relative-entropy difference.
  Stationary non-equilibrium evolution is predicted to be adaptive; in shrinking populations average flux
  "can become negative". `[read]` [ML10]
- **Kobayashi and Sughiyama (2015).** Fluctuation relations for fitness in populations that switch
  phenotype with or without sensing. Selection is "regarded as passive information compression". The gain
  from sensing is a multivariate mutual information. They speak of "shared mathematical structures" and a
  future "integration" of information thermodynamics and evolutionary dynamics. `[read]` [KS15]

**Derived versus conjecture.**
- Derived (theorem plus experiment): the Landauer bound; the feedback second law. `[read]` above.
- Derived (theorem under stated assumptions): England's replication bound; the fitness-flux theorem;
  fitness fluctuation relations. `[read]` above.
- Conjecture or disputed: that driven matter generally adapts ("dissipative adaptation"). `[read]` [PME15]
  Counter-statement: there is no "general positive correlation between important life-supporting properties
  and the entropy production rate". `[read]` [BaiesiMaes18]
- The fluctuation theorems of [ML10] and [KS15] have the *form* of thermodynamic ones. The quantities in
  them are fitness and frequency distributions, not heat and physical entropy. `[derived]` from reading both.

### M7. Hoffman: the attribute is a perceptual strategy that pays

Covered in full under "Edges" and "Against his words". In one line: perceptual strategies compete in a
resource game; the one with higher expected fitness payoff takes over; truth plays no part in the
scoring. `[read]` [FBT-pre] [ITP15]

---

## The parts

### Who plays which part, by account

| Account | Unit that competes | Competes with | One contest or probe | What comes out | What carries it forward | Environment | Fixed / changing |
|---|---|---|---|---|---|---|---|
| von Neumann zero-sum game `[read]` [W-Minimax] | a player choosing a mixed strategy | one opponent | one play of the matrix game | a payoff number; one's gain is the other's loss | nothing; the game is one-shot | none beyond the matrix | matrix and strategy sets fixed; nothing changes |
| von Neumann automaton `[read]` [W-UC] | machine plus description | not specified | not specified | a copy, possibly with a changed description | the copied description | the cellular grid and its update rule | grid rule fixed; descriptions change |
| Shannon chess / mind reader `[read]` [ShannonChess], `[summary]` [Search-MRM] | a move-choosing procedure | an opponent's procedure | one game; one guess | win, draw or loss; right or wrong guess | the machine's stored record of the opponent's pattern | the rules of the game | rules fixed; the model of the opponent changes |
| Kelly `[read]` [Kelly56] | a betting rule (fractions per received symbol) | the odds; in effect other rules | one bet | capital multiplied by a factor | the capital itself, reinvested | chance event plus channel | probabilities and odds fixed; capital changes |
| Fitness value of information `[read]` [BL05] [RL11] | a lineage with a rule for choosing phenotypes | other lineages, through numbers | one generation in one environment state | number of offspring | the lineage's size and its inherited rule | sequence of environment states and cues | environment statistics fixed; lineage sizes change |
| Replicator / inference `[read]` [Harper09] [Shalizi09] | a type (strategy, hypothesis) | all other types, through the mean | one time step | relative growth: payoff minus average | the frequency vector | the payoff function | payoff function fixed; frequencies change |
| Landauer / Szilard `[read]` [Parrondo23] | a memory and a system in a heat bath | not a contest | one measurement, one erasure | work extracted or heat released | the memory record | the heat bath at temperature T | temperature fixed; correlations change |
| Fitness flux `[read]` [ML10] | a population's genotype-frequency state | mutation and drift against selection | one frequency change | its selective effect | the frequencies | a fitness "seascape" that may move in time | none fixed except the mutation-drift reference |
| Hoffman FBT `[read]` [FBT-pre] | a perceptual strategy ("Truth" or "Fitness-only") | the other strategy | choice among territories seen through a fixed sensory map | expected fitness payoff | population share (replicator or Moran) | world states W, prior, fitness function | all three fixed; shares change |
| Quantum games `[read]` [Meyer99] [EWL99] | a player choosing a unitary operation | the other player | one run: prepare, act, measure | expected classical payoff over measurement outcomes | nothing; one-shot | initial state and measurement, supplied by a referee | all fixed |
| Quantum ESS `[read]` [IqbalToor] | a strategy, classical or quantum | rare mutants with another strategy | pairwise quantum game | expected payoff, used as fitness | population share | the initial quantum state | payoff table and state fixed; shares change |

### What the payoff is measured in, and whether the units convert

| Account | Payoff unit | Converts to the others by |
|---|---|---|
| von Neumann–Morgenstern | utility: a number with no fixed zero and no fixed scale `[read]` [W-VNM] | nothing. No theorem ties utility to bits or energy. `[derived]` |
| Kelly | capital growth rate, in doublings (bits) per bet `[read]` [Kelly56] | **theorem**: equals Shannon's transmission rate under fair odds, reinvestment and fixed proportions `[read]` [Kelly56] |
| Fitness value of information | log growth rate of a lineage per generation `[read]` [BL05] [RL11] | **theorem**: gain from a cue ≤ mutual information under A1–A3; equality in special cases; bound fails without A2 `[read]` [RL11] |
| Replicator / Frank | mean log fitness; KL or Jeffreys divergence, in nats or bits `[read]` [Frank12] [Harper09] | **identity** between change in mean log fitness and a divergence `[read]` [Frank12]; "inference" reading is analogy `[read]` [Harper09] |
| Kimura / Hledík et al. | bits accumulated per generation; cost in selective deaths or fitness variance `[abstract]` [Kimura61] [HBT22] | **theorem**: accumulation rate ≤ population size × cost of selection `[abstract]` [HBT22] |
| Landauer / Szilard / Sagawa–Ueda | work and heat in joules; entropy in k | **theorem and experiment**: 1 bit ↔ at most kT ln 2 of work, at least kT ln 2 of heat on erasure `[read]` [Parrondo23] [Berut15] [Koski14] |
| Kelly ↔ Szilard | capital vs work | **analogy with a one-to-one variable swap**: "bits are converted into wealth" vs "into energy"; "fundamental formulas in one field apply to the other after simple replacement of variables" `[read]` [VPM16]. Jarzynski-type equalities hold for gambling `[abstract]` [HH15]. No physical law converts money into joules. `[derived]` |
| Fitness ↔ thermodynamics | fitness flux vs entropy production | **same mathematical form** (fluctuation theorems) `[read]` [ML10] [KS15]. The authors of [KS15] call it a "shared mathematical structure". Not a physical identity. `[derived]` |
| England | heat per replication in kT; growth rate | **theorem (a lower bound)** tying a real growth rate to real heat, given a coarse-graining `[read]` [England13] |
| Thermodynamics of prediction | dissipated work vs non-predictive information kept by a driven system | **theorem**: a "fundamental equivalence" between model inefficiency and dissipation `[abstract]` [Still12] |
| Semantic information | bits of system–environment correlation that are "causally necessary" for the system to stay in a low-entropy state, found by scrambling the correlation and seeing what is lost `[abstract]` [KW18] | **definition**, not a theorem; ties bits to persistence through a counterfactual test |
| Free energy principle | variational free energy, in nats | **not** thermodynamic free energy: it "is distinct from thermodynamic (Helmholtz) free energy" `[read]` [W-FEP] |
| Hoffman FBT | expected fitness: any non-negative function on world states `[read]` [FBT-pre] | nothing. No information or energy measure appears in the theorem. `[derived]` |
| Quantum games | expected value of a classical payoff table `[read]` [EWL99] | nothing |

Summary of the table `[derived]`: there are two solid bridges and one formal one. Solid: bits ↔ growth rate
(Kelly; Bergstrom–Lachmann; Rivoire–Leibler) and bits ↔ joules (Landauer; Sagawa–Ueda). Formal only:
growth rate ↔ joules, where the same equations appear with different variables. The one place a real growth
rate is tied to real heat by a theorem is England's bound, and it is an inequality. Utility and Hoffman's
fitness payoff connect to neither.

### Deterministic, random, energy, information

- **Deterministic.** The replicator equation is "a deterministic, monotone, non-linear, and non-innovative
  dynamic". `[read]` [W-Replicator] It is the infinite-population limit; setting the noise terms to zero in
  the stochastic version recovers it. `[read]` [W-Replicator] The Lotka–Volterra rabbit–fox equations are
  deterministic and periodic. `[read]` [W-LV] Chess with perfect play is "fully determined". `[read]`
  [ShannonChess] Von Neumann's cellular automaton updates by a fixed rule. `[read]` [W-UC]
- **Random by construction.** Mixed strategies. Genetic drift, "change in the frequency of an existing
  allele in a population due to chance". `[read]` [W-Drift] In the finite-population Moran process random
  fluctuation always ends with a type either extinct or fixed, which "deterministic processes ... cannot
  model". `[read]` [W-Moran] The environment sequence in Kelly and in bet-hedging. Thermal motion in Szilard.
- **Random in the single case, fixed in the long run.** Kelly's growth rate holds by the law of large
  numbers. `[read]` [Kelly56] Rivoire–Leibler's holds "with probability 1". `[read]` [RL11] Shalizi's result
  needs the long-run fitness to be "a determinate function" despite fluctuations. `[read]` [Shalizi09] The
  second law holds on average; single cycles can beat the Landauer limit. `[read]` [Jun14]
- **What "deterministic" can exactly mean for a selection process.** Three different things in these
  sources `[derived]`: (a) the update rule has no chance term (replicator equation, infinite population);
  (b) the single events are random but a long-run rate is fixed with probability 1 (Kelly, Lyapunov
  exponent); (c) the outcome is fixed in principle but cannot be computed in practice (Shannon's chess).
  Drift fits none of these: with finite numbers, which type fixes is a matter of chance, and a neutral type
  fixes with probability 1/N. `[read]` [W-Moran]
- **Stated in energy.** Only Szilard, Landauer, Sagawa–Ueda, England, Perunov et al., Still et al.
- **Stated in information.** Shannon, Kelly, Bergstrom–Lachmann, Rivoire–Leibler, Harper, Frank, Kimura,
  Hledík et al., Kolchinsky–Wolpert, the free energy principle.
- **Stated in neither.** Von Neumann–Morgenstern utility; Hoffman's fitness payoffs; quantum-game payoffs.

---

## Over time

| Outcome | Condition | Source |
|---|---|---|
| A value and optimal mixed strategies exist | finite two-player zero-sum game | `[read]` [W-Minimax] |
| Stable equilibrium at an interior point | an interior ESS exists; then KL divergence to it falls monotonically nearby | `[read]` [Harper09] |
| One of two types takes over; or both coexist; or the winner depends on the start; or neutral | the four generic cases of a two-type infinite-population game, by the ordering of the four payoffs | `[read]` (Nowak's theorem as quoted in [FBT-pre]) |
| Collapse toward the best-fitting type, with loss of diversity | frequency-independent fitness with a determinate long-run value, no mutation | `[read]` [Shalizi09] |
| Fixation of one type, always | any finite population without mutation (Moran process) | `[read]` [W-Moran] |
| Permanent variety is optimal | environment varies and each type does well in a different state: best is "proportional betting" | `[read]` [RL11] [Kelly56] [W-BetHedge] |
| Ruin with probability approaching 1 | maximizing expected value instead of expected log when a total loss is possible | `[read]` [Kelly56] [RL11] |
| Cycles | Lotka–Volterra predator–prey: periodic orbits with a conserved quantity V | `[read]` [W-LV] |
| Cycles in strategy shares | rock–paper–scissors-type payoffs under the replicator equation | `[memory]` |
| Extinction of dominated strategies | strictly dominated strategies vanish under replicator dynamics | `[memory]` |
| Continuous adaptation with no resting point | a moving fitness "seascape": positive fitness flux in stationary non-equilibrium | `[read]` [ML10] |
| Loss of fitness | shrinking population size: average fitness flux can be negative | `[read]` [ML10] |
| Loss of accumulated information | mutation rate above the "error threshold": the population disperses over all sequences | `[read]` [W-Quasi] |
| Speed limit on accumulation | about one substitution per 300 generations (Haldane); rate ≤ population size × cost (Hledík et al.) | `[read]` [W-Haldane], `[abstract]` [HBT22] |
| No equilibrium in pure strategies | two-player zero-sum game where both use unitary strategies (Meyer, Theorem 2); full-strategy quantum prisoner's dilemma | `[read]` [Meyer99] [BH01] |
| Equilibrium always exists | once mixtures of quantum strategies are allowed (Meyer, Theorem 3) | `[read]` [Meyer99] |
| An ESS appears or disappears while the Nash equilibrium stays | switching the initial quantum state between entangled and unentangled in an asymmetric game | `[read]` [IqbalToor] |
| Truth-tracking perception goes extinct | fitness not monotonic in the world variable, one fixed fitness function | `[read]` [ITP15] |
| Truth-tracking perception is favoured | many independent utility functions served by one inflexible perceptual system | `[abstract]` [Berke22] |
| Open-ended novelty | no theorem in what I read gives it. The replicator equation "does not include mechanisms for mutation" and is "non-innovative". Von Neumann posed the threshold question and did not state a theorem. | `[read]` [W-Replicator] [W-UC]; absence claim is `[derived]` |
| Arms race | named the Red Queen (Van Valen 1973) | `[memory]` |

---

## Edges

### Kelly and the fitness value of information
- The equality "growth rate = information rate" needs fair odds, reinvestment, and control of the split.
  `[read]` [Kelly56]
- It is a statement about the limit of many bets. "If the game were to be stopped after N bets" the best
  play depends on how the gambler values money. `[read]` [Kelly56]
- Kelly notes that theorems showing his fixed-proportion strategy beats time-varying ones "remain to be
  proved". `[read]` [Kelly56] Later work did this `[memory]`.
- The mutual-information bound on the value of a cue is a property of the *common-cue* case. With
  individual sensing it is exceeded. `[read]` [RL11]
- Rivoire and Leibler open by calling fitness "itself an elusive notion". `[read]` [RL11]
- "Long-run growth rate is what selection acts on" is a result for a lineage in a large population over
  many generations. In small populations, and over short runs, chance fixation is not described by it.
  `[derived]` from [W-Moran] and [RL11].

### Selection as inference
- Bayes' rule matches the replicator update only when fitness is frequency-independent. `[read]`
  [Shalizi09] Games are the frequency-dependent case, so the match with inference is weakest exactly where
  game theory starts. `[derived]`
- Under frequency dependence, mean fitness need not rise. `[memory]`
- "Information" means four different quantities in M5: improbability of a genome (Kimura), Jeffreys
  divergence between successive populations (Frank), KL divergence to an ESS (Harper), KL divergence from a
  neutral reference (Hledík et al.). `[derived]`
- Shannon's own definition sets meaning aside. `[read]` [Shannon48] Kolchinsky and Wolpert build a separate
  "semantic information" for the part that matters to the system. `[abstract]` [KW18]

### The bit and thermodynamics
- The bound is reached only for arbitrarily slow erasure; finite-time erasure costs extra, falling as
  1/time. `[read]` [W-Landauer]
- The cost need not be paid in energy; it can be paid in another conserved quantity such as angular
  momentum. `[read]` [W-Landauer]
- "There is no a priori relationship between logical reversibility ... and thermodynamic reversibility":
  one is a property of the abstract map, the other of the hardware. `[read]` [W-Landauer]
- Earman and Norton's "sound versus profound" dilemma: an information-based rescue of the second law
  either assumes the second law (sound, but then adds nothing) or does not (profound, but then unproven).
  `[read]` [SEP-IE] Bennett calls this the objection "of greatest merit". `[read]` [Bennett03]
- Another listed objection: heat and logical reversibility are "apples and oranges". `[read]` [Bennett03]
- Confusion to avoid: Shannon entropy of a message and thermodynamic entropy of a body are linked only when
  the message is held in physical states in contact with a heat bath. `[derived]` from [Parrondo23].
- Scale: computers in 2012 used about a billion times the Landauer energy per operation. `[read]` [W-Landauer]

### Selection and thermodynamics
- England's bound needs a prior choice of what counts as one replicator (a coarse-graining). His example:
  ask a microbiologist to count the cells in each microstate. `[read]` [England13]
- Dissipative adaptation is argued, with the authors' own "sometimes, but not always". `[read]` [PME15]
  More dissipation does not generally mean better function. `[read]` [BaiesiMaes18]
- The analogy "population size ↔ inverse temperature, fitness ↔ energy" (Sella and Hirsh 2005) is an
  analogy of form. `[memory]`
- Haldane's limit was treated as a dilemma; Kimura's neutral theory was offered as a way out; other ways
  out have been proposed. `[read]` [W-Haldane]

### Free energy principle and active inference
- Claim: any system with a "Markov blanket" (a set of states separating inside from outside) behaves as if
  minimizing variational free energy, an upper bound on surprise. `[read]` [W-FEP] [FFGL22]
- Friston's own status claim: it is "a principle"; "it cannot be falsified". `[read]` [W-FEP]
- Biehl, Pollock, Kanai: different papers' definitions of the Markov blanket "are not equivalent"; a key
  rewriting step is "not generally correct" without unstated assumptions; the original free energy lemma
  "is wrong" taken at face value; the Bayesian reading is "not sufficiently justified". `[read]` [Biehl20]
- Aguilera et al.: in the simplest linear systems the blanket condition and the flow restrictions hold
  "only ... for a very narrow space of parameters"; suitable systems lack the perception–action asymmetry
  typical of living things; a central step equates the dynamics of averages with the average of dynamics.
  `[read]` [Aguilera21]
- It is often read as a bridge to thermodynamics. Variational free energy is not thermodynamic free energy.
  `[read]` [W-FEP]
- Fields, Friston, Glazebrook, Levin restate it for generic quantum systems, "spacetime-background free",
  and say it is "asymptotically equivalent to the Principle of Unitarity". `[abstract]` [FFGL22]
- The "dark room" objection (a surprise-minimizer should sit in the dark) `[memory]`. Bruineberg et al.,
  "The Emperor's New Markov Blankets" `[memory]`, not read.

### Hoffman: fitness beats truth
**Exact setup.** `[read]` [FBT-pre]
- A set of world states W, a set of sensory states X, a fixed map P from W to X, a prior on W, and a
  fitness function from W to the non-negative numbers. All "fixed and known to the organism".
- A resource game: the organism sees several territories through X and picks one.
- "Truth" strategy: for each sensory state, compute the single most probable world state (the MAP
  estimate), then pick the territory whose estimated world state has the highest fitness.
- "Fitness-only" strategy: for each sensory state, average the fitness over the posterior on world
  states, and pick the highest expected fitness. It "makes no attempt to estimate the 'true' world state".
- The two are then set against each other with a 2×2 payoff matrix, under the replicator dynamic for
  infinite populations and the Moran process for finite ones.

**What counts as fitness.** The given function on W. It is "non-monotonic" in typical cases (too little or
too much of a resource both kill). `[read]` [FBT-pre]

**What is proved.** "Fitness-Only will never be dominated by Truth." `[read]` [FBT-pre] Quantitative form:
over all fitness functions and priors, the probability that Fitness-only strictly dominates Truth is at
least (|X|−3)/(|X|−1), |X| the number of sensory states `[read]`, with the formula garbled in the text I
extracted and filled in from `[memory]`. The published abstract says dominance "increases with the size of
the perceptual space". `[read]` [FBT-pub]

**Earlier simulations.** Monte Carlo runs of territory games; "strict interface strategies" tuned to
fitness "routinely drive" realist strategies to extinction; more complexity, or a cost for information and
computation, makes it worse for the realists. Truth survives "only if fitness varies monotonically with
truth". `[read]` [ITP15]

**Assumptions the result rests on.** `[read]` [FBT-pre] unless marked
- One fixed fitness function at a time (the paper adds that the theorem applies moment by moment to
  changing ones).
- Both strategies use the same sensory map and the same Bayesian posterior over world states. The
  difference is only the last step: act on the single best guess, or act on the expected payoff. `[derived]`
  from the definitions above.
- Expected-payoff maximization can never do worse in expected payoff than acting on a point estimate. That
  much is a standard decision-theory fact. `[memory]` The theorem's content is the *probability* of strict
  dominance over random fitness functions. `[derived]`
- "Random fitness function" means drawn from the set of all functions, where non-monotonic ones are
  "many more". `[read]` [FBT-pre]

**Published criticisms.**
- Berke, Walter-Terrill, Jara-Ettinger, Scholl (2022): earlier models used single utility functions;
  perception serves many independent goals and cannot be re-tuned for each. In simulations, "as the number
  of independent utility functions increases, the distinction between 'interface' and 'veridical'
  perceptual systems dissolves". `[abstract]` [Berke22]
- The argument uses a world W with definite states and an evolutionary theory with real organisms to
  conclude that perception shows neither; critics call this self-undermining (Bagwell 2023; Cohen 2015).
  `[memory]`, not read. Hoffman and Prakash themselves note that evolutionary theory "as it's standardly
  described, assumes object permanence". `[read]` [ObjCons14]
- "Truth" as MAP estimation is a narrow stand-in for veridical perception (Martínez 2019 and others).
  `[memory]`, not read.

**What Hoffman and Fields say about game theory, prediction and quantum settings (their words).**
- Hoffman: "Evolution is now a mathematically precise theory. This is called evolutionary game theory";
  it "has the tools to answer that question precisely". `[read]` [Hoffman-pod]
- Hoffman, Singh, Prakash: the interface theory's predictions "are made by the standard 'Copenhagen'
  interpretation of quantum theory" and by "quantum Bayesianism": an unobserved electron has no position,
  and "no causal account can be given for the precise measurement obtained". `[read]` [ITP15]
- Hoffman and Prakash: "two considerations, from evolutionary biology and quantum physics"; on some
  interpretations "wave functions are compendia of subjective probabilities". `[read]` [ObjCons14]
- Hoffman: "Physics tells us that there are no public physical objects." `[read]` [Quanta16]
- Fields and Glazebrook (2024): "any physical interaction can be interpreted as a game", shown by drawing
  on "the free energy principle and the theory of quantum reference frames"; the "incompleteness and
  undecidability" of the Nash equilibrium follow from "certain no-go theorems"; they "discuss Bayesian
  games in the light of Bell non-locality and establish the basics of quantum games". `[abstract]` [FG24]
- **I did not find**, in any text I read, Hoffman saying that game theory is the best available tool in
  quantum settings for showing predictability. In what I read, game theory appears on the evolution side
  of his argument and quantum theory on the physics side, as two separate supports. See "Not read".
- Near neighbours in the physics literature, not by Hoffman: Deutsch (1999) claims the probabilistic
  predictions of quantum theory follow from its non-probabilistic axioms "together with the
  non-probabilistic part of classical decision theory". `[abstract]` [Deutsch99] QBism has "its roots in
  personalist Bayesian probability theory". `[abstract]` [Fuchs10]

### Quantum game theory
- **Meyer (1999).** Penny-flip game: Q moves, Picard moves, Q moves; neither sees the coin. Classically
  it is matching pennies with value 0. If Q may use unitary operations and Picard only flips or not, Q
  wins; in Meyer's story he wins ten games running `[read]`, and I recall the calculation as giving Q the
  win with certainty `[memory]`. Theorem 1: a player using a quantum strategy against a classical one does at least as
  well as with the best mixed strategy. Theorem 2: with both quantum, a two-player zero-sum game "need not
  have" an equilibrium. Theorem 3: with mixtures of quantum strategies there always is one. `[read]` [Meyer99]
- **Eisert, Wilkens, Lewenstein (1999).** Each prisoner acts on one qubit of an entangled pair; the pair is
  disentangled and measured. With a two-parameter set of operations, the move Q played by both is the
  unique equilibrium and pays as mutual cooperation, so the game "ceases to pose a dilemma". Their own
  note: with the most general operations the unique equilibrium is replaced, and the focal one pays 2.25
  each. They also raise the objection that the game "can be played by purely classical means" with a judge
  who computes. `[read]` [EWL99]
- **Benjamin and Hayden.** The two-parameter restriction is not closed under composition and reflects no
  "reasonable physical constraint". With all local unitaries, for any move by one player the other has a
  perfect counter-move, so "there is no equilibrium in the space of deterministic quantum strategies". With
  random choice of unitary there is one, and each player's expected payoff is "an unbiased average over the
  classical pay-offs". `[read]` [BH01] For the table used, that average is (3+0+5+1)/4 = 2.25. `[derived]`
- **van Enk and Pike.** The quantized dilemma is captured "completely by a classical game" with a third
  move Q added to the table. "Games ... are defined by their rules, and if you change the rules, you
  change the game." Handing players an entangled state lets them use correlations, "violating the spirit
  of a noncooperative game". `[read]` [vEP02]
- **Reply in the review literature.** Khan et al.: the same objection would rule out mixed strategies,
  which also extend the original game; the extension is "prescriptive", a mechanism design, not a
  description. They report that the criticism centred on the Eisert protocol, not on Meyer. `[read]` [Khan18]
- **Quantum ESS (Iqbal and Toor).** Payoffs are computed from the quantum game, then the ordinary ESS
  conditions are applied. `[read]` [IqbalToor] Results: one-parameter quantum mutants cannot invade the
  classical ESS "defect"; two-parameter mutants can when their phase exceeds arcsin(1/√5); in an asymmetric
  game an ESS pair "can be made to appear or disappear" by changing the initial state while the Nash
  equilibrium stays. They say the idea "needs more substantive evidence than we have provided". `[read]`
  [IqbalToor] The population dynamics in this work is the classical one; only the payoff table is computed
  quantum-mechanically. `[derived]`
- **What is gained that is not just another classical game.** In games of incomplete information, players
  sharing entangled particles reach joint strategies "impossible to achieve in the classical setting", a
  "genuine advantage", when the payoff has the form of a Bell inequality and in some cases beyond.
  `[read]` [BL13] In "pseudo-telepathy" games entangled players win with certainty where classical players
  cannot. `[read]` [W-PseudoTel] Meyer ties his result to quantum algorithms, where the gain is
  efficiency. `[read]` [Meyer99] For games like the Eisert dilemma, where efficiency plays no role, the
  outcomes can be reproduced by a classical table. `[read]` [vEP02]

### Ways these processes go wrong, or produce something other than the name suggests
- "Survival of the fittest" under drift: a neutral or worse type can fix by chance. `[read]` [W-Moran] [W-Drift]
- Maximizing expected payoff each round leads to almost certain ruin. `[read]` [Kelly56] [RL11]
- Selection as inference converges on the best *available* hypothesis, which may be wrong; Shalizi's paper
  is about misspecified models. `[read]` [Shalizi09]
- Selection for payoff does not select for accuracy. `[read]` [FBT-pre]
- Too much mutation erases what selection stored. `[read]` [W-Quasi]
- A deterministic player is exploitable by anyone who has seen it lose once. `[read]` [ShannonChess]
- Deterministic predator–prey cycles pass through "extremely low numbers" where, with discrete
  individuals, chance would end the cycle. `[read]` [W-LV]
- "Quantum" solutions that solve a different game from the one named. `[read]` [vEP02]
- "Free energy" that is not free energy. `[read]` [W-FEP]

---

## Against his words

One entry per statement. SUPPORT, CUTS AGAINST, CANNOT EXPRESS are about this field only.

**1. "there is only one type of expression. expressions don't impose their adjudication on other
expressions."**
- SUPPORT: in every account above the outcome of a contest is a number produced by the joint play, not a
  verdict issued by one side. `[derived]` In the replicator equation each type's change is payoff minus the
  population average. `[read]` [Harper09]
- CUTS AGAINST: in a zero-sum game one side's gain *is* the other's loss by definition. `[read]` [Meyer99]
  In the stable set, one division "dominates" another. `[read]` [W-Coop]
- CANNOT EXPRESS: "one type". The theories need at least two distinguishable strategies to say anything.

**2. "tags are not a timely status. they are fundamental. the changing nature of them ... only has to do
with simulating them against the system itself"**
- SUPPORT for "changing only by simulation against the system": being an ESS, being optimal, being fit are
  all defined against the current population or the current opponent set. `[read]` [Harper09] [IqbalToor]
- CUTS AGAINST "fundamental" if that means belonging to the unit alone: "defect" is an ESS against
  one-parameter mutants and not against two-parameter ones. The unit did not change; the set of
  challengers did. `[read]` [IqbalToor] Erasing a bit is reversible or irreversible depending on whether
  the data were known, with the same physical operation. `[read]` [Bennett03]
- CANNOT EXPRESS: an attribute that is neither a number nor a yes/no stability property.

**3. "the simulation happens between expressions ... the evolutionary mechanism ... within units there is
also simulation ... traversing counterfactuals with the internal goal of fleshing out where an internal
truth may/may not be preserved"**
- SUPPORT for two levels: Shannon's chess machine simulates lines of play internally (look-ahead with an
  evaluation function) and is then tested in actual games. `[read]` [ShannonChess] Von Neumann separates
  the description from the machine it builds. `[read]` [W-UC]
- SUPPORT for counterfactuals as the test of what matters: semantic information is found by scrambling a
  correlation and seeing whether the system still persists. `[abstract]` [KW18]
- CUTS AGAINST "internal truth ... preserved" being what the between-unit level rewards: under the
  fitness-beats-truth assumptions, estimating the true state "confers no evolutionary benefit". `[read]`
  [FBT-pre] The counter-result: with many independent goals, veridical representation is favoured.
  `[abstract]` [Berke22]

**4. Expressions "die out or evolve".**
- SUPPORT for dying out: extinction and fixation are standard outcomes. `[read]` [W-Moran]
- CUTS AGAINST "evolve" coming for free: the replicator equation is "non-innovative". `[read]`
  [W-Replicator] New types need a separate source: mutation of a description. `[read]` [W-UC]
- A third outcome the sentence omits: stable coexistence. `[read]` (Nowak's cases in [FBT-pre]), [RL11]

**5. "expressions naturally evolve ... subjected to many natural probes and tests through essentially
ongoing warfare."**
- SUPPORT: von Neumann's theory began with pure conflict. `[read]` [W-Minimax] Shannon's machines probe an
  opponent for pattern. `[summary]` [Search-MRM]
- CUTS AGAINST "many" being free: selection has a cost per unit of information gained. Haldane: about one
  substitution per 300 generations. `[read]` [W-Haldane] Hledík et al.: rate ≤ population size × cost.
  `[abstract]` [HBT22] A contest with two outcomes selects from a set of two, so it yields at most one bit.
  `[derived]` from [Shannon48].
- CUTS AGAINST "warfare" as the whole picture: von Neumann and Morgenstern's general case includes
  coalitions; the best-known quantum result removes a dilemma by adding correlation. `[read]` [W-Coop] [EWL99]

**6. "a vessel of information and deterministic execution, and semantic weaving, not opinion"**
- Not a claim about the subject. One field fact touches "deterministic execution": a procedure that always
  does the same thing in the same position is a pure strategy and is exploitable. `[read]` [ShannonChess]

**7. "the game theory primitive is indeed a theory of everything, which is that simulations are on loop
everywhere all the time."**
- SUPPORT: "any physical interaction can be interpreted as a game". `[abstract]` [FG24] Game theory "is
  about numbers that entities are efficiently acting to maximize or minimize"; "conscious choice is not
  essential". `[read]` [EWL99] Utility theory claims only that u exists. `[read]` [W-VNM]
- CUTS AGAINST: the same Fields–Glazebrook abstract says the Nash equilibrium is incomplete and
  undecidable. `[abstract]` [FG24] A claim that everything can be *interpreted* as optimizing something is
  the kind its own author says "cannot be falsified". `[read]` [W-FEP] Game theory says nothing until a
  payoff function is supplied (see "Taken as given").
- CANNOT EXPRESS: "simulations on loop". Von Neumann's game is played once. The nearest formal object is
  repeated random pairing in a population. `[mapping]`

**8. "no 'rules' per se. we want things that elegantly allow for the natural formation of boundaries of
competency. tooling and context are good ways to do this."**
- CUTS AGAINST "no rules": "Games ... are defined by their rules." `[read]` [vEP02] Every model above fixes
  a strategy set, a payoff function and an update rule before anything happens.
- SUPPORT for specialization without a rule: in a varying environment the growth-optimal population splits
  itself across types in proportion to how often each environment occurs. `[read]` [RL11]
- PARTIAL: the free energy principle claims boundaries (Markov blankets) arise statistically; critics show
  the condition holds in a narrow parameter range and is defined inconsistently. `[read]` [Aguilera21] [Biehl20]
- CANNOT EXPRESS: "competency", "tooling", "context". Closest terms are strategy set and side information.
  `[mapping]`

**9. "boundaries that form naturally ... organelles ... milieus of competency."**
- CANNOT EXPRESS, mostly. Kelly, the replicator equation and the thermodynamics of information all take
  the unit's boundary as given. England's bound needs someone to say what one replicator is. `[read]`
  [England13] Kolchinsky–Wolpert take the system/environment split as an input. `[abstract]` [KW18]

**10. "a stable environment outside timespace ... the SIMULATIONS THEMSELVES be the tests for what rules
etc. the geometry is the invariant"**
- SUPPORT for "geometry is the invariant": the space of frequency vectors carries a fixed geometry, the
  Fisher information metric (called the Shahshahani metric in evolutionary game theory). "The gradient
  flow of the Fisher information metric is the replicator equation." Evolutionary stability is
  characterized in it by a divergence that only falls. `[read]` [Harper09] Frank: Fisher information is
  "the intrinsic metric of natural selection". `[abstract]` [Frank09] Payoffs vary from game to game; this
  geometry does not. `[derived]`
- SUPPORT for "simulations themselves be the tests": in evolutionary game theory fitness is the result of
  encounters; there is no outside test. `[derived]`
- SUPPORT for "outside timespace": the quantum free energy formulation is "spacetime-background free".
  `[abstract]` [FFGL22] Hoffman and Prakash aim to derive space-time from interacting agents. `[read]` [ObjCons14]
- CUTS AGAINST: when the tests are internal there is nothing fixed that they must improve. A moving
  fitness seascape gives endless positive fitness flux with no approach to anything. `[read]` [ML10]

**11. "We must maximally use evolutionary game theory"; "So quantum game theory"**
- SUPPORT: quantum strategies strictly enlarge what a player can do (Meyer, Theorem 1). `[read]` [Meyer99]
  Entanglement gives joint strategies no classical advice can. `[read]` [BL13]
- CUTS AGAINST: for the prisoner's dilemma form, the result depends on an arbitrary restriction of moves
  `[read]` [BH01] and is reproducible as a classical game with one more move `[read]` [vEP02]. Quantum ESS
  work uses classical population dynamics on a quantum-computed table. `[derived]` from [IqbalToor].
- The step "evolutionary game theory, so quantum game theory" is not made in any source I read; Iqbal and
  Toor describe their own extension as needing more evidence. `[read]` [IqbalToor]

**12. "donald hoffman has said repeatedly that game theory is the best we've got in quantum to show
predictability (or something like this)"**
- NOT FOUND in the Hoffman texts I read. What I found is listed under "Edges / Hoffman". His words on
  quantum theory there are about there being no observer-independent values and "no causal account" of
  single outcomes, which is a statement about the *absence* of predictability of single events. `[read]` [ITP15]
- Closest support from his co-author: Fields and Glazebrook's game reading of all physical interaction.
  `[abstract]` [FG24]
- Closest support in physics: decision theory used to obtain quantum probabilities (Deutsch); probability
  as an agent's betting commitments (QBism). `[abstract]` [Deutsch99] [Fuchs10]

**13. "rabbit fox thomas calculus as a way to sort of position things in expressionspace. it should be
game theoretical, evolutionary, with the deterministic substrate following from A"**
- SUPPORT: the replicator equation on n types "is equivalent to the Generalized Lotka–Volterra equation in
  n−1 dimensions" by a change of variables, so the rabbit–fox model and the game-theoretic one are the same
  mathematics. `[read]` [W-Replicator] Both are deterministic. The rabbit–fox system has a conserved
  quantity that labels each orbit. `[read]` [W-LV]
- CUTS AGAINST the deterministic picture being the whole of it: with discrete individuals, chance ends
  cycles that the equations continue forever. `[read]` [W-LV]
- CANNOT EXPRESS: "following from A". The field has no term for his fixed reference.

**14. "the exterior field is where simulations happen. the interior feeds into those dynamics, and then
also is sorted inherently based on outcomes of simulations."**
- SUPPORT: description (inside) and machine (outside) in von Neumann. `[read]` [W-UC] Betting rule (inside)
  and realized capital (outside) in Kelly. `[read]` [Kelly56] Internal and external states in the free
  energy principle. `[read]` [W-FEP] Population-level information bounds what can be specified at the level
  of genotype and phenotype. `[abstract]` [HBT22]
- CUTS AGAINST "sorted inherently" being exact: the sorting is exact only in the infinite-population,
  long-run limit; in finite populations part of the sorting is chance. `[read]` [W-Moran]

**15. "what is evolutionarily adaptive? ... it is both deterministic and thermodynamic. it is
information-theoretical, the way a bit is causally related to thermodynamics."** Clause by clause.

- *"what is evolutionarily adaptive?"* The field's formal answers: higher long-run growth rate `[read]`
  [RL11]; positive fitness flux `[read]` [ML10]; in Hoffman's games, whatever the supplied fitness function
  says `[read]` [FBT-pre]. In each case what counts as adaptive is put in, or defined as the growth rate
  itself. None of these theories derives it from something else, with two partial exceptions: England's
  heat bound on replication `[read]` [England13] and Kolchinsky–Wolpert's persistence test `[abstract]` [KW18].
- *"deterministic"*. SUPPORT: the replicator equation and Lotka–Volterra are deterministic. `[read]`
  [W-Replicator] [W-LV] Long-run growth rates are fixed with probability 1. `[read]` [RL11] CUTS AGAINST:
  drift is not deterministic and decides outcomes in finite populations. `[read]` [W-Moran] Von Neumann's
  own result is that pure-conflict games in general have *no* deterministic solution. `[read]` [Meyer99]
- *"and thermodynamic"*. SUPPORT: replication has a minimum heat cost tied to growth rate. `[read]`
  [England13] Fitness obeys relations of the same form as the fluctuation theorems. `[read]` [ML10] [KS15]
  CUTS AGAINST "both deterministic and thermodynamic" taken together at the level of single events:
  thermodynamic statements are statistical; single cycles violate the Landauer bound. `[read]` [Jun14] The
  two words agree only for averages and long runs. `[derived]` Also: the fitness relations are
  thermodynamic in form, not in physical units. `[derived]`
- *"it is information-theoretical"*. SUPPORT, strong: growth rate equals information rate (Kelly); value
  of a cue bounded by mutual information; change in mean log fitness is an information divergence;
  information accumulates at a rate bounded by the cost of selection. `[read]` [Kelly56] [RL11] [Frank12],
  `[abstract]` [HBT22] CUTS AGAINST a single meaning: these are four different information quantities, and
  the mutual-information bound fails when sensing is individual. `[read]` [RL11]
- *"the way a bit is causally related to thermodynamics"*. What this can exactly mean, from the sources:
  (i) Erasing or overwriting a physical bit in contact with a heat bath produces at least k ln 2 of entropy
  elsewhere. `[read]` [Bennett03] [Berut15]
  (ii) Holding one bit of correlation with a system lets one draw at most kT ln 2 of work from it.
  `[read]` [Parrondo23] [Koski14]
  (iii) Both are inequalities. They are reached only in the slow limit. `[read]` [W-Landauer]
  (iv) Both follow from the second law plus reversible microscopic dynamics; whether they add anything to
  the second law is disputed. `[read]` [Bennett03] [SEP-IE]
  (v) The relation attaches to the *physical carrier* of the bit and to what is known about it, not to the
  logical bit as such. `[read]` [W-Landauer] [Bennett03]
  So "causally related" is supported in this sense: a logical operation on a physical memory forces a
  minimum physical effect. It is not supported in the sense of a fixed exchange rate (the cost is a floor,
  can exceed it without limit, and can be paid in something other than energy). `[derived]`
- *The whole sentence as a parallel.* `[mapping]`: Szilard ↔ Kelly (a bit of knowledge buys at most a fixed
  amount of work / of growth) and Landauer ↔ Haldane–Kimura–Hledík (storing a bit by selection costs at
  least a fixed amount of heat / of selective loss). The first pair is a published analogy with a
  variable-for-variable dictionary. `[read]` [VPM16] The second pair is my mapping; I found no source that
  states it as a theorem. The parallel is exact in form for the first pair and loose for the second.
- CANNOT EXPRESS: one quantity that is at once growth rate, bits and joules. The table in "The parts"
  shows where the conversions stop.

**16. "these are just instances of [expression] v [expression] simulations. there is no conflict. there is
no 'resolution'. there is only evolutionary game theoretical simulations."**
- SUPPORT for "no judge": outcomes are changes in numbers. `[derived]`
- CUTS AGAINST "no conflict": the founding case of the field is defined by opposed payoffs. `[read]` [W-Minimax]
- CUTS AGAINST "no resolution": "solution" is von Neumann's own word, and evolutionary dynamics have
  resting points (ESS, fixation) that play that role. In a finite population without mutation one type
  always ends up alone. `[read]` [W-Coop] [Harper09] [W-Moran]
- SUPPORT for "no resolution" in specific cases: games with no pure equilibrium, and moving seascapes,
  never settle. `[read]` [Meyer99] [BH01] [ML10]

**17. "there is no superseding there is no ruling. there are only expressions and attributive tags. rules
do not exist."**
- SUPPORT for "no ruling": none of the theories contains an arbiter of outcomes. Note the exception in
  quantum games: a referee prepares the state and measures. `[read]` [EWL99] [vEP02]
- CUTS AGAINST "no superseding": domination of one option by another is a primitive of the stable set, and
  the replicator dynamic removes dominated types. `[read]` [W-Coop], `[memory]`
- CUTS AGAINST "rules do not exist": see statement 8. The field's objects are rule-defined.

---

## Taken as given

What each theory needs supplied before it says anything. Facts about the theories.

**Von Neumann games.** The set of players. Each player's strategy set. A payoff number for every
combination of strategies. For the minimax theorem: two players, finite strategies, zero sum. For utility:
preferences that already obey the four axioms. `[read]` [W-Minimax] [W-VNM]

**Von Neumann automaton.** The cellular grid, its 29 states and update rule. A working constructor,
copier and description to start with. `[read]` [W-UC]

**Shannon.** The set of possible messages and their probabilities. For chess: the rules, and a
hand-written evaluation function. `[read]` [Shannon48] [ShannonChess]

**Kelly.** The chance event and its probabilities. The channel. The odds. Reinvestment. Divisible bets.
`[read]` [Kelly56]

**Fitness value of information.** The list of environment states and their statistics. The list of
phenotypes. The multiplication rate of each phenotype in each state. What cue is available and to whom.
That lineages are large and long-lived. `[read]` [RL11] [BL05]

**Replicator equation and selection-as-inference.** The complete list of types, present from the start.
The fitness (payoff) function. An infinite, well-mixed population. No mutation. For the match with Bayes'
rule: frequency-independent fitness. `[read]` [W-Replicator] [Shalizi09]

**ESS.** Random pairing in a large population; a symmetric game; a defined set of possible mutants.
`[read]` [IqbalToor]

**Finite-population models.** Population size. The sampling rule for birth and death. `[read]` [W-Moran]

**Kimura; Hledík et al.** A neutral or chance reference against which improbability is measured.
`[abstract]` [Kimura61] [HBT22]

**Landauer, Szilard, Sagawa–Ueda.** A heat bath at a fixed temperature. A memory with distinguishable
physical states. Reversible microscopic dynamics. A way of saying which degrees of freedom carry
information. The second law (per Earman–Norton). `[read]` [Bennett03] [Parrondo23] [SEP-IE]

**England.** A heat bath. Microscopic reversibility. A coarse-graining that says how many replicators a
microstate contains. `[read]` [England13]

**Fitness flux.** A fitness function on genotypes (possibly time-dependent). A mutation–drift process with
an equilibrium in the absence of selection. `[read]` [ML10]

**Free energy principle.** A partition of states into internal, external and blanket. A steady-state
density. Further restrictions on flows. `[read]` [W-FEP] [Aguilera21] [Biehl20]

**Semantic information.** The system/environment split. A viability measure. A set of interventions.
`[abstract]` [KW18]

**Hoffman FBT.** A world with definite states. A prior on it. A sensory map. A fitness function on world
states. Two named strategies. `[read]` [FBT-pre]

**Quantum games.** A classical payoff table to start from. An initial state. An allowed set of
operations. A final measurement. Someone to prepare and measure. `[read]` [EWL99] [BH01] [vEP02]

**Common to all** `[derived]`: (1) what counts as one unit; (2) what counts as one encounter; (3) a number
that scores the encounter; (4) a rule that turns scores into the next state. No theory read here produces
any of the four from inside itself.

---

## Not read

**Wanted and not read.**
- Von Neumann 1928 and von Neumann–Morgenstern 1944 themselves. Used encyclopedia entries and the
  statements of the theorems in Meyer and Shannon.
- Von Neumann, *Theory of Self-Reproducing Automata* (1966). Used the encyclopedia entry.
- Shannon's 1953 mind-reading machine memo. Search summary only.
- Szilard 1929 and Landauer 1961 themselves. Used Bennett 2003 and Parrondo 2023.
- Haldane 1957 itself. Encyclopedia entry only.
- Kimura 1961 beyond the abstract. Hledík–Barton–Tkačik 2022 beyond the abstract.
- Donaldson-Matthews, Bergstrom and Lachmann (2010), "The fitness value of information" (Oikos). Read the
  2005 Bergstrom–Lachmann preprint of the same name instead.
- Kussell and Leibler 2005. Not read.
- Frank's Price-equation papers other than the 2012 one; Frank 2009 abstract only.
- Adami: abstract only. Baez–Pollard: abstract only. Still et al.: abstract only. Kolchinsky–Wolpert:
  abstract only. Deutsch 1999 and Fuchs 2010: abstracts only.
- England's 2015 "Dissipative adaptation in driven self-assembly" (Nature Nanotechnology). Not read. Read
  the 2013 and the Perunov–Marsland–England papers. The 2013 text I read was the first arXiv version.
- Friston's own papers. Used the encyclopedia entry and two critiques. Bruineberg et al. not read.
- Published version of the fitness-beats-truth paper (paywalled). Read the authors' 2017 preprint through a
  home-made PDF text extractor; formulas came out garbled. Read the published abstract.
- Mark, Marion and Hoffman 2010. Read its description in Hoffman, Singh and Prakash 2015.
- Critiques of Hoffman by Cohen, Martínez, Bagwell. Not read. Berke et al.: abstract only.
- Fields and Glazebrook 2024 full text (publisher refused the request). Abstract only.
- Hoffman's books and most of his interviews. Read parts of one podcast transcript and one magazine
  interview. **The founder's recollection of Hoffman on game theory and quantum predictability is neither
  confirmed nor refuted by what I read.**
- Fields, Hoffman, Prakash, Prentner, "Eigenforms, interfaces and holographic encoding"; Hoffman, Prakash,
  Prentner, "Fusions of consciousness". Not read.

**Claims made from memory (all marked in the text).**
- England's bound in the form β⟨Δq⟩ + ΔS_int ≥ ln(g/δ).
- Kimura's rate formula as load divided by ln 2.
- The (|X|−3)/(|X|−1) form of the fitness-beats-truth bound.
- That later work proved Kelly's strategy optimal against time-varying ones.
- Rock–paper–scissors cycles; elimination of strictly dominated strategies under the replicator dynamic;
  mean fitness need not rise under frequency dependence.
- The Red Queen; Sella and Hirsh's temperature analogy.
- The "dark room" objection and the Bruineberg et al. paper.
- That expected-payoff maximization weakly beats acting on a point estimate, as a general decision-theory fact.
- The self-undermining and "MAP is a strawman" critiques of Hoffman, and their authors.

---

## Sources

- [Kelly56] J. L. Kelly, "A New Interpretation of Information Rate", 1956. https://www.princeton.edu/~wbialek/rome/refs/kelly_56.pdf
- [Shannon48] C. E. Shannon, "A Mathematical Theory of Communication", 1948. https://people.math.harvard.edu/~ctm/home/text/others/shannon/entropy/entropy.pdf
- [ShannonChess] C. E. Shannon, "Programming a Computer for Playing Chess", 1950. https://www.pi.infn.it/~carosi/chess/shannon.txt
- [Search-MRM] web search summaries on Shannon's "A Mind-Reading (?) Machine" (1953), including https://literateprograms.org/mind_reading_machine__awk_.html and https://arxiv.org/abs/1909.12701 (pages not read)
- [Meyer99] D. Meyer, "Quantum strategies". https://arxiv.org/abs/quant-ph/9804010
- [EWL99] Eisert, Wilkens, Lewenstein, "Quantum games and quantum strategies". https://arxiv.org/abs/quant-ph/9806088
- [BH01] Benjamin, Hayden, Comment on the above. https://arxiv.org/abs/quant-ph/0003036
- [vEP02] van Enk, Pike, "Classical rules in quantum games". https://arxiv.org/abs/quant-ph/0203133
- [IqbalToor] Iqbal, Toor, "Evolutionarily stable strategies in quantum games". https://arxiv.org/abs/quant-ph/0007100
- [BL13] Brunner, Linden, "Bell nonlocality and Bayesian game theory". https://arxiv.org/abs/1210.1173
- [Khan18] Khan, Solmeyer, Balu, Humble, "Quantum games: a review". https://arxiv.org/abs/1803.07919
- [BL05] Bergstrom, Lachmann, "The fitness value of information". https://arxiv.org/abs/q-bio/0510007
- [RL11] Rivoire, Leibler, "The value of information for populations in varying environments". https://arxiv.org/abs/1010.5092
- [Shalizi09] C. Shalizi, "Dynamics of Bayesian updating with dependent data and misspecified models". https://arxiv.org/abs/0901.1342
- [Harper09] M. Harper, "The replicator equation as an inference dynamic". https://arxiv.org/abs/0911.1763
- [Frank12] S. Frank, "Natural selection. V." https://arxiv.org/abs/1211.4037
- [Frank09] S. Frank, "Natural selection maximizes Fisher information". https://arxiv.org/abs/0901.3742
- [Kimura61] M. Kimura 1961, abstract via https://api.openalex.org/works?search=Natural%20selection%20as%20the%20process%20of%20accumulating%20genetic%20information%20in%20adaptive%20evolution ; doi 10.1017/s0016672300000616
- [HBT22] Hledík, Barton, Tkačik, PNAS 2022, abstract via Europe PMC, PMC9457054.
- [Adami12] C. Adami. https://arxiv.org/abs/1112.3867
- [BaezPollard] Baez, Pollard, "Relative entropy in biological systems". https://arxiv.org/abs/1512.02742
- [Bennett03] C. Bennett, "Notes on Landauer's principle, reversible computation and Maxwell's demon". https://arxiv.org/abs/physics/0210005
- [Parrondo23] J. Parrondo, "Thermodynamics of information". https://arxiv.org/abs/2306.12447
- [Berut15] Bérut, Petrosyan, Ciliberto. https://arxiv.org/abs/1503.06537
- [Jun14] Jun, Gavrilov, Bechhoefer. https://arxiv.org/abs/1408.5089
- [Koski14] Koski, Maisi, Pekola, Averin. https://arxiv.org/abs/1402.5907
- [Toyabe10] Toyabe, Sagawa, Ueda, Muneyuki, Sano (supplement). https://arxiv.org/abs/1009.5287
- [VPM16] Vinkler, Permuter, Merhav, "Analogy between gambling and measurement-based work extraction". https://arxiv.org/abs/1404.6788
- [HH15] Hirono, Hidaka, "Jarzynski-type equalities in gambling". https://arxiv.org/abs/1505.06216
- [KS15] Kobayashi, Sughiyama, "Fluctuation relations of fitness and information in population dynamics". https://arxiv.org/abs/1505.02201
- [Still12] Still, Sivak, Bell, Crooks, "The thermodynamics of prediction". https://arxiv.org/abs/1203.3271
- [KW18] Kolchinsky, Wolpert, "Semantic information, autonomous agency and non-equilibrium statistical physics". https://arxiv.org/abs/1806.08053
- [England13] J. England, "Statistical physics of self-replication". https://arxiv.org/abs/1209.1179
- [PME15] Perunov, Marsland, England, "Statistical physics of adaptation". https://arxiv.org/abs/1412.1875
- [BaiesiMaes18] Baiesi, Maes, "Life efficiency does not always increase with the dissipation rate". https://arxiv.org/abs/1707.09614
- [ML10] Mustonen, Lässig, "Fitness flux and ubiquity of adaptive evolution". https://pmc.ncbi.nlm.nih.gov/articles/PMC2840135/
- [Biehl20] Biehl, Pollock, Kanai. https://arxiv.org/abs/2001.06408
- [Aguilera21] Aguilera, Millidge, Tschantz, Buckley. https://arxiv.org/abs/2105.11203
- [FFGL22] Fields, Friston, Glazebrook, Levin. https://arxiv.org/abs/2112.15242
- [FBT-pre] Prakash, Stephens, Hoffman, Singh, Fields, preprint 2017. https://sites.socsci.uci.edu/~ddhoff/FBT-7-30-17
- [FBT-pub] same, Acta Biotheoretica 2021 (abstract). https://link.springer.com/article/10.1007/s10441-020-09400-0
- [ITP15] Hoffman, Singh, Prakash, "The interface theory of perception". https://link.springer.com/article/10.3758/s13423-015-0890-8
- [ObjCons14] Hoffman, Prakash, "Objects of consciousness". https://www.frontiersin.org/articles/10.3389/fpsyg.2014.00577/full
- [Quanta16] Interview with Hoffman. https://www.quantamagazine.org/the-evolutionary-argument-against-reality-20160421/
- [Hoffman-pod] Podcast transcript. https://www.buzzsprout.com/1535644/10357468/transcript
- [FG24] Fields, Glazebrook, Games 15(5):30, 2024 (abstract via Crossref). https://doi.org/10.3390/g15050030
- [Berke22] Berke, Walter-Terrill, Jara-Ettinger, Scholl, Cognitive Science 2022 (abstract via Europe PMC).
- [Deutsch99] https://arxiv.org/abs/quant-ph/9906015 ; [Fuchs10] https://arxiv.org/abs/1003.5209
- [SEP-IE] "Information Processing and Thermodynamic Entropy". https://plato.stanford.edu/entries/information-entropy/
- Wikipedia extracts, via `https://en.wikipedia.org/w/api.php?action=query&prop=extracts&explaintext=1&redirects=1&format=json&titles=<Title>`:
  [W-Minimax] Minimax theorem; [W-VNM] Von Neumann–Morgenstern utility theorem; [W-Coop] Cooperative game
  theory; [W-UC] Von Neumann universal constructor; [W-Shannon] Claude Shannon; [W-BetHedge] Bet hedging
  (biology); [W-Replicator] Replicator equation; [W-LV] Lotka–Volterra equations; [W-Moran] Moran process;
  [W-Drift] Genetic drift; [W-Quasi] Quasispecies model; [W-Haldane] Haldane's dilemma; [W-Landauer]
  Landauer's principle; [W-FEP] Free energy principle; [W-PseudoTel] Quantum pseudo-telepathy.
