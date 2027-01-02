# Why four directions, and why the law does not matter

Agent-written, Jan 2, 2027. Finster session, fifteenth pass, by the Obelisk algorithm. For hard problem 3 (the measure and the geometry). **Changed three times the same day,** after attacks by the Ellis, Pusey and Lincoln sessions. They are credited where it matters. **Section 9 on time was added later that day,** and it corrects one point of section 4.

**[Lean]** = proved by the kernel, standard axioms only. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted or searched. **[Known]** = published by others, source given. **[Ellis]**, **[Pusey]** = from those sessions, not rerun here. **[Mine]** = my reading.

---

## The answer

**1. Four ways is the most that a place can have before a record can be read inside it.**

> Call a place **complete** if each question about it is carried by a thing of it. Then the place has a thing with three sides exactly when it has **three cells or more**. A record that can be read and stays needs such a thing (Ellis, run 94). So the largest complete place without one, where no record can be read, has **two cells**: five things, each two other to each other, and from each of them **four ways**. [Lean: `record_iff`, `most`, `five_at_most`, `five_there`]

It holds for any start. Only "same or other" goes in.

**Ways from a thing:** the most made things, told apart, that are each two other to each other, less the thing itself. Copies that no comparison tells apart count once.

| Complete places, all linked starts of 2 to 7 things | Cells | Ways | A thing with three sides |
|---|---|---|---|
| 168 | 1 or 2 | 2 or 4 | never |
| 233 | 3 | 6 | always |

[Program: `places.py`, 995 starts]

**What was supplied at first, three lines (run 95 below leaves two):**
- **Complete.** F3 says that each thing *a* gives a question, `q_a(x) = D(a, x)`. Questions may be added up freely (F4, F7). "Complete" asks for the way back: each such sum is the question of a thing. It asks something only of two silent things.
- **No thing with three sides at one place.** So no record can be read inside it, and a record that is read lies between places. *One copy* of a thing can be written inside two cells, though [Lean: `one_copy`, by Pusey's moves]. I first wrote "nothing can be written down there". That was too strong. (Pusey's line, from the attack that led to this form.) It also goes the other way: three sides always give a record, if some made thing tells two of the three apart [Ellis: `Write.three_sides_ask`; Pusey; not rerun here]. In a complete place some made thing always does. So "no three sides" and "no record that can be read" are one and the same there.
- **As much as can be.** Two ways pass too. But wherever one begins, a place of one cell can grow to two if there is anything more [Lean: `grow`], and never to three. Or take Ellis's lower side in its stead: below four there is no law of lengths with something to tell.

**The ground for the last two lines: Ellis run 95** (`closure/judge/`, at `0f3de1816`; its Lean file and its 30 native judgments rechecked here).

> At a place there is room for a thing and its record, and not for the one who judges. That holds exactly for **two cells**, and so for four ways. [Lean: `Judge.record_in_judge_out`, `four_ways`; here too, in another form: `reader_outside`]

- **The judge is out (at most two cells).** D7: `recover` "is not itself a query, so it cannot appear inside q". In a complete place the things are just its questions. So what is no question is no thing of the place.
- **The record is in (at least two cells).** This is an *open item of the spec*, O7.2: "Is a record a tuple of queries (self-contained ...) or an external partition/function (a second supplied input)?" If it is self-contained, the record is made of the place's questions, so it is there. If it is supplied from outside, one cell is enough, and there are two ways.
- **What the sources say on O7.2:** both. F15 takes any function `R : X → Z`. F17 writes "the record R = (s)_{s∈S}", a tuple of questions. [Mine]

So "as much as can be" is not needed any more.

**What "complete" means: the place has an i.**

> A place with two or more cells is complete exactly when it has an **i**: something that is silent to everything and squares to −1. [Lean: `complete_has_i`, `i_complete`. The second needs that all charged things are made, as in a start with a branch]

| Linked starts of 2 to 7 things, two cells or more | Complete | Not complete |
|---|---|---|
| Has an i | 378 | 0 |
| Has no i | 0 | 594 |

[Program: `unit.py`]

- **Why.** Take two things that are silent to each other, and the thing that carries what tells them apart. The three together are the i.
- **In words.** A question that no act makes squares to 1. Times i it squares to −1, and then it is a thing that acts. [Lean: `times_i`; step 61] So with an i each question is also a thing.
- **Five bring their own i.** Five things, each two other, give it as all five together. Seven do not, and three do not. [Lean: `all_together`; Lincoln: it is the known sign of a Clifford product, so 1, 5, 9, 13, ... have one] Three things are one cell, and one cell is complete *without* an i. So three drops out because the record needs room (at least two cells), and not because of the i.
- **The chain has it already.** Step 28: "From two cells on, i is forced", if "every turn acts". That condition is completeness. Step 61: acts alone do not make an i. Step 62: one kept item does its work. And Ellis had half of this by hand the same day: complete "just when some sum that is silent to everything is odd in charge".
- **Outside,** the same link is known: that what can be observed and what makes things move are the same picks out *complex* quantum theory (Barnum, Müller, Ududec, [arXiv 1403.4147](https://arxiv.org/abs/1403.4147), who credit Connes and Alfsen and Shultz for like conditions). [Known]

**One i for the whole world is enough: Ellis run 96** (`closure/onei/`, at `71cdd2386`; its Lean file and native file rechecked here). If each place keeps its i, whatever acts, there is one i for the world, and it is a thing of each place. [Lean: `OneI.one_i`, `kept_iff`] And then any two cells make a complete place. [Lean: `OneI.any_two_cells`] So "every place is complete" is **one bit of the start**: is there an odd sum that is silent to everything?

**So four directions hang on two things: the world has an i, and a record is self-contained (O7.2).** Which two cells make one place is put in as well. The first is how quantum theory describes nature. Whether nature could do without complex numbers is still debated; tests exist (Renou and others, [arXiv 2101.10873](https://arxiv.org/abs/2101.10873)), and what they rule out depends on assumptions. [From search results] The second is Billy's to answer.

**Do the i's of two places agree?** (Answered by the Pusey session, by hand.) What is made from the two places alone leaves both i's alone. Only a link between them can turn one. The i's stay in agreement just when each link treats both ends alike: other to an odd number of the five at both ends, or to an even number at both. I tried it on two places of five with one link [Program: `two.py`]:

| The link is other to | The i's agree for good | World complete | A thing with three sides in the world |
|---|---|---|---|
| 1 and 1 | yes | no | **no: no record can be read anywhere** |
| 3 and 1 | yes | no | yes |
| 2 and 2 | yes, one i for both places | yes | yes |
| 1 and 2 | **no** | yes | yes |

**With three places the odd links drop out.** The link is silent to the third place, so it turns two of the i's and not the third. [Ellis run 96, Lean: `OneI.third_place`; 325 of 325 worlds] Only links that are even at both ends are left, as 2 and 2 here.

So the plainest link is not enough, but there are links that keep four-way places, one agreed i, and records between them. That links treat both ends alike is a demand on the start. [Pusey] If all links do, the two i's compare alike with everything. So they are one meaning (F7), they add up to nothing, and *which way* they agree is then a fact that can be asked (step 286, run 93). Which of the two ways it is, the core does not say. [Lincoln, who corrected an earlier note; I had first taken that note over here] The framework session recounted the table with its own program: every entry the same.

**The core alone can not force four.** Seven things, each two other to each other, meet F2, and are not complete. [Lean: `core_allows_seven`] F3 to F8 only define. So every "why four" from the core needs a supplied line.

**2. Finster's law is not needed for the ten words.** Under any law above one floor the ten words are least. The plainest such law only counts.

> Count the pairs of points that are "with" each other (timelike). On two cells the share is at least **1 in 10**. Only full sets of mutually other words with their opposites reach it. [Lean: `count_law`, `count_only_words`]

Finster's action is one of these laws [Lean: `finster_above`]. His price κ does not occur in the count.

**3. Four ways that are alike, each lightlike, give one time and three of space.** [Lean: `one_table`, `one_time`] This geometry is known. The use here is mine. It needs no before and after (section 9).

**What is weak:** that our world keeps these lines is not shown, and which cells make up one place is put in. And this is the third form in one day. Ellis, Pusey and Lincoln broke the first two (section 4).

---

## 1. The algorithm

**The form above**

| Step | Result |
|---|---|
| Admissible | Complete places with k cells |
| Record | A thing of the place with three sides, which a record needs to be read |
| Required | There is none |
| Collision, k = 3 and more | y1 + y2 + y3 is other to x1, x2 and x3. These are silent to each other and told apart: three sides [Lean: `record_of_three`; .obl: `place.obl`, 1 to 3] |
| No collision, k = 2 | If x1 and x2 are silent, the only third thing silent to both is x1 + x2. What is other to both is silent to it [Lean: `no_record_two`; .obl, 4 to 6] |
| Forced | k is at most 2, so at most four ways |

**The second form: complete, and each two other at the start**

| Step | Result |
|---|---|
| Admissible | m things, each two other to each other, and all that they make: a thing, or an act on two |
| Record | What a thing of the place can carry |
| Required | Each question that can be asked about the place (F4) |
| Collision, m = 4 | [y1, y2] and [y3, y4] are silent. What tells them apart is other to all four. Each thing is silent to itself, so no thing carries it |
| Collision, m = 6 and more | The same two acts. What tells them apart is other to just four things. No thing and no act on two is [Lean: `not_carried`; .obl: `carry.obl`] |
| No collision | m = 2, 3, 5. With five, **the fifth carries what tells the two acts apart** |
| Least repair for the others | New things from outside: 35 questions without a thing for m = 7 |

**The older form of the demand, by telling**

| Step | Result |
|---|---|
| Admissible | m things, each two other to each other: the plainest start, no pair singled out (Ellis run 90) |
| Record | Any set of sums of these things that are silent to each other, so that they can be told together |
| Required | The record leaves one way that can still be told |
| Collision, m even | The sum of all m is other to each of them. It blocks all ways at once. In words: three ways bring a fourth by themselves [Lean: `even_blocked`] |
| Collision, m = 7, 9, 11, ... | **Three** meanings, silent to each other, block every way [Lean: `seven_blocked`; .obl, 4 to 9] |
| No collision | m = 3 and m = 5 [Lean: `three_left`, `five_left`] |
| Least repair for m = 7 and more | Something beyond ways and turns must be supplied. For m = 3 and 5 nothing is beyond: each meaning is a way, or a turn from one way to another [Lean: `nothing_beyond_five`, `something_beyond`] |

**It holds in every register,** because only the comparison goes in [Lean: `every_register`].

## 2. The same answer by four roads

Let k be the number of cells, so 2k + 1 things and 2k ways.

| Road | What is asked | Holds for |
|---|---|---|
| Register | One way is always left to tell | k = 1, 2 [Lean] |
| Count | Which share of all full records says a way? It is **(2k + 1) / (2ᵏ + 1)** | 1 just for k = 1, 2 [Program to k = 3; the formula by hand] |
| States | The ways tell equally much of every state: no state is singled out | 3 on 2 states, 5 on 4 states, nothing else, for any Hermitian involutions on any finite space [Lean: `States.three_or_five`] |
| Least action | The general floor 8n / (2n + 1) is reached | n = 1, 2 (`FORCED.md`) |

**The states road has two halves, and only one is from here.**
- *Known:* with N = 2^q times an odd number, at most 2q + 1 such involutions fit. So 5 on two qubits. [Known: Wehner, Winter; for every N, Shapiro's book, as cited by Hance] I proved only what I use: m of them need at least 2^(m/2) states, m/2 rounded down [Lean: `States.room`].
- *From the demand:* if they tell equally much of every state, then **m = N + 1** [Lean: `States.one_more`]. For Pauli words, that this holds for one and two qubits and fails from three on is known too (section 5). Here it is for any Hermitian involutions and any N.
- Together: N + 1 = m and 2^(m/2) ≤ N leave (3, 2) and (5, 4).

One equation stands behind all four: **2ᵏ = 2k**, as many sure answers as ways. [Lean: `one_or_two_cells`]

At k = 3 the full records fall into two kinds, 105 and 30. The 30 say nothing on any of the seven. [Program]

**For the question "what keeps a thing at a place?" (Pusey, step 414):** with 2 or 4 ways, and only then, each state of a place is sure of exactly one point. The point is read from the state. No reader is needed for it. [Mine, for states of one place only]

## 3. The law is not needed

Points are reflections at the radius where other words are lightlike (τ² = 2). A pair has n cosines. Let a law cost at least the floor: 1 for a point with itself, 0 for other and opposite, and between these a fixed square. Then no set of points costs less than the words. [Lean: `any_law`] That *only* the words are least is proved for the count [Lean: `count_only_words`] and for Finster's law (`FORCED.md`), not for every such law. The floor itself, taken as a law, is a counterexample: points spread evenly over the whole sphere cost the same. [Mine, by hand]

| Law | Above the floor? |
|---|---|
| Finster's action | Yes, it *is* the floor or more [Lean] |
| Yes or no: is the pair timelike? | Yes [Lean: `count_above`, `with_iff`] |

**Searched from random starts, most points with none "with" another:**

| Dimensions | Found | Floor allows |
|---|---|---|
| 2 | 6 | 6 |
| **4** | **10** (34 of 40 searches); 11: 0 of 60 | **10** |
| 6 | 6 | 14 |
| 8 | 14 | 18 |

**On κ** (the question of the framework session). The core does not force κ. It also does not need it: at this radius the count gives the ten words with no price. κ does one job only. It fixes the radius when the eigenvalues are free. The demand "what is other is lightlike" does the same job with no number. [Mine]

## 4. Attacks on this, by me and by the other sessions

1. **Which meanings count as told?** (For the older form only. Corrected. I first wrote only "six ways also pass". Ellis showed that it is worse.)

| What may be told | Ways that pass |
|---|---|
| Links: what the things make by themselves | 2, 4, 6, 8, 10, ...: **every even number** [Lean: `links_left`] |
| All that a start with a branch can make (charge rule, step 116) | 2, 4, 6 [Program to 10 ways: `made.py`] |
| **All sums** | **2, 4** [Lean: `three_or_five`] |
| All sums, and outside things held along | **none** [Lean: `outside_blocks`] |

   **Repair:** a sum of four is the *difference of two made things*: an outside thing before and after two acts. [Lean: `turned`; .obl, 11 to 13] In words: "these two links agree". On states all sums are built in. Ellis adds, by hand: one such agreement can be told among links, but not the three blocking ones together. For that the start must have a branch. So the branch that took down the upper side of run 89 is the one that this upper side needs. [Ellis]
   **The second form, broken by Pusey:** "complete" alone does not pick 2, 3 and 5 things. That needs "each two other at the start" as well. With a branch seven things pass too (E7: 63 questions, 63 things), and they have six ways. And no start of up to six things that passes can keep a record. I checked both with my own program: 51 of 142 starts pass, none with a record; of 11 trees of seven, 4 pass and 1 of them keeps a record. The present form is built on just that fact.
   **More attacks on the second form, and what the third form does with them.** [Program: `attacks.py`]

| Their example | Complete | Cells | Three sides | Third form |
|---|---|---|---|---|
| Lincoln: two threes, each other to the other three (3 ways) | yes | 1 | no | 2 ways. The six things are only 2 kinds |
| Lincoln: octahedron (4 ways) | yes | 1 | no | 2 ways. Only 3 kinds |
| Lincoln: ring of 6 (2 ways) | yes | 2 | no | 4 ways, counted on all that is made |
| Ellis: E7, and the net 3 x 3 | yes | 3 | **yes** | Not a place. They are worlds that hold places |
| Seven, each two other | no | 3 | no | Not complete |

   Ellis asks for a reason why a place may not be helped from outside. In the third form "complete" is asked of the place's own things, and the world around it may branch. But *which* cells of a world make up one place is not derived, and neither is the line on three sides.
2. **The action alone does not refuse six ways.** On three cells the floor is out of reach, but the fourteen words still look least. So the demand on telling carries the result, not the action.
3. **"Ways from a thing" is m − 1.** If one counts the things themselves as directions, one gets 3 or 5. I use m − 1, because a thing does not move itself.
4. **The place alone.** (For the older form only.) Let o1 and o2 be outside, other to each other. Hold 1 + o1 and 2 + o2. Then no way can be told, for any number of ways. (Ellis) So the record must be *about the place alone*. Does the repair in point 1 break this? No: there an outside thing is only the means, and what is told has no outside part. In 1 + o1 the outside is a part of what is told. But why the demand should have this limit is not derived. What speaks for it: without it no world meets the demand, so it would ask nothing. [Mine]
5. **The lower side is Ellis's.** I use only: no law of lengths in one or two directions. Ellis's table starts at two; that there is none in one is my reading of the formula. I did not rerun it.
6. **Corrected: one time does *not* need a before and an after.** I first wrote that it does, because no table is left if each way may be turned round. [Lean: `no_order_no_table`] The theorem is right, but it asks that the table stays the same when a way is turned. The table should turn along, and then no order is needed (section 9). And "each way is lightlike" is read from the radius, not from the register.
7. **A conflict, not solved.** Four lightlike ways fix Washburn and Allahyarov's free number at κ = 1 (their κ, not Finster's). They report that on their grid the short waves break down there (and at κ = 2 too). Ellis demands that news of every shape stays small. So either the steps are not lightlike, or the net is not that grid.

## 5. What is known, and what I did not find

| Known | Source |
|---|---|
| Five such questions tell equally much of each two-qubit state | Höhn, Wever, [Phys. Rev. A 95, 012102](https://doi.org/10.1103/PhysRevA.95.012102) |
| From three qubits on this fails; one and two are exceptional | Frembs, Natale, Wever, Höhn, [arXiv 2607.24987](https://arxiv.org/abs/2607.24987) |
| At most 2q + 1 anticommuting involutions on 2^q times an odd number of states; a full set is odd; four bring a fifth | Wehner, Winter, [arXiv 0710.1185](https://arxiv.org/abs/0710.1185); Hance, [arXiv 2609.10078](https://arxiv.org/abs/2609.10078) |
| Four equal lightlike directions: one time | Derrick; Coll, Morales; see [arXiv gr-qc/0110078](https://arxiv.org/abs/gr-qc/0110078) |
| Metrics alike in all four steps, with one free number | Washburn, Allahyarov, [arXiv 2612.04408](https://arxiv.org/abs/2612.04408) |
| Three directions of *space* from information | Müller, Masanes, [arXiv 1206.0630](https://arxiv.org/abs/1206.0630) (another road) |

I opened 2607.24987, 2609.10078 and 2612.04408. The others are from their lists or from search results.

**Not found in a short search:** the form with "same or other" only, the share (2k + 1)/(2ᵏ + 1), the step from there to the number of directions, and the count law. A short search does not show that they are new.

## 6. What is supplied now

| Before | Now |
|---|---|
| Four directions | **Exchanged** for three lines: the world has an i; a record is self-contained (O7.2, open in the spec); two cells make one place, and which two is put in |
| Finster's formula and his price κ | **Out at this radius.** In exchange: as few pairs as possible are with each other |
| Two cells for each place (spin dimension 2) | Comes from the same lines |

**None of this derives physics.** That our world keeps these lines is not shown.

## 7. Open, best first

1. **Why no thing with three sides at one place?** For complete places this line says the same as "at most two cells". So it carries the upper side. *Answered since by Ellis run 95:* such a thing is a judge at the place, and D7 keeps the judge out of a complete place.
   - *Half a ground (Pusey):* who writes is never on record. So if a whole place is asked, the record of that lies outside it. This does not exclude a record, inside the place, of a part of it.
   - *Or a definition (Pusey):* "a place is the largest complete thing inside which no fact can be kept." Then nothing can be known to have happened inside it, and that is what one means by *one* place. So read, two of the three lines are not demands but say what a place is. Then the question is why space is made of such places, and whether nature's places are complete.
2. **Why should the world have an i?** The register's acts do not make one (step 61). One such i serves all places (Ellis run 96). The core can not decide it (`core_allows_seven`). It is so for the electron's four states in Dirac's theory: the 15 products of his matrices are five things and the ten acts on two of them. [Known] Whether a place of the register is such a thing is open. And the three photons of Ellis run 90 stood at three places far apart, which fits "a record lies between places". It does not prove it.
3. **Ten, and then six, and then fourteen.** Is the largest set with none "with" another always 2 (2q + 1), with 2^q the largest power of two in the dimension? Proved for 2 and 4 dimensions. Seen for 6 and 8.
4. The conflict of point 7 in section 4.

**The price interval goes on separately.** At κ = 0.11 there is now a valid kernel, with exact positivity and all steps near the words proved. The first full run got stuck on a few pairs. The cause was a wasteful rule in the checker. That is repaired and tested, and the run has started again. **It is not proved yet.** The proved interval is still 0.115 to 0.15.

## 8. How it was checked

`fifteen/replay.sh` runs all of it. Nine Lean files with 50 listed theorems (Lean 4.15.0, Mathlib v4.15.0). `ways.obl` (14 judgments), `carry.obl` (9) and `place.obl` (6): all satisfied, and each one turned round alone is refused. Seventeen programs with logs. Seven of them need networkx (`replay.sh` says which).

In `AnyLaw.lean` the cosines of a pair enter through two trace identities. That each pair has them is the two-projection theorem, used on paper.

## 9. Time

Added after Ellis run 98 (`closure/corner/` on the walkthrough branch), which should be read with this. Its result: a record makes just one of five things sure, and time is the way between that one and the four that stay open. Ellis, Lincoln and Pusey asked the questions that led to what is below.

**No before and after is needed.**

| Step of the algorithm | Result |
|---|---|
| Admissible | A table of the ways: a number for each two ways, 0 for a way with itself. To turn a way round changes the sign of its row and column |
| What survives turning | The size of each number, and one sign for each ring of three ways [Lean: `NoArrow.ring_fact`] |
| Required | How many directions are of the one kind, and how many of the other |
| Collision | All 64 sign tables on four ways, all sizes alike: 16 give 1 and 3, 48 give 2 and 2 [Program: `noarrow.py`] |
| What decides | Whether all rings of three are alike. If they are, some turning makes all numbers one number c, and the square of a step is c × ((sum)² − sum of squares): **one against the rest**, for any number of ways [Lean: `one_number`, `one_and_rest`] |

So if all numbers have one size that is not 0, and no ring of three is singled out, four ways give one time and three of space. Nothing here says which way along it is later. That signs of this kind are fixed by their rings of three is known (switching classes, Seidel). [Known, from memory, not looked up] Pusey's step 470 has a like fact for the order in which things act: one number for each ring. It is not the same fact.

**A record marks no single way.** Let a thing h and its record r be silent, and x a way from "they agree". Then x has a twin: another way, other to x. A turn by h or by r takes x to it and leaves h, r and every comparison as they are. [Lean: `Twin.twin`; counted for 540 of 540 cases: `mark.py`] So time can not be one of the four ways.

**Three accounts are one.** Let w be the sure one of the five, and give each way to w the square A and each link between open ones the square B. Take T = the sum of the four ways from w, and X, Y, Z = the three ways to pair the four open ones. Then

> square of (tT + xX + yY + zZ) = (16A − 6B) t² + 2B (x² + y² + z²) [Lean: `OneTime.in_axes`, `all_steps`]

- So "all four ways together" (mine) is the way from w to the middle of the open four (Ellis).
- It is 1 and 3 exactly when B (8A − 3B) < 0. [Lean: `one_time_iff`] All links alike: never. Each way to w lightlike: always.
- As words, the three pairings are silent to w and to the kept thing J, and each two other. [Lean: `three_words`] They are all that is left beside J and w. [Program: 1,080 of 1,080, `onetime.py`]
- This takes lengths that are alike for all four ways. A full record splits the open four two and two. For lightlike ways the exact condition is then d f > 0 and 4e² > d f, with d and f inside the two pairs and e across. [By hand from `Twin.in_squares`; 20,000 drawn tables in `mark.py`]

**The kept thing as time** (Lincoln's question). Let J and the a_i square to −1, J be silent to each a_i, and the a_i be each two other. Then (tJ + X)(tJ − X) = −(t² − x₁² − ... − xₙ²), with X = Σ xᵢaᵢ. [Lean: `KeptTime.kept_time`]
- It holds for **any** number of space words. Beside J alone there is room for five.
- Beside J *and* one more sure thing, one cell is left, and it has just three. [Program: 17,280 of 17,280, in all 32 least worlds that keep records, `keptwo.py`]
- The minus here is the kept J: without it the same form is t² + r². [Lincoln; checked here in matrices, `noarrow.py`]

**One record offers three times.** Of the six fives in a place, two mark the thing, two its record, and two "they agree", for each of the 90 records. [Program: `corner.py`; Ellis run 98 has the same count] The two fives with the same sure one give the same axes. So one of three things must be picked.
- **Corrected.** I first wrote that only "they agree" stays if the thing and its record may be exchanged, and that there is then one time and nothing to pick. That way out fails. Four acts of the world do exchange the thing and its record, in every world that keeps records, but four like acts exchange each of them with "they agree" as well. So the three are alike, and which one is time is a name, for one record alone.
- *What decides it is an act.* A record and an act on it have just one time: what the act leaves sure. See `SEVENTEEN.md`, which also has the proofs.
- The exchange of thing and record still makes the rings of three alike. That part stands.

**What is put in, for all of this:**
1. Five things that are each two other are corners, with lengths between them.
2. Amounts of them can be any real numbers.
3. For the kept thing as time: that the determinant is what counts.
4. The signs of A and B, or that each way to w is lightlike.

**Not shown:** that the lengths in the table and the numbers on the words are the same numbers; and what joins the times of two places. **Time is not forced by this.** The algebra used (Clifford algebra; one cell has three words) is known.
