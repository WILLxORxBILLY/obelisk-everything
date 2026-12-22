# Prior art: what does the version of factspace a cell holds decide for that cell?

factspace-version research, session 62d1a55c, 2026-11-10. No tracker issue (the lead's brief says so and
gives this citation line instead). Agent-written by the sources subagent (Skyfire role), strand 1 of
`brief.md` in this folder. Prior art only: it can motivate a candidate meaning, it adopts none, and it
selects none. Not reviewed.

## His words (as quoted in `brief.md` and in the header of `theory/proofs/lean/Obelisk/StaleFactspace.lean`)

- The question put to him had four drawn options: "where on the cone's surface it is pulled toward
  (pick); how hard it is pulled; nothing about motion, only persuasion; not yet known." (The option
  wording is the head's, not his.)
- His answer: "i dont know this is a research question so lets research it".
- Turn 8 (verbatim in the Lean header): "definitely cell memory. my hypothesis is that the outside
  dynamics will not sort of update their orientation to new order (new facts) until they are excited or
  activated with respect to that structural factspace. i know i'm sloppily saying this, but some agientic
  cells on the outside cluster and move etc on the basis of stale factspace, and it is only through
  persuasion that they are activated to orient around an updated projection of order or factspace".
- Turn 7: new facts held by inner cells that "update with new content".
- Also his: "a cell can be highly excited and still not update its priors".

He called the turn-8 statement a hypothesis. Nothing below treats it as a claim.

## How this was done, and what was read

Discovery used web search (standard mode) for: sticky information; epidemiological expectations;
staleness-aware asynchronous SGD; the Proskurnikov–Tempo tutorials; distributed event-triggered
multi-agent control; Bayesian persuasion; play/Preisach hysteresis in opinion or expectation models;
logical clocks and version vectors; eventual consistency; expressed versus private opinion models.
Search snippets were used only to find documents. Every source cited below as evidence was opened, and
each entry says how much of it was read. Where a primary source was not opened, it is named only as
"not opened" and nothing is claimed from it.

The four candidate meanings are the headings. Each entry gives: the exact citation; what the source
shows (stated as the source states it, with a locator); how it maps onto `StaleFactspace` (agent's
mapping); and how close it is to his words (agent's judgment). The structure in
`StaleFactspace.lean` that is being compared: versions indexed by whole numbers; a current index `cur`
that only moves forward; a held index `held l n` per cell; `law`: the held index changes only at a
moment the cell is `persuaded`; `staleness l n = cur n − held l n`; version contents unused; nothing
links the held version to place or motion (`exists_over`, `transport`).

---

## (1) The held version sets the agent's target or setpoint (where it is pulled toward)

**1a. Friedkin–Johnsen and Taylor models, via the tutorial.** Proskurnikov, A. V. and Tempo, R.
(2017), "A tutorial on modeling and analysis of dynamic social networks. Part I", *Annual Reviews in
Control* 43, 65–79 (volume and pages as printed in Part II's reference list; arXiv:1701.06307, read in
the arXiv HTML: §3.6, §5 including eqs. (13)–(14) and Definition 17, §6 including eq. (20) and
Theorem 21). The primary papers, Friedkin and Johnsen (1990), "Social influence and opinions",
*J. Math. Sociol.* 15(3–4), 193–205, and Friedkin and Johnsen (1999), *Advances in Group Processes* 16,
1–29 (both as listed in the tutorial's references [123], [125]), were **not opened**.
What the source shows: in the Friedkin–Johnsen model x(k+1) = ΛWx(k) + (I − Λ)u (eq. 20), u is "a
constant vector of the agents' prejudices"; when λᵢ < 1 the agent is "'anchored' to its prejudice uᵢ
and factors its into any opinion iteration" (§6). "In the Friedkin-Johnsen theory ... it is supposed
traditionally that u = x(0), i.e. the prejudices of the agents are their initial opinions", on the
assumption that prejudices "have been formed by some exogenous conditions, which influenced the group in
the past; in this sense the vectors of prejudices u and initial opinions x(0) store the information
about the group's history" (§6). The final opinion of any agent is "a convex combination of the
prejudices and final opinions of P-independent agents" (Theorem 21, eq. 23). In the continuous Taylor
form ẋᵢ = Σaᵢⱼ(xⱼ − xᵢ) + γᵢ(uᵢ − xᵢ) (eq. 14), an agent closed to others' influence has opinion that
"converges to its prejudice ... and γᵢ regulates the convergence rate" (§5.1).
Mapping (agent's): this is the cleanest formal precedent for "an old reference held by the agent sets
where it is pulled": the held u is literally a past state of the system, and it is a fixed point the
agent's update is drawn toward. Two differences matter. The anchor never updates in FJ (no persuasion
event changes u), so FJ is the "never persuaded" cell of `held_eq_start_of_never_persuaded`, not the
general case. And the strength of the pull is a separate parameter (λᵢ or γᵢ), not something the held
reference determines.
Closeness to his words: close to "cluster and move etc on the basis of stale factspace": FJ agents
do move (they pool neighbours' opinions) while being pulled toward an old reference, and stubborn
anchors are a named cause of cluster formation (§3.6). FJ has no "updated projection" to orient to.

**1b. Sticky information.** Mankiw, N. G. and Reis, R. (2002), "Sticky information versus sticky
prices: a proposal to replace the New Keynesian Phillips curve", *Quarterly Journal of Economics*
117(4), 1295–1328 (author-hosted copy of the published version; I read the introduction, pp.
1295–1297, and the appendix prose; the model equations in §I.B did not survive my text extraction and
were **not read**).
What the source shows: "we assume that each period a fraction of the population updates itself on the
current state of the economy and computes optimal prices based on that information. The rest of the
population continues to set prices based on old plans and outdated information" (p. 1295–1296); in the
appendix, "the agents represented by the second term are still setting prices based on their old
information sets".
Mapping: each firm holds an information vintage (a version index: the period it last updated), and the
held vintage determines the price it sets, which is its action. Updating goes to the *current* state,
never an older one. The update event is an exogenous random draw ("a fraction ... each period"), not
persuasion by another agent.
Closeness: close to "on the basis of stale factspace" and to a held version index; far from "only
through persuasion": nobody persuades a firm. (Carroll's epidemiological expectations model, in which
households absorb professional forecasters' views from news, would be closer on that point, but I could
not read it; see "Not covered".)

**1c. Event-triggered agreement with held neighbour values.** Dimarogonas, D. V., Frazzoli, E. and
Johansson, K. H. (2012), "Distributed event-triggered control for multi-agent systems", *IEEE
Transactions on Automatic Control* 57(5), 1291–1297, DOI 10.1109/TAC.2011.2174666 (author-hosted copy,
read in full).
What the source shows: each agent moves by ẋᵢ = uᵢ with uᵢ(t) = −Σⱼ∈Nᵢ (xᵢ(tᵢₖ) − xⱼ(tⱼₖ′₍ₜ₎)) (eq. 9),
where tⱼₖ′ is "the last event time of agent j. Hence, each agent takes into account the last update
value of each of its neighbors in its control law" (§IV, p. 1293). Between events the input "is held
constant in a zero-order hold fashion" (eq. 3). An event (an update of the held value) is triggered when
the gap between the held and the actual state reaches a threshold (eq. 11). All agents still converge to
their initial average (Theorem 3).
Mapping: the held values (the agent's own last broadcast state and its neighbours') determine the
direction and size of each agent's motion: the agent moves toward the average of held neighbour values.
This is a formal case of agents that "move ... on the basis of" outdated shared values, with movement
genuinely in a space. The update gate is endogenous (a discrepancy threshold), not persuasion.
Closeness: closest of all sources to "cluster and move etc on the basis of stale" values, because
motion is literally driven by held stale values. Far from persuasion: the trigger is the agent's own
error, not another's influence.

**1d. Bayesian persuasion: the default action.** Kamenica, E. and Gentzkow, M. (2011), "Bayesian
persuasion", *American Economic Review* 101(6), 2590–2615 (author-hosted copy; read §I.A–B, pp.
2593–2595, and the opening of §II).
What the source shows: "Sender and Receiver share a prior μ₀"; after a signal realization the Receiver
"forms the posterior μₛ using Bayes's rule and takes an action from the set a*(μₛ) = argmax E_μₛ[u(a, ω)]";
"We refer to â(μ₀) as the default action" (§I.A, p. 2594). "A distribution of posteriors induced by a
signal determines a distribution of Receiver's actions" (§I.B, p. 2595).
Mapping: the belief the receiver holds determines what it does; with no persuasion (an uninformative
signal) it acts on its prior, the "default action". Persuasion changes the held belief and through it
the action. This is the formal shape of "only through persuasion ... orient around an updated
projection", with the caution that in Kamenica–Gentzkow the prior is common, current, and not "stale":
nothing in the model has versions or a world that moves on.
Closeness: close on the persuasion side; the "stale" side is absent.

**1e. Levin: stored target morphology.** Durant, F., Morokuma, J., Fields, C., Williams, K., Adams,
D. S. and Levin, M. (2017), "Long-term, stochastic editing of regenerative anatomy via targeting
endogenous bioelectric gradients", *Biophysical Journal* 112(10), 2231–2243, DOI
10.1016/j.bpj.2017.04.011 (PMC5443973; read abstract, introduction, and results through Fig. 4;
retained source 16 in `theory/REFERENCES.md`). Levin, M. (2014), "Endogenous bioelectrical networks
store non-genetic patterning information during development and regeneration", *Journal of Physiology*
592(11), 2295–2305 (PMC4048089; read the planarian passage and Fig. 2; retained source 17).
What the sources show: target morphology is "the anatomical configuration that, once reached, causes
regenerative growth and extensive remodeling to cease" (Durant, introduction). A brief perturbation
leaves "morphologically normal" planaria whose "altered pattern memory is revealed only upon
regeneration, despite their normal anatomical phenotype" (Durant, results); "Current morphology does not
necessarily represent target morphology" (Durant, Fig. 2 caption); "target morphology (the form to make
upon future injury) can be edited to be different than current morphology". The stored pattern is a
"bistable pattern memory switch", and "experimental reversals of bioelectric state reset subsequent
regenerative morphology back to wild-type" (abstract). Levin 2014 Fig. 2 is titled "Stable inheritance
of target morphology change after physiological perturbation".
Mapping: the held pattern sets the target the tissue builds toward, and it is expressed only when the
animal is cut. Two distinct events appear: injury, which makes the held target act, and an instructive
bioelectric perturbation, which rewrites it. This is empirical biology in one species, not a formal
model of versions.
Closeness: the strongest precedent for his "a cell can be highly excited and still not update its
priors": the cut animal regenerates intensely toward its *held* target; it does not take a new one unless
a separate rewriting event occurs. It is also close to "cell memory".

**1f. Predictive processing: priors as set-points.** Seth, A. K. and Friston, K. J. (2016), "Active
interoceptive inference and the emotional brain", *Philosophical Transactions of the Royal Society B*
371(1708), 20160007, DOI 10.1098/rstb.2016.0007 (PMC5062097; read §2a, §3, §4b; retained source 26).
What the source shows: "descending predictions provide a homoeostatic set-point against which primary
(interoceptive) afferents can be compared. The resulting prediction error then drives sympathetic or
parasympathetic effector systems" (§3). In one account of depression, low precision on bodily signals
gives "greater reliance on interoceptive priors"; "Given the translation of interoceptive predictions
into homeostatic set-points, this process could set up a positive feedback loop in which greater reliance
on prior predictions generates increasingly large and unreliable interoceptive prediction errors, which
in turn increases the reliance on the now dysfunctional interoceptive predictions" (§4b).
Mapping: a held prior that fails to update is the set-point the system acts to restore; it determines
where regulation pushes. Precision (below, heading 2) decides how much the prior governs and whether
errors update it.
Closeness: close to "not update its priors" and to a held reference steering action. The source is a
review and a proposal; it reports no formal model of versions.

**1g. Play-operator expectations.** Arnold, M., Begun, N., Gurevich, P., Kwame, E., Lamba, H. and
Rachinskii, D. (2016), "Dynamics of discrete time systems with a hysteresis stop operator",
arXiv:1605.00584v2 (read §2 definitions and §3 in the arXiv HTML; journal publication not checked).
What the source shows: the play operator (defined from the stop operator, §2, eq. 2.1) relates
agents' aggregate expected inflation σ to actual inflation u: σₙ₊₁ = uₙ₊₁ − ρsₙ₊₁ (eq. 3.2), and "The
play operator introduces inertia, or stickiness (with the associated memory), into the response of
aggregated agent's expectation of inflation"; ρ "measures the maximum deviation of the expected rate of
inflation from the actual rate" (§3). The held expectation enters the model's inflation and output
equations (eq. 3.1). For the operator itself: a play element's output "does not change" while the input
moves inside the dead band, and follows it once the input leaves the band (Mörée, G. and Leijon, M.
(2023), "Review of play and Preisach models for hysteresis in magnetic materials", *Materials* 16(6),
2422, PMC10051722, §3).
Mapping: hysteresis supplies a precise "held value changes only under a condition" rule, with a
threshold gate (the input moving beyond a band) instead of persuasion; the held value then acts as a
reference in the dynamics. It is about an aggregate, not each agent.
Closeness: matches "will not ... update their orientation ... until" structurally; the condition is a
size of discrepancy, not being persuaded.

---

## (2) The held version sets how strongly the agent is pulled, or its rate of adjustment

**2a. Staleness sets the step size.** Zhang, W., Gupta, S., Lian, X. and Liu, J., "Staleness-aware
async-SGD for distributed deep learning", arXiv:1511.05950v5 (5 April 2016), read in full; the IJCAI
2016 appearance is from the IJCAI listing seen in search results, not opened.
What the source shows: a "Timestamp: we use a scalar clock to represent weights timestamp i ... The
timestamp of a gradient is the same as the timestamp of the weight used to compute the gradient"; the
staleness of a gradient from learner l is "i − j" (§2.1). Learners compute gradients at the old
parameters θ₍ᵢ₋τ₎ (eq. 4). The learning rate is set per gradient as αᵢ,ₗ = α₀/τᵢ,ₗ (eq. 3, §2.4),
"simply dividing the learning rate by the staleness value" (§1). They prove convergence at the rate
of SGD under this rule (Theorem 1) and report that without it training "fails to converge" at large
staleness (§4.3).
Mapping: this is an exact formal match to `staleness` in the Lean module (current index minus held
index), and it is a precedent for a rate set by staleness. It also separates two roles: the *content*
of the held version (the old parameters) sets the direction of the update, which is heading 1, while
its *age* sets the size. The rule is an engineering choice for convergence, not a claim about how
agents behave, and the thing that moves is the shared parameter vector, not the learner.
Closeness: matches "how hard it is pulled" if "how hard" is read as a function of how far behind the
cell is. His words do not mention degrees of staleness.

**2b. Susceptibility, convergence parameter, precision: strength set by a separate parameter.** In
the Friedkin–Johnsen and Taylor models (1a), the anchor's pull is (1 − λᵢ) or γᵢ, and "γᵢ regulates the
convergence rate" (Part I, §5.1); the held prejudice does not set it. In the Deffuant–Weisbuch model
the step is a "convergence parameter" μ that "stands for the attraction between the opinions", and in the
Hegselmann–Krause truth-seeker model λᵢ "characterizes the attractiveness of the truth for this agent"
(Proskurnikov, A. V. and Tempo, R. (2018), "A tutorial on modeling and analysis of dynamic social
networks. Part II", *Annual Reviews in Control*, arXiv:1801.06719v2; read §4.1, §4.4.2, §5.3; volume
and pages not checked). In Seth and Friston (1f), "Precision can be regarded as a measure of
signal-to-noise or confidence" and "Those prediction errors that have been assigned high precision
therefore have privileged access to high levels of the hierarchy and can therefore update high-level
expectations" (§2a).
Mapping: in every model I read, the strength of pull toward a held reference is a parameter of the
agent or of the link, set independently of what the reference says; in predictive processing precision
also decides whether the held prior gets updated at all. No source I opened makes the *content* of a
held version set the rate; only Zhang et al. make its *age* set it.
Closeness: these support "how hard it is pulled" as a property that sits beside the held version
rather than one the version decides.

---

## (3) The held version affects only persuasion or communication between agents, not the agent's own movement

**3a. Logical clocks.** Lamport, L. (1978), "Time, clocks, and the ordering of events in a distributed
system", *Communications of the ACM* 21(7), 558–565 (author-hosted scan, read in full).
What the source shows: each process holds a clock Cᵢ; rule IR2: a message carries "a timestamp
Tm = Cᵢ(a)" and "Upon receiving a message m, process Pⱼ sets Cⱼ greater than or equal to its present
value and greater than Tm" (p. 560). Clocks serve to order events; for physical clocks "when a clock is
reset, it is always set forward and never back" (p. 563).
Mapping: a held version index that advances only on receipt of a message is very close to the Lean
`law` with receipt in place of persuasion. What the held clock decides is what the process stamps on
what it sends and how events are ordered, i.e. communication and coordination; it does not decide the
process's own computation. The exception is synchronization, which falls under heading 4 (3a there).
Closeness: the best formal precedent for the "nothing about motion, only persuasion" option, but only
because "motion" has no meaning for a process here.

**3b. Stubborn agents as communication sources.** Part I (1a), §5.1: in the Taylor model "the
'virtual' agents ... are stubborn", and "for the Abelson model with k ≥ 1 stubborn agents, their static
opinions may be considered as 'communication sources' for the others".
Mapping: an agent whose held opinion never updates acts on the system only through its influence on
others; it does not move. This makes the old version matter for persuasion of others, but it is the
special case where the holder is fixed, not a moving cell.

**3c. Private versus expressed opinion.** Ye, M., Qin, Y., Govaert, A., Anderson, B. D. O. and Cao, M.,
"An influence network model to study discrepancies in expressed and private opinions",
arXiv:1806.11236 (abstract only; the arXiv comment says it is an extended version of an *Automatica*
regular paper; volume and pages not checked).
What the abstract says: "an individual's private opinion evolves under social influence from the
expressed opinions of the individual's neighbours, while the individual determines his or her expressed
opinion under a pressure to conform".
Mapping: a precedent for splitting what an agent holds from what it communicates. It does not make the
held state matter only for communication: the private opinion still moves.

**3d. Stale reads.** Bailis, P., Venkataraman, S., Franklin, M. J., Hellerstein, J. M. and Stoica, I.,
"Probabilistically bounded staleness for practical partial quorums", arXiv:1204.6082 (abstract and
first page only). The abstract defines staleness "with respect to both versions and wall clock time",
and the introduction says eventually consistent systems "make no guarantees on the staleness (recency in
terms of versions written) of data items returned".
Mapping: a stale replica's held version determines what a reader is told; it is about what is served,
not about the replica doing anything.

Agent's judgment for heading 3: I found no source where agents that move in a space hold versions whose
only effect is on persuasion. The precedents for "communication only" are systems where the holder has
no motion to affect (clocks, replicas) or does not move at all (stubborn agents).

---

## (4) Other: eligibility to influence or be persuaded, conflict between holders of different versions, belief bookkeeping

**4a. Bounded confidence: the held opinion decides whom one listens to.** Part II (2b), §4.1: "Each
agent i ignores the opinions beyond his/her confidence interval, interacting only with a group of
trusted individuals Iᵢ(x) = {j : |xⱼ − xᵢ| ≤ d}" (eq. 11). In the Deffuant–Weisbuch model (§5.3,
eq. 50) two randomly chosen agents "interact if and only if their opinions are close", and almost surely
any two final opinions are equal or at least d apart (Lemma 24). In the Hegselmann–Krause model with
truth seekers, agents not attracted to the truth "either converge to T or stabilize in finite time at
some values x̄ᵢ such that |x̄ᵢ − T| ≥ d" (Theorem 17, §4.4.2). Primary papers: Hegselmann, R. and Krause,
U. (2002), "Opinion dynamics and bounded confidence: models, analysis and simulation", *JASSS* 5(3), 2
(abstract page read; the PDF was not read); Hegselmann and Krause (2006), "Truth and cognitive division
of labour: first steps towards a computer aided social epistemology", *JASSS* 9(3), 10 (abstract page
read). Deffuant, G., Neau, D., Amblard, F. and Weisbuch, G., "Mixing beliefs among interacting agents",
*Advances in Complex Systems* 3, 87–98, was **not opened**; its year is given as 2000 in the 2006 JASSS
reference list and as 2001 in Part II.
Mapping: the held state decides which other agents can move it (eligibility) and so which clusters
form and persist. Groups whose held states are more than d apart stop influencing each other: a formal
picture of groups oriented to different references that no longer reach each other. In these models the
held state is also the agent's position, so eligibility and target are not separable.
Closeness: close to "cluster": clustering is the main result of these models. It also gives one formal
reading of "excited and still not update": agents keep interacting with their neighbours and never move
toward opinions outside their confidence set.

**4b. Whether persuasion can work depends on the prior.** Kamenica and Gentzkow (1d), §II: "In Figure
1, Sender benefits from persuasion for any μ₀ ∈ (μₗ, μₕ), and does not benefit from persuasion for any
μ₀" outside that interval (the condition is Corollary 2, stated through the concave closure V).
Mapping: the held belief decides whether persuasion can change the action at all. A held version that
determines persuadability (as an ability, not an event) is the link `RESULTS.md` of the stale-factspace
run says is not made in the Lean encoding (persuaded is an event there).

**4c. Synchronization: what one holds decides when one may act.** Lamport (3a), rule 5: process Pᵢ is
granted the resource only when its request is first in its queue and "Pᵢ has received a message from
every other process timestamped later than Tm" (p. 561); and "A process can execute a command
timestamped T when it has learned of all commands issued by all other processes with timestamps less
than or equal to T" (p. 562).
Mapping: being behind blocks action until one has caught up: eligibility to act, set by what one holds.

**4d. Conflict between holders of concurrent versions.** Version vectors, as described in the
Wikipedia article "Version vector" (tertiary; read the definition and comparison section): replicas are
compared as "identical (a=b), concurrent (a∥b), or ordered", and concurrent updates "might conflict with
each other". The primary source it cites, Parker, D. S. et al. (1983), "Detection of mutual
inconsistency in distributed systems", *IEEE Transactions on Software Engineering*, was **not opened**.
Mapping: a precedent for "conflict between groups oriented to different versions", but only when the
versions branched. In `StaleFactspace` versions form a single line, so two held indices are always
ordered; conflict in the version-vector sense cannot arise without adding branching.

**4e. Belief revision: the held belief set decides what follows and what is given up.** Hansson, S. O.,
"Logic of belief revision", *Stanford Encyclopedia of Philosophy* (first published 2006, substantive
revision 29 July 2026; read the opening, §2.2 and §7.1). The primary papers, Alchourrón, Gärdenfors and
Makinson (1985), *Journal of Symbolic Logic* 50, 510–530, and Katsuno and Mendelzon (1992), "On the
difference between updating a knowledge base and revising it", in Gärdenfors (ed.), *Belief Revision*,
CUP, 183–203 (both as listed in the entry's bibliography), were **not opened**.
What the entry shows: "There are two types of reasons why the epistemic agent may wish to add new
information to the belief set. One is that she has received new information about the world, the
other that the world has changed. It is common to reserve the term 'revision' for the first of these
types, and use the term 'updating' for the second"; Katsuno and Mendelzon's approach assigns "time
indices to the sentences" (§7.1). Which beliefs give way first is governed by epistemic entrenchment
(§2.2).
Mapping: belief revision theory says how a held belief set changes, not what it makes an agent do. Its
one sharp contribution here is the distinction: a cell left behind by new facts is in the "updating"
case (factspace changed), not the "revision" case (better information about an unchanged factspace).
Time-indexed sentences are a near relative of an index on versions.

**4f. Deacon (lens only).** Deacon, T. W., "What is missing from theories of information?",
author-hosted chapter proof, pp. 123–142 (retained source 20; read pp. 124, 135–136, 138–139; the book
title behind the proof's ISBN was not checked). What the chapter says: constraints "correlated both with
maintenance of this unstable condition and with non-intrinsic or absent conditions that are relevant to
this maintenance, can matter to its persistence" (p. 124); "the normativity that defines representational
error is an emergent property of the relationship ... with respect to the organization of the
non-equilibrium processes that interpret it" and "the opposite is also possible; hence the possibility of
misinterpretation" (pp. 138–139). Mapping (agent's): what a held correlation determines, for Deacon, is
the interpretive work a self-maintaining process does; whether it is out of date is only defined
relative to that process's persistence. There is no formal model of versions; this is a lens, and the
Deacon lens belongs to strand 2 of the brief.

---

## Cross-cutting observations (agent's judgment, not any source's claim)

1. **Content and age play different roles in the precedents.** Where a held reference matters for
   motion, its *content* sets the target or direction (FJ prejudice, Mankiw–Reis vintage, Dimarogonas
   held neighbour values, Kamenica–Gentzkow posterior, Levin target morphology, Seth–Friston set-point,
   the stale parameters in Zhang et al.). Its *age* sets the strength only in Zhang et al., and the
   strength is otherwise a separate parameter. So in prior art options 1 and 2 are usually not
   alternatives: one model often has both. The Lean `staleness` is already the age; giving versions
   content that can name a target is what option 1 would need, since `StaleFactspace` never uses
   `version n`.
2. **What triggers an update is rarely persuasion by another agent.** In the formal precedents the
   gate is a random draw (Mankiw–Reis), a discrepancy threshold (Dimarogonas eq. 11, the play operator's
   band), receipt of any message (Lamport), or a designed signal (Kamenica–Gentzkow). The closest to
   persuasion are Bayesian persuasion (where a signal changes the belief) and Levin's instructive
   perturbation (which rewrites the stored target). The Lean encoding's exogenous `persuaded` predicate is
   more general than all of these.
3. **Precedents almost always force an update to go to the latest version.** Mankiw–Reis firms update
   "on the current state"; Lamport's clocks go "forward and never back"; version vectors merge to the
   larger. `StaleFactspace` deliberately allows a persuaded cell to keep its version or turn to an older
   one (`persuasion_not_sufficient`, `older_version_allowed`). Prior art gives no support for or against
   that freedom; it simply has no case of it.
4. **Being active and updating are separated in several precedents.** Levin's cut planaria regenerate
   intensely toward their held target without taking a new one; Seth–Friston's precision decides whether
   prediction errors update expectations, separately from how strongly they drive action; bounded
   confidence agents keep interacting yet never move toward opinions outside their confidence set. These
   are formal or empirical relatives of "a cell can be highly excited and still not update its priors".
   They are not readings of activation in Obelisk's sense: by Will's rulings W-082 and W-083, activation
   is how strongly actors recognize A as existential and consequential, and its relation to shape is
   unspecified. Nothing here should be read as tying the two together.

## Which candidate has the most formal precedent, and what precedent says about the others

**Option 1 (the held version sets where the cell is pulled toward) has the most formal precedent by
a clear margin**: a linear social-influence model with an anchor that is literally the group's past
state (Friedkin–Johnsen), an economic model with held information vintages that set each agent's action
(Mankiw–Reis), a multi-agent control law that moves agents on held neighbour values (Dimarogonas et al.),
the action rule of Bayesian persuasion, and, outside formal models, Levin's stored target morphology and
predictive processing's priors as set-points. The precedent is strongest where the held reference has
*content* that names a point.

**Option 2 (how hard it is pulled)** has one exact formal precedent tying rate to staleness (Zhang et al.,
α₀/τ), and many where strength is a separate parameter beside the held reference (susceptibility,
convergence parameter, precision). Precedent supports option 2 as a companion of option 1 (age or
confidence sets strength, content sets target), not as a substitute.

**Option 3 (only persuasion or communication)** has precedent only in systems where the holder has no
motion to affect (logical clocks, replicas) or does not move (stubborn agents as communication
sources). I found no model of moving agents in which held versions affect only communication.

**Option 4 (other)** is well supported as a companion: the held state commonly decides eligibility (whom
one can be moved by, in bounded confidence; whether persuasion can work, in Bayesian persuasion; when one
may act, in Lamport's algorithm) and, when versions can branch, conflict (version vectors). Belief
revision adds a distinction rather than a role: a cell left behind by new facts is in the "updating",
not the "revision", case.

None of this selects a meaning for him; he answered "this is a research question", and the comparison
belongs in `RESULTS.md` with strands 2 and 3.

## Not covered, or not read

- Carroll, C. D., "The epidemiology of macroeconomic expectations", NBER Working Paper 8695 (2001):
  opened, but only the cover page has a text layer; the rest is scanned images my local tools could not
  read. Its companion, Carroll (2003), *QJE* 118(1), 269–298, was not opened (the working-paper copy at
  `econ2.jhu.edu` failed on a certificate mismatch and was not retried). This is likely the closest
  economic model to "only through persuasion" (households updating from news), and it is unread.
- Not opened: Friedkin and Johnsen (1990, 1999); Deffuant et al. (2000/2001); the full Hegselmann–Krause
  PDFs; AGM (1985); Katsuno and Mendelzon (1992); Parker et al. (1983); Alonso and Câmara on Bayesian
  persuasion with heterogeneous priors (the obvious next source for persuasion when priors differ);
  Mobilia's and Galam's zealot papers; Ho et al. (2013) on stale-synchronous parallel; Olfati-Saber and
  Murray (2004) on consensus with time delays (cited as reference [20] in Dimarogonas et al.); Krasnosel'skii
  and Pokrovskii, Visintin, Brokate and Sprekels (hysteresis monographs); model-reference adaptive control
  and the internal model principle; Friston (2010) and the clinical predictive-processing literature on
  aberrant precision; Levin's later "setpoint" papers; Deacon, *Incomplete Nature* (2011).
- Vogels, W. (2008), "Eventually consistent", *ACM Queue*, and Baquero, C. and Preguiça, N. (2016), "Why
  logical clocks are easy": not read (see the conduct record below; the refusal is final for this
  session).
- "Not found" above means not found in what I searched, not that it does not exist.

## Conduct record (web)

- Every host's robots file was read before the first request to it, cached, and obeyed; crawl delays
  were honoured per host (arXiv 15 s, SEP 5 s, PMC 1 s; at least 3 s elsewhere). Every request carried
  the user-agent `ClaudeCode-research-subagent/1.0 (automated literature lookup by an AI agent)`; no
  browser-style string was used. Nothing was signed into, no terms accepted, no corpus downloaded, nothing
  spent. Downloads were single papers into the session scratchpad, not the repository.
- **Lapse, recorded 2026-11-10 at about 09:13 CST.** Two requests went to `queue.acm.org`
  (`/detail.cfm?id=1466448`, `/detail.cfm?id=2917756`) although that site's robots file says
  `Disallow: /*.cfm`. My fetcher used Python's standard robots parser, which ignores `*` wildcards, so
  it wrongly passed both. The site refused both (HTTP 403). Neither was retried by any route or name, and
  the two articles were not read. The fetcher was then changed to a wildcard-aware matcher, and every
  earlier URL was re-checked against it: all others were permitted. The brief limits this run to
  `prior-art.md`, so the lapse is recorded here; the lead should copy it into `RESULTS.md`.
- Minor: during one failed script run the arXiv robots file was fetched three times within seconds
  (robots-file requests only). A request to `econ2.jhu.edu` failed on a TLS certificate mismatch before
  any response; it was not retried over another scheme.
