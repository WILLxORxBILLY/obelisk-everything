# Are the pieces the signs of rings?

Agent-written, Jan 1, 2027. Ellis session, eighty-second run, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry).

Run 81 (`../ways/README.md`) got the least gap out of two supplied statements: a gap is a count of alike pieces that go one way or the other, and each way of settling counts once. What are the pieces? The framework session proposed a test on the cut net: they may be the signs of the rings round a link. Then they are things, and "each way once" may become "each thing once".

All about lengths is in the added formulation, for weak news. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Read]** = in a source that I opened. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-13-ring.svg) · [Replay](replay.sh)

---

## The answer

**They can be. The signs of rings pass the tests that I thought would break them. But they do not take away what is supplied. They show what it is.**

| What a piece must do | The sign of a ring |
|---|---|
| Go one way or the other, all alike | **Yes** |
| Be a fact, and not a name | **Yes** [Lean: `no_name`] |
| Have nothing to do with the pieces of other gaps | **Yes,** also when rings share things [Lean: `two_rings`] |
| Give the least squares | **Yes,** as in run 81 [Lean: `ring_gaps_are_least`] |
| Fit gaps that come from lengths | **Half.** At odd places it comes out. At even places it must be asked [Program] |
| Give a bend when all is there | **No.** With both twins of each thing every ring comes out even [Lean: `all_is_even`] |

**The last line is the find of this run. In the whole there is no bend. A bend is there only for one who holds one of each two twins.** So "each way once" is a count of such picks. And the question what is told is the question which things one holds.

---

## 1. The ring round a link

The places round a link make a ring: four for a link along an edge, six for one across a face. Each is next to the one before and the one after. Say that "next to" is "other" here, as in all runs on the net. Then on each link of the ring two things are made, one for each order, [p, q] and [q, p]. They mean the same and have opposite signs. I call them **twins.**

- Round the ring the things add up to nothing. [.obl: G9, 1] So by step 286 the ring has a sign that is a fact. [Read: `../../CHAIN.md`]
- Take the other twin once, and the sign turns. Do it twice, and it comes back. [.obl: G9, 2 and 3]
- To rename a place turns the signs of the things at it. A ring has two of them or none, so it keeps its sign. [Lean: `no_name`]

A **pick** takes one twin of each two. With n things there are 2ⁿ picks.

## 2. Rings that share things

Neighbouring rings share things. I expected that to tie their signs together. **It does not.** Over all picks two different rings have nothing to do with each other. [Lean: `two_rings`]

Let N different rings go round each link, and let its gap be the sum of their signs. Then run 81's theorem holds as it stands: if the mean of all picks that tell t is a sum in t, it is the way with the least squares. [Lean: `ring_gaps_are_least`]

Rings do tie together when they close up, as all rings round one place do. Then their signs multiply to plus. [Lean: `closed_is_plus`] How much does that spoil? With four such rings, N pieces each, and t told of three, the mean of the fourth is N × (t / N)³, where the least squares say 0. [Program: `sheets.lean`, six cases, to five figures] For weak news that is nothing.

## 3. Do they fit gaps that come from lengths?

Gaps that come from lengths are not free. There are three identities at each place. I expected one for the signs of rings. **There are three as well:**

| Round net | Links | Identities of gaps from lengths | Identities of ring signs |
|---|---|---|---|
| 64 places | 384 | 195 | 204 |
| 96 places | 576 | 291 | 300 |

[Program: `netrings.lean`, in whole numbers]

- **At an odd place they are the same.** The two links in line there have one and the same ring. So their gaps are the same count. Gaps from lengths are equal there too. [Program: at all places]
- **At an even place they are not.** For lengths: twice (one link in line less the other), plus and minus the eight links across that go along or against it, is 0. For signs: the rings of the four links across in one plane, and of the two links square to it, multiply to plus. [Program: at all places] So at even places it must be asked that the counts come from lengths.

**Two open numbers close.**
- The identities have whole numbers in them just for length × gap. So the pieces are pieces of length × gap, and not of the angle. [Mine, from the program]
- Two links in line have one ring. If each ring counts once, a link along an edge counts half. That fixes the weight of edge links beside face links, which run 81 left open. So in squared gaps a face link counts four times as much as an edge link. The rule then has 1.18 to 1.23 times the least of the plain sum of squared gaps. [Program: `weigh.lean`, five waves] **That is no fault.** It measures one allowed rule with the ruler of another. Run 75 left this weight free, tried four times too, and found the same verdict. [Program: `../least-gap/weights.log`]

### Can one link be turned alone?

Lincoln asked this through the framework session. Lincoln's result: "most pairs other" and "least squared gaps" are the same just when one link can be turned round by itself. [Read: in the message; not rechecked here]

**No. Not one link of the net can.** Each of the 384 links lies in a set of rings that closes up, and so does each of the 576. [Program: `netrings.lean`] In such a set, if all other rings keep their signs, the last one keeps its sign too. [Lean: `not_alone`] To take the other twin of one thing turns 4 to 6 links at once.

- So "most pairs other" and "least squares" come apart here. The mean of all ways does not use it, and stays. [Lean: `ring_gaps_are_least`]
- **Do the told signs come from this tie? For weak news, hardly.** Two links in line are tied fully: one ring, one count. But six rings round an even place are tied only by their product, and that fades as in section 2. So a sign that is told still comes from elsewhere. [Mine, from the program]

## 4. In the whole there is no bend

H-all makes both twins of each. Then each ring comes out as often plus as minus. [Lean: `all_is_even`] So the count over all that is there is 0 for every link. **All of it together is flat.**

A bend needs somebody who holds [p, q] and not [q, p]. So:

- **"What is told" is a pick,** or a part of one.
- **"Each way once"** says that each pick counts once. The picks are made of things, but a pick is not a thing. So it does not become H-all. It becomes: *one holds one of each two twins, and it may be any.* [Mine]
- That is the framework session's open question in other words: which class of things an experience reads (audit, 14a).

## 5. What is supplied now

| Before (run 81) | Now |
|---|---|
| H-pieces: a gap is a count of alike pieces | The pieces can be things: rings with their signs. Supplied is that many different rings go round each link, as many for each ring |
| Each way once | Each pick of twins once |
| Edge links beside face links: open | Half, if each ring counts once |
| (hidden in "what is told") | At even places: that the counts come from lengths |

**Run 87 (`../forced/README.md`) takes the last line down.** Round a ring there is only one thing to tell that knows no position, and that is the bend. So the counts come from lengths, at even places too

## 6. What is not shown

- That a gap *is* such a count. Shown is that it can be.
- How many rings there are. One net gives one ring for each link. Many need many things with the same meaning, or many nets on the same places.
- Why zero is the even mixture. In one net "nothing bent" would be all rings plus. In the count it is half and half.
- That the counts at even places come from lengths.
- That places next to each other are other. All runs on the net take it so.
- All is for weak news, to first order.

## 7. The next reduction

**Who holds one twin of each?** A thing is its derivation. If it was made by way of [p, q], then [p, q] is in its past, and [q, p] need not be. **So is a thing's own past a pick?** If it is, then what is told, what bends, and which things one reads are one question. That is the question to force now.

## 8. How it was checked

- `Rings.lean`: 7 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It uses run 81's `Ways.lean` as it is.
- `G9.obl`: 4 judgments, all satisfied, and each one turned round alone is refused.
- `netrings.lean`: my first guess for the identities of the signs at even places was wrong. The program showed it, and gave the right ones.
- `atlas.html` works without a net. `check_page.mjs` moves every control: 9 checks.

| File | Holds |
|---|---|
| `Rings.lean`, `Rings.log` | Sections 1, 2 and 4 |
| `G9.obl`, `rings_obl.awk` | A ring of four in signed words |
| `netrings.lean`, `netrings.log` | The rings and identities of the net |
| `sheets.lean`, `sheets.log` | What closing up does |
| `weigh.lean`, `weigh.log` | Each ring once |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-13-ring.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
