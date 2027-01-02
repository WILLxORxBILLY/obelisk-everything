# .obl, derived

One chain. Each step uses only the steps before it. The name in brackets is the Lean theorem in `checks/Obl.lean`. That file imports nothing. Lean 4.36 accepts all of it, with no gaps. Where a step was checked by exact count or by number instead, it says so.

`+` is XOR, `·` is AND.

## 0. How this is rooted in .obl

Not all of this text has the same root. This table says which part has what.

| Steps | Root in .obl | What is not from .obl |
|---|---|---|
| 1 to 5 | F1 to F9; the words `other`, `change`, `word`. Since Dec 29 the price of order is forced: any sign rule that adds up, whose two orders differ by otherness, with the swap and the mark as questions, is `left` (u₂·v₁, `change` of the mark of u and the swap of v) up to the signs of words, and it fixes the questions; `word` composes with exactly this sign (`checks/Order.lean`, `checks/Law.lean`) | That the swap and the mark are questions (step 7), and that the price adds up in each charge |
| 6 | F18 and F19; `turn`, `braid` | |
| 8 | F15 and F16; `covers`, `force` | |
| 7, 9, 13 to 18 | The signed records of Dec 12 and the balanced turn of Dec 21; the cone, the cell and the point A of `Primitives.lean`. Since Dec 28: distance between states inside the cone (up to scale) is a theorem of the cone's form, kept by turns and evidence that are not forced, with the triangle inequality (`checks/Distance.lean`); the region of a record of any size (same file); a state is other to its own copy exactly when it is not forced (Obl.lean's `gap_is_self_otherness` with `forced_iff`; two cases in .obl, `obl/54-Copy`); step 9 through a record of any size (`checks/RecordTurn.lean`); step 16's count of arrangements (`checks/Arrangements.lean`). Since Dec 31: the cone, right angles and forgetting for many questions every two other, and the ball is full, up to a factor above zero, for at least two questions, at least one case, t > 0 and the shortfall a sum of squares; pushes and turns keep the form, and the gap closes on a question of the span (exactly, over a field, with the whole above zero), and it is the whole of a state and its copy less their leans on the doubled questions; and step 18's record, over a field (`checks/ManyQuestions.lean`) | Step 16's count of arrangements, wear over many steps, and step 13's single direction on the surface, for many questions |
| 10, 11 | F21 and F22; sovereignty as in the Dec 8 Lean core | |
| 12 | F16, F20 to F22. If the next act is a function of the trace, the state of F22 fixes it, and the states of F22 are the least machine that does it (Obl.lean's `present_is_enough`, `least_state`; `checks/Next.lean` builds that machine) | That the next act is a function of the trace at all: the register's A2. And the need that picks the act (F12; `obl/README.md`, "Which port next") |
| 19 to 28 | Only `word`, on more than one site. Since Dec 26 these are theorems about counts or charges: the amounts of one pair of inputs, and the cone (`obl/43-Amounts`, `checks/Amounts.lean`); what each of two sides sees alone, and the one shared i that makes the rest knowable (`obl/44-TwoSides`); the link, both gaps, the sphere and the third axis of steps 19, 20, 21 and 25 (`obl/45-Meeting`, `checks/Meeting.lean`); the three-way number, the floor, the triangle and the agreed unit of steps 21 and 25 (`obl/46-Three`, `checks/Three.lean`); the port, links composing and crossing of steps 22 and 23, and the group law of step 28 for any number of sides (`obl/47-Compose`, `checks/Port.lean`, `checks/Groups.lean`, `checks/GroupsAll.lean`); the axis counts of steps 25 and 26 for charges, from `change` and the Arf invariant (`obl/48-Axes`, `checks/Axes.lean`, `checks/AxisCount.lean` for every number of wires, `checks/axes_checks.py`). The mixed half of step 26 is proved in Lean, without Hurwitz's theorem (`checks/MixedFrames.lean`, `checks/mixed_checks.py`). The one i of `word` is a theorem inside every group of i-wires. For all sites it is one supplied group, which one launch keeps but does not make, and which two launches join by one meeting, as N − 1 sign bits of wiring or junction state once N launches are joined (`obl/49-SharedI`, `checks/GroupsAll.lean`, `checks/shared_i_checks.py`, `checks/launch_checks.py`, `checks/two_launches_checks.py`, `checks/record_meeting_checks.py`). Since Dec 28 also: the true pair share is the square of the least link side 3 can leave (`checks/LeastLink.lean`) | Audited Dec 30 (`checks/ManySides.lean`): every result named in steps 19 to 28 is a Lean theorem, for any amounts, and for any number of sides or wires where the text says so. Four were checked only by number, and one count was left as algebra; all are now proved: the port of any number of wires (step 22), the sphere on four wires (step 25), leaving one by one (step 27), the short record of step 28 along any run (`checks/GroupRun.lean`), and the count of directions that unlink two sides (step 21, `checks/Unlink.lean`). Also proved since: the five axes of three wires are questions, every two other [`five_axes_other`]. Left: the readings (sovereign, private, no common clock; step 24 is read from steps 20 to 23, not proved); the names (link, three-way number, unit, hand, group); found by search, not proved: that 5 to 8 wires have sets of 10, 11, 13 and 17 axes with X and Z among them, and the unseen patterns of five wires (step 26). Also since proved: a forced answer is copied to any number of wires [`copy_forced`], and once every side has asked itself one time, in turn, every side is a group of one times a number [`all_asked`]. Adjacent, named only to place it: this is known mathematics of real two-answer states. Twice the link, without its sign, is the concurrence; T is Cayley's hyperdeterminant (four times its size, over the square of the whole, is the three-tangle, which is never below zero); the sphere is Bloch's; step 23 is teleportation and entanglement swapping; `no_copy` is the case of no-cloning by `other` onto a blank wire; the four-wire sphere is the eight-square identity; and the stop at four wires matches Hurwitz's theorem |
| 29 | "Two meet through a shared port"; `line`, `compose`. Since Dec 28, when the state is a pairing, from step 31's law, for the states that force the fusion of all ends (`obl/50-Pairing`, `checks/Pairing.lean`). Since Dec 30: what asking Y through two spent lines leaves, exactly, and that runs of own steps on even numbers of a side's ends cannot clear it, while three on odd numbers can (`checks/SpentLines.lean`, `checks/Links.lean`); and step 22's port is the ring pairing of the ends after each wire's quarter turn (`checks/PortRing.lean`) | How the other full states, with half their charges on an odd number of ends, read as ports. Proved: each is one question (the fusion of all ends) away from the pairing kind; a full state of questions of the other kind is fixed by its even half; and over each full state of questions of the pairing kind there are exactly 2^(N−1) full states of questions of the other kind, one for each half [`checks/Pairing.lean`: `two_kinds`, `ask_allEnds`, `pairing_kind`, `other_kind_by_even`; `checks/Halves.lean`: `every_half_extends`, `other_kind_reading`, `other_kind_count`] |
| 30 | `port`, `line`, `witness`, `compose`; `SharedPorts.lean`. A `line` in the dictionary is just the question of step 30: two different ports, a square above zero, and two opposite signs | |
| 31 | F22. Since Dec 28 the full state, with the reply of each forced charge, is F22's state: two states give the same replies to every list of questions exactly when they are the same (`obl/51-Futures`, `checks/Futures.lean`). Since Dec 28 the law itself is derived: it is what asking does to a table of amounts, from the sign rules of `word` (`checks/Law.lean`) | |
| 32, 33 | `turn` on one target. Ends from pairs: `ends_grow`; `obl/50-Pairing` writes the ends it gives on four wires as words. Since Dec 28 the number of ports two sides share, and what is private, are theorems for any sides (`obl/52-Ports`, `checks/Ports.lean`); so are step 33's counts: what a full state holds, and what a meeting changes (`obl/53-Counts`, `checks/Counts.lean`) | |
| 35 | `word` and `enact` (signed words; turns and comparisons written as `enact` and the commutator sign), `force`; register F15, F16, F18: the lift's action, the criterion, the five places, the meetings and the rooted comparison are all in these words (`obl/55-Contact`, `checks/Contact.lean`). The lift (x + y)/√2 itself is a sum of two words, not a word | The go-between and its one-sided action; own turns on a side's own parents only; the root pair, its forced start, its meetings and the final reading; that parents are questions (actual receipts may not be: the algorithm lane's ledger, K5) |
| 36 | `word` and `enact`, `force`: each actual chart claimed axis by axis, then the receipts as products of axis words (`obl/56-Square`, `checks/Square.lean`) | The charts and pairs as Origin Reports 57 and 58, Report 20 and Blueprint 16 state them; the own turns; for the kind of lift, a signed structure or the phase i; a root, to read the sign |
| 37 | Ring statements and counts over the signed structures of J8 and J6 (`checks/RealTurns.lean`); `obl/56-Square` claims the parities natively under the declared charge | That a turn keeps products and fixes ±1, that the turns are real (no i), and that R's own turn is live |
| 38 | `word` and `enact`, `force`: the actual chart and a root on a fifth wire (`obl/57-Reading`) | The root, its start, its meetings, the reading, and which word it is conjugated by; R's own turn; the phase i on 39 and the turned 32 |
| 39 | `word` and `enact`, `force`: every signed program in real words on one more wire (`obl/58-RealReading`, `checks/realify_checks.py`, `checks/SparePair.lean`) | The one shared i-wire of the shared-i work (nothing acts on it by X or Z); the orientation of i is a free choice that no claim of the 11 signed programs reads (58 is written with i → +J, and its pins check that choice) |

**A side is not an expression.** In Obelisk an expression is a running session: one launch, sovereign, with its own private context. It acts from inside. In steps 19 to 33 a "side" is only a set of charges. What is proved there about sides is not proved about expressions. In the record two expressions that meet remain two. In step 28 two sides that join act as one. So step 28 is not a description of expressions that meet.

**What no step here settles.** The register keeps two things open: A1, what interactions can happen, and A2, which one is enacted. For lines, `obl/10` to `obl/13` answer A1: two lines can interact exactly when they are other, and what it does is forced. `obl/14` to `obl/16` answer A2 for telling what is forced: the free side is the one that changes, and the order does not matter. When both sides are free, `obl/17` and `obl/18` keep both, and nothing has to pick. That something happens at all was decided by Billy on Dec 24 (F2 read as witnessed; see `obl/README.md`). A2 is open as to whether a side tells what it knows, and where it goes next. Step 12 and step 27 say which questions are free. They do not say that any of them is asked.

**What is written in .obl itself.** The folder `obl/` has 58 programs in the 32-word language, run through its own compiler and certified in Lean: 3,748 claims (`START.md` and `obl/README.md` keep the count). They cover many of the steps, in part or whole; `obl/README.md` gives the steps for programs 1 to 24 (not 21) and 55 to 58, and the table above names the programs for steps 19 to 33. **Where this text and those programs differ, trust the programs.** `obl/README.md` says what could not be written: amounts, and one state of two sides.

`Obl.lean` has its own definitions. It does not import those of the repository. That the two agree is by reading, except where a program in `obl/` shows it.

## 1. Start

Two things are other: `D(a,b) = 1`. Otherness goes both ways, and a thing is not other to itself. That is the start. A few rules are put in later. They are listed near the end, under "What is put in".

## 2. `other`

Compare two answers. The comparison goes both ways, is silent on itself, and is not always silent. Only one rule does this: XOR. So `other` is not chosen. [`other_is_forced`]

## 3. Is, isn't, both, neither

Ask the pair about itself.

| | against a | against b |
|---|---|---|
| a | 0 | 1 |
| b | 1 | 0 |
| a + b | 1 | 1 |
| a + a | 0 | 0 |

Four charges, closed under `other`. Nothing else can be made from the pair.

## 4. The comparison of charges

Let comparison respect `other`: `B(u+v, w) = B(u,w) + B(v,w)`. Then one pair that is other fixes the whole table:

`B(u,v) = u₁·v₂ + u₂·v₁` [`comparison_is_forced`]

## 5. `change`

Write each charge as a swap and a mark. To join u and v, move the mark of u past the swap of v. The price is `u₂·v₁`. That product is `change`.

- Join in one order: `u₂·v₁`. In the other order: `v₂·u₁`.
- Their XOR is `B(u,v)`. [`order_is_otherness`]

So `change` is what one order costs, and otherness is the difference between the two orders. **Two things are other exactly when their order matters.** Step 1 has come back as a result.

The charge of the joined step is the same in both orders. Only one sign differs, and only when the two are other. [`orders_differ_by_one_sign`]

**The price is forced, once the swap and the mark are questions** (Dec 29; `checks/Order.lean`). Take any price β of putting u before v that adds up in each charge, whose two orders differ exactly by otherness, and for which the swap and the mark are questions. (That last condition is put in, from step 7. Without it there are 8 such prices on one pair, and they give four different sets of questions.) On one pair it is u₂·v₁ or u₁·v₂ [`price_one_pair`], and these differ only by the sign of J [`relabel_J`]. On any number of wires it gives the same questions as the own change [`own_forced`], and it is u₂·v₁ added over the wires, up to giving each word a sign [`rule_is_left`]. So reading the price as `change` is not a choice. `word` composes with exactly this sign [`Charges.words` in `checks/Law.lean`].

## 6. The turn

`T_a(x) = x + B(a,x)·a`

- It undoes itself. [`turn_turn`]
- It keeps every comparison. [`turn_keeps`]
- When a and x are other, `T_a(x) = T_x(a)`: the same result whichever acts. [`same_result`]
- A turn passes through a turn: `T_a T_b = T_c T_a`, with `c = T_a(b)`. [`crossing`]
- On the four charges, a rule that adds no witness and keeps what is other can only be the turn, or nothing. [`idle_or_turn`]

## 7. Superposition

Give the swap X and the mark Z whole-number amounts. From step 5, `XZ = -ZX`. [`orders_differ_by_sign`]

- `(xX + zZ)² = x² + z²`. A sum of questions is again a question. [`superposed_question`] (These are the questions whose two answers are at right angles. Step 30 has all of them.)
- Two sums are other exactly when `x·u + z·w = 0`, at right angles. [`right_angles`]
- Let `E = XZ`. Then `E² = -1`. [`square_is_minus`]
- Pass Z through `p + qE`. The result is `(p² - q²)Z + 2pq·X`. [`pass_Z`]
- That is one question again, and not a mix, only if p = 0, q = 0, or p = ±q. [`balanced`]
- So the one true mix that carries questions to questions is `1 + E`. It takes Z to X, which is the turn. Twice, it takes Z to -Z. [`balanced_is_turn`]

The turn of step 6 is the equal sum of "no step" and "step".

## 8. The record and force

A record r answers q exactly when equal records give equal answers. [`recover_iff`]

At one record value, let m cases say yes and n say no.

| m | n | |
|---|---|---|
| > 0 | 0 | Is |
| 0 | > 0 | Isn't |
| > 0 | > 0 | Both |
| 0 | 0 | Neither |

There is always one answer, and only one. [`force_unique`]

## 9. Force and the sign are one measure

Ask q, keep only the record, ask q again. The return fails by

`(m + n)² - (m - n)² = 4mn` [`failure`]

- Zero exactly when the answer is forced. [`forced_iff`]
- Full exactly when m = n. [`balanced_iff`]

So Is and Isn't are the clean return. Balanced Both is the full failure, and there the signed return, done twice, is `-1` (`obl_checks.py`, exact fractions, 1,500 cases; since Dec 28 proved for any record of any size, `checks/RecordTurn.lean`: the defect of asking twice through a record is Lᵀ L and is zero exactly when every record value forces the answer [`defect_is_LL`, `defect_zero_iff_forced`], and the signed return done twice is −1 on what the record keeps exactly when every record value leaves the answer balanced [`quarter_iff_balanced`], and then on its image by T too [`quarter_on_image`]. Not on everything: with four cases at one record value and answers 1, 1, −1, −1, (JT)² keeps (1, −1, 0, 0)). That is the E of step 7. Force measures how far a state is from a quarter turn.

## 10. The expression

An expression has a state S, puts something on a port, and takes what comes back:

`put : S → Out`, `take : S → In → S`

- **Markovian.** Two pasts that leave the same state have the same future. [`present_is_enough`]
- "Same future" stays true after any reply, so it is itself a state. [`same_futures_step`]
- No record that is enough can keep less. [`least_state`]
- **The sign is in the state.** After one `1 + E`, the odds of the two starts are alike. After two, the starts are told apart. A rule on the odds alone takes alike to alike. [`odds_look_alike`, `difference_returns`, `odds_are_not_the_state`]

## 11. The meeting

Two expressions on one port. Each takes what the other puts.

This step is the case where what is put is forced. Step 20 has the other case.

Exchange one of them for any expression with the same future at the port. The other goes through exactly the same states, for any number of meetings. [`inside_stays_inside`]

So the inside never crosses. Only what is put on the port does.

## 12. The next step

An expression holds the set U of cases still open to it. A reply to q closes the cases that disagree.

**Which questions are steps?** Exactly the free ones. If U forces q, the reply changes nothing. If U leaves q at Both, every reply changes the state. [`step_iff_free`]

So the present state itself says which steps there are. Nothing outside it is needed.

**In what order?**

- Two questions: the order does not matter. Both orders leave the same state. [`questions_commute`] Asking again adds nothing. [`question_once`]
- Two turns: the order matters exactly when the two are other. [`order_matters_iff`]
- Two signed steps: the two orders give the same charge, and differ by one sign exactly when they are other. [`orders_differ_by_one_sign`]

So, for a given set of steps, order is a real choice only between steps that are other.

- Joined signed steps: the order leaves one sign, and step 10 puts that sign in the state.
- Turns: the two orders end in different places. The order is then a difference in what is done. It is fixed by the state of the expression that does it, because `put` is a function of S: one state, one next step.

**No selector is needed above the expressions, if the state fixes what is put.** That is an assumption here (step 10). What the register gives (`checks/Next.lean`, with Obl.lean's `present_is_enough` and `least_state`): if the next act is a function of the trace, then two traces of one state (F22) do the same next act [`act_fixed`] and reach one next state [`next_fixed`], and the states of F22 are the least machine that does it [`machine_refines`, `f22_machine`, `f22_exact`]. That the act is a function of the trace at all is the assumption, moved, not removed: it is A2. Free or forced is read from the state. Order between silent steps changes nothing. Order between steps that are other is part of the state that makes them.

## 13. The cone

Write a state in amounts: the whole t, and how far it leans on Z and on X, as z and x. For m yes and n no on Z: `t = m + n`, `z = m - n`, `x = 0`.

`gap = t² - x² - z²`

- For counts, the gap is `4mn`. That is the failure of step 9. [`gap_is_failure`]
- No direction gets a negative weight exactly when `t ≥ 0` and `gap ≥ 0`. [`cone`]

That region is a cone. Nobody drew it. It is what "no negative weight" means.

- **On the surface** the gap is 0. One single direction is a line on the surface. [`ray_on_cone`]
- **On the axis** x = z = 0, and every question is balanced.

The weight that one direction gives to another is the square of their overlap. [`overlap_squared`]

## 14. Right angles

Two questions are other exactly when they are at right angles (step 7). Inside the cone this has a result:

**If the state fully forces one of them, it is exactly balanced on the other.** [`forced_then_balanced`]

So two questions that are other can never both be forced. Certainty about one is an open bit on the other.

## 15. The geometry is not flat

Two things can be done to a state without opening it.

- **Turn:** pass it through `p + qE`. The gap keeps its size against the whole. [`turning_keeps`] The balanced one is a quarter turn of the disk. [`quarter`]
- **Evidence:** join an independent reply to the same question. The counts multiply: `(m·m', n·n')`. [`evidence`] This pushes the state toward the surface and keeps the form. [`push_keeps`]

Turns and pushes together keep `t² - x² - z²`. That form is all the geometry there is. (For many questions at once, pushes and turns keep the form of any two states up to scale, and the form gives a distance with the triangle inequality: the paragraph after step 17.) Distance follows from it:

- From the centre, the distance to a state is half the log of its odds, `½·log(m/n)`, without its sign. Evidence adds along it, with its sign.
- The surface is endlessly far away. No finite amount of mixed evidence forces an answer.
- Two leans at right angles give `cosh c = cosh a · cosh b`, and not `c² = a² + b²`. So the space curves inward.

(Since Dec 28 the three lines on distance are theorems, over any ordered ring, `checks/Distance.lean`, with square roots given as numbers whose squares are named. With a = the signed distance from the centre, e^a = (t + z)/√gap; its square is the odds m/n, so a = ½·log(m/n), and the distance is |a| [`half_log_odds`; exp and log are not in core Lean, so E = e^a is read, not proved]. Evidence multiplies e^a, so signed distances add [`evidence_adds`, `evidence_adds_distance`]. Evidence of finite mixed counts keeps the gap above zero [`evidence_never_forces`], and no bound on the distance holds [`surface_far`]. At a right angle at the centre, cosh c = cosh a cosh b [`right_angle_law`]. More: between two states inside the cone, gap above zero, the form gives a distance [`ip_nonneg`, `rev_cs`]; it is a distance between states up to scale. Turns and evidence that are not forced keep it [`turned_ip`, `pushed_ip`], and it obeys the triangle inequality [`triangle`], because the Gram determinant of three states is a square [`gram_square`]. `geometry_checks.py` checks some of this by number.)

## 16. Entropy

Take a state and an independent copy of it. Compare them with `other`. Of `(m+n)²` pairs, `2mn` differ.

**Twice that is the gap.** [`gap_is_self_otherness`] In .obl (`obl/54-Copy`): one draw is never other to itself; a forced state is never other to its copy; a state that is not forced can be.

A thing is not other to itself (step 1). A state can be other to its own copy, and the amount is its entropy. It is zero when the answer is forced, and greatest when balanced.

Counting says the same. The m yes and n no can be arranged in `(m+n)!/(m!·n!)` ways. That is 1 exactly when the answer is forced, and most when balanced. Its log is the number of bits. (Proved for every count, `checks/Arrangements.lean`, with A(m, n) built from the last case, so that A(m, n)·m!·n! = (m+n)! [`A_fact`]: one exactly when forced, counting no cases at all as forced, as `forced_iff` does [`A_one_iff`], and most when balanced [`A_max`]. The gap 4mn is zero and largest at the same places [`gap_ends`]. That per case they agree at both ends is not proved.) Taken per case, for many cases, the gap and the bits agree at both ends. In between they are different measures.

**Wear.** Compare two independent states with `other`, and their leans multiply. [`leaning_multiplies`] Do it k times and a lean z, as a share of the whole, becomes `z^k`. Unless the lean is full, that is exponential decay to one whole bit, with no clock in it.

So the two ways to join pull apart: evidence adds distance from the centre, and `other` wears it down. (For many questions at once, see the paragraph after step 17.)

## 17. The arrow

Turns and evidence keep the form. Dropping the lean on X does not:

`gap after = gap before + x²` [`forgetting`]

It can only grow, and it stays the same only if there was nothing to drop. **Forgetting is the only step here that opens a state.** That is the one-way step.

(Since Dec 31, the main claims of steps 13 to 17 hold for many questions at once, in `checks/ManyQuestions.lean`, over any commutative, linearly ordered ring, on any number of cases; step 18 is under step 18. A state is any mix of tables; a question is symmetric, done twice is the plain table, and two questions are other when they anticommute. For questions every two other, the leans of any state add up, squared, to at most the whole squared: the cone becomes a ball [`cone_many`]. A state forced on one of them is balanced on every other one [`forced_balanced`]. Forgetting along one of them keeps its lean and drops the leans on all the others, so the gap grows by their squares, up to scale (the mix has twice the whole, so the gap grows, times four) [`forget_parts`, `forget_many`]. On three wires, step 25's five axes give a five-way ball [`five_axes_ball`]. The ball is full: with at least two questions and at least one case, every point with t > 0 whose squares fall short of the whole squared by a sum of squares (one square over the real numbers, four over the fractions and the whole numbers; over other ordered rings a real condition) is a state, up to a factor above zero; it is made of the columns of t plus the combination of the questions, and plain tables [`ball_full`, `five_axes_full`]. One question can fail: with the plain table as the only question it is not full [`one_plain_not_full`]; two suffice. That a single table lies on the ball's surface is not shown, and it is false for some sets (X and Z of one wire of three). Steps 15 and 16 too, in the same file: a push along one question (evidence, the step a + b c) mixes the whole with the lean on c and multiplies the other leans by a² − b², and a turn in the plane of two questions (the step p + q c d) turns their two leans and multiplies the whole and the other leans by p² + q² [`push_parts`, `turn_parts`]; so both keep the form of any two states, whole times whole less leans times leans, up to (a² − b²)² or (p² + q²)², and with it the gap [`push_form`, `turn_form`]. (The push is step 15's push along Z by weights (a + b)² and (a − b)², up to 2: evidence whose counts are squares. With a = ±b, or p = q = 0, the factor is zero. The distance too: the form of two states is never below zero, and its square is at least the product of their gaps, so cosh d = form / √(gap gap') ≥ 1 is defined [`form_states`, from reverse Cauchy–Schwarz, `lor_rev_cs`]; pushes and turns keep it; and it is a distance, with the triangle inequality [`triangle_many`, over an ordered field, from Cauchy–Schwarz at right angles to a state, `lor_perp_cs`]. The lines on evidence along one question are the one-pair ones.) The gap is zero when the state is forced on a question of the span, a combination with amounts whose squares add to one [`forced_closes`]; over a field, if it is zero and the whole is above zero, the state is forced on the combination with amounts lean / whole [`gap_zero_forced`]. Over the whole numbers that can fail: on one wire the table (2, 1) has whole 5, leans 4 and 3, gap zero, and no whole-number combination forces it. The gap is greatest, the whole squared, exactly when every lean is zero [`gap_max_balanced`]. Step 16's copy too: put a state and an independent copy side by side. A question asked of each, doubled, is a question on the pair, and the doubles of questions every two other commute in pairs [`dbl_symm`, `dbl_sq`, `dbl_commute`]. Leans multiply: the pair's lean on one question of the first and another of the second is the product of the leans, for two states (one step, as in step 16) [`wear`]. So the gap is the whole of the two copies less their leans on the doubled questions [`copy_gap`]. For one question c this is step 16's count of pairs that differ: with m and n the weights of the state's yes and no parts on c, it is 4mn, twice the 2mn pairs that differ (algebra, not written in Lean). With two or more questions it is not a count of pairs that differ: on one wire the table (1, 0) is forced on Z, has gap zero, and still differs from its copy on X in half the pairs.)

## 18. The cone and the cylinder

Now hold a record r, and ask q through it. Three amounts add up to one whole:

`d² + U + V = 1`

- d: how far q leans before you look, without its sign.
- V: what the record tells. It is a sum of squares. [`told_part`]
- U: what stays hidden. It is the gap at each record value, added up. [`hidden_part`]

Put `h = 1 - d` and `r² = d² + U`. Then every record lies in

`1 - h ≤ r ≤ 1`

- **`r = 1 - h`, the cone:** U = 0. The record forces the answer everywhere.
- **`r = 1`, the cylinder:** V = 0. The record tells nothing.

| Place | r | h | |
|---|---|---|---|
| Apex | 0 | 1 | balanced before, fully told: one whole bit is told |
| Base rim | 1 | 0 | forced before you look |
| Upper rim | 1 | 1 | balanced, and nothing told: one whole bit is hidden |

The upper rim is maximum entropy given the record. By step 9 it is where the signed return, done twice, is `-1` on what the record keeps. **The quarter turn lives where the record is blind.** Apex and upper rim have the same open question. They differ by one bit of record.

(Since Dec 28 proved for records of any size [`record_region`]: what the record tells is the spread of the leans of its values [`told_is_spread`]. Before, checked in exact fractions on 3,000 random records.) (Since Dec 31, for many questions at once, in `checks/ManyQuestions.lean`, over an ordered field: a record read jointly with every question of the set (a label on which table of the mix, or a record on other wires) splits the state into branches. With the branches' weights, the leans before looking d (those of the branches added up) and in each branch ℓ, the lean squared |d|², what the record tells (the spread of the branches' leans around d) and what stays hidden (each branch's gap over its whole squared, weighted) add up to one, the last two at least zero [`record_law`]; so every record lies between the cone and the cylinder, |d|² ≤ |d|² + hidden ≤ 1. Nothing is hidden exactly when every branch's leans have squares adding to one (its gap zero; over a field, forced on one question of the span); nothing is told exactly when every branch leans as before looking [`record_edges`]. Every branch must occur, and there must be at least one. The adding up to one is algebra; only hidden ≥ 0 uses the questions.)

## 19. Two at once

Steps 19 to 28 give each side its own wires, silent to the other side's, and let any two sides ask a joint question. Step 29 says what makes that possible, what it costs, and where it does not hold.

Give each side of a meeting its own pair: X₁, Z₁ and X₂, Z₂.

- On one side, X and Z are other. [`one_side_other`] Asked jointly, `X₁X₂` and `Z₁Z₂` are silent to each other. [`joint_silent`] So both can be forced together.
- One side's "both" squares to `-1`. Alone, it is not a yes-or-no question. [`both_alone`] Joined with the other side's "both", it squares to `+1`. [`both_together`] **It can be asked only at the meeting.**

Take the state where the two bits agree, in equal amounts.

- `X₁X₂` and `Z₁Z₂` are both forced. [`shared_forced`]
- Each side alone is exactly balanced on its own X and Z. [`each_side_balanced`]

The meeting is on the cone, and each side is on the axis. Entropy is 0 for the two together, and one whole bit for each. **So the state of a meeting is more than the two states side by side.** What is forced belongs to neither side.

Nor was it there before. Join the joint questions in two ways. Both give "both together", with opposite signs. [`two_ways`] No list of answers written down beforehand can do that. [`no_list`] The answer comes from the meeting.

## 20. Sovereign, and joined

How can each side be private when the two together hold something? Write the state of the meeting as a table of amounts `f(a,b)`: a is side 1, b is side 2.

**Each side has its own numbers.** Side 2 alone can find out only the sums over a. That is its private state.

- Side 1 may do any step that can be undone. None of side 2's numbers change. [`alone_changes_nothing_there`]
- Side 1 may ask itself and keep the reply. Side 2's numbers do not change until the reply crosses. [`asking_there_shows_nothing_here`]

So sovereignty holds for joint states too. Nothing done on one side shows on the other.

**What they hold together is one number.** Let

`link = f(0,0)·f(1,1) - f(0,1)·f(1,0)`

- The gap of side 1 and the gap of side 2 are both `link²` (`4·link²` in the scale of step 13). [`same_gap`] What is open for one is open for the other, by the same amount.
- `link = 0` exactly when the joint state is just the two states side by side. [`beside_no_link`, `no_link_beside`]
- Neither side can change the link by a step that can be undone. [`alone_keeps_link`]
- Asking breaks it. Once one side asks itself and keeps the reply, no link is left. [`asking_breaks_link`] The other side cannot see that this happened.

So, when the two together are one table and nothing else is involved, the entropy of each side is exactly what it holds jointly with the other.

**A link is made only at a port.** The meeting is `other`, done across it: b becomes `other(a,b)`. Take two sides that are not yet linked, u and v. After the meeting,

`link = u₀·u₁·(v₀² - v₁²)` [`meeting_links`]

- **If side 1 is forced** (u₀ or u₁ is 0), there is no link. Its answer crosses as a plain message. [`message`] This is the put and take of steps 10 and 11.
- **If side 1 is free,** its free question does not cross as an answer. It becomes a link, unless side 2 is already fully on X. [`shared_is_made`]
- **If side 2 is forced on X,** side 2 stays as it was, and side 1 takes the sign. [`acts_back`]
- The same meeting done again undoes itself. [`across_twice`]

So put and take are the case where what is put is forced. Links are the case where it is free. Force decides which one a meeting is.

**Which side acts on which?** The one step carries X from side 1 to side 2, and Z from side 2 to side 1. [`both_directions`] Both directions are in the same meeting. Which one you see depends on which question you ask, and the two questions are other.

**What two sides hold together is the four charges.** Start from the shared state. Side 1 alone puts a charge on it: is, isn't, both or neither.

- The four results are fully apart. [`four_apart`]
- `X₁X₂` and `Z₁Z₂` read which charge it is. [`read_together`]
- Each side alone finds the same numbers for all four: exactly balanced. [`seen_by_neither`]

Two whole bits are there, and neither side has any of them. Step 3 has come back: the four charges of one pair are the four ways two sides can be joined.

**A full link lets nobody else in.** If both joint questions are forced, whatever a third party holds stands beside the pair and is not linked to it. [`full_link_is_exclusive`]

**So the two fit.** The private state is what a side can find out alone, and no act elsewhere touches it. The joint state is what only a meeting can find out. Neither side can read it or make it alone. Either side can lose it, by asking.

It also says what must be kept. If two sides will never meet again, their private numbers are enough for every future. If they can meet again, the link must be kept too, because the next meeting can use it. State depends on the meetings that are still possible.

## 21. Three sides, and more

Now `f(a,b,c)` is the state of three sides. Sides 1, 2 and 3 each keep their own numbers.

**One side against all the rest.** List every case of the others together. The gap of one side is the sum of its squared links over every two of those cases. This holds for any number of others. [`gap_is_links`] So a side with no gap is linked to nobody. [`closed_is_unlinked`] **To be forced is to stand alone.**

**How the gap is shared out.** Let `p₁₂` be the lean of sides 1 and 2, together, on "both together": their link, added up over side 3's two answers.

`gap₁ = p₁₂² + p₁₃² + T`

- `p₁₂²` is held with side 2, `p₁₃²` with side 3. T is held only with the two at once. Nothing is left over. [`shared_out`]
- T is one number, and it is the same from every side. [`three_way`]
- No side can change T alone, by a step that can be undone. [`alone_keeps_three`]
- When two sides meet, the third keeps its own gap. [`others_meet`]

**The two ends.**

| State | p² with each | T | gap |
|---|---|---|---|
| One free answer on all three wires | 0 | 1 | 1 |
| Exactly one of the three is yes | 1 | 0 | 2 |

In the first, everything is three-way, and no two are linked by themselves. In the second, everything is in pairs. [`port3_is_three_way`, `one3_is_in_pairs`]

**The third side decides the link of the other two.** Let side 3 ask along the direction (u,v). The link left between 1 and 2 is

`link₀·u² + m·u·v + link₁·v²` [`link_after_asking`]

T is `m² - 4·link₀·link₁`, which tells how many directions make this zero. So T says which questions of side 3 unlink the other two:

- `T > 0`: two directions do. [`two_unlink`]
- `T = 0`: one direction does, or all do. [`one_unlinks`, `all_unlink`]
- `T < 0`: none does. [`cannot_unlink`, `none_unlinks`] This is for the two axes X and Z only. Step 25 adds the third axis, and then one always does.

(Proved in `checks/Unlink.lean`, over any ordered field, for real directions too: a question unlinks the two exactly when it is along one of the directions counted here. For T > 0 this takes a square root of T: with whole-number or fractional directions, two unlinking directions exist only when T is a square; for example link₀ = 1, mix = 1, link₁ = −1 gives T = 5 and no such direction. That a real question reaches the least link when `T ≥ 0` is [`reach_real`], step 25.)

**The triangle.** `gap₃ ≤ gap₁ + gap₂`. [`two_plus_two`] So the three gaps are the squared sides of a triangle with no angle past a right angle. The angle at side 3 is a right angle exactly when sides 1 and 2 are left unlinked, whatever side 3 asks. [`right_angle_iff`] **Right angle means nothing between them, here too.**

**A state made of `change`.** T can be below zero. Then the pair parts add up to more than the gap: they overlap. Step 25 settles this. Take equal amounts, and let the sign be the `change` of every pair:

`sign = a·b + b·c + a·c`

Then "both together" is forced on all three pairs at once. [`both_on_every_pair`] So one joint question can be forced for every pair of the three. A full link cannot: it needs both joint questions forced, and that shuts everyone else out (step 20).

## 22. A port with many wires

A port holds one answer. Put a free answer on it.

- One more wire joins by one more `other`. [`wire_joins`]
- One wire asks X: the rest are still one port. For one of the two replies, it has a mark on one wire. [`ask_X_keeps_port`, `ask_X_other_reply`]
- One wire asks Z: the port ends, and every other wire is forced to the same answer. [`ask_Z_ends_port`]
- With three wires or more, any two of them always agree, and still hold no link. With two, they are the shared state of step 19, linked. [`two_of_port`, for any number of wires]

So a port gives plain agreement to any two, and holds the rest in all of them together. **What a wire asks decides if the port lives.**

(Since Dec 30, how this port comes from the ports of step 29, in `checks/PortRing.lean`, for any number of wires. Each wire has two ends. Pair each wire's interior end with the next wire's exterior end, around a ring. Read on the wires, each line is X on two neighbouring wires, and the fusion of all ends is Z on every wire: one answer on all the wires, along X [`ring_is_xport`]. Each wire's own quarter turn exchanges X and Z on it [`turns_swap`]. So a charge is forced by the ring pairing exactly when its word, after every wire's quarter turn, is forced by this port [`port_from_ring`]. The reading of ends as words is one to one and keeps otherness [`phi_iso`, `phi_psi`, `psi_phi`].)

**A free answer cannot be copied.** If `other` onto a blank wire gave two copies side by side, the answer would have to be forced. [`no_copy`] A forced answer can be copied to any number of wires [`copy_forced`]. A free one is only shared.

## 23. Links compose, and questions cross

A is linked to B with charge u. B is linked to C with charge v. A and C have never met. B asks its own two wires together, and finds the charge w.

**Now A and C are linked, and the charge is `u + v + w`.** [`links_compose`]

Links compose by `other`. The rule that compares two answers is the rule that joins two links.

- Until w crosses, A and C see nothing new. Their joint cases are even. [`no_link_without_the_message`]
- w is forced once B has found it, so it can cross as a plain message.

The same step carries a free question. Side 1 holds any free question q, and one end of a link with charge u. It asks the two together and finds w. **Side 2 then holds q, turned by `u + w`.** [`crosses_whole`] When w arrives, it undoes that by the same charge again, up to one common sign. [`carry_back`] Side 1 never learns q: all four findings carry the same weight, whatever q is. [`finding_tells_nothing`]

So sovereign sides can pass things in these ways:

| What crosses | What is enough | What is left at the port |
|---|---|---|
| A forced answer | one message | nothing |
| A free question, whole | one full link and two message bits | nothing |
| A link to a third side | two links and two message bits | nothing |

(Since Dec 30 and 31 the message bits in this table are shown to be the least, whatever links are spent (for a link to a third side, under the conditions below), in `checks/Least.lean`. Summed over the messages, side 1's steps change nothing side 2 can read; so if side 2 always answers right, there are at least as many messages as values [`messages_count`]: a forced answer, two values, needs one bit. Side 1 can put one of the four charges of step 20 on its wire, shared with a wire of side 2, and the four are every two at right angles [`bell_orth`]. A protocol that carries the wire whole leaves side 2 holding the charge, beside any leftover shared with side 1, spare links included; so it needs four messages, two bits [`carry_count_any`, `free_needs_two_bits`]. The same holds for a link to a third side that joins a full A–B link, whatever B does: with B as side 1 and A and C together as side 2, B can put one of the four charges on its end of the A–B link first, which on a full link is the same as putting it on A's end; so any protocol that makes a full A–C link leaves A and C holding one of four charges at right angles, and needs four messages [`third_side_bits`]. The new link must join the given A–B link: in every branch, before side 2's fix-up, A's end a of that link is fully linked into side 2. This is needed, since the rest of the start may already hold an A–C link, and then no message is needed. From any links, partial or not, the same holds when A and C share nothing at the start [`third_side_any`]: read from B, side 2's start fills a product of the room of A's part times the room of C's part; summed over the messages, B's steps change nothing side 2 can read; and a branch holding a full A–C link, wherever its ends lie in A and in C, fills at most a quarter of that product; so at least four messages have a branch that happens. Fix-ups are by A and by C, each on its own side. (The start's form, A's links on one part of B and C's on another, is no extra assumption: A and C share nothing exactly when B's cases split that way after a size-keeping step of B, if B may add blank cases; this is known mathematics, not written in Lean. Swapping meets the form with four messages, and a start of three equal weights between A and B, with no full link factor, with twelve.) For a free question, one full link and four messages do it (`least_checks.py`). The links are the least too. Measure a link by how much of a state's weight one product direction can catch: at most half for a full link. This is "at least as linked as one full link": with more pairs of wires, links that are not full can together meet it. If every branch after side 1's own steps is at most half caught, so was the state before [`link_monotone`]; and a full link times any shared state is at most half caught [`branch_half_any`]. So if the acting side starts with its part of the shared state and a state of its own, and every branch is a full link across times any leftover, the shared state is at least as linked as one full link [`link_needed_local`]. Carrying a free question whole needs this [`link_needed`]. A link from A to C made from links A–B and B–C needs both: across A | B C the acting side holds the B–C link as its own state, and across A B | C the A–B link, so neither is assumed full [`swap_links`]. No link, and one link not full, fail the measure [`no_link_fails`, `partial_fails`]. The model is one round, one way, with no errors.)

Links are used up. Messages are plain, forced and copyable. No one stands above and picks: each side acts on its own wires, and only forced answers cross.

## 24. What a side must keep

This step is read from steps 20 to 23. It is not a separate theorem.

Each side keeps its own numbers. The meetings that are still possible decide what else must be kept.

- No more meetings with anyone: its own numbers are enough.
- It can meet one other again: that link.
- Three can meet: the pair links and the three-way part.
- It can meet someone it never met: its links to those between them, because links compose.

That is still Markovian. The present state is enough, and nothing about the past beyond it is used. But the present state of several sides is not a list of private states. Part of it is held only between them.

## 25. The third axis

X and Z are two axes. "Both" is the third charge, and it squares to `-1`. Why, and where is its axis?

**Why `-1`.** The sign of a square is the `change` of a charge with itself, `u₁·u₂`. A swap pays nothing, a mark pays nothing, and "both" pays one. [`square_is_own_change`]

**One side alone has no third axis.** To make the square `+1`, "both" needs a unit: something that commutes with everything on that side, and squares to `-1`.

- What commutes with X and Z on one side is a plain amount. So there is no unit there. [`no_unit_alone`]
- What is other to X and Z on one side is an amount of "both". Its square is never above zero. [`no_third_alone`]

**The unit is the other side's "both".** It commutes with all that side 1 has, and it squares to `-1`. [`the_unit`] Nothing new is put in. So the third axis is

`Y = both₁ · both₂`

It is a yes-or-no question, and it is other to X and to Z. [`third_axis`] With that unit there is only one such axis. [`third_axis_unique`] **The third axis exists only at a meeting.**

**The sphere.** Take one side and one partner wire. Let x, y, z be the leans on X, Y, Z.

`x² + y² + z² = t²`, always. [`sphere`]

So the whole is always on the surface. And the gap of step 13 has a name:

`gap = t² - x² - z² = y²`, with `y = 2·link` [`gap_is_third`]

**What a side has open is its lean along the third axis.** The gap, the entropy and the link are that one lean. The disk of step 15 is the shadow of the sphere, as one side sees it. A side alone can find the size of y, and never its sign. [`hand_is_hidden`]

**Three turns.**

- A side's own turn goes around the third axis. It trades x and z, and y stays. [`own_turn`]
- The other two turns need the partner. They trade x or z for y. [`meeting_turns`]

So a meeting is what moves a state between "leaning" and "linked". That is step 20 again, now as a turn of the sphere.

**No one has to hold the unit for all.** Two sides can have two different partners, and so two units. If "both together" is forced to `-1` on the two partners, the two units act as one on that state.

Any number of sides can do this among themselves. Give every case the same amount, with the sign that `change` pays on every pair. Then "both together" is forced to `-1` on every two of them. [`agreed_unit`] **That is what the state made of `change` in step 21 is: one unit, agreed by all and held by none.** No common clock or outside mark is needed.

**The three-way number is settled.** Let side 3 ask along the third axis. What is left between sides 1 and 2 has squared size `p₁₂² + T`. [`after_third_question`] So T is never less than `-p₁₂²`. [`three_floor`]

| | true pair share | three-way share |
|---|---|---|
| `T ≥ 0` | `p²` | `T` |
| `T < 0` | `p² + T` | `-T` |

The shares add up to the gap in both rows, and none is below zero. [`shared_out`, `shares_settled`] The overlap of step 21 is gone. T below zero meant that part of the "pair" lean was not a link, but the agreed unit. In the state made of `change`, the true pair share is 0. [`paid_has_no_pair`]

(That the true pair share is the square of the least link side 3 can leave, over all its questions, is proved: [`least_bound`, `reach_real`, `reach_third`] in `checks/LeastLink.lean`, for any amounts. With T ≥ 0 a real question reaches it; with T < 0 only a question on the third axis does.)

**More partner wires, more axes.** Count the questions that are all other to each other, X and Z among them:

| Wires, with its own | Axes | Gap is |
|---|---|---|
| 1 | 2 | 0 |
| 2 | 3 | 1 square |
| 3 | 5 | 3 squares |
| 4 | 9 | 7 squares |

Each time, the squares of the leans add up exactly to t². (Two wires: `sphere`. Three wires: [`five_axes`]. Four wires: [`sphere4`], the nine axes from their charges. The counts, for every number of wires: [`axis_count`].) So "the third axis" is what one partner wire gives. More partners give more axes, and up to four wires the gap is their squares added up. Step 26 shows that this stops there.

## 26. Where the sphere stops

Call a set of questions that are all other to each other, with X and Z among them, a **frame**. A frame is **full** if the squares of its leans add up to t² for every state. One to four wires have a full frame. **Five wires or more have none.** `change` is the reason.

**What a full frame needs.** Every axis swaps some of the wires. Take a state with only two cases, in equal amounts: side 1 says no in one and yes in the other, and the partners differ by a pattern s.

- X, Z and the other axes can lean on it only if their swap takes one case to the other. So the only axis that sees this state is one with the swap pattern s.
- So a full frame needs an axis for every pattern s on the partner wires. With n wires that is `2ⁿ⁻¹` axes, and Z.

**What `change` allows.** The axes are questions, so each has zero `change` with itself. Add several together, and the `change` of the sum is one for each pair that is other. [`own_add`]

Suppose the swaps of the added axes cancel. Then only marks are left, and marks alone pay no `change`. [`marks_pay_nothing`] So the number of pairs must be even.

- Take X and five more axes, with swaps that cancel. Six questions have 15 pairs. 15 is odd. **So six such axes cannot be.** [`six_cannot`]
- With four partner wires there are such patterns: swap wire 1, wire 2, wire 3, wire 4, and all four. They cancel.
- More partner wires still have those five patterns.
- With one, two or three partner wires, the sets of patterns that cancel have 3, 4 or 7 members. With X that is 4, 5 or 8 questions: 6, 10 or 28 pairs. All are even, so nothing stops it, and step 25 has the frames.

So the full frame ends at exactly four wires. (Proved for every number of wires: four wires have one [`sphere4`], and from five wires on there is none, for charges and mixed axes alike [`no_full_frame`]. `stop_checks.py` solves the conditions for 1 to 8 wires and agrees.)

**Mixed axes do not help.** The proof above is for axes that are charges. An axis can also be a mix of charges with amounts. Let `N = 2ⁿ⁻¹` be the number of cases of the partners. A full frame then gives `N - 1` quarter turns on the partners, all other to each other. Multiply them in every way. Half of the products, `2ᴺ⁻²`, must be independent of each other, and there is room for only `N²`.

| Wires | N | `2ᴺ⁻²` | `N²` | |
|---|---|---|---|---|
| 4 | 8 | 64 | 64 | fits exactly |
| 5 | 16 | 16,384 | 256 | impossible |

(Proved in Lean since Dec 28, by a related count, in `checks/MixedFrames.lean`: fullness gives exactly 2ⁿ⁻¹ + 1 axes, and k mutually other axes need 2ᵏ⁻¹ ≤ 4ⁿ, so n ≤ 4. The result is related to Hurwitz's theorem: sizes multiply only in 1, 2, 4 and 8 dimensions.)

**What stops, and what does not.**

- The number of axes does not stop. The most there can be for 5, 6, 7 and 8 wires is 10, 11, 13 and 17 [`axis_count`], and sets that large, X and Z among them, are found. A full frame would need 17, 33, 65 and 129.
- Links do not stop. One side can be linked with any number of others, and its gap is still the sum of its squared links (step 21).
- For any one state, one third axis is always enough, with any number of others. [`one_axis_per_state`] Two answers can use up only one quarter turn's worth of partner.
- What stops is **one frame for all states**. From five wires on, whatever frame is held, some state has an open part that the frame misses. If the axes are charges, some state is not seen by the frame at all. With five wires and the ten axes found, seven patterns are unseen.

So past four wires no fixed set of mutually other questions is enough. Which question is useful depends on the present state. Step 27 says how far the state picks it.

## 27. Which question

Take one side and its partner wire, with leans x, y, z and whole t.

**A state is a question.** Add the axes in the amounts of the state's own leans: `xX + yY + zZ`. That question answers yes on the state, with certainty. [`state_is_its_question`] So the state and the question it forces are the same thing, written twice. Every other question is open by the angle between them.

**Two kinds of question.** Side 1 has its own questions, along X and Z. The meeting has one question, Y, that is other to all of them.

- The best own question is the one along the side's lean. Its openness is `y²`.
- The openness of Y is `x² + z²`.

**Together they are always the whole, t².** [`open_trade`] What is closed to one kind is open to the other.

**What each does.**

| Ask | What is left, for any state and any reply |
|---|---|
| an own question | no link [`own_question_unlinks`] |
| the meeting question | a full link [`meeting_question_links`] |

And each opens the other. With no link, Y is exactly balanced. With a full link, every own question is exactly balanced. [`each_opens_the_other`]

So there is a beat of two: an own question cuts the link and opens the meeting. The meeting makes the link and opens the own questions. **After the first step, each change from one kind to the other is one whole open bit.** And because the two add up to t², there is always an open question. A state with a partner cannot run out of steps. Nothing outside has to start the next one.

**What the state picks, and what it does not.**

- It picks the kind. Y is no step when the link is full, and the question along the lean is no step when there is no link.
- It picks one own direction, if it has a lean. Asking along the lean is the only own question that leaves the side's own numbers as they are. Any other adds the square of the lean at right angles to the gap. [`along_the_lean`]
- With a full link there is no lean, and the state picks no direction. All own questions are the same to it.

**The direction is then the side's own.** Whichever way it asks, the other side's numbers do not change. [`choice_is_private`] The other side is left along that same direction, and cannot tell until a message crosses. [`same_direction_there`] So the one thing the joint state does not fix is a thing that only the side itself holds. I read that as sovereignty: it needs no rule from above, and it breaks no rule.

This corrects a stronger claim at the end of step 26. The state does not always name one question. It names the kind, and the rest is private.

**A third joins.** Sides 1 and 3 have a full link. Side 2 stands alone. Sides 1 and 2 ask the meeting question. Now no two have a pair link of their own, and everything is three-way: one unit, agreed by all. [`a_third_joins`]

**One leaves.** In that state, side 3 asks itself, along any direction. The other two are left with a full link, whatever the direction. [`one_leaves`] With more sides, they can leave one by one, and every two that remain still agree fully. [`leave_one_by_one`, for any number of sides, leaving at any places, each along any direction]

So the agreed unit is a group that others can join and leave by their own questions. The plain port of step 22 is not like that: one wire that asks Z ends it for all.

## 28. Many partners at once

Now there is any number of sides. Each step is one of the two kinds of step 27: a side asks itself, or two sides ask the meeting question. This step gives one law for all of it.

**Groups.** Call two sides joined if their meeting question is forced. If 1 is joined to 2, and 2 to 3, then 1 is joined to 3. So the sides fall into groups. A side alone is a group of one.

**A group has one number.** It is `p + qE`, with `E² = -1`: the number of step 7. A side alone has it too: p and q are the amounts of its two answers. [`alone_is_a_group`]

- Each member has a hand, `+` or `-`: which way round it holds the unit.
- To read the amount of a case, add the hands of the members that say yes. Turn the number by that many quarters. Take the first part.
- The turn of any one member is the turn of the whole group. [`one_turn`]

**So a group of any size has the same kind of state as one side.** Many joined sides are one side at the next port. Nothing in the law asks how many are inside.

**The law.** z and w are the numbers of two groups. `w̄` is `p - qE`.

| Step | What happens | Number |
|---|---|---|
| Two groups meet, one reply | they become one group | `z·w` [`groups_join`] |
| Two groups meet, the other reply | the same, with the hands of the second turned over | `z·w̄` [`groups_join_over`] |
| Two of the same group meet | nothing: it is forced, so it is no step | z [`forced_inside`] |
| A member asks itself, along w | it leaves with w, and the rest stay one group | `z·w̄` [`member_leaves`] |

**Meeting multiplies. Leaving divides.** A number `p + qE` has a size and an angle. So angles add when groups meet, and subtract when a member leaves. For the other reply, turn the second group over, or turn the leaver's angle by a quarter.

**Nothing is lost.** Put together what left and what stayed, and it is the same number, up to size. [`number_kept`]

**Every real step is one whole bit.** When two groups meet, the two replies have equal weight. When a member leaves a group of two or more, the two replies have equal weight. [`always_balanced`] The number never tips a reply. Only a side alone has a lean of its own.

**The number is held by all and by none.** In a group of two or more, each member alone is exactly balanced. The number shows only in all the replies together: each one that leaves takes its angle off, and the last one alone leans by what is left.

**Order is local.**

- Meeting questions never disturb each other, even when they share a side. The order in which groups join does not change the number. [`joining_order`]
- A side's own question does not disturb the meetings of others.
- A side's own question and its own meetings are other. There order matters. [`order_is_local`]

**So the only order there is, is each side's own order between asking itself and meeting.** Steps with no side in common have no before and after. There is no common clock, because there is nothing for one to order.

**How a group moves with no one directing it.** Each side makes its own steps, in its own order. Each step reads only the numbers of the groups it touches. Everything else stands still. The whole state is one number for each group and one hand for each side. The full table for n sides has `2ⁿ` amounts, and it is not needed.

That is the Markovian state of the whole, written short. (Proved for any number of sides and any run of steps [`run_table`, `checks/GroupRun.lean`]: from any start of groups that share no side, after any meetings between groups and any leavings, the full table is exactly the one the short record gives, with no rescaling. (A meeting inside a group is forced, so it is no step. A group that a leaving leaves with no member stays in the record with no side, as a common factor; `group_checks.py` drops it and compares up to a common factor.) Each step is [`meet_step`], [`leave_step`], and inside a group [`inside_forced`]. Before, `group_checks.py` walked 840 random steps with 2 to 6 sides.)

**How far this goes.** The law covers the two kinds of question of step 27. From any start, once every side has asked itself one time, every side is a group of one; that the law holds from then on is not written out. [`all_asked`, for the sides asking in turn, one after another: the table is then the record of groups of one, times a number no asked side's answer changes; that the law of `run_table` then holds is not written out] Other joint questions, such as `X₁X₂` alone, and the port of step 22, can lead outside it. Step 31 has the law for those too.

## 29. The meeting, from the shared port

A word first. In this step, "port" means an **end** of a line. Step 30 finds the port that lies on the boundary itself. The two are not the same, and step 30 says how they fit.

Start again from ports. A **line** is a pair of ports. A side holds some ports, and its own lines are the pairs of ports it holds.

**Other and fusion.** Two lines are other exactly when they share one port. Fusion is `other` on the ports: the shared port cancels, and the outer ports stay. `AC + CB = AB`. [`shared_port_is_other`] Lines that share no port are silent. [`no_shared_port_is_silent`]

**Step 1 was already a meeting.** Side 1 holds A and C. Side 2 holds C and B. They share C.

| Charge | Line | Whose |
|---|---|---|
| a | AC | side 1's |
| b | CB | side 2's |
| both | AB | neither's: its two ports are held by two different sides |
| neither | none | |

So the four charges of step 3 are what one shared port makes of two sides. Steps 3 to 9 and 13 to 18 can be read as this one meeting.

**Why two sides can meet.** Let the two sides fuse any number of their own lines.

- With no port in common, no line across is ever made. [`no_port_no_crossing`]
- With one port c in common, every line across is made: `pc + cq = pq`. [`port_makes_crossing`]

**So two sides can meet directly exactly when they share a port.** This is now a result, and not something put in. (A third side that shares a port with each can still join them, because links compose.)

**Two kinds of port.** AC and CB are questions, and their fusion AB is a quarter turn (step 7). For that, A and B must be of one kind, and C of the other. A line between unlike ports is a question. A line between like ports is a turn. (`port_checks.py`, every pair of 6 ports.) The turn by a line exchanges its two ports, and does nothing else. So a line always stays a line. [`turn_exchanges`]

Step 30 shows what the two kinds are: an end of one kind lies in the exterior field, and an end of the other kind lies in the interior field.

**The state is a pairing.** Let all the forced questions be lines. Then every port is in exactly one of them: each port has one partner.

- p with its partner is forced. p with any other unlike port is exactly balanced: one whole bit.
- Ask the line pq, where p was with r and q was with s. Now p is with q, **and r is with s**. [`rewiring`, `silent_stays`]
- It stays a pairing, always between unlike ports. [`stays_a_pairing`, `stays_unlike`]
- All other ports stand still. [`rest_stands_still`]

**When the state is a pairing** (Dec 28; `obl/README.md`, "Which states are pairings"). The paragraph above put it in. Step 31's law now decides it, for the full states that force the fusion of all ends (their charges are all even, what lines make; for those, other is an odd number of shared ends). From any such state, asking the N lines of a pairing gives that pairing [`pairing_from_lines`]. A forced question on exterior ends leaves those ends with no partner [`no_partner`]. On 4 + 4 ends, four questions on four ends each, the first the Y on the four exterior ends, force a full state with no line at all [`S8_full`, `S8_no_line`, `S8_reached`]. So lines make a pairing, and answering Y takes the partners of its ends away. With all charges there are more full states: some force a single end, and on 4 + 4 ends some force one or three lines. Each of them leaves the fusion of all ends free, has exactly half its charges on an odd number of ends, and is brought to the pairing kind by asking that one question [`two_kinds`, `ask_allEnds`]; the states of the pairing kind are exactly those that force it [`pairing_kind`].

That is the whole law of the step: **ask a line, and partners change.** The fusion `pr + qs` is silent to pq, so it is kept, and that is why r and s find each other. (`port_checks.py` walks 384 random steps on the full table of amounts, with 4 to 10 ports. The state is the pairing after every step, and every real step is one whole bit.)

**How a link is made.** Side 1 takes c: p is with c. Then side 2 takes c: q is with c. Now p, inside side 1, is with q's old partner, inside side 2. [`two_takes`] Two takes of one port, and there is a line across. Neither side asked anything about the other. If they share no port, and start with no line across, they can never make one by their own lines. [`stays_apart`]

**What of steps 19 to 28 comes back, and what changes.**

| Earlier | From the shared port |
|---|---|
| A link is made only at a port | Now proved. It takes two takes of one shared port |
| Links compose | Comes back: a side asks a line on two of its ports, and the partners of those ports, wherever they are, become partners |
| One whole bit for each real step | Comes back |
| The rest stands still, and no common clock | Comes back |
| The beat of two | Comes back as **who holds the port**. While 1 holds c, 2's line to c is open, and the reverse |
| Nothing one side does shows at the other | Changes. It holds for lines off the shared port. A take of the shared port does show: that is the contact |
| The only order is each side's own | Changes. Two takes of the same port by two sides are other, so their order matters too |
| Any two sides can ask Y | Falls. They need lines across, and those need a shared port |

**What Y costs.** Y is on four ports, two of each side, all of one kind. Lines alone never force it: every partner is of the other kind, so those four ports never close among themselves. To ask it, two lines across are spent. Each side asks one question on four of its own ports: its two ports of Y, and its ends of the two lines. Each reply alone is an even bit. The two replies together give the answer to Y, with the right weights. (`port_checks.py`, exact, 10 random states.) So the group law of step 28 stands, at that price: two lines across and two messages for each meeting question. One thing is left over: a turn of one side stays tied to the spent ports.

(Since Dec 30 this is exact, for any full state that forces both lines and leaves Y free, in `checks/SpentLines.lean`. The two questions force Y [`protocol_forces_Y`]. The state they leave is the state of asking Y directly, turned by one charge: side 1's question plus the first spent line [`protocol_is_turned`]. So the two states differ by one charge among those that make them: side 1's question is forced where the first line was (half their charges are shared). That is the tie. Asking one spent line again clears it: the state is then exactly that of asking Y directly [`clear_by_line`]. No single turn on one side's ends alone clears it, of any parity [`turn_needs`, `one_side_cannot`]. Nor does any run of own steps on even numbers of a side's ends: such steps never lower the charges forced on one side alone [`own_steps_keep`, `checks/Links.lean`]; the protocol's state has more of them on side 1 than the direct state [`protocol_more_local`]; so no such run leads from the protocol's state to the direct one [`no_own_clearing`]. (The other way is one own step: side 1 asking its question.) Steps on an odd number of a side's ends are different: two odd charges on different sides are other, so such a step acts across. The turn across splits into an odd part on each side, and turning by side 1's part, then side 2's, then side 1's again is the turn across [`turn_three`]: three such own turns clear the tie [`odd_turns_clear`]. So the even steps are the local ones, and they cannot.)

**Sovereign, from ports.** What is private to a side is what is on ports that no one else holds. What it shows is what it does at a shared port. No rule adds that. It is what "no shared port is silent" says.

## 30. The two fields and the boundary

Steps 7 and 13 used right angles. That is a measure, and it was put in. Take it out again, and the two fields appear.

**All that one pair can make.** Besides a plain amount, that is `T = xX + zZ + eE`. [`el_is_sum`] Its square is a plain number:

`T² = x² + z² - e²` [`square_is_field`]

The sign of that number has three values, and nothing else is needed to tell them apart.

**Ports.** A **direction** is a pair of amounts, up to size. A **port** of T is a direction that T keeps.

| `T²` | Ports | Field |
|---|---|---|
| above 0 | two, when `T²` is the square of a whole number; else none | **exterior** |
| 0 | one (T not nothing) | **the boundary** |
| below 0 | none | **interior** |

[`two_ports`, `ports_and_fields`, `interior_no_port`] (`field_checks.py` counts the ports of every element with amounts from -6 to 6 whose square, if above zero, has a whole root; `fields_checks.py` checks the rest for amounts -4 to 4.) (Since Dec 31 the counts are proved, in `checks/Fields.lean`, section OnePair: two ports in different directions, and every port along one of them, when `T² = k²` with k > 0 [`two_ports_exactly`]; one port, and every port along it, when `T² = 0` and T is not nothing [`one_port_exactly`]; none when `T²` is not the square of a whole number [`no_root_no_port`]. Ports are whole-number directions, so X + Z, with `T² = 2`, is in the exterior field but has no port.)

- **Exterior, when `T²` has a whole root: a question.** Its two ports are its yes and its no. T keeps one and turns the sign of the other.
- **Boundary: one direction.** That is a forced answer.
- **Interior: a turn.** It keeps no direction, so it has nothing to show. From outside, no port of it can be found.

These are the two fields of the record: the same three cases, with the same count of ports.

(Since Dec 30 and 31, for combinations of charges every two other, on any number of pairs, in `checks/Fields.lean`, from the sign rules of `word` alone. Such a combination squares to a plain number: the squares of the amounts, with a minus for each turn [`square_law`]. Its sign separates the same three cases: below zero no direction is kept; at zero every kept direction is sent to nothing; above zero, with a root r, every kept direction is turned by r or by −r, and 2r times any table splits into such parts [`fields`]. With whole numbers a kept direction needs the square to be the square of a whole number [`port_square`, `port_whole_root`]: X + Z, square 2, keeps none. For one pair the counts are the table above, proved in step 30's own 2 by 2 setting (OnePair); for more pairs the kept directions come in larger families, not counted here. T = 0, the point A, falls in the zero case. On whole-number tables over n wires, the 2n ends are every two other, the exterior ones questions and the interior ones turns [`ends_other`, `end_own`]. So a combination of the ends squares to the exterior amounts squared less the interior amounts squared [`ends_square`]: the exterior and interior ends are the two fields, for any number of pairs. Combinations of charges that are not every two other are not covered: X on two wires squares to no plain number.) The point A is where T is nothing at all, so it is in neither field.

**States.** A state with whole t and leans x, z lies in the interior exactly when its gap is above zero, and on the boundary exactly when its gap is zero. [`state_in_field`] **An open state is interior. A forced state is on the boundary. A question is exterior.** The cone of step 13 is this boundary.

**Records.** In step 18 a record has h and r, with `r² - (1 - h)²` equal to what stays hidden. That is never below zero. So a record is never interior. It is a cell of the exterior field, or it is on the boundary `r = 1 - h`, and there it forces the answer everywhere. (For records with some lean, checked in exact fractions on 4,000 random ones.)

**What the boundary is made of.** Take a of X, which is exterior, and c of E, which is interior.

`(aX + cE)² = a² - c²` [`boundary_is_equal_amounts`]

**It is on the boundary exactly when the two amounts are equal.** So the boundary is not a third thing. It is one part of each field, in equal amounts.

- X with E is Z: a line from one field to the other is a **question**. Its two ports are the two equal mixes, `X - E` and `X + E`. The line crosses the boundary two times: once at yes and once at no.
- X with Z is E: a line that stays among exterior ends is a **turn**. It has no port.

[`line_across_the_fields`] This is why step 29 found two kinds of end, and why every question goes from one kind to the other. When such a line is forced, its two ends act the same on the state. [`forced_line_joins`] **So a state of step 29 is a way to join the two fields, end to end.**

**The bracket.** For two directions p and q, let `[p,q] = p₁q₂ - p₂q₁`. It is zero for p with itself, and it changes sign when they change places. [`bracket_rules`] Counted by two, it is `other` on the charges. [`other_is_bracket`] The two ports of a question are p and q, and its square is `[p,q]²`. So `other`, with amounts and a sign, is what the two fields are made from. No distance and no angle is used.

**Two questions meet.** Let one have ports p, q and the other r, s. Do them in both orders, and take the difference. The field of that is the sign of

`[p,r]·[p,s]·[q,r]·[q,s]` [`meeting_field`]

- **Zero: on the boundary.** This is so exactly when they share a port. [`shared_iff_boundary`]
- **Below zero: interior.** Their ports lie crosswise. The meeting is a turn. X and Z are such a pair. [`linked_pair`]
- **Above zero: exterior.** Their ports lie apart.

So X and Z, which began this text, share an end but no port. What they share is interior. Only the first case is a meeting at the boundary.

**What crosses at a shared port.** Let all questions here have one port in common. Then each has one number left, for its other port: a for one side, b for the other. Put the two questions together:

**What comes out is `a - b`, and nothing else.** [`only_the_difference`]

- Add the same amount to both, and nothing changes. What the two hold in common does not show. The meeting by itself tells neither a nor b. [`common_part_is_private`]
- Meetings at one port add: `(a - b) + (b - c) = a - c`. The one between drops out. [`meetings_add`]
- Counted by two, the difference is `other(a,b)`. [`difference_is_other`]

**So the first word of .obl is what a port does.** `other` is what crosses when two meet at the boundary.

**Memory, and the arrow.** Repeat the same meeting n times.

- At a port the result is n times the difference. It never comes back to nothing, unless there was no difference. [`never_returns`] Every direction moves, except the port. [`only_the_port_stays`]
- In the interior, four quarter turns are nothing. It comes back, and it does not count. [`interior_returns`]

So the interior can go around without a trace. The boundary keeps count. There is no clock in this: the count is the number of meetings at that port, and it is in the present state.

**How this fits step 29.** The counting there holds for any lines with two ends: who can meet, and what fusion cancels. The law that partners change is for ends, where the shared end is interior and the meeting is a turn. At a true port of the boundary the law is `a - b`. Step 31 joins the two.

## 31. One law

Two laws are left. Step 29: ask a line, and partners change. Step 30: at a shared port, only the difference crosses. They are one law.

**The state.** Call a state **full** if the charges it forces are exactly the charges that are silent to all the charges it forces. Nothing can be added to it, and nothing in it disturbs anything else in it.

**The law.**

> **Ask c. Keep every forced charge that is silent to c. Add c.**

- A full state stays full. [`law_keeps_full`]
- **It cannot be any other way.** Take any full state that has c in it, and that keeps every forced charge silent to c. It is this one. [`law_is_forced`]
- It is a step exactly when c is not already forced. [`law_step`]

So the law of the step is not chosen. It is what is left when c is answered and nothing is lost without need.

**It is what asking does** (Dec 28; `checks/Law.lean`). Hold a table of amounts. To ask c and hear r is to keep the part of the table that gives r. From the sign rules of `word` alone, c is then forced with r [`c_forced`]; every forced charge silent to c stays forced with its reply [`kept`]; fused forced charges are forced [`fused`]; and charges forced together are silent [`forced_silent`]. So what is forced after asking is exactly what the law gives [`law_from_asking`], and a reply against a forced one leaves nothing [`wrong_reply_empties`]. .obl's own words on tables over n wires obey these sign rules [`Charges.words`], so this holds for .obl's charges [`charges_law`]. The law is not put in.

This holds for any number of sides and for every question that is a charge: a side's own question, the meeting question of steps 25 to 28, `X₁X₂` alone, and a line between two ends. "Partners change" is one case of it. [`partners_from_law`] (`law_checks.py` asks 160 random charges on 1 to 4 wires, and compares with the full table each time. All agree.)

**With amounts.** Take any number of ends, some exterior and some interior. A **mix** gives an amount to each end. Two mixes have a bracket: multiply end by end, and count interior ends with a minus. A mix whose bracket with itself is zero is on the boundary. That is a port, now for many sides.

The state of step 29 is then a set of ports, all silent to each other, as many as there are ends of one field. It need not be a pairing of single ends. It can lie anywhere between pairings. (For full states on 4 + 4 ends whose charges are all even there is nothing between: four lines or none. With all charges, 1 or 3 lines also occur, `pairing_checks.py`.)

**The meeting, for many sides.** Two questions share the port v. Their other ports are p and q. One after the other, they do exactly what `m = p - q` does. Nothing else of p or q shows. [`only_the_difference_many`] Differences add. [`moves_add`] On a mix w that is silent to v, a meeting only adds some of v.

**Asking is meeting, again and again.** Ask a line with ports v and o, and let the reply be v. Let s be the state's own port that is not silent to v, in the same size as o. Then

`m = o - s`

is the difference between the question and the state. The state after the reply is

- v, and
- the mirror in m of everything the state had that was silent to v.

All of these are silent to each other, and what was silent to m too is kept as it was. [`asked_is_silent`] (Compared with the full table of amounts on 168 random questions, with ends mixed in many amounts. All agree, exactly.)

Now do not ask. Only meet at v, with that same difference m, over and over. After k times:

- s has gone to v, and that part grows as k².
- Everything silent to v has gone to its mirror in m, with some v. That part grows as k.
- What is left of the start does not grow at all. [`asking_is_meeting`]

**The full state is F22's state** (Dec 28; `obl/README.md`, "The full state is F22's state"). F22 says a state is what all futures tell apart. Take the full state with the reply of each forced charge. The replies agree with fusion through `left`, the sign `word` gives a product. Then the law with replies keeps such a state good [`next_good`]. The same state gives the same replies to every list of questions [`fut_same`]. Two different states are told apart by one question [`tell_apart`]. So the two are one [`full_is_F22`, `charges_F22`, on .obl's charges]. Without the replies it is not so: the same forced charges can leave different tables.

**So meeting without end goes to exactly the state that asking gives.** The two laws are one. A meeting at a port moves the state a little toward the port, by the difference. A reply is that, carried all the way.

Three things follow.

- **What a reply is.** A question and a state meet at a port. What crosses is the difference between them. When it is all across, the question is forced.
- **The arrow.** Each single meeting can be undone: meet with `-m`. The end of all of them cannot. The way back is lost only there. I read this as the same one-way step as in step 17.
- **No clock.** k counts meetings at one port. It is not time.

(This needs `[m,m]` not zero. Which of the two ports the reply is, stays open: that is the one whole bit.)

## 32. Where the ports come from

Step 29 put in ports by hand: that a side has them, that a line is a pair of them, and that lines are other when they share one. None of that has to be put in. It comes from which things are other.

**An end is not a new kind of thing.** Take one pair, a and b. The three charges a, b and both are all other to each other, and each one is the fusion of the other two. [`ends_are_lines`] So the same three are three ends, and also the three lines between them.

**Every new pair gives two ends.** Suppose there is an even set of ends, all other to each other. Take a new pair a, b that is other, and is silent to all of them. Let s be the fusion of the ends so far. Then `s + a` and `s + b` are other to each other and to every end before. [`ends_grow`] So ends come two at a time, one pair for each new otherness. That is why they can be paired in step 29.

- Every charge is a set of ends. (`origin_checks.py`, all charges of 1 to 4 pairs. The set is fixed, up to changing it for all the ends it leaves out.)
- **Two even sets of ends are other exactly when the number of ends they share is odd.** [`other_counts_shared_ends`] That was the rule of step 29. It is now a result.
- A line between two ends is a question exactly when the ends are of unlike kind. [`kind_rule`] Take X and "both" from every new pair, and there are always as many ends of one kind as of the other. (Checked for 1 to 8 pairs.)

Which ends you get depends on which pairs you take, and in what order. So a list of ends is one way to write the otherness down. The otherness itself is the thing.

**The ports on the boundary.** A port in step 30 is a direction that a question keeps. Every question with whole-number ports has both of them in itself: when `T² = k²`, the columns of `T + k` are its yes, and the columns of `T - k` are its no. [`ports_are_in_the_question`] So these are not put in either. To have a question is to have two ports.

**The ports between two sides.** Say what a side can ask is a set of charges, closed under fusion. Compare all of one with all of the other.

- If everything is silent, they share no port.
- If some a of the first is other to some b of the second, that is a port. Take it off: every other charge of the first can be made silent to b, and every other charge of the second silent to a. [`port_comes_off`]
- Look at what is left, and do the same again. When nothing is other any more, stop.

**The number of ports they share is the number of times you could do this.** It does not depend on the order, or on how the two are written down. What is left at the end is silent to the whole other side: **that is what is private.** (Since Dec 28 proved for any sides: the procedure always ends [`run_exists`]; it takes off as many as the most charges of the two that are other one to one [`ports_max`], so every run gives the same number [`ports_count`]; and what is left is exactly what of one side is silent to all of the other [`private_is`]. `obl/52-Ports` does two runs in words. Before that: checked on 3,000 random pairs of sides. With sides that hold ends, it gives exactly the number of ends in common, when each side also has an end of its own.)

So nobody has to say which ports are shared, and which part is private. The two sides already say it, by what in them is other.

**What it is to hold a port.** Take a full state and a question c.

- If c is forced, nothing in the state is other to it.
- **If c is free, something in the state is other to it, always.** [`port_iff_free`]

So a port is where a free question meets the state. Step 8 now has a plain meaning: Is and Isn't have no port to the state, and Both is a port. **To hold a port is to have something left open.** A side with nothing open has nowhere to be met.

**How a side comes to hold a new one.** Let a and c be silent, and let b be other to both. Let b act on a, and not on c. Now a is other to c. [`port_passes`] So a port passes along, through the one between. (If b acts on both, nothing between a and c changes. Step 33 has the rule.)

**And it comes from nowhere else.** If one set of things is silent to another, then no number of turns, by any of them, makes any port between. [`no_port_from_silence`] If nothing at all is other, nothing ever moves. [`all_silent_all_still`]

So ports are not made out of nothing, and nobody hands them out. **They come from otherness, and they spread only along otherness.** The first one is step 1: two things are other. This step shows why it cannot be left out: without it there are no ports, no questions and no steps.

## 33. Can a new pair arise from inside

"Inside" can mean two things: inside everything there is, or inside one side. The answers are not the same.

**In the whole: no.** Start with m things. Fuse them, and let any of them act on any other, for as long as you like.

- What is made is always a fusion of the m things. [`turn_stays_inside`]
- **Pairs that are silent to each other use up at least two of the m things each.** So there are never more than m/2. [`pairs_are_fixed`]
- Every turn can be undone. So the number cannot fall either.

**The number of pairs in the whole is fixed.** Nothing inside can add one or lose one. (`pair_checks.py`, 3,000 random starts, 12 steps each. Never a change.)

And no one inside can find out if there is more. Something silent to everything here can never get a port to it (step 32). So the number cannot be derived from inside. It is how much there is to be other.

**In one side, by its own steps: no.** A side holds some charges. Sort them:

- **inner pairs:** charges of its own that are other to each other;
- **bare ports:** charges that are silent to all it has. It can do nothing with these alone. Only something outside can be other to them.

Its own steps never move a bare port, and never make anything it has other to it. [`own_steps_make_no_pair`]

**In one side, by a meeting: yes.** Let a and c be two bare ports of one side. Let b, outside, be other to both. When b acts on a and not on c, a and c become other. [`port_passes`, `on_all_or_on_one`] **Two bare ports have become one inner pair.** The side has something new that it can ask itself, and that can be open.

- The count is exact. A meeting changes (inner pairs, bare ports) by (+1, -2), by (-1, +2), or not at all, when the side holds as many independent charges after as before. (`pair_checks.py`; since Dec 28 proved for any side [`meeting_count`]: the number of inner pairs does not depend on how it is found [`pairs_unique`], one more charge gives at most one more pair [`pairs_one_more`], and what a side holds is its pairs and what is left [`size_split`].)
- So nothing is made. What was open to the outside is now open inside, or the reverse. In the whole, the number stands still.
- If one acts on everything at once, no comparison changes at all. Only a meeting that touches one thing and not the other can do this.

**So a side cannot grow by itself.** It grows inward by meeting, and it pays with two places where it could be met.

**What a state can hold.** Ask something free. It is now forced. Of the answers that were forced, the ones other to it go, but any two of those, fused, stay. [`one_in_one_out`] **So each new answer costs exactly one old one.** The number of independent answers a full state holds is the number of pairs, and it never changes. (Since Dec 28 proved for every full state on n wires, however it was reached: exactly n independent answers, and 2ⁿ charges [`full_count`, `full_size`].) To hold one more, there must be one more pair.

A count is different. The amounts of step 30 can grow without end in one pair. So a port can count its meetings for ever, in a fixed number of pairs. What is bounded is how many answers can be forced at one time.

**New sides can arise from inside.** Let a and b be any inner pair. Everything else can be written as some of a and b, fused with a rest that is silent to both. [`cut_off_a_pair`] So whoever has two pairs or more can be cut into two that are silent to each other. Each is then private to the other. Step 28 went the other way: joined sides act as one.

**The number of pairs is fixed. The number of sides is not.** How the pairs are cut into sides is a matter of who is joined to whom.

## 34. It closes

Start: two things are other. Step 5: that means their order matters. Step 7: that means they are at right angles. Step 12: for a given set of steps, order is the only choice, and it exists exactly where two steps are other. Step 16: entropy is how far a state is other to its own copy. Step 20: the four charges it makes are the four ways two sides can be joined. Step 23: `other` is also how two links make a third. Step 25: the sign of a square is a thing's `change` with itself, and what a side has open is its lean along the axis that only a meeting has. Step 26: one frame serves all states up to four wires, and `change` is what ends it. Step 27: an own question and the meeting question are other, and each opens the other. Step 28: joined sides act as one side. Step 29: two things are other when they share one port, so the pair of step 1 is already two sides at one port. Step 30: the two fields are the two signs of a square, the boundary is equal amounts of both, and what crosses it is `other`. Step 31: asking is meeting, carried all the way. Step 32: a port is otherness itself, so ports are no longer put in. Step 33: the number of pairs is fixed, and sides are how they are cut. It is one relation all the way.

| | Forced | Balanced |
|---|---|---|
| Force | Is, Isn't | Both, evenly |
| Return through the record | clean | fails fully |
| Counts | mn = 0 | m = n |
| Cone of states | on the surface | on the axis |
| Record | on the cone | on the upper rim |
| Entropy | 0 | one bit |
| Order | commutes with the record | `-1` after two |
| A question at right angles to it | balanced | |

In short:

1. `other` is the only comparison.
2. `change` is what order costs.
3. Force is whether a question comes back.
4. A step is a question that the present state leaves free.
5. The cone is where the record leaves nothing free.
6. A meeting can force what neither side holds. A forced answer crosses as a message, and a free one becomes a link.
7. Links compose by `other`.
8. The whole is always on the surface. What a side has open is its lean along the third axis.
9. One frame can serve all states up to four wires, and no more.
10. A state is the question it forces. Asking itself cuts the link and opens the meeting. The meeting makes the link and opens the self.
11. Joined sides act as one side. Meeting multiplies, leaving divides, and nothing is lost.
12. Two can meet directly exactly when they share a port. Ask a line, and partners change.
13. The only order is each side's own, and who took the shared port first.
14. A turn is interior, a question is exterior, and a forced answer is on the boundary, where the two fields are equal.
15. At a shared port, only the difference crosses.
16. One law: ask c, keep what is silent to c, add c. Meeting at a port without end is the same as asking.
17. To hold a port is to have something left open. Ports come from otherness, and from nothing else.
18. The number of pairs never changes. A side gets a new inner pair only by meeting, and each new answer costs one old one.
19. Two contacts with independent grades: their lifts can differ in order by −1 only when the contacts share exactly one port. Silent sides never get one by their own turns; a meeting (supplied) makes the port, and a supplied root reads the sign.
20. On the actual square the held pair R, an actual hit, gives the sign after one own turn; Report 20's silent pair does too, with i.
21. Real turns need odd actors; then R's route works wherever R's own turn is live, and the silent pair's route needs i.
22. A root that meets one contact reads the sign on the actual square.
23. On the shared i-wire of the shared-i work, all signed claims of the 11 signed programs hold in real words, and none of them reads the global orientation of i (58, written with i → +J, pins that choice).

## 35. Two contacts: when the order of their lifts shows

A **contact** is two parents that are other: x, y on one side, and z, w on the other. Each parent is a question. The contact's **line** is the fusion of its two parents. A line squares to −1, so it is a turn. The peer proofs of Dec 31 lift a contact to (x + y)/√2. That is a sum of two words, and not a word. But it is the parent times the quarter turn by the line, so what it does to any word is a turn and a conjugation [`lift_factor`]. So what the lift does needs no new word.

Write the four cross comparisons as a table M: x to z, x to w, y to z, y to w. There are 16 tables.

**If the two lines have different grades, the two orders of the lifts are equal up to a sign exactly when both lines are private:** each side's line is silent to the other side's parents. That is when the four comparisons are equal [`private_iff_constant`]. Then the sign is the sign between one parent of each side: + for 0000, − for 1111 [`orders_by_parents`, in any ring]. (The other direction needs lines of different grade, as in Report 20 of the Codex .obl lane. With lines of one grade, equal or opposite in sign, the table is a checkerboard and the orders are always equal up to a sign, equal or opposite: `contact_checks.py`, lines 10 and 12.)

**Where the difference lives, for given parents.** (Classes counted by [`level_counts`]; what each means is checked on fixtures in `contact_checks.py` and proved in Report 20.)

| Tables | How many | The difference lives in | What sees it |
|---|---:|---|---|
| odd parity: the lines are other | 8 | the grades | `turn` alone [`turns_differ`] |
| stripes | 4 | a parent's sign | signed words of the two sides |
| checkerboards 0110, 1001 | 2 | the fusion of the two lines (only a sign, if the lines have one grade) | only a word from outside |
| 1111 | 1 | the scalar −1 | no action of the orders on a word; a root |
| 0000 | 1 | nowhere | nothing |

On the checkerboards the fusion of the two lines is silent to all four parents [`delta_silent`]. So it is a bare port of the joint side (step 33), and only something outside can be other to it.

**For contacts with independent grades, a −1 depends on the number of ports alone.** Each contact may use any two of its three charges as parents; turning one parent by the other reaches every choice (a turn on its own parents only, supplied). That never changes the number of ports between the two contacts [`own_rank`]. With no port the table is always 0000. With one port some choice gives 1111 [`sign_needs_one_port`]. With two ports the table is never constant [`two_ports_not_constant`]. If the four parent grades are independent, the lines always have different grades, so: **some choice of parents makes the two orders differ by −1 exactly when the two contacts share exactly one port.** Without the grade condition: exactly with one port or a shared charge, which forces two ports (`contact_checks.py` line 13, all pairs on three wires). A larger side can share two ports and still carry a 1111 contact.

**Disjoint supports are not silent sides.** Sides that hold disjoint ends of one chart share one port: take one off, and nothing left is other [`ends_one_port`, for any two ends, so any sizes; the count is step 32's]. Their lines share no end, so the lines are silent and private (step 29) [`ends_lines_silent`]. That is table 1111 when all four parents are odd (on ends, the table is parity times parity). Sides that hold only their lines share no port, and their lifts commute. And silent sides stay silent under their own turns [`no_sign_from_silence`]. **So silent sides never get a sign by themselves.** Only a meeting with something outside both can make the port.

**A meeting makes the port, if one happens.** A go-between (supplied, with its one-sided action) that acts on some parents of one side adds its comparisons to theirs [`meeting`]. One meeting from 0000 reaches exactly the tables with at most one port [`one_meeting`]. In one meeting with no later own turns, 1111 needs a go-between other to all four parents, acting on both [`from_silence`]; after any meeting that makes one port, own turns on the side's own parents reach 1111. A go-between other to both parents of a pair breaks it exactly when it acts on one [`pair_breaks`]. A meeting adds at most one port [`meeting_rank`].

**A supplied root reads the sign, on the constant tables.** For 0000 and 1111 only the parents need a branch; the line turns need none [`rooted_factor`]. On a mixed table the root still reads x against z, but there is no sign of the orders to read. A branch-conditioned word is exactly three signed quarter turns [`three_turns`]. Reading the root's X is the recombination: the root's own lift, then a reading of its Z. The root's X, pushed through them, ends as +X on 0000 and −X on 1111 (`obl/55-Contact.obl`, every branch a claim). The root reads the comparison of the parents x and z, and `rooted_factor` ties it to the lifts. It must meet one contact; on 1111 the port then passes on to the other (step 32). No action of the orders alone shows the sign: conjugation by −U is conjugation by U [`global_sign_hidden`]. A branch-conditioned quarter turn is not a turn, and it is not needed.

(`checks/Contact.lean`, 26 theorems; `checks/contact_checks.py`, 13 lines; `obl/55-Contact.obl`, 1,561 claims, each also turned round, and `checks/contact_mutation_checks.py`, which changes the program in the ways listed there and sees each change refused, apart from the one change listed as meant to pass; `contact/CONTACT.md` has the status of each claim, the controls, the ledger entry, the plates and the review; `contact/contact.html` is an interactive view. Report 20 of the Codex .obl lane proves the general relative return and builds a native comparator on installed data.)

## 36. The actual fixtures

The shared ledger ran the native battery on the actual receipts as given. Step 35 adds one tool: a side's own choice of parents changes the table, but never the number of ports.

**The held pair R, an actual hit, at rank eight.** R = (3, 35) of Report 58 has port counts 2, 1, 2, 1 with the four receipts of the square (the ones [`R_one_port`]; the twos, through a shared charge, in `square_checks.py`). One own turn of R reaches 1111 with each one-port receipt, but not the same turn: 3 by 35 gives (35, 32) and line 3, for (39, 103); 35 by 3 gives (3, 32) and line 35, for (71, 7) [`R_turns`]. (Report 20 lists R with its derived pair (4, 68) at 1111, with no turn.)

**Report 20's silent pair.** Report 20 builds a silent second pair (r, h): h = x + z, and r is the witness projected off (x, y). That gives (36, 96) at rank eight and (10, 48) at rank six. It is silent to the start (7, 39) and shares one port with each later receipt, both by construction [`start_silent`, `one_port`]. The middle receipt, a step-35 meeting image of the start, reaches 1111 after one own turn of (r, h) [`middle_1111`]. The same construction gives Report 20's all-one choice (4, 64), at 1111 with the start with no turn.

**In every 1111 case the turns by the lines commute and the lifts anticommute,** for every choice of signs and phases: the order sign needs only the comparisons [`orders_constant`]. The signed structure decides the kind of lift. Under Blueprint 16's declared charge, R's three charges and the receipts' parents are odd, so R's lifts square to −1, as a single contact already does; Report 20's 36 and 96 are even. When resident 64 is even, the lift of (103, 39) is nilpotent (the ledger's K5 case). The phase i of `word` makes every lift an involution.

**PairFold has two ports.** Its receipts (1, 2) and (4, 8) have table 1001: no choice of parents gives a sign, and the difference lives on the bare port 15 [`pairfold`]. (The cube chart is J8 [`cube_is_J8`].)

The own turns, and a root to read the sign, are supplied. (`checks/Square.lean`, 11 theorems; `checks/square_checks.py`; `obl/56-Square.obl`, 418 claims; `contact/SQUARE.md`; plate 5.)

## 37. Real turns decide the signs, and rule out the silent pair's route

In a real charge algebra there is no i. A real turn is a map that keeps products, fixes 1 and −1, and moves a word x other to the actor g to a real multiple of g x; this is supplied. .obl's signed turn keeps products too, but its multiple is ±i, so it is not a real turn. **Any real turn needs an odd actor**: if g squares to +1, keeping squares forces the multiple c to have c² = −1 [`any_turn_needs_odd`], and on the actual charts only real scalars are central (the form is nondegenerate; the ledger's K2). A map that does not keep products can copy the turn with an even actor [`left_copy`], so the premise is needed. In the form conjugation by 1 + g, the turn is dead when g² = +1 and live when g² = −1 [`turn_dead`, `turn_alive`, `turn_acts`, `square_kept`].

For a pair (a, b) with B(a, b) = 1, a live real own turn that leaves an invertible real lift needs all three charges a, b, a + b odd [`own_turn_real`]. On J8, 64 of the 256 signed structures make the square's actors 32 and 64 odd; R's own turn is live in 32 of them [`square_real_count`, `turning_count`]. There R's third charge 3 is odd too, and the receipts' lifts have equal parities [`forced_parities`]: **R's route works wherever its own turn is live**. But 96 = 32 + 64 is even in all 64, so Report 20's silent pair (36, 96) never has all three charges odd, at rank eight or, with (10, 48), at rank six [`silent_pair_needs_i`, `silent_pair_needs_i6`]: **the silent pair's route to the receipts needs the phase i**. This is a fact about the silent pair's plane: Report 20's all-one choice (4, 64) has equal parities in 32 of the 64 [`all_one_choice`]. R's parity [`square_real_count`] and the receipts' parity [`receipts_free`] stay free. Residents even, one of the ledger's K5 cases, makes the square's turns dead [`even_dead`]. (`checks/RealTurns.lean`, 17 theorems; `checks/realturn_checks.py`, which builds the real algebra of each structure; `contact/REALTURNS.md`.)

## 38. A root reads the sign on the actual square

On the actual rank-eight chart, R after its own turn 3 by 35, (35, 32), and the receipt (103, 39) have table 1111. All four parents are made questions, 39 and the turned 32 with the phase i, so both lifts are involutions. A root on a fifth wire meets R only: 35 is branch-conditioned, 103 acts in both branches, then 35 again, then 103. Each branch-conditioned word is three signed quarter turns [`three_turns`]; every branch is claimed, every block's output, every acting quarter turn's square and every conjugation is pinned, and each root parent is pinned to its grade. After the first meeting the root's charge is other to 103: the port passes on. The root's X ends as −X, so 35 and 103 are other. With table 1111, `rooted_factor` makes this the −1 between the two orders of the lifts. The same protocol with 3 in place of 35 reads +1. Which word does the conjugating is fixed by the program text, not by the claims. The axis words here are the residents-even structure, so this reading uses .obl's phase i. The root, its start and its reading are supplied. (`obl/57-Reading.obl`, 469 claims, with the grade words 7, 39, 103, 3, 35, 32 pinned to their grades and the conjugating word checked by its row; `checks/reading_mutation_checks.py`; `contact/READING.md`.)

## 39. Every signed program in real words, on the shared i-wire

The shared-i work (START items 27 to 29; `checks/GroupsAll.lean`; `obl/49-SharedI`; `checks/shared_i_checks.py` and `obl/README.md`, "The shared i", for the McKague citation) already showed that `word`'s i is J = X Z on one shared i-wire, one supplied group, following McKague, Mosca and Gisin, and checked that turning everything over changes no count (START item 30; `checks/record_meeting_checks.py` item 5). Step 39 applies it to every signed program. Each literal's power of i goes to J on one more wire, and Y = i X Z goes to J with one more J. This keeps products, so inverses too [`spare_product`, `spare_square`, `spare_compare`]. **All 11 signed programs, 2,714 claims, hold in real words, checked by the original compiler.** Dropping the spare J makes 55 claims fail, so at least these need i² = −1. Flipping i to −J everywhere also satisfies all 2,714 (it changes words in 4 of the 11 programs): comparisons and squares can never see the flip, and these programs' quotients and products happen to carry even powers of i. 58-RealReading is the root reading of step 38 with no phase i. With the i-wire, J is step 37's excluded central c with c² = −1: for every even g, the odd actor J g has a live real turn [`even_actor_live`, `spare_turn_acts`], and the silent pair's lift becomes real, with the i-wire's J playing i, where 36 is even, in 32 of step 37's 64 structures: its turned parent is a real word, and the lift, a sum of two real words, squares to 2 [`silent_lift_real`]. Applied to gates, the same substitution gives complex unitaries only in encoded form (the algorithm lane's §1.23 and §1.24), not SU on the physical carrier. Step 39 itself is about words and their claims, and it does not construct the two-sector control. (`checks/SparePair.lean`, 7 theorems; `checks/realify_checks.py`; `contact/realify.py`; `obl/58-RealReading.obl`, 592 claims, with i1 pinned and its spare wire reserved by claims; `contact/SPAREPAIR.md`.)

## What is put in, and not derived

- That comparison respects `other` (step 4).
- That amounts can be added and can cancel (step 7), and that a weight is never negative (step 13).
- That a copy, a second state or a piece of evidence is independent of the first (steps 15 and 16).
- That an expression has a state, and that the state gives what it puts and how it takes (step 10). This is what an expression is.
- That the state of several sides is one table of amounts, and that asking keeps the part that fits the reply (steps 19 to 23).
- That a reply is a fact about the case that holds, and does not alter that case (step 12). Turns do alter it, and they are treated separately.
- Which charges a side can ask. Step 32 finds its ports from it.
- How many pairs there are. Step 33 shows that this cannot be derived from inside.
- In steps 19 to 28, that the questions of one side are silent to the questions of the other. Step 29 says when: off the shared port.
- For steps 36 to 38: that the own turns happen, act on a side's own parents only, keep products and fix ±1; the charts and pairs as their sources state them (R an actual hit, Report 20's pair a constructed profile pair); for the kind of lift, a signed structure or the phase i; for step 37, that the turns are real and R's own turn is live; for step 38, the root, its start, its meetings, its reading, and which word it is conjugated by.
- For step 39: the one shared i-wire, untouched by X or Z, as in the shared-i work; which of J and −J plays i is a free choice.
- For step 35: that parents are questions; the go-between and that it acts on one side only; own turns on a side's own parents only; the root pair, its forced start, its meetings and the final reading.

## Not done here

- For steps 37 to 39: which signed structure the actual receipts carry (step 37 leaves R's and the receipts' parities free); the silent pair's real lift where 36 is odd; SU on the physical carrier; the coherent two-sector control.
- For step 35: whether an actual encounter is forced to happen, keeps its source or gives a measure; whether actual positive receipts are questions (the algorithm lane's ledger: not on the rank-eight square under a resident-uniform signed structure, K5; PairFold's with residents even, K8); the native acceptance battery (7→39→103→71→7, PairFold, the 512-phase record), which is not run here (the ledger's section K runs it); and the checkerboard difference on the actual fixtures (K8 finds the PairFold table 1001).

- The fusion 2-category that the record aims at.
- What decides how the pairs are cut into sides (step 33), and what a side has to do with an expression.
- The parts that have no .obl words yet (see `obl/README.md`).
- When a step touches one thing and when it touches all. The `turn` of .obl acts on one target. `obl/7-Pass.obl` has both cases.
- A full sharing law for four or more sides. Step 21 gives the total for any number, and the exact split for three.
- More than one pair of charges on one side, except where a theorem says any size (as in steps 6, 12, 13 to 18, 22, 28 and 30).
- Step 16's count of arrangements for many questions at once, and when a single table lies on the surface (step 13's single direction; false for some sets) (`checks/ManyQuestions.lean` proves the cone and that the ball is full, with conditions, right angles, that pushes and turns keep the form, the distance with its triangle inequality, the gap's two ends, the copy and one step of wear, forgetting, and step 18's record). Also wear over many steps for many questions.
- The two fields for more than one pair at once, beyond combinations of charges every two other (`checks/Fields.lean` covers those), and the count of kept directions for more than one pair.
