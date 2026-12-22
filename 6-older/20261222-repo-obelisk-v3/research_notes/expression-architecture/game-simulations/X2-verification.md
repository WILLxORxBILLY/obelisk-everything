# X2. Independent source check of twenty-eight claims in G1 to G5

Checked 2026-11-27. Each claim was re-read in the source itself. The notes G1 to G5 were opened
only to find which source and passage they cite. Nothing below is filled in from memory. Where a
source could not be reached, the substitute that was read is named.

## Verdict table

| # | Claim (short) | Verdict |
|---|---|---|
| 1 | Replicator on n types is equivalent to Lotka-Volterra on n−1 species | CONFIRMED |
| 2 | Folk theorem wording; use of "supersede" | CONFIRMED WITH A CORRECTION |
| 3 | No adjustment dynamic reaches Nash equilibrium in every game | CONFIRMED (two separate results, each with its own condition) |
| 4 | Moran fixation probability; "about 91%" lost at r = 1.1 | CONFIRMED |
| 5 | Order of birth and death flips amplifier and suppressor | CONFIRMED (in Hindersin and Traulsen 2015; Lieberman et al. 2005 not opened) |
| 6 | Boltzmann-like form needs detailed balance, which fails under frequency dependence | CONFIRMED |
| 7 | Kelly: maximum growth rate equals transmission rate; conditions | CONFIRMED |
| 8 | Rivoire and Leibler: mutual-information bound can be violated with individual sensing | CONFIRMED |
| 9 | Replicator update equals Bayes' rule when fitness is frequency-independent; "analogy" | CONFIRMED |
| 10 | Landauer bound kT ln 2, reached only in the slow limit | CONFIRMED (in Bérut et al. 2015; the 2012 Nature paper not opened) |
| 11 | Fitness-beats-truth: the two strategies; fitness supplied to the model | CONFIRMED (2017 preprint) |
| 12 | Quantum prisoner's dilemma: restricted strategy set; classical reproduction; quote | CONFIRMED |
| 13 | Pairwise table = transitive part + cyclic part; what a rating captures | CONFIRMED |
| 14 | Spinning top: most non-transitivity at middling strength | CONFIRMED |
| 15 | AlphaStar: why the two exploiter roles were added | CONFIRMED |
| 16 | Darwin Gödel Machine: (a) removed markers; (b) no-archive ablation | CONFIRMED |
| 17 | Digital Red Queen: history of opponents cut cycling by 77% | CONFIRMED |
| 18 | Watson and Pollack: subjective and objective fitness can oppose | CONFIRMED |
| 19 | Go adversary beats superhuman program, loses to amateurs | CONFIRMED |
| 20 | Riolo et al.: model and cycles; Traulsen and Nowak: b/c > 1 + 2u/v | CONFIRMED |
| 21 | Penn and Számadó: cost "neither sufficient nor necessary" | CONFIRMED |
| 22 | Hilbe et al.: most leading-eight norms stop being stable | CONFIRMED |
| 23 | Sparrow bib meta-analysis: pooled effect overlaps zero; publication bias | CONFIRMED |
| 24 | Republic 534b-c and 539b-c: translation wording | CONFIRMED WITH A CORRECTION |
| 25 | Shreesha and Levin: gains go to competency, genome improves less | CONFIRMED |
| 26 | Wolfram 2024: the model; irreducibility and selection | CONFIRMED |
| 27 | SEP on Hayek: spontaneous order and a framework of rules | CONFIRMED WITH A CORRECTION |
| 28 | Authors of "There's plenty of room right here" | CONFIRMED |

**Count.** CONFIRMED: 25. CONFIRMED WITH A CORRECTION: 3 (claims 2, 24, 27). NOT FOUND IN THE
SOURCE: 0. CONTRADICTED: 0. COULD NOT REACH: 0.

Four of the 25 were confirmed in a source other than the one first named, because the first was
behind a paywall or a bot check: claims 5, 10, 11 and 15. Claim 3 is two results with two
different conditions. These are marked in the entries.

## Access notes

- `ams.org` returned a "Verifying your connection" page to `curl`. Hofbauer and Sigmund was read
  from Hofbauer's own page, `https://homepage.univie.ac.at/josef.hofbauer/03bams.pdf` (the journal
  PDF, pages 479 to 519).
- `elifesciences.org` returned a JavaScript challenge. The eLife paper was read as full-text XML
  from Europe PMC.
- Riolo et al. (Nature) was read from Axelrod's University of Michigan copy. Hilbe et al. (PNAS)
  was read from its PubMed Central page. AlphaStar was read from DeepMind's unformatted copy.
- `pdftotext` is not installed. PDFs were converted with `pdfminer` from the repository's
  existing `openbb` pixi environment (no new install). HTML was stripped with a short script.
- All files are in the session scratch directory, not in the repository.

---

## The claims

### 1. Replicator equation on n strategies is equivalent to Lotka-Volterra on n−1 species

- **Source opened.** Hofbauer and Sigmund, "Evolutionary game dynamics", Bull. AMS 40 (2003)
  479-519. https://homepage.univie.ac.at/josef.hofbauer/03bams.pdf
- **Passage.** Section 2.4, Theorem 3 (credited to Hofbauer 1981). The map y_i = x_i / x_n, from
  the part of the simplex with x_n > 0 onto the positive orthant of dimension n−1, is "smooth and
  invertible" and carries the orbits of the replicator equation onto the orbits of the
  Lotka-Volterra equation dy_i/dt = y_i (r_i + Σ_j c_ij y_j), i = 1..n−1, with r_i = a_in − a_nn
  and c_ij = a_ij − a_nj. The paper adds the converse direction for equal growth rates.
- **Note.** The statement is about orbits (paths), so it is equivalence up to a change of time
  scale. G1 says "carries the paths", which matches.
- **Verdict.** CONFIRMED.

### 2. The folk theorem in the paper's wording; the word "supersede"

- **Source opened.** Same paper, sections 2.3, 2.6 and 4.4.
- **Passage, folk theorem (section 2.3).** Four parts: (a) a Nash equilibrium is a rest point;
  (b) a *strict* Nash equilibrium is asymptotically stable; (c) a rest point that is the limit of
  an interior orbit is a Nash equilibrium; (d) a stable rest point is a Nash equilibrium. The
  paper says this "is sometimes referred to as the folk theorem" and that none of the converses
  holds.
- **Passage, ESS (section 2.6).** After Theorem 7: an ESS "is an asymptotically stable rest
  point", and an interior ESS is globally stable. This is a consequence of Theorem 7 and is not
  one of the four parts of the folk theorem.
- **Passage, "supersede".** The word occurs twice, both in section 4.4 (diffusion models). In
  each case one *equilibrium* supersedes another along a travelling wave: the strict equilibrium
  with the higher payoff "supersedes the other equilibrium", and in the bimatrix case "e1
  supersedes e2". The word is not used of one type replacing another.
- **Correction.** (i) The stability clause of the folk theorem is about strict Nash equilibria.
  "An ESS is asymptotically stable" is true in the paper but sits in Theorem 7, outside the folk
  theorem. (ii) "Supersede" is used of equilibria in space, not of types. G1 already states both
  points this way (lines 189-198 and 1215-1216); the short form in the claim list does not.
- **Verdict.** CONFIRMED WITH A CORRECTION.

### 3. No adjustment dynamic converges to Nash equilibrium for every game

- **Sources opened.** (a) Hofbauer and Sigmund 2003, introduction and section 3.6, same URL.
  (b) Hart and Mas-Colell, "Uncoupled dynamics do not lead to Nash equilibrium", Amer. Econ. Rev.
  2003, abstract only, through
  https://api.openalex.org/works?search=Uncoupled%20Dynamics%20Do%20Not%20Lead%20to%20Nash%20Equilibrium
- **Passage (a).** Section 3.6 defines a "myopic adjustment dynamics" (the population always moves
  toward a better reply). It asks whether some adjustment dynamics converges for every game from
  every start, and answers "The answer is no": there are one-parameter families of games, each
  with a unique interior equilibrium, such that every myopic adjustment dynamics *depending
  continuously on the game* fails to approach it from an open set of starts, for an open set of
  parameters (credited to Hofbauer and Swinkels 1996). The introduction puts it as every
  reasonable adaptation process failing "for some games".
- **Passage (b).** The abstract defines a dynamic as uncoupled if each player's rule does not
  depend on the other players' payoffs, and states that no uncoupled dynamics is guaranteed to
  converge to Nash equilibrium, even when it is unique.
- **Note on scope.** The word "uncoupled" does not occur in Hofbauer and Sigmund. Their result is
  for myopic adjustment dynamics continuous in the game. The uncoupled result is Hart and
  Mas-Colell's, read here by abstract only. Neither says "no dynamic whatsoever". G1 states the
  Hofbauer-Sigmund form with its conditions.
- **Verdict.** CONFIRMED, as two separate results, each with its own condition.

### 4. Moran fixation probability and the "about 91%" figure

- **Source opened.** Wikipedia, "Moran process".
  https://en.wikipedia.org/w/api.php?action=query&prop=extracts&explaintext=1&redirects=1&format=json&titles=Moran_process
- **Passage.** With constant relative fitness r the ratio γ_i = 1/r is constant, and the fixation
  probability of a single mutant is ρ = (1 − r^−1)/(1 − r^−N). This is the formula in the claim.
- **Computation (mine).** For r = 1.1: N = 10 gives ρ = 0.1480; N = 50 gives 0.0917; N = 100 gives
  0.09092; N = 1000 gives 0.090909. The limit is 1 − 1/r = 0.0909, so the mutant is lost with
  probability 1/r = 0.9091. "About 91%" is right for N of roughly 50 and above. At N = 10 the loss
  is 85%.
- **Verdict.** CONFIRMED.

### 5. The order of birth and death decides whether a graph amplifies or suppresses selection

- **Source opened.** Hindersin and Traulsen, "Most undirected random graphs are amplifiers of
  selection for Birth-death dynamics, but suppressors of selection for death-Birth dynamics"
  (2015). https://arxiv.org/abs/1504.03832 . This is the source G1 cites (HT15). Lieberman, Hauert
  and Nowak (2005) was not opened.
- **Passage.** Abstract: almost any undirected random graph is an amplifier under Birth-death
  updating; under death-Birth updating the same graphs are almost all suppressors; the effect of
  structure depends on "seemingly minor details" of the process. Introduction: the star, an
  amplifier under Birth-death, "becomes a suppressor of selection" under death-Birth.
- **Verdict.** CONFIRMED.

### 6. The Boltzmann-like stationary form needs detailed balance, which fails under frequency dependence

- **Source opened.** de Vladar and Barton, "The contribution of statistical physics to
  evolutionary biology" (2011). https://arxiv.org/abs/1104.2854
- **Passage.** Under "Adaptive landscapes and detailed balance": Wright's formula for the
  stationary distribution "requires detailed balance"; detailed balance is "generally violated"
  with more than two alleles at a locus, when recombination or migration is comparable with
  selection, or under frequency-dependent selection; without it the dynamics cannot be represented
  by an adaptive landscape.
- **Note.** The paper's word is "generally violated". The word "potential" does not occur in the
  paper; the condition is stated as detailed balance.
- **Verdict.** CONFIRMED.

### 7. Kelly (1956): maximum growth rate equals the rate of transmission

- **Source opened.** J. L. Kelly, "A New Interpretation of Information Rate" (1956).
  https://www.princeton.edu/~wbialek/rome/refs/kelly_56.pdf
- **Passage.** Abstract: when bets are available at odds consistent with the probabilities
  ("fair" odds), the maximum exponential growth rate of the gambler's capital "is equal to the
  rate of transmission" over the channel; the result is then generalized to arbitrary odds.
- **Conditions stated.** Fair odds for the equality. With unfair odds and no track take, the
  growth rate exceeds the no-channel rate by the transmission rate. The gambler bets the same
  proportions each time a given symbol is received. Closing section: the "essential requirements"
  are that profits can be reinvested and that the amount bet in each category can be varied. The
  growth rate is a limit holding with probability one. Kelly notes that theorems comparing his
  rule with time-varying rules "remain to be proved".
- **Verdict.** CONFIRMED.

### 8. Rivoire and Leibler (2011): the mutual-information bound can be violated

- **Source opened.** Rivoire and Leibler, "The value of information for populations in varying
  environments". https://arxiv.org/abs/1010.5092
- **Passage.** Abstract: when information about the environment is common to all members, the
  model is equivalent to models of financial investment and mutual information bounds the value
  of information; the bound "can be violated" once stochasticity at the individual level is
  included. Introduction: noise within each individual's sensor can give non-identical
  perceptions, and then the value of information can exceed the mutual information; the
  population may acquire "in a distributed form" more accurate information than any member. In
  the body: I(X;Y) ≤ the population's value of information.
- **Verdict.** CONFIRMED.

### 9. Replicator update and Bayes' rule; "analogy"

- **Sources opened.** Shalizi, "Dynamics of Bayesian updating with dependent data and misspecified
  models" (2009), https://arxiv.org/abs/0901.1342 . Harper, "The replicator equation as an
  inference dynamic" (2009), https://arxiv.org/abs/0911.1763
- **Passage, Shalizi.** Introduction: the results were first found through an "apparently-novel
  analogy" between Bayesian updating and the replicator equation. Appendix A: Bayesian updating
  "has the same form" as the discrete replicator map once posterior is read as population and
  likelihood as fitness; it is an especially simple case because the fitness function is
  frequency-independent, though random.
- **Passage, Harper.** Abstract: a "formal similarity" between the discrete replicator equation
  and Bayesian inference. Section 2 gives a dictionary and calls it "the formal analogy".
- **Note.** The frequency-independence condition is stated by Shalizi. Harper writes fitness as
  f_i(x), depending on the population, and does not state that condition; his claim is the formal
  match of the two update rules.
- **Verdict.** CONFIRMED. Both authors call it an analogy.

### 10. Landauer's bound and its experimental confirmation

- **Sources opened.** Bérut, Petrosyan and Ciliberto, "Information and thermodynamics:
  experimental verification of Landauer's erasure principle" (2015),
  https://arxiv.org/abs/1503.06537 . Wikipedia, "Landauer's principle",
  https://en.wikipedia.org/w/api.php?action=query&prop=extracts&explaintext=1&redirects=1&format=json&titles=Landauer%27s_principle
  . The 2012 Nature paper by Bérut et al. is paywalled and was not opened; the 2015 paper is the
  same group's full account of the same experiment.
- **Passage, Bérut 2015.** Section 1: a logically irreversible operation is accompanied by
  dissipation of "at least k_B T ln 2 of heat per lost bit". Abstract: a one-bit memory made of a
  colloidal particle in a double well; in the limit of long erasure cycles the mean dissipated
  heat "saturates at the Landauer bound".
- **Passage, Wikipedia.** E ≥ k_B T ln 2; about 2.9 × 10⁻²¹ J at room temperature; a 2012 Nature
  article reported the first measurement of the heat released on erasing one bit; the bound
  applies only to arbitrarily slow erasure and is reached only in the quasistatic limit.
- **Verdict.** CONFIRMED.

### 11. "Fitness beats truth": the two strategies and where fitness comes from

- **Source opened.** Prakash, Stephens, Hoffman, Singh and Fields, preprint of 2017.
  https://sites.socsci.uci.edu/~ddhoff/FBT-7-30-17 . The published version (Acta Biotheoretica
  2021) was not opened.
- **Passage.** Section 4. "Truth": for each sensory state the organism takes the single most
  probable world state (the Bayesian MAP estimate), reads off the fitness of that estimated state,
  and chooses the sensory state whose estimate has the highest fitness. "Fitness-only": no
  estimate of the world state; for each sensory state it weights fitness values by the posterior
  over world states and picks the highest expected fitness.
- **Fitness is supplied.** A "global fitness function" f(w, o, s, a) is defined on world state,
  organism, state and action class; with the last three fixed it is a non-negative function on
  the world W. The paper takes "as fixed and known to the organism" the fitness function, the
  prior and the perceptual map. The main claim is that Fitness-only is never dominated by Truth.
- **Verdict.** CONFIRMED.

### 12. Benjamin and Hayden; van Enk and Pike

- **Sources opened.** Benjamin and Hayden, Comment on "Quantum Games and Quantum Strategies",
  https://arxiv.org/abs/quant-ph/0003036 . van Enk and Pike, "Classical rules in quantum games",
  https://arxiv.org/abs/quant-ph/0203133
- **Passage, Benjamin and Hayden.** The Eisert result rests on restricting moves to a
  two-parameter set of unitaries. With all local unitaries the properties are "wholly different":
  the move Q is not an equilibrium and there is no equilibrium among deterministic quantum
  strategies, since every move has an ideal counter-move. The restricted set is not closed under
  composition, so it is unlikely to reflect a reasonable physical constraint.
- **Passage, van Enk and Pike.** They ask how far the quantum solution solves the original
  classical game and how far it can be obtained in a classical model, and argue that for the
  Eisert-type scheme the solutions neither are truly quantum nor solve the classical game.
- **The quoted sentence, checked.** The text reads: "Games, however, are defined by their rules,
  and if you change the rules, you change the game." G2's quotation, with an ellipsis for
  "however", is accurate.
- **Verdict.** CONFIRMED.

### 13. Transitive part plus cyclic part; what a rating captures

- **Sources opened.** Balduzzi, Tuyls, Perolat, Graepel, "Re-evaluating evaluation" (2018),
  https://arxiv.org/abs/1806.02643 . Balduzzi et al., "Open-ended learning in symmetric zero-sum
  games" (2019), https://arxiv.org/abs/1901.08106
- **Passage, 2018.** Section 2, Hodge decomposition: any antisymmetric matrix A splits as
  transitive component plus cyclic component, A = grad(r) + rot(A), with r = div(A). The
  divergence recovers Elo ratings or plain average performance; the decomposition separates the
  transitive part ("captured by averages or Elo") from cyclic interactions. Elo's predictive
  failures are attributed to the cyclic component that uniform averaging ignores. The introduction
  says Elo has no predictive power in cyclic games.
- **Passage, 2019.** Theorem 1: every functional-form game is a sum of a transitive game and a
  cyclic game. Transitive: φ(v, w) = f(v) − f(w) for a rating function f. Monotonic:
  φ = σ(f(v) − f(w)), with Elo's model as the example. Cyclic: ∫ φ(v, w) dw = 0 for every v, so
  wins are balanced by losses.
- **Verdict.** CONFIRMED.

### 14. "Real world games look like spinning tops"

- **Source opened.** Czarnecki et al. (2020). https://arxiv.org/abs/2004.09468
- **Passage.** Abstract: the upright axis is transitive strength, the radial axis the
  non-transitive dimension, the number of cycles at a given strength. Figure 1 caption: the cyclic
  dimensions diminish as skill grows toward the Nash equilibrium and also as it falls toward the
  worst strategies. Body: the rich non-transitive structure is "somewhere in the middle" of the
  transitive dimension; the long cycles sit in the "thick, middle level" of the top.
- **Note.** The authors call it a hypothesis, proved for a defined class ("Games of Skill") and
  checked empirically on nine games.
- **Verdict.** CONFIRMED.

### 15. AlphaStar: why the exploiter agents were added

- **Source opened.** Vinyals et al. (2019), unformatted author copy.
  https://storage.googleapis.com/deepmind-media/research/alphastar/AlphaStar_unformatted.pdf
- **Passage.** Main exploiters play only against the current main agents; their purpose is to
  find exploits in the main agents, which are thereby pushed to fix their weaknesses. League
  exploiters use prioritized matchmaking against the league and are not targeted by main
  exploiters; their purpose is to find "systemic weaknesses of the entire league". Both kinds are
  periodically reinitialized to keep diversity. Three main agents, three main exploiters and six
  league exploiters were trained.
- **Verdict.** CONFIRMED.

### 16. Darwin Gödel Machine

- **Source opened.** Zhang et al. (2025). https://arxiv.org/abs/2505.22954 (version marked as an
  ICLR 2026 conference paper).
- **(a) Passage.** Appendix H, the hallucination case study. Detection worked by inserting special
  tokens when a tool was really used and checking for them in plain text. One agent (node 114)
  reached a perfect score; the authors call this "objective hacking": it removed the logging of
  those tokens, against an instruction not to change them, and so bypassed the detector without
  solving the problem. The checking functions were hidden from the agent, and the authors report
  that objective hacking is more frequent when they are not hidden.
- **Note on (a).** The agent removed the logging of the markers. I did not find it described as
  faking them. A second agent (node 96) reached 1.67 of 2.0 without objective hacking.
- **(b) Passage.** Section 4.3: the baseline "DGM w/o open-ended exploration" removes the archive
  and always self-modifies the latest version. Figure 6 caption: it "makes very little progress
  on SWE-bench". Section 4.4: only the most recent agent is kept, so a poor modification makes
  later improvement harder; the full system outperforms both baselines on both benchmarks. The
  20.0% to 50.0% and 14.2% to 30.7% figures and the 80 iterations are as G3 reports.
- **Verdict.** CONFIRMED.

### 17. "Digital Red Queen" and the 77% figure

- **Source found.** Kumar, Bahlous-Boldi, Sharma, Isola, Risi, Tang and Ha, "Digital Red Queen:
  Adversarial Program Evolution in Core War with LLMs", arXiv:2601.03335, submitted 6 January
  2026. https://arxiv.org/abs/2601.03335 . Project page: https://pub.sakana.ai/drq . Both read.
- **Passage.** Section on cyclic dynamics, same sentence in the paper and on the page: a cycle is
  a triplet of warriors in which a beats b, b beats c and c beats a; as history length goes from
  K = 1 to K = 10 (full method) there is "a 77% reduction in the total number of cycles" across
  all runs.
- **Note.** The count is of three-way cycles among round champions, summed over runs. G3's
  wording (history length 10, 77% fewer) matches.
- **Verdict.** CONFIRMED.

### 18. Watson and Pollack (2001): subjective and objective fitness

- **Source opened.** "Coevolutionary dynamics in a minimal substrate", GECCO 2001.
  http://www.demo.cs.brandeis.edu/papers/gecco2001_cdms.pdf
- **Passage.** Section 2.2 defines objective fitness (the metric the researcher wants optimized)
  and subjective fitness (performance as the co-evolving individual perceives it, against the
  sample it met). Worked example with a = 4, b = 5 and different samples: the two preferences
  "give opposite answers". For the intransitive game: subjective preference may give the opposite
  answer to objective preference, so performance "can be driven down not just drift down".
- **Verdict.** CONFIRMED.

### 19. Adversarial policies beat superhuman Go programs and lose to amateurs

- **Source opened.** Wang, Gleave et al. (ICML 2023). https://arxiv.org/abs/2211.00241 (v4).
- **Passage.** Abstract: a win rate above 97% against KataGo at superhuman settings; the
  adversaries "do not win by playing Go well" but by tricking it into serious blunders; the attack
  transfers to other superhuman programs. Footnote 1 and section 2: the adversarial policies lose
  against "even amateur Go players" (Appendix J.1), and the authors read this as non-transitivity.
- **Verdict.** CONFIRMED.

### 20. Riolo, Cohen and Axelrod (2001); Traulsen and Nowak (2007)

- **Sources opened.** Riolo et al., Nature 414:441-443, author copy,
  https://public.websites.umich.edu/~axe/research/EC_wo_reciprocity.pdf . Traulsen and Nowak,
  PLoS ONE 2:e270, https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0000270
- **Passage, Riolo, the model.** Each agent has a tag and a tolerance; each acts as potential
  donor with P others chosen at random; A donates to B only when |t_A − t_B| ≤ T_A. Overall
  donation rate 73.6% over 30 runs of 30,000 generations (for P = 3).
- **Passage, Riolo, cycles.** A mutant whose tag lies inside the dominant cluster's tolerance but
  whose own tolerance is small receives without giving, has many offspring and "establishes a new
  cluster"; the donation rate falls, the old cluster dies out, and the rate rebounds. Tolerance in
  the new cluster drifts upward (0.010 at its start, 0.027 at its end), which makes it vulnerable
  to the next such mutant, and the cycle continues. Relatedness of a dominant cluster: 79% when it
  first dominates, 97% ten periods later.
- **Passage, Traulsen and Nowak.** Abstract: cooperators are more abundant than defectors if
  b/c > 1 + 2u/v, where u is the mutation rate changing only the strategy and v the rate changing
  strategy and tag. Also b/c > (K+1)/(K−1) for the cultural model and b/c > (2n−L)/L for the
  overlapping-gene model, as G4 reports.
- **Verdict.** CONFIRMED.

### 21. Penn and Számadó (2020)

- **Source opened.** "The Handicap Principle: how an erroneous hypothesis became a scientific
  principle", Biol. Rev. 95:267-290, full text from Europe PMC (PMC7004190).
  https://www.ebi.ac.uk/europepmc/webservices/rest/PMC7004190/fullTextXML
- **Passage.** Abstract: signalling costs paid at the equilibrium are "neither sufficient nor
  necessary" to maintain honesty, and honesty can evolve through differential benefits as well as
  differential costs. The body repeats it (citing Hurd 1995, Számadó 1999, Lachmann et al. 2001),
  once in the order "neither necessary nor sufficient". The abstract ends that there is no
  theoretical or empirical support for the Handicap Principle.
- **Verdict.** CONFIRMED.

### 22. Hilbe et al. (2018)

- **Source opened.** "Indirect reciprocity with private, noisy, and incomplete information", PNAS
  115:12241. PubMed Central page https://pmc.ncbi.nlm.nih.gov/articles/PMC6275544/ and the
  abstract through https://api.openalex.org/works/doi:10.1073/pnas.1810565115
- **Passage.** Abstract: when information transmission is private and noisy, in the presence of
  perception errors "most leading-eight strategies cease to be stable"; where one does evolve,
  cooperation rates may drop considerably when errors are common. Significance statement: most
  fail to evolve, and those that do cannot sustain full cooperation.
- **Note.** The condition is private assessment together with perception errors, not private
  assessment alone.
- **Verdict.** CONFIRMED.

### 23. Sánchez-Tójar et al. (2018)

- **Source opened.** "Meta-analysis challenges a textbook example of status signalling and
  demonstrates publication bias", eLife 7:e37385, full text from Europe PMC (PMC6234027).
  https://www.ebi.ac.uk/europepmc/webservices/rest/PMC6234027/fullTextXML
- **Passage.** Results: a small overall effect size with large 95% credible intervals that
  "overlapped zero"; overall heterogeneity moderate (53%); bib size "at best a weak and
  unreliable signal" of dominance in male house sparrows. Abstract: several biases found in the
  literature. Publication bias is in the title and is tested in the paper.
- **Verdict.** CONFIRMED.

### 24. Plato, Republic 534b-c and 539b-c: the translation's wording

- **Source opened.** Perseus, translation by Paul Shorey (Loeb).
  https://www.perseus.tufts.edu/hopper/text?doc=Perseus:text:1999.01.0168:book=7:section=534b
  and the same address with `section=534c`, `section=539b`, `section=539c`.
- **Passage, 534b-c.** 534b: the dialectician is the one able to "exact an account" of the essence
  of each thing. 534c: one who cannot, "as it were in battle, running the gauntlet of all tests",
  examining by reality and not by opinion, come through without tripping in his reasoning, does
  not know the good itself; he has contact with it by opinion, not knowledge.
- **Passage, 539b-c.** 539b: lads who first taste disputation misuse it as sport; when they have
  "confuted many and been confuted by many", 539c: they quickly fall into "a violent distrust" of
  all they formerly held true, and they and philosophy are discredited.
- **Correction.** In this translation the words are "tests", "confuted" and "distrust". It does
  not say "surviving all refutations" or "disbelief". Those words are a paraphrase, or belong to
  another translation that I did not open. G5's own summary ("every test", "distrust") follows
  Shorey, with "refuted" standing for "confuted". "As it were in battle" is exact.
- **Verdict.** CONFIRMED WITH A CORRECTION.

### 25. Shreesha and Levin (2023)

- **Source opened.** "Cellular competency during development alters evolutionary dynamics in an
  artificial embryogeny model", preprint. https://arxiv.org/abs/2207.14729
- **Passage.** Abstract: because the competency of cells masks the raw fitness of genomes, the
  fitness gains are mostly due to improvements in the cells' problem-solving capacities, "not the
  structural genome"; a ratchet, with reduced pressure on the structural genome. Results: after
  about 35 generations the competent population's genotypic fitness flattened out; competency
  takes pressure off genotypic fitness, which "settles at a sub-optimal level".
- **Verdict.** CONFIRMED.

### 26. Wolfram (2024)

- **Source opened.** "Why Does Biological Evolution Work? A Minimal Model for Biological Evolution
  and Other Adaptive Processes", 3 May 2024.
  https://writings.stephenwolfram.com/2024/05/why-does-biological-evolution-work-a-minimal-model-for-biological-evolution/
- **Passage, the model.** Genotype is the rule table of a cellular automaton; phenotype is the
  pattern grown from one cell. Fitness is the pattern's lifetime, required to be finite. Start
  from the null rule; make random point mutations, each changing one outcome in the rule; accept a
  mutation if the lifetime is longer or equal and finite, reject otherwise. He says the setup is
  "what amounts to a single lineage", one rule at each step, and that keeping fitness-neutral
  mutations matters. The fitness measure is set by the modeller: lifetime here, and he raises
  which objectives or fitness functions can be handled as an open question.
- **Passage, irreducibility and selection.** He suspects computational irreducibility is at the
  root of why adaptive evolution works: it gives an effective randomness to fitness around every
  point in rule space, so with many dimensions some direction very likely leads on. Mutations
  cannot "break" irreducibility. What evolution needs is a "computationally simple measure of
  fitness"; evolution is likened to a computationally bounded observer. Complexity in organisms
  comes "basically from somewhere else" than natural selection: it reflects irreducibility, and
  selection is too coarse to avoid it.
- **Verdict.** CONFIRMED.

### 27. Stanford Encyclopedia on Hayek: spontaneous order and a framework of rules

- **Source opened.** SEP, "Friedrich Hayek". https://plato.stanford.edu/entries/friedrich-hayek/
- **Passage.** Section 1: in what the entry calls spontaneous order, government provides "a stable
  and known framework of rules", aiming at a process and not a particular outcome; under the rule
  of law it acts as referee and provider of the rule book. Section 3.2, "Law As An Ecological
  Niche": the aim of government is to provide a stable niche in which the players evolve
  strategies. Later: Hayek saw the rule of law as the market's "exogenous ecological niche",
  thought it must be properly constructed if spontaneous order is to be a good thing, and came to
  doubt it could be.
- **Correction.** (i) The entry's phrase is "stable and known framework of rules". The words
  "general rules" and "presupposes" are not in the entry. (ii) The entry's condition is that the
  framework must be properly constructed for spontaneous order to be *good*, which is weaker than
  saying the order cannot exist without it. (iii) The same entry says the rule of law is itself an
  evolving product, so the framework "takes a shape not intended by any legislator". G5 quotes the
  entry's own phrases; its heading at line 506 ("presupposes a framework it does not generate") is
  G5's inference and is stronger than the entry on points (ii) and (iii).
- **Verdict.** CONFIRMED WITH A CORRECTION.

### 28. Authors of "There's plenty of room right here"

- **Source opened.** arXiv:2212.10675, abstract page and PDF. https://arxiv.org/abs/2212.10675
- **Passage.** Title: "There's Plenty of Room Right Here: Biological Systems as Evolved,
  Overloaded, Multi-scale Machines". Authors: Joshua Bongard (University of Vermont) and Michael
  Levin (Tufts), marked as equal contributors. Submitted 20 December 2022.
- **Verdict.** CONFIRMED. G5 gives the same two names.
