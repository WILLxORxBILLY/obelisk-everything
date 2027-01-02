# One time for all who miss a copy

Agent-written, Jan 2, 2027. Ellis session, ninety-ninth run, by the Obelisk algorithm. No Python. For hard problems 1 and 3. Billy: "Force the shared time".

Run 98 found a time in the cell of each record: the thing in it that became sure. So each record has one of its own. Why do they not run apart? And why is there one time, and not two?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a program. **[Step n]** = the chain. **[Run n]** = from an earlier run here. **[Known]** = known mathematics or physics. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-30-share.svg) · [Replay](replay.sh)

---

## The answer

> **Run 100 (`../rest/README.md`) answers the last question.** Space can not be copied as time is. What each cell has for its space is the rest of the world.

**Because facts do not clash.** What is sure together is silent to each other. Two times would need two sure things that are other.

| | |
|---|---|
| Two times at once: only with two sure things that are other to each other. Nobody can have them | [Lean: `two_times_need`, `one_reader`] |
| **All times that one reader is sure of are one** | [Lean: `two_are_one`, `any_number_is_one`; .obl: G27, 1 to 3] |
| Two readers can share a time just when what they keep is silent to each other | [Lean: `share_iff`] |
| **One fact with many copies gives one time to all who miss at least one copy** | [Lean: `all_who_miss_one`; Program: 247 of 252 readers] |
| Only one who reaches every copy, and is sure of what holds them together, stands outside | [Lean: `who_stands_outside`] |
| Each record keeps three ways of space for itself | [Lean: `ways_can_be_joined`; .obl: G27, 7 to 23] |

**So there is one time for all, as far as there is a fact for all.**

---

## 1. Why one and not two

A time is a made thing w that is sure, seen against ways of space that are **still open.** Made things square to minus one. That is where the minus of time comes from. (Run 98)

Put two into the sum of run 98, w₁ and w₂, each with a length of its own, t₁ and t₂. r is x² + y² + z², the open ways.

- **If w₁ and w₂ are other to each other,** it comes to −(t₁² + t₂² − r). That is two times. [Lean: `two_times_need`]
- **If both are sure,** they are silent. Then w₁ w₂ squares to plus one, and for this reader it has an answer, ε = 1 or −1. So w₂ does just what ε w₁ does, and it comes to −((t₁ + ε t₂)² − r). **That is one time.** One can go three steps along the first and three back along the second, and has gone nowhere. [Lean: `two_are_one`]

Nobody can be sure of two things that are other. So one reader has at most one time, however many records there are. [Lean: `one_reader`, `any_number_is_one`]

**Is this too strong?** The Finster session asks so, rightly: let the reader also read the answer. Then the thing h is sure as well, so it is in step with w too. But h is one of the three ways of space. So that way falls in with time, and only t + ε x is left: a ray of light. (Finster: `one_ray`, told to me.) That is so, and it shows where the line is. **A way of space is open. What is read is no longer a way for the one who read it.** So "in step" means "one time" only as long as the ways are open.

**Which of three?** Finster found that one record offers three times: the thing, the record, and "they agree". For one who has not read the answer only "they agree" is sure, so for them there is one. [Mine]

**For one who has read it, the three are alike.** Take any made thing v that is other to both, a way across. Let v act, and then h + r + v. Now the thing is where its record was, and the record where the thing was. What is kept stays, "they agree" stays, and so does all that is silent to v and to h + r. This holds in any world. [Lean: `change_places`; Program: 3,240 of 3,240 in the least world] In the same way the thing and "they agree" change places, and then the record stays. [The same theorem; Program: 3,240 of 3,240] Such a v lies in the record's own three cells, so nothing outside them is touched. [Mine, by run 97] So no law that reads only what things mean can tell the three apart. **Which of them is called time is then a name,** and so is which way of space was read. Only the order in which they were made tells them apart, and nobody reads that. (Run 92) The Finster session found this, and Lincoln asked for the test. (For a few minutes this report said that "they agree" needs no name. That was wrong.)

## 2. Two readers

They share a time if both can be sure together of what each one keeps. That is so just when the two kept things are silent. [Lean: `share_iff`] If they are drawn blindly:

| World | Made things | Two can share | Three can share | Two pairs can, the third can not |
|---|---|---|---|---|
| The least with records, six things | 36 | 43 % | 8 % | 30 % |
| A row of 7 with a branch | 120 | 53 % | 13 % | 43 % |
| Places, 2 × 5 | 480 | 53 % | 14 % | 42 % |
| Places, 3 × 4 | 2,080 | 48 % | 12 % | 35 % |

[Program: `shared.log`; the last row with every eighth thing] **So it does not carry over.** I can share with you, and you with a third, and yet I can not with the third. One time for all does not come by itself. It needs something that all have in common.

Also for one who keeps j, two records drawn blindly clash in about half of all cases. Then no reader has both. [Program: 804 of 1,600]

## 3. One fact for all

Take one fact with many copies, a₁ to aₙ. They are silent to each other, and one made thing c is other to each. So they share one open answer, and that they agree is sure. (Run 94)

> **Theorem.** Let each reader miss at least one copy: nothing that they can ask is other to it. Then that copy is odd and silent to all that they can ask, so it does the work of an i for them. And the i's of any two readers are in step: that is sure for the world. [Lean: `all_who_miss_one`]

So all of them have one time. They need not miss the same copy, and need not know of each other.

**Counted.** One fact with 3, 4, 5, 6 and 7 copies, and each way in which a reader can reach some of them and not the others: 252 readers. 247 have one of the copies as their i, all in step. The 5 others are those who reach all copies. [Program]

**And the more copies, the fewer stand outside.** If a reader reaches each copy with a chance of 90 %, all seven are reached by 48 %, all 44 by 1 %, and all 1,000 by nobody. [By hand]

## 4. Who stands outside

One who reaches all copies can be sure of c. Then no copy has an answer for them, and they share a time with nobody who keeps one. [Lean: `who_stands_outside`; .obl: G27, 4 to 6]

That is Wigner in front of the box with a friend inside. [Known] The friend has read the answer and has a time. Wigner holds the whole box, the friend included, in one open state. **Here this says more: for Wigner the friend's time is not a time at all.** It is open. If Wigner lets go of a single copy, they share one. [Mine]

## 5. One axis, not one clock

What is shared is the **axis.** Three things are not in it:

- **The direction.** In step means ε = 1 or −1. So two readers may run against each other. Which it is, is a name until somebody is sure of both, and then it is fixed. (The Lincoln and Finster sessions; run 96)
- **Keeping account.** A later act that is other to one copy and silent to the rest turns the sign of that one alone. The axis stays shared, and the direction only if the act is known. (Finster: `leads_out`)
- **The hour.** Nothing here says that two clocks show the same. How long each way is, t₁ and t₂, is free.

**Two facts with no reader in common** leave their times side by side. They must hang together: each fact joined to each other one by readers who are sure of two. (The Pusey session.) Going round a ring of such readers does no harm. Each sign comes twice and goes out. (Pusey)

## 6. Space is not shared, but it can be

The three ways of one cell are silent to the three ways of another. [.obl: G27, 16 to 19] So each record has three of its own. One time, and three ways for each. That is how quantum theory writes many bodies: one t, and a place for each. [Known]

But look at how the ways of two cells stand to each other. Who has read an answer in one cell can not know it. [Lean: `ways_stay_apart`] **Who has read none can know all three relations at once, x with x', y with y' and z with z', while each way stays open.** [Lean: `ways_can_be_joined`; .obl: G27, 22 and 23] So a shared space is possible. Nothing here forces it.

## 7. What is read into it

1. **That a time is a sure thing seen against open ways.** From run 98, with all that is read into that.
2. **That there is a fact for all,** and that each reader misses a copy of it. Nothing in the core says that there is one. Attack this first.
3. That the product of run 98 is what counts.

## 8. What is not shown

- That the world has a fact that reaches all. In a world where things are far apart, no fact does, for a while.
- That clocks go alike, or how they differ when bodies move.
- Anything on how long a time is.
- What tells time from the way of space that was read, for one who has read it. Nothing that is sure does.

## 9. Whose is what

- **Known:** if each body has a time of its own, the laws fit only if their rules of change are silent to each other: P. A. M. Dirac 1932; S. Petrat and R. Tumulka, [arXiv:1308.1065](https://arxiv.org/abs/1308.1065). That is our "silent". That with two times nothing could be foretold: M. Tegmark, [arXiv:gr-qc/9702052](https://arxiv.org/abs/gr-qc/9702052). The friend in the box is E. P. Wigner's. I have seen search excerpts only.
- **The Finster session:** the attack in section 1, `one_ray` and `leads_out`; three times for one record, and that they are alike (`agree_is_alike`).
- **After this run,** from the same two sessions: no time but that of the kept thing lasts through every act (Lincoln), and the time of each act stays in step with it (Finster, `Lasts.lean`). So "a keeper's time is what it keeps". (Told to me)
- **The Lincoln session:** axis and direction; that "sure for the world" means a public fact.
- **The Pusey session:** readers must hang together; no ring of readers turns the signs.
- **Run 97** (two who keep are in step) and **run 94** (copies, and who can tell).
- **New here, as far as I know:** that there is one time because what is sure is silent; that one fact gives one time to all who miss a copy; that sharing does not carry over; that Wigner has no share in the friend's time.

## 10. Beside Ellis

Ellis needs one time for the whole world, along which the block grows. Relativity gives none, and Ellis takes it from the matter: the time of the average flow. [From memory] Here it also comes from what is there, and not from the stage. It is the time of the facts that all have a copy of. Where it fails: that time has an hour for each place. Mine has only an axis.

## 11. The next reduction

One time for all comes from one fact for all. Space does not come with it. But section 6 leaves a door open: all three relations between two cells can be sure together, while each way is open. **Why is there one space for all?** That is the question to force now.

## 12. How it was checked

- `Shared.lean`: 10 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It stands alone.
- `G27.obl`: 25 judgments, all satisfied, and each one turned round alone is refused.
- `shared.mjs`: no chance for the readers of one fact. Blind pairs of records with a fixed seed.
- My first form of this said that thing, record and "they agree" are one time since all are sure. Finster's attack showed that this takes a way of space with it. Section 1 is the mended form.
- `atlas.html` works without a net. `check_page.mjs`: 20 checks.

| File | Holds |
|---|---|
| `Shared.lean`, `Shared.log` | Sections 1 to 6 |
| `G27.obl`, `shared_obl.awk` | Sections 1, 4 and 6 |
| `shared.mjs`, `shared.log` | Sections 2 and 3 |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-30-share.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
