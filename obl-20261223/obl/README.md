# The derivation, in .obl

Agent-written, 2026-12-24. Thirteen programs, in the 32-word language, run through its own compiler (`fundamental-9d56c052`). They use only the words of .obl.

**Result.** 130 claims. The compiler accepts all of them. It writes a Lean certificate for each program, and Lean 4.36 accepts all thirteen: 162 theorems, no gaps. Turn any one claim round (`prove` to `refute`, or back) and the compiler refuses it: 130 of 130.

| Program | What it shows | Register | Steps of DERIVATION.md |
|---|---|---|---|
| `1-Other` | Of all 16 rules for comparing two answers, F2 leaves one: `other`. Take away "some pair is other" and it is open again | F1, F2 | 1, 2 |
| `2-Pair` | Is, isn't, both, neither. A turn undoes itself, keeps every comparison, gives the same result whichever acts, and crosses | F4 to F8, F18, F19 | 3, 4, 6 |
| `3-Order` | What order costs is `change`. It needs two paid steps. X and Z come back plain, and "both" comes back with the sign | F9, `word` | 5, part of 7 |
| `4-Force` | The four answers. A question is a step exactly when it is not forced. The order of questions does not matter | F15 to F17 | 8, 12 |
| `5-Port` | A line has two different ports. Two lines join exactly through one shared port, and it drops out | F7, `port`, `line`, `witness`, `compose` | 29, 30 |
| `6-Private` | What is private, and what must be kept | F20 to F22, `compile`, `reuse` | 10, 11, 24, 32, 33 |
| `7-Pass` | How a line comes to have a port with another, and that silence never makes one | F8, F18 | 32, 33 |
| `8-Arrow` | A turn can be undone. `produce` cannot | F18, F22, `reversible` | 17 |
| `9-Words` | Signs of words on two sites | `word`, `enact` | Only the signs in 20 and 25 |
| `10-When` | A1: when an interaction can happen | F2, F3, F7, F18, NoIdleState | 29 |
| `11-What` | A1: what it does | F2, F8, F18 | 6 |
| `12-After` | A1: what can follow, with no act put in by hand | F15, F20 to F22 | 23, 24, 32 |
| `13-Open` | A1: what it does not settle | F13, F18, A2 | 33 |

## A1: what interactions can happen

D7 leaves A1 open: which interactions can happen, and so what comes after what. On Dec 21 "permission" was taken out of the language, and what is left in its place is whether the result is defined. The programs take that at its word: **an interaction can happen when the language gives it a result.**

**1. When.** .obl has two words for one line acting on another. `compose` joins them or refuses. `turn` adds the actor to the target, or leaves it. They are two separate parts of the compiler. **They agree every time.** Each acts exactly when the two lines are other, which is when they share one port. And both give the same line: the one with the two outer ports. (`10-When` for one actor. `all_pairs.py` for all 100 pairs of ten lines, in all 400 directions.)

- No common port: refused.
- Both ports in common: refused. One end only would be left, and there is no idle state.
- So otherness is the only condition. No grant and no permission is asked for.

**2. What.** Take all 16 rules by which an actor could add itself, or not, to four targets. Ask that comparisons are kept. One bit is left: something happens, or nothing. **If anything happens, the whole rule is forced, and it is the turn.** (`11-What`. The Dec 20 study `Boundary.lean` proves this for any size.)

**3. What follows.** Give only lines. The acts are the ones that lines can do.

- The meeting is enough to say all that follows, refusals included. Nothing inside is needed, and the meeting does not tell it. In `6-Private` the acts were put in by hand. Here they are not, and the inside is still private.
- A line with one port on each side is what joins them. Then, step by step, a line reaches all the way in.
- In whatever order a chain is joined, the same two ends are left.

**4. What A1 does not settle.** Which of the two acts. The result is the same line, to every probe, so nothing in it says who acted. But the one who stayed is different, and a third line can tell. So it matters later. That it happens at all is not settled either. Both belong to A2.

**What this rests on.**

- That an interaction is one line acting on another.
- That the actor can add only itself, or do nothing.
- That a rule must keep comparisons for all targets, and not only for the one it meets. The Dec 20 study asks for a reason for this. There is none here.
- In `10-When`, the table of what is other is the count of shared ports. That is the register's own rule for lines.

**The main one is `6-Private`.** It asks F22 directly: which states can no future tell apart? There are 16 states: 4 at the meeting, times 4 inside.

- With any acts at the meeting, and any acts inside, `compile` leaves **4**. They are is, isn't, both and neither at the meeting. The inside never shows. Nobody had to say it is private.
- Allow one act that is other to both, and `compile` leaves all **16**. The inside now matters to the other, and the old record is refused by `reuse`.

So a port to the inside is an act that is other to both. What must be kept depends on which acts are possible. My guess for the first number was 3. The compiler refused it.

**In `5-Port`, the difference is in the receipt, not in a claim.** Lines through one port with their other ends at 1 and 3, and at 5 and 7, leave lines of the same size (4). 1 and 5 leave 16. That is the difference, squared.

## What could not be written in .obl

- Amounts, weights and distance: steps 9, 13 to 16, 18, and most of 7.
- One state of two sides, in amounts: steps 19 to 28. That is links, sharing, the sphere, frames, and "meeting multiplies". Only the signs of the words can be written.
- Step 31 with amounts. For charges it could be tried. It has not been.

These have no .obl words. They stay outside until .obl has a reason for them.

## What is still not shown

- These programs are about records, lines and acts. None of them is an expression. An expression is a running session.
- A2 is open: which act happens, who acts, and that anything happens at all.

## How it was run

- `checked/` has the receipt and the certificate of each program.
- The compiler needs a library from obelisk-v8 that is not in the collection. `obelisk-core-stand-in/` is a small one that I wrote in its place: the comparison table and the receipt. With it, the compiler gives the same results as the five saved example receipts, the same dictionary receipt byte for byte, and the same certificates byte for byte for examples 01 and 04.
- `ForceDictionary.lean` and the 19 files under it were built from the collection. `StandardComplexity.lean` needs Mathlib and was not built. Its import line is taken out of the certificates here. None of them uses it.
- `6-Private` needs `-DmaxRecDepth=100000 -DmaxHeartbeats=4000000`, because it has 16 states. 10 to 13 were run with the same settings.
- No collected file was changed. All building was done in a scratch folder.
