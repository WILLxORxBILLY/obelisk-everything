**Grounded (Dec 27):** `related/ELLIS-grounded.md` restates this report in the register's own words and removes the premises it had brought in; where they differ, that page is right.

**Note (Dec 26, framework session):** this report uses the Pusey session's earlier words (witness, asker, held fact, "let go") and the earlier wording of steps 62–76 (even), 78 and 80. Those steps were reworded on Dec 26 in the register's own terms (charge planes, silent sets, turns), with the same proved algebra; see `related/PUSEY-grounding.md`. Whether to reword this report is Billy's call.

**Third Ellis run (Dec 26): files later sent and rechecked; see `related/ELLIS-two-halves.md`.** The session reports that step 66's two-witness world has the algebra of one point of spacetime: (1) with three or more witnesses any two acts are joined by an act other to both, so only two witnesses give two silent halves (3 + 3 acts) [Lean, `Halves.lean`, every size]; (2) at one point the 6 acts are the turns of four-dimensional space and the 9 readable words are the trace-free symmetric matrices, and Ricci is a multiple of the metric exactly when the two halves do not mix [Lean, `Gravity.lean`; known mathematics: Singer and Thorpe 1969]; (3) diag(−1,1,1,1) = ½(empty word + the three held words); (4) "any two observers differ in curvature by k times what they differ in matter" is equivalent to the trace-free Einstein equation, with Λ the constant comparison cannot fix [Lean, `Observers.lean`; Bianchi and conservation cited, not proved]. Its own limit: not a derivation of gravity; supplied are the frame, the law and its constant, many points, the two-witness start, a sign and an i. sha256 as given: Halves `12172f83…`, Gravity `9ea2794b…`, Observers `5b92d004…`. Adding it to the chain is Billy's decision.

**Saved by the framework session, Dec 26. Notes before reading:**
- Its Lean files are saved as `checks/EllisForced.lean` (the session's `Forced.lean`) and `checks/EllisFlow.lean` (its `Flow.lean`). Both match the sha256 the session gave and compile here: core, exit 0, no `sorry`, at most propext, Classical.choice and Quot.sound; Mathlib v4.15.0, exit 0, standard axioms.
- Its 15 `.obl` files and the text generator `gen.sh` were sent later and are saved in `checks/ellis/obl/`. All 16 match the session's sha256. `obelisk-lang run` decides all 633 judgments, every file exits 0, and a planted false judgment (in `E6_past.obl`) is rejected with exit 2. `gen.sh` only writes text; I read it before running it in a scratch folder, and its seven outputs match the stated hashes. The files that use `compare`, `turn` or `produce` ran on the stand-in `obelisk-core`, as the chain's own files do.
- Run 3 reads decision 2 as what puts the arrow of loss in the trace. That is a reading of the decision, not a new premise. Step 79 (Dec 26) applies: which pairs fire also depends on whether the law is written in the language.

# Ellis, forced

Agent-written, 2026-12-26, for Billy. This is the second Ellis report. Billy asked for it to be grounded in `.obl` and forced with the Obelisk algorithm, with no Python. The first report (`ELLIS.md`) compared from outside. This one runs Ellis's questions through the language and the chain. It corrects the first in six places (at the end).

- **[.obl]**: decided by `obelisk-lang`. 633 judgments in 15 files, all satisfied.
- **[Lean]**: proved for every size, no `sorry`, standard axioms only. `Forced.lean` (core) and `Flow.lean` (Mathlib).
- **[mine]**: my reading.

## What is forced

1. **Ellis's vocabulary is already in the language.** His "coherent higher level" is the word `reuse`. The least such level is `compile`. "No arrow" is `reversible`.
2. **With no priority, there is nothing between the parts and the whole.** If every meaning may act, exactly three levels survive, at every size.
3. **A level with its own law cannot be acted on from outside.** Having a law and receiving downward causation exclude each other.
4. **The arrow of time is the trace.** The turn has none at any level. The firing always has one.
5. **The averaging problem is the comparison.** Back-reaction between two patches is B between them.
6. **Ellis's split of a flow into expansion, shear and rotation is the split into words that read and words that act.** What reads focuses. What acts resists. A free flow in the plane lasts for ever exactly when acting beats reading, or ties with it and nothing expands.
7. **A growing past costs one fresh asker for each settled question.**

---

## Run 1. Which levels are there?

**Admissible.** Meanings, B, the turn. **Observed.** The answers to some questions. **Required.** The same answers after an act.

| Ellis says | The word | How it fails |
|---|---|---|
| Coherent higher level | `reuse(meanings, L, acts)` | successor divergence: two states in one class part company |
| (he has no rule) | `compile(meanings, question, acts)` | never: it always exists |
| Reversible at that level | `reversible(meanings, L, question, acts)` | backward collision: two classes merge |

**Collision.** Take one pair and let all three meanings act. No single question is a level. The least repair of any one question is all four meanings. [.obl: E1] On two pairs, any of the 15 questions forces all 16. [.obl: E2]

**Forced, every size.** Let every meaning act. Then a level is one of three things: every meaning by itself; "something or neither"; or everything as one. [Lean: `three_levels_only`, infinite worlds included]

**For one actor.** A set of questions is a level for actor a exactly when a is silent to all of them, or a's own question is recoverable from them. [Lean: `questions_level_iff`] So coherence is recovery, used a second time.

**Now use the chain's own actors.** Only a word that acts is an actor (steps 61 and 66). Then more survives:
- **"Acts or reads" is always a level.** Nothing needs to be kept for it. [Lean: `acts_or_reads_is_a_level`; .obl: E8a, E8b, E8c]
- **Two witnesses: each is a level by itself.** Every acting word touches exactly one of them. [.obl: E8a]
- **One disclosure ends it.** In step 59's world the start pair is no longer a level. Any one question forces all 16 meanings. [.obl: E8b]
- **A third witness ends it.** Any question about a single port forces all 64 meanings. One act of all three is enough. [.obl: E8c]

This is step 68 again: two cannot act together, and three can. In Ellis's terms, a part has a law of its own only while nothing acts jointly on it and something else.

## Run 2. Can a higher level act down on a level?

**Collision.** Two states that read the same at level L, and later read differently.

**Forced.** If L has its own law, such a pair never appears, after any sequence of acts. [Lean: `outside_never_shows`] If one appears even once, L has no law of its own. [Lean: `shows_once_no_law`]

**Least repair.** For any question, a level with its own law exists that answers it, and every other such level contains it. [Lean: `repair_exists`] So "the lower level is incomplete" is always a statement about a *description*, and `compile` always completes it.

- Ellis half agrees. When a higher level acts down, he says, level L "is no longer causally complete on its own", and only the combination is (*Causal Closure*, 2020).
- The only escape from the repair is an act whose result is not fixed by the full state. That is Force's answer `free`. So Ellis's strong claim needs real chance. Levels alone do not give it. [mine]

**The multiverse is the same theorem.** Put another pair beside ours, with no joint act. Our level is closed, and nothing we do ever shows the other pair. [.obl: E2] Add any one of the nine joint acts, and our level loses its own law and the other pair shows. So "separate from us" and "untestable by us" are one condition. Ellis's complaint is forced. So is its cure: one admitted joint act.

## Run 3. Where is the arrow of time?

**Forced: not in the turn.** A turn done twice is nothing. So at every level that is coherent for it, a turn merges no two states. This holds for infinite worlds too. [Lean: `no_arrow_in_a_turn`; .obl: E3, all 15 actors]

**Forced: in the firing.** `produce(a, ·)` always merges. The language gives the reason itself: backward collision, for all 15 actors. [Lean: `a_firing_has_an_arrow`; .obl: E3]

**They are one crossing, read two ways.** On two others, the turn and the firing leave the same meaning. They differ only on a silent pair: the turn keeps x, and the firing leaves neither. [Lean: `same_crossing_two_readings`]
- Read the crossing as the thing that was turned (F19), and it can be undone.
- Read it as a new trace (F13, decision 2), and it cannot.

So the reading choice left open in step 69 is the choice between no arrow of loss and one. And decision 1, "a step has happened", is what puts the arrow there. [mine]

**What exactly is lost?** Who made the trace. Both orders leave the same trace, so no reading of it finds the maker. [Lean: `no_reading_finds_the_maker`; .obl: E3b] **Least repair:** keep one maker, and the other follows. [Lean: `maker_repairs`]

This settles a dispute that Ellis has with others. In the whole world nothing is lost, because the makers are still there. But no comparison finds them, so everyone inside sees loss. Both sides are right about different records. [mine]

## Run 4. What does asking do?

**Forced: two facts in conflict make an act.** Let f be held, and let g be a question other to it. Fire f with g. The trace is the word f + g. It acts, and its turn carries f to g. [Lean: `conflict_makes_the_act`] So asking is a firing, then a turn. The turn can be undone. The firing hides something: every fact other to an act is the old fact of some question with that same act. [Lean: `act_hides_the_question`]

**What a collapse destroys: exactly one bit.** It is the sign of the old fact. Before the act the answer is `free`. After it, the answer is held and the old sign is `free`. Keep either the order or the old sign, and everything is recovered. [.obl: E6b] Step 76's asker keeps that bit as "f agrees with β". Drossel and Ellis's heat bath is a claim that this bit goes where no reader can use it. [mine]

## Run 5. Is there a past that grows?

**Closed world.** The act that settles g lets f go. [Lean: `closed_world_lets_go`; .obl: E6] So the decided facts do not pile up.

**The asker's own word is never disturbed** by its act. [Lean: `memory_word_stays`]

**Ask again.**
- *With a fresh asker:* both memory words stay, and they are silent to each other and to both acts. That is a consistent past. [Lean: `old_memory_stays`; .obl: E6]
- *With the same asker:* its word used to agree with g. Now it agrees with f. The first answer is overwritten. [.obl: E6]

**Least repair for Ellis's growing past:** one fresh asker for each settled question. In the chain a new cell comes only from the start or from disclosing a trace (steps 59 and 62). So an evolving block universe, with facts that stay, needs disclosures without end. The bare frame has one pair and no asker. It has a growing list of items, and no growing past of facts. [mine]

## Run 6. The averaging problem

**The question.** Fuse the patches and then apply the law, or apply the law and then fuse. Do they agree?

**Free laws: always.** A turn by a fixed actor commutes with fusion. [Lean: `turn_commutes_with_fusion`; .obl: E4]

**Paid laws: the gap is B.** Take the charge q, the quadratic law of step 23. The two answers agree exactly when the patches are silent. [Lean: `averaging_commutes_iff_silent`; .obl: E4, all 16 cases]
- For any number of patches, the gap is the parity of the number of other pairs. [Lean: `gap_is_other_pairs`; .obl: E4b]
- The fused patch does not know its own gap. The least repair is one bit: the comparison itself. [.obl: E4]
- The gap costs two changes. It cannot be had for one. [.obl: E4]

**The same identity in real numbers.** For any quadratic law Q and n patches of equal size:

n·ΣQ(xᵢ) − Q(Σxᵢ) = ½ ΣΣ Q(xᵢ − xⱼ) [Lean: `back_reaction_all`]

So back-reaction is the law applied to how the patches differ. This is what sits behind Buchert's term, for a region with no net shear. [mine] In the plane the law is 4·det, which is step 9's cone t² − x² − z². [Lean: `cone`, `back_reaction_is_the_cone`] So patches that differ *along the cone* show no back-reaction at all, although they differ. [Lean: `hidden_difference`]

## Run 7. The flow of matter

Ellis splits the gradient of a flow into expansion, shear and rotation. In the plane, every such gradient is one sum of the four real words, in one way. [Lean: `every_flow`]

| Part of the flow | Word | Square | Mirror | In the focusing equation |
|---|---|---|---|---|
| expansion t | I | +1 | kept | focuses |
| shear x, z | X, Z | +1 | kept | focuses |
| rotation w | J = XZ | −1 | flipped | resists |

The signs in Raychaudhuri's equation *are* the signs of the squares: t′ = −½t² − ½(x² + z²) + ½w². [Lean: `raychaudhuri_signs`; .obl: E5]

**This does not depend on the plane.** In any real form of the words, a word that can be read is kept by the mirror, and a word that acts is flipped. [Lean: `reads_is_kept`, `acts_is_flipped`] In any number of dimensions the kept part focuses, the flipped part resists, and they do not mix. [Lean: `sign_law`]

**Who lasts for ever?** Let matter move freely in the plane. Neighbouring paths never meet, before or after, exactly when w² > x² + z², or when w² = x² + z² and nothing expands. [Lean: `lasts_iff`]
- If it expands, and acting does not beat reading, it piled up in the past. It has a start. [Lean: `expanding_has_a_start`]
- With one witness and no preferred axis, all three words act (step 28). Then the flow lasts for ever as soon as any acting part is there. [Lean: `one_witness_lasts_iff`]

**The word `line` is a flow with two real ends.** It shrinks along its first port and stretches along its second, at one rate. [Lean: `line_is_two_ends`] The language refuses `line(P, P)` with `NoIdleState`. Every line piles up twice: once before now, and once after. [Lean: `every_line_breaks_both_ways`] A rotation has no ends, so it is not a line, and it never piles up.

**The step under Hawking and Ellis's theorems.** Take any dimension n. Let the flow have no acting part, and let gravity attract. Then an incoming flow cannot last longer than n divided by |its expansion|. [Lean: `reading_alone_ends`] Run it backwards for our universe, with n = 3 and expansion 3H. The age is then less than 1/H. Dark energy breaks the assumption that gravity attracts, so this is a bound under stated premises, not a fact about our universe.

**Next to the chain.** Step 54 says that once something fires, no step is the last. Here a flow that only reads must end, and only an acting part can prevent it. Both say that acting keeps things going. That is a parallel, not a proof that they are one thing. [mine]

## Run 8. One view or every view

This is the pattern of the Ehlers–Geren–Sachs theorem on a ring of places with two colours.
- *Five places.* One view that looks the same both ways leaves "uniform" `free`. Every view forces it, and two neighbouring views already do. [.obl: E7a]
- *Four places,* where step 5's rule lives. Every view leaves it `free`. **Least repair:** one comparison of two neighbours. [.obl: E7b]

So "isotropic everywhere, hence uniform" is not free of premises. It depends on how the places are joined.

---

## The record

| Query | Force judgment | Collision | Minimum repair |
|---|---|---|---|
| Is one question a level, if all may act? | Forced no | two meanings that part company | the whole |
| Does a closed level show the outside? | Forced no | none, ever | one joint act |
| Does a turn have an arrow? | Forced no | none | none needed |
| Does a trace have an arrow? | Forced yes | two makers, one trace | one maker |
| Does the answer exist before asking? | Free | one held fact, two answers | the order, or the old sign |
| Do decided facts pile up? | Forced no, in a closed world | f let go for g | a fresh asker each time |
| Does averaging commute with a paid law? | Exactly when silent | other patches | B, one bit |
| Does a free plane flow last? | Exactly when acting beats reading, or ties with no expansion | neighbouring paths meet | rotation |

## Premises, removed in turn

- *All meanings act* → only acting words act: "acts or reads" and, with two witnesses, each witness become levels.
- *Decision 2 (a trace is a new item)* → read F19 only: there is no arrow of loss at all.
- *Decision 1 (a step has happened)* → no arrow, and nothing grows.
- *Nothing is silent to everything* → `three_levels_only` is not proved without it.
- *Gravity attracts* → the time limit fails. *No acting part* → it fails too.

## What is supplied in run 7

Reading the words as a flow is supplied. So are the time, the flat plane and free motion. For three dimensions of space, 3 × 3 matrices are not a word algebra. There only the mirror split and the time limit carry over. The language states the signs of the squares and the lines. It does not state time, real numbers or gravity.

## Corrections to the first report

1. **§2.1(c).** I said that nothing useful survives unless something is kept. That needs every meaning to act, including those that can only be read. In the chain's worlds "acts or reads" is always a level, and two witnesses are two levels.
2. **§2.1(d).** I proved "no arrow" only for laws that return after a fixed number of steps. For turns that costs nothing, and infinite worlds are covered. I also missed where the arrow is: in the trace.
3. **§2.3.** I treated asking as a turn only. It is a firing, then a turn. What a collapse destroys is one bit, and I can now name it.
4. **§2.4(c).** I gave examples where averaging fails. The failure has an exact name: B.
5. **§2.4(d).** I said that Obelisk has none of what the singularity theorems use. The sign rule under them is in the words. The metric, the energy condition and time are still missing.
6. **§1.1.** I gave the 1+3 split no counterpart. In the plane it has an exact one.

## Limits

- Files that use `compare`, `turn` or `produce` ran against the stand-in `obelisk-core`, as the chain's own files did. They must be rerun on the real crate. On this build all 40 judgments in the shipped examples pass, and a planted false judgment was rejected.
- E8b and E8c are finite: 16 and 64 meanings. I did not prove the general statement for three or more witnesses.
- None of this is claimed as new mathematics. The matrix facts, the quadratic identity and the focusing step are standard. What is added is that they are the same objects as the chain's.
- The larger `.obl` files repeat one judgment over all actors. I wrote those lines with shell loops. `obelisk-lang` decided every one.

## If it goes in the chain (Billy's call)

- The three levels, and "acts or reads", beside step 46.
- The arrow is the trace, beside steps 53 and 69.
- Conflict makes the act, beside step 74.
- A growing past costs a fresh asker, beside step 76.
- The averaging gap is B, beside step 23.
- What reads focuses and what acts resists, beside steps 8, 9 and 66.

---

Files: `Forced.lean` and `Flow.lean` follow as separate messages. The 15 `.obl` files and the shell text generator went to Billy in this session. Ask and I will send them here. Generator sha256 eb56b4a74e3f3e12f41599da1fa12bc74876b3b4d26546cfdde0074ee784c551; it rewrites the seven longest files byte for byte.
