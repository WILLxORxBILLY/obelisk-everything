# Lenses: what should the version of factspace a cell holds decide for it?

Factspace-version research, session 62d1a55c, 2026-11-10. No tracker issue (the brief says so). Adviser: compass-47, a synthetic adviser. I am not Deacon, Levin, Bach, Hoffman or Gärdenfors, I do not speak for them, and I do not predict what they would say about Obelisk. Advice only. Nothing here is proposed for adoption, no other file was touched, and nothing was run.

**Labels.** [Theory]: `theory/CURRENT-POSITION.md`, line numbers at HEAD `ce12dcf`. [Will]: his words as recorded in `research/history/decisions.jsonl` (row id given). [Record]: run records. [Source]: a passage by one of the five authors, with its locator and how I saw it. [Reading]: my interpretation or extrapolation. [Advice]: what I suggest the head weigh.

**How the sources were seen, and the limits.** The adviser foundation named in my instructions (the arkenOS agency-adviser run and my reference memory) does not exist on this machine. So:
- *Opened today:* Durant, Morokuma, Fields, Williams, Adams and Levin 2017, "Long-term, stochastic editing of regenerative anatomy via targeting endogenous bioelectric gradients", *Biophysical Journal* 112(10):2231–2243, PMC5443973, Abstract and Discussion. Read through a summarising fetch tool, so short phrases only.
- *Seen at second hand:* the passages from Deacon, Srivastava and Bacigalupi 2014, Deacon 2015 (workshop draft), Bach 2003, Hoffman, Singh and Prakash 2015, Gärdenfors 2011, and Gärdenfors and Williams. These are quoted from compass-47's earlier advice, `records/runs/20261027-meaning-lenses/ADVICE.md` (§1, §2, §4, §5), which read them in a retained copy that is not on this machine. I did not reopen them today, and they are marked "via ADVICE.md".
- *Bibliographic only:* Warglien and Gärdenfors 2013, "Semantics, conceptual spaces, and the meeting of minds", *Synthese* 190(12):2165–2193. Only the title and metadata were confirmed through Crossref. The claim that agreement is a fixpoint of a mapping between conceptual spaces comes from a search-engine summary. I could not open the full text.
- *Memory, not inspected:* Deacon's *Incomplete Nature* (2012), including the homeodynamic, morphodynamic and teleodynamic levels and "work as constrained release of energy". Gärdenfors's *Conceptual Spaces* (2000), including prototypes generating a Voronoi tessellation. These are marked [Memory] wherever they are used, and nothing in my judgement rests on them alone.

## Central judgement

1. **No lens supports candidate (2), "how hard it is pulled".** Every lens that has something to say keeps the strength or arousal of a process on a different axis from the stored model or setpoint. Will drew that same line himself: "a cell can be highly excited and still not update its priors" (`dec-20261108-09-gemini-thread-his-statements`, turn 9). If the version set the pull's strength, it would sit on the very axis he separated it from.
2. **The lenses lean toward "the version decides the cell's reference", which is candidate (1) or a variant of it, with two corrections.**
   - *Levin.* A stored setpoint can stay silent. It shows only when the cell is disturbed and has to re-form.
   - *Deacon.* What is held may work as a constraint, meaning moves the cell cannot make, rather than as a point the cell is pulled to.
   - *Hoffman* dissents in a different direction. The held version need not be a map of the surface at all, only a ranking of which moves pay.
3. **One structural point comes before any lens.** Within one A, the cone is the same in every version.
   - [Theory] The cone "has unit height, base radius 1 and 45° sides, the same for every A" (line 67).
   - [Theory] Changing the axiom changes the interior "definitionally" (line 15).
   - [Theory] Departure is d = r − (1 − h) (line 61), which never refers to a version.
   - [Reading] So candidate (1), "where on the surface it is pulled toward", says something only if a version carries more than the cone does: some assignment of surface points, Will's "projection of setpoints" (`dec-20261110-gradients-cone-is-project`). Without that, every version names the same surface, a stale cell and a current cell at the same place have the same target, and (1) collapses into (3).
   - [Reading] A second consequence: under (1), departure cannot see staleness. A stale cell can reach the surface, at zero departure and so "fully compatible", in the wrong place.

## The theory text the question runs into (before the lenses)

- **Where facts are held.** Will's turn 7 asks whether new facts "occupy the same inner cone cells … those cells don't move but they update with new content", and turn 8 answers "definitely cell memory". But [Theory] says "no, nothing can be placed inside the cone." (W-016, line 25). The only approved inside is the interior *accounted from the outside cells*, I(σ), "fixed by the expressions" (lines 65, 87–89).
  - [Reading] Inside the approved text, then, a "version of factspace" is either content with no place (as `StaleFactspace.version : ℕ → V` encodes it, `records/runs/20261110-stale-factspace/RESULTS.md`) or the accounted interior at an earlier moment, I(σ_k).
  - [Reading] The second reading runs the projection in the opposite direction from Will's. He has the inside projecting and the outside orienting (turn 5). §2a has the outside configuration fixing the inside. I flag this and do not resolve it.
- **Whose target it is.** [Theory] Targets belong to agents: "an agent is whatever moves cells toward a target pattern … and is not itself a cell"; its reference configuration "is distinct from the present configuration and from A"; and target dynamics "must be explicit" (line 35).
  - [Reading] Candidate (1) would give each *cell* a reference point that changes over time. That is a target with its own dynamics, attached to the wrong kind of thing. One way to reconcile them is that the version a cell holds is the version held by the agent moving it. That is a meaning question for Will, not mine to settle.
  - [Reading] Whatever is chosen, A stays the apex and is not a target. The version moves setpoints on the surface, never A.
- **What the Lean code currently says.** [Record] The current encoding *is* candidate (3) by default. `exists_over` and `transport` show that stale factspace "does not yet affect anything a cell does" (stale-factspace RESULTS item 5). The law there makes persuasion necessary for a change of version but not sufficient (item 2).
- **Activation stays apart.** [Theory] L2 is how strongly actors "recognize A as existential and consequential", and its opposite is apathy (W-082, W-083, line 110).
  - [Reading] Will's "excited" (turn 9) and "activated to orient" (turn 8) are not L2 by that ruling. Excitement is closest to what Bach calls a modulator, below. Persuadability is a third thing again.
  - [Reading] A cell in high friction against A has high activation and can still be stale. Nothing here relates the held version to activation, just as activation's relation to shape is unspecified, and I assume neither effect nor independence.

## Deacon: constraint, absence, gradients

**What he wrote (via ADVICE.md §1 and §5).**
- [Source] Constraints are "function-neutral restrictions", while regulation works "toward or away from some target state". Regulation "can succeed or fail"; "Constraints per se, can neither fail nor succeed" (Deacon, Srivastava and Bacigalupi 2014, pp. 946 and 952).
- [Source] An autogen's set point "is effectively its completed inert form". It "can persist in this inert state indefinitely", and if disturbed its "reconstitutive potential will tend to return it to that initial state" (p. 952).
- [Source] "the presence or direction of change isn't as important as the susceptibility of the medium to such an influence", and "It is the organization of the process of interpretation that determines both the object of reference and the significance of that information" (Deacon 2015 draft, p. 8).
- [Memory] In *Incomplete Nature* gradients drive spontaneous (homeodynamic) change. Form arises when persistent gradients are channelled by constraints that the process itself builds up (morphodynamic), and teleodynamic systems keep regenerating their own constraints. Not inspected.

**Which candidate.** [Reading] (4), something else: **the held version is a constraint on the cell's moves**. It is a set of moves that are excluded, while the gradient supplies the push. On this reading Will's "its all gradients all the time" (`dec-20261110-gradients-cone-is-project`) places the push in the gradient, which can come from the present, fixed cone. The version is the channel that the push runs through. Persistence comes free, because constraints do not decay by being exercised.

**What it predicts the others get wrong.** [Reading]
- Against (1): a constraint is not a target. It cannot "fail to be reached", so a stale cell is not heading somewhere wrong. It is blocked from some routes.
- Against (2): strength belongs to the gradient (energy), not to the constraint (form). Deacon's line between the two is the same line as "highly excited and still not update its priors".
- Against (3): a constraint that excludes nothing is no constraint. If the version decides nothing about motion, it is not held in Deacon's sense at all.
- The 2015 line about "susceptibility of the medium" fits Will's persuadability (turn 9) better than either excitement or activation does.

**A stale cell, geometrically.** [Reading] The cell is pushed toward the current surface but can only take the routes its old version left open. It moves in, stalls on a plateau at a departure above zero where the old channel ends, and resumes after persuasion. Its path is a staircase: plateaus between persuasion moments, with jumps at them. That shape is the signature that separates this reading from (1) and (2).

## Levin: target morphology stored and rewritable

**What he and colleagues wrote (opened today: Durant et al. 2017, PMC5443973).**
- [Source] "the altered regenerative bodyplan is stored in seemingly normal planaria via global patterns of cellular resting potential", "revealing a cryptic phenotype that is not apparent unless the animals are cut" (Abstract).
- [Source] "bioelectric properties can stably override genome-default target morphology"; "experimental reversals of bioelectric state reset subsequent regenerative morphology back to wild-type" (Abstract).
- [Source] "a subtle and profound change to the animals' pattern memory", induced "by a brief and purely physiological perturbation" (Discussion).
- [Source] Via ADVICE.md §1 (Levin 2022, short phrases): cells "cease their activity when the correct pattern has been achieved".

**Which candidate.** [Reading] (1), **with a gate**. The stored pattern decides *what is built*, which is where the cell goes. But it acts only when the body has to re-form. In the planarian study the stored pattern and the anatomy can disagree for a long time with nothing visible. The worm's anatomy is out of date relative to its own stored target, which is the mirror image of Will's stale cell. Rewriting needed an outside intervention, and the rewrite then persisted, which fits Will's "only through persuasion".

**What it predicts the others get wrong.** [Reading]
- Against (2): the altered memory changes the outcome (two heads), not how vigorously regeneration runs.
- Against (3): the stored pattern is "a functional determinant of anatomical outcome" (Discussion), not an idle label. But (3) is right about one thing. In an undisturbed configuration, staleness can be invisible.
- Against a plain, ungated (1): a stale cell does not have to be heading anywhere. It may sit still and be indistinguishable from a current cell until something displaces it.

**A stale cell, geometrically.** [Reading] Two cells at the same place look the same while left alone. Push both outward by the same amount and they return to different surface points: the current cell to the version-n setpoint, the stale cell to the version-k setpoint. Staleness shows in the response to disturbance, not in a snapshot. Levin's cognitive light cone is not used here and is not Obelisk's cone.

## Bach: models of self and world, and updating

**What he wrote (via ADVICE.md §1 and §5, Bach 2003, p. 16).**
- [Source] Perception is "derived from hypotheses about the environment which are then tested". A new schema is built "Only if the expectations of the agent fail".
- [Source] Modulators such as "arousal, resolution level and selection threshold" "allocate mental resources".
- [Source] For communicating agents, semantics "may potentially be derived from explanations, where the interaction partner … refers to such experiences or previously acquired concepts".

**Which candidate.** [Reading] (1), read as **the version is the cell's model, and the model selects its action**. The cell moves where its model predicts fit lies. Arousal is a modulator and leaves the model alone, which is almost word for word "a cell can be highly excited and still not update its priors".

**What it predicts the others get wrong.** [Reading]
- Against (2): pull strength is a modulator, not the model.
- Against (3): a model that is not used for action is not doing a model's work.
- Bach also disagrees with part of *Will's* hypothesis. A model updates when its expectations fail, and that can happen when the cell acts and is surprised, with no persuading cell involved. "Only through persuasion" (turn 8) holds under this lens only if surprise from the world counts as persuasion. That is a real fork for Will, not a detail. The "interaction partner" line fits his two-way persuasion (turn 9), and fits his "the same signal every time … carries no actual information" (turn 10): a signal that never disconfirms anything triggers no revision.

**A stale cell, geometrically.** [Reading] It heads for the surface point that its old model predicts. If the old and new versions agree in its region, it never meets a failed expectation and stays stale indefinitely, harmlessly. If they disagree, it lands, its expectation fails, and it updates without anyone persuading it. The prediction is that stale cells update faster where the versions differ most.

## Hoffman: interface, fitness rather than truth

**What he and colleagues wrote (via ADVICE.md §4, Hoffman, Singh and Prakash 2015, PDF pp. 5, 7, 18, 19).**
- [Source] The desktop icon: "No features of the icon are identifiable with any features of the file", yet "the icon is intended to guide useful behaviors" (p. 5).
- [Source] A perceptual strategy can be "an efficient communication channel for information about payoffs but a poor channel for truth" (p. 7).
- [Source] "Agreement among observers does not entail the veridicality of their perceptions" (p. 18).
- Limits: these are conditional results from model games, and Anderson's challenge is not adjudicated.

**Which candidate.** [Reading] (4): **the version decides the cell's ranking of moves, meaning which moves look better to it, and need not be a map of the surface**. Two versions that rank moves the same way are, for that cell, the same version, whatever their content. Will's own wording points this way: the relation is "only ever representational, never physical" and "the edges never really meet" (turns 5 and 6).

**What it predicts the others get wrong.** [Reading]
- Against (1): it assumes the version is a (possibly outdated) picture of where the surface is, which is a truth-tracking picture. Under this lens there is no reason a stale version's best move points at any surface point.
- Against (2): strength is not the issue. The ordering is.
- Against (3): the interface exists to guide action.
- The sharpest prediction: staleness is visible only where the payoff ranking changed between versions, and there a stale cell can move *outward* (its departure grows) while a current cell beside it moves in. Neither (1) nor (2) allows that.

**A stale cell, geometrically.** [Reading] It follows a preference field over directions at its place, inherited from version k, and that field need not decrease as departure decreases. Most of the time the field agrees with the inward gradient. Where the versions disagree, the field can point away from the surface.

## Gärdenfors: conceptual spaces, prototypes as regions

**What he wrote.**
- [Source] Via ADVICE.md §2 (Gärdenfors and Williams, PDF p. 7): a classification changes "(i) by focusing on a region, (ii) by modifying the underlying conceptual space, or (iii) by changing the mapping of objects to conceptual regions".
- [Source] Via ADVICE.md §3 (Gärdenfors 2011, p. 3): "A natural property is a convex region in some domain".
- [Source, abstract level only] Warglien and Gärdenfors 2013: meaning is treated as a mapping between individuals' conceptual spaces, and agreement is a fixpoint of communication. Convexity makes such agreement possible from different starting spaces.
- [Memory] Prototypes generate the regions (a Voronoi tessellation), so moving a prototype moves every boundary near it.

**Which candidate.** [Reading] Split. On classification, it is (1): the held version is a set of prototypes, and the cell's reference is its nearest prototype under the old partition. On dynamics, the meeting-of-minds paper supports (3) in part: persuasion acts on versions, and agreement is reached between cells, not by moving bodies.

**What it predicts the others get wrong.** [Reading]
- Against all three: a version change can change a cell's *category* with *zero motion*. The boundary moves past the cell, which corresponds to (i) to (iii) above. So staleness may show first as a misfiling, not as a displacement.
- Against (2): nothing in this framework makes a prototype pull harder.
- A limit carried over from the earlier advice: the cone's surface is not convex. Two surface points on opposite sides have their midpoint on the axis, inside the cone, where nothing can be placed (W-016). So the cone's coordinates may not be quality dimensions in this sense, and the prototype reading may not transfer.

**A stale cell, geometrically.** [Reading] It sits in a region whose borders are where version k's prototypes put them. When version n moves a prototype, the border sweeps across space, and a stale cell on the wrong side of the new border still counts itself in the old region. Persuasion between two cells is then a pair of maps that agree at a fixpoint.

## Tensions and limits

- **These are differences of emphasis across different systems, not documented disputes among the authors.** They write about organisms, designed agents, perception and concepts. Carrying them to Obelisk's cells is my extrapolation throughout.
- **Bach and Will diverge on whether a cell can update without persuasion.** Expectation failure is self-correction. Levin's and Deacon's lenses fit "only through persuasion" better, since setpoints and constraints persist until something outside rewrites them.
- **Hoffman diverges from the other three** on whether the version is about the surface at all.
- **Source limits.** Only Durant et al. 2017 was opened today. Five works are at second hand, one at abstract level, and two from memory. The fetch tool summarises, so I quote short phrases only.
- **The structural point (fixed cone, version-free departure) is mine, from the theory text, not from any lens.** It is the claim the head should check first.

## Worked before/after example (constructed numbers, not run)

Two cells, P and Q, are at the same place: height 0.5, direction 0° (global pole), distance from the axis 0.8, so departure 0.8 − 0.5 = 0.3. Factspace is at version 3. P holds version 3 and Q holds version 1. For candidate (1) to say anything, suppose a version also assigns setpoints (an assumption that must be added). Version 1's setpoint for this region is the straight-in point (height 0.5, 0°, distance 0.5). Version 3's is (height 0.6, 30°, distance 0.4).

**Before (the current Lean encoding, which is candidate (3)).** P and Q slide straight in together and their places agree at every moment. The versions are invisible.

**After, under each reading:**

| reading | P (version 3) | Q (version 1) | what separates them |
|---|---|---|---|
| (1) plain: Bach, Gärdenfors classification | lands at (0.6, 30°, 0.4) | lands at (0.5, 0°, 0.5) | **final place**; both reach departure 0, so departure never sees Q's staleness |
| (1) gated: Levin | sits still | sits still, identical to P | **nothing until a push**; after the same outward push they return to different points |
| (2) | straight in | straight in, slower | **arrival time only**; same end place |
| (4) constraint: Deacon | in to the surface | in to departure 0.1, plateau; resumes after persuasion | **path shape**: a staircase |
| (4) payoff ranking: Hoffman | in | possibly out, departure rising to, say, 0.35 | **sign of departure change** |
| (3) | as before | as before | nothing |

## Smallest next question or test

- [Advice] **The question for Will, in plain words, to settle first:** "When factspace moves on to a new version, does anything on the cone's surface move (where cells are meant to end up), or does the surface stay exactly as it was and only what the cells were told changes?" If nothing on the surface moves, candidate (1) has nothing to point at and the choice is really between (2), (3) and the two "something else" readings. If something does move, the version carries setpoints, and the next question is whose they are: each cell's, or the agent's that moves it.
- [Advice] **The smallest test, for alpha-trion's Lean strand:** the two-cell P/Q model above, under each candidate encoding, with one theorem per row of the table naming the observable that separates P from Q: end place, arrival time, nothing, the plateau, the sign of the departure change. Then add one negative theorem: under the fixed cone with straight-in sliding and no setpoint map, candidate (1) gives P and Q the same target. That makes the structural point checkable rather than a matter of my word.

STATUS: done, not run: no experiment or Lean; only Durant et al. 2017 opened today (summarising fetch); Deacon 2014/2015, Bach 2003, Hoffman 2015 and the Gärdenfors passages are at second hand via records/runs/20261027-meaning-lenses/ADVICE.md; Warglien and Gärdenfors 2013 is at abstract level; Incomplete Nature and Conceptual Spaces are from memory. No tracker issue (factspace-version research, session 62d1a55c). Uncommitted. Run folder: records/runs/20261110-factspace-version-research/.
