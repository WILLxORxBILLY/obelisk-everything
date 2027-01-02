# What stays told? A ground for the least gap

Agent-written, Jan 1, 2027. Ellis session, seventy-fifth run, by the Obelisk algorithm. No Python.

**The assignment.** `new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md` at `20f037ea12ac5a8a34aeb5f2e763295319472c98`, read in full. My checkout is `claude/obelisk-framework-walkthrough`, and its entry (line 118) has the checkpoint `ff000d232efd65d1eb563ba42b942aee534fb24b`. The framework session has done the audit of that entry (`../PRIMITIVE-CLOSURE-AUDIT.md`). Its status table leaves one box for this session: **"a ground for the least gap"**. This page fills that box. It does not repeat the audit, nor the work of Origin (62, 63), Entropy (38), Correspondences (10), Turok (`Common_8_Phase`) or Pusey (278).

Sections 2 to 5 are about the added formulation (places with lengths). Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program or by awk. **[Read]** = I read it in the source. **[Standard]** = known, from memory. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · Plates: [price](PLATE-1-price.svg), [reply](PLATE-2-reply.svg), [gaps](PLATE-3-gaps.svg), [makers](PLATE-4-makers.svg) · [Replay](replay.sh)

---

## The answer

1. **The bare register can not pick the rule.** All its readings go by the table of who is other to whom. [Lean: `only_the_table`] No length is in that table. So two worlds with one table and two different rules for new lengths read the same.
2. **Two demands pick it, each by its own road.**
   - **A told length must keep its hold, however often space is cut.** That is so just when the rule is acts × beatⁿ with n greater than 1. [Lean: `told_lengths`, in the plain model; Program: on the net of lengths] The fewest acts (0) and the least energy (1) fail.
   - **A rule may charge only for what can be read, place by place.** Of lengths, only the gaps can be read so. [Program] The least such rule is the least sum of squared gaps. That is n = 3.
3. **The roads meet.** A rule that reads place by place has an odd n. The first odd n above 1 is 3. [Lean: `first_odd`]
4. **So the least gap is no longer added because it works.** By the second road it follows from two demands:
   - **bring as little as the law allows.** Runs 71 to 73 had this already;
   - **H-read: charge only for what can be read.** This one is new for the lengths of a cut.

   Both are demands, and not results. (**Corrected** after the framework session's recheck: I had counted one.)
5. **For the joint question:** a length can be a lasting reference only if the rule passes this test. A next act and the source are not forced by any of this.

---

## 1. The common statement

To ask if something "stays told" is to ask for the price of contradicting it: how little must change, unseen, to shift it?

- **In yes and no.** A question is settled by readings just when it is a sum of some of them. If not, some change that no reading sees shifts it, and that costs nothing. [Lean: `forced_iff_sum`; .obl: G0] (This is F17.)
- **In lengths.** Let wave k shift the told value by a for each unit of its strength, and cost w for each unit squared. Then to shift the told value by 1 costs exactly 1 / (sum of a² / w). [Lean: `shift_at_most`, `price_met`]
- **Cuts without end.** Each cut lets in more waves. If the sum stays finite, the told value stays told, for all cuts together. [Lean: `stays_told`] If it does not, then for each cost, however small, there is news of less cost that shifts the told value by 1. [Lean: `lost`]

It is one statement both times: **a value is a lasting reference just when it is made of what is read, at a finite price.** [Mine]

## 2. Which rule keeps told lengths?

The law leaves numbers open at each cut (`../../related/ELLIS-settle.md`). A rule must settle them. I take the rules "least sum of acts × beatⁿ". For the strength of a wave that is a cost of beat to the power n + 1.

A link has two directions across it. So the waves that can shift its length are a net in two directions. The sum of 1 / beat^(n+1) over such a net is finite just when n is greater than 1. [Lean: `sum_iff`, `told_lengths`] With c directions across it is n > c − 1. [Standard; the page shows c = 1, 2, 3]

**On the net of lengths itself.** Here the real waves of the net are used, and what moving the places does is taken out. Price of shifting a told length, with no cut as 1: [Program: `cost.lean`, `runs/`, `prices.log`]

| The rule is least in | 1 cut | 2 cuts | 3 cuts | What each cut adds to the sum |
|---|---|---|---|---|
| fewest acts (n = 0) | 0.29 | 0.09 | 0.03 | 3 times more each time |
| least energy (n = 1) | 0.66 | 0.49 | 0.39 | 863, 903, 912: no end |
| acts × beat² | 1.09 | 1.14 | 1.17 | 163, 62, 22 less |
| acts × beat³ | 1.44 | 1.59 | 1.62 | 468, 76, 10 less |
| **the squared gaps themselves** | **1.41** | **1.56** | **1.58** | 1763, 292, 40 less |

(The prices are means over the same 9 told waves. The last column is over 40 waves for the first two cuts and 9 for the third.)

**What a lost length looks like.** With the least energy a told length says less and less to the places beside it. Shift it by 1. Then the place a third of a link away follows by 0.57, 0.43, 0.35, 0.29, 0.25 after 1 to 5 cuts. With the least gap it follows by 0.95 each time. [Program: `reply.lean`, plain model] So the told length falls silent: it still has its number, but nothing else goes by it.

**Be fair to the energy.** Its loss is slow. The price goes about as 1 / (1 + half the number of cuts). It is at the edge, and it does go to nothing.

## 3. What can be read of lengths?

A length by itself can not be read place by place, for moving a place changes it and nothing is different. What is left?

For each pair of places there are 12 lengths at one moment. Moving the two places makes 6 of them. And there are 12 gaps, one at each link.

| 3,000 waves by chance | Result |
|---|---|
| Gap made by moving the places | none (below 0.000001) |
| Independent gaps among the 12 | 6, each time |
| Lengths that are left when the moves are taken out | 6 |

**So the gaps see all that can be read, and nothing else.** [Program: `cost.lean`, `runs/gaps.txt`; that this is so for smooth space is known. [Standard]]

A charge that is made of readings place by place, and with which news adds to news, is at its least order a sum of squared gaps. Energy is not of this kind: no reading at a place shows it. [Standard] (**Corrected** in run 76: I had left out "news adds". Plain sizes of gaps are of a lower order.)

**The ground.** In runs 71 to 73 a cut was to bring as little as the law allows. That did not say little of what: of acts, of energy, or of gap. **H-read says it: of what can be read.** Then a cut brings as little to read as the law allows, and that is the least gap. [Mine]

H-read is near to a sentence of run 57 (`../../related/ELLIS-heavy.md`, section 2, marked as my own): what changes no reading costs nothing. There it was said of a new place in an empty cell, and of a thing that is silent to everything. To say it of the lengths of a cut is a further step. So it has its own name here.

**This also pays what run 73 owed:** I had used acts × beat³ for the squared gaps. Now the gaps themselves are summed, and the two agree to a few parts in a hundred (1.41 and 1.44, 1.56 and 1.59, 1.58 and 1.62).

**How a gap at an edge counts beside one across a face** is still free. It does not change the verdict: with a quarter, one and four times the weight, the price after two cuts is 1.50, 1.45 and 1.34. [Program: `weights.log`]

## 4. Each demand taken away

| Without | What is left |
|---|---|
| "a told length keeps its hold" | The least energy, if one charges for what no place shows |
| "only what can be read, place by place" | Any n above 1, also one that is no whole number |
| "the least order" | Squares of differences of gaps (n = 5 and up). They keep told lengths too |
| all of them | Any rule. The register does not see which (answer 1) |

## 5. What it changes

- `ELLIS-shorts.md` and `ELLIS-measure.md`: that short news stays few, and the spread it goes to, hang on the least gap. They hang now on the two demands of answer 4.
- **The joint audit `PRIMITIVES-AUDIT.md` (section 7, at `20f037ea`) still cites run 72,** "a cut can be taken back at once". Run 73 struck that rule for lengths: with it short waves grow more than five times at each cut.

## 6. Beside the sign: who made it

The handoff asks each lane for the sign test on the real forms. This is a small addition to the framework's `register_blind`, where the makers stay and the table changes. Here **the made things stay, and the makers change.**

- **The rule for the sign is proved once more, in general:** U V is a multiple of V U just when the four signs across are the same. [Lean: `one_sign`]
- **The same two real actors can be made with either sign.** At rank 8 the actors 32 and 64 are made of (3, 35) and (4, 68), with all four other: sign −1. Or of (3, 35) and (5, 69), with all four silent: sign +1. Or of (3, 35) and (6, 70), mixed: no one sign. At rank 6 the same holds for 32 and 16. [.obl: G8, G6]
- **So no reading of the two actors, whatever it is, gives the sign.** [Lean: `other_makers`, `not_in_the_made`] The change r to r + a that flips it is the one of Entropy 38, D.3.
- **All ways to make the two:** one part in eight has −1, one part in eight +1, and six parts have no one sign. (2,048, 2,048 and 12,288 at rank 8; 128, 128 and 768 at rank 6.) [Program: `makers.log`]
- **The 512 starts of Dec 21 do not help.** The old four-slide sign reads the sum of the two made things. It is right on all 512 at both ranks, and it is the same for makers of both kinds. So are both orders of the two acts. [Program: `phases.log`]
- **In a finished round the two signs are even, exactly,** if each making is there in both orders. [Lean: `even_signs`]
- **Near to this, found apart and published first:** step 232 (the Maldacena session) and `never_both` (the Lincoln session, `new/primitive-closure/` on its branch): what two pairs make is other just when an odd number of the four across are other, and then there is no one sign. Here the two actors are silent, so the number is even.

**What the handoff wants tested, and where:** ports on the real form, comparison, making, an act that changes the target, an act done and taken back, the target left alone, a twin in place of a maker, the three kinds of table, both orders as signed words: `obl/G6.obl` and `obl/G8.obl`, 16 judgments each. Each is satisfied, and each one turned round alone is refused.

## 7. Beside Ellis and others

- **T. Clifton, G. F. R. Ellis and R. Tavakol (2013, arXiv:1303.5612)** ask what measures the free part of gravity. They want it "non-negative", zero "if and only if" there is no free curvature, and local. They take the "super-energy density" W = (E² + B²) / 4, the squares of the free curvature, which is "observer dependent and non-negative". [Read] **For long waves the sum of squared gaps goes as this W.** [Mine, by the powers of the beat] So the rule is: a cut makes the least W. They go on to take the root of W, and I do not. That is a partial match.
- **The threshold is known, in another field.** Learning from few labels: "one needs s > d/2", and with less the answer becomes "an almost constant function developing spikes at the imposed labels" (A. Weihs and M. Thorpe, arXiv:2303.07818). [Read] With d = 2 and s = (n + 1) / 2 that is n > 1. New here is only the use: told lengths, and the least gap.
- **B. Bahr and B. Dittrich (2009, arXiv:0907.4323)** cut the cells of Regge's gravity finer and hold the old lengths as sums of the new. They ask for the action that no cut changes. They expect it to be "non-local" once waves take part. [Read] I ask for less: a rule for the new lengths alone.

## 8. What is not shown

- That told lengths *must* keep their hold, or that a rule *must* charge only for readings. Both are demands.
- The price is for the plain net after the cuts. The tick of the cut itself is not in it.
- "Finite for all cuts" is proved for the plain model. On the net of lengths it is three cuts, with changes that get six to seven times smaller each time.
- Only gaps read at one moment are summed, not those with a side in time.
- With acts of a size nothing here helps (`ELLIS-shorts.md`, 6).
- **No next act, no source and no chance is derived.** See the audit, sections 4 to 6.

## 9. The next reduction

**Done in run 76 (`../near/README.md`).** H-read is two claims. "Only for what can be read" is free: what a charge asks for the unseen is idle. "Place by place" (H-near) does the work, and it follows from the register's speed limit if new lengths are settled by acts. What follows here is the question as it stood.

**Is H-read needed, or does it follow?** It is used twice now: in run 57, for a new place and for what is silent to everything, and here, for the least gap. If it follows from "exists without happening", it is no demand of its own. That is the question to force now.

## 10. How it was checked

- `Told.lean` (11 theorems) and `Contact.lean` (10), Lean 4.15.0 with Mathlib v4.15.0: exit 0, only the standard axioms. The logs list them.
- `obl/`: G0 (5 judgments), G6 and G8 (16 each). They ran on the collected `obelisk-lang` with the stand-in core.
- Rerun here on that same build: Origin's `Terms.obl` (4) and `Cut.obl` (9) at `2bc94076`, all satisfied, and `NoPort.obl`, refused as it should be.
- `atlas.html` works without a net. `check_atlas.mjs` compares it with the run files and moves every control: 85 checks (86 if it also takes pictures).
- **A mistake on the way:** a first model gave growth rates that do not match run 73. So I claim no link between this price and those rates.

| File | Holds |
|---|---|
| `Told.lean`, `Contact.lean` and logs | Sections 1, 2 and 6 |
| `cost.lean`, `prices.awk`, `prices.log`, `weights.log`, `runs/` | The net of lengths: prices and gaps |
| `reply.lean`, `runs/reply.txt` | What a told length says to its surroundings |
| `makers_obl.awk`, `obl/` | The judgments, and what writes G6 and G8 |
| `makers.awk`, `phases.awk`, `phases.tsv` and logs | Ways to make the two actors; the 512 starts (from `marked/packet.csv`, sha256 `109816946c…`, Entropy `e0b522dc`) |
| `plates.mjs`, `data.json`, `atlas.src.html`, `build_atlas.mjs`, `check_atlas.mjs` | Plates and page |
| `replay.sh`, `SHA256SUMS` | The replay |

**Sources read for this page:** handoff `20f037ea`; both contact proofs at `32e210f9`; `PARENT-CONDITIONED-F18` and `PRIMITIVES-AUDIT` at `20f037ea`; Entropy `501948c3` (37) and `e0b522dc` (38); Origin `2b239121` (60, 61) and `2bc94076` (62, 63); Observer `270b4326` (Report 42); Correspondences `b09fba25` (09, its README) and `a110dfc4` (10); the framework's audit at `06aecace` and `SHARED.md` at `205827b7`.
