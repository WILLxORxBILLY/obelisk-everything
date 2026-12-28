# P3. After the grade: two units, each scored on the same unknown thing, that stay two

Third-pass lane, 2026-11-30. Follows `BRIEF-3.md` and the Contract, "Getting full texts" and
"Output" sections of `BRIEF-2.md`. Information only in Parts I and II. The final section
"What the sources would support" is permitted by `BRIEF-3.md` and is marked `[mine]` throughout.

**Lane question.** Two units have each been graded on the same unknown thing, and they "always
stay two". In systems where units remain distinct: what changes in each after the grade, what
passes between them, what the resulting dynamics are.

**How this was read.** I fetched every source myself with `curl` and extracted text with
pdfminer (`pixi run -e openbb`, pdfminer.six as pinned in `pixi.toml`). I read Schlag,
Traulsen–Nowak–Pacheco and Traulsen–Claussen–Hauert myself, in full, from the extracted text.
The other eleven sources were read in full by four sub-readers, one group each, each writing a
quotation file; I read their files, not those papers, and the quotations in Part I for those
groups are copied from their files, which they report machine-checking character-for-character
against the extracted text. Their longer files are in the session scratchpad under
`p3/notes/` (temporary). I then checked every quotation in this note by machine against the
extracted text of the sources (about 300 quoted pieces; whitespace, line-break hyphens, ligatures
and curly quote marks ignored; nothing else). The check shows that the words are in the source; it
does not show that a sentence of mine around them is right. Section G and Part II of
`M2-merging-full.md` were skimmed first so as
not to repeat: no source below appears in `M2`, and where `M2` already covers a mechanism
(SEAM, Shreesha et al. merge/split, Tierra, Akiba model merging, winner/loser effects,
Botryllus, Vibrio uptake, kleptoparasitism) I do not restate it.

**Marks.** Typographic ligature characters in the extractions (fi, fl, ff) are written as plain
letters inside quotations, and a word broken by a line-break hyphen in the extraction is joined;
nothing else inside a quotation is altered. No mark: from the full text of the named source.
`[preprint version]`: a working-paper
or author-manuscript version of the cited publication, named in the table. `[secondary]`: the
claim is reported by a different document than the one it is about, and that document is named.
`[mine]`: my own sorting, gloss or heading. Every passage in double quotation marks is verbatim;
" ... " inside one joins two pieces of the same passage. After a quotation: (source key,
section). Section headings are `[mine]`.

## Read in full

| Key | Source | URL read at | What was read |
|---|---|---|---|
| SCH96 | Schlag, "Why Imitate, and if so, How? A Bounded Rational Approach to Multi-Armed Bandits", Univ. Bonn SFB 303 Discussion Paper B-361, Feb. 1996 — the working-paper version of the 1998 *J. Econ. Theory* 78:130-156 article `[preprint version]` | `https://www.wiwi.uni-bonn.de/sfb303/papers/1996/b/bonnsfb361.pdf` | Whole paper: abstract, §§1-11, Appendix B. (Appendix A, the proof of Theorem 1, read in part only; its algebra is extracted broken.) Read by me |
| TNP06 | Traulsen, Nowak, Pacheco, "Stochastic Dynamics of Invasion and Fixation", *Phys. Rev. E* 74:011909 (2006) | `https://arxiv.org/pdf/q-bio/0609020` | Whole paper. Read by me |
| TCH05 | Traulsen, Claussen, Hauert, "Coevolutionary Dynamics: From Finite to Infinite Populations", *Phys. Rev. Lett.* 95:238701 (2005) | `https://arxiv.org/pdf/cond-mat/0409655` | Whole paper; the Battle-of-the-Sexes figures are absent from the extraction. Read by me |
| PBT17 | Jaderberg et al., "Population Based Training of Neural Networks", arXiv 1711.09846v2 | `https://arxiv.org/pdf/1711.09846` | Whole paper incl. Appendix A.1-A.4 and Tables 1-4; figures absent (captions only) |
| FIRE21 | Dalibard, Jaderberg, "Faster Improvement Rate Population Based Training", arXiv 2109.13800v1 | `https://arxiv.org/pdf/2109.13800` | Whole paper; figures absent |
| PB2 | Parker-Holder, Nguyen, Roberts, "Provably Efficient Online Hyperparameter Optimization with Population-Based Bandits", arXiv 2002.02518v4 (NeurIPS 2020) | `https://arxiv.org/pdf/2002.02518` | Abstract, §§1-6, Broader Impact, Appendix §§7-8, Lemma 1 derivation. Appendix §9.1 proofs from Lemma 4 on NOT read |
| LAL04 | Laland, "Social learning strategies", *Learning & Behavior* 32:4-14 (2004) | `https://link.springer.com/content/pdf/10.3758/BF03196002.pdf` | Whole paper incl. Table 1 and Notes 1-8; Fig. 1 absent |
| REN10 | Rendell et al., "Why copy others? Insights from the social learning strategies tournament", *Science* 328:208-213 (2010) — PMC author manuscript `[preprint version]` | `https://eutils.ncbi.nlm.nih.gov/entrez/eutils/efetch.fcgi?db=pmc&id=2989663` | Whole body, Table 1, notes 31-34. Supplementary Material NOT in the file |
| ROG88 | Rogers, "Does biology constrain culture?", *American Anthropologist* 90:819-831 (1988) | `https://content.csbs.utah.edu/~rogers/pubs/Rogers-AA-90-819.pdf` | Whole paper incl. Appendix; Fig. 1 graphic absent |
| DER19 | Derex, Bonnefon, Boyd, Mesoudi, "Causal understanding is not necessary for the improvement of culturally evolving technology", PsyArXiv preprint of the 2019 *Nature Human Behaviour* paper `[preprint version]` | `https://osf.io/nm5sh/download` | Whole body and Methods; figures and all Supplementary absent |
| HVD15 | Hinton, Vinyals, Dean, "Distilling the Knowledge in a Neural Network", arXiv 1503.02531 | `https://arxiv.org/pdf/1503.02531` | Whole paper, Tables 1-5 |
| DML18 | Zhang, Xiang, Hospedales, Lu, "Deep Mutual Learning", arXiv 1706.00384 (CVPR 2018) | `https://arxiv.org/pdf/1706.00384` | Whole paper, Algorithm 1, Tables 1-4; figure values absent, Tables 2-4 column-scrambled |
| MAP15 | Mouret, Clune, "Illuminating search spaces by mapping elites", arXiv 1504.04909 | `https://arxiv.org/pdf/1504.04909` | Whole paper incl. Methods 9.1-9.4; figures absent |
| HA20 | Harada, Alba, "Parallel Genetic Algorithms: A Useful Survey", *ACM Comput. Surv.* (2020) | `https://riuma.uma.es/bitstreams/cb32f5e5-72b7-47c6-97f3-0fda0aed2cb2/download` | §§1, 2 (all), 4.1 and Tables 8-11, §§4.4-4.6, 5, 6 in full; §§3.1-3.3, 4.2, 4.3 and most applications skimmed; Tables 6-7 garbled |
| IM12 | Schaefer, Byrski, Smolka, "The island model as a Markov dynamic system", *Int. J. Appl. Math. Comput. Sci.* 22(4) (2012) | `https://sciendo.com/pdf/10.2478/v10006-012-0072-z` | Whole paper; about half the equations only partly legible (listed in `p3/notes/D-transfer.md`) |
| VIR20 | Virolle, Goldlust, Djermoun, Bigot, Lesterlin, "Plasmid Transfer by Conjugation in Gram-Negative Bacteria: From the Cellular to the Community Level", *Genes* 11:1239 (2020) | `https://www.ebi.ac.uk/europepmc/webservices/rest/PMC7690428/fullTextXML` | Whole body, §§1-5, Table 1, figure legends; references skipped |
| SM17 | San Millan, MacLean, "Fitness Costs of Plasmids: a Limit to Plasmid Transmission", *Microbiology Spectrum* 5(5) (2017) | `https://www.ebi.ac.uk/europepmc/webservices/rest/PMC11687550/fullTextXML` | Whole body; references skipped |

---

# Part I. What the sources say, in their terms

## A. Imitation as a rule between two: Schlag's proportional imitation (SCH96)

**The two units.** Individuals in a finite population W of N ≥ 2, each facing the same
multi-armed bandit, each choosing one action from a finite set A. Between rounds each individual
samples exactly one other: "each individual meets (or sampled) another individual from the
population" is the paper's set-up in §2, where "individual 'c' observes the action 'd' used and
the payoff 'd' achieved in the last round without observing the identity of 'd'" (SCH96, §2).
Sampling must be symmetric: a procedure is symmetric "if for any c; d 2 W the probability of 'c'
sampling 'd' ... is the same as vice versa" (SCH96, §2). Nobody merges; the population size is
fixed; the only thing that changes is which action each individual plays.

**The grade.** Each individual holds one realised payoff — its own x, and the sampled other's y.
Memory is minimal: "an individual forgets all about actions and observations from previous
rounds" (SCH96, §1), and the individual "must follow the same behavior (use the same behavioral
rule) whenever she is faced with a multi-armed bandit with the same set of actions" (SCH96, §1).
The thing being graded, the payoff distribution of each action, is unknown to both: a behavioral
rule is "a function F : A (cid:2) [ff; ! ] (cid:2) A (cid:2) [ff; ! ] ! (cid:1) (A)" (SCH96, §3)
— own action, own payoff, other's action, other's payoff, to a distribution over next actions.
Expected payoffs are not observable; this is the paper's central difficulty: "an individual is
not able to condition her behavior on expected payoffs but must base her decision on realized
payoffs" (SCH96, §7).

**What passes, and how much.** Only the action, and only from the observed individual. A rule is
*imitating* if it never switches to an unobserved action: "we call a behavioral rule F imitating
if F (i; x; j; y )" assigns zero to any k not in {i, j} (SCH96, §3). Lemma 1 makes this necessary,
not optional: "The behavioral rule F is improving if and only if F is imitating and" the
switch-probability condition holds (SCH96, Lemma 1). The reason given is a worst case the
individual cannot rule out: "it might be that the action she observed is a duplification of her
own strategy ... whereas all actions not observed lead necessarily to the worst outcome"
(SCH96, §5).

**The rule.** A *proportional imitation rule* is imitating, never imitates downward, and
otherwise switches with probability proportional to the payoff gap: F "= 0 if y (cid:20) x and
F (i; x; j; y )" "= (cid:27) (y (cid:0) x) if y > x" (SCH96, §3), with rate σ bounded above by
1/(ω − α), ω and α the bounds of the payoff interval. Theorem 1 characterises every improving
rule: "for al l i; j 2 A, i 6= j there exists (cid:27)" such that
"F (i; x; j; y )" "(cid:0) F (j; y ; i; x)" "= (cid:27)" "(y (cid:0) x) for al l x; y 2 [ff; ! ] :"
(SCH96, Theorem 1) — i.e. only the *net* switching between a pair must be linear in the payoff
difference. Corollary 1: an improving rule is stationary iff every σ_ij = 0. Non-stationary
improving rules exist only because payoffs are bounded: σ_ij "is bounded above by" 1/(ω − α)
(SCH96, after Corollary 1).

**"Imitate if better" fails.** The plausible rule — copy whenever the other did better — is not
improving: "Our analy-" "sis reveals that this rule is not improving" (SCH96, §1). The reason is
that a realised payoff does not tell luck from merit: "it can not distin-" "guish between lucky
payoffs and certain payoffs" (SCH96, §6). The counterexample is a two-action bandit where one
action pays x with certainty and the other pays α with probability λ and ω otherwise; for
λ between two explicit bounds the rule has negative expected improvement (SCH96, §6). The
long-run consequence is stated: under 'imitate if better' in an infinite population "they" "will
eventually all be choosing the inefficient action" in that gamble (SCH96, §9).

**Why this rule and not another.** Two independent selection criteria — a bounded-rational
individual one (*improving*: never a decrease in expected payoff, in any state, for any
underlying distribution, with the individual ignoring her own effect on the future) and a
population one (*payoff increasing*: average payoffs weakly increase in a population of replicas)
— coincide: "A behavioral rule is improving if and only if it is payoff increas-" "ing."
(SCH96, Remark 1). Among improving rules, *dominant* ones maximise the expected improvement;
Proposition 1 fixes their rate at the maximum. Theorem 2 then singles out one: F* "is the unique
dominant rule that never imitates an action that achieved a lower payoff" (SCH96, Theorem 2 i);
it "mini-" "mizes the probability of switching among the set of dominant rules" (ii); and it
"minimizes the variance of the average payoffs in" the monomorphic population (iii). The optimum
does not scale with the population: "notice that the optimal" "rule does not depend on the size
of the population N ." (SCH96, §8).

**The replicator dynamics result.** Under random, independent sampling, in a large population of
individuals all using the dominant proportional imitation rule, the state moves by (SCH96, eq. 12)

  p_i(t+1) − p_i(t) = [ σ · (π_i − π̄(p)) ] · p_i(t),  σ = 1/(ω − α),

which the paper calls "a discrete version of the replicator dynamic (Taylor [20]) applied to
multi-armed bandits" (SCH96, §9); π̄(p) is the average payoff in state p. Theorem 3 is the
law-of-large-numbers step licensing the deterministic approximation (for every δ, ε and horizon T
there is an N₀ such that the realised path stays within δ of the deterministic one with
probability > 1 − ε, for all N > N₀). The general form before specialising the rate is
(SCH96, eq. 11): the change in p_i is p_i times a sum of σ_ij(π_i − π_j)p_j. Consequence:
"if F is improving with underlying (cid:27)" "> 0 for all i 6= j; then all" individuals "will in
the long run play actions achieving maximal expected payoff among those that were initially
present" (SCH96, §9). Novelty claimed: "Our model is the first to reveal" "a derivation of the
replicator dynamic from a model in which individual be-" "havior is chosen optimally" (SCH96,
§11).

**Information level sets the dynamic.** The paper places its own result between two extremes.
With full information about the state and the bandit, best response is the unique dominant rule
and the population jumps straight to the best action; in two-population matching it "follows the
best response dynamic (Matsui [11])" (SCH96, §11), so "the replicator dynamic and the best
response dynamic compromise" "extreme points in the class of adjustment dynamics based on
individually optimal behavior" (SCH96, §11). If instead both individuals' *expected* payoffs were
observable, "the rule 'imitate" "if better' is the unique dominant rule" (SCH96, §11).

**Conditions and hedges.** Dominant rules stop existing with more observations: in a later model
where an individual observes two others, "Here dominant" "rules no longer exist" (SCH96, §11) and
aggregate behaviour is only aggregate monotone. The approximation to the replicator dynamic is
"in the short run" (SCH96, §9). One cited experiment refuted simple imitation: Malawski "refuted
an" "imitation hypothesis because of the high proportion of individuals switching" "to actions
other than the one observed in the last round (over 30%)" (SCH96, §11) `[secondary]`; later
informal re-examination found payoff differences did influence switching. Two-population random
matching gives the same optimal rule and the two-population replicator dynamic (SCH96, §10,
eq. 15).

## B. Pairwise comparison as a Markov chain: the Fermi rule (TNP06, TCH05)

**The two units and the step.** TNP06: "Two individuals are chosen randomly from the entire
population" with payoffs π_C and π_D (TNP06, after eq. 2). TCH05 states the same step as a local
rule and contrasts it with the Moran process: "In each time step, a randomly chosen indi-"
"vidual b compares its payoff to the payoff of another randomly" "chosen individual a. It
switches to the other's strategy with" "probability" (TCH05, after eq. 4). Both units survive the
comparison; one may change strategy. Population size N is fixed; no merging, no birth or death in
the local-update formulation (TCH05's imitation step changes a type, not a body).

**What is compared, and what crosses.** One scalar each: accumulated payoff from the game. Nothing
but the strategy label crosses. TCH05 notes why they prefer this to the Moran process: "the
selection mechanism in the Moran process re-" "quires perfect global information on the current
state of the" "population. This is a very strong requirement and in many" "situations undesirable."
(TCH05, before eq. 5). The local rule is also scale-free: "in" "contrast to the Moran process, the
local update is invariant un-" "der linear rescaling of the payoff matrix" (TCH05, after eq. 5).

**The two switch probabilities.** TCH05's local update is linear in the gap:
p = w (π_a − π_b)/Δπ_max (TCH05, eq. 5), with "0 < w ≤ 1 measures the strength of selection" and Δπ_max "the maximum possible payoff difference". TNP06 replaces linearity with the
Fermi function: p = 1/(1 + e^(−β(π_C − π_D))) (TNP06, eq. before "Such a pro-"), "which gives the
probability that C replaces D." (TNP06, §after eq. 2). β is an inverse temperature: "The inverse
temperature β ≥ 0 controls here the intensity of selection." (TNP06). Two limits
are named: for β → ∞ "the probability" "for replacement of the less fit individual is one"
(TNP06), the imitation-dynamics limit; and "For β ≪ 1, the process described above
reduces exactly to the frequency dependent Moran process under weak selection" (TNP06). The
reverse move is never impossible at finite β: "However, for any finite β, the reverse process may
actually take place with a non-vanishing probability given by 1 − p." (TNP06) — the
worse-scoring unit sometimes replaces the better.

**The chain, exactly.** State: the number j of cooperators (one integer), 0 ≤ j ≤ N; the rest are
defectors. One step: pick two at random, compare, one may switch. "Under Pairwise Comparison, and
in the" "absence of mutations, only when the two individuals chosen" "have different strategies
the total number of individuals with" "a given strategy can change by one." Hence "this defines a
finite state Markov" "process with an associated tri-diagonal transition matrix." (TNP06).
Transition probabilities (TNP06, eq. 3):

  T±_j = (j/N) ((N − j)/N) · 1/(1 + e^(∓β(π_C − π_D))),

with payoffs from the matrix, self-interactions excluded: π_C = (j − 1)R + (N − j)S,
π_D = jT + (N − j − 1)P. TCH05 gives the same structure for its own rule (TCH05, eq. 6) and
states what is left over: "In both process, the number of A individuals remains constant with probability
T 0(i) = 1 − T +(i) − T −(i)." (TCH05, after eq. 6).

**Absorbing states.** TCH05 says it outright: "Further, the" "states i = 0 and i = N are
absorbing." (TCH05, after eq. 6). With no mutation the chain ends with every unit the same type.
TNP06's whole object is the probability of which: fixation probability φ_k from k initial
cooperators depends only on the ratio α_j = T−_j/T+_j, which for this process "reduces to αj = exp [−β(πC − πD)]" (TNP06), giving the closed forms (TNP06, eqs. 5-8), including the
error-function expression φ_k = (erf[ξ_k] − erf[ξ_0])/(erf[ξ_N] − erf[ξ_0]) (TNP06, eq. 7) valid
for u ≠ 0, and for u = 0 (equal gains from shifting) φ_k = (e^(−2βvk) − 1)/(e^(−2βvN) − 1)
(TNP06, eq. 8), "This result is formally identical to the fixation probability of k individuals with fixed relative
fitness r = e2βv" (TNP06). Neutral limit: both "reduce trivially to the neutral selection result φk = k/N for β → 0" (TNP06).

**Variety in the long run, and what the finite chain does that the deterministic limit does not.**
TNP06 states the general outcome: "In a finite population," "the only stable evolutionary outcome
corresponds to all indi-" "viduals sharing a common trait." (TNP06, summary). For the Snowdrift
game, where the replicator dynamics predicts a stable mixture, the finite chain cannot sit there:
the system "ends up in one" "of the absorbing states k = 0 or k = N" (TNP06). The mixed
equilibrium survives only as a slowing-down: "the remnant of the interior fixed point" "leads to
a fast increase of the time to fixation, which may be-" "come arbitrarily long" (TNP06), and
"even when fixation is cer-" "tain, the time to reach it may become arbitrarily long." (TNP06,
summary). Numbers for N = 20: in the Snowdrift game at β = 0.05 a plateau of fixation probability
"from 25% up to 75% of cooperators" where "For β = 0.05 its value is ≈ 15%."; at β = 0.1 the plateau shifts and
"the fixation probability becomes ≈ 2%" (TNP06). In the Prisoner's Dilemma (R = 3, S = 1, T = 4, P = 2),
"only for very weak selection (β = 0.01) do cooperators acquire reasonable chances in a
population as small as N = 20" (TNP06). Simulations: "Each simulation" "result corresponds to
the fraction of fixation of cooperators in 104" "independent realizations." (TNP06, Fig. 1
caption; 104 is 10^4).

**What the microscopic rule decides in the limit.** TCH05's point is that two local rules that
agree at infinite population differ at finite N, and that the choice of rule, not the game, picks
the macroscopic equation. The Moran process gives the *adjusted* replicator dynamics (TCH05,
eq. 10); the local pairwise-comparison update gives the *standard* replicator equation
(TCH05, eq. 11), where κ "is a constant factor influencing the
timescale only" (TCH05, after eq. 11). "The difference between" "the two dynamics amounts to a dynamic rescaling of time
which leaves the fixed points unchanged." (TCH05) — but: "Nevertheless, the" "differences in the
microscopic updating can give rise to sub-" "stantial differences in the macroscopic dynamics."
(TCH05). In Dawkins' Battle of the Sexes the constant of motion of the standard replicator
dynamics is "a spurious result valid only in the limit N = N~ = N| → ∞." (TCH05); "For any
finite N ," "H > 0 holds and every trajectory spirals" "away from q." (TCH05). The route from
chain to continuum is given explicitly: master equation (TCH05, before eq. 8), Taylor expansion
to a Fokker-Planck equation (eq. 8), then a Langevin equation ẋ = a(x) + b(x)ξ (eq. 9), with
"b(x) = 0 for" "x = 0 and x = 1. The multiplicative noise term leaves the" "absorbing nature of
the boundaries unaffected." (TCH05). TNP06's corresponding SDE: ẋ = x(1 − x)tanh[(β/2)(π_C − π_D)]
+ sqrt(x(1−x)/N) ξ (TNP06, eq. 4), and "For N → ∞, the stochastic term vanishes." with the
replicator dynamics recovered "from the first order term of a high temperature expansion,
β ≪ 1" (TNP06).

**Conditions and hedges.** Both assume well-mixed populations, no mutation, constant payoff
matrix. TNP06 flags the last: "we have followed the conventional approach of evolutionary game
theory assuming that the payoff matrices are constant and independent of β." and that
a varying matrix "would lead to a coevolution-" "ary process that deserves further attention."
(TNP06). Random payoff fluctuations are said to act, in a mean-field treatment, as a rescaled
temperature β′, the theory being "more exact the narrower" "the payoff distributions" (TNP06).

## C. Population Based Training: two learners, one score, one copies the other whole (PBT17, FIRE21, PB2)

**The two units.** N models trained in parallel, each a tuple of weights and hyperparameters:
"for (θ, h, p, t) ∈ P (asynchronously in parallel) do" (PBT17, Algorithm 1). They stay separate
processes: "it is asynchronous and does not require a centralised process to orchestrate the
training of the members of the population" (PBT17, §3); "crucially there is no synchronisation of
the population required" (PBT17, §3). All that is shared is a record: "Only the current
performance information, weights, and" "hyperparameters must be globally available for each
population member to access" (PBT17, §3); in practice "a practitioner need only add the ability
for population members to read and write to a shared data-store (e.g. a key-value store, or a
simple file-system)" (PBT17, App. A.1). The population size never changes; a member is
overwritten, never deleted.

**The grade.** One scalar per member, p = eval(θ), of a metric that need not be the training
objective: "the eval function does not need to be differentiable, nor does it need to be the same
as the function used to compute the iterative updates" (PBT17, §3), hedged "(although they ought
to be correlated)" (PBT17, §3). The purpose is named: "to optimise both the parameters θ and the
hyperparameters h jointly on the actual metric Q that we care about" (PBT17, §3). For RL,
"We evaluate the current model with the last 10 episodic rewards during training." (PBT17,
§4.1.1).

**When the comparison happens.** On a *ready* condition: "when a member of the population is
deemed ready (for example, by having been optimised for a minimum number of steps or having
reached a certain performance threshold), its weights and hyperparameters are updated by exploit
and explore" (PBT17, §3). In the RL runs, ready means "when between 1 × 106 to 10 × 106 agent
steps have elapsed since the last time that population member was ready" (PBT17, §4.1.1;
10^6 flattened); machine translation "every 2 × 103 steps" (§4.2.1); GANs "every 5 × 103 steps"
(§4.3.1).

**Who is compared with whom, and with what probability.** Three variants.
- *t-test selection*: "we uniformly sample another agent in the population, and compare the last
  10 episodic rewards using Welch's t-test" (PBT17, §4.1.1); "If the sampled agent has a higher
  mean episodic reward and satisfies the t-test, the weights and hyperparameters are copied to
  replace the current agent." (§4.1.1)
- *truncation selection*: "we rank all agents in the population by episodic reward" (§4.1.1);
  "If the current agent is in the bottom 20% of the population, we sample another agent uniformly
  from the top 20% of the population, and copy its weights and hyperparameters." (§4.1.1)
- *binary tournament* (GANs): "each member of the population randomly selects another member of
  the population, and copies its parameters if the other member's score is better" (§4.3.1)

**What passes: everything, from exactly one other.** "exploit selects another member of the
population to copy the weights and hyperparameters from" (PBT17, §3); for the GAN, "all
parameters – the hyperparameters, weights of the generator, and weights of the discriminator –
are copied" (§4.3.1). Only one donor is ever used: "exploit only uses a single other agent from
the population" (§4.4). The donor is read from a checkpoint and is not touched: "another member of
the population may elect to restore its weights from the checkpoint of another population member
(i.e. exploiting), and would then modify the restored hyperparameters (i.e. exploring) before
continuing to train" (App. A.1).

**What each is afterwards.** Donor: unchanged, still training. Receiver: its own state gone — the
worker "should abandon the current solution and instead focus on a more promising one" (PBT17,
§3) — holding the donor's weights plus *perturbed* hyperparameters. Perturbation is the only
thing that distinguishes the two afterwards: each hyperparameter "is randomly perturbed by a
factor of 1.2 or 0.8" (§4.1.1), GANs "more aggressive perturbation factors of 2.0 or 0.5"
(§4.3.1), or resampled from the prior. Explore fires only when a copy happened (Algorithm 1
guards it with θ ≠ θ′), so a member that did not copy keeps its hyperparameters. Then "After
exploit and explore, iterative training continues using step as before." (§3). Compute follows the
score: "the model selection and propagation process ensures that intermediate good models are
given more computational resources" (§1).

**What is known about why the donor scored better: nothing, and the paper says the score can be
luck.** Agents "which are lucky in environment exploration are quickly propagated to more
workers, meaning that all members of the population benefit from the exploration luck of the
remainder of the population" (PBT17, §4.1.2). The copy is of the whole state, not of a part
identified as responsible.

**Variety in the long run: it collapses, and the authors say why.** "While inherently greedy, we
show that this meta-optimisation process results in effective and automatic tuning of
hyperparameters" (§1). "PBT is a greedy algorithm and so can get stuck in local optima if there
is not sufficient population to maintain diversity and scope for exploration" (§4.4). In the
lineage plots, "all final agents are descendants of the same, single initial agent" (§4.4), a
"consequence of the greedy nature of specific instance of PBT used, as exploit only uses a single
other agent from the population" (§4.4), and the direction is one-way: "the number of original
agents can only decrease over time, and so should finally converge to the situation observed"
(§4.4). What survived for a while: "there are quite rich sub-populations which survived for a
long time, showing that the PBT process considered multiple promising solutions before finally
converging on a single winner" (§4.4). Nothing in the paper restores a lost lineage: weights are
never perturbed or resampled, only hyperparameters.

**The ablations.** (i) *Weights only vs hyperparameters only* (UNREAL on DM Lab, population 20):
"(i) only performing exploit-and-explore on hyperparameters (so model weights are not copied
between workers during exploit)" and (ii) on weights only "(so hyperparameters are not copied
between workers or explored)" (§4.4). The paper's reading: "Whilst there is some increase in
performance simply from the selection and propagation of good model weights" ... "it is indeed
the combination of optimising hyperparameters as well as model selection that lead to our best
performance" (§4.4). In the table rows the sub-reader could pair, hyperparameters-only falls below
the no-PBT baseline on three of four levels (14.5 vs 42.6; 44.2 vs 77.4; 81.5 vs 82.2) and
weights-only on two (56.3 vs 77.4; 74.2 vs 82.2), with full PBT above on three; the prose does not
comment on the individual cells, and the level-name pairing is an inference from extraction order.
(ii) *Adaptivity*: full PBT vs re-running with the final hyperparameters fixed — "the strength of
PBT is in allowing the hyperparameters to be adaptive, not merely in finding a good prior on the
space of hyperparameters" (§4.4); values are in the figure only. (iii) *Population size* (FuN on
Atari, 3 replicas): at population 10, PBT is *below* the baseline on two of four games (amidar
1511 vs 1742; ms-pacman 5509 vs 5635); the paper's statement is "if the population size is too
small (10 or below) we tend to encounter higher variance and can suffer from poorer results"
(§4.4) and "between 20 and 40 is sufficient to see strong and consistent improvements; larger
populations tend to fare even better, although we see diminishing returns" (§4.4). (iv)
*Exploiter type*: truncation 6.80 vs binary tournament 6.77 CIFAR Inception; "We find a slight
advantage for truncation selection" (§4.3.2), hedged "Further work is required to fully
understand the impact of different exploit mechanisms" (§4.4). The toy two-worker example reports
which half does the work: "majority of the performance boost comes from copying solutions between
workers (exploitation), and exploration only provides additional small improvement" (Fig. 2
caption). Headline gains over random search with the same number of workers: UNREAL "from 93% to
106% human performance" (§4.1.2); FuN "from 147% to 181%" (§4.1.2); StarCraft II "from 36%
huamn performance to 39%" (§4.1.2, spelling as in file); BLEU "from 23.71 to 24.23" (§4.2.2);
GAN Inception 6.39 → 6.80 (§4.3.2). PBT17 gives no Markov-chain treatment.

**The later failure analyses.** FIRE21: "the decision mechanisms of PBT are greedy and favour
short-term improvements which can, in some cases, lead to poor long-term performance" (Abstract);
with learning rates, "it will often greedily reduce it early on in training (see Figure 1)
resulting in a poor final performance" (§1). Numbers: PBT 71.69 ± 0.71 test accuracy against a
hand-tuned schedule's 76.60 ± 0.16 and FIRE PBT's 76.51 ± 0.34 (Table 1, pairing by order).
Its fix keeps the units separate in *disjoint sub-populations* — "What distinguishes
sub-populations from one another is the fitness function they use." (FIRE21, §3) — and splits
what crosses: evaluator workers copy *weights only* from a parent sub-population member, take
*hyperparameters only* from the best child member, train, and on success "ρchild copies the
weights of the evaluator. This mechanism is how weights are propagated between sub-populations."
(§3). The grade for parent members is no longer the raw score but a rate, under an explicit
assumption: "Given two neural networks with similar performance and training with the same or
similar hyperparameters, the network showing the fastest rate of improvement will lead to a
better final performance." (FIRE21, Assumption 1). Transfer is gated by two tests:
"best_score_diff(η, ρchild) > 0" and a binomial test below "pstat" = 0.01 (§3.2). The paper
restricts comparison deliberately: "we restrict our method to comparing networks that are
training with similar hyperparameters" (§5).

PB2 adds the collapse claim: "In many cases, PBT underperforms a random baseline without vast
computational resources, since small populations can collapse to a suboptimal mode." (PB2, §1);
"PBT's Achilles heel comes from its reliance on heuristics for exploring the hyperparameter
space. This essentially creates new meta-parameters, which need to be tuned." (§1); "this greedy
property means it is unlikely to explore areas of the search space which are "late bloomers"."
(§4). Two hedged explanations are offered for its own small-population results: "One possible
explanation for this is the greediness of PBT leads to prematurely abandoning promising regions
of the search space." and "Another is that the small changes in parameters (multiple of 0.8 or
1.2) is mis-specified" (§5.1). With B = 4, "3/4 of cases PBT actually underperforms random search"
(§5.1); with B = 8, "For the larger population size we confirm the effectiveness of PBT" (§5.1).
PB2 keeps the exploit step (score-ranked weight copy) untouched and replaces only the choice of
new hyperparameters with a GP-bandit rule; it reports one case where PBT is higher
(InvertedDoublePendulum 8893 vs 8179), "this may be explained by the relative simplicity of the
problem" (§5.1).

## D. Social learning strategies: when and whom to copy, and what copying alone does not do (ROG88, LAL04, REN10, DER19)

**Rogers' model (ROG88).** Two kinds of individual in one population: "Some snerdwumps cope with
this situation by individual learning—they obtain, at some cost, information about the
environment" (ROG88, Culture and Adaptation); "Other snerdwumps employ social learning; they
simply adopt the behavior of some individual—their "cultural parent"—of the previous generation."
(same). No comparison is made by any individual: the copier only adopts, and
"cultural parents are random members of the previous generation." (ROG88, How much does biology
constrain culture?). The only comparison is selection on the mechanisms. Equations: individual
learner w_I = w + b(1 − c) (eq. 1); social learner's cultural equilibrium
w̃_S = w + b(1 − s)(1 − p)(1 − u)/(1 − p(1 − u)) (eq. 2), with lag geometric, "The probability
that this occurred τ generations ago is pτ −1(1 − p)" and "The probability of no perturbation is
(1 − u)τ ." (same section). Equilibrium frequency p̂ = 1 − (1 − c)u/((1 − u)(c − s)), interior
"provided that (1 − u)(1 − s) > (1 − c)." (same). The result: "At this equilibrium the fitness of
social learning (and the mean fitness of the population as a whole) is exactly the same as that
of individual learning" and "a population (or individual) with social learning has no higher
mean fitness than one without." (ROG88, Culture and Adaptation). The mechanism in words: at low p
"nearly all cultural parents will be individual learners" so copiers get fresh information; at
p = 1 "no one is monitoring the environment, and the information acquired will eventually be many
generations old." (same). The stated cause is frequency dependence: "Selection often fails to
maximize mean fitness when, as here, the fitness of a morph decreases with its frequency."
(same). Robustness claimed for the graphical version: "any monotonic curve connecting these
points will produce a graph of the same general form." (same). The four assumptions whose
violation the paper says might change it: no cultural selection — "individuals with high fitness
are no more likely than others to" "serve as cultural parents." (Discussion, item 1); "There are
no learning biases favoring transmission of behaviors that enhance fitness." (item 2);
"Individual learning does not modify or improve behaviors acquired culturally. Therefore, the"
"value of culturally transmitted information does not accumulate; it decays." (item 3); and
"Decisions about which form of learning to adopt are not contingent on the quality of available"
"environmental information." (item 4), with "Departures from any or all of these assumptions may
contribute toward the apparently adaptive nature of human culture, but their relative importance
is unclear." (Discussion). The phrase "Rogers' paradox" does not occur in the paper.

**Laland's taxonomy and his statement of the resolution (LAL04).** "Copying others per se is not
a recipe for success." (LAL04, Introduction); "as the frequency of social learners increases, the
value of copying declines, because the proportion of asocial learners producing reliable
information is decreasing." (same); "These theoretical analyses reveal that copying others
indiscriminately is not adaptive and will not increase the mean fitness of individuals in the
population" (same). What does raise it, in two forms: "Either some individuals in the population
must be consistent information producers and rely exclusively on asocial learning" or
"individuals must use social learning selectively and directly sample the environment through
their own asocial learning some of the time." (same); "It is precisely because individuals do not
use social learning indiscriminately and engage in asocial sampling of environments that social
learning is typically adaptive (Galef, 1995)." (same). One strategy is tied to a raised mean:
"A copy-when-asocial-learning-is-costly strategy also underlies Boyd and Richerson's (1995)
conclusion that social learning can increase the mean fitness of individuals in a population."
(LAL04, Note 2).

The two classes are "when" strategies and "who" strategies (LAL04, Introduction). *Copy when
uncertain*, from Boyd and Richerson: animals "would rely on their own experience when reasonably
certain which environment they were in, but would rely on social learning when the nature of the
environment was unclear." (When Strategies), with the evidence hedge "I know of no experimental
data that directly confirm Boyd and Richerson's (1988) assumption that animals copy because they
are uncertain" (same). *Copy when asocial learning is costly*: the trade-off is "acquiring
accurate but costly information versus less accurate but relatively cheap information." (same);
starlings "used public information concerning the foraging successes and failures of conspecifics
only when accurate information about patch quality was difficult or costly to acquire via
personal sampling alone." (same); monkeys learned socially "the means of opening the difficult
puzzle boxes, but not the easier ones" (same); humans "were found to imitate more as task
difficulty increased" (same). Caveat: "if the entire population is challenged by a novel problem,
perhaps because of a change in the environment, social learning may not be adaptive" (Note 3).
*Copy successful individuals*: "the latter being identified by cues such as health, wealth, or
reproductive success." (Who Strategies); "Theoretical analyses suggest that this can be an
effective strategy and typically leads to adaptive behavior" (same). Its named defect is credit
assignment: "it is not always clear which of a successful individual's many traits is the major
source of its success." (same); "Pop and film stars do not make their millions as a result of
their political views, yet they frequently exert an influence on the political beliefs and values
of their fans." (same); "this strategy may be favored by natural selection even though it may
sometimes allow neutral and maladaptive traits to hitchhike along with those traits that engender
success" (same). *Copy if better* is Schlag's: "individuals switch strategy if the returns of the
behavior adopted by the demonstrator exceed those of their own behavior (Schlag, 1998)." (same),
and its failure "in risky environments always copying all individuals that seem to be reaping
greater returns can lead the entire population to choose the alternative with the lowest expected
payoff." (same) `[secondary]` — Laland's report of SCH96/98. Proportional imitation, in his words:
"observers copy an individual that performed better than they did with a probability that is
proportional to how much better that individual performed." and "this version of the copy-if-
better strategy always leads the population to the expected payoff-maximizing action." (same)
`[secondary]`. He adds a conjecture about which is feasible for animals: "Conceivably, the ability
to implement Schlag's proportional imitation rule requires an accuracy of appraisal that is
typically absent in nonhuman primates" (same), and so predicts that *copy if dissatisfied* —
which "does not require individuals to assess the payoff to a demonstrator or to make any
judgments as to the relative profitability of alternative behavior patterns." (same) — "is likely
to be widespread in nature, whereas a copy-if-better strategy will probably be rare" (same).
On whether the copier understands: "The adoption of such strategies would not require that the
animals be aware that they are following a strategy, nor that they understand why such strategies
may work." (Introduction). On lost variety: "arbitrary and even maladaptive traditions may emerge
as Nash equilibria" (When Strategies); guppies "will swim an energetically costly long route to
feed when a short route is available, provided that conspecifics take the long but not the short
route." (same). The whole scheme is hedged: "The hierarchical scheme depicted in Figure 1 is
simplistic and speculative and is likely to be wrong in important respects" (Hierarchical
Control).

**The tournament (REN10).** Units: agents in a finite population, each with an inherited strategy
and a private repertoire of known behaviours with remembered payoffs; "The agents in our
simulations could not identify or communicate directly with each other, an assumption that
precluded the deployment of some model-based strategies present in the cultural evolution
literature (e.g. prestige bias 30)." (REN10, The tournament) — so there is no "copy the
successful" available. Three moves: INNOVATE, which "always returned accurate information about
the payoff of a randomly selected behavior previously unknown to the agent."; OBSERVE, which
"returned noisy information about the behavior and payoff currently being demonstrated in the
population by one or more other agents playing EXPLOIT." and which "always occurred with error,
such that the wrong behaviour or wrong payoff could be acquired."; and EXPLOIT, since "Agents
could only obtain a payoff by playing EXPLOIT." (all The tournament). The bandit: "the bandit had
100 arms, each representing a different behavior, and each with a distinct payoff drawn
independently from an exponential distribution." with payoffs changing at rate p_c per behaviour
per round. Costs equal by design: "We used a common currency for costs – time – and made each
possible move cost the same" (same). Death-birth: "Agents died with a constant probability of
1/50 per round"; reproduction probability "proportional to its mean lifetime payoff"; mutation:
"Offspring inherited their parent's strategy unless mutation occurred, in which case the
offspring was given a strategy randomly chosen from the others playing in that simulation."
(same). 104 entries, pairwise round-robin then a ten-strategy melee.

Result: "The strategy discountmachine (34) emerged as a convincing winner" (Results), and "both
discountmachine and the runner-up, intergeneration, relied virtually exclusively on OBSERVE as
their means to learn (Figure 3c–d), and at least 50% of the learning of all of the second stage
strategies was OBSERVE." (Results). "Even though INNOVATE cost no more than OBSERVE, the best
strategies relied almost entirely on social learning" (Results). The recoded control: "a version
of discountmachine recoded to learn only by INNOVATE – it came last" (Discussion). The stated
reason is a filter the copier does not have to apply itself: "social learning proved advantageous
because other agents were rational in demonstrating the behavior in their repertoire with the
highest payoff, thereby making adaptive information available for others to copy." (Discussion);
"inadvertently filtering information for copiers." (Abstract); the statistical version: "if one
observes an agent using the best of several behaviors that it knows about, then the expected
payoff of this behavior is much higher than the average payoff of all behaviors, which is the
expected return for innovating." (Discussion); and the sufficient condition: "Provided the copied
individuals themselves have selected the best behavior to perform from at least two possible
options, social learning will be adaptive." (Discussion). An ablation confirms the filter is the
cause: "This is confirmed by modified simulations wherein social learners could not benefit from
this filtering process, in which social learning performed poorly (Figure S12)." (Discussion).
The copier does not need to evaluate which mode to use: previous theory held it should, "but a
conclusion from our tournament is that this may not be necessary." (Discussion); nor does it need
payoff information: "This implies that social learning is of widespread utility even when it
provides no information about payoffs." (Results). Error made little difference: "Increasing the
probability and magnitude of the errors associated with social learning made virtually no
difference to the strategy rankings" (Results). What the winner actually did with the copied
material was discount it by age, eq. (1): w_exp = w(1 − p_est)^i + w̄_est(1 − (1 − p_est)^i),
"where w is the current payoff held in the agent's memory and acquired i rounds ago" (Results),
and "the winning strategy used a further weighting based on its estimate of pc, discounting older
social information more severely in more variable environments" (Results). Copying often yielded
nothing: "it failed to introduce new behaviour into an agent's repertoire in 53% of all the
OBSERVE moves in the first tournament phase, overwhelmingly because agents observed behaviors
they already knew." (Discussion). Too much learning hurt: "The proportion of moves that involved
learning of any kind had a negative effect, indicating that it was detrimental to invest too much
time in learning, since payoffs came only through EXPLOIT." (Results); "The data reveal a
surprisingly low optimum proportion of time spent learning" (Results). And winning was not the
same as being good to have around: "Strategies that did well were not, however, those that
maximized average individual fitness when fixed in a population." (Results); "we found a strong
inverse relationship between the mean fitness of individuals in populations containing only one
strategy and that strategy's performance in the tournament" (Results); "This illustrates the
parasitic effect of strategies that rely heavily on OBSERVE" (Results); "strategies using a
mixture of social and asocial learning are vulnerable to invasion by those using social learning
alone, which may result in a population with lower mean fitness." (Results). New behaviour entered
through copying error: "Modelling social learning errors in this way means new behavior can enter
the population without explicit innovation." (Discussion), and without it pure copiers failed:
"strategies relying exclusively on social learning were unable to maintain high individual
fitness when pcopyActWrong = 0" (Discussion) — though the ranking held when others innovated. The
result is said to cut against the mixed-equilibrium prediction: the tournament "challenges
existing theory, which predicts that evolution will inevitably lead to a stable equilibrium where
both social and asocial learning persist in a population (e.g. 6)." (Discussion). Hedge: "It
remains to be established to what extent our results will hold if these are introduced in future
tournaments" (Discussion).

**Copying a configuration without the reason (DER19).** Chains of five participants, one per
generation, who never meet: "Participants entered and left the room by two different doors to
prevent any form of direct interactions between participants." (DER19, Methods, Procedure). What
passed: "the last two configurations and associated scores of the previous participant in the
chain were provided to the next participant in the chain." (Methods, Experimental treatments) —
the part is fixed by rule, not chosen for being best. In the second treatment "participants
additionally received the previous participant's theory about the physical system." (same), with
"Participants could not transmit information about the performance of a specific configuration"
(same). Result: "The average wheel speed ... increased across generations ... while participants'
understanding did not" (Main text), from 123.6 m/h and understanding 4.60 at generation 1 to
145.7 m/h and 4.47 at generation 5, "an optimization of 71% after only four cultural generations."
(Main text). Transmitting the theory did not help: "these analyses do not provide substantial
support for the idea that the transmission of explicit causal theories affects wheel optimization
and individual understanding." (Main text); it narrowed search instead — "inheriting a theory
mostly constrained participants' exploration, and prevented them from noticing the effects of
relevant variables outside of the theory they received." (Main text), and skewed understanding:
"Inheriting an inertia-related theory increased their understanding of inertia, but decreased
their understanding of centre of mass; symmetrically ..." (Main text). "Most participants
actually produced incorrect or incomplete theories despite the relative simplicity of the
physical system." (Main text). The authors' summary: "the selective retention of improvements
gives rise to highly optimized solutions in the absence of explicit understanding about how these
solutions work." (Main text). Hedges: the canalising effect is "performance-neutral" only because
the problem has two dimensions — "For a many-dimensional problem, though, better understanding of
one dimension is unlikely to compensate for worse understanding of all the others." (Main text);
exploration was not blind — "participants did not randomly explore the parameter space." (Main
text).

## E. Partial transfer between units that both remain

**E1. One-way, outputs only: distillation (HVD15).** Teacher and student are different networks;
only the teacher's output distribution crosses, never its parameters. The paper rejects the
parameter view explicitly: "we tend to identify the knowledge in a trained model with the learned
parameter values and this makes it hard to see how we can change the form of the model but keep
the same knowledge" (HVD15, §1); its alternative is "a learned ... mapping from input vectors to
output vectors" (§1). What passes: "use the class probabilities produced by the cumbersome model
as "soft targets" for training the small model" (§1), at a raised temperature, q_i = exp(z_i/T)/
Σ_j exp(z_j/T) (eq. 1), where "T is a temperature that is normally set to 1. Using a higher value
for T produces a softer probability distribution over classes." (§2); afterwards "it uses a
temperature of 1." (§2). The information is in the *wrong* answers: "The relative probabilities of
incorrect answers tell us a lot about how the cumbersome model tends to generalize." (§1); "When
the soft targets have high entropy, they provide much more information per training case than
hard targets" (§1). True labels are mixed in at lower weight: "the best results were generally
obtained by using a condiderably lower weight on the second objective function" (§2, spelling as
in file; 0.5 in the speech experiment), with the gradient rescaling "it is important to multiply
them by T 2" (§2). Afterwards the student is a different, usually smaller, network that does not
quite match the teacher: MNIST teacher 67 errors, unregularised small net 146, distilled small net
"74 test errors" (§3); speech ensemble 61.1% frame accuracy vs distilled 60.8%, "More than 80% of
the improvement in frame classification accuracy achieved by using an ensemble of 10 models is
transferred to the distilled model" (§4.1). The sharpest result for this lane is what crosses
*without* being in the data: with every example of the digit 3 removed, "So from the perspective
of the distilled model, 3 is a mythical digit that it has never seen." (§3) — yet after correcting
only the class bias "the distilled model gets 98.6% of the test 3s correct despite never having
seen a 3 during training" (§3) (the bias was chosen to optimise test performance, as the paper
states). Also: knowledge about MNIST translations passed "even though the transfer set does not
contain any translations" (§3). Where the ensemble's variety came from: "The models are randomly
initialized with different initial parameter values and we find that this creates sufficient
diversity in the trained models" (§4.1). In the specialist system, weights *do* pass — "each
specialist model is initialized with the weights of the generalist model" (§5.2) — the subsets
being fixed once by "a clustering algorithm to the covariance matrix of the predictions of our
generalist model" (§5.3), and thereafter "all the specialists are trained completely
independently" (§5.5). The contrast drawn with mixtures of experts is exactly about avoiding a
comparison: there "the gating network needs to compare the performance of different experts on the
same example to know how to revise its assignment probabilities" (§7). No score comparison selects
the direction of distillation; the teacher is nominated in advance.

**E2. Two-way, both remain, no teacher: deep mutual learning (DML18).** "an ensemble of students
learn collaboratively and teach each other throughout the training process" (DML18, Abstract);
"in mutual learning we start with a pool of untrained students" (§1); "Initialize: Models Θ1 and
Θ2 to different initial conditions." (Algorithm 1). Each loss is its own supervised term plus a
KL term pulling it toward the other: L_Θ1 = L_C1 + D_KL(p2‖p1) (eq. 4), L_Θ2 = L_C2 + D_KL(p1‖p2)
(eq. 5); in words, "each network learns both to correctly predict the true label of training
instances (supervised loss LC) as well as to match the probability estimate of its peer (KL
mimicry loss)" (§2.1). Only probability vectors cross: "we use another peer network Θ2 to provide
training experience in the form of its posterior probability p2" (§2.1); in the distributed
version, "passing the small probability vectors between devices" (§2.3). Every mini-batch:
"The mutual learning strategy is performed in each mini-batch based model update step and
throughout the whole training process." (§2.2); "At each iteration, we compute the predictions of
the two models and update both networks' parameters according to the predictions of the other."
(§2.2). **There is no grade and no selection of who teaches whom** — matching is unconditional,
from step one, whatever the relative accuracy. Both end better than alone: "each student in such a
peer-teaching based scenario learns significantly better than when learning alone in a
conventional supervised learning scenario" (§1); "The networks with smaller capacity (ResNet-32
and MobileNet) generally benefit more from DML." (§3.2); and the bigger learns from the smaller:
"Although WRN-28-10 is a much larger network than MobileNet or ResNet-32 (Table 1) it still
benefits from being trained together with a smaller peer." (§3.2) — WRN 78.69 → 80.28 paired with
a MobileNet, the MobileNet 73.65 → 77.39. Against one-way distillation from a pre-trained teacher,
mutual learning did better on every pair reported, and in one case one-way distillation between
equals *hurt*: "using the same network as teacher in model distillation actually makes the student
worse than independent learning (the last row 1 distills 2 (45.16) vs. Net 2 Independent (46.07))"
(§3.4). Why it does not become an echo chamber, in the paper's words: "Each student is primarily
directed by a conventional supervised learning loss, which means that their performance generally
increases and they cannot drift arbitrarily into groupthink as a cohort." (§1), and it names the
worry itself: "Why does it converge to a good solution rather than being hamstrung by groupthink
as 'the blind lead the blind'." (§1). Where the extra information sits: "since each network starts
from a different initial condition, their estimates of the probabilities of the next most likely
classes vary" (§1); "It is these secondary quantities that provide the extra information in
distillation [7] as well as mutual learning." (§1). Mechanism offered, hedged: matching raises
posterior entropy, which "helps them to converge to a more robust (flatter) minima" (§1), and
"rather than helping to find a better (deeper) minima of training loss, DML appears to be helping
us to find a wider/more robust minima that generalises better to test data" (§3.6); measured mean
entropy 1.7099 (DML) vs 0.2602 (independent) (§3.6). Cost in variety, stated by the authors:
"our mutual learning approach reduces diversity in the sense that all students become somewhat
more similar by learning to mimic each other" (§1, Related Work), with "our goal is not
necessarily to produce a diverse ensemble" (same). The ablation that matters here: matching the
*ensemble average* of the peers instead of the peers individually is **worse** — "One might
reasonably expect this approach to be better." (§3.6) but "In practice the results of ensemble
rather than peer teaching are worse" (§3.6), because "the ensemble target is much more sharply
peaked on the true label than the peer targets" (§3.6); generally, "while the noise-averaging
property of ensembling is effective for making a correct prediction, it is actually detrimental to
providing a teaching signal where the secondary class probabilities are the salient cue" (§3.6).
Whether the networks end up identical functions is not measured.

**E3. Islands and migration (HA20, IM12).** "The parallel island (or multi-population) model is a
PGA that manages several sub-populations in separate islands, and executes the GA procedure in
each island in parallel over different set of solutions." (HA20, §2.3); "The decentralized
populations are evolved separately and information of solutions in each island are exchanged at
certain moments of evolution. This exchange of solutions is called a migration." (same). What
moves is a copy: "The migration moves or exchanges (usually a copy of) solutions of each island to
other ones depending on the topology of islands." (same). The four dials: "Several topologies have
been proposed, for example, ring, hypercube, mesh, random, and fully connect." (same), with "The
topology affects how migrated solutions are propagated to other islands and thus global
convergence to the optimum." (same); and "The migration frequency determines the interval of the
migration, while the selection/replacement strategies determine which solutions of each island are
selected as the migrants or replaced with the migrants from other islands." (same). Practice, over
the 20 most-cited papers surveyed: "Most papers employs full connected topology" (§4.1); "four
papers employs the best solution to be migrated, while for the replacement strategy, three papers
employs the worst solution to be replaced with migrated solutions" (§4.1) — i.e. best-scoring
copy replaces worst-scoring resident; some migrate every generation, one uses "wall-clock time as
the migration frequency" (§4.1), one triggers on stagnation ("decides the migration if there are
no improvement in all of the islands", §4.1). Variants that invert or rank: one scheme sends the
worst individual, "unlike the classical island models generally select best individuals" (§4.1);
the 'Golden Ball' scheme makes exchange rank-dependent, "teams with higher rank can get good
player (solution) from ones with lower rank, in particular ith ranked team can get ith best player
from ith worst team" (§4.1), so that "there exists hierarchy of islands depends on assigned
solutions and migration is performed nonuniformly." (§4.1). On variety, the survey offers only
this: "to increase the diversity of solutions or to promote the convergence speed, heterogeneous
policies and/or dynamic configurations can be employed" (§2.3), where "each island has different
strategies, for example, different population size, and/or different probability of genetic
operators" (§2.3), whose stated effect is that "optimization behavior of each island is differ
from each other, which contributes to increase the diversity of solutions" (§2.3). It gives no
result on migration rate versus diversity, and the term "premature convergence" does not occur in
the file. Its own verdict on the field: "most researchers are going for applications of PGAs, and
not for their fundamentals" (§5).

IM12 is the Markov treatment. "we propose a mathematical framework describing a wide class of
island-like strategies as a stationary Markov chain" (IM12, Abstract), with "An original and
crucial feature of the framework we propose is the mechanism of inter-deme agent operation
synchronization." (Abstract) and the gap claim "dynamics of Island Models (IMs) for finite
populations has not been proposed yet" (§1.1). **The state** is the tuple of all islands'
compositions: X = X_μ1 × ... × X_μs (eq. 8), and "Instances x = (x1, . . . , xs) ∈ X will be
called states of the island model" (§3), each coordinate a frequency vector over the finite
genetic universum. Individual identity, age and history are not in the state. **One step** is one
of two things, chosen by a master agent with a state-dependent probability: "The master agent
makes a decision on which type of state changes should be performed, with a certain probability
at the current moment (population processing or migration)" (§1.3); the local step is "executing
nstepi genetic epochs concurrently by each i-th island." (§6.2), giving
τ_loc(x,y) = Π_i ((Q^i)^{nstep_i})_{x^i y^i} (eqs. 26, 28); the migration step gives
τ_migr(x,y) = Π_i τ^i_cs+m(x, y^i) (eq. 29); and the whole transition is
τ(x,y) = p_migr(x)·τ_migr(x,y) + (1 − p_migr(x))·τ_loc(x,y) (Observation 10). Scope: "Every local
action changes only the state of the island where it is performed. The global action depends on
and can change the state of at least two islands." (§1.3). The donor is not depleted: "Creating
the migrant Ej consists in cloning selected individuals from P j (deterministically or randomly),
so the source population is not changed after this operation." (§4). Arrivals do not overwrite
chosen residents; they are pooled and selected from: "The general immigration policy on each
island i = 1, . . . , s consists in performing a common selection from the native population
together with all incoming migrants W i." (§4.3), with the pooled frequency vector
x^{W^i} = (1/(1 + K_i k_i))(x^i + k_i Σ_{j∈I_i} e^j) (eq. 15). The example emigration rule sends
the best: "the migrant is composed of clones of one of the best fitted individuals in the
population" (§4.1). An island that receives nobody just steps locally (§5). **Absorbing states:**
the term is not used, and the only condition in the theorem is positive mixing. "If all mixing
operators are strictly positive" then "the Markov chain associated with the island model is
regular (i.e., ergodic in the stronger sense)" (Theorem 1), where ergodic means "irreducible,
i.e., if all states of the chain communicate" (§6.4). Then "The probability of reaching an
arbitrary state y ∈ X from the arbitrary previous one x ∈ X in a single step is also strictly
positive." (Proof of Theorem 1), so nothing is absorbing: "The ergodicity guarantees that the
island model can reach any state from the space X in a finite number of steps." and in particular
"it can reach all states representing populations containing local extrema" (Remark 1), and the
limit measure "does not depend on the starting state x ∈ X and is strictly positive" (Corollary
1). For a simple GA on each island this reduces to a mutation condition: Theorem 1 and Corollary 1
hold "when the mutation rate (the probability of changing any arbitrary bit in each genotype) is
strictly positive" (Observation 11). The zero-mutation case is not treated. Migration settings do
not enter the ergodicity condition at all; only positivity of mixing does. Why islands in the
first place, as the paper reports it: allopatric speciation, "which helps to increase the
population diversity and allows achieving a reasonable balance between exploration and
exploitation by means of population decomposition and migration" (§1.1) `[secondary]`, citing
others. No diversity measure is defined, no comparison with and without migration is made, and
the paper reports cited results in both directions: Cantú-Paz "proved that parallel genetic
algorithms reach solutions of the same quality as single-deme genetic algorithms, though much
faster" (§1.2) `[secondary]` and Whitley et al., of whom "Their results are discouraging for
parallel evolutionary algorithms." (§1.2) `[secondary]`, with the caution "these results should
not be generalized to all problems" (§1.2). Why the synchronisation is imposed: "A more relaxed
synchronization scheme is possible to be constructed (based on, e.g., message queues), though it
would be very hard to model it as a single Markov chain." (§1.3).

**E4. Keeping elites distinct by construction: MAP-Elites (MAP15).** "It creates a map of
high-performing solutions at each point in a space defined by dimensions of variation that a user
gets to choose." (MAP15, Abstract). The user picks both the score, "a performance measure f (x)
that evaluates a solution x" (§3), and the axes, "N dimensions of variation of interest that
define a feature space of interest to the user." (§3). One slot per cell: "(if multiple genomes
map to the same cell, the highest-performing one per cell is retained)" (§3). The step: "A cell in
the map is randomly chosen and the genome in that cell produces an offspring via mutation and/or
crossover." (§3); then "the offspring is placed in the cell if the cell is empty or if the
offspring is higher-performing than the current occupant of the cell, in which case that occupant
is discarded" (§3). The comparison is strictly local: "In the default version of MAP-Elites,
organisms only compete with the organism (the current occupant) in their cell, so the range of
features they compete with is fixed." (§4), and "MAP-Elites is better at recognizing and keeping
any improvement to fitness in any region of the space, no matter how the performance of that cell
compares to other cells." (§4). Parents are drawn uniformly over filled cells, not by score:
"MAP-Elites, in contrast, produces offspring by uniformly sampling from the existing archive, such
that the only thing that changes over time is the number of cells that are filled and their
performance." (§4). Hence distinctness is structural: "in MAP-Elites each member of the population
is by definition diverse, at least according to the dimensions of the feature space" (§3), and
"MAP-Elites does away with the archive vs. population distinction by having only an archive."
(§4). The comparison is black-box: the algorithm is "armed only with the ability to determine the
performance of a solution, but without access to the evaluation function that determines that
performance" (§1). Nothing passes between distinct elites except by mutation of a sampled one, and
the displaced occupant keeps nothing. Reported against plain optimisers: on the retina domain
"MAP-Elites scores significantly higher (p < 1×10−7) than the three control algorithms on all four
criteria" (§6.1); why the plain EA covers less, "the latter tends to allocate new individuals as
offspring of the highest-performing organisms found so far, focusing search narrowly at the
expense of exploring the feature space" (§6.1); and on soft robots "It has significantly higher
reliability and coverage (p < 0.002)" (§6.2) but on the best single solution "there is no
significant difference between it and the other treatments (p > 0.05)" (§6.2), and a negative
result: "MAP-Elites is significantly worse at precision than the two control algorithms
(p < 0.01)." (§6.2). Cross-cell help ("stepping stones") is claimed and partly measured: "The
search for a solution in any single cell is aided by the simultaneous search for solutions in
other cells." (§1); "lineages frequently traverse long paths through many different regions of the
map" (§6.1), yet direct parents are mostly nearby — "None of the organisms we randomly sampled
were produced by a parent more than halfway across the feature map." (§6.1) — with the hedged
conclusion that doing so "may provide stepping stones to high-performing solutions in a region
that may not have been discovered had search been trying to increase performance by searching only
in that region" (§6.1). Stated limits: the niche set is fixed, so "it does not allow the addition
of new types of cells over time that did not exist in the original feature space. It thus, by
definition, cannot exhibit open-ended evolution." (§7); diversity exists only along the user's
dimensions; and the data are preliminary — "Because of the preliminary nature of the experimental
data, we do not wish for readers at this point to conclude anything for certain yet about
MAP-Elites' empirical performance" (§7). Of the untested variants, one is "Storing more than one
genome per feature cell to promote diversity" (§8), and of biasing which cells reproduce, "In
preliminary experiments, such biases did not perform better than the default MAP-Elites." (§8).

## F. Transfer in which both cells survive: conjugation (VIR20, SM17)

**The two cells, and the absence of any comparison.** "Bacterial conjugation, also referred to as
bacterial sex, is a major horizontal gene transfer mechanism through which DNA is transferred from
a donor to a recipient bacterium by direct contact." (VIR20, Abstract), by "the unidirectional
transfer of DNA" (§1). The cells stay two cells joined by contact: "when contact is established
with a recipient, pilus retraction draws the cells together, resulting in the formation of a
mating pair" (§2.2.2). Neither paper compares donor and recipient on any score, and neither
selects a recipient for being worse; this is **not addressed** in either. What exists instead is
blind probing — "donor cells produce flexible pili that continuously undergo cycles of extension
and retracting, thereby probing the surroundings, regardless of the absence or presence of
recipient cells" (§2.2.2) — with contact as the bottleneck: "The ability of the pilus to establish
contact between donor and recipient cells can be considered the first rate-limiting step in the
conjugation process and a key determinant of plasmid host range specificity." (§2.2.3). Receptor
recognition is plasmid-specific but conditional: "OmpA or LPS receptor factors cannot be
considered strictly essential to F conjugation since their mutation only decreases transfer
efficiency by 2–3 log." (§2.2.3), and the dependence disappears on solid media. Two large screens
found no recipient factor at all for broad-host-range plasmids: "Large-scale mutant screening
using the E. coli Keio collection or random E. coli insertion mutant library failed to identify
recipient mutants that affect the transfer of the plasmids RP4 [95] or R388 [96]." (§2.2.3), so
"these findings strongly suggest that plasmid transfer does not require any specific factors or
active mechanisms on the recipient side" (§2.2.3); one alternative model has nothing chosen at
all — "a "shoot and pump" conjugation model envisages that the type IV secretion apparatus could
act like a syringe that is able to inject DNA into any kind of membrane, using the pilus as a
needle" (§2.2.3).

**What passes: a part, and which part is fixed by geometry, not chosen.** One strand plus a bound
protein: "the circular ssDNA conjugative plasmid is converted into dsDNA by Rolling Circle
Replication (RCR) in the donor, while the linearized T-strand DNA bound to TraI at the 5′ end is
transferred into the recipient cell through the conjugative pore" (§2.3), and "the relaxase that
initiates the nicking reaction is transferred together with the T-strand" (§2.4). Which part goes
first is positional: "The leading region of conjugative plasmids is the first to be transferred
into the recipient cell during conjugation" (§3.3.1), "with a size of 13 kb and a location that is
directly adjacent to the oriT" (§3.3.1).

**What the donor keeps.** Everything: the two strands are replicated in different cells. "One
major aspect of conjugation-associated RCR is that replication of the two ssDNA strands occurs in
different cells, i.e., the leading strand is replicated in the donor, while the T-strand (lagging
strand) is transferred and replicated in the recipient cell" (§2.4). The paper never describes the
donor losing anything.

**How often, and what throttles it.** "It is observed that tra genes are normally repressed,
presumably to avoid the fitness cost that would be associated with their constitutive expression"
(§2.1.1); "Regulating the expression of transfer genes is the chief strategy used to modulate the
transfer efficiency of conjugative plasmids." (§2.1.1). The named system is post-transcriptional
antisense repression of traJ by FinOP, plus host H-NS silencing which makes the rate growth-phase
dependent: "maximum in the exponential phase, reduced in the mid-exponential phase, and mostly
abolished in the stationary phase" (§2.1.1). Mutants that break the brake are "superspreaders":
inactivating one locus gave "20-fold enhancement of the transfer efficiency" (§2.1.2), a
transposon insertion "increases the transfer efficiency by 50–100-fold" (§2.1.2), with "The
mechanism by which the inactivation of the Tir protein enhances transfer efficiency remains to be
elucidated." (§2.1.2).

**Refusal: exclusion is owned by the plasmid, not the host.** "conjugative plasmids often carry
immunity (or exclusion) gene systems" and "These immunity systems limit the ability of
plasmid-carrying cells to serve as a recipient for the same plasmid" (§3.5). Two levels: "TraT
production inhibits the formation of stable mating aggregates, presumably by interfering with the
interaction between the pilus and recipient surface receptors." (§3.5), competing with the donor's
own stabiliser — "TraT interacts with OmpA, further suggesting that it could compete with TraN,
which is key to mating pair stabilization" (§3.5); and "TraS is an inner membrane protein, the
production of which only slightly reduced the aggregation of mating populations but reduced DNA
transfer frequencies by 100–200-fold." (§3.5), acting later: "TraS acts by preventing DNA transfer
when stable mating aggregates have already formed" (§3.5). The stated reason: "Preventing
self-mating by surface exclusion is thought to avoid the metabolic cost and potential cell death
associated with repeated plasmid transfer but also to be important for plasmid stability and
evolution" (§3.5). Crucially, the capacity to give and the refusal to receive arrive together:
"Like other tra genes, traS and traT expression is controlled by TraJ, implying that
transconjugant cells concomitantly acquire plasmid transfer ability and immunity to self-transfer
during the phenotypic conversion." (§3.5).

**The recipient's own defences, and the counter-measures.** "The newly acquired ssDNA conjugative
plasmid might be considered as foreign DNA, against which host bacteria have developed defense
mechanisms, such as restriction modification, exonucleases, and recombination system or adaptive
immunity, such as the CRISPR-Cas system" (§3.2) — RM "found in 90% of sequenced bacterial
genomes" (§3.2), CRISPR in "~45%" of bacteria (§3.2). The arriving element carries anti-defences:
ArdA and ArdB "directly inhibit the REase (Restriction Endonuclease) by mimic DNA sequences"
(§3.2); ArdC "protects the transferred T-strand by transiently blocking the restriction sites"
(§3.2); anti-CRISPR loci "prevent exogenous DNA nicking mediated by the Cas9 enzyme in vivo."
(§3.2). The single strand itself alarms the recipient: "In the recipient cell, the presence of
abnormal amounts of ssDNA, usually associated with DNA damage, results in the induction of the SOS
response" (§3.3.2), which "triggers the induction of the division inhibitor SulA, resulting in
cell filamentation and potentially the death of the transconjugant cell." (§3.3.2); the plasmid
carries PsiB against this, whose depletion "has mild effects on the efficiency of conjugation but
increases the host SOS response by up to six-fold" (§3.3.2). Leading-region genes fire within
minutes and only in the new host: "plasmid ssb (ssbP) and psiB genes are expressed early upon
entry of the plasmid into the recipient bacteria but not in the donor cells" (§3.3.1), with
"expression of the psiB and ardA genes of the IncI1 plasmid begins 5 min after transfer
initiation" (§3.3.1).

**What each is afterwards.** The donor is still a donor. The recipient becomes something new that
can itself give: "The expression of genes carried by the newly acquired genetic element results in
the phenotypic conversion of the recipient cell into a transconjugant that exhibits additional
metabolic properties" (§3.5), and "The expression of plasmid genes involved in DNA transfer
converts the transconjugant into a new donor that is able to further transfer the plasmid to the
population, thus accounting for the exponential rate of conjugative plasmid dissemination" (§3.5).
Whether it keeps it depends on two further mechanisms: "Maintenance of the newly acquired dsDNA
conjugative plasmid in the recipient cell lineage depends on two main active mechanisms: plasmid
replication and segregation of the plasmid copies into daughter cells over generations." (§3.4).
Host range is set not by transfer but by replication: "host range restriction was attributed to
the plasmid's inability to replicate in the recipient bacteria rather than to the inefficiency of
plasmid transfer per se" (§3.4).

**Cost to the recipient (SM17).** "Infection by a plasmid usually entails a fitness cost that
reduces the reproductive rate of the host bacterium" (SM17, Dissecting...), "manifesting as a
reduced growth rate and weakened competitiveness of plasmid-bearing strains under conditions that
do not select for plasmid-encoded genes" (Introduction), and "This fitness cost plays a key role
in the population biology of plasmids by generating selection against plasmid-carrying strains."
(Dissecting...). Sources, in the paper's order: arrival itself — "the plasmid enters the new cell
as single-stranded DNA (32), producing a transient activation of the SOS response (33)."
(Plasmid Reception), plus "a transient transcriptional overshooting of plasmid genes regulated by
negative feedback loops" (same), so that "Until the plasmid-encoded transcriptional repressors are
expressed in the recipient cell, expensive plasmid functions such as conjugation will be
derepressed, producing a transient elevation in the fitness cost produced by the plasmid." (same)
— with the trade named: "the transient overexpression of conjugative genes helps the plasmid to
rapidly spread horizontally in a bacterial population with available recipient cells" (same);
integration, which "can disrupt protein coding or regulatory regions" (Plasmid Integration); *not*
replication — "It is therefore widely accepted that the main fitness cost associated with plasmids
comes not from replication but from downstream events such as expression of plasmid genes"
(Plasmid Replication); conjugation machinery itself, "energetically expensive (it requires three
plasmid-encoded ATPases [58])" (Conjugation), and carrying it opens a door: "Certain phages use
the conjugative T4SS as an attachment site for invading the bacterial cell (66, 67)."
(Conjugation); and above all expression — "The main biosynthetic burden associated with plasmid
carriage is likely the expression of plasmid-encoded genes." (Expression...), chiefly translation,
where "the principal source of translation-associated cost is thought to be the imbalance between
codon usage by the foreign genes and the available tRNA pool in the recipient bacterium"
(Expression...). Hence a selection effect on what can be transferred at all: "it is well
established that highly expressed genes are less likely to be transferred horizontally (70, 71)"
(Expression...), and a fit condition: "transferability is decreased by a lack of recipient cell
proteins that physiologically couple with the acquired proteins, because the acquired protein is
not in a hospitable metabolic context" (Effects...). The arriving material's effects cannot be
predicted: "Plasmids bring new proteins to the host bacteria, and the potential effects of these
proteins on bacterial physiology are impossible to predict." (Effects...), and interactions
between elements are usually bad by construction: "Accidental interactions are a more likely
explanation for costly interactions, because HGT brings together genes with different evolutionary
histories, and interactions are unlikely to be mutually beneficial through chance alone."
(Fitness Effects...). The puzzle is named: "any beneficial gene carried by the plasmid could
eventually move to the chromosome (12), making it difficult to understand why plasmids persist
(the "plasmid paradox")." (Introduction). Two answers are reported, both hedged. Horizontal rate:
"These studies established the "existence conditions" for plasmids, which in general involved a
relatively high rate of horizontal spread by conjugation, especially when plasmids acted as pure
genetic parasites" (Introduction). Compensation later: "even if plasmids produce a cost when they
first arrive in a new bacterial host, this cost could be alleviated over time through compensatory
mutations in the plasmid and/or the host chromosome" (Introduction), with the standing caveat
"Although this fitness reduction can be alleviated over time through compensatory evolution, the
initial cost associated with plasmid carriage is the main constraint" (Abstract). Where the
compensating mutations sat, in the named cases: chromosomal regulatory genes gacA/gacS
(Expression...); "the cost of an IncP-1b minireplicon is compensated by mutations in chromosomal
helicases in Pseudomonas moraviensis (26) and by mutations in the helicase-binding domain of the
plasmid Rep protein in Shewanella oneidensis (90)" (Effects...) — one on each side; and an
accessory helicase whose "inactivation of which fully compensates the cost of the plasmid"
(Effects...). The cost is not a property of the travelling thing: the Vogwill–MacLean
meta-analysis of "49 plasmids examined in 16 studies" found "that the same plasmid generally has a
very different fitness cost in different hosts", concluding "These results highlight the
impossibility of using the fitness cost of a plasmid measured in one bacterial host to predict the
effects of the same plasmid in other bacterial clones." (High-Throughput Approaches)
`[secondary]`. Standing hedge: "However, the molecular mechanisms underlying plasmid fitness cost
remain poorly understood." (Abstract).

**Where scoring does appear in VIR20: after the transfer, not before.** The review's clearest
negative result: "Two studies instead support that antibiotics primarily act through the
differential selection of the donor, recipient, and transconjugant once gene transfer has
occurred, rather than stimulating conjugation per se" (§4.4); "Nolivos et al. showed that the
transfer frequency of an F plasmid harboring the gene for tetracycline resistance was not
increased by the presence of tetracycline." (§4.4); "Lopatkin et al. also demonstrated that
antibiotics from six major classes had no effect on the conjugation efficiency of plasmids from
five different incompatibility groups." (§4.4); hence "antibiotics may act only as post-transfer
selection drivers, favoring the growth of transconjugants over recipients." (§4.4). Spread is also
limited by space, not by any judgement: "many studies at the single-cell level have reported
limited plasmid propagation inside a preformed established biofilm beyond the contact zone between
the donors and recipients" (§4.1); "transconjugants appeared at the top surface of the biofilm but
not in the deeper layers" (§4.2); "It has been proposed that transfer can only be efficient over a
short period between metabolically active cells growing at the donor–recipient interface" (§4.2);
and "it was shown that plasmid invasion stops in non-dividing cells" (§4.2).

## G. The Markov-chain view, assembled `[mine]` (the quoted material is in A-F)

| Source | State | One step | Absorbing? | What prevents collapse |
|---|---|---|---|---|
| TNP06 pairwise comparison | one integer j, the number of cooperators, 0..N | pick two at random, compare payoffs, replace with Fermi probability | yes: j = 0 and j = N; "the only stable evolutionary outcome corresponds to all indi-" "viduals sharing a common trait." | nothing, in the model as given: "in the" "absence of mutations". Finite β only slows it and lets the worse one win sometimes; an interior fixed point of the deterministic limit survives only as arbitrarily long fixation time |
| TCH05 local update | i, the number of A individuals (two coupled numbers for two populations) | one random individual compares with another and switches with probability linear in the gap | yes, stated: "the" "states i = 0 and i = N are absorbing." The diffusion term vanishes at both ends | nothing in the model; the noise is multiplicative and "leaves the absorbing nature of the boundaries unaffected" |
| SCH96 proportional imitation | the state s ∈ A^W, i.e. which action each of N individuals plays (reduced to the share vector p) | every individual samples one other and switches with probability σ(y − x) if y > x | the all-one-action states are absorbing for an imitating rule: nothing can introduce an action nobody plays, so the long run is "actions achieving maximal expected payoff among those that were initially present" | nothing inside the rule; the rule is imitating *by necessity* (Lemma 1), so variety can only be lost. Which action wins is not certain for a finite N; the replicator approximation holds "in the short run" |
| IM12 island model | the tuple of all islands' population compositions, X = X_μ1 × ... × X_μs (eq. 8) | with probability p_migr(x) a migration step, else n_step local genetic epochs per island, in parallel | no: under strictly positive mixing every state reaches every state in one step with positive probability; the invariant measure is "strictly positive" | strictly positive mixing — for a simple GA, "the mutation rate ... is strictly positive" (Observation 11). Migration settings do not enter the condition |
| PBT17 | not given by the paper (no state space, no transition matrix) | ready → exploit (copy one donor whole) → explore (perturb hyperparameters) | the paper's nearest statement: "the number of original agents can only decrease over time" — lineage, not state, and one ancestor was observed to take over | explore on hyperparameters only, plus independent gradient steps; weights are never perturbed or resampled, and no mechanism restores a lost lineage |
| REN10 | the population's agents (strategy, repertoire, memory) | one round: each agent plays INNOVATE, OBSERVE or EXPLOIT; each behaviour's payoff changes with probability p_c; each agent dies with probability 1/50 | not discussed | mutation to "a strategy randomly chosen from the others playing in that simulation", plus copying error, which "means new behavior can enter the population without explicit innovation" |
| MAP15 | the pair of maps (performance per cell, genome per cell) | pick a filled cell uniformly, mutate its elite, place the child in *its own* cell if better | not discussed; cells never touched keep their elite indefinitely | the structure itself: one slot per cell, replacement only within a cell, uniform parent choice. But the cell set is fixed, so it "cannot exhibit open-ended evolution" |

**Credit assignment for what to copy — what the sources say.** None of the sources read here
offers a method for finding *which part* of a better-scoring peer caused the score. What they say
instead, in four distinct registers:
1. It is not needed, if the sender filters: REN10's whole explanation is that the demonstrator,
   not the copier, did the selecting — "other agents were rational in demonstrating the behavior
   in their repertoire with the highest payoff, thereby making adaptive information available for
   others to copy" (Discussion), and the sufficient condition is only that it chose "from at least
   two possible options".
2. It is not needed, if retention is selective: DER19 — "the selective retention of improvements
   gives rise to highly optimized solutions in the absence of explicit understanding about how
   these solutions work." (Main text); and transmitting the explanation *narrowed* search without
   helping performance.
3. It is a known defect of copying the successful: LAL04 — "it is not always clear which of a
   successful individual's many traits is the major source of its success." (Who Strategies), with
   hitchhiking of neutral and maladaptive traits as the stated price.
4. It is displaced, not solved, in the built systems: PBT17 copies the whole state and reports
   that luck propagates with it; its only separation of causes is the weights-vs-hyperparameters
   ablation. FIRE21 replaces the compared quantity (improvement rate rather than level) and
   separates the channels (weights parent → child, hyperparameters child → evaluator) while
   holding hyperparameters similar so that the comparison means something: "we restrict our method
   to comparing networks that are training with similar hyperparameters" (§5). HVD15 moves the
   whole input-output mapping rather than any part. DML18 conditions on nothing at all. SCH96
   proves that the copier *cannot* safely use anything but the pair of realised payoffs, and that
   using them in the obvious way ("imitate if better") fails because a realised payoff "can not
   distin-" "guish between lucky payoffs and certain payoffs" (§6).

---

# Part II. Beside his words

Set beside, not tested against. Every line in this part is `[mine]`: the choice of what to set
beside what is mine, and no source makes it.

**"Yes I would say that they always stay two. Which is not to say that each individual expression
doesn't mutate and evolve"** (2026-11-27)

- `[mine]` Sources read here in which an encounter leaves two units and changes only one of them:
  the pairwise comparison process, where one of the two chosen individuals may switch strategy and
  the other is untouched (TNP06, TCH05); the proportional imitation rule, where the observer may
  switch and the observed never does (SCH96); PBT's exploit, where the receiver's state is
  overwritten and "another member of the population may elect to restore its weights from the
  checkpoint of another population member" leaves the donor still training (PBT17, App. A.1);
  island migration, where the migrant is a clone and "the source population is not changed after
  this operation" (IM12, §4); conjugation, where the donor restores its copy by replicating the
  strand it kept (VIR20, §2.4).
- `[mine]` Sources in which both of the two change in the same encounter: deep mutual learning,
  where each network's loss contains a term pulling it toward the other and both are updated every
  mini-batch (DML18, §2.2).
- `[mine]` Sources in which neither of the two changes and a third unit carries the result: FIRE
  PBT's evaluator workers, which copy weights from one member and hyperparameters from another,
  train, and only then hand weights on (FIRE21, §3).
- `[mine]` Sources in which staying two is a stated design choice rather than an outcome:
  FIRE PBT's disjoint sub-populations, where "What distinguishes sub-populations from one another
  is the fitness function they use." (§3); MAP-Elites' one-elite-per-cell, where "each member of
  the population is by definition diverse, at least according to the dimensions of the feature
  space" (§3); heterogeneous islands, where "each island has different strategies" (HA20, §2.3).

**"I really love the idea being prediction of something else, something that is unbeknownst to
either expression, and both expressions must predict the thing on their own terms. This makes each
simulation gradable so to speak"** (lean, not settled)

- `[mine]` Sources read here in which both units are scored on something neither can see: SCH96's
  multi-armed bandit, where expected payoffs are unknown and "an individual is not able to
  condition her behavior on expected payoffs but must base her decision on realized payoffs" (§7);
  REN10's hundred-armed restless bandit, where a payoff is known only for behaviours in one's own
  repertoire and OBSERVE returns a noisy figure; MAP-Elites' black-box setting, "armed only with
  the ability to determine the performance of a solution, but without access to the evaluation
  function that determines that performance" (§1); DER19's wheel, where "The time required for the
  wheel to cover the track depends on just two variables" and participants' understanding did not
  improve across five generations.
- `[mine]` Sources in which the two are scored on different things on purpose: FIRE PBT, where one
  sub-population is scored on the raw objective and the others on rate of improvement under the
  next sub-population's hyperparameters (§3).
- `[mine]` Sources in which the graded quantity is explicitly not the trained objective: PBT17,
  where "the eval function does not need to be differentiable, nor does it need to be the same as
  the function used to compute the iterative updates" (§3), hedged "(although they ought to be
  correlated)".
- `[mine]` What the sources say a realised score does *not* tell you: SCH96, that it "can not
  distin-" "guish between lucky payoffs and certain payoffs" (§6), which is why 'imitate if
  better' is not improving; PBT17, that agents "which are lucky in environment exploration are
  quickly propagated to more workers" (§4.1.2); FIRE21, that a score level rewards whatever helps
  immediately — "decaying the learning rate during training often results in an immediate boost in
  performance" (§1) — at the cost of the long run.
- `[mine]` Sources in which something that was never in the data crossed anyway: HVD15's omitted
  digit, "So from the perspective of the distilled model, 3 is a mythical digit that it has never
  seen." (§3), and after a bias correction the student gets "98.6% of the test 3s correct"; and
  MNIST translations, passed "even though the transfer set does not contain any translations"
  (§3).
- `[mine]` Sources in which the grade arrives after the transfer, not before: VIR20, where
  antibiotics "may act only as post-transfer selection drivers" (§4.4) and raise no transfer rate;
  SM17, where the cost of what arrived is settled by selection afterwards and "the same plasmid
  generally has a very different fitness cost in different hosts" (High-Throughput Approaches).

**"Deep intuition is that the winner should maybe get a tag, or maybe be able to acquire certain
constituent parts of the loser, idk. Maybe both/neither. Idk"** (2026-11-27)

- `[mine]` In every source read here where a score decides a transfer, the movement is the other
  way round: the *worse*-scoring unit takes from the better. PBT17: "If the current agent is in the
  bottom 20% of the population, we sample another agent uniformly from the top 20% of the
  population, and copy its weights and hyperparameters." (§4.1.1). SCH96: the observer switches to
  the observed's action only "if y > x". TNP06/TCH05: the comparison decides whether the worse one
  adopts the better one's strategy. HA20: "three papers employs the worst solution to be replaced
  with migrated solutions" (§4.1). MAP15: the higher-performing newcomer displaces the cell's
  occupant, which is discarded, and nothing of it is kept.
- `[mine]` One source read here inverts it deliberately: a scheme in which the worst individual is
  the one sent, "unlike the classical island models generally select best individuals" (HA20,
  §4.1); and one makes the exchange rank-dependent in both directions — "ith ranked team can get
  ith best player from ith worst team" (HA20, §4.1).
- `[mine]` Sources in which no score decides who gives: DML18, where matching is unconditional
  from the first step; HVD15, where the teacher is nominated in advance; MAP15, where parents are
  "produces offspring by uniformly sampling from the existing archive" (§4); VIR20, where the donor probes "regardless
  of the absence or presence of recipient cells" (§2.2.2); ROG88, where "cultural parents are
  random members of the previous generation."
- `[mine]` Sources in which what the receiver gains includes the ability to give: VIR20, where
  "The expression of plasmid genes involved in DNA transfer converts the transconjugant into a new
  donor" (§3.5) — and, in the same regulatory breath, the ability to refuse: "transconjugant cells
  concomitantly acquire plasmid transfer ability and immunity to self-transfer" (§3.5).
- `[mine]` Sources on whether a part or the whole moves: the whole state, in PBT ("all parameters
  – the hyperparameters, weights of the generator, and weights of the discriminator – are copied",
  §4.3.1); one action label only, in SCH96, where imitating is *necessary* for the rule to be
  improving (Lemma 1); a fixed-size positional part, in conjugation, where the leading 13 kb goes
  first because of where it sits relative to oriT (VIR20, §3.3.1); the output mapping and not the
  parameters, in HVD15; probability vectors only, in DML18; weights and hyperparameters on separate
  channels, in FIRE21.

**"importantly i want this to be treated like a markov process"** and **"'state' to my mind only
applies when there is a substrate and activation. if the unit is expression then state is confined
to literally what that expression expresses."** (2026-11-27)

- `[mine]` What the sources read here put in the state, in their own words: one integer, the count
  of each type, with individual identities, ages and histories absent (TNP06, "this defines a
  finite state Markov" "process with an associated tri-diagonal transition matrix."); the tuple of
  all islands' compositions, X = X_μ1 × ... × X_μs, where a population is a multiset of genotypes
  and nothing else (IM12, eq. 8); which action each individual plays, reduced to the share vector
  (SCH96, §2). In each case the state is what each unit is currently *doing*, not what it has been
  through.
- `[mine]` What the sources read here leave out of the state and keep elsewhere: PBT's lineage,
  which is reported as a phylogenetic tree over runs and not as part of any state — "Branching of
  the graph means that the exploit operation has been executed (and so parameters were copied)"
  (PBT17, Fig. 6 caption); REN10's per-agent memory of when a payoff was learned, which the winning
  strategy discounts by age (eq. 1) and which is a property of the agent, not of the population
  state.
- `[mine]` Sources that state explicitly what one step is and that the next step depends only on
  the current juxtaposition: TNP06 and TCH05 (pick two, compare, maybe switch); IM12, whose chain
  is time-homogeneous with the migration probability allowed to depend on the current state x but
  not on time; SCH96, whose rule is a function of the current round's four arguments only, because
  "an individual forgets all about actions and observations from previous rounds" (§1).
- `[mine]` Sources that give no state space at all for the process they describe: PBT17, FIRE21,
  PB2, HVD15, DML18, MAP15, HA20, VIR20, SM17 — in each the mechanism is specified as a procedure
  and no transition structure is defined.

**"the simulation happens between expressions ... within units there is also simulation but that
stays confined to to boundaries of that unit's competencies."** (settled)

- `[mine]` Sources read here with two nested levels of change at different rates: PBT, where
  weights move by gradient descent inside each member while hyperparameters move by copying
  between members — "hyperparameters in PBT are adjusted at a slower rate than the parameters"
  (PBT17, §2), "creating a two-timescale learning system" (§3); IM12, where n_step local genetic
  epochs run inside each island between migration steps; REN10, where strategies are inherited at
  birth while behaviours are acquired within a lifetime; ROG88, whose whole argument needs "If
  cultural evolution is fast compared with genetic evolution, then p can be treated as a constant"
  (How much does biology constrain culture?).
- `[mine]` Sources where the inner and outer level can disagree about what is good: REN10, where
  "Strategies that did well were not, however, those that maximized average individual fitness when
  fixed in a population." (Results) and the winner is called parasitic; ROG88, where selection on
  the learning mechanisms does not maximise mean fitness; SM17, where "when we talk about fitness
  (or fitness costs) we refer to the bacterium, which is not necessarily linked to plasmid fitness"
  (Introduction).

**"there is only one type of expression. expressions don't impose their adjudication on other
expressions."** (2026-11-26)

- `[mine]` Sources read here in which the receiver, not the sender, decides what happens to what
  arrived: IM12's immigration policy, where arrivals do not overwrite anyone but are pooled —
  "performing a common selection from the native population together with all incoming migrants"
  (§4.3); REN10, where OBSERVE returns a behaviour and a noisy number and the agent's own
  discounting rule decides what to do with it; conjugation, where the recipient's RM and CRISPR
  systems treat the arrival as foreign and the arriving element carries its own counter-measures
  (VIR20, §3.2).
- `[mine]` Sources in which the receiver has no say: PBT's exploit, where the receiver overwrites
  itself; MAP-Elites, where the displaced occupant is discarded.
- `[mine]` Sources in which a unit can refuse: exclusion in conjugation, which is carried by the
  plasmid rather than the host and comes on together with the capacity to transfer (VIR20, §3.5);
  FIRE PBT's two statistical gates before weights cross between sub-populations (§3.2); PBT's
  t-test variant, where the copy happens only "If the sampled agent has a higher mean episodic
  reward and satisfies the t-test" (§4.1.1).
- `[mine]` Sources in which something outside the two decides: PBT's shared performance record and
  ranking; MAP-Elites' user-chosen performance measure and feature axes; IM12's selection operator
  F, "which is common to all of the islands" (§3). Sources in which nothing outside the two
  decides: SCH96, where either individual's own rule is all there is; TNP06 and TCH05's local
  update, which was introduced precisely because the Moran process "re-" "quires perfect global
  information on the current state of the" "population" (TCH05).

**"What crosses between two carries no mark of where it came from and the receiver holds it as its
own"** (put to him from Levin; "this is crucial. yes.", 2026-11-27)

- `[mine]` Sources read here in which the receiver cannot tell who the source was: REN10, where
  "The agents in our simulations could not identify or communicate directly with each other"
  (The tournament); SCH96, where 'c' observes the action and payoff "without observing the identity
  of 'd'" (§2); DER19, where participants "entered and left the room by two different doors" and
  never meet.
- `[mine]` Sources in which what arrives is afterwards indistinguishable from the receiver's own:
  PBT, where the copied weights simply are the receiver's weights for the rest of training; island
  migration under the pooled-selection policy, where migrants and residents enter one common
  selection; conjugation after circularisation and replication, where the recipient holds its own
  double-stranded copy (VIR20, §3.1, §3.4).
- `[mine]` Sources in which a mark survives outside the unit: PBT's lineage plots, which exist in
  the analysis and not in the members.

**"Well this is where the human operator comes in I believe. That is the arbiter of determinism.
There ought to be a 'thing' or goal the whole system is directed by"** (lean, not settled)

- `[mine]` Sources read here in which a person fixes what is graded and the axes along which units
  must differ: MAP15, where "a user chooses a performance measure f (x)" and "the user chooses N
  dimensions of variation of interest" (§3), so that distinctness is distinctness *in the user's
  terms* and the niche set cannot grow — "it does not allow the addition of new types of cells over
  time that did not exist in the original feature space" (§7).
- `[mine]` Sources in which the graded quantity is a proxy whose mis-specification is a reported
  failure: FIRE21, where the level of performance rewards short-term moves and is replaced by a
  rate under an explicit assumption (Assumption 1); PB2, where "This essentially creates new
  meta-parameters, which need to be tuned." (§1), and a mis-specified hyperparameter range made
  PBT fail outright (median 203 vs −12).
- `[mine]` Sources in which no external objective exists and the dynamics still have a direction:
  SCH96, where the rule is chosen to be improving "in any state regardless of the underlying payoff
  distributions"; IM12, which stresses "our deliberations are not problem-dependent" (§1.3).

**"the rule is that nothing moves without at least one change in tag configuration"** (settled)

- `[mine]` Sources read here in which a meeting can leave both units exactly as they were: the
  pairwise comparison process, where "the number of A individuals remains constant" "with
  probability T 0(i) = 1 − T +(i) − T −(i)." (TCH05) and where two individuals of
  the same type cannot change the count at all (TNP06); PBT's t-test variant, where a sampled agent
  that is not significantly better leaves the sampler untouched, and where explore fires only if a
  copy happened; REN10, where OBSERVE "failed to introduce new behaviour into an agent's repertoire
  in 53% of all the OBSERVE moves in the first tournament phase" (Discussion); MAP-Elites, where an
  offspring that is not better than its cell's occupant changes nothing; conjugation under
  exclusion, where transfer frequency drops "by 100–200-fold" (VIR20, §3.5).
- `[mine]` A source in which something always changes in at least one unit: DML18, where both
  networks are updated every mini-batch whatever their scores.

---

# What the sources would support `[mine]`

Permitted by `BRIEF-3.md`: the concrete arrangements these sources make workable, each with the
failure its own source reports, listed without choosing between them. Every line is `[mine]`; the
sources do not propose any of these for anything.

1. **Switch probability proportional to the gap, never upward.** SCH96 proves this is the unique
   optimal rule when each unit sees one other unit's action and realised payoff and nothing else,
   under two independent criteria, and that it yields the replicator dynamics in the aggregate.
   *Known failures in the source*: it cannot introduce an action nobody plays, so the long run is
   the best of what was initially present and variety can only shrink; dominant rules stop existing
   if a unit observes two others; non-stationary improving rules need a known payoff bound; one
   cited experiment found over 30% of switches went to unobserved actions.
2. **Copy only on a significance test, not on a point difference.** PBT's t-test variant and FIRE
   PBT's two gates (positive curve difference plus a binomial test at p = 0.01).
   *Known failures*: PBT17 does not report an ablation isolating the t-test; FIRE21's gate requires
   a third unit (an evaluator) and holds hyperparameters similar to make the comparison meaningful.
3. **Grade a rate, not a level.** FIRE21 replaces performance with improvement rate under an
   explicit assumption and recovers hand-tuned-schedule accuracy where PBT loses 5 points.
   *Known failures*: Assumption 1 is labelled an assumption, not a result; it holds only for
   networks "training with similar hyperparameters"; architecture-like parameters are an open
   question in the paper's own words.
4. **Copy the whole state from one other unit.** PBT's exploit; simple, and its own toy example
   attributes most of the gain to the copy rather than the perturbation. *Known failures*: single
   ancestry — "all final agents are descendants of the same, single initial agent"; lucky scores
   propagate; below population ~10 it loses to the baseline; PB2 reports collapse to a suboptimal
   mode with small populations.
5. **Pass outputs, not internals.** HVD15 (one-way, chosen in advance) and DML18 (two-way,
   unconditional). Both keep the units structurally distinct, and DML18 reports both units
   improving, the smaller more, with the larger also gaining from a smaller peer.
   *Known failures*: DML18's authors state the approach "reduces diversity in the sense that all
   students become somewhat more similar"; matching the ensemble average instead of individual
   peers is *worse*; one-way distillation between equals made the student worse than independent
   learning; HVD15's student does not reach its teacher.
6. **Separate channels for separate kinds of content.** FIRE21 moves weights one way between
   sub-populations and hyperparameters the other way via evaluators; PBT17's own ablation shows
   weights-only and hyperparameters-only each falling below the baseline on some levels while the
   combination is best. *Known failures*: the ablation's level pairing is an inference from a
   damaged extraction; the paper comments only on the aggregate.
7. **One slot per cell of a chosen feature space; replacement only inside a cell.** MAP15: units
   stay distinct by construction, nothing passes between distinct elites except by mutation of a
   uniformly sampled one, and coverage and reliability beat plain optimisers.
   *Known failures*: the cell set is fixed, so it "cannot exhibit open-ended evolution"; precision
   is significantly worse than the controls; cells may never fill; distinctness exists only along
   the user's axes; the data are called preliminary by the authors.
8. **Many sub-populations, each graded differently, with occasional migration.** FIRE21's
   sub-populations; HA20's heterogeneous islands, whose stated purpose is that differing
   per-island policies "contributes to increase the diversity of solutions".
   *Known failures*: HA20 reports no result relating migration settings to diversity and no
   fundamentals; cited results on islands run both ways (Cantú-Paz favourable, Whitley et al.
   "discouraging").
9. **Pooling instead of overwriting on arrival.** IM12's immigration policy: migrants and residents
   go into one common selection, and the migrant is a clone so the sender is not depleted.
   *Known failures*: the framework needs the synchronisation it imposes, since a looser scheme
   "would be very hard to model it as a single Markov chain"; migration settings do not enter the
   one guarantee the paper proves.
10. **A positive floor on variation as the only thing that stops absorption.** IM12's Theorem 1:
    strictly positive mixing (for a simple GA, a strictly positive mutation rate) makes the chain
    ergodic with a strictly positive invariant measure, so no configuration is absorbing.
    *Known failures*: the guarantee is asymptotic reachability with no time bound; the zero-mutation
    case is not treated; nothing is said about the shape of the limit measure.
11. **Let the sender filter and let the receiver discount by age.** REN10: copying beats innovating
    because demonstrators show their own best, and the winner discounted older information more in
    more variable environments. *Known failures*: the winners were parasitic — the mean fitness of
    a population of winners alone was *lower* than of lower-ranked strategies alone, and a
    mixed-learning strategy is invadable by a pure copier; without copying error, pure copiers
    could not sustain fitness; the organisers did not anticipate the result and say it may not hold
    once model-based biases and direct interaction are added.
12. **Require asocial sampling, or dedicated non-copiers, to raise the mean.** ROG88's result and
    LAL04's statement of what fixes it: either "some individuals in the population must be
    consistent information producers" or every individual must "directly sample the environment
    through their own asocial learning some of the time."
    *Known failures*: ROG88's own list of four assumptions whose relative importance is "unclear";
    LAL04's evidence base is circumstantial by his own statement; REN10's tournament found the
    opposite ranking under its own conditions.
13. **Carry a refusal that arrives with the capacity to give.** Conjugation's exclusion systems:
    entry exclusion cuts repeat transfer 100–200-fold, is carried by the travelling element rather
    than the host, and comes on under the same regulator as the transfer machinery.
    *Known failures*: the stated purpose is hedged ("thought to avoid the metabolic cost"); and
    the recipient's own general defences (RM, CRISPR) are routinely neutralised by genes the
    arriving element carries.
14. **Expect a cost on arrival that is not a property of what arrived.** SM17: the cost falls
    mostly on expression rather than replication, is transiently worst right at arrival because
    repressors have not yet been made, and may be compensated later by mutations on either side —
    but "the same plasmid generally has a very different fitness cost in different hosts", so one
    pairing's measurement does not predict another's. *Known failures*: the authors state the
    molecular mechanisms "remain poorly understood" and that only a handful of studies address the
    genetic basis.
15. **Expect the grade to settle after the transfer rather than before it.** VIR20's negative
    result: antibiotics do not raise conjugation frequency in two independent studies across six
    antibiotic classes and five incompatibility groups, and act "only as post-transfer selection
    drivers". *Known failures*: the review itself says "their real impact needs to be further
    explored, and antibiotics with different modes of action must be tested".

---

# Looked for and not found

- **A treatment of credit assignment for what to copy** — a method by which a unit, having seen
  that a peer scored better, identifies which part of that peer to take. I searched for this in all
  sixteen sources and found none. The nearest things are listed in §G above (REN10's sender-side
  filter, DER19's selective retention, LAL04's statement of the hitchhiking problem, FIRE21's
  change of compared quantity, PBT17's weights/hyperparameters ablation, SCH96's proof that
  realised payoffs cannot separate luck from merit).
- **Published resolutions of Rogers' result, in full.** I could not obtain Enquist, Eriksson and
  Ghirlanda 2007 ("Critical social learning") or Rendell, Fogarty and Laland 2009 ("Rogers' paradox
  recast and resolved") — no open copy exists at any location OpenAlex or Europe PMC lists
  (checked: St Andrews research portal, UCL Discovery, Wiley, JSTOR, PubMed; all closed). What
  appears above about what fixes the result is LAL04's and REN10's own statements of it, read in
  full, not those papers.
- **A migration-rate-versus-diversity result in the island-model literature.** HA20 reports no
  such result and never uses the term "premature convergence"; IM12 defines no diversity measure
  and does not compare with and without migration. I also fetched Sudholt's parallel-EA runtime
  chapter (arXiv 1206.3522) and did not read it; see Not read.
- **Numerical fitness-cost values for plasmids.** SM17's body contains none, as the sub-reader
  flagged: no percentage or selection-coefficient figures anywhere in it, and no dedicated section
  on segregation or plasmid loss.
- **A PBT ablation isolating the t-test exploit variant**, and PBT17's resample probability and
  t-test significance level: not stated in the paper.
- **Any Markov-chain treatment of PBT, distillation, mutual learning, MAP-Elites or conjugation.**
  None of those papers gives a state space, a transition structure or an absorbing-state analysis.
- **Rogers' own phrase "Rogers' paradox"**: it occurs in none of ROG88, LAL04, REN10 or DER19.

# Not read

- **Schlag's published 1998 *J. Econ. Theory* text.** Neither ScienceDirect nor any repository
  serves an open copy; what I read is the Feb. 1996 Bonn SFB 303 discussion paper B-361, marked
  `[preprint version]` throughout. Its section numbering and theorem numbering are the ones I cite.
  Within it, Appendix A (the proof of Theorem 1) was read only in part: its algebra extracts
  broken.
- **REN10's Supplementary Material** (Materials & Methods, Figures S9-S13), which is not in the PMC
  author manuscript. Population size, the exponential distribution's parameter, the mutation rate
  and the full melee parameter ranges are therefore not in what was read; Figures S11-S13 are cited
  above only as the paper's own text reports them.
- **PB2's Appendix §9.1 proofs from Lemma 4 onward**, and its reference list. Theorem 2's bound is
  too broken in the extraction to restate; only its stated consequences appear above.
- **HA20's §§3.1-3.3 (bibliometrics), 4.2 (hardware), 4.3 (software) and most of 4.5
  (applications)**, skimmed not mined. Its Tables 6 and 7 are rotated in the extraction and were
  reconstructed mechanically; Table 7's row alignment is uncertain and is not quoted.
- **Sudholt, "General Upper Bounds on the Runtime of Parallel Evolutionary Algorithms"**
  (`https://arxiv.org/pdf/1206.3522`), fetched and extracted but not read: it is about runtime
  bounds for island topologies, not about what passes or about diversity, and the lane's budget
  went to the papers above.
- **All figures** in PBT17, FIRE21, PB2, DML18, MAP15, DER19, REN10 and ROG88: the extractions
  carry captions only. PBT17's Fig. 5 ablation bars, Fig. 6 phylogenetic trees, FIRE21's RL
  results, DML18's Figs. 2-4 and ROG88's Fig. 1 therefore have no numbers beyond what the prose and
  tables state.
- **Reference lists** of VIR20 and SM17.
- No source from `M2-merging-full.md` was re-read; §G and Part II of that note were skimmed only,
  to avoid repetition.
