# The symmetry law of selection

Framework session, Jan 1, 2027. Folder `framework-20261223/closure/symmetry/`. Replay: `bash replay.sh` (section 9).

Status labels: **[Lean]** compiled here with Lean 4.15.0 and Mathlib, no `sorry`, axioms printed in `lean/SymmetryLaw.log`;
**[exhaustive]** every case of a finite model, by a program in this folder, with its log; **[native]** judged by the collected
`obelisk-lang`, each judgment refused when turned round alone; **[source]** a quote from the collection; **[mine]** my reading.

## 0. In one paragraph

The midnight answer left one question open: "When several distinctions can be supplied, does the expression's existing
construction force which one is enacted next, or is the complete collection of available interactions itself the required
result?" My link theorem (`closure/midnight/`) answered the second half: the collection and its end are forced. This folder
answers the first half exactly. A law that singles out nothing can pick an act only if every symmetry of the present state
keeps that act. If exactly one permitted act is kept, every such law picks it: the construction forces the next act. If
none is kept, a law that singles out nothing has four ways on, and no others. It can make a whole kept set at once, which
works in agreement and is refused in a symmetric disagreement. It can take a supplied name of at least log₂ (least orbit)
bits, which was enough in every three-bit case. It can take a coin, whose weights are then forced equal within each orbit. Or it can be
silent. On three bits, a link that disagrees can be finished by such a law exactly when some end is kept by every
symmetry. Where none is (3,040 of the 5,504 links whose end depends on the order), only a name or a coin finishes it. In
the smallest case the coin is forced fair: one half each. Under the full symmetry of the runtime, wherever such a law
exists it is unique (0 states with two or more kept sends). *Corrected after the Lincoln session's audit* (`new/who-acts/`):
the first version's runtime symmetries left out 14 of the 16 answer flips, and three statements are narrowed (sections 2
to 4).

## 1. Sources

- The open question: `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`, line 3976, in message 8233
  (Dec 21, 00:40 UTC), quoted above. **[source]**
- Symmetry gives silence: "Yet deterministic exchange symmetry forces silence." (`deep-pass-20261222/prior-tests/r3-asks.md`,
  line 11, quoting r3-asks 007, Dec 20, 12:52). "An intrinsic deterministic rule must commute with every relabeling that
  preserves B. The symmetry Tₓ fixes x, so it fixes F(x)." (`Obelisk-Foundations.pdf`, page 3, as quoted in
  `framework-20261223/FRAMEWORK.md`, line 518; the file is at
  `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-revised-20261220/tmp/volumes/Obelisk-Foundations.pdf`;
  date unknown). **[source]**
- No names: "Syntax is closed: no names, literals, constants or binders." (`1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D3/text.md`,
  line 17; date unknown). **[source]**
- The tie-break and the seed: "Selection must be a total function of the agent's record with a fixed, specified tie-break.
  Probabilistic selection is admissible only as an explicit seed in the record." (`.../sources/spec/D7/text.md`, line 39;
  date unknown). **[source]**
- Decision 3: recorded as "No priority in the bare frame (P2)", where P2 is "the law uses no anchor beyond the pair it
  decides"; the weaker reading is "nobody is singled out: no names, no positions"; P2 is strictly stronger; settled Dec 29
  by Billy's answer "Yes, only those two" (`framework-20261223/CHAIN.md`, step 79, lines 256 to 260). On Dec 30 it is read as
  "all of it" ("all that can be compared gets compared", `CHAIN.md`, line 2493). **[source]**
- One half from no priority: "Under the trace rule, other tests give ½ ... The trace rule is decision 3 (no priority) applied
  to readings (step 64)." (`CHAIN.md`, line 55). **[source]**
- The refusal: "An attempted restriction with empty support is refused" (`house-29203/network/sovereign/Runtime.md`, line 11).
  **[source]**
- The bare-frame instances, in the chain: step 46, "No rule that respects the comparison can choose which enabled actor
  fires. The only invariant weighting is uniform."; step 47, "A record of profiles narrows the choice to a pair {a, T_x a},
  never to one."; step 48, "No law built from the comparison alone can choose. ... with any marks, invariant choices come in
  pairs."; step 24, "Turns by other actors do not commute." (`framework-20261223/CHAIN.md`, lines 101 to 104 and 53; Lean
  `AllSizes2.lean`, `Selection.lean`). And: "With no priority between the two (decision 3) they weigh the same, and the reading
  is 0" (`CHAIN.md`, line 228). **[source]**
- The dictionary defines a rule the same way: `produce` is the "unique productive Sp(2m,F_2)-equivariant rule satisfying
  Jacobi cyclic cancellation" (`3-studies/otherness/substrate-29078/Words.md`, line 153; date unknown). **[source]**

## 2. Premises, declared

- **L (the link).** The states, sends and refusals of the midnight link theorem (`closure/midnight/MIDNIGHT-FOUNDATION.md`,
  premises P1 to P5): two supports; a send is an answer the sender is sure of; the receiver keeps the cases that fit; a send
  the receiver would refuse (no case fits) is not a move. Sends made at once: the receiver keeps the cases that fit all of
  them, and the whole step is refused if it would keep none (the same refusal).
- **S (the symmetries).** For the runtime: the 24 permutations of the four questions, the flip of the answers of any set of
  questions (16), and the exchange of the two roles: 768 maps. Each keeps every rule of L; its generators are checked on all
  6,561 pairs (`sym_runtime.log`, first line). *Corrected:* the first version used 96 of them (the flip of all answers only).
  The Lincoln session found that all 16 flips keep L; the 8 that keep affine functions affine, which Runtime.md reads, give
  the same counts. For three bits: the 1,344 affine maps of the cases (each carries parity questions to parity questions and keeps every
  answer up to a fixed flip), and the exchange of roles: 2,688 maps. Each map keeps the rules of L. Smaller sets are run as
  controls (section 6).
- **N (singles out nothing).** A law singles out nothing when it commutes with every symmetry in S. This is the weaker
  reading of decision 3 ("no names, no positions") and D3's "no names". The settled reading P2 implies N, but it allows less:
  under P2 each send is decided alone, from its own pair, so a law cannot see that an act is the only kept one (that is the
  company, step 79). Under P2 only "all of it" (part 3) is left. So the forced single act of parts 1 and 2 belongs to the
  weaker reading. (The Lincoln session's audit, point a.)
- **P (the present state).** The law reads the present state only: decision 4, "Selection reads the present state only
  (P1)" (`CHAIN.md`, line 430). D7 lets a law read the whole record; a kept history can tell apart what the present no
  longer does, and then the four ways of section 0 are not all (the Lincoln session, round 57, `history_breaks`). P1 as its
  source says ("reads meanings only, not derivations") keeps the law from reading depth, size or history, so decision 4
  itself excludes `history_breaks` (the Lincoln session, Jan 2).
- **Not assumed:** no clock; no uniform weight (equal weights are derived, section 3, part 6); no simultaneous actual
  occurrence (making a set at once is tested, not assumed; where it is refused, it is not used); no new primitive; no
  tie-break (its least size is derived).

## 3. The theorem: selection on a shared link, with no names

Let s be a state, H the symmetries in S that keep s, and "kept" mean kept by every element of H.

1. **One act.** A law that picks one permitted act and singles out nothing exists exactly when every state has a permitted
   act that is kept. **[Lean]** `Curie.fixed_of_namefree`, `Curie.selector_iff`. **[exhaustive]** `brute_check.py`: on the
   tie model (3 cases, 49 states), every assignment of acts on every orbit was tried; the brute force agrees with the law on
   all 19 + 29 + 10 + 18 orbits (sends and ends, with and without the exchange of roles).
2. **Forced.** If exactly one permitted act is kept, every such law picks it. **[Lean]** `Curie.forced_of_unique_fixed`.
   **[exhaustive]** Runtime: 1,136 of the 2,320 agreeing states with a productive send. In 432 of them there is only one send.
   In the other 704 there are several, and the symmetry alone singles one out. No state has two or more kept sends, so
   wherever a law that singles out nothing exists, it is unique. The reason (the Lincoln session): all new answers of one side
   are alike, so a send is kept only if its side has just one; if each side has just one, the exchange of roles swaps them.
   Of the 1,232 agreeing pairs whose sure sets are incomparable, 704 are forced and 528 need a name (the Lincoln session
   finds the same, and 704 / 432 / 96 with the sides named). On the 3,616 disagreeing pairs with a productive send: 1,952
   forced, 0 with two kept, 1,664 none. So uniqueness holds on all 6,561 pairs (`sym_runtime.log`, last lines; the Maldacena
   session's step 272 rebuilt the runtime with no shared code and found the same). Three bits: 26,292
   of 36,444 (5,992 with several sends, `sym_general.log`). **[native]** `obl/S3_runtime_pick.obl`: A = {0, 1}, B =
   {0, 2, 4, 6}; A may send the answers to inputs 1 and 2, and B the answer to input 0. The exchange of inputs 1 and 2 keeps
   A and B and swaps A's two sends, so the one kept act is B's send.
3. **A set at once.** A law that makes a set of acts at once, and singles out nothing, makes a kept set, that is, a union of
   orbits. The set of all permitted acts is always kept. **[Lean]** `Curie.set_law_invariant`, `Curie.whole_set_fixed`. In
   agreement, all productive sends made at once are never refused (0 of 2,320 runtime states; 0 of 36,444 three-bit states),
   and such a law always completes (0 exceptions in both). This is decision 3's "all of it", and it ends at the forced end of
   link theorem part 6. **[native]** `obl/S2_agree_tie.obl`: A = {0}, B = {0, 1}; A's four sends are all moved by the
   symmetry, so no single send can be picked, but each gives the same end, and all four at once are accepted and give it.
4. **Disagreement: kept ends.** A law that singles out nothing and completes must end at a kept end. **[Lean]** part 1
   applied to the end it reaches. **[exhaustive]** Three bits, full symmetry: of the 5,504 disagreeing pairs whose end
   depends on the order, 2,464 have a kept end and 3,040 have none. No law that singles out nothing completes in exactly
   those 3,040 (items 6, 7, 9 and 11 of `sym_general.log`). So there: **such a law completes exactly when some end is
   kept.** The "only if" is general. The "if" is exhaustive here, with the full symmetry only: with the linear maps and roles
   (336 maps) it fails in 168 pairs (item 11). The exact criterion in general is the one `sym_core.py` computes (`NF`): some
   kept set of sends, made at once without refusal, leads to a state from which the same holds, down to an end. In the runtime no end depends on the order (0 of 4,160), and every law
   completes.
5. **The least supplied distinction.** A label that lets such a law land on an end e must have at least as many values as
   the orbit of e. **[Lean]** `Curie.orbit_image`, `Curie.label_orbit_ge`. It is enough: supplying one end of a least orbit
   lets the law complete in 3,040 of the 3,040 pairs (1,332 of 1,332 with the linear maps) **[exhaustive]**. So the least
   supplied distinction is log₂ of the least orbit of ends, exactly: 1 bit in 840 pairs, log₂ 3 in 1,624, 2 bits in 448,
   log₂ 6 in 112 and log₂ 7 in 16.
6. **Forced weights.** A law that picks at random and singles out nothing gives the same weight to all acts (or ends) of one
   orbit. If they form one orbit, each gets one over their number. Such a law always exists: the equal weight on all
   permitted acts. **[Lean]** `Curie.weight_const_on_orbit`, `Curie.one_orbit_uniform`, `Curie.uniform_namefree`. Of the
   3,040 pairs with no kept end, the ends form one orbit in 2,256, so every such law gives fixed weights: 1/2 in 504 pairs,
   1/3 in 1,176, 1/4 in 448, 1/6 in 112, 1/7 in 16 **[exhaustive]**. Across different orbits the weights are not forced.
7. **The smallest tie is a fair coin.** A = {0}, B = {1, 2} on three bits. A is sure of every parity; B is sure of none of
   A's four useful questions. Each send alone is accepted and ends the link at B = {1} or B = {2}. The exchange of bits 0 and
   1 keeps A and B and swaps the two ends. Every kept set of sends, made at once, is refused. So no law that singles out
   nothing can finish, except with one supplied bit or a coin with weights one half each. **[Lean]** `Tie.keeps_answers`,
   `keeps_state`, `swaps_ends`, `A_sure_B_free`, `swaps_sends`, `singles_accepted`, `joint_refused`, `no_fixed_end`,
   `fair_coin` (on the three-case form of the same tie). **[native]** `obl/S1_tie.obl`, 23 judgments.

8. **The count under each set of symmetries** is in section 6.
9. **The bare frame: twins come together, and the twin is forced.** In Turok's bare frame (start x, y; an act makes [u, v]
   from two things whose meanings differ; both orders, each once; to depth 3, 92 things) take two symmetries: s exchanges x
   and y inside every thing, and r reverses the order inside every thing. Both keep the rules. **[exhaustive]**
   `register_sym.py`: made in step, the world keeps all its symmetries at every round, no ready act is ever kept, every orbit
   of ready acts has 2 or 4 acts, and every round is a kept set that nothing refuses. So a law that singles out nothing and
   makes one act cannot start; it can only step, each act with its orbit: twins together. Made one act at a time, the fewest
   supplied bits are exactly 1 if the law may read the order of making (symmetries {1, s}), and exactly 2 if it may not
   ({1, s, r, sr}); the search gives the histories, and the exhaustive first three acts give the lower bounds. These are
   log₂ 2 and log₂ 4, as the Lincoln session's `ChainRound.total` says they must be. With {1, s, r, sr},
   after the first act [x, y] the only act a law that singles out nothing can make is its twin [y, x]. **[Lean]**
   `Bare.start_no_kept`, `sr_keeps_W1`, `s_breaks_W1`, `r_breaks_W1`, `only_twin_kept`.

## 4. What this settles, and how it joins the canon [mine, on the results above]

- **The midnight question, first half.** Under the weaker reading of decision 3, the construction forces the next act exactly
  when one permitted act is kept by every symmetry of the state. That is 1,136 of 2,320 runtime states and 26,292 of 36,444
  three-bit agreeing states. Where two or more are kept (0 in the runtime; 6,048 on three bits), a law that singles out
  nothing exists but must still choose. Where none is kept (1,184; 4,104), no single act can be chosen without a name.
- **"Symmetry gives silence", made exact.** The Dec 20 claim is right for a law that picks one act. It is not the whole
  story: such a law may also make a whole orbit at once, which always works in agreement. Silence is forced only where no
  act is kept, no kept set can be made at once, and nothing is supplied.
- **D7, placed.** D7's "fixed, specified tie-break" is a name, and its "explicit seed in the record" is a coin in its
  distribution; once its value is in the record and read in a fixed way, it is a name too. The law says where they cannot be
  avoided (no kept act and no step), and what the seed's outcomes must weigh if its use singles out nothing (equal within
  orbits). A tie-break is fixed once, for all states, so its size is not the per-state bound of part 5. The Lincoln session's
  `ChainRound.total` gives the whole: |G| is the product of the alternatives at each act times the symmetry left, so making
  things one act at a time costs exactly log₂ |G| bits of name. Part 9's 1 and 2 bits are log₂ 2 and log₂ 4. D7 and D3 meet,
  and must give way to each other, exactly at the tie states.
- **Decision 3, both readings.** "All of it" is the step. It finishes every agreeing link with no name, and it is refused at
  every symmetric disagreement. The trace rule's one half (step 26) and part 7's fair coin are the same principle: no
  priority, applied to readings there and to ends here.
- **Lane 9's "weakest additional condition separating deadlock from completion".** For a law that singles out nothing: none
  in agreement; in disagreement, none when an end is kept, and otherwise exactly log₂ (least orbit of ends) supplied bits or
  a seed. The runtime's own refusal is what blocks the step, so it is what makes the supplied bit necessary. My earlier
  "local deadlock" (corrected after the Lincoln session's audit) came from a demand that P4 does not make. This one comes from
  N alone.
- **Steps 46 to 48 are this law in the bare frame.** There the symmetries move every enabled actor to every other, so no
  actor is kept (part 1), and "the only invariant weighting is uniform" is part 6 with one orbit. Step 47's pair {a, T_x a}
  is an orbit of two, so the bit left is part 5's least name, one bit. Step 24 says turns by actors that are other to each
  other do not commute, so "fire every positive pair at once" is not one well-defined step; that is the bare-frame form of the
  refusal that blocks the step here. Then only the name (an order), the coin ("they weigh the same", line 228) or silence
  remain, which is where the chain's open question about an order stands. What is new here is the general law, with the
  step as a fourth way, its exact cost and weights, and its counts on the link. [mine]
- **One global bit, again.** Steps 22 and 45 found that "a firing bit that respects relabelling is one global bit", and step
  26a that "the sign is one global bit". Part 9 gives the same number for making the bare frame one act at a time, when the
  law may read the order of making; if it may not, it is two bits, and the twin of each free choice is forced. Lincoln's
  result that "in step" can never be found wrong from inside fits: in step is what a law that singles out nothing does. [mine]
- **Backreaction.** In agreement each answer received enlarges the receiver's sure set, the sends commute, and the step
  works. In disagreement one answer can disable another, so a kept set can be refused. The tie needs both: a symmetry that
  swaps the ends, and answers that disable each other.

## 5. The three hard problems [mine]

1. **Enactment.** Which act happens is forced by the construction exactly where one act is kept. Elsewhere the register
   needs a step (agreement), or a name or a seed (symmetric disagreement), and the least size of the name is exact. This
   does not say which act a real process takes. It says what any process that singles out nothing must do.
2. **One common implementation.** All laws that single out nothing agree exactly at the states with one kept act. Where two
   or more are kept, they may differ without naming anything. Where none is kept, no such law picks one act. In the runtime,
   under its full symmetry, the middle case never occurs: such a law is unique wherever it exists. *But not in the register*
   (the Maldacena session, step 272, asked by Billy to test this "rigorously"; rechecked here): there two or more kept acts
   are the rule (bare frame, at 5 acts: 1,224 of 1,230 states; linked start, after one act: all 13 ready acts), and three laws
   that single out nothing spend differently before 10 of 15 meanings first exist. The reason is the one given for the
   runtime: there the new answers of one side are alike, while the register's words differ. What does give one continuation
   is a law that reads only the pair (P2) and the present (P), with "it goes on": all of it, in rounds. N is not needed for
   that. So hard problem 2's one implementation rests on P2, P and "it goes on", and in the Lincoln session's sorts "it goes
   on" can never be caught from inside.
3. **Measure.** Equal weight is forced within each orbit, and only there. It is fully forced in 2,256 of the 3,040 stuck
   pairs. Across orbits the weights stay supplied. This is not a Born rule. It is the exact part of "no priority" that
   reaches weights.

## 6. Adversarial controls

- **The symmetry is a premise, and the counts follow it.** Fewer symmetries, fewer ties; none, no ties:

  | Count | full | smaller | smaller | smallest | none |
  |---|---|---|---|---|---|
  | Runtime, no kept send (768 / 384 no roles / 96 first version / 24 / 1 maps) | 1,184 | 752 | 688 | 304 | 0 |
  | Three bits, no kept send (2,688 / 1,344 / 336 / 16 / 1 maps) | 4,104 | 2,928 | 2,046 | 0 | 0 |
  | Three bits, no kept end | 3,040 | 3,040 | 1,332 | 0 | 0 |

  With no symmetry, the forced states are exactly those with one productive send (432 runtime; 20,300 three bits).
- **The declared symmetry was wrong once.** The first version's runtime S (96 maps) was not the full symmetry of L. The
  Lincoln session found it; the counts above are for the full 768, and `sym_runtime.log` keeps the 96 as a variant.
- **Necessity and sufficiency are kept apart.** Part 4's "only if" is a theorem. Its "if" holds for the full symmetry over
  three bits and fails in 168 pairs for a smaller set of maps; both are reported.
- **The general law is checked against brute force** on every orbit of the tie model (part 1).
- **An independent native rebuild** (the Turok session, `checks/turok/obl/Common_15_Kept.obl`, at `78f924697`; rechecked
  here: 18 judgments satisfied, each refused when turned round alone, and its generator `common-gen/gen17.py` rebuilds the
  file byte for byte). It starts from this report's premises with no shared code and finds the symmetries differently, as
  the permutations of the 8 cases that keep the 14 half-spaces. Every count of part 4 matches: full symmetry 2,464 kept /
  3,040 not / 3,040 not completing; linear maps 4,172 / 1,332 / 1,500 with the 168; label 3,040 of 3,040; one end orbit
  2,256; least orbits 840 / 1,624 / 448 / 112 / 16. Its judgments prove "completes iff some end is kept" under the full
  group and refute it under the linear maps.
- **The native files** hold 40 judgments; each is satisfied, and each, turned round alone, gives exactly one failure.
- **The Lean file** prints the axioms of all 25 theorems; none uses `sorryAx`.
- **Numbers on the plates** are read from the logs by `plates.py`, not typed.

## 7. Limits

- Only finite models are counted: the runtime and all supports on three bits.
- The symmetries are declared (premise S). A law that is allowed to see more structure has fewer ties.
- The law reads the present state (premise P). A law that reads a kept history can break ties the present cannot.
- The forced single act needs the weaker reading of decision 3; under P2 only "all of it" is left.
- Part 4's "if" is shown for three bits with the full symmetry only.
- Nothing here is a claim about physics.

## 8. Plates

- `PLATE-1-tie.svg`: the smallest tie and its three ways out.
- `PLATE-2-counts.svg`: how often the symmetry forces the next act, with the control table.
- `PLATE-3-exits.svg`: what a law that singles out nothing can do at a state.

## 9. Replay and files

`bash replay.sh` from this folder, with `OBL` set to the collected `obelisk-lang`, and optionally `LEAN_BIN` and `MATHPROJ`
for the Lean file. It reruns every program against its log, regenerates the native files and the plates byte for byte, runs
every native judgment with the flip test, compiles the Lean file, and checks `SHA256SUMS`.

- `sym_core.py`: the shared analysis (kept acts, orbits, completion by a law that singles out nothing, labels).
- `sym_runtime.py`, `sym_runtime.log`: the runtime, four sets of symmetries and the control.
- `sym_general.py`, `sym_general.log`: every support on three bits, five sets of symmetries.
- `brute_check.py`, `brute_check.log`: brute force against the law on the tie model.
- `register_sym.py`, `register_sym.log`: the bare frame (part 9).
- `lean/SymmetryLaw.lean`, `lean/SymmetryLaw.log`: 25 theorems.
- `gen_obl.py` → `obl/S1_tie.obl` (23), `obl/S2_agree_tie.obl` (11), `obl/S3_runtime_pick.obl` (6).
- `plates.py` → the three plates; `shot.cjs` renders them for a visual check.
