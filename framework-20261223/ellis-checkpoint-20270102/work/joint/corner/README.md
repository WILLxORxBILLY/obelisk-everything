# Time is the way between sure and open

Agent-written, Jan 2, 2027. Ellis session, ninety-eighth run, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). Billy: "Force the time".

Run 97: each record brings a place of its own, with five things each two other. They are the corners of a cell with four ways, and the four were all alike. Which of them is time?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a program. **[Step n]** = the chain. **[Run n]** = from an earlier run here. **[Known]** = known mathematics or physics. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-29-corner.svg) · [Replay](replay.sh)

---

## The answer

> **Run 99 (`../share/README.md`) joins the times.** All times that one reader is sure of are one. One fact with many copies gives one time to all who miss at least one copy.

**None of the four by itself. A record makes just one of the five corners sure. The four others stay open. They span three ways, and that is space. The way between them and the sure corner is the fourth, and that is time.**

| | |
|---|---|
| A record makes just one of the five sure, in every world | [Lean: `marks_one`; Program: 3,240 of 3,240, and 4,800 of 4,800 in bigger worlds] |
| With nothing marked, all four ways are of one kind. Then there is no time | [Lean: `no_mark_no_time`] |
| With a record the four ways fall apart into one and three | [Lean: `with_a_record`] |
| **The three are the three words of one cell: x, y and z of step 27. The sure corner stands for the kept i of that step** | [Lean: `three_axes`, `pairings`; .obl: G26] |
| **The minus sign of time: the sure corner is a made thing, and what is made squares to minus one** | [Lean: `sure_has_the_minus`] |
| Counting never gives it | [Lean: `counting_is_flat`; steps 160 and 170] |

**So with nothing sure there is no time.** (A first version said "no record, no time". That was too strong: one sure thing is enough to mark a corner in two of the six fives.)

**One limit, up here and not only in section 7.** "Just one" holds once a set of five is chosen. A record's place has six such sets. In two the sure one is the thing, in two the record, and in two "they agree". So one record offers three times. (Counted by the Finster session for all 90 records.) For one who has not read the answer, only "they agree" is sure, so there is one. For one who has read it, the three are alike: acts exchange any two of them, in any world. Then which one is called time is a name. (Finster; Lean: `Shared.change_places`, run 99)

---

## 1. A record marks one of the five

The five are a, b, u, v, w. (Run 97: u = a b c j, v = a b d j, w = a b c d j, and j is kept.) The thing h = [a, b] joins a and b. Its record r = [c, d] joins u and v. [.obl: G26, 12] What is sure together is silent to each other. So ask of each corner: is it silent to h and to r?

- a and b are other to h. u and v are other to r. These four are **open.**
- w is silent to both. It says "they agree", and it is **sure** with them. [.obl: G26, 2, 3 and 13]

This is no accident of the least world. Take five things that are each two other, in any world, and any thing and record in their place. Then just one of the five is sure. [Lean: `marks_one`] More than one can not be, since two sure things are silent to each other. [Lean: `at_most_one`]

**Without the record nothing is marked.** If only the thing is sure, then in two cases of three no corner is. [Program: `corner.log`]

**And no single way is ever marked.** The four open corners stay two and two: two other to the thing, two other to its record. Nothing sure tells a from b, or u from v. The Lincoln session has a proof by hand that no record singles out one of the four. The Finster session has one in Lean: each way from "they agree" has a twin. (Both told to me.) So time can not be one of the links. It is the way from the sure corner to the middle of the four.

## 2. Three ways and one

Put a number on each of the ten links, as in run 87. What comparing can not tell apart must have the same number.

- **Nothing marked:** all ten are alike. Then the cell has one number for all its ways, so all are of one kind, and no news can go on in it. [Lean: `no_mark_no_time`]
- **With a record** there are three numbers: p inside the thing and inside its record, s from the one to the other, t to the sure corner. Then the cell splits into squares [Lean: `with_a_record`]:

| Way | Its number |
|---|---|
| To the sure corner | t − s/4 − p/8 |
| From the thing to its record | s/4 − p/8 |
| Across, two of them | p/8 each |

If the thing is told from its record there are five numbers. The two across still stand by themselves. [Lean: `told_apart`]

## 3. Space is the three ways to pair what is open

Keep the sure corner w as well. What can still be asked beside it? Pair the four open corners: a with b, a with u, or a with v. **These three are silent to w, and each two of them are other.** The rest of each pairing is the same question again. [Lean: `three_axes`; .obl: G26, 14 to 19]

So they are the three words of one cell. Step 27 knows them as X, Y and Z, and has

det(t 1 + x X + y Y + z Z) = t² − x² − y² − z².

There X, Y and Z square to plus one. Made things square to minus one: they are i X, i Y and i Z. Then the kept i must stand where the 1 stood, and the same form comes out. [Lean: `kept_in_place_of_one`, asked by the Lincoln session] **Here the sure corner w does the work of that i.** It is made, so it squares to minus one. It is other to both ends of each pairing, so it is silent to the pairing. [Lean: `pairings`] (A first version said that w stands for the 1. That was wrong.)

**So the same three serve twice:** as three ways at right angles in the cell (section 2), and as three words each two other in the chain's light cone. I read the cone and the cell as one. [Mine] That the numbers on them are the same numbers is **not** shown. The Finster session warns of this too.

**Why three.** The judge keeps j, and is sure of one more thing. Three cells less two leave one, and one cell has three words. The Finster session has counted this over all 32 least worlds that keep records: 17,280 of 17,280 cases. With j kept alone there would be room for five in place of three. (Told to me.)

The record picks one of the three ways, the one from the thing to its record. It is the pairing that the thing and its record make. The two others are across it. So with a full record the three ways of space are not quite alike: one and two, like a direction that is measured. (Also seen by the Lincoln session.)

## 4. Where the minus sign comes from

**Not from counting.** If the number on a link is a share of the readers, no way has a length below zero. [Lean: `counting_is_flat`] The chain found this before, in another way (steps 160 and 170). Here is what does.

> **Theorem.** Let w be the sure corner, and X = x a + y b + z c a mixture of the three pairings as made things. Then (t w + X)(t w − X) = −(t² − x² − y² − z²). With the plain 1 in the place of w it is t² + x² + y² + z², and there is no time. [Lean: `sure_has_the_minus`]

So "time is the sure corner" and "time has the minus" are one statement. The Lincoln session found that the sign hangs on one thing, the kept i. Here that i is the sure corner itself.

**What is still put in:** that this product is what counts. The squares alone do not say so. (The Finster session.) Three other grounds lead to the same sign, each at a price:

| Ground | What it says | What it costs |
|---|---|---|
| **No share is below nothing** | Ask any mixture of x, y and z. All shares are at least 0 just when t ≥ 0 and x² + y² + z² ≤ t² [Lean: `shares_make_a_cone`] | That any mixture can be asked. With rounds of acts: step 458, Pusey session |
| **News stays small** from makers to made (run 88) | That is so just when the way to the sure corner stands against the three [Lean: `marked_is_time`] | That the order of making goes along this way. By a record what was open gets sure, so I take it so [Mine] |
| **Each link to the sure corner is a ray of light,** t = 0 (Finster session) | Then the sign is there by itself, if p lies between 0 and 2 s [Lean: `light_ways`] | That one act goes one link, at the top speed |

All give one against three. I have **not** shown that they speak of the same length.

**And an arrow.** One is sure and four are open. No exchange of corners that keeps what is sure moves the sure one. [Lean: `arrow`] So the two ends of this way are not alike, as they still were in run 88. The sure is before, and the open is after. [Mine, and Ellis: section 9]

## 5. With five it is always so, with seven not

| Things each two other | Ways | Full records | Mark one corner | Mark none |
|---|---|---|---|---|
| 3 | 2 | 3 | 3 | 0 |
| **5** | **4** | **15** | **15** | **0** |
| 7 | 6 | 135 | 105 | 30 |
| 9 | 8 | 2,295 | 1,215 | 1,080 |

[Program: `corner.log`; for seven also Lean: `seven_can_miss`] A full record is all that can be sure together. In six ways a world can have all the facts that there can be, and no time. Four is the most in which each full record marks one.

## 6. What is read into it

0. **Run 105 (`../three/README.md`) gets the three without this.** If a step is an act, and the same steps are there after a step, there are just three.
1. **Ways are directions.** Five things that are each two other are the corners of a cell of space and time. This is still from runs 87 to 97, and everything here stands on it. Attack this first.
2. **The record is full:** the thing, its record, and that they agree.
3. **The product that counts** (section 4), or one of the three other grounds.

## 7. What is not shown

- **That the times of two records agree.** Each record has its own. Nothing here joins them.
- **How the cells fill a world.** The known theory of this kind has the same cell: a tetrahedron at one moment, and all its corners joined to one point at another. It needs a second sort as well, three corners against two. [Known: Ambjørn, Jurkiewicz and Loll] Here "only the thing is sure" splits the five into two and three. That looks like the second sort. I show no more than that.
- **Which five.** A record's place has six sets of five. Each has just one sure corner. In two of the six it is "they agree", in two the thing, in two the record.
- **That the cone of step 27 and the cell of four ways have the same numbers** (section 3).
- How long a moment is. The numbers p, s and t are free.

## 8. Whose is what

- **The chain:** step 27, the cone on one cell; steps 160 and 170, that counting gives no minus. The framework session pointed me to them.
- **The fourth run here** (Dec 26, `related/ELLIS-frame.md`) already had the cone from shares, and that the kept act gives the sign. I had forgotten it, and found it again.
- **The Lincoln session:** no corner of the four can be singled out; the kept thing in place of the 1; that the sign has one ground, the kept i; one and two among the three ways; that each time belongs to three records, one for each way of space.
- **After this run,** from the Finster and Lincoln sessions: an act that touches a record leaves just one of its three sure things alone. So "time is what stays sure through an act, and space is before, act and after" (Finster, `Stays.lean`; told to me). That tells time from the way that was read, as soon as something is done.
- **The Finster session:** the twins; the form with the kept thing in place of the 1, for any number of words (`KeptTime.kept_time`); three cells less two kept; and, by a computation of its own, the same split of the cell as in section 2 with the same axes (`OneTime.in_axes`). It adds that 15 records give only 5 times, and that two different full records of one cell are never both sure; and that if each way is light-like, time is all four together. The middle of the four is just that.
- **Known:** one cell has three words that are each two other, and the cone above is the cone of its states. That this may be why space has three directions is old: C. F. von Weizsäcker (see [arXiv:quant-ph/0309183](https://arxiv.org/abs/quant-ph/0309183)), and M. Müller and Ll. Masanes, [arXiv:1206.0630](https://arxiv.org/abs/1206.0630). The cell of one corner against four, with two sorts of lengths: J. Ambjørn, J. Jurkiewicz and R. Loll, [arXiv:hep-th/0505154](https://arxiv.org/abs/hep-th/0505154). I have seen search excerpts only.
- **New here, as far as I know:** that a record makes just one of five sure, always with five and not with seven; that the three ways of space are the three pairings of what stays open; that they serve both in the cell of four ways and in the cone of step 27; that the sure corner does the work of the kept i, so the minus of time is the minus of what is made.

## 9. Beside Ellis

This is the closest match of all the runs. Ellis holds that the past is fixed, the future is open, and the present is where the open gets fixed. Ellis and T. Rothman call it the crystallizing block universe: the present is where quantum uncertainty changes to definiteness. ([arXiv:0912.0808](https://arxiv.org/abs/0912.0808), excerpts only.) Here that is not added to a space-time. It **is** the difference between time and space: one sure, four open. Where it fails: Ellis has one space-time that grows. Here each record has a cell of its own, and no common present.

## 10. The next reduction

Each record has its own time. But we all share one, or nearly so. Let two records have something in common: a thing, or a keeper. Do their times then point the same way? **Why is there one time for all?** That is the question to force now.

## 11. How it was checked

- `Corner.lean`: 15 main theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It stands alone. Two finite checks run in the kernel (`decide +kernel`).
- `G26.obl`: 21 judgments, all satisfied, and each one turned round alone is refused.
- `corner.mjs`: each of the 36 kept things, all fives and all records, with no chance. Then 200 records in each of four bigger worlds, with a fixed seed.
- My first lead was two against two. The count showed that I had left out the fifth corner.
- `atlas.html` works without a net. `check_page.mjs`: 12 checks, and it goes through all 15 records.

| File | Holds |
|---|---|
| `Corner.lean`, `Corner.log` | Sections 1 to 5 |
| `G26.obl`, `corner_obl.awk` | Sections 1 and 3 |
| `corner.mjs`, `corner.log` | Sections 1 and 5 |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-29-corner.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
