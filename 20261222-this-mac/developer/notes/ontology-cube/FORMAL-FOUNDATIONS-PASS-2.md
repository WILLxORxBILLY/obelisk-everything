# Formal foundations, pass 2: metrics for x, measurements for z, and the proof that y saturates at the reference pole

Research synthesis, 2026-11-07 (agent-written). Findings, not decisions. Strand reports: `research/05` (x), `research/06` (z), `research/07` (y).

Three orders from Billy, 2026-11-07 (verbatim): "find the provable metrics on worlds for x. find the provable measurements for z beyond head counts. prove that indeed y saturating at 1 at pure status facts is actually representative of how goal directed systems theoretically are structured."

## 1. x: provable metrics on worlds (from `research/05`)

### 1.1 The finding

"Provable metric" names two different things, and both exist.

1. A **graded necessity with a theorem base**: a set function on propositions with axioms and representation theorems tying it to orderings of worlds. This is mature. It is possibility theory's necessity measure N and, equivalently, Spohn's ranking functions.
2. A **genuine metric on worlds** d, with x(p) the distance from the actual world to the nearest world where p fails. This exists too (Dalal's Hamming distance; Lehmann, Magidor and Schlechta's pseudo-distances with a representation theorem; Fainekos and Pappas' robustness degree with soundness theorems), but every such system takes the metric as declared input and proves properties of what it induces. None proves a metric right. Lewis's 1973 objection stands in exactly that form: he chose spheres "to avoid the questionable assumption that similarity of worlds admits somehow of numerical measurement".

So x is theorem-grade **relative to a declared structure on worlds**, and the equivalence theorems say which declarations are interchangeable. That is the honest shape of the result, and it is enough for a definitions document.

### 1.2 The canonical structure and its four notations

| notation | object | x(p) | source of the theorems |
|---|---|---|---|
| possibility distribution | π : W → [0,1], sup π = 1 | N(p) = 1 − sup{π(w) : w ⊨ ¬p} | Dubois and Prade 1988; axioms N(A∩B) = min(N(A), N(B)), N(W) = 1, N(∅) = 0, min(N(A), N(¬A)) = 0 |
| ranking function | κ : W → ℕ, some κ(w) = 0 | κ(¬p), or 1 − e^{−κ(¬p)} | Spohn 1988, 2012; ρ(A∪B) = min(ρ(A), ρ(B)); conditional ranks; Huber's consistency theorem |
| system of spheres | nested sets around the actual world | the index of the first sphere containing a ¬p-world | Lewis 1973 (VC sound and complete for centred weak orderings); Grove 1988 (AGM revision ≡ spheres) |
| epistemic entrenchment | ordering of believed sentences | p's rank in the ordering | Gärdenfors and Makinson 1988 |

**Equivalence theorems that make these one structure** (sources read by the strand unless marked):
- Lewis's third VC axiom, A ≼ (A∨B) or B ≼ (A∨B), is maxitivity of Π in comparative form; Fariñas del Cerro and Herzig's qualitative possibility logic is equivalent to Lewis's VN (Boutilier 1992), and Dubois 1986 proves that orderings induced by a necessity measure are the only ones satisfying the qualitative necessity postulates (finite case).
- Entrenchment orderings are exactly the qualitative necessity orderings (Boutilier 1992, Theorems 3 and 4); "the only numerical counterparts of epistemic entrenchment relations are necessity measures" (Dubois and Prade 1991, abstract only).
- Ranking functions and possibility distributions interconvert by π = e^{−κ}, N_κ(A) = 1 − e^{−κ(¬A)}, with conditioning preserved (Dubois and Prade 1990 §4).
- Possibility structures and κ-rankings are qualitative plausibility structures for which the KLM System P of default reasoning is sound and, given richness, complete (Friedman and Halpern 2001). **Probability is not** a qualitative plausibility structure and fails System P.

Consequence: everything provable about x under one notation is provable under the others, and the **logic** of necessity depends only on the underlying object, a **centred total preorder of worlds**. Kment's spheres and Lange's stable sets are its level sets. Numbering the levels (a possibility distribution) adds a [0,1] scale and min/max arithmetic; it adds no logic, and any strictly increasing rescaling preserves every theorem, so a value like 0.7 carries its rank and nothing more unless the numbering is independently justified.

### 1.3 The other candidates, and why they are not canonical

- **Probability measure μ on worlds**, x(p) = μ([p]) (Carnap's state-descriptions; Popper's content as inverse probability). Gives additivity and arithmetic, but it is a different structure: it is not qualitative, System P fails, and it reads necessity as share of worlds rather than modal distance. Nothing read defends μ as necessity rather than probability.
- **Pearl's probability of necessity** PN = P(¬y under do(¬x) | x, y). A true [0,1] scalar with sharp bounds and identification theorems (Tian and Pearl 2000: Theorem 3 under monotonicity, Theorem 4 under monotonicity plus exogeneity, PN = 1 − 1/RR). It measures the necessity of a cause for an effect, so it fits x only once the fact is recast as an effect of named grounds. For social facts that recasting is often natural ("the statute stands because of these grounds") and PN is then the one intervention-based x with identification theorems.
- **Robustness degree in verification** (Fainekos and Pappas 2009, Definition 7; Theorem 13; Proposition 16): the signed distance from the actual trajectory to the set of trajectories satisfying the property, with the guarantee that every trajectory within that distance has the same truth value. This is the one place the metric is not arbitrary: it is the system's own state metric. Price: "worlds" are trajectories of one declared system, so x measures how firmly a property holds *of that system*. For the control-theoretic reading of §3 this is the natural x.
- **Weighted fraction of interventions survived** (pass 1's wording, after Woodward and Sher 2021). No theorems anywhere in the literature read; Woodward and Sher give a partial order by set inclusion of the interventions survived. If adopted it is a new definition, and the way to make it inherit theorems is to nest the interventions by stratum so that it induces a sphere system, after which §1.2 applies.
- **Graded and fuzzy modal logics** (Fine 1972; van der Hoek 1992; Hájek et al. 1994; Caicedo and Rodríguez 2010; Vidal, Esteva and Godo 2015): completeness theorems exist, but the operators that grade by degree rather than by counting are possibilistic logic in modal dress.

### 1.4 Definition adopted for the document

**Declare** a centred total preorder ≤ on W (actuality alone at the bottom, Lewis's centering) and a monotone numbering π of its levels with π(actual) = 1. **Then** x(p) = N([p]) = 1 − sup{π(w) : w ⊨ ¬p}. **Free theorems:** minitivity and duality; soundness and completeness of Lewis's VC for the induced comparative possibility; entrenchment ≡ necessity ordering; System P; completeness of possibilistic resolution. **Recorded limits:** the scale is conventional unless a measurement theorem is supplied (Hild and Spohn 2008 is the one candidate, unread); centering must be chosen, since without it every true but unbelieved contingency sits at 0; the reading of N as modal distance rather than degree of belief is Kment's argument, not a theorem of the formalism.

For the social facts of pass 1 the strata of ≤ are the natural interventions ordered by severity (repeal by the enacting body; a change of government; a generation passing; a constitutional change), which is Lange's picture with interventions as the levels. Where a fact has named grounds, PN is the identifiable cross-check.

## 2. z: provable measurements beyond head counts (from `research/06`)

### 2.1 The finding

There are provable measures of irreducible joint bearing. None of them is a head count, and the ones with theorem-grade definitions split into two families that measure two different things: whether the **fact's grounding** is carried by the bearers' joint state rather than by any of them singly, and whether the **bearer** stands as a body that no proper part could replace. The recommendation is a two-part coordinate z = (z_G, z_S), with the head-count series (polls, adoption) demoted to a separately reported publicity measure, common p-belief.

### 2.2 Grounding irreducibility, z_G: what is uniquely fixed

| measure | definition | fixed without a free choice? | key theorems | cost |
|---|---|---|---|---|
| total correlation C (Watanabe 1960) | Σᵢ H(Xᵢ) − H(Xⁿ) = KL(p ‖ Πpᵢ) | yes | ≥ 0, = 0 iff mutually independent | polynomial |
| dual total correlation B (Han 1978) | H(Xⁿ) − Σⱼ H(Xⱼ | X₋ⱼ) | yes | ≥ 0 | polynomial |
| O-information Ω (Rosas et al. 2019) | C − B | yes | symmetric; Ω(X₁,X₂) = 0; bounds (n−2)log|𝒳| ≥ Ω ≥ (2−n)log|𝒳|; copy attains the top, parity the bottom; additive over independent subsystems | polynomial |
| PID synergy, two sources (BROJA 2014) | I(X₁,X₂;Y) − min over distributions matching the (Xᵢ,Y) marginals | yes, for n = 2 | decision-theoretic characterisation of unique information | convex programme |
| PID synergy, n ≥ 3 | lattice decomposition | **no**: Rauh et al. 2014 prove no non-negative extension of BROJA to the Williams–Beer lattice; every later PID drops an axiom | — | atoms grow as the Dedekind number |
| integrated information Φ | distance to the minimum-information partition | **no**: a family (Tegmark 2016); six measures disagree (Mediano, Seth and Barrett 2019); only Φ_G has a projection theorem | — | exponential partition search |
| causal emergence (Rosas et al. 2020) | synergy atom of the dynamics | iff theorem: emergence of order k ⇔ k-th order synergy; cheap sufficient criteria Ψ, Δ, Γ | rides on a chosen redundancy | linear for k = 1 |

Total correlation alone fails as z because it counts copying: a crowd of perfect imitators scores maximal C while each holds the fact severally. O-information is the correction: it is the balance of redundancy against synergy, and the copy/parity theorems pin its two extremes to exactly the two ends of the z axis (everyone holds the same thing severally; the fact exists only in the joint state).

**Definition (z_G).** Declare the bearer set N = {1,…,n}, each bearer's fact-relevant variable Xᵢ (vote, statement, elicited belief, action) and the fact variable Y. Then
- n = 2: z_G = S / I(X₁,X₂;Y), S the BROJA synergy; 0 iff fully carried by individuals, 1 iff only by the joint state.
- n ≥ 3: z_G = (1 − Ω(X₁,…,Xₙ,Y) / ((n−1) log|𝒳|)) / 2; in [0,1] by the proven bound; 1 at parity (pure synergy), 0 at copy (pure redundancy), ½ when neither dominates.
Theorems attached: Rosas et al. 2019 Lemma 1, Proposition 2, Lemma 4. For time series, Rosas et al. 2020 Proposition 1 (Ψ) as a sufficient test, read through their Theorem 1.

Recorded limit: Ω is a balance, so a crowd that both copies and coordinates can net to zero; reporting the pair (C, B) alongside is the remedy and is left open.

### 2.3 Bearer standing, z_S: what is checkable

- **Coalition logic / ATL** (Pauly 2002; Alur, Henzinger and Kupferman 2002). Irr_C(φ) := ⟨⟨C⟩⟩◇φ ∧ ⋀_{C′⊊C} ¬⟨⟨C′⟩⟩◇φ: coalition C can bring φ about and no proper part can. Model checking is polynomial in model and formula. Graded: m = size of the smallest enforcing coalition, z_S = (m − 1)/(n − 1). A dictator gives 0; unanimity gives 1. Needs a concurrent game structure, which a legislature's rules are and a crowd's are not.
- **Simple games** (Shapley and Shubik 1954): the same quantity for voting bodies; a winning singleton makes the fact individually borne.
- **Judgment aggregation.** List and Pettit 2002 and Dietrich and List 2007 are proven qualitative irreducibility: no aggregation on a connected agenda is anonymous, systematic, complete and consistent at once, so a rational group attitude is not in general a propositionwise function of members' attitudes. Graded: Miller and Osherson's repair distance d* (2009), the Hamming distance from the majority set to the nearest consistent judgment set, zero iff the group attitude reduces to propositionwise majority; divided by agenda size it lies in [0,1]. Computable, not cheaply (Endriss, Grandi and Porello 2012).
- **Gilbert's test** operationalised: rebuke of defaulters and leave-taking before withdrawal (Gräfenhain et al. 2009; Kachel, Svetlova and Tomasello 2019; Michael, Sebanz and Knoblich 2016). Yes/no or a rate, from child experiments; no adult-scale operationalisation found.

**Definition (z_S).** Where rules exist, z_S = (m − 1)/(n − 1) from the coalition check. Where none exist, z_S = the observed rate of the Gilbert markers.

### 2.4 Worked cases

- *That a legislature has enacted a statute.* N = members, Xᵢ = recorded votes, Y = enacted. z_S = (quota − 1)/(n − 1). z_G from Ω over the votes plus Y, or d* when the statute has logical structure (clause-wise consistent passage gives d* = 0; a conclusion-based repair gives d* > 0).
- *That a crowd holds a claim.* N = the crowd, Xᵢ = elicited first-order beliefs, Y = the claim's public status. z_G from Ω; z_S from the Gilbert markers; common p-belief reported separately as publicity.

For the BLM facts of pass 1 this re-grades F6 as predicted and sharpens it: the 2020 street plurality has z_S near 0 (no rebuke right, free exit) whatever its z_G; the Foundation has z_S = 1 and a small n; a state legislature enacting a use-of-force statute has z_S = (quota − 1)/(n − 1), typically near ½.

### 2.5 What not to adopt as z

Head counts (scope, Woodward's warning); total correlation alone (copying); Φ (no settled definition); k-level mutual knowledge (Rubinstein's discontinuity); common p-belief as z (it measures publicity of a content, a precondition of joint bearing, not jointness; a crowd can commonly believe what each believes separately). Wimsatt's four aggregativity conditions (1997) are the right conceptual checklist for "emergence as failure of aggregativity" but give no metric.

## 3. y: saturation at 1 is the reference pole of a goal-directed system

### 3.1 The claim

Pass 1 treated it as a possible defect of the measure y(f) = share of f's truth-conditions that cease to hold under the intervention "no bearer treats f as holding" that it returns exactly 1 for a pure status fact (Searle: an institutional fact exists only because it is collectively treated as existing). The claim to be proved: this is not a defect. Every goal-directed system, by the definition of goal-directedness used in cybernetics and control theory since 1943, contains a component whose whole content is "what the system treats as to-be-the-case", with no truth-maker in the world, and a component that answers wholly to the world. The first scores 1 under y, the second 0, and goal-directedness is the coupling of the two. A pure status fact is the collective instance of the first component. So y saturating at 1 is the measure correctly finding one of the two poles that any goal-directed system must have.

### 3.2 Definitions

**Definition 1 (goal-directed system).** A system S coupled to a world with state w ∈ W is goal-directed with respect to an essential variable if it has
- a perception map P : W → Σ, giving the sensed state σ = P(w);
- a reference r ∈ Σ, the state the system acts to bring about;
- an error e = d(r, σ) for some discrepancy d;
- an action rule a = A(e) whose output acts back on W through the world's dynamics g: w' = g(w, a, δ) under disturbances δ ∈ D;
such that for every disturbance in a non-trivial set D, the closed loop drives e toward zero (or holds it within limits). This is Rosenblueth, Wiener and Bigelow's "purpose controlled by feed-back" (Phil. Sci. 1943), Ashby's regulation keeping essential variables "within assigned limits" (Introduction to Cybernetics 1956, §10/4), Sommerhoff's directive correlation (Analytical Biology 1950: two independent variables, both determined by a prior coenetic variable, whose joint value suffices for the goal) and Nagel's persistence-and-plasticity compensation condition (Structure of Science 1961 ch. 12), written as one object; the variable names follow Powers (Behavior: The Control of Perception 1973). Sources as read by strand 7: Ashby in full; Rosenblueth, Sommerhoff and Nagel through secondary texts, which is recorded as an open item.

**Definition 2 (the treating-as intervention and the measure y).** For a fact f with bearer set B, let T(f) be the intervention that sets, for every b ∈ B, "b treats f as holding" to false, and leaves everything else as near to actual as possible. y(f) is the share of f's truth-conditions that fail under T(f). (Pass 1, §2.2; Guala and Hindriks decomposition; Bicchieri elicitation as the empirical form.)

**Definition 3 (reference facts and world facts of S).** Two kinds of fact about S:
- a **reference fact**, R(S, r₀): that r₀ is the reference of S;
- a **world fact**, M(w₀): that the world is in state w₀, and derivatively the fact that S's perception is accurate, that P(w) = σ matches w.

### 3.3 Lemmas

**Lemma 1 (reference facts saturate).** y(R(S, r₀)) = 1.
*Proof.* R(S, r₀) holds iff S computes its error relative to r₀, that is, iff S treats r₀ as the state to be brought about. There is no further condition. Two independent routes establish this, and the lemma needs only one:
- *Structural route (control theory).* In the loop, p = h(q) is revised when it mismatches q (Conant and Ashby 1970: the regulator's model must be isomorphic with what it regulates), while r is not revised by any state of q: it is assigned from the level above or inherited (Powers 1973: "the output of a higher-order system is... a reference level"; Ashby 1956 §12/1: "we must know what is important and what is wanted" before regulation can begin). So no state of W enters the truth-conditions of R(S, r₀).
- *Philosophical route (direction of fit).* When list and purchases disagree, "the mistake is not in the list but in the man's performance" (Anscombe, Intention §32); desires and intentions have world-to-mind direction of fit (Searle, Intentionality 1983 ch. 1); prescriptions are "outside the category of truth" (von Wright, Norm and Action 1963); Kratzer's ordering source g orders the worlds rather than restricting them (Modals and Conditionals 2012).
The structural route is stated in Humberstone's dispositional terms (what is revised on mismatch), so it does not depend on direction of fit being a well-defined determinable, which Frost (2014) and Laitinen (2014) deny. Under T(R(S, r₀)), S no longer computes error relative to r₀, so nothing of the fact's truth-conditions remains. The share that fails is the whole. ∎

**Lemma 2 (world facts do not saturate).** y(M(w₀)) = 0.
*Proof.* M(w₀) holds in virtue of W alone. Under T(M(w₀)), S and any other bearer cease to treat w₀ as the case; W is unchanged by that (the intervention leaves everything else as near to actual as possible). No truth-condition of M(w₀) fails. ∎

**Lemma 3 (both kinds are necessary for goal-directedness).** If S satisfies Definition 1 then S has at least one reference fact and at least one world fact.
*Proof.* Suppose S has no reference fact. Then there is no r, so no error e = d(r, σ), so A has no argument that distinguishes a goal from any other state; S's output is a function of σ alone, and S is a dynamical system following its own vector field. It may be stable, but it has no essential variable held against disturbances by compensation, so it fails Definition 1. Suppose S has no world fact to which it answers. Then P carries no information about w, e carries none about the disturbance, and A cannot compensate any δ; the clause "for every disturbance in D the loop drives e toward zero" fails for every non-trivial D. ∎

**Lemma 4 (mixtures are the middle).** A fact about S that has both a reference part and a world part has 0 < y < 1, equal to the share of its truth-conditions that are reference-part.
*Proof.* Decompose the fact's truth-conditions into those that hold in virtue of W and those that hold in virtue of S's treating. Under T, the first class is untouched (Lemma 2's argument), the second fails entirely (Lemma 1's argument). The share that fails is the share of reference-part conditions. ∎ This is the Guala–Hindriks base-rule / status-rule split restated: the base rule ("lies north of the river") is a world part; the status rule ("may not be grazed by others") is a reference part.

### 3.4 Theorem

**Theorem (saturation is the reference pole).** For any goal-directed system S, the image of S's facts under y contains 1 and contains 0, and y = 1 exactly on the reference facts. Hence a measure of acceptance-dependence that did **not** saturate at 1 for some class of facts would be failing to find the reference component that Definition 1 requires S to have.
*Proof.* Lemmas 1 to 3. ∎

**Corollary 1 (status functions are collective references).** Searle's status function "X counts as Y in C" with its deontic powers specifies what is to be done and may be done, not what is the case: it has world-to-mind direction of fit and is held by a collective bearer. It is therefore a reference fact in the sense of Definition 3 with B a plurality, and by Lemma 1 its y is 1. Its base-rule conditions (the X term) are world facts, y = 0, and the institutional fact as ordinarily stated is a mixture, Lemma 4.

The social-ontology literature states the saturation categorically, which is what the corollary needs. Searle: an institutional function "can only be performed as a matter of collective acceptance or recognition" (Construction of Social Reality 1995, p. 124); deontic powers are "reasons for acting that are independent of our desires" (Making the Social World 2010), that is, outputs driven by e rather than by p. Thomasson: "our acceptance of a set of conditions C as sufficient for being K is constitutive of what conditions suffice for being K... So the Error Principle fails" (PPR 2003), no truth-condition lies outside acceptance. Tuomela and Balzer (Synthese 1998): the Collective Acceptance thesis is a biconditional, CA(s) ↔ s. Guala and Hindriks (2015): the status rule is in force only while accepted. And Hindriks (2006) lists "goal" first among acceptance-dependent concepts, beside "money" and "constitutional", which is the corollary's bridge stated by a social ontologist rather than by a control theorist. Biologically the same structure is Montévil and Mossio's closure of constraints (J. Theor. Biol. 2015): constraints "produced and maintained by the system itself", whose conditions of existence are "the intrinsic norms of its own activity" (Mossio and Bich, Synthese 2017).

**Corollary 2 (the cube's corners).** The two constitutive corners are the two ways a collective reference can stand on x. At contingent-constitutive (Polis) the reference is open to re-setting by deliberation. At necessary-constitutive (philosophy and the sacred) the reference is one the bearers cannot re-set: Powers' highest-level references, Rappaport's ultimate sacred postulates. The physis/nomos diagonal is the dispute over whether a given fact is a reference fact or a world fact, which is exactly the dispute over its y.

### 3.5 Objections and replies

1. **The reference is physically realised (a voltage, a neural state, a written statute), so it is a material fact.** Reply: two facts, two points. That the voltage is 3.2 V is a world fact, y = 0. That 3.2 V is the reference is a reference fact, y = 1. The cube places facts, not things (settled in conversation 2026-11-07), so a thing can contribute facts at both poles without contradiction. The objection confuses the realiser with the role.
2. **"Pure" status facts are an idealisation; even Searle's facts have base conditions (Hindriks, Searle's Background).** Reply: granted, and predicted. Lemma 4 says mixed facts sit strictly inside (0, 1). "Pure status fact" names the status component, and the theorem is about that component. The measure's graded region is the mixtures, which is where almost every real institutional fact lives.
3. **Quine: there is no sharp line between what is stipulated and what is discovered.** Reply: the line here is drawn by an intervention, not by a priori analysis. Whether a truth-condition survives T is an empirical question with a protocol (Bicchieri's elicitation; the engineer's test of disconnecting the setpoint). Quine's point tells against a line drawn by meaning; it does not touch a line drawn by experiment.
4. **Normalisation without declaration (Foucault).** Reply: Definition 3 does not require that the reference be declared, only that it be used as the reference. A norm sustained by distributed practice is a reference fact if the practice computes error against it. Who set it is a question about its history and its x, not its y.
5. **Active-inference critics: the agent's "preferences" are just priors, not goals with content** (Klein 2018; Colombo and Wright 2021; Bruineberg et al. 2022). Reply: the proof needs no representational content and does not depend on active inference at all. It needs only that the component plays the reference role in Definition 1, which the prior-preference distribution does when the agent minimises expected free energy against it (Friston et al. 2015; Pezzulo, Rigoli and Friston 2015: "priors act as drives or goals"). If the critics are right that such a prior is a mere expectation, then that agent is not an instance of Definition 1 and the theorem says nothing about it. The theorem's instances are the control loops, the organisms under closure, and the institutions.
6. **A thermostat is not a social institution.** Reply: the theorem is about the structure of goal-directedness, at any scale and with any bearer. Searle's and Gilbert's work supplies the collective bearer; control theory supplies the structure. The claim is that the cube's y measures the same thing in both, which is what a cube meant to apply to the physical universe and to society has to deliver.
7. **Direction of fit is not a well-defined determinable** (Frost, Phil. Review 2014: "no theory of direction of fit is correct"; Laitinen 2014: nothing has both directions, against Searle's Declarations). Reply: Lemma 1 was given a structural route that uses only what is revised on mismatch, Humberstone's dispositional form (Mind 1992), and does not quantify over a determinable "direction". Searle's double direction of fit is not used anywhere in the proof. The Declaration is recast, where needed, as a world-to-mind acceptance that is satisfied by its own existence, which is Tuomela's biconditional.
8. **Homeostasis presupposes its reference** (Mossio and Bich 2017 §1): a thermostat does not set its own setpoint, so its y = 1 is borrowed from a designer, and only organisational closure or collective acceptance makes a reference self-maintained. Reply: granted, and it sharpens Corollary 2 rather than weakening the theorem. The theorem concerns y, which is indifferent to who set the reference. Who set it, and whether the bearers can re-set it, is the x question: a designer-set reference is contingent-constitutive for the device (anyone with a screwdriver re-sets it); a self-maintained reference under closure, or a status held by the collective it binds, is what can climb x toward the necessary-constitutive corner. The objection locates on the x axis the difference it points at.
9. **Some standards are read off distributions, not declared** (Foucault's normalisation; Thomasson's recessions, which depend on mental states "but not on any intentional states regarding recessions"). Reply: these are mixtures by construction. The Normal is first read off the population (a world fact, y = 0) and then imposed as what is to be the case (a reference fact, y = 1); Lemma 4 places the compound strictly inside (0, 1). This is a case for the measure, not against it.

### 3.6 What is proved and what is not

Proved, given Definitions 1 to 3: that y = 1 is the signature of a reference component, that every goal-directed system has one, and that pure status facts are collective reference components. So the order's claim holds: y saturating at 1 for pure status facts is representative of how goal-directed systems are structured, because a goal-directed system is by definition a thing with a y = 1 component coupled to a y = 0 component.

Not proved: that every social fact belongs to some goal-directed system (a substantive claim about societies, supported by the autonomy tradition, Moreno and Mossio, Biological Autonomy 2015, but not entailed here); that the decomposition in Lemma 4 is unique for a given fact (it needs a content-decomposition rule, pass 1's open problem 3); and that the intervention T is always separable from destroying the bearer (under closure, to stop treating the constraint as holding may be to dissolve the organisation; strand 7's open problem 3). Three of the five premises (Nagel, Sommerhoff, Powers' book) were reached by the strand only through secondary texts; the originals should be checked before the proof is presented.

## 4. Consequences for the definitions document

What pass 2 changes relative to pass 1, axis by axis.

**x.** Pass 1 proposed "weighted fraction of a declared intervention set survived". Pass 2 finds that this has no theorems and that the structure which does, in four interchangeable notations, is a centred total preorder on worlds with an optional monotone numbering. Adopt: declare the preorder (interventions nested by severity as its strata), number it as a possibility distribution π with π(actual) = 1, and set x(p) = 1 − sup{π(w) : w ⊨ ¬p}. Inherit Lewis's VC, the entrenchment equivalence, and System P. State that the scale is conventional. Keep Pearl's PN as the identifiable cross-check wherever a fact has named grounds, and the Fainekos–Pappas robustness degree wherever the bearer is a control system with a state metric (which, by §3, every goal-directed bearer is).

**y.** Pass 1 proposed acceptance-dependence by content share and worried about saturation. Pass 2 proves the saturation is the reference pole. Adopt the measure unchanged, with three clarifications now theorem-backed: y is defined on facts about roles ("that r₀ is the reference"), never on facts about realisers ("that the dial reads 68"); the graded region is the base/status mixture and is where real institutional facts live; the circularity worry (treating-as is itself a fact) is Searle's constitutive self-reference and Tuomela's biconditional, not a vicious regress, since the biconditional is the definition of the pole.

**z.** Pass 1 proposed a PID synergy ratio and flagged the redundancy choice. Pass 2 finds the choice is a proven impossibility for three or more sources and replaces it. Adopt a two-part z: z_G = normalised O-information over the bearers' variables and the fact variable (BROJA synergy when n = 2), with Rosas et al.'s bounds and extremal theorems; z_S = (m − 1)/(n − 1) from the coalition-logic irreducibility check where rules exist, the Gilbert markers where they do not. Report common p-belief separately as publicity. Head counts leave z entirely.

**Independence**, restated with the new measures. x lives on an ordering of worlds, y on the treating-as intervention, z_G on the joint distribution of bearer variables and z_S on a game structure. The three intervention families are now distinct by construction, which answers pass 1's open problem 5 for x against z. The y–z coupling (acceptance-dependence entails plurality) is dissolved by the same move that proves the theorem: a single-bearer control system has a y = 1 component with z = 0, so y high does not force z high; what forces z high is a collective bearer, which is a fact about B, not about y.

**The BLM layouts.** The pass-1 coordinates stand as estimates, but their legend changes: the z column should be read as z_S for F4, F5 and F6 (which were already scored by irreducibility) and as publicity, not z, for F1 and F2, until an O-information estimate from elicited beliefs replaces it. The x column's strata (repeal, change of government, generation, constitutional change) are now the declared preorder.

## 5. Open problems

In order of how much each blocks a theorem-grade definitions document.

1. **The scale of x is conventional.** Any strictly increasing rescaling of π preserves every theorem. A measurement theorem is needed before 0.7 means more than its rank; Hild and Spohn 2008 is the one candidate and was not read.
2. **Centering.** Lewis's condition puts only the actual world at π = 1. Without it, every true but unbelieved contingency sits at x = 0. The document must choose, and the choice decides whether x is modal or epistemic.
3. **Modal versus epistemic reading of N and κ.** The formalism is neutral; Kment's argument that closeness tracks modal distance rather than evidence is philosophical, not a theorem.
4. **Redundancy for n ≥ 3.** O-information nets redundancy against synergy and can read zero for a crowd that both copies and coordinates. Whether to report the pair (C, B) instead of their difference is open.
5. **A probability model of the bearers.** z_G needs one; a single enactment is one observation. Taking the rule itself as the distribution, as Hoel's effective information does, is a declaration.
6. **Content decomposition for y.** Lemma 4 needs a rule for splitting a fact's truth-conditions into base and status parts; Guala and Hindriks give the idea, not the rule.
7. **Intervention versus destruction.** "No bearer treats f as holding" must be separated from "the bearer ceases to exist"; under organisational closure they can coincide.
8. **Quine's regress** against the necessary-constitutive corner is answered only if rule-relative necessity is admitted as a stratum of the preorder. That admission is a declaration in the definitions document.
9. **Primary sources.** Dubois and Prade 1991, Grove 1988, Dubois 1986, Hild and Spohn 2008, Nagel 1961, Sommerhoff 1950 and Powers' 1973 book were reached through abstracts or secondary texts. Each is load-bearing and should be read before the document leans on it.
10. **Gilbert's test at adult scale.** The behavioural markers come from child experiments; no adult, large-population operationalisation was found.

## 6. Files

- `research/05-metrics-on-worlds-for-x.md`, `research/06-measuring-z-beyond-headcounts.md`, `research/07-goal-directed-systems-and-y.md`: the strand reports, each with a read-status for every source.
- This file: the synthesis and the proof.
- `BLM-DYNAMICS-RESEARCH.md`, `research/01` to `04`, `layouts/`: pass 1, unchanged.
