# G4. Marks, tags and signals in evolutionary theory

Researcher notes, 2026-11-27. Field: how a unit comes to carry a mark, how the mark comes to mean
something, and how it stops meaning it, when nobody certifies it.

Contract followed: information only. No recommendation, no design, no ranking.

**Source marks.** `[read]` = I opened the text and read the passage. `[abstract]` = I read only the
abstract. `[summary]` = a search summary of a page I did not open. `[memory]` = from memory, not
checked today. `[derived]` = my own argument. `[mapping]` = my own choice of what stands for what.
Source keys (S1, S2, ...) are listed with URLs at the end of the file.

**Words used.** *Mark* = any observable feature of a unit that others respond to. *Property* = the
hidden thing the mark is supposed to go with. *Sender / signaller* = the unit carrying the mark.
*Receiver* = the unit responding to it. *Fitness* = expected number of descendants. *Equilibrium* =
a state in which no unit gains by changing what it does alone. *ESS* (evolutionarily stable
strategy, Maynard Smith and Price 1973 `[memory]`) = a strategy that, once common, cannot be
invaded by a rare alternative.

One fact about vocabulary comes first because it runs through everything below. This literature
always separates two things: the **property** (strength, toxicity, kinship, helpfulness) and the
**mark** (badge, colour, tag, reputation score). All its questions are about the link between the
two. `[derived]`

---

## Mechanism

For each account: (a) how a unit comes to carry the mark; (b) what keeps units without the property
from carrying it; (c) how a unit loses it.

### 1. Tags in the technical sense

**Holland's tags (1993 working paper; *Hidden Order*, 1995).** Not read in primary. Riolo, Cohen
and Axelrod state it this way: in Holland's formulation "arbitrary, evolving tags" make selective
interaction possible and so help "aggregation and boundary formation" `[read, S1]`. A book summary
says Holland lists tags as one of three mechanisms (tags, internal models, building blocks) beside
four properties (aggregation, nonlinearity, flows, diversity), that tags make visible a property
that symmetry hides (a stripe on a spinning ball), and that the system selects for tags that
mediate useful interactions and against tags that cause malfunctions `[summary, S24]`.
(a) inherited or copied, then mutated. (b) nothing in the tag itself. (c) by mutation or by the
lineage dying.

**Riolo, Cohen and Axelrod (2001), tag-based donation** `[read, S1]`. Each agent has two heritable
numbers: a tag t in [0,1] and a tolerance T ≥ 0. Agents are paired at random. A donates to B only
if |tA − tB| ≤ TA. A pays cost c; B gets benefit b. No memory, no reputation, no repeat meetings.
After all pairings each agent is compared with one random other; the higher scorer gets the
offspring. Mutation: with probability 0.1 a new random tag; with probability 0.1 Gaussian noise
(s.d. 0.01) on tolerance. 100 agents, 30,000 generations. With 3 pairings each, c = 0.1, b = 1, the
average donation rate was 73.6%; with 1 pairing it was 2.1%.
(a) by descent: offspring copy the parent's tag. The authors measure this: when a cluster first
becomes dominant 79% share its modal tag, ten generations later 97%; "common descent" is named as
what maintains cooperation.
(b) nothing stops it. A mutant with a tag inside the cluster's tolerance but a small tolerance of
its own receives and does not give. This is the documented failure and it is what drives the
cycles (see Over time).
(c) by mutation, or the whole cluster is replaced.

**Roberts and Sherratt (2002)** `[abstract, S2]`. Riolo's model forces agents with identical tags
to donate to each other (T cannot go below 0). When agents with identical tags are given the
option of not donating, cooperation "tends to collapse". Riolo et al. replied that the fact is
correct and the general claim is not `[abstract, S2]`. Neither full text was read.

**Traulsen and Schuster (2003)** `[read: abstract and introduction, S3]`. A reduced, solvable
version of Riolo's model. The swings in tolerance ("tides of tolerance") need a net surplus of
random changes from intolerant to tolerant agents. Without that drift the oscillation vanishes and
the long-run outcome is a single cooperating group with one tag. The oscillating state appears
through a saddle-node bifurcation; its frequency grows linearly with the tolerant-to-intolerant
transition rate.

**Green beard (Hamilton 1964; named by Dawkins 1976)** `[read, S7]`. One allele, or linked alleles,
with three effects: a perceptible trait, recognition of that trait, and preferential treatment of
bearers. The stated weak point: a mutation that gives the trait without the helping.
Gardner and West distinguish four types of greenbeard with different dynamics (full text not read;
from memory the two axes are helping/harming and facultative/obligate `[memory]`) and argue all
four exist `[abstract, S8]`.
(a) by inheriting the allele. (b) only the physical impossibility of making the mark without
the behaviour. (c) by mutation or recombination that splits mark from behaviour.

**Known real green-beard genes.**
- *Gp-9* in the fire ant *Solenopsis invicta* (Keller and Ross 1998): workers carrying the b allele
  kill queens that lack it, told apart by odour `[read, S7]`.
- *csA* in the slime mould *Dictyostelium discoideum* (Queller et al. 2003): the gene codes a
  cell-adhesion protein that binds copies of itself on other cells. Mark and behaviour "derive
  directly" from the same binding `[abstract, S8]`. Traulsen and Nowak: because one adhesion does
  both jobs, "cheating is not possible" `[read, S4]`.
- *FLO1* in yeast (Smukalla et al. 2008): expressing cells stick to each other "regardless of
  genetic relatedness" elsewhere in the genome; the gene is highly variable between strains
  `[abstract, S8]`.
- Bacterial toxins (bacteriocins) with linked immunity genes, treated as greenbeards of several
  "colours" `[abstract, S8]`.
- Side-blotched lizard throat colours `[read, S7]`.
In the adhesion cases the mark is not a label about the behaviour. The mark **is** the molecule
that does the behaviour. `[derived]`

**Jansen and van Baalen (2006), "beard chromodynamics"** `[abstract, S5]`. If recognition and
altruism are always inherited together the dynamics are "highly unstable" and altruism is lost. If
they are separate, loosely coupled genes, altruism persists through a turnover in which "many
beard colours co-occur", even in weakly structured populations.

**Traulsen and Nowak (2007)** `[read, S4]`. K tags; for each tag a cooperator type and a defector
type. Cooperators help only same-tag partners. Within one tag defectors always beat cooperators.
Update rule: one individual copies another with probability 1/(1 + e^{β(π1 − π2)}), β = intensity
of selection, said to behave "like an inverse temperature". Result: cooperators are more abundant
than defectors if **b/c > 1 + 2u/v**, where u = mutation rate changing strategy only and v = rate
changing strategy and tag together. Three cases: tag and strategy on separate bits, the threshold
is very large for small mutation rates; one gene with L of n strategy bits overlapping the tag
bits, **b/c > (2n − L)/L**; cultural model with equal mutation among all 2K phenotypes,
**b/c > (K + 1)/(K − 1)**, which is 3 for two tags and tends to 1 for many. Their image: a "secret
handshake" that loses its value once defectors learn it.

**Antal et al. (2009)** `[abstract, S6]`. Phenotype is a point on a line; cooperators help those
near them; mutation moves the population through phenotype space as a random walk. Cooperation is
favoured when phenotype mutation is fast and strategy mutation slow. Best case in one dimension,
large population: critical **b/c = 1 + 2/√3**.

**What "tags are arbitrary" means in these models.** Three separate senses are in use.
1. No built-in link between the tag's value and any behaviour. Riolo et al.: donation depends
   "only on arbitrary 'tags'" `[read, S1]`. The only thing connecting a tag value to helpfulness is
   that both were copied from the same parent.
2. Any relabelling would work as well. In Lewis games a permutation of the signals gives another
   equilibrium with the same payoff, which is why meaning there is called "purely conventional"
   `[read, S11]`.
3. No physical or physiological link between the mark and the ability it claims. Tibbetts and
   Sheehan: conventional signals "lack an inherent physical or physiological link" to fighting
   ability `[abstract, S19]`. A bird-biology essay: badges signal status "without having any
   inherent connection" with it, like a judge's gown `[read, S19]`.
In all three senses, which tag currently goes with cooperators is a fact about the population at
that moment, and it changes. `[derived]`

### 2. Signals kept honest by cost or by constraint

**Zahavi (1975), the handicap principle.** As reported by Penn and Számadó `[read, S9]`: signals
are reliable because they are costly; the cost is waste, and the waste is what enforces honesty.
Zahavi's own wording, as they quote it: to be reliable "signals have to be costly". What ties mark
to property on this account: a low-quality unit cannot afford the handicap.
Zahavi's second idea (1977), which Penn and Számadó separate from the first: units adjust how much
mark they grow to their own condition `[read, S9]`.

**Grafen (1990), "strategic choice" model.** `[read via S9; Grafen's paper itself not read]`
Assumptions: quality is hidden; a low-quality male pays more for the same level of advertising
(differential cost); males know their own quality and choose a level. Grafen's three results:
signals are honest, costly, and costlier for worse males. His stated condition: the "marginal cost
of advertising must be lower for the better males". Spence's 1973 job-market model has the same
core: a signal separates types only if signalling cost is "negatively correlated" with ability.
What ties mark to property here: at equilibrium, raising the mark above one's true level costs
more than it returns.

**Index signals (Maynard Smith and Harper, *Animal Signals*, 2003).** Book not read. Penn and
Számadó's statement of the idea: reliability is guaranteed "not because of their cost" but by a
causal relationship or constraint between signal and what it conveys; examples are toad and stag
calls tied to body size by anatomy `[read, S9]`. Enquist (1985) had drawn the same line as
"performance" (cannot be done by the weak) against "choice" (any unit could do it) `[read, S9]`.
What ties mark to property: the way the mark is physically made. (a) grown or produced as a
by-product of the property. (b) cannot be produced without it. (c) lost when the property is lost.

**The later criticism.** `[read, S9]` unless marked.
- Cost paid at equilibrium is "neither sufficient nor necessary" for honesty (citing Hurd 1995,
  Számadó 1999, Lachmann et al. 2001).
- Lachmann, Számadó and Bergstrom: signal cost is "unnecessary for honest signaling even when
  interests conflict"; they build cost-free honest equilibria for Grafen's and Godfray's games;
  tests should look at "the cost of deviation from equilibrium", not the cost at it
  `[abstract, S10]`.
- Penn and Számadó's own statement: honesty "is maintained by the fitness costs of cheating rather
  than signalling". Honest units may pay nothing. The cost exists only on the path not taken.
- Differential **benefits** can do the same work as differential costs (Godfray 1991; Getty 1998).
- Grafen's equations give only marginal costs; his positive equilibrium cost came from an outside
  assumption (the worst signaller's cost is zero).
- Economists found such models have many equilibria and give no general explanation of
  reliability (citing Fudenberg and Tirole).
- Whether index and handicap are different at all is disputed: some hold they cannot be told apart,
  others that they are two ends of one line.
- Biernaskie, Grafen and Perry: the index idea says fakes "cannot be faked", costly signalling says
  they are "too costly to fake"; with a growth mechanism added, index signals can be favoured
  because of the cost of dishonesty. They call costly signalling the ultimate reason and index the
  proximate mechanism `[abstract, S10]`.
- Higham: an index is costly signalling with infinite cost of exceeding one's level
  `[abstract, partly read, S10]`.
- Penn and Számadó's conclusion: "no theoretical or empirical support" for the Handicap Principle.
  Wikipedia now calls it "obsolete" and "disproven" `[read, S15]`. From memory, defenders remain
  `[memory]`.

**Enquist's cost-free threat signals (1985)** `[read via S9]`. Weak and strong units choose between
two free signals before a possible fight. Honest use is stable if a weak unit claiming to be strong
gains less (wins against weak units without fighting) than it risks (having to fight strong
units). The signal costs nothing. The lie is priced by the contest that may follow.

### 3. Signalling games

**Lewis (1969), *Convention*.** Not read in primary. The game `[read, S11, S14]`: nature picks one
of N states; the sender sees it and sends one of N signals; the receiver sees only the signal and
picks one of N acts; both get 1 if the act fits the state, else 0. Interests coincide fully. A
**signaling system** is a pair of strategies in which the right act is always taken. Other
equilibria: **pooling** (sender ignores the state, receiver ignores the signal, no information)
and, for N > 2, **partial pooling** (some states told apart, some lumped). Signaling systems are
the only strict equilibria and the only ESS `[read, S11]`.

**Skyrms (1996; *Signals*, 2010).** Book not read. Under replicator dynamics, conventions of
meaning can evolve with no prior agreement and no "salience"; which signaling system appears "is a
matter of chance" `[read, S12]`. Skyrms defines both the quantity of information in a signal and
its content inside the game, and shows that signals that "initially carry no information" can
acquire content by evolution or learning `[abstract, S13]`. From memory, the quantity is how far
the signal moves the probabilities of the states from their prior values `[memory]`.

**How meaning arises with no one assigning it** `[read, S11]`. Two populations, senders and
receivers, random matching, bipartite replicator dynamics:
dx_i/dt = x_i [W(S_i) − W(S)], dy_j/dt = y_j [W(R_j) − W(R)].
Common interest makes average payoff a potential function, so every path converges. For N = 2 with
equally likely states the two signaling systems are the only attractors.

**When it fails to** `[read, S11]`. For N > 2 the set of partial-pooling equilibria has a basin of
attraction "of positive measure": some starting points end with information permanently lost. If
states are not equally likely, total pooling can be stable even for N = 2. In small finite
populations without mutation, signaling systems fix "less than half the time". Adding mutation
collapses the pooling components and restores signaling. The models "are not structurally
stable": small changes to the dynamics change the qualitative picture.

**Cheap talk (Crawford and Sobel 1982)** `[abstract, S14; details read from Wikipedia, S14]`.
Messages are free, non-binding and unverifiable. State t in [0,1]; sender's and receiver's ideal
actions differ by a bias b: U_S = −(a − t − b)², U_R = −(a − t)². Every equilibrium is a
**partition**: the sender says only which interval the state is in. A "babbling" equilibrium with
no information always exists. The finest possible partition has more cells the smaller the bias
(b = 1/20 gives at most 3). Equilibrium signalling "is more informative when agents' preferences
are more similar". With enough conflict, free marks carry nothing. General formula for the maximum
number of cells, N = ⌈−1/2 + (1/2)√(1 + 2/b)⌉ `[memory; agrees with the read example]`.

**Costly signalling as a game** `[read, S14]`. *Separating* equilibrium: each type sends a
different signal; the receiver's belief becomes certain. *Pooling*: all types send the same
signal; belief unchanged. *Semi-separating* (partial pooling, "hybrid"): some types mix.
Zollman, Bergstrom and Huttegger: partially honest communication can be had without "significant
signal costs" `[abstract, S10]`.

### 4. Mimicry `[read, S15]` unless marked

**Batesian (Bates 1862).** A harmless species copies the warning mark of a harmful one (the
*model*). (a) mimics acquire the mark by selection: predators that learned on models spare them.
(b) nothing prevents it; only predator learning limits it. (c) the mark loses value where the
model is scarce or absent.

**Müllerian (Müller 1878).** Two harmful species share one mark; each predator's learning on one
protects the other. Müller supported it with one of the first mathematical models of
frequency-dependent selection.

**Automimicry (Brower).** Within one species some bearers of the mark lack the defence. Monarch
butterflies raised on cabbage were palatable to blue jays; those raised on milkweed were not. The
mark is the same; the property depends on what the animal ate.

**Aposematism.** Warning marks are called honest because conspicuous but harmless prey "gets
eaten".

### 5. Recognition

**Kin recognition** `[read, S17]`. Mechanisms: familiarity and imprinting (treat as kin whoever
you grew up with), phenotype matching (compare the other's cues to your own or your family's), and
recognition alleles (green beards). Because cue-based recognition dominates in social mammals,
outcomes are "non-deterministic" with respect to actual kinship.

**Crozier's paradox** `[read, S16]`. Recognition by heritable cues needs many cue variants in the
population. But a unit with a common cue is accepted or helped by more of the population, so
common cues gain: positive frequency-dependent selection. That removes the variety the
recognition needs. The use of the mark destroys the mark. The "prevailing consensus": recognition
loci have a second job that brings selection for rarity. Candidates: parasites that target common
types; disassortative mating (Holman et al.'s own model, which keeps both cooperation and cue
diversity high); MHC's immune role. Rousset and Roze: without mutation, selection removes the
polymorphism except under extreme population structure and low recombination; with mutation a
stable limit cycle is possible `[abstract, S16]`.

**Immune self against non-self** `[read, S17]`. Clonal selection (Burnet 1957): a large varied
set of lymphocytes exists before any antigen; an antigen selects the clones that fit it. The
receptors are made by random gene rearrangement (V(D)J). In the thymus each new T cell is tested
twice. *Positive selection*: cells whose receptor cannot bind the body's own MHC molecules at all
are removed. *Negative selection* (central tolerance): cells that bind self peptides strongly are
made to die. Thymic cells display samples of the body's own tissue proteins for this test under
the regulators AIRE and Fezf2.
So "self" is not a mark stamped on tissues. It is **whatever was present while the detectors were
being culled**. The detectors that survive are the ones that did not react. `[derived from S17]`
(a) a molecule becomes "self" by being present during detector selection. (b) nothing stamps
it; a foreign molecule that resembles self, or that was present during selection, is tolerated
`[memory for the pathogen case]`. (c) a self molecule can lose tolerance if it is not shown during
selection or if peripheral checks fail; deficiency in central or peripheral tolerance can lead to
autoimmunity `[read, S17]`.
Central tolerance is not complete: weakly self-reactive cells survive as "ignorant" cells or
become regulatory T cells that damp others in the periphery `[read, S17]`.
Disputed: Matzinger's danger model (1994) holds that the system does not sort self from non-self
at all; it responds to damage `[read, S17]`.

**MHC as a marker** `[read, S17]`. A set of closely linked, highly polymorphic genes for the cell
surface molecules that present peptides. Many alleles are ancient, some closer to a chimpanzee
allele than to other human alleles. Most explanations invoke **balancing selection**: no single
allele is best. Forms: heterozygote advantage (two different alleles present more peptides),
frequency-dependent selection by pathogens that adapt to common alleles, and mate choice (Yamazaki
et al. 1976, mice). It also serves in kin recognition in some species.

### 6. Reputation as a mark

**Image scoring (Nowak and Sigmund 1998)** `[abstract, S18; details read in S18 review]`. A random
donor may pay c to give b to a random recipient. No pair need ever meet again. Each unit carries a
score; helping raises it, refusing lowers it. Discriminators help those with a good score.
Condition: the probability of knowing the recipient's image must exceed c/b.
(a) the mark is acquired by acting while observed. (b) the score is assigned by observers from
the act; the bearer does not set it. (c) lost by one observed refusal.
The known flaw `[read, S18]`: a discriminator who refuses a bad recipient becomes bad itself. So
punishing is punished. In a population of discriminators, unconditional helpers do equally well,
spread by drift, and past a threshold defectors invade.

**Standing (Sugden 1986; Leimar and Hammerstein 2001)** `[abstract, S18]`. Refusing a recipient in
bad standing does not cost the refuser its standing. Leimar and Hammerstein: image scoring
survives only with very strong drift or tiny cost; otherwise "selection eliminates" it; standing
"usually beats" it and can be an ESS.

**The leading eight (Ohtsuki and Iwasa 2004, 2006)** `[abstract, S18; read in S18 review]`. An
assessment rule assigns good or bad from the donor's act, the recipient's score and the donor's
score (third order). An action rule says whether to help given both scores. 4096 combinations;
exactly eight maintain cooperation as an ESS, under public information and with errors. All eight
tell justified from unjustified refusal. Shared character: "nice", "retaliatory", "apologetic",
"forgiving". Standing and "judging" are in the eight; scoring and "shunning" are not.

**When assessments are private and disagree.**
- Nowak and Sigmund 2005 `[read, S18]`: discrimination is robust if every unit has "the same
  reputation in the eyes of all". If units hold different views, perception errors "can undermine
  cooperation". Reputation is then not "a label that is visible to all"; each has "a private list".
  Gossip may synchronise the lists and may also spread false rumours.
- Uchida 2010 `[abstract, S18]`: an *image matrix* records who is good in whose eyes. Private
  information leads to "the collapse of the sterner" rule; a milder rule and a simpler one can
  coexist with unconditional cooperators.
- Hilbe et al. 2018 `[abstract, S18]`: once two units disagree about a third they read its later
  acts differently and "may further diverge". With perception errors "most leading-eight
  strategies cease to be stable". They name "synchronized reputations" as what stable systems need.
- Okada et al. 2018 `[abstract, S18]`: under private assessment the strict norms (stern judging,
  shunning) have no cooperative stable point; tolerant norms (simple standing, "staying") have one
  as a mix with unconditional cooperators; image scoring is unchanged because it uses no
  second-order information.

### 7. Badges of status and the testing hypothesis

**The idea (Rohwer 1975, 1977; term "badge" from Dawkins and Krebs)** `[read, S19]`. In winter
flocks, plumage patches vary and go with dominance. The patch costs almost nothing to grow. The
question is why subordinates do not grow a big one.

**The social control (testing) hypothesis.** The cost is not in making the badge. It is in
wearing it: bearers of large badges are challenged by other large-badged individuals, and a bearer
that cannot back the badge loses those fights. Tibbetts and Dale call these "social (or
'maintenance') costs incurred through repeated agonistic interactions" `[abstract, S19]`.

**Theory: Maynard Smith and Harper (1988)** `[abstract, S19]`. Three models: war of attrition,
"size game", "badges of dominance game". Two conclusions. Contests are settled by non-costly
traits "only if the value of the contested resource is small relative to the cost of fighting".
And honest signalling of aggressiveness "is stable only if individuals giving signals that are
inconsistent with their behaviour suffer costs". Their own bird data: in two of three species
badges were uncorrelated with size and settled contests "only over trivial resources".

**The plumage-dyeing experiments.**
- Rohwer, Harris's sparrows (primary papers not read). Light first-year birds dyed to look adult
  were first avoided by undyed first-years and then came to dominate them `[read, S19 essay]`.
  Testosterone alone does not change winter dominance; first-winter birds dyed black rise past
  females and other young males `[read, S19 Wikipedia]`. A 1996 note is reported to say that dyed
  subordinates "often did not rise" because established dominants kept checking the badge (citing
  Rohwer 1977), and that birds both dyed and given testosterone became successful cheats (citing
  Rohwer and Rohwer 1978) `[summary, S19]`. These three reports do not agree in detail and I could
  not read the originals to settle it.
- Watt: within an age class darker Harris's sparrows are not always dominant; darkness may be
  "a badge of age". Breast-spot patterns help individual recognition and do not show status
  `[read, S19 essay]`. Jackson, Rohwer and Winnegrad are reported to find no badge–status
  correlation within age-and-sex classes `[summary, S19]`.
- Fugle, white-crowned sparrows: painting female heads to look like adult males raised their
  status against unpainted controls `[read, S19 essay]`.
- Møller 1987, house sparrows `[abstract, S19]`. Birds with dyed throat patches were in more
  aggressive encounters than controls, met large-patched opponents more often than expected, did
  not win more, and did not gain rank. His conclusion: cheating is "controlled socially by
  frequent challenges".
- Tibbetts and Dale 2004, paper wasps (*Polistes dominula*) `[abstract, S19]`. Black facial
  patterns predict size and dominance. In staged contests between strangers, subordinates with
  altered faces got "considerably more aggression" from the dominant than sham controls. Pigment
  cost is tiny `[summary, S19]`. Wikipedia's account of a later test: painted losers got about six
  times more aggression; the paint did not change who won `[read, S19]`.
- Tibbetts and Izzo 2010 `[abstract, S19]`. Signal (paint) and behaviour (hormone treatment) were
  changed independently. Altered signal only: more aggression received. Altered behaviour only:
  less able to establish dominance. Both altered, or neither: no cost, stable relationships. What
  rivals respond to is "the match between signal and behavior".

**What keeps the cheap mark tied to the property, on this account.** The opponents. Each opponent
reads the badge, then reads the behaviour, and attacks a mismatch. No unit certifies anything.
`[derived from S19]`
(a) the badge is grown; the unit can in principle grow any size. (b) a badge larger than the
ability brings fights the bearer loses. (c) the badge itself is not removed by the contest; what
is removed is its effect, and over generations the tendency to over-grow it.

### 8. Peirce, Deacon, Levin

**Peirce** `[read, S20 SEP]`. A sign has three parts: the sign, its object, and its
*interpretant* (the effect on whoever takes it as a sign). A sign "signifies only in being
interpreted". Three kinds by ground: *icon* (shared quality), *index* (a "brute, existential
fact", for instance a causal connection: smoke and fire, weathercock and wind, molehill and mole),
*symbol* (convention, habit or law). For the molehill, what signifies is the causal connection,
not the mound's colour or size.

**Deacon** `[read, S20 "The symbol concept"]`. Indexical reference depends on "contiguity,
correlation, or causal connection". "Temporal or physical separation undermines indexical
reference." Reference is built in layers: a military chevron is first a shape (icon), then
something that marks out its wearer (index), then a rank (symbol); if the lower layers break,
"symbolic reference fails". Symbolic reference is "mediated by a closed system of indexical
relations", so a symbol alone points only at a place in the system; to refer to something in
particular it "must be immediately coupled with an indexical sign". He rejects the "code" picture
in which a symbol is a mark arbitrarily mapped to a referent. From secondary notes on *The
Symbolic Species*: an index needs correlation, learned or inherited, for its "creation and
maintenance" `[summary, S20]`. *Incomplete Nature* was not read; Wikipedia reports its claim that
life and mind are to be understood through constraints, meaning what is absent `[read, S20]`.

**Levin** `[read, S20 Levin 2019]`. In this paper membership in a collective is not a mark one
cell reads off another. It is a physical coupling. Cells joined by gap junctions (electrical
synapses) "share the same data"; the collective can then measure and act over a larger region,
which "instantiates a bigger Individual". The "boundary between self and non-self ... can shift".
A cell leaves by uncoupling: loss of gap-junction communication, which oncogenes can induce, or a
physical barrier, which can induce tumours "without any prior genetic damage". The uncoupled cell
treats the body as "external environment". Levin says the scheme "does not rely on cooperation per
se": each cell expands its measurement boundary for its own sake. He suggests stress might lead a
cell to abandon "organismal membership".
(a) a cell comes to belong by being coupled. (b) nothing certifies it. (c) it stops belonging
when the coupling closes.
Not read: Levin's 2021–2022 papers, including the claim I recall that gap-junction sharing erases
which cell a memory came from `[memory]`.

### 9. Several marks at once, and marks only a contest can check

**Several marks.**
- Johnstone 1996 `[abstract, S21]`. Two hypotheses: *backup signals* (several marks improve the
  reading of one property) and *multiple messages* (different marks for different properties).
  Several displays are stable only if signalling costs are "strongly accelerating"; otherwise each
  unit uses one. With different properties there can be alternative strategies: a unit that excels
  in one shows one mark, another shows another.
- Candolin 2003 `[abstract, S21]`. Most multiple cues in a few comparative studies look like
  attractiveness or uninformative cues riding beside one real indicator; much other evidence shows
  cues that give additional information.
- Guindre-Parker et al. `[abstract, S21]`. In snow buntings different plumage regions are aimed
  at different receivers: wings at females, another patch at rival males.
- Harris's sparrows carry a status badge (bib darkness) and a separate identity cue (breast spots)
  `[read, S19 essay]`. Among paper wasps, *P. dominula* faces signal quality and *P. fuscatus*
  faces signal individual identity `[read, S19 Sheehan and Jernigan]`. From memory, Dale, Lank and
  Reeve (2001) argue identity marks should be cheap, highly variable and unrelated to condition,
  the opposite of quality marks `[memory]`.
- In the tag models every unit already carries two or more independent heritable items (tag and
  tolerance; tag bits and strategy bit) and the results turn on how tightly they are linked
  `[read, S1, S4]`.
- Third-order reputation rules read two marks at once, the donor's and the recipient's
  `[read, S18]`.
- A T cell is passed through two independent tests `[read, S17]`.
I found no result in this literature for a unit carrying on the order of twelve independent marks
each separately maintained by contest. `[derived: absence in what I read, not a proof of absence]`

**Marks only a contest can check.**
- Parker (1974): *resource holding potential* (RHP) is the ability to win "an all-out fight if one
  were to take place". It is defined by a contest that usually does not happen. The higher-RHP
  animal "does not always prevail" `[read, S22]`.
- Fiddler crabs regrow a weaker claw that still intimidates. The proportion of fakes is low enough
  that it is not worthwhile to "test the honesty of every signal through combat" `[read, S15]`.
- Enquist's model, Maynard Smith and Harper's condition, Møller's and Tibbetts's experiments (all
  above) are cases where the only check on the mark is a fight.
- Batesian mimicry: the only check is a predator attacking and tasting `[derived from S15]`.
- From memory: Enquist and Leimar's sequential assessment game (1983) treats a fight as repeated
  sampling of relative strength, each bout reducing the error, the fight ending when one side is
  sure enough it is weaker `[memory]`.

---

## The parts

`[mapping]` throughout: the column heads are the brief's; the cell entries are the field's own
terms, each from the source named in Mechanism.

| Account | Unit that competes | Competes with | One contest or probe | What comes out | What carries it forward | Environment | Fixed | Changes |
|---|---|---|---|---|---|---|---|---|
| Tag donation (Riolo) | agent with tag and tolerance | all others in one population | one random pairing: donate or not | payoff +b, −c | copying of tag and tolerance by the higher scorer; mutation | the other agents only | b, c, pairings, mutation rates, the donate-if-similar rule | tag and tolerance frequencies |
| Chromodynamics (Traulsen–Nowak) | (tag, strategy) type | same | pairwise payoff comparison | one unit adopts the other's type | imitation | the population | payoff matrix, K, β, u, v | which tag hosts cooperation |
| Green beard | allele | alternative alleles | meeting of bearer and possible bearer | help or harm directed by the mark | inheritance | population structure | linkage of mark and act | allele frequency |
| Costly signalling (Grafen/Spence) | signaller of hidden quality | other signallers, for the receiver's response | one display assessed by one receiver | receiver's response | inheritance of signalling and response rules | receivers | cost and benefit functions, quality distribution | signal level per quality |
| Lewis/Skyrms | sender strategy; receiver strategy | other strategies in own population | one state–signal–act round | payoff 1 or 0 to both | replication or reinforcement | the other population; state probabilities | states, signals, acts, payoffs | strategy frequencies |
| Cheap talk | sender with private state | — (one sender, one receiver) | one message | receiver's action | nothing (one-shot; equilibrium analysis) | — | bias b, prior | — |
| Batesian mimicry | mimic, model, predator | each other, across species | one predator attack | prey eaten or spared; predator learns | prey inheritance; predator memory | relative abundance of model | palatability | pattern frequencies; predator discrimination |
| Kin/cue recognition | cue allele and helping allele | other alleles | one accept/reject or help/refuse | fitness to cue-bearers | inheritance | parasites, mating system | matching rule | cue diversity |
| Immune self | lymphocyte clone | other clones | binding test against displayed peptide | death, survival or expansion of the clone | the surviving repertoire; memory cells | the body's own molecules; pathogens | MHC alleles of the individual; thymic display | the repertoire |
| Reputation | individual with action rule and assessment rule | others in the group | one observed donation decision | payoff, and a new score for the donor in each observer's list | scores (short term); inheritance or imitation of rules (long term) | observers; error rates | b, c, observation probability | scores; rule frequencies |
| Badge of status | individual with badge and fighting ability | flockmates, nestmates | one encounter: display, then avoidance, challenge or fight | access to a resource; aggression received; rank | individual memory of rank; inheritance of badge expression | group size and stability; resource value | fighting ability at the time | rank; badge distribution over generations |
| Levin 2019 | cell | (not framed as competition) | — | — | physiological network state | the tissue | ion channel and gap-junction hardware | coupling; boundary of the "Self" |

**Deterministic, random, energy, information.**
- Deterministic: replicator dynamics (ordinary differential equations) `[read, S11]`; equilibrium
  conditions in Grafen and in Crawford–Sobel `[read, S9, S14]`.
- Random: mutation; drift in finite populations; random pairing; the Moran and pairwise-comparison
  processes `[read, S4, S11]`; random generation of immune receptors `[read, S17]`; initial tags
  and tolerances drawn uniformly `[read, S1]`; errors of action and perception in reputation
  models `[read, S18]`. Skyrms: which convention arises "is a matter of chance" `[read, S12]`.
- Energy: in none of the models read is energy a variable. Costs are in fitness units. Penn and
  Számadó report that empirical workers used "energetic and other proximate costs as proxies for
  fitness" and treat that as a weakness `[read, S9]`. Traulsen and Nowak's β is said to behave like
  an inverse temperature, by analogy only `[read, S4]`.
- Information: Skyrms defines information quantity and content for a signal `[abstract, S13]`.
  Crawford–Sobel measure it by the fineness of the partition `[abstract, S14]`. In signalling
  theory "honest" is statistical: a signal need only be correct "on average", and the value of
  the information is how far it lets the receiver raise its fitness `[read, S15]`. Levin frames
  cell coupling as "infotaxis" and surprise minimisation `[read, S20]`.

---

## Over time

**Cycles.**
- Tag clusters rise, drift to higher tolerance, are invaded by an intolerant mutant with a nearby
  tag, and are replaced. "The cycle continues indefinitely" `[read, S1]`. The cycle needs a net
  drift toward tolerance; it enters by a saddle-node bifurcation `[read, S3]`.
- Chromodynamics: cooperation on one tag, invasion by same-tag defectors, collapse, re-founding on
  a new tag. Described as a "red queen" process `[read, S4]`.
- Kin-recognition loci with mutation can reach "a stable limit cycle" `[abstract, S16]`.
- Bacteriocin strains: rock-paper-scissors turnover among producer, immune and susceptible
  strains, which several toxin types can promote `[abstract, S8]`.
- Reputation: discriminators → drift to unconditional helpers → defectors `[read, S18]`.

**Collapse to one type or to no information.**
- Tags, if identical-tag units may refuse: cooperation collapses `[abstract, S2]`. Tags, without
  the tolerance drift: one cooperating group with one tag `[read, S3]`. Recognition and altruism
  inherited strictly together: unstable, altruism lost `[abstract, S5]`.
- Cue-based recognition with no second function: cue variety erodes (Crozier) `[read, S16]`.
- Lewis games with unequal state probabilities: pooling can be stable `[read, S11]`.
- Cheap talk with large bias: only babbling `[read, S14]`.
- Image scoring without drift or with real cost: eliminated `[abstract, S18]`.
- Müllerian mimicry: convergence on shared patterns, positive frequency dependence
  `[read, S15]`.

**Stable separation (the mark tracks the property).**
- Lewis, N = 2, equal probabilities: always a signaling system `[read, S11]`.
- Grafen/Spence: a separating equilibrium exists when marginal cost falls with quality
  `[read, S9]`. Existence is not arrival: in Spence's game under replicator and best-response
  dynamics separating equilibria "are unlikely to emerge", and partly communicative mixtures have
  larger basins than either pooling or separating (Wagner) `[abstract, S10]`. In the Sir Philip
  Sidney game states of no communication are stable and "more likely in cases where honest
  signalling should apply"; honest/deceptive mixtures with very low cost are stable
  `[abstract, S10]`.
- Leading eight under public information: ESS with high cooperation `[abstract, S18]`.
- Single-molecule green beards: persist; no cheat is available `[read, S4]`.

**Permanent variety.**
- MHC: balancing selection; alleles older than the species `[read, S17]`.
- Many co-occurring beard colours under loose linkage `[abstract, S5]`.
- Batesian systems: mimics generally fewer than models; mimic polymorphism in some cases
  `[read, S15]`.
- Private-assessment reputation: stable mixes of a mild rule, a simple rule and unconditional
  cooperators `[abstract, S18]`.
- Partial pooling in Lewis games, N > 2: a persistent state with some information `[read, S11]`.

**Arms races.**
- Dawkins and Krebs (1978): signallers evolve to manipulate, receivers to resist `[read, S15]`.
- Batesian: when mimics outnumber models, predators are selected to tell them apart; where the
  model is scarce, imperfect mimics are attacked more and mimics are driven to accuracy
  `[read, S15]`. From memory, models are also selected to move away from mimics `[memory]`.
- Cooperators coding new handshakes against defectors breaking them `[read, S4]`.

**Open-ended novelty.** No result on it in what I read. The tag and signalling models have a fixed
space of tags, signals and strategies. Novelty is movement inside that space. `[derived]`

**Conditions, collected.** b/c > 1 + 2u/v; b/c > (K+1)/(K−1); b/c > (2n−L)/L `[read, S4]`.
b/c = 1 + 2/√3 `[abstract, S6]`. q > c/b for image scoring `[abstract, S18]`. Marginal signalling
cost lower for higher quality `[read, S9]`. Resource value small relative to fighting cost, and
mismatched signallers suffer costs `[abstract, S19]`. Weak unit's gain from bluffing less than its
expected cost of fighting the strong `[read, S9]`. Riolo: at least 3 pairings per generation and
cost below about 0.3–0.4 of benefit `[read, S1]`.

---

## Edges

### Every documented way a mark comes apart from what it marks

1. **Mark without the behaviour, by mutation.** The green-beard cheat `[read, S7]`; Riolo's
   intolerant mutant `[read, S1]`; same-tag defectors `[read, S4]`.
2. **Mark and behaviour separated by recombination** when they are different genes
   `[abstract, S5, S16]`.
3. **Copying across species.** Batesian mimicry `[read, S15]`.
4. **Same mark, property absent in some bearers of one species.** Automimicry; the property depends
   on diet `[read, S15]`.
5. **Bluff by regrowth.** The fiddler crab's weaker regrown claw `[read, S15]`.
6. **Value falls as fakes become common.** Batesian protection depends on the model's abundance and
   toxicity. Automimicry persists only while the species is "on average, unprofitable"; if not,
   the population "rapidly crashes" `[read, S15]`.
7. **Pooling.** Every type shows the same mark; it says nothing `[read, S11, S14]`.
8. **Partial pooling.** The mark tells some states apart and lumps others `[read, S11]`.
9. **Hybrid equilibrium.** Some low types show the high mark some of the time, stably
   `[abstract, S10]`.
10. **Coarsening by conflict of interest.** Cheap-talk marks report only an interval
    `[abstract, S14]`.
11. **The mark tracks a different property from the one named.** Harris's sparrow darkness may be a
    badge of age, not status `[read, S19]`.
12. **The mark works in one population and not another.** *P. dominula* facial patterns: signal
    function found in North America; in Spain no evidence, including direct replications; mixed
    in Italy. About 80% of North American wasps have marks, about 20% in the Spanish population.
    Whether faces are used as signals "appears to vary geographically" `[read, S19]`.
13. **The textbook case may not hold.** House sparrow bib: updated meta-analytic effect "small,
    uncertain and overlapped zero"; unpublished studies' mean about zero; published effects
    shrinking with year; the bib "should not be unambiguously considered or called a badge of
    status" `[read, S19]`.
14. **Use of the mark erases the variety it needs.** Crozier `[read, S16]`.
15. **Receivers stop discriminating.** Tolerance drifts up when nothing selects against it; the
    authors liken it to "a loss of sensory discrimination" `[read, S1]`.
16. **Observers disagree.** One unit is good on one list and bad on another; the lists drift apart
    `[abstract, S18]`.
17. **Perception and execution errors.** A helper is seen as refusing `[read, S18]`.
18. **The checker is marked down for checking.** Image scoring `[read, S18]`.
19. **False reports about third parties.** Gossip "can also be used for spreading false rumours"
    `[read, S18]`.
20. **Unconditional types hollow out the system by drift**, with no deception at all
    `[read, S18]`.
21. **Self read as foreign and foreign read as self.** Autoimmunity when tolerance fails
    `[read, S17]`; tolerance of pathogens that resemble self `[memory]`; weakly self-reactive
    cells passing the test `[read, S17]`.
22. **Dispute over what is detected.** Self/non-self against danger/damage `[read, S17]`.
23. **Membership lost with no change in the unit's inherited make-up.** Tumours induced by a
    barrier alone `[read, S20]`.
24. **Behaviour changed while the mark stays.** In Tibbetts and Izzo the behaviour-only treatment
    also failed to establish dominance. A mismatch in either direction is penalised
    `[abstract, S19]`.
25. **A "Müllerian" partner is partly a parasite.** "Quasi-Batesian" mimicry; honest Müllerian
    mimicry "transforms incrementally" into Batesian bluff as defences weaken `[read, S15]`.
26. **Index reference broken by separation** in time or space `[read, S20]`.

### What the accounts are confused with

- **Handicap against condition-dependent signalling.** Penn and Számadó's thesis is that two
  different ideas of Zahavi's were merged and Grafen's model supports only the second
  `[read, S9]`.
- **Cost at equilibrium against cost of deviating.** Measuring what honest signallers pay does not
  test what keeps them honest `[abstract, S10; read, S9]`.
- **Proximate against evolutionary explanation.** "Too weak to roar" against "roaring costs the
  weak more" `[read, S9]`.
- **Index against handicap**: perhaps one continuum `[read, S9; abstract, S10]`.
- **Green beard against kin selection.** Tag clusters in Riolo's model are groups of common
  descent `[read, S1]`. From memory, later commentary treats tag-based donation as kin selection
  in a viscous population `[memory]`.
- **Indirect reciprocity against group selection.** Nowak and Sigmund warn the two should not be
  confused when populations are split into small groups `[read, S18]`.
- **Signal against cue.** A signal evolved because it changes receivers' behaviour to the sender's
  benefit; a cue (a rustle that gives a bird away) did not `[read, S15]`.
- **"Honest" in the technical sense against the everyday sense.** No intent is implied
  `[read, S15]`.

### What is disputed

- Whether the Handicap Principle has any support `[read, S9]`.
- Whether Riolo's result is cooperation by similarity or an artefact of forced donation
  `[abstract, S2]`.
- Whether badges of status exist as described `[read, S19]`.
- Whether genetic kin recognition can maintain itself without outside selection
  `[read, S16; abstract, S16]`.
- Whether real green beards matter beyond microbes. Gardner and West: unlikely to be important
  "in organisms such as humans" `[abstract, S8]`. Madgwick et al.: an "ongoing explosion in
  claimed discoveries" and a need to drop the cartoon version `[abstract, S8]`.
- Whether the immune system sorts by self at all `[read, S17]`.
- Whether replicator dynamics is the right dynamics for human convention (Young's criticism)
  `[read, S12]`.

### Where the name misleads

- "Costly signalling": at the honest equilibrium the signal may be free `[abstract, S10]`.
- "Tag-based cooperation without reciprocity": works through shared ancestry `[read, S1]`.
- "Kin recognition": in mammals mostly recognition of familiarity `[read, S17]`.
- "Self-recognition" in immunity: the system does not recognise self; it has lost the detectors
  that would `[derived from S17]`.
- "Honest signal": may be honest only on average, with a stable minority of fakes `[read, S15]`.

---

## Against his words

One entry per statement. SUPPORT, CUTS AGAINST and CANNOT EXPRESS are my readings `[derived]`,
each tied to a source. Where I match one of his words to a term of the field, that is `[mapping]`.

**A. "there is only one type of expression. expressions don't impose their adjudication on other
expressions."**
- SUPPORT. Private-assessment models have exactly this structure: each unit keeps its own list,
  and reputation "is in the eyes of the beholder" `[read, S18]`. One-population models (Riolo;
  Traulsen–Nowak) have one kind of unit `[read, S1, S4]`.
- CUTS AGAINST. Where assessments are not shared, most leading-eight rules "cease to be stable";
  the authors name "synchronized reputations" as the requirement `[abstract, S18]`. Milder rules
  survive, in a mix with unconditional cooperators `[abstract, S18]`.
- CUTS AGAINST. In the badge literature the mark stays honest because other units do impose
  something on the bearer: aggression on a mismatch `[abstract, S19]`. It is not a verdict, but it
  is one unit's assessment acting on another.
- CUTS AGAINST "only one type". Signalling games usually have two roles with different interests,
  sender and receiver; Lewis–Skyrms dynamics use two populations `[read, S11]`. Mimicry has three
  parties `[read, S15]`.

**B. "tags are not a timely status. they are fundamental. the changing nature of them within a
system only has to do with simulating them against the system itself, that is simulation on both
levels."**
- The literature's "arbitrary" against his "fundamental". In the tag models the tag's value is
  arbitrary and what it indicates is a fact about the present population. Which tag hosts
  cooperation changes from one period to the next `[read, S1, S4]`. In those models a tag is a
  timely status in the plain sense. CUTS AGAINST "not a timely status".
- Reputation scores are a status by construction: reset by each observed act `[read, S18]`. CUTS
  AGAINST.
- The marks the field would call fundamental are index signals and single-molecule green beards:
  the mark is the property or is made by it `[read, S9, S4]`. SUPPORT for "fundamental" as a kind
  of mark that exists. But these are the marks that are **not** earned or kept by contest. Nothing
  tests them because nothing can fake them.
- So the field has "fundamental and untested" and "tested and time-bound". I found no account of
  a mark that is both fundamental and kept by ongoing contest. The nearest is the badge: the
  ability is a property of the unit, the badge is a claim about it, and the contest checks the
  claim. There the property is the fundamental thing and the mark is the status. `[derived]`
- `[mapping]` His twelve names (`falsifiable`, `heritable`, ...) read as names of properties. His
  verbs ("earned, kept, adjudicated") are the field's verbs for marks. The field has no single
  word covering both.
- SUPPORT for "the changing nature ... only has to do with simulating them against the system
  itself". In every model here the value of a mark is frequency-dependent: defined only against
  the current population. A warning mark's worth is set by how many fakes there are
  `[read, S15]`; a tag's by who else carries it `[read, S1]`.
- CUTS AGAINST "only". Marks also change through mutation, drift and outside pressure. Crozier's
  paradox is resolved only by selection from outside the recognition system (parasites, mating)
  `[read, S16]`. MHC variety is held by pathogens `[read, S17]`. Perception error alone moves
  reputations `[abstract, S18]`.
- CANNOT EXPRESS "simulation". The field's word is contest, encounter, interaction or game. The
  encounters are real events with fitness consequences, not runs of a model.

**C. "the simulation happens between expressions ... within units there is also simulation but that
stays confined to the boundaries of that unit's competencies ... traversing counterfactuals ...";
expressions "die out or evolve".**
- SUPPORT for two levels. The immune system tests its detectors against the body's own molecules
  inside the thymus before releasing them; the outcomes that matter then happen outside
  `[read, S17]` `[mapping]`. Grafen's model assumes each male "(somehow)" knows its own quality
  and chooses a signal level `[read, S9]`. Each unit in private-assessment models runs its own
  bookkeeping `[abstract, S18]`.
- SUPPORT for counterfactuals mattering. Honesty is held by the cost of the deviation that is not
  made `[abstract, S10]`. RHP is defined by a fight "if one were to take place" `[read, S22]`.
- CANNOT EXPRESS "traversing counterfactuals" as something a unit does. In these models the
  counterfactual is explored by the population through mutants that actually occur. No unit
  deliberates.
- SUPPORT "die out or evolve": the standard assumption everywhere here.

**D. "this is how tags will be earned, kept, adjudicated ... expressions naturally evolve ...
subjected to many natural probes and tests through essentially ongoing warfare."**
- SUPPORT. The testing hypothesis is this: a free mark kept honest by repeated challenge
  `[abstract, S19]`. Batesian systems are kept in check by predators sampling `[read, S15]`.
- CUTS AGAINST. Signals of fighting ability exist to **avoid** fighting. Badges settle contests
  only when the resource is worth little relative to a fight `[abstract, S19]`. Testing is
  occasional: it is not worthwhile to test every signal `[read, S15]`.
- CUTS AGAINST. Many reliable marks are kept with no contest: index signals; common-interest
  signalling; adhesion green beards `[read, S9, S11, S4]`.
- CUTS AGAINST. The best-known empirical case of contest-kept badges is in doubt `[read, S19]`.
- CUTS AGAINST "earned". Only reputation is earned by acts. Tags are inherited; badges are grown;
  self-status comes from having been present. `[derived]`
- CANNOT EXPRESS "adjudicated" without an assessor. In reputation models the assessor is every
  observer, each using an assessment rule `[read, S18]`.

**1. "the game theory primitive is indeed a theory of everything ... simulations are on loop
everywhere all the time."**
- SUPPORT in spirit. Skyrms applies one sender–receiver game from bacteria to apes `[read, S12]`.
  Huttegger et al.: information transfer between senders and receivers "is essential to all life"
  `[read, S11]`. Levin lists game theory among the frames for compound individuals `[read, S20]`.
- CUTS AGAINST. The same paper warns its models are "not structurally stable" `[read, S11]`.
  Economists found signalling games have "a multiplicity of equilibrium outcomes" and give no
  general explanation of reliability `[read, S9]`. The game does not fix the outcome.
- CANNOT EXPRESS "theory of everything".

**2. "no 'rules' per se. we want things that elegantly allow for the natural formation of
boundaries of competency. tooling and context are good ways to do this."**
- SUPPORT. Holland's tags are a mechanism of "aggregation and boundary formation" with no
  authority `[read, S1]`. Tag clusters form and dissolve unaided `[read, S1]`. Levin's boundary
  forms by coupling `[read, S20]`.
- CUTS AGAINST "no rules". Every model has a fixed rule of interaction supplied by the modeller.
  Roberts and Sherratt's point is that Riolo's success came from one such built-in rule
  `[abstract, S2]`. The reputation literature's central objects are called "assessment rules",
  "action rules" and "social norms"; they are carried by the units, not by a judge, and they are
  rules `[read, S18]`. In this field "no judge" does not mean "no rules".
- CANNOT EXPRESS "tooling and context".

**3. "boundaries that form naturally ... organelles ... milieus of competency."**
- SUPPORT. Greenbeard cliques: cooperating subsets that need not be kin `[read, S7]`. Dominant tag
  clusters `[read, S1]`. Levin's coupled cell collectives with larger goals `[read, S20]`.
  Self/non-self allorecognition against cheater cells entering by fusion `[read, S17]`.
- CUTS AGAINST permanence. Tag-cluster boundaries are transient: they exist in order to be invaded
  and replaced `[read, S1, S4]`. Levin's boundary "can change rapidly" `[read, S20]`.
- From memory, organelles arose by one lineage being engulfed and retained (endosymbiosis), not
  by recognition marks `[memory]`. Outside what I read.

**4. "a stable environment outside timespace ... the SIMULATIONS THEMSELVES be the tests for what
rules etc. the geometry is the invariant".**
- SUPPORT `[mapping]`. In every model the game (states, signals, acts, payoffs; b and c) is fixed
  and outside the dynamics. What the contests determine is which conventions and marks hold.
- CUTS AGAINST. The fixed game does not determine the outcome. Which convention appears is chance
  `[read, S12]`; whether signalling appears at all depends on N, on state probabilities, on
  mutation and on population size `[read, S11]`. The invariant under-determines what is selected.
- CANNOT EXPRESS "outside timespace".

**5. "We must maximally use evolutionary game theory"; "So quantum game theory".**
- SUPPORT for the first: this whole literature is evolutionary game theory applied to marks.
- CANNOT EXPRESS the second. Nothing I read uses quantum game theory. The only physics borrowed is
  statistical: β as an inverse temperature `[read, S4]`, and the name "chromodynamics", a pun on
  beard colour `[read, S4]`.

**6. Hoffman: game theory "is the best we've got in quantum to show predictability".**
- CANNOT EXPRESS; outside the field.
- Adjacent `[read, S15]`: signals need only be right "on average", and their value is the fitness
  the receiver gains. A mark's meaning is measured in fitness, not in truth. From memory this is
  close to Hoffman's own evolutionary-game result that perception tuned to fitness beats
  perception tuned to truth `[memory]`.

**7. "rabbit fox thomas calculus as a way to sort of position things in expressionspace ... game
theoretical, evolutionary, with the deterministic substrate following from A".**
- SUPPORT `[mapping]`. Predator–prey-like cycles are the commonest dynamic of marks: tolerant
  against intolerant `[read, S3]`; cooperators fleeing defectors through tag space `[read, S4]`;
  rock-paper-scissors among toxin strains `[abstract, S8]`. Antal et al. place units in a
  phenotype space and let cooperation depend on distance `[abstract, S6]`. Replicator dynamics is
  deterministic `[read, S11]`. From memory, the replicator equation is formally equivalent to a
  Lotka–Volterra system (Hofbauer) `[memory]`.
- If "thomas" is René Thom: Traulsen and Schuster locate the onset of oscillation at a saddle-node
  bifurcation `[read, S3]`. I found no use of Thom's catastrophe theory in this literature.
- CUTS AGAINST a purely deterministic substrate. The cycles in finite populations are driven by
  mutation and drift. A new cooperative tag starts as one neutral individual and spreads by
  "neutral drift" first `[read, S4]`. Traulsen and Schuster's oscillation needs a random drift
  term `[read, S3]`.

**8. "the exterior field is where simulations happen. the interior feeds into those dynamics, and
then also is sorted inherently based on outcomes of simulations."**
- SUPPORT `[mapping]`. Interior = the hidden property; exterior = the mark and the encounter. The
  interior feeds the encounter (strength decides the fight that follows a challenge); the outcome
  sorts the units (rank; survival) `[abstract, S19]`.
- CUTS AGAINST "sorted inherently". The sorting is by the mark and the encounter, and they can
  misreport the interior in the 26 ways listed in Edges. RHP "does not always prevail"
  `[read, S22]`.

**9. "what is evolutionarily adaptive? ... both deterministic and thermodynamic ...
information-theoretical, the way a bit is causally related to thermodynamics."**
- CUTS AGAINST / CANNOT EXPRESS. In this field what is adaptive is not derived. Fitness payoffs
  are inputs. No model I read ties a signal's cost to thermodynamics or a bit of signal
  information to energy. Where energy was used as a stand-in for fitness cost, the critics count
  it an error `[read, S9]`.
- SUPPORT, partial. Information measures for signals exist `[abstract, S13]`. Levin's account is
  explicitly informational `[read, S20]`. Deacon's index rests on physical correlation
  `[read, S20]`.
- One finding bears directly on a bit–cost link: an honest signal can be free at equilibrium
  `[abstract, S10]`. In these models reliable information does not require spent cost.

**10. "these are just instances of [expression] v [expression] simulations. there is no conflict.
there is no 'resolution'. there is only evolutionary game theoretical simulations."**
- SUPPORT. No model has a resolution step. There are encounters and their fitness consequences.
- CUTS AGAINST "there is no conflict". "Conflict of interest" between sender and receiver is the
  field's central variable. It decides whether free marks can carry information at all: none
  under full conflict, full under common interest, a coarse partition between
  `[abstract, S14; read, S11]`. The field cannot state its main results without the word.

**11. "there is no superseding there is no ruling. there are only expressions and attributive tags.
rules do not exist."**
- SUPPORT for "no ruling": nothing in any model rules.
- CUTS AGAINST "no superseding". Replacement is the basic event: a new dominant tag cluster
  replaces the old `[read, S1]`; one norm displaces another `[abstract, S18]`.
- CUTS AGAINST "rules do not exist": see 2. Units carry strategies, which are rules mapping what
  is observed to what is done; without them a model has no dynamics.
- CANNOT EXPRESS "attributive tags" as distinct from properties (see B).

---

## Taken as given

What the theories need supplied before they say anything. Facts about the theories. `[derived]`
from the sources named.

1. **A payoff structure.** b and c; V and the cost of fighting; cost and benefit functions of
   signal level and quality. Never derived inside the model `[S1, S4, S9, S18, S19]`.
2. **What counts as an encounter and who meets whom.** Random pairing; well-mixed or spatial; how
   many pairings per generation. Riolo's result flips between 2 and 3 pairings `[S1]`.
3. **A fixed strategy space and mark space.** Tags in [0,1]; K tags; N signals; binary good/bad.
   The space does not grow `[S1, S4, S11, S18]`.
4. **A hard-wired response rule linking mark to act.** Donate if within tolerance; help if good
   `[S1, S2, S18]`.
5. **An update rule.** Replicator equation; Moran process; pairwise comparison with intensity β;
   copy the better of two `[S1, S4, S11]`.
6. **Mutation rates and their structure**: in particular whether mark and behaviour mutate
   together (u and v; linkage) `[S4, S5]`.
7. **Heritability or copying fidelity** of both mark and behaviour `[S1]`.
8. **That the mark is perceivable**, and at what error rate `[S7, S18]`.
9. **That a hidden property exists and varies** (quality, RHP, toxicity, kinship) `[S9, S22]`.
10. **That each unit's signal can depend on its own property**: units "somehow" know their own
    quality `[S9]`.
11. **The degree of common or conflicting interest** `[S11, S14]`.
12. **Prior probabilities of the states** `[S11, S14]`.
13. **Who observes an act and whether assessments are shared** `[S18]`.
14. **An assessment rule held by each observer** `[S18]`.
15. **Population size** (infinite for replicator results; small for drift results) `[S11, S4]`.
16. **For Crozier's paradox to resolve: a selection pressure from outside** the recognition system
    `[S16]`.
17. **For the immune case: a protected stage at which detectors are tested** before use, and a
    display of what is to count as self `[S17]`.
18. **For index signals: a physical production process** tying mark to property `[S9, S20]`.
19. **For Peirce and Deacon: an interpreter.** A sign signifies only in being interpreted `[S20]`.
20. **For Levin: the channel and gap-junction hardware**, and a drive to reduce surprise `[S20]`.
21. **Fitness as the single currency**, into which energy, time and risk are converted without the
    conversion being modelled `[S9]`.

---

## Not read

**Wanted and not read (primary texts).**
- Holland, *Hidden Order* (1995) and the 1993 working paper on tags. Known only through Riolo's
  one sentence and a search summary.
- Hamilton (1964); Dawkins, *The Selfish Gene* and *The Extended Phenotype*.
- Zahavi (1975, 1977); Zahavi and Zahavi (1997). Known through Penn and Számadó, who are critics.
- Grafen (1990a, b). Same.
- Maynard Smith and Harper, *Animal Signals* (2003). Their 1988 paper by abstract only.
- Lewis, *Convention* (1969); Skyrms, *Signals* (2010) and *Evolution of the Social Contract*.
- Crawford and Sobel (1982) beyond the abstract.
- Rohwer (1975, 1977); Rohwer and Rohwer (1978); Rohwer and Ewald (1981). The journal archive
  returned no PDF. The dyeing results above rest on a popular essay, Wikipedia, and one search
  summary, and these do not fully agree.
- Møller (1987), Tibbetts and Dale (2004), Tibbetts and Izzo (2010): abstracts only.
- Roberts and Sherratt (2002) and the reply: abstracts only.
- Jansen and van Baalen (2006): abstract only.
- Gardner and West (2010); Keller and Ross (1998); Queller et al. (2003); Smukalla et al. (2008);
  Madgwick et al. (2019): abstracts or Wikipedia only.
- Crozier (1986): through Holman et al. only.
- Számadó (2011); Hurd (1995, 1997); Getty (1998, 2006); Lachmann et al. (2001) full text.
- Ohtsuki and Iwasa (2004, 2006); Leimar and Hammerstein (2001); Sugden (1986); Hilbe et al.
  (2018); Uchida (2010); Okada et al. (2018): abstracts, plus Nowak and Sigmund's review.
- Deacon, *The Symbolic Species* and *Incomplete Nature*. Read instead: Deacon's 2011 chapter.
- Peirce's own papers. Read instead: the Stanford Encyclopedia entry.
- Levin after 2019.
- Enquist and Leimar (1983); Parker (1974); Maynard Smith and Parker (1976).
- Dale, Lank and Reeve (2001); Tibbetts and Dale (2007).
- Searcy and Nowicki (2005); Bradbury and Vehrencamp.
- Penn and Számadó (2020): read the abstract, the start of the introduction, sections VI(2)–(3)
  and VII(1)–(6). Sections II–V, VI(1), VII(7)–(8), VIII and IX not read.
- Sánchez-Tójar et al. (2018): read the discussion and part of the review exchange, not methods.
- Holman et al. (2013): read abstract, background and conclusions, not the model.

**Every claim made from memory** (each is marked `[memory]` where it appears):
ESS definition and its date; Gardner and West's two axes; that defenders of the handicap idea
remain; Skyrms's measure of information quantity; the general formula for the number of
cheap-talk partition cells; that pathogens resembling self are tolerated; Levin's claim about gap
junctions erasing the origin of a memory; Dale, Lank and Reeve on identity marks; the sequential
assessment game; that models evolve away from mimics; that tag-based donation is treated as kin
selection by later commentary; endosymbiotic origin of organelles; Hoffman's fitness-beats-truth
result; replicator/Lotka–Volterra equivalence.

**Tool notes.** Wikipedia's API rate-limited heavily. Europe PMC gave full text only for
open-access articles. Nature and Springer pages gave abstracts. PMC and Cell refused. No PDF text
tool was installed; I used a small local PDFKit script.

---

## Sources

- **S1** Riolo, Cohen, Axelrod (2001), *Nature* 414:441–443. Full text read.
  https://public.websites.umich.edu/~axe/research/EC_wo_reciprocity.pdf
- **S2** Roberts and Sherratt (2002), *Nature* 418:499–500, https://www.nature.com/articles/418499b ;
  reply, https://www.nature.com/articles/418500a . Abstracts.
- **S3** Traulsen and Schuster (2003), arXiv cond-mat/0307422. https://arxiv.org/abs/cond-mat/0307422
- **S4** Traulsen and Nowak (2007), *PLoS ONE* 2:e270. https://doi.org/10.1371/journal.pone.0000270
- **S5** Jansen and van Baalen (2006), *Nature* 440:663. https://www.nature.com/articles/nature04387
- **S6** Antal, Ohtsuki, Wakeley, Taylor, Nowak (2009), *PNAS*. https://doi.org/10.1073/pnas.0902528106
- **S7** Wikipedia, "Green-beard effect". https://en.wikipedia.org/wiki/Green-beard_effect
- **S8** Gardner and West (2010), https://doi.org/10.1111/j.1558-5646.2009.00842.x ; Queller et al.
  (2003), https://doi.org/10.1126/science.1077742 ; Smukalla et al. (2008),
  https://doi.org/10.1016/j.cell.2008.09.037 ; Biernaskie, Gardner, West (2013),
  https://doi.org/10.1111/jeb.12222 ; Madgwick, Belcher, Wolf (2019),
  https://doi.org/10.1016/j.tree.2019.08.001 . Abstracts.
- **S9** Penn and Számadó (2020), *Biological Reviews* 95:267–290. https://doi.org/10.1111/brv.12563
- **S10** Lachmann, Számadó, Bergstrom (2001), https://doi.org/10.1073/pnas.231216498 ; Zollman,
  Bergstrom, Huttegger (online 2012), https://doi.org/10.1098/rspb.2012.1878 ; Huttegger and Zollman
  (2010), https://doi.org/10.1098/rspb.2009.2105 ; Wagner (2013), https://doi.org/10.3390/g4020163 ;
  Biernaskie, Grafen, Perry (2014), https://doi.org/10.1098/rspb.2014.0876 ; Higham (online 2013),
  https://doi.org/10.1093/beheco/art097 . Abstracts.
- **S11** Huttegger, Skyrms, Smead, Zollman (2010), *Synthese* 172:177–191.
  https://doi.org/10.1007/s11229-009-9477-0
- **S12** Stanford Encyclopedia of Philosophy, "Convention". https://plato.stanford.edu/entries/convention/
- **S13** Skyrms (2010), "The flow of information in signaling games".
  https://doi.org/10.1007/s11098-009-9452-0 . Abstract.
- **S14** Crawford and Sobel (1982), https://doi.org/10.2307/1913390 (abstract); Wikipedia "Cheap
  talk", "Signaling game", "Lewis signaling game". https://en.wikipedia.org/wiki/Cheap_talk
- **S15** Wikipedia "Signalling theory", "Handicap principle", "Batesian mimicry", "Müllerian
  mimicry", "Automimicry". https://en.wikipedia.org/wiki/Signalling_theory
- **S16** Holman, van Zweden, Linksvayer, d'Ettorre (2013), *BMC Evol. Biol.* 13:211.
  https://doi.org/10.1186/1471-2148-13-211 ; Rousset and Roze (2007),
  https://doi.org/10.1111/j.1558-5646.2007.00191.x (abstract).
- **S17** Wikipedia "Kin recognition", "Major histocompatibility complex", "Central tolerance",
  "Immune tolerance", "Clonal selection", "Danger model", "Allorecognition".
  https://en.wikipedia.org/wiki/Central_tolerance
- **S18** Nowak and Sigmund (2005), "Evolution of indirect reciprocity", IIASA IR-05-079 version of
  the *Nature* review. https://pure.iiasa.ac.at/id/document/73313 ; Nowak and Sigmund (1998),
  https://www.nature.com/articles/31225 ; Ohtsuki and Iwasa (2004),
  https://doi.org/10.1016/j.jtbi.2004.06.005 , (2006) https://doi.org/10.1016/j.jtbi.2005.08.008 ;
  Leimar and Hammerstein (2001), https://doi.org/10.1098/rspb.2000.1573 ; Hilbe et al. (2018),
  https://doi.org/10.1073/pnas.1810565115 ; Uchida (2010),
  https://doi.org/10.1103/PhysRevE.82.036111 ; Okada, Sasaki, Nakai (2018),
  https://doi.org/10.1016/j.jtbi.2018.06.018 . Abstracts except the first.
- **S19** Maynard Smith and Harper (1988), https://doi.org/10.1098/rstb.1988.0065 ; Møller (1987),
  https://link.springer.com/article/10.1007/BF00300675 ; Tibbetts and Dale (2004),
  https://www.nature.com/articles/nature02949 ; Tibbetts and Izzo (2010),
  https://doi.org/10.1016/j.cub.2010.07.042 ; Tibbetts and Sheehan (2011),
  https://doi.org/10.1111/j.1439-0310.2011.01967.x (abstracts). Ehrlich, Dobkin, Wheye, "Bird
  Badges", https://web.stanford.edu/group/stanfordbirds/text/essays/Bird_Badges.html (read).
  Wikipedia "Harris's sparrow", "Polistes dominula" (read). Sánchez-Tójar et al. (2018), *eLife*
  7:e37385, https://doi.org/10.7554/eLife.37385 (read in part). Sheehan and Jernigan (2024),
  https://par.nsf.gov/servlets/purl/10543465 (read in part). *Condor* 98:636–639 (1996) and *Auk*
  105:424–427 (search summaries only), https://sora.unm.edu/sites/default/files/journals/condor/v098n03/p0636-p0639.pdf
- **S20** Deacon (2011), "The symbol concept", https://anthropology.berkeley.edu/sites/default/files/symbol_concept.pdf
  (read); Port's notes on Deacon, https://legacy.cs.indiana.edu/~port/teach/500/deacon.signs.html
  (summary); Wikipedia "Incomplete Nature" (read in part). Stanford Encyclopedia, "Peirce's Theory
  of Signs", https://plato.stanford.edu/entries/peirce-semiotics/ (read in part). Levin (2019),
  *Front. Psychol.* 10:2688, https://doi.org/10.3389/fpsyg.2019.02688 (read in part).
- **S21** Johnstone (1996), https://doi.org/10.1098/rstb.1996.0026 ; Candolin (2003),
  https://doi.org/10.1017/S1464793103006158 ; Guindre-Parker et al. (2012),
  https://doi.org/10.1093/beheco/ars215 . Abstracts.
- **S22** Wikipedia, "Resource holding potential". https://en.wikipedia.org/wiki/Resource_holding_potential
- **S23** Hammond and Axelrod (2006), "The evolution of ethnocentrism",
  https://doi.org/10.1177/0022002706293470 . Abstract; not used above beyond confirming that
  in-group favouritism on arbitrary tags can support cooperation in one-move games.
- **S24** Search summary of book notes on Holland's *Hidden Order*, https://blas.com/hidden-order/ .
  Not opened.
