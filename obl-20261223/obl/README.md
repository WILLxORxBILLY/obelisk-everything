# The derivation, in .obl

Agent-written, 2026-12-24 to 26; counts updated 2027-01-02. Fifty-eight programs, in the 32-word language, run through its own compiler (`fundamental-9d56c052`). They use only the words of .obl.

**Result.** 3,748 claims. The compiler accepts all of them. It writes a Lean certificate for each program, and Lean 4.36 accepts all fifty-eight: 4,574 theorems, no gaps. Turn any one claim round (`prove` to `refute`, or back) and the compiler refuses it: 3,748 of 3,748.

**One command checks all of it, from this repo alone:** `python3 -I obl-20261223/obl/check.py`. It builds the compiler too. About five minutes.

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
| `14-Who` | A2: who acts, at one question | F16, F18 | 12, 27 |
| `15-Any` | A2: when each has something to tell, the order does not matter | F13, F15, F16 | 12 |
| `16-Tie` | A2: what stays open | F16, F18 | 27 |
| `17-Both` | Both free: keep both. Who can ever find out | F13, F15, F16, F22 | 27 |
| `18-Repeat` | Both free, again and again: how much must be kept | F13, F16, F21, F22 | 24, 27 |
| `19-Erase` | Why comparisons are kept, and why something happens | F2, F6, F15, F18 | 6 |
| `20-Tell` | What can be told without the inside showing | F15, F16 | 24 |
| `21-Message` | Saying nothing also tells. One message can not always serve two | F15, F16 | |
| `22-Kept` | What was told and what is left, together, are what was there | F18, F20, F22 | 17, 24 |
| `23-Next` | Which port next, when something is still needed | F12, F15, F16 | 12, 27 |
| `24-NoPick` | Which port next, when nothing is needed | F2, F8, F18 | 27 |
| `25-Three` | Tell what you can, take no more than you need, end the same in every order: not all three | F15, F16 | |
| `26-Ask` | What a question shows | F15, F16 | |
| `27-Blind` | Which questions show nothing of the rule | F3, F15 | |
| `28-Need` | The same question, when the need is known | F12, F16 | |
| `29-Split` | Each says "free", and together they have it | F15, F16, F22 | |
| `30-Versions` | How many questions are enough to know that there is no more | F15, F16 | |
| `31-Hearing` | When "free" is itself an answer | F15, F16 | |
| `32-Unheard` | What can not be known from inside | F13, F22 | |
| `33-Keep` | What must be kept for an open question | F15, F22 | |
| `34-Refuse` | To be able to refuse, more must be kept | F15, F22 | |
| `35-Put` | What is put at the port can be let go | F18, F20 | |
| `36-PassOn` | To pass on without keeping | F15, F16, F20 | |
| `37-ThreeAgain` | The three things of 25, when to pass on is not to keep | F15, F16 | |
| `38-Limit` | A state with a limit, and nothing erased | F15, F18, F20, F22 | |
| `39-Whole` | The whole keeps every distinction | F18, F20, F22 | |
| `40-Stuck` | At the limit, to learn one must tell | F15, F20 | |
| `41-Done` | Can a ring know that it is done | F12, F13, F15, F22 | |
| `42-KeepLaw` | What to keep can be how things compare | F15, F22 | |
| `43-Amounts` | Amounts are counts, and their table is the least record | F15, F22 | |
| `44-TwoSides` | Two sides at once: what each side alone can see, and the shared i | F8, F15, F18, F22 | |
| `45-Meeting` | The meeting, the link and the sphere, from counting | F15, F18, F21, F22 | |
| `46-Three` | Three sides, and the three-way number | F15, F21, F22 | |
| `47-Compose` | Links compose by other | F15, F16, F18 | |
| `48-Axes` | The largest sets of mutually other questions on three and four wires | F8, F15 | |
| `49-SharedI` | Each site's Y from its own i-wire; Y Y is the i-wires' meeting times J J | F8, F15 | |
| `50-Pairing` | Eight ends as words on four wires. Four questions on four ends each, one the Y on the four exterior ends: silent to each other, and every line is other to one of them. With them forced, no end has a partner | F8, F15 | |
| `51-Futures` | F22: over the 24 states two wires can reach, the state with its replies and the table fix each other; single questions tell any two apart; the forced charges alone do not fix the table | F15, F16, F22 | |
| `52-Ports` | Two runs of step 32's procedure in words on three wires, in different orders and with one side written two ways: two ports each time, and the same private charges | F15, F16 | |
| `53-Counts` | Three wires: asking a free X X costs exactly one old answer of the start; two bare ports met by one outside charge become an inner pair, and become bare again | F15, F16 | |
| `54-Copy` | A state and its copy: one draw is never other to itself; a forced state is never other to its copy; one that is not forced can be, and the first answer does not settle it | F1, F2, F15, F16 | |
| `55-Contact` | Two contacts: all 16 tables of cross comparisons on three wires, where the two orders of the lifts differ, ends of one chart, meetings from silence and own turns, and a root that reads the sign through signed quarter turns | F15, F16, F18 | 35 |
| `56-Square` | The actual fixtures: J8 (= the cube, checked by the generator) and J6 of Origin Report 57 (the generator's rank-six checks admit 15 other charts), claimed axis by axis; R, an actual hit, reaches 1111 with two receipts by a different own turn for each; Report 20's silent pair (r, h), silent to the start and one port with the later receipts by construction; the parities under the declared charge (R's charges odd; 36, 96 even); PairFold's two ports and bare port | F15, F16, F18 | 36, 37 |
| `57-Reading` | A root on a fifth wire reads 35 against 103 as −1 and, as a control, 3 against 103 as +1; with table 1111 and 35, 103 questions, the first is the −1 between the two orders of the lifts of R after its own turn and the receipt (103, 39), on the actual rank-eight chart, with .obl's phase i | F15, F16, F18 | 38 |
| `58-RealReading` | 57-Reading carried to real words on one more wire: the phase i is J of the shared i-wire. The root reads the double-cover sign with no phase i anywhere; 57's 469 claims unchanged, then 123 claims that pin i1 to the spare J and keep the spare wire reserved | F15, F16, F18 | 39 |

## What was proved here before, and by whom it should be credited

The programs often reach a result that the collection already had. These came first. Look with `find_theorem.py` before proving anything: there are about 50,000 theorem names here.

| Here | Proved before |
|---|---|
| `1-Other`: `other` is the only rule | `only_xor`, `Fundamental.lean` |
| `2-Pair`: the crossing | `crossing_preserves`, `Fundamental.lean` |
| `4-Force`, and all use of `covers` | `recovery_iff_constant_on_fibres`, `Recovery.lean` |
| `5-Port`: a line needs two ends; a shared port | `state_exists_iff_active_two_ends` and `witness_shared_port_boundary_iff`, `UnifiedDots.lean` |
| `6-Private`: what no message carries can not cross | `cut`, `consciousness/access/Access.lean` |
| `11-What`: nothing, or the turn | `rigidity`, `obl-a1-a2-derivation/Boundary.lean`, for any size |
| `13-Open`, `16-Tie`: the bare table does not say who acts; one bit is missing | `obl-forced-29580/Probe.lean`, Dec 21 |
| `14-Who`: only the forced side can tell the free one | `obl-direction-29580/Probe.lean`, Dec 21 |
| `15-Any`: the order of arrival does not change the end | `diamond_arrival_confluence`, `6-older/…obelisk-v4/…/CapsuleRuntime_Consolidation.lean`, for two parts joined on the four values. `15-Any` has it for two states and three questions |
| `19-Erase` | `beal-pickup-20261223`, 14g, Dec 25 |
| `20-Tell`, `21-Message` | `characterization` and `exact_alphabet`, `obl-reconciliation-20261220/proof/Release.lean` |
| `23-Next` | `selection`, `concord-29159/Exact.lean`; `oneBit`, `Boundary.lean`; `selection_repair`, `admissible-operations/Probe.lean`; `Decision.obl` |
| `24-NoPick` | `no_invariant_choice` and `never_unique`, `framework-20261223/checks/Selection.lean` (needs Mathlib; read here, not run) |
| `22-Kept` | `conservation` and `no_public_resume`, `obl-final-20261220/Conservation.lean` |

I found no earlier proof of these, by searching names: that `compose` and `turn` agree on when something happens (`10`); that the telling rule has the form of the turn, so both can act and nobody is picked (`14`); and the size of what is kept when both are free (`18`). A search by name can miss things. I first thought `15-Any` was new too, and it was not.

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

**4. What A1 does not settle.** Which of the two acts. The result is the same line, to every probe, so nothing in it says who acted. But the one who stayed is different, and a third line can tell. So it matters later. That it happens at all belongs to A2 too. See "Decided by Billy" below.

**What this rests on.**

- That an interaction is one line acting on another.
- That the actor can add only itself, or do nothing.
- That a rule keeps comparisons for all targets. `11-What` gave no reason for it. There is one, found in another session (`beal-pickup-20261223`, 14g): **erase nothing** (F15), and **neither stays neither** (F6). `19-Erase` shows, for one pair, that these two together are the same condition, and that each is needed.
- In `10-When`, the table of what is other is the count of shared ports. That is the register's own rule for lines.

## A2: which one happens

The record had already settled part of this. The expression is what acts, and its launch is what starts it (Dec 20). The "accepted obligation" was withdrawn the same day. It had also proved two things: if one side is forced on a question and the other is free, only the first can tell the other something new; and the comparison table alone does not fix who acts. It left one case open: when each has something the other lacks, picking one direction would need something more.

**1. At one question, nobody has to pick.** Let both act, each on the other, by the rule of the turn: if the two are other, the actor adds itself to the target. Here "the two" are what each side forces.

- If one forces and the other is free, they are other. Then exactly one moves, and it is always the free one. The one that forces is never moved.
- If they are not other, nothing moves.
- After it the two agree, and the same rule moves nothing more.
- Each needs only its own state and what the other puts.

(`14-Who`, all nine cases.) So who acts is not a choice between two. Both do the same thing, and only one of them can be changed. That the rule has the form of the turn is something I found here. It is not in the register.

If both force, and not the same, no case fits both. That is Neither.

**2. With many questions, the order does not matter.** This is the case that was left open. Say A knows p and B knows q. Both have something to tell, so there are two directions. **It makes no difference which goes first, or how they are mixed.** (`15-Any` for two orders. `all_orders.py` runs all 720 orders of the six tellings through the compiler, for all 25 pairs of states: all end in the same place.)

- On the way the orders do differ. Only the end is the same.
- Nothing forced is lost.
- Where each had something, both end with more than either had.

This needs one thing: that all that can be told is told. `../running` shows how easily that fails.

The reason is simple. A telling only closes cases. What is forced stays forced. So a telling that is possible now is still true later, whatever else happens first. That holds for any number of states, any questions, and any plan of who meets whom. (Checked in plain code, not in .obl: 400 random groups of 2 to 5 states, 6 orders each.)

**So for telling, no selector is needed, and no clock.** What can be told is read from the states. The order leaves no mark at the end.

This is not so for lines. There the order of two turns does matter (`2-Pair`), and so does who acted (`13-Open`).

**3. What stays open.**

- **Both are free.** Then neither can tell. A line can still act on a line, and both directions give the same new line. But the one that stays is different, and nothing the two force says which. One bit is missing, exactly. (`16-Tie`) The Dec 21 answer to this is to keep both.
- **Whether a side tells what it knows.** The programs say what a telling does, and that the order does not matter if all of it is told. A side can also keep it private.
- **Which port an expression goes to next,** when it has more than one.

**What this rests on.** That only a forced answer can be told, and that the one who hears it keeps the cases that fit. That is the transfer rule of the Dec 21 study. The Dec 20 text warns that not every interaction is of this kind: an expression must also be able to ask what nobody knows.

## Decided by Billy, 2026-12-24

These were settled in other sessions, after F2, F13 and the grammar were followed there. They are recorded in `beal-pickup-20261223/NEW-RESULTS.md`, section 11, and in `deep-pass-20261222/WRITE-UP.md`, versions 37 and 42. My first text on A2 did not know of them.

1. **F2 is read as witnessed:** a distinction *has been* witnessed. So something has happened. With `19-Erase`, what happened is the turn.
2. **A performed trace is a new item** ("reading I"). It has the profile of the item it equals in meaning, and it is not the same item.
3. **In the bare frame there is no priority,** on the condition that this is grounded in .obl. It was: the grammar has no names or constants, so a law about two things can only say "nothing", or "every pair that is other acts". The first is ruled out by 1.

So "does anything happen at all" is answered: yes, and every pair that is other acts. There is no last step. A stop, or a choice of one before another, needs a formulation (F12).

This fits what the programs found. In `14-Who` nobody is picked: both act, and only the free one changes. In `17-Both` both cases are kept.

One caution, from the same place: a trace that is available has not yet acted. Being possible is not taking part.

## What a side can tell without its inside showing

I had this listed as open. It was answered on Dec 20, in two theorems. I ran both again, as they were written. They hold.

**1. Release.** A message is right for a listener when, next to what the listener already has, the message gives the answer **and the answer gives the message**. The second half is what keeps the inside from showing. `Release.lean` proves exactly when such a message exists. (`20-Tell`)

- Tell the answer alone: right. The inside stays free.
- Tell it with something of the inside: the answer is there, and so is the inside.
- What a message shows depends on who hears it. The same message can say nothing to one, and give the whole answer to another.

**2. Conservation.** For acts that can be undone, what was told and what is left, together, are exactly what was there. (`22-Kept`)

- If every asking is silent to the inside, the telling says nothing of it, however long it goes on, and all of it is still there.
- If one asking touches both, the inside is told, by the difference of two answers. Still nothing is lost.
- The transcript is not the state. Nobody can go on from it alone, as if it were.
- With `produce`, which can not be undone, the law fails.

**What follows from the two together.**

- **Not telling is safe for the one who holds it:** what is not told is still there.
- **Not telling is not silent.** Only a forced answer may be told. So in every way of telling truly, a side that is free is seen to be free. (`21-Message`, all 27 ways.)
- **One public message can not always serve two listeners.** There is a case where each alone has a right message, and both together have none. (`21-Message`. It is study 59 of Dec 20.)

So whether a side tells is now a matter with exact terms: what it may show, to whom, and what they already have. That a side *does* tell is still its own act.

## What a question shows

This was open: `Release` measures an answer. A question had no measure.

It needs no new rule. A question is a step only when it is not forced (`13-Open`). So to ask q **says** one thing: "q is free for me". That can be counted as an answer is counted.

- **Every question shows that the asker does not have it.** This can not be avoided. One who has seen everything has no question (`Ask.always_shows`).
- **What it shows of the rule hangs on how it is made.** A question that `other` alone can make shows nothing of the rule, whatever the asker has seen. A question that needs `change` can show some of it, before any answer is told. Example: someone is known to have seen p, and asks `change(p, q)`. Then p is 1. If p were 0, the answer would be 0 whatever q is, and it would not be a question.
- **This is exact, for any number of outputs:** a question shows nothing of the rule, whatever was seen, exactly when `other` alone can make it (`Ask.blind_iff`, in `../checks/Ask.lean`, checked by Lean). In the language's own count: when `build` needs no `change`.
- **If the need is known, a question shows more.** Session two in run 2 asked for one output, because its need then hung on that one alone. To one who knew the need, that question gives a relation between two outputs it had seen (`28-Need`). It wrote its need only in its own notes, so it did not show.
- **"It is free for me", put as an answer, shows the same as asking.** It is the same reading.

Before this: `Release.lean` for the measure; `only_xor`, that `other` is the only comparison; `affine_iff` (`minimum-recovery/composition/Contexts.lean`), a like result about what two contexts report. I did not find `blind_iff` itself in the collection. As mathematics it is small, and it may well be known outside.

## When can it stop

`Growth.lean` (`3-studies/computation/odd-routing/local-return`) has the base of this. It calls a board `Quiet` when no offer is left on it. It proves that a quiet board has all that could be settled (`saturated`), and that quiet is always reached (`progress`). But `Quiet` looks at the whole board. A side sees its own ports only. So: what must one side hear to know?

**1. To hear "I do not have it" is not enough.** A holds r. B holds how p and r compare. Ask both for p: both say free, and both are right. Together they have p (`29-Split`).

**2. What is enough: your question, turned by each thing you keep back.** Ask p, and also other(p, r), if you hold r and have not told it. More can come exactly when the other side has one of these versions (`Stop.enough`, in `../checks/Stop.lean`, for any number of things held). This is for questions and holdings that `other` alone can make.

**3. Each thing you keep back doubles the questions** (`Stop.count`). Keep back none: one question. Keep back three: eight. None can be left out: the other side may have that one and no other (`30-Versions`, `Stop.only_this`). Such questions show nothing of the rule (`26-Ask`). So there is a price on each side: tell, and ask once. Or keep it, and ask many times.

There is one more way. One question that needs `change`, "if what I hold is so, is p settled?", is enough by itself, for any question (`Stop.given`). But it says what you hold.

**4. For a question that needs `change`, "free" can be an answer.** A saw p, B saw r, and both know that. Are both 1? A says "free", so p is 1, and now B has it (`31-Hearing`). So after a "free" to such a question, look again. For a question that `other` alone makes, "free" changes nothing, and once is enough.

**5. With more than two sides, each must turn the question again and pass it on.** A holds r, B holds s, C holds how p, r and s compare. No two of them have p (`29-Split`).

**6. What no side can know from inside.** Another may hold the port and not have spoken, or may see something new later. The port looks the same (`32-Unheard`). So there is a point where there is **nothing more to do**. There is no point where it is **over**. That is in line with "there is no last step". To be quiet is a state that a side can know. To end is not in .obl: that comes from outside. What is left then is `memory.obl` and the open question, and it can go on from there.

`../running/stop.py` tries this with real processes, and found that my earlier ones stopped too soon. See `../running/README.md`.

I did not find `enough` in the collection. As mathematics it is a known kind of result (linear equations over two values).

## What can be let go

F22 has the base: two states are one state when nothing that can still come tells them apart. `Interface.lean` (v6, `core/Obelisk/Readings/Dynamics`) proves that this is the least a component must remember, that it holds inside any larger whole, and the exact point where an old memory is not enough any more (`extension_iff`). In .obl that is `compile` and `reuse` (`6-Private`). Here it is asked of a state with an open question, for questions that `other` alone can make.

**1. The law. Keep what you hold that `other` can make from your question and from what can still come. The rest can go.** **Proved in general** (Dec 26, `../checks/Keep.lean`), for facts made by `other`, when what can come is closed under `other`: keeping only that loses nothing, whatever comes (`Keep.safe`); and it is the least: two states with the question open, where it can still be had, are one state exactly when they keep the same (`Keep.exact`). The other classes: one that has the answer is never one with one that has not (`Keep.has_apart`), and all in which it can never be had are one (`Keep.never_one`). What must be kept can be how things compare, and not any one thing held (`42-KeepLaw`). Before the proof it was checked for all cases up to 3 outputs and many of 4 (`../checks/keep_checks.py`). Its two ends, proved before:

- **The question is open and anything can come: nothing can be let go** (`Stop.must_keep`, `33-Keep`). For each thing you hold there is an answer that settles your question only with that thing. In numbers: there are as many different states as there are open ones, and one more for all in which it is settled.
- **The question is settled: all but the answer can go** (`Stop.may_go`).

**2. That is so when what comes can be trusted.** If false things can come, and you want to refuse them, you must keep what they clash with, also after your question is settled (`34-Refuse`). In `Interface.lean` this is the point that a refusal is seen.

**3. To let go is not to erase, if it was put at a port.** What was told and what is left are together what was (`22-Kept`, `Conservation`). So what you have put at a port, or what the port and the rest give back, you can let go (`35-Put`). What was not put is erased. Then "erase nothing" (`19-Erase`) is broken.

**4. To pass on, nothing has to be kept.** Turn the question by what you saw yourself, and ask on. When the answer is there, turn it back by the same thing, and tell it (`36-PassOn`). A row has an answer together exactly when passing the question on in this way finds it (`Stop.carry`, for a row of any length, `Stop.back`). So the question does the carrying, and not the memory of those in between.

**5. This opens `25-Three`.** There: tell what you can, take no more than you need, the same end in every order: any two and not all three. That stands, if to take is to keep. But one can take a thing to pass it on, and not keep it. Then all three can be had: tell what you can, **keep** no more than you need, the same end in every order (`37-ThreeAgain`). `../running/stop.py` does it with real processes.

It has a price. The ports keep what no one else does, and more questions are asked.

As mathematics, 1 and 4 are of a known kind (least automata, linear equations over two values). I did not find them in the collection in this form.

## The whole network, and a limit

`../checks/Network.lean` takes `Conservation.lean` from one device to a whole network of states and ports. The acts are those the tool in `../running/sessions` allows: tell only what is forced; take only from a port you hold; keep only what is forced; let go only of what the rest of your state, with the ports you hold, gives back. Each state may have a limit.

- **Conservation for the whole** (`Network.conservation`). After any acts, in any order, the states and the ports together hold exactly what was there at the start: what each saw. No act adds a distinction to the whole, and none takes one away. So all learning is moving distinctions, from a state to a port and from a port to a state. `39-Whole` is a small case.
- **At the limit, to learn one must tell** (`Network.frozen`, `Network.stuck`). A state at its limit, of which nothing is given back by the rest of it with the ports it holds, can not change what it holds by any act at all. A take is allowed only of what it already forces, and a let-go is not allowed. Only telling changes that: what is told is then given back by a port, and may go (`Network.told_may_go`). `40-Stuck`, `38-Limit`.

So a limit and "erase nothing" together give a reason to tell that does not come from wanting to help: one who wants to go on learning must tell. Run 6 of `../running/sessions` checks conservation on the record of three real AI sessions: the whole held exactly the 6 directions they saw.

## Can a ring know that it is done?

Run 8 was a ring. No "free" was ever put there, as `Ring.no_first_free` says, and yet every question asked was answered. So the question was: can a ring know that it is done at all, with no names at the ports and no clock? `../checks/Done.lean` answers it.

- **No rule can tell** (`Done.cannot_tell`). A ring is the line of all holders, repeating (`Done.ring_is_line`). What one holder has after t rounds depends only on those within t of it (`Done.light_cone`). And for every ring and every t there is a larger ring that is the same within t of that holder, with a holder that has more, far away (`Done.larger_same`, `Done.larger_repeats`). So whatever a holder does with all it has heard, it does the same in both. If it says "done" in the first, it says so in the second too, and is wrong. This holds for every rule, and even with a shared clock. Without a clock it is only harder.
- **The least repair is one bit, and three things give it** (`41-Done`). The algorithm finds the least twin: the small ring and the large one. On the open cases the repair must be the question itself, done (`Boundary.lean`). Any one of these supplies it:
  - a known bound on how many hold the ring;
  - **one cut**, known to be the only one: a holder that answers without passing on;
  - a name on the question, known to be the only one, so that the one who asked knows its question when it comes back.
  Each is **one thing that is unique and known to be unique.** In a row the shape gives it: each end knows that it holds one port.
- **Nothing can make it** (`Done.all_alike`, `Done.none_picked`). Holders that start alike stay alike under one rule. So no rule can make one of them the cut and not the others. This is `24-NoPick` and `no_invariant_choice` again.

**So the end and the choice need the same thing.** A2 says that which act happens next can not be picked by any rule when nothing tells the candidates apart; it must be supplied. Now: that a ring is done can not be known by any rule when nothing tells its holders apart; it too must be supplied. Both need one broken symmetry from outside: a selection. In a row the shape breaks it. "There is no last step" (Billy, Dec 24) and "ports show no names" (`32-Unheard`) are then one fact seen twice: with no names, no ending can be known.

The mathematics is known in part: that holders with no names on a ring can not tell rings apart is Angluin's local view argument (1980). What is new here is the Obelisk reading: the same supplied thing that A2 needs for a choice is what an ending needs.

## Where amounts come from

Until now amounts entered .obl from outside: `port(u, v)` is handed its two numbers, as in `10-When`. The record had a way to get them: `3-studies/otherness/axiom-return-1220` (Dec 20) starts from one two-answer question and recovers the signed law, every rational direction and the cone. Its proofs need Mathlib, so here they were read, not run. `../checks/Amounts.lean` proves the chain again in Lean core, and `43-Amounts` asks the last step in .obl.

1. **The net count is forced.** Among readings of batches that add when batches are put together and cancel opposite answers, there is one: matches less mismatches (`Amounts.only_net`).
2. **The square comes from `other`.** Count `other` over every ordered pair of answers in a batch, the pair of an answer with itself included: it is the square of the net count. Over two batches it is the product (`Amounts.square`, `Amounts.cross_eq`).
3. **Pooled, it is never negative, and that is the cone.** For pooled batches, A D − B B is a sum of squares, one for each two batches. With t = A + D, x = 2B, z = A − D: t t − x x − z z = 4 (A D − B B) ≥ 0 (`Amounts.table_nonneg`, `Amounts.cone`). This is the cone of steps 13 and 18.
4. **The table is exactly what must be kept.** For any later probe (read u times one input and v times the other, then compare), the answer is u u A + 2 u v B + v v D (`Amounts.probe_eq`), and three probes give A, B, D back (`Amounts.three_probes`). So the table is the least record for these futures: F22 again, now with numbers. `43-Amounts` checks it with the compiler.
5. **The directions handed to `port` are built by counting.** With a swap and a sign only, two histories at a time give just the axes and diagonals. With three at a time, or with the first input put in both places, every direction comes (`../checks/amounts_checks.py`, the table of axiom-return section 4 again). The five that `10-When` was handed, (1,0), (0,1), (1,1), (1,−1), (2,1), are all built: (2,1) is (1,0) with the first count put in both places, added to (1,0).

**What is supplied** (the algorithm's step 2). Counting with repeats. That a reading adds and cancels: given that, the net count is forced. That every ordered pair is compared, the diagonal included: given that, the square is forced. That batches are pooled. That the futures are "probe, then compare": given that, the table is the least record. Numbers that are not fractions: no finite count gives them. Which direction is seen, and any time or energy: not given by any of this.

**Two sides at once** (`../checks/TwoSides.lean`, `44-TwoSides`). A joint history gives net counts at four joint inputs: the first side's input, then the second's. Pooled, the table has 10 numbers. The algorithm's step 7: test again after putting things together.

- **Probes made on each side alone see only 9 of the 10** (`TwoSides.loc_eq`). Weigh one side by u and the other by v, then compare: two entries of the table, 11 with 22 and 12 with 21, come only as their sum.
- **The least twin** (`TwoSides.twin_local`, `twin_joint`): pool 11+22 with 12−21, and pool 11−22 with 12+21. Every probe on each side alone gives the same for both. The joint probe 11+22 gives 4 and 0.
- **The repair is one number: both quarter turns at once**, J on each side (`TwoSides.nine_and_jj`). With nine probes on each side alone and that one, every joint probe is fixed.
- **Where it can come from, in .obl's own words.** On one side the quarter turn J squares to −1: it is a turn, and not a reading. `word` has one phase, i, for the whole word. With it, Y = i J squares to +1: it is a reading. And Y on each side is J on both turned by −1, because the two i of one word make one −1 (`44-TwoSides`, checked by the compiler). So with one shared i, the missing number is made from probes on each side.

**So counting alone gives amounts in which two sides can not be known from each side's own probes. One shared i is what makes them knowable, and `word` already has it.** In physics this is known as local tomography: quantum theory with real numbers lacks it, with complex numbers it has it (Wootters 1990; Hardy 2001). What is new here is where it sits in Obelisk: counting gives the real part, and the one phase of `word` is the one thing supplied to make two sides knowable from each side alone.

**The meeting and the sphere, rebuilt from counting** (`../checks/Meeting.lean`, 14 theorems, and `45-Meeting`). A meeting is one joint batch: net counts f(a, b), a for side 1 and b for side 2. What a side finds out alone is its own table: its probes, with the other side's answers counted at each of its inputs and added (`Meeting.side1_eq`). That reading is the one that no step of the other side can change (`Meeting.sovereign`). With these two definitions, the claims of steps 19, 20, 21 and 25 that were "known mathematics" become theorems about counts:

- **The link** f(0,0) f(1,1) − f(0,1) f(1,0) is held by the two together. **Each side's gap is the link squared, the same for both** (`same_gap`). Side 1's table gives side 2's whole and side 2's gap (`45-Meeting`).
- **The sphere:** with side 1's leans x = 2B, z = A − D, t = A + D, and y = 2 link: x x + y y + z z = t t (`sphere`). **The third axis y is both quarter turns at once**, the very number of `44-TwoSides` that probes on each side alone can miss.
- **Neither side alone finds the sign of y** (`hand_hidden`), nor both sides alone put together (`45-Meeting`). Probes made on each side and then compared do find it for one batch, though not for a pool (`45-Meeting`, `44-TwoSides`).
- **Sovereign:** side 1's own steps that can be undone change nothing side 2 finds out (`sovereign`). Its own quarter turn turns its sphere about the third axis: x and z change sign, y and t stay (`own_turn`).
- **Side by side means no link, and no link means side by side** (`beside`, `no_link_beside`, with no division: some whole multiple of f is a product).
- **The meeting:** `other` across the port makes the link u₀ u₁ (v₀ v₀ − v₁ v₁) from two sides side by side (`meeting_links`). If side 1 is forced, no link is made, and its answer crosses as a message (`forced_message`). Done twice, it undoes itself (`across_twice`).
- **Step 19:** where the two agree, each side has no lean, and all of t is on the third axis (`shared`).
- **Step 21, any number of partners:** a side's gap is the sum of its squared links with every two partner cases (`gap_is_links`). If the gap is 0, every link is 0: to be forced is to stand alone (`closed_is_unlinked`).
- **Only for one batch.** For a pool, the two sides' gaps can differ (`pooled_differ`). Step 20 says "when the two together are one table"; that is where it holds.

**Three sides, rebuilt from counting** (`../checks/Three.lean`, 14 theorems, and `46-Three`). One joint batch of three sides: net counts f(a, b, c). p12 is the lean of sides 1 and 2 on both quarter turns, added over side 3's two answers. T is side 1's gap with the pair parts taken out: T = gap1 − p12 p12 − p13 p13.

- **T is the same from every side** (`three_way`). Each side's gap and its two pair leans give it, and the pair leans alone do not (`46-Three`).
- **T is the discriminant of the link side 3 leaves.** Side 3 asks along (u, v); the link left between 1 and 2 is l0 u u + m u v + l1 v v (`link_after_asking`), and T = m m − 4 l0 l1 (`T_is_discriminant`, and the same from side 2, `T_is_discriminant'`). This is Cayley's hyperdeterminant of the batch.
- **T below zero: no direction of side 3 unlinks the other two** (`cannot_unlink`), along X and Z.
- **Side 3 asks along its third axis**, with the shared i: the link left has squared size p12 p12 + T (`after_third_question`). So **T is never below −p12 p12, nor below −p13 p13** (`three_floor`, `three_floor'`), and **the shares are settled**: true pair shares and a three-way share, none below zero, adding up to the gap (`shares_settled`).
- **The triangle:** gap3 ≤ gap1 + gap2 (`triangle`). It follows from the floor: gap1 + gap2 − gap3 = 2 p12 p12 + T. **A right angle at side 3 exactly when sides 1 and 2 are left unlinked, whatever side 3 asks** (`right_angle_iff`).
- **No side changes T by its own steps** (`alone_keeps_three`). **When two sides meet, the third keeps its gap** (`others_meet`).
- **The two ends**, one free answer on all three (p² = 0, T = 1, gap 1) and exactly one of three is yes (p² = 1, T = 0, gap 2), and **the state made of `change`**, with T = −16, gap 16 and true pair share 0 (`ends`). In it **both quarter turns are forced to −1 on every two sides: the agreed unit** (`agreed_unit`).

**Step 26, the frames.** Its first half is about charges, and is in .obl's own terms: `change` of a charge with itself, and its parity. Six mutually other charges whose swaps cancel can not be (`six_cannot`, in `../checks/Obl.lean`); `stop_checks.py` agrees for 1 to 8 wires. Its second half, for axes mixed from charges with amounts, is proved in Lean without Hurwitz's theorem (`../checks/MixedFrames.lean`; "No full frame from five wires on", below).

**Steps 22, 23 and 28, rebuilt from counting** (`../checks/Port.lean`, 11 theorems; `../checks/Groups.lean`, 10; `47-Compose`). The acts, as counts: `other` from one wire onto another relabels the joint inputs; a wire that asks Z keeps the part of the batch where it gave its reply; a wire that asks X adds its two parts, or takes their difference; two wires asked together weigh the batch along one of the four linked pairs.

- **Step 22, for any number of wires** (it was counted for 3 to 8). A port is one free answer on every wire. One wire asks Z: the rest are forced to its reply (`ask_Z_ends_port`). One wire asks X: the rest are still a port, or a port with a mark (`ask_X_keeps_port`, `ask_X_other_reply`). One more wire joins by one more `other` (`wire_joins`). With three wires or more, any two agree and hold no link (`two_agree`). A free answer can not be copied: `other` onto a blank wire gives the link p q, so two copies side by side only when the answer is forced (`no_copy`).
- **Step 23.** A-B linked with charge u and B-C with charge v; B asks its two wires together and finds w: A and C are linked with charge u + v + w, up to one sign, for all 64 cases (`links_compose`). The three force it, and no two of them do (`47-Compose`). Until w crosses, what A and C hold together is even (`no_link_without_the_message`). A free question crosses whole: side 2 holds it turned by u + w (`crosses_whole`), side 1 learns nothing, since each finding has the same weight (`finding_tells_nothing`), and side 2 turns back by the same charge (`carry_back`).
- **Step 24** is read from steps 20 to 23, as it says itself. With `Keep.lean` it has a law behind it now: keep what `other` can make from your question and from the meetings that can still come.
- **Step 28, for groups of two and three sides.** A group's number is p + qE. Two groups meet, reply +: one group with number z w (`groups_join`); reply −: z times w turned over, with the second's hands turned over (`groups_join_over`). Both replies have the same weight: every real step is one whole bit (`always_balanced`). Inside a group the meeting question is forced (`forced_inside`). A member that asks itself along w leaves with w, and the rest have Z times w turned over (`member_leaves`); what stayed times what left is Z again, up to size (`number_kept`). The turn of any one member is the turn of the whole (`one_turn`). The order of joining does not matter, though the two meetings share a side (`joining_order`), and three sides joined are one group with number z w v (`three_join`). A side's own question and its own meeting do not commute (`order_is_local`).
- **Step 28 for any number of sides** (`../checks/GroupsAll.lean`, 11 theorems of its 29; the other 18 are in "The shared i", "One launch and the i-group", "Two launches meet" and "Against the record"). A case of a group is a list of answers; its hands a list of +1 and −1; its amount Re(Z E^k), k the sum of the hands of the members that say yes. **The turn of any one member multiplies the whole group's number by E to its hand** (`one_turn`), whatever the size. From that: **two groups of any size meet and become one**, with Z W on all their wires for one reply and Z times W turned over, the second's hands turned over, for the other; which reply is which depends on whether the two members' hands agree; anything on the other wires is carried along (`groups_join`). **Two of the same group meet: the reply is forced** (`forced_inside`). **A member asks itself along w and leaves; the rest are one group** with Z times w turned over, or Z times w, by its hand (`member_leaves`). **All the quarter turns commute, so the order in which groups join never matters** (`joining_order`). **Every meeting is one whole bit:** when two sides that are not linked meet, whatever their amounts, the two replies weigh the same (`meeting_balanced`), and **so does a member leaving a group of two or more** (`leave_balanced`). These sums run over every case, by pairing each case with the one where one member's answer is swapped (`sum_flip`, `inner_turn`). `group_checks.py` still walks 840 random steps beside the full table, as a check of the code.

**How many axes** (steps 25 and 26; `../checks/Axes.lean`, 4 theorems; `../checks/axes_checks.py`; `48-Axes`). A question is a charge whose `change` with itself is 0; two are other when `change` between them is 1. `own_add` says how these go together: the own change of a sum is the two own changes and the change between them, added. So own change is a quadratic form, and `other` is its companion. The largest number of mutually other questions on n wires is then fixed by one classical invariant of that form, the Arf invariant.

- **Proved in Lean, for any number of wires.** For any `change` that obeys `own_add` (`Form`), and for the charges themselves: Obl.lean's `own` and `BB`, copied word for word, are such a form (`charges`). The own change of a sum of k mutually other questions is k (k − 1)/2, mod 2 (`q_total`). Mutually other questions that add up to nothing are 0 or 1 in number, mod 4 (`zero_sum_count`); and since each is other to all the rest but not to itself, their number is odd (`zero_sum_odd`). So it is 1 mod 4, or there are none (`zero_sum_one_mod_four`, `charges_zero_sum`). (`six_cannot` in Obl.lean is stronger for six: there only the swaps need to cancel.) And the step that drives the count: taking a pair off turns the own change of all the rest over (`step`, `step_other`, `charges_step`).
- **The rule.** Take the questions off in pairs. Their own changes go 0, 0, 1, 1, 0, 0, 1, 1, ..., so the Arf invariant of 2m mutually other questions is ⌊m/2⌋, mod 2. The n wires together have Arf invariant 0 and room 2n. Arf invariants add, and a space with Arf invariant 1 takes room at least 2. So 2m fit exactly when 2m ≤ 2n, and 2m ≤ 2n − 2 when ⌊m/2⌋ is odd. One more fits exactly when the 2m do and, if m is odd, there is room 2 to spare: it must be their sum, plus a charge at a right angle to all of them with own change m. This gives, for 1 to 16 wires: **2, 3, 5, 9, 10, 11, 13, 17, 18, 19, 21, 25, 26, 27, 29, 33.** It repeats every 4 wires with 8 more: the periodicity of Clifford algebras, here in two-valued terms.
- **The rule is proved, for every number of wires** (`../checks/AxisCount.lean`, `axis_count`; since Dec 28). On n ≥ 1 wires the largest set of mutually other questions has exactly rule n members, with Obl.lean's charges, `own` and `BB`, and no classical theorem assumed. No more: an even number of them is independent, so their subset sums are all different (`sums_inj`) and fit among the 4ⁿ charges (`fits`). When there are 2 n, their subset sums are all the charges (`fills`). The signs (−1)^own then add up to 2ⁿ over all charges (`G_allC`) and to 2ⁿ (−1)^⌊n/2⌋ over the subset sums (`FL_closed`), so n ≡ 0 or 1 mod 4 (`full_case`). That is the Arf invariant, computed rather than assumed (Arf, 1941). One more, odd, needs n even (`odd_case`); together, `bound`. That many: base sets on 1 to 4 wires (`base_Qs`), and for 4 more wires 8 more: the 8 of the 4-wire set on the new wires, and their sum beside every old question (`step_Qs`, `construct_Qs`).
- **Checked by complete search** (`axes_checks.py`): 1 to 4 wires exactly, over every set. For 5 wires: turns (F18), which keep own change and `other`, carry every mutually other pair onto X and Z of the first wire, checked by orbit; then every set containing those two is searched. The rule is right in every case: 2, 3, 5, 9, 10. For 6 wires the same way gives 11, as the rule says (run once, 4 minutes, `axes_checks_6.log`). So step 26's "most found" 10, 11, 13, 17 for 5 to 8 wires are the exact largest, now proved (`axis_count`).
- **Full frames.** For 1 to 4 wires a largest set is full: the squares of the leans add up to t t for every state, checked as exact polynomials (`axes_checks.py`). These are the four Hopf maps, on 2, 4, 8 and 16 amounts. From 5 wires on the largest set (10, then 11, 13, ...) is far below the 2ⁿ⁻¹ + 1 a full frame needs, so there is none: for charges this is now exact, for every number of wires. `48-Axes` checks with the compiler that the five axes on three wires and the nine on four are questions and every two are other.

**No full frame from five wires on, even with mixed axes** (the mixed half of step 26; `../checks/MixedFrames.lean`; `../checks/mixed_checks.py`). An axis may be mixed from charges with amounts: any real symmetric table A with A A = 1, the plain table. A frame: two or more such axes, every two other (A B = − B A). (One axis alone is full only if it is the plain table, ± 1, which is not a question.) Full: for every state f, the squares of the leans add up: Σ (fᵀ Aᵢ f)² = (fᵀ f)². Hurwitz's theorem is not needed. The proof, in two steps:

1. **Fullness fixes the number of axes.** For any symmetric M with D rows, let S1 be the sum of (fᵀ M f)² over the D single inputs f, and S2 the same over the sum and the difference of every two of them. Expanding gives 2 (tr M · tr M + 2 tr(M M)) = S2 + 2 (4 − D) S1. Apply this to each axis and to the plain table: if the frame is full, the right sides add up, so the left sides do too: Σ (tr Aᵢ tr Aᵢ + 2 tr(Aᵢ Aᵢ)) = D D + 2 D. An axis other to another has trace 0 (tr A = tr(B A B) = − tr A), and tr(A A) = D. So 2 D k = D D + 2 D: **a full frame on n wires has exactly 2ⁿ⁻¹ + 1 axes**, D = 2ⁿ.
2. **Mutually other axes can not be too many for their room.** For k of them, take the products over the subsets of the first k − 1. Each product but the plain one has trace 0: if it has an even number of factors, one of its own factors turns it round; if odd, the k-th axis does. So any two different products P, P' are at right angles under the trace, tr(Pᵀ P') = 0, and each has tr(Pᵀ P) = D. For any table X, 0 ≤ size of (X − Σ (tr(Xᵀ P)/D) P) = tr(Xᵀ X) − Σ tr(Xᵀ P)²/D (Bessel's inequality, two lines of algebra). Take X each single entry in turn and add: the right side gives D D − 2ᵏ⁻¹. So **2ᵏ⁻¹ ≤ D D**.

Together: 2^(2ⁿ⁻¹) ≤ 4ⁿ. That holds for n = 1 to 4 (for 4 wires exactly, 256 = 256) and fails from 5 on. `mixed_checks.py` checks each step on actual tables: the identity of step 1 on 160 symmetric tables at random; on the frames of 1 to 4 wires, that they are full (as exact polynomials), the count of step 1, and the right angles of step 2. **Proved in Lean** (`../checks/MixedFrames.lean`, core Lean without libraries, no gaps), over any ordered commutative ring, so for the real numbers, and for the fractions that counting gives. Tables of any size D are built from finite sums. Step 1 is `frame_count`: fullness, read at the single inputs and at the sum and difference of every two (`lean_single`, `lean_pair`), with tr A = 0 (`tr_zero`), gives 2 k = D + 2. Step 2 is `frame_room`: every product of axes is ± the product of its normal form, the sorted list of the axes that occur an odd number of times (`normalize`); a product other than the plain table has no trace (`tr_prodL_zero`); so the products over different subsets are at right angles, each of size D (`ortho`); and Bessel's inequality, entry by entry (`bessel_entry`), gives 2^(k−1) ≤ D D. Together: `no_full_frame`, for every n ≥ 5. The hypotheses can be met: X and Z on one wire are a full frame (`one_wire_frame`). `mixed_checks.py` still checks each step on the actual frames of 1 to 4 wires.

**So steps 19 to 28 stand, all of them.** Every claim there is a theorem about counts or charges in Lean. Since Dec 28 that includes the mixed half of step 26 (`MixedFrames.lean`), the axis count for every number of wires (`AxisCount.lean`), and, in step 25, the least link side 3 can leave (next paragraph). That one i is shared by every site is in `word` as given; the sections after it take it up.

**The least link side 3 can leave** (step 25; `../checks/LeastLink.lean`, 8 theorems; `../checks/wootters_cross.py`). The claim: whatever side 3 asks, the link it leaves between sides 1 and 2, added over its two replies, is at least the square root of the true pair share, and some question leaves exactly that. Done by the Obelisk algorithm:

- **Formulate.** The state is the eight counted amounts of three sides. Side 3 asks along a direction (u, v), with u and v possibly on the third axis (they may carry the shared i). The two replies leave the links L₁ = l₀u² + m·uv + l₁v² and L₂ = l₀v² − m·uv + l₁u² (up to turning over). These are the links of side 3's two reply tables, built from the counts (`reply_links`; Three.lean, `link_after_asking`, for real u and v).
- **Strip what is supplied.** The third axis needs the shared i, which is one supplied i-group (above). Without it, the questions are real.
- **The hidden pair.** With d = l₀ − l₁, the table B = [[d, m], [m, −d]] has B·B = (p² + T)·1. So let β be the size of l₀ − l₁ + i·m: β β = p² + T (Three.lean, `after_third_question`). In terms of a = zᵀz and b = zᵀBz, 2L₁ = p·a + b and 2L₂ = p·a − b. The sphere of step 25 comes back for side 3's question (`sphere_id`), and it gives the two sizes β N ± h, which add up to 2βN (`chain`).
- **Force: no question leaves less** (`least_bound`). |L₁| + |L₂| ≥ min(|p|, β) · N, where N is the size of the question, for every question. Proof: the triangle inequality, twice (`tri_ineq`).
- **Covers: the least is reached.** Along one axis of B there is a real question that leaves exactly |p| N (`eigen_exists`, `reach_real`), and a question on the third axis that leaves exactly β N (`reach_third`). With T ≥ 0, β ≥ |p|, and a real question reaches the least. With T < 0, β < |p|, and only a question on the third axis does.
- **Without the third axis** (`least_real`). Real questions leave at least |p| N, since the two links add up to p N.

**Result: proved, for any amounts.** The least link side 3 can leave is min(|p|, √(p² + T)), and its square is the true pair share of the table above: p² when T ≥ 0, p² + T when T < 0. The proof is over any ordered commutative ring, so for the real numbers too, with the square roots given as numbers whose squares are named. It is checked in Lean without libraries. In known terms, this is half of Wootters' concurrence of sides 1 and 2 (Wootters, Phys. Rev. Lett. 80, 2245, 1998), times the size of the state: on 3,000 random states the two agree to 1.3 × 10⁻⁷, rounding only (`wootters_cross.py`). Here it comes out elementary, from the counts and one triangle inequality.

**The shared i** (`../checks/GroupsAll.lean`, 6 theorems; `../checks/shared_i_checks.py`; `49-SharedI`). `word` gives every site one i at once: Y = i J, so Y Y = − J J on any two sites. What counting gives:

- **One wire has no local Y and no local i** (`no_local_y`, `no_local_i`). A table that is other to both X and Z is a multiple of J. Its square is − b b, never a positive multiple of the plain table, so it is not a question. A table that keeps both is a multiple of the plain table, and its square is never a negative multiple of it. (Proved for integer tables and any scale, so for fractions too.) (Proved for one wire. For more wires it is the same: a table that keeps every table is a multiple of the plain one.) So a site's i needs a wire that none of its questions touches: its **i-wire**. Its Y is then J on the i-wire times J on the main wire, up to sign (the check scripts read Y as − J′J; in Y Y the signs cancel). That is a question, other to X and Z of the main wire, and it keeps everything of the other sites (`49-SharedI`).
- **The word relation comes from a meeting** (`kept_same_hand`, `y_relation`). The kept reply of a meeting of two i-wires is the part where their quarter turns agree. There, Y Y = − J J on the main wires, for any amounts. The other reply gives Y Y = + J J (`y_relation_hand`, for either hand): the same i, read as − i on one site, a relabel of that site's Y.
- **In a group there is one i** (`one_i`). Every member's quarter turn is one and the same, up to its hand. So when the i-wires of all sites are in one group, all sites share one i. A group's state is one number, two amounts, whatever its size: one wire's worth, spread over all the sites.
- **This gives every count of `word`** (`shared_i_checks.py`). For 1 to 3 sites and all words, complex amounts give exactly the counts of real amounts with the i-wires in one group of the same hand (times 2ⁿ⁻¹), or with one i-wire for all (exactly). The one-wire form is the theorem of McKague, Mosca and Gisin (Phys. Rev. Lett. 102, 020505, 2009): n wires with complex amounts are n + 1 wires with real amounts. With an i-wire of the opposite hand, every count is the one with that site's Y read with the other sign. For linked amounts some counts then differ.
- **Unmet, the relative hand is an even bit** (`unmet_is_mix`, with `meeting_balanced`). Two sides that have not met are the sum of the two replies of a meeting, and the two weigh the same. So no rule can predict which hand two unmet i-wires share. For sites that are not linked it changes no count: each site with its own i-wire, never met, gives every count exactly (`shared_i_checks.py`). The relative hand matters only where amounts are linked, and there it is the reply of a meeting.

(A note on form. The theorems for sides that are not linked, `meeting_balanced`, `unmet_is_mix` and `alone_after_meeting`, use the product A(x) B(y) on two lists of cases. The others use one list of all wires. They are the same state when the cases of all wires are the list x followed by y; that step is not written out in Lean.)

**Result: reduced, not derived for all.** Inside every group, one i is a theorem. The i of all sites is one i when all the i-wires are in one group, whether supplied at the launch or made by past meetings of their i-wires (`y_relation_hand`; the other direction, from `word`'s relation back to one group, is not proved here). Nothing in counting forces that for sites whose i-wires never met: it is one supplied group, one wire's worth. That is the least repair: with no i-wire there is no local Y at all. Renou and others (Nature 600, 2021) showed that real amounts from sources that never met predict differently from complex amounts, and experiments in 2022 favoured the complex ones. In these terms, the one i-group spans even sources that never met in any other way. In .obl, `word` belongs to one expression, one launch. Whether one launch gives one i-group is the next section.

**One launch and the i-group** (`../checks/GroupsAll.lean`, 4 more theorems; `../checks/launch_checks.py`). In the record an expression is one launch: "The launch is already the instantiation" (Dec 20), and its present state gives what follows. So the test is: does every state that one launch can reach have its i-wires in one group?

- **Once one group, always one** (`i_group_kept`). Every step of `word` keeps the kept reply of the i-wires' meeting: J on any wire, so every Y; X and Z on the main wires; and asking a question and keeping a reply. `49-SharedI` shows the same in words: the i-wires' meeting is not other to any question of either site.
- **An applied step never changes the weight of either hand** (`hand_weight_kept`): J on any wire, the i-wires too, so every Y; X and Z on the main wires. Also checked on 200 random steps (`launch_checks.py`).
- **The plain launch has no hand** (`plain_no_hand`). With every wire at its first answer, the two replies of the i-wires' meeting weigh the same, and neither is empty.
- **Asking Y Y is a meeting of the i-wires** (`yy_is_meeting`). Where the main wires are linked with J J = t (t = 1 or − 1), keeping the reply − t of Y Y is exactly the kept reply of the i-wires' meeting. Asking XX and ZZ and keeping + 1 gives t = 1 (`xx_zz_link`), so there the kept reply is Y Y = − 1, as in the run below.
- **The run** (`launch_checks.py`, exact). Launch, link the main wires by asking XX and ZZ, then ask Y Y. `word` says the reply is forced: −1. A launch with its i-wires in one group gives −1 every time. The plain launch gives +1 and −1 at even odds. After that one reply, its i-wires are of one hand for good. With −1, every later count is that of one i. With +1, every later count is that of the opposite reading of site 2.

**Result: refuted as a consequence, reduced to one supply.** One launch does not give one i-group: the plain launch has none, and no applied step makes one. Once a launch has one, it keeps it for its whole run. So what `word` needs from a launch is exactly this: the launch starts with its i-wires in one group. That is one wire's worth, supplied once, at the instantiation. It is the least that works for the plain launch: without it, the first Y Y across linked sites is a fresh even bit where `word` says it is forced, and `word`'s identity Y Y = − X X Z Z fails on the counts (`launch_checks.py`). In the record's words the launch is the instantiation; this is what the instantiation of `word` must include. Two launches each keep their own i-group. When they meet across linked wires, their relative hand is the reply of that meeting (`unmet_is_mix`, `launches_join`).

**Two launches meet** (`../checks/GroupsAll.lean`, 4 more theorems; `../checks/two_launches_checks.py`). Two launches, each with its own i-group, and any amounts.

- **Within a hand, two turns are one turn** (`turn_swap`). Where J p J q = s, J q = − s J p, for any amounts. This is `one_i`, beyond groups.
- **A meeting keeps every hand already there** (`hand_kept_by_meet`), whatever is met and whichever reply is kept. So each launch keeps its own i-group through the meeting.
- **One meeting joins the whole of both i-groups** (`launches_join`). If one i-wire of A meets one of B with reply s, every i-wire of A and every i-wire of B get the hand s_A s_B s. With one i in each launch, the kept reply gives one i for both launches. The other reply gives one group too, with B reading it as − i.
- **Hands compose around meetings** (`hands_compose`). After A meets B and B meets C, the hand of A and C is already fixed. The meeting that closes a cycle is forced.
- **The run** (`two_launches_checks.py`, exact). Launch A has two sites, linked amounts at random, and its own i-group; launch B has one site and its own i-wire. Before they meet, the meeting of their i-wires is even, 1/2 and 1/2, and all 64 words follow one i, as they must for launches that are not linked. Then they link through `word`: ask XX and ZZ on A1 and B, then Y Y. `word` says Y Y is forced. Here Y Y gives − 1 with odds 3/4 and + 1 with odds 1/4. These are exactly the weights, after the same linking, of B as it is (3/4) and of B turned over (1/4; its amounts with the opposite i, its Y read with the other sign): keeping a reply moved the weights, and only applied steps keep them. The same holds on 20 more pairs at random. After Y Y gives −1, the i-wires of A and B are all of one hand, A2's too, though it took no part, and all 64 words follow one i. After +1 they are all of the opposite hand, and all 64 words follow one i with B turned over. Three launches that meet in a cycle: the third meeting is forced, both ways. A launch turned over changes none of its own counts.

**Result: yes, two launches that meet join their i-groups into one.** One meeting of one i-wire from each is enough, for every member of both, and no later meeting can contradict it. The meeting does not fix in advance which way B reads the shared i. Before any link, that is an even bit; after links made by keeping replies, its odds are the weights of B as it is and B turned over. Either way the result is one i for both. B turned over is a relabel that no count of B alone can see, just as the sign of a link is hidden from each side alone (`hand_hidden`, Meeting.lean). So one i for all holds for every set of launches joined by meetings, and the hand is the record of the meeting.

**Against the record** (`../checks/GroupsAll.lean`, `alone_after_meeting`; `../checks/record_meeting_checks.py`). The record states the meeting of independently continuing expressions on Dec 20 (`1-obl-language/20261222-repo-obelisk-obl-foundations`, `conversation/main.md`, turns 7158 and 7204; its README, section 3). Each statement, and what the two-launch result gives:

| The record | The test | Result |
|---|---|---|
| "One launch. One expression. One sovereign unit." "Two independently continuing agents interacting: two expressions." | Each launch keeps its own i-group through any meeting (`hand_kept_by_meet`). | Holds. |
| "Two meet. Two change. Two remain two." "Sharing an answer does not merge those histories." | After the meeting of their i-wires, what each launch holds alone is its own table plus that table turned by its own i (`alone_after_meeting`, `alone_after_meeting_B`). Every question of a launch keeps its own i (`J_comm`, `J_X_comm`, `J_Z_comm`), so no count of either alone changes. Checked on 20 pairs at random. | Holds. This meeting changes only what lies between them. A meeting of main wires changes each alone: in 20 of 20 pairs at random. So "two change" is true of the pair at every meeting, and of each alone at some. |
| "No expression needs access to another expression's private state." "...never ... leaked or read by any other agent." | The reply is an even bit whatever the private amounts (`meeting_balanced`), so it tells neither anything about the other. After they join, nothing A does alone, applied or asked, changes any count of B alone: checked exactly on 10 joined states at random, where B's own counts are not trivial, with a step on B as a control that is caught every time. This is the usual no-signalling; it is not proved here in Lean. | Holds, on the checks. |
| The Markov condition: the configuration is Z = (s₁, ..., sₙ, W, J): private states, wiring not recoverable from them, and junction state. "For richer fusion channels, named ports and coherent phases, further information can become indispensable." | The two replies leave the same A alone and the same B alone. Yet after linking, the next Y Y is forced −1 after one and +1 after the other. | The hand is not in any private state. It is in W or J; the test does not tell which. This is the record's "coherent phase" information, now measured: |
| How much? | Launches meeting along a tree: every other pair is then forced, with the hand σ_X σ_Y (`hands_compose`). Checked for 4 and 5 launches. | **One sign per launch, up to one sign for all: N − 1 sign bits once all N launches are joined (N − c for c separate groups), however many meetings follow.** When the odds are uneven, the information is less. |
| "In the two-port model, sharing exactly one port is symmetric. An ordered wire supplies an orientation." | The meeting of i-wires is the same both ways round; that is automatic, since the J's commute (`J_comm`). Turning every launch over at once changes no count: checked on 10 states at random, all 64 words. | Holds. The meeting fixes only the relative hand. Which way is i is not in any count; it needs a supplied orientation, as the record says of an ordered wire. |

**Result: consistent, and one gap filled.** The two-launch result breaks none of the record's statements about the meeting of independently continuing expressions. It adds a measure of what the record had left open: the coherent phase between launches is in W or J, not in any private state, and it is N − 1 sign bits once N launches are joined.

**The Markov claim for wiring** (`../checks/Wiring.lean`, 6 theorems of its 10; `../checks/wiring_checks.py`). The record, Dec 20 (turn 7204, sections VIII and IX), on expressions as pairs of ports: (1) the star A = {a, b}, B = {b, c}, C = {b, d} and the triangle, with C = {a, c} instead, have the same pairwise comparisons and meetings, but after the same turn T_A(B), B and C meet in the triangle and not in the star, so pairwise bits are not Markov; (2) a turn is a column addition, so G' = Eᵀ G E and K' = E⁻¹ K, where G is the table of odd overlaps and K the sets of expressions that cancel at every port; (3) G and K together fix the wiring up to renaming of ports, and the readings after single turns recover it too ("potentially requiring multiple trials from identical preparations"); (4) a table of counts for 2, 3 and 4 expressions. Each tested:

- **The witness** (`same_pairwise`, `not_markov`, `kernel_differs`). Exactly as the record says. In the triangle A + B + C cancels at every port; in the star it does not.
- **The update law** (`turn_updates_G`, for any number of ports; `turn_twice`). β(T_a x, z) = β(x, z) + β(a, x) β(a, z): that is G' = Eᵀ G E, entry by entry. K' = E⁻¹ K follows from M' = M E in one line. `wiring_checks.py` runs both on all 36,770 (wiring, turn) cases of 2 to 5 expressions; that is a consistency check of the code, since it holds for any column addition.
- **The counts, reproduced and extended** (`wiring_checks.py`; 6 expressions in `wiring_checks_6.log`):

| Expressions | Parity alone | Meeting and parity | One turn and another reading | G and K | Wiring classes |
|---:|---:|---:|---:|---:|---:|
| 2 | 2 | 3 | 3 | 3 | 3 |
| 3 | 8 | 15 | 16 | 16 | 16 |
| 4 | 64 | 123 | 139 | 139 | 139 |
| 5 | 1,024 | 1,560 | 1,750 | 1,750 | 1,750 |
| 6 | 21,671 | 27,218 | 29,388 | 29,388 | 29,388 |

  The first three rows are the record's, number for number. The count of classes is exact: the canonical form only renames ports, so it never joins two wirings, and G with K takes as many values as there are classes, so it never splits one.
- **Stronger than the record's witness.** For 3, 4 and 5 expressions, every pairwise state shared by two or more wirings (1, 16 and 190 of them) has some single turn that gives two of its wirings different readings. So pairwise bits fail Markov every time they are ambiguous.
- **What it is in known terms.** Expressions are edges of a graph whose points are ports. Meeting and parity of every pair is its line graph, with parallel edges marked; K is its cycle space. The star and the triangle are exactly the exception in Whitney's theorem (1932): a connected graph is fixed by its line graph, except that the triangle and the three-pointed star have the same one. K tells them apart, because a triangle is a cycle and a star is not.

**Result: the record's Markov claim holds, every part.** It also holds further than the record checked: G and K fix the wiring for up to 6 expressions (29,388 classes), and so do the readings after single turns. For any number of expressions it is proved next. Compare the shared i: there a cycle of meetings is forced (`hands_compose`), so pairwise hands are complete, N − 1 bits. In wiring, a cycle (the triangle) is exactly what pairwise bits cannot see.

**G and K fix the wiring, for any number** (`../checks/WiringAll.lean`, the whole proof; `../checks/Wiring.lean`, 4 more theorems; `../checks/wiring_any_checks.py`). A wiring up to renaming of ports is the same thing as its **stars**, counted with repeats: for each port, the set of expressions at it. (Two ports can have the same star: a pair of parallel expressions that meets nothing else.) From the stars, make one port for each star, with its repeats, and join each expression to the two ports whose stars hold it; renaming ports does not change the stars. So it is enough to rebuild the stars from G and K. The proof:

1. **Exact overlaps** (`pair_in_K`). Two expressions share both ports exactly when the pair is in K. Otherwise G says whether they share one port or none.
2. **The star test** (`star_test`, `parallel_in_star`). Let i and j share exactly one port b. An expression k that meets both holds b, unless i, j and k cancel; then k is the third side of a triangle. An expression parallel to i or j holds b, and one that misses i or j does not. So the star of b is i, j and every k that meets both and is not a triangle with them. All of this is read from G and K.
3. **Every port with two different neighbours is found.** If the expressions at b go to two different ports, two of them share exactly b, and step 2 gives its star. Two such ports never have the same star: every expression at one would hold the other.
4. **The rest.** A port whose expressions all go to one other port has as its star the class of expressions parallel to them. Each such class has two end ports, and step 3 found c of them (c is how many stars from step 3 hold the class). Each of the other 2 − c has the class as its star.

So G and K fix the stars, and so the wiring, for any number of expressions. K is used only for its pairs and triples. **The readings after single turns do the same** (`turn_test`): after T_i(j), the new j meets k 0 times if k holds b, and 2 times if they form a triangle. Each such turn is done separately, from the same starting wiring.

**The whole proof is machine-checked** (`WiringAll.lean`, Lean 4.36 without libraries, no gaps). Ports are any natural numbers and n is any number. Its parts:

- **Every star is found again** (`star_found`): for each port of one wiring, the other has a port with the same star. This is steps 2 to 4.
- **A star of two ports is a star of two ports again** (`double_found`), and **no star has three ports** (`no_three`).
- **The renaming** (`determined`). From these, a port map φ is built: each port goes to the end of its first expression, in the other wiring, that has the same star. When both ends have it, first end goes to first end. φ is one to one on the used ports and onto the used ports of the other wiring, and it carries every expression to the same expression. The hypotheses are only these: the same overlaps for every pair, and the same cancelling for every triple that meets pairwise once.
- **The record's two forms** (`from_G_K`, `from_turns`). The same G (off the diagonal) with the same K on sets of two and three gives those hypotheses. So do the same readings now with the same reading after each single turn T_i(j), each from the same starting wiring.

The construction itself also runs in `wiring_any_checks.py`. From G and K alone, and from one-turn readings alone, it rebuilds the true stars on every wiring of 1 to 5 expressions, and on 2,000 random wirings of up to 40 expressions on up to 30 ports, with the ports renamed at random (1,361 of them with parallel expressions).

**Result: proved for any number of expressions, and checked by machine.** It is a form of Whitney's theorem for named expressions: pairwise meetings fix the wiring except at triangles, and K, or one turn, tells a triangle from a star.

## Which port next

This was the last open part of A2. The collection had the pieces, proved. `23-Next` and `24-NoPick` ask them in .obl.

**When something is still needed.** The theorem `selection`: a choice can be made from what you hold exactly when, for each state you can be in, one act does in every case that fits.

- **One asking left, and only one port will do: the next port is forced.** It is the port that gives what is still needed. It is not the port that splits the cases most evenly.
- **More askings left:** the order does not matter. After each answer the state says if anything is still needed.
- **No port will do in every case:** then something is missing from the state, and what is missing can be named exactly. With it, each state has its own port.
- **Two ports will both do:** then they say the same thing, or the same thing turned over. The tie is only in name.

**When nothing is needed.** Then no rule can prefer one act. The target itself, acting, exchanges the candidates and keeps every comparison. So whatever can act comes in pairs, and never alone. This is the bare frame, and there every pair that is other acts (Billy, Dec 24).

**So A2, for the logic, comes to this.** What is still needed picks the port. Nothing needed, nothing picked. No selector stands anywhere. The one thing that .obl does not give is the need itself. It belongs to a formulation (F12): it is the question that the expression has.

## When both are free: does it ever have to be settled?

No. `16-Tie` left one open bit: which of the two acted. The Dec 21 rule is to keep all that fits, together. Follow that, and nothing ever has to pick.

**1. The bit is settled for whoever meets it, and only for them.** (`17-Both`)

- A third that was other to a or to b can find out. When it meets them, the bit is forced, for it.
- For one that has not met them the bit is still free, at the same time. The two do not clash, because force is always asked of a record.
- One that is silent to both can never find out. For it there is no difference at all.
- Some things are the same in both cases and need no choice: the new line, and that the two are still two and still other.

**2. The two cases must be kept together, not one by one.** Two others can each find either answer. They can never find different ones, though nothing was picked. Two separate open bits could disagree. The Dec 21 text gives the same warning.

**3. What is kept does not grow without end.** (`18-Repeat`) Let the same two meet again and again, both free each time. After n meetings there are 2ⁿ histories. The states to keep are 2, then 3, then 3, and it stays 3.

- Different histories end in the same state. Who acted first is then gone, and no later question can bring it back.
- What a state still says about the past is one thing: if the number of meetings was odd.

With more lines the number is larger, and still has an end: 96 for three lines, 3,000 for four. These are all the ways the lines can join the ports with no loop. (`both_checks.py`, in plain code.) It grows fast with the number of lines, and not with the number of meetings.

**4. The next set follows from the present one.** Keeping all that fits, step by step, gives the same as following every history. (500 of 500 random plans, in plain code.) So what is kept is itself a state, and what comes next is determined, though no single case is.

**So with both free, "which one happened" is not a question that has one answer for all.** It has an answer for each record. This is my reading of the programs. They show that nothing needs to pick. With decision 3 above, in the bare frame nothing does.

**The main one is `6-Private`.** It asks F22 directly: which states can no future tell apart? There are 16 states: 4 at the meeting, times 4 inside.

- With any acts at the meeting, and any acts inside, `compile` leaves **4**. They are is, isn't, both and neither at the meeting. The inside never shows. Nobody had to say it is private.
- Allow one act that is other to both, and `compile` leaves all **16**. The inside now matters to the other, and the old record is refused by `reuse`.

So a port to the inside is an act that is other to both. What must be kept depends on which acts are possible. My guess for the first number was 3. The compiler refused it.

**In `5-Port`, the difference is in the receipt, not in a claim.** Lines through one port with their other ends at 1 and 3, and at 5 and 7, leave lines of the same size (4). 1 and 5 leave 16. That is the difference, squared.

## Which states are pairings

Step 29 put in that the state is a pairing of ends: each end has one partner. Step 31's law decides when it is one (`../checks/Pairing.lean`, 19 theorems; `../checks/Halves.lean`, 10 theorems; `../checks/pairing_checks.py`; `50-Pairing`). The law is: ask c; keep every forced charge silent to c; add c.

**Which states.** Step 32's rule, that two sets of ends are other exactly when they share an odd number of ends, holds when one of the two is on an even number of ends. Two single ends are other but share none. Lines and their fusions are always on an even number of ends. So the theorems here are about the full states whose charges are all even. Those are exactly the full states that force the fusion of all ends. With all charges there are more full states, and some force a single end (counts below).

- **Lines make a pairing, from anywhere** (`pairing_from_lines`). From any such full state, ask the N lines of a pairing (end i with end N + i), one by one. The state is then that pairing. The law gives this for any full set of questions that are silent to each other (`reached`), and the law keeps a state full (`ask_full`). Proved for any number of ends. A pairing can also be reached by asking questions on more ends.
- **Lines keep it.** In a pairing, ask a line between unlike ends. The state is a pairing again, with partners changed (step 29). Checked on every pairing of 4 + 4 ends and every such line.
- **A forced line lies inside or outside every forced charge** (`line_inside`). In a state of questions a line is always between unlike ends. So a forced question on exterior ends only leaves each of those ends with no partner (`no_partner`; the same holds for interior ends by symmetry, not proved). Proved for any number of ends.
- **Fullness alone does not make a pairing** (`S8_full`, `S8_no_line`, `comb_questions`). On 4 + 4 ends, four questions, each on four ends, are silent to each other and leave no room. The first is a Y of step 29: the four exterior ends. Every line is other to one of the four. So the state they force has no line at all, and every line is exactly one whole bit. It is reached by asking the four, from any such full state (`S8_reached`). On real amounts too: after the four, all 16 charges of the state are forced and all 16 lines between unlike ends are exactly balanced (20 random starts).
- **In .obl** (`50-Pairing`, 112 claims, by the compiler): the eight ends as words on four wires and their two kinds; the four questions; that every two of them are silent; and each of the 28 lines, a question between unlike ends and a turn between like ends, with one of the four it is other to.
- **Counted** (`pairing_checks.py`). Full states whose charges are all even, on N + N ends: 1, 2 and 6 for N = 1, 2 and 3, all of them pairings. For N = 4: 30, of which 24 are pairings and 6 have no line, none in between. Among these, a state has no line exactly when it forces the Y on the four exterior ends, and exactly when it forces the Y on the four interior ends. With all charges, and true otherness, there are 2, 6, 30 and 270 full states of questions (3, 15, 135 and 2,295 full states in all). For N = 4 they force 0, 1, 3 or 4 lines (54, 96, 96 and 24 states).

**The other full states** (`two_kinds`, `ask_allEnds`, `pairing_kind`, with true otherness). The fusion of all ends is a question, other exactly to the charges on an odd number of ends (`allEnds_reads`). So a full state either forces it, and then all its charges are even, or it leaves it free, and then exactly half its charges are odd. Asking that one question brings any full state to the pairing kind. The states of the pairing kind are exactly the full states that force it (`pairing_kind`), so the results above are about them. A full state of questions of the other kind is fixed by its even half (`other_kind_by_even`, using that the own change on ends adds up through otherness, `own_add`, and that the fusion of all ends is a question, `allEnds_question`). Its even half, with the fusion of all ends, is the state of the pairing kind it is brought to (`other_kind_reading`), and leaves that fusion out.

**The states of questions of the other kind, counted** (`../checks/Halves.lean`). Take a full state of questions F of the pairing kind. A half of F is what an additive reading of F, reading the fusion of all ends as 1, reads as 0. Every half extends (`every_half_extends`): every such reading is cut out by a charge (`cut_by_charge`), and asking that charge, or it with the fusion of all ends, whichever is a question, gives a full state of questions of the other kind with that even half. Asking the fusion of all ends in it gives F back (`ask_back`). And every state of questions of the other kind over F comes from such a reading (`other_kind_reading`). A full state on 2N ends holds exactly N independent charges (`full_count_ends`); a reading of F is fixed by its values on them, every list of values gives one, and exactly 2^(N−1) of the lists read the fusion of all ends as 1 (`halves_count`, `half_of_values`). Together (`other_kind_count`): over each full state of questions of the pairing kind, the full states of questions of the other kind are one to one with those lists, so there are exactly 2^(N−1) of them, for every N. Counted too, state by state, for N = 1 to 4 (`pairing_checks.py`). "Of questions" is needed. With all full states, each even half has two states of the other kind over it: for N = 1, the states forcing end 0 and end 1 both have even half {0}, and only the first is of questions. Over a full state of the pairing kind that is not all questions there is no state of questions of the other kind (`over_questions`). The count needs N ≥ 1.

**What Y costs, exactly** (`../checks/SpentLines.lean`, 6 theorems; `../checks/spent_checks.py`). Step 29 asks Y, on two ends of each side, with no meeting question: two lines across are spent, and each side asks one question on its two Y-ends and its two spent ends. For any full state that forces both lines and leaves Y free: the two questions force Y (`protocol_forces_Y`), and the state they leave is the state of asking Y directly, turned by one charge, side 1's question plus the first line (`protocol_is_turned`). So the states differ by one charge among those that make them (half their charges are shared): side 1's question is forced where the first line was. That is the turn left tied to the spent ports. Asking one spent line again clears it, exactly (`clear_by_line`). No single turn on one side's ends alone does, of any parity (`turn_needs`, `one_side_cannot`).

**Own steps never lower the local charges** (`../checks/Links.lean`, 9 theorems of its own). A state's local charges on a side are the charges it forces on that side's ends alone. Counted in pairs of ends, the side's pairs with no independent local charge are its links across, counted from that side (for states that force the fusion of all ends the count is the same from both sides; for others it can differ, which is why the theorems speak of local charges). A side's own question, on an even number of its ends, never makes the local charges of its own side fewer (`ask_same_side`: each forced local charge other to the question goes, one to one, to itself with one fixed such charge and the question), nor of the other side (`ask_other_side`: even charges on different sides are silent). A side's own turn sends local charges to local charges, one to one (`turn_keeps`). So along any run of own steps by either side the local charges never become fewer (`own_steps_keep`). The protocol's state has more of them on side 1 than the direct state (`protocol_more_local`). So no run of own steps on even numbers of a side's ends leads from the protocol's state to the direct one (`no_own_clearing`). (The other way is one own step: side 1 asking its question.) **The odd case goes the other way** (`turn_three`, `odd_turns_clear`). Two charges on odd numbers of ends of different sides are other, so a step on an odd number of one side's ends acts across: random runs of such steps do make the local charges fewer (`spent_checks.py`). And they can clear the tie. The turn across, side 1's question with the first line, is u + v, with u on an odd number of side 1's ends and v on an odd number of side 2's. Turning by u, then v, then u is turning by u + v, for any two charges that are other. So three own turns clear the tie. On the 6 + 6 example u is ends 0, 1, 3 and v is end 8, and both are turns (`example_odd`). So the local steps are the even ones: those never lower the local charges, and those cannot clear it.

**So lines make a pairing, from any state that forces the fusion of all ends, and every full state is one question away from that kind.** Answering a question on four ends of one kind, such as Y, takes the partners of those ends away. Asking lines gives them back.

## The full state is F22's state

Step 31 left this open: is its "full state" the state of F22? F22 says a state is what all futures tell apart (`../checks/Futures.lean`, 8 theorems; `../checks/futures_checks.py`; `51-Futures`).

- **The state carries replies.** A state is the forced charges, each with the reply it gives. The replies agree with fusion: the reply of a b is the replies of a and of b, and the sign of putting a left of b. That sign is `left`, from Obl.lean: `other` is `left` both ways (`lf_BB`), and the own change is `left` of a charge with itself (`lf_own`).
- **The law with replies** (`next_good`). Ask a question c, and take a reply r it can give: its forced reply if it is forced, either if not. Keep every forced charge silent to c, with its reply; add c with r. The state is good again: full, all questions, replies that agree with fusion.
- **The same state, the same futures** (`fut_same`). For any list of questions, the lists of replies that can come depend on the state alone.
- **Two different states are told apart by one question** (`tell_apart`). It is a forced charge of one of them. Either it is free in the other, or it is forced there with the other reply.
- **The replies a table allows are the ones the state allows** (`../checks/Law.lean`): a reply against a forced one leaves nothing (`wrong_reply_empties`), and a free question can give either reply (`free_gives_either`). So the model of replies used here is what tables do. (`wrong_reply_empties` holds for any table; `free_gives_either` for any nonzero table, with a forced charge other to the question, which a full state gives for every free question. `full_is_F22` itself is proved for the model of replies.)
- **So the full state is F22's state** (`full_is_F22`; on .obl's charges on n wires, `charges_F22`). Two good states give the same replies to every list of questions exactly when they are the same state. A good state exists: the plain start (`start_good`).
- **On real amounts** (`futures_checks.py`). On 1 to 4 wires, 1,500 random steps: every forced charge is forced in the table with its reply, and every free one is exactly balanced. From the start, every state was reached, with both replies when free: 4, 24 and 240 on 1, 2 and 3 wires. Same state, same table; different states, different tables. These are the counts of real states, 2ⁿ (1+1)(2+1)(4+1)…(2ⁿ⁻¹+1): J is a turn and not a question, so no state needs an i.
- **In .obl** (`51-Futures`, 14 claims): over the 24 states on two wires, the answers of the 9 single questions fix the state. That is the claim with content; most of the others hold for any numbering of the states. Two, that the full states cover the table and that the forced charges alone do not fix it, rest on the data, which were computed outside .obl, from the tables (`futures_checks.py` checks the same properties, from the tables, but not the columns of the program).

**So the replies are part of the state.** Without them the full state is not F22's state. With them it is, exactly: nothing more is kept than the futures need, and nothing they need is lost.

## The ports two sides share

Step 32 found the ports two sides share by taking them off one at a time: find a of side A and b of side B that are other; change every other charge of A by a where it is other to b, and every other charge of B by b where it is other to a; do the same with what is left. It said the number does not depend on the order or on how the sides are written, and that what is left is what is private. That was checked on 3,000 random pairs of sides. Now it is proved for any sides of any size (`../checks/Ports.lean`, 8 theorems; `52-Ports`).

- **It always ends** (`run_exists`). Each step takes the pair from the charges as written; however they are written, the count is the same.
- **The count is the most pairs that can be other one to one** (`ports_max`). Take any charges of A and as many of B, each other to its own partner, with the right silences. They are never more than the ports a run takes off. Why: their 2ᴺ sums are all different, since the partners read each one apart (`bior_inj`), and they all lie among the 2ᵏ sums of what the run took off (`bound`).
- **So every run gives the same number** (`ports_count`): in any order, and however the two sides are written down.
- **What is left is what is private** (`private_is`): exactly the charges of A that are silent to all of B. That does not depend on the run either.
- On .obl's charges (Obl.lean's `BB`), with a worked run: X and Z of one wire share one port (`one_port`).
- **In .obl** (`52-Ports`, 30 claims): two runs on three wires, with every change made by `enact`. The second is in another order, with side B written another way. Both take off two ports, and the compiler checks each step: the pair taken off is other, and what is left is silent to it. The private charges the two runs leave are the same, up to sign.

## What a side holds, and what a meeting changes

Step 33 made two counts, checked by number only (`pair_checks.py`). Both are now proved for any size (`../checks/Counts.lean`, 9 theorems; `53-Counts`).

- **A full state holds exactly as many independent answers as there are pairs** (`full_count`, `full_size`). Every full state of charges on n wires is the span of exactly n independent charges, and has exactly 2ⁿ charges, however it was reached. The start is one (`start_full`). Proof: run step 32's procedure between the state and all charges. Nothing is private to the state, because only nothing is silent to every charge (`nondeg`). And what all charges keep private from the state is the state itself, because it is full. So the charges are the state's n and n partners, all independent.
- **The inner pairs of one side are a number** (`pairs_unique`). Take two charges of the side that are other, make every other one silent to both, and repeat (`srun_exists`: this always ends). However it is done, and however the side is written, the same number of pairs comes out.
- **One more charge gives at most one more pair** (`pairs_one_more`).
- **What a side holds is its pairs and what is left** (`size_split`): the two charges of each pair, with what is left, are independent and span the side. So its independent charges are twice its pairs plus its bare ports.
- **So a meeting changes (inner pairs, bare ports) by (+1, −2), (−1, +2), or not at all** (`meeting_count`). A meeting changes one charge of the side. When the side holds as many independent charges after as before, nothing else can happen. On .obl's charges: every charge is silent to itself (`BB_self`), and every side has an independent list of what it holds (`side_basis`).
- **In .obl** (`53-Counts`, 13 claims): on three wires, asking a free X X costs the start exactly one old answer, Z Z stays, and three are held. Then a side holds two bare ports; one outside charge, other to both, acts on one of them: they become an inner pair. Acting on both changes nothing. Acting on the same one again makes them bare again.

## Distance, and what a record tells

Steps 15 and 18 had claims checked only by number (`geometry_checks.py`). Now they are theorems (`../checks/Distance.lean`, 14 theorems; `54-Copy`).

- **The cone's form gives every two states inside the cone a distance.** Between two states of the cone, the form t t′ − x x′ − z z′ is never below zero (`ip_nonneg`), and its square is at least the product of their gaps (`rev_cs`). So for gaps above zero, cosh d = form / √(gap · gap′) is at least 1. It is a distance between states up to scale: a state and twice it are at distance 0.
- **Turns and evidence keep it** (`turned_ip`, `pushed_ip`): they scale the form between any two states by one factor, the same as the gaps. (Forced evidence, factor zero, sends every state to the surface.)
- **It is a distance** (`triangle`): from A to B is never longer than through C. The reason is that the Gram determinant of three states is the square of the determinant of their amounts (`gram_square`).
- **The three lines of step 15**: at a right angle at the centre, cosh c = cosh a · cosh b (`right_angle_law`). With a the signed distance from the centre (above zero when the state leans yes), e^a = (t + z)/√gap, and its square is the odds m/n: a = ½·log(m/n), and the distance is |a| (`half_log_odds`; exp and log are not in core Lean, so E = e^a is read, not proved). Evidence multiplies e^a, so signed distances add, by the addition law of cosh and sinh, and the gaps multiply (`evidence_adds`, `evidence_adds_distance`). Evidence the other way brings the state nearer the centre. Mixed evidence never reaches the surface (`evidence_never_forces`), and no bound on the distance holds (`surface_far`).
- **What a record tells is the spread of its leans** (`told_is_spread`), for a record of any size: V · N is the sum of each value's weight times the square of how far its lean is from the whole lean. So d² ≤ r² ≤ 1, with d the lean without its sign. The cone r = 1 − h holds exactly when the answer is forced at every value. The cylinder r = 1 holds exactly when every value leans as the whole: the record tells nothing (`record_region`).
- **A state and its copy, in .obl** (`54-Copy`, 5 claims, two cases: 2 yes and 1 no, and 3 yes). One draw is never other to itself (F2). The forced state is never other to its copy. The other can be, and the first answer, yes or no, does not settle it. In general this is Obl.lean's `gap_is_self_otherness` with `forced_iff`; the amount is step 16's entropy, 2 m n, which the program does not count.

- **Step 9 through a record, for any record** (`../checks/RecordTurn.lean`, 6 theorems). Keeping only the record, P, averages over the cases with the same record value; T is the signed answer. Keeping the record is symmetric, and keeping it twice is keeping it once (`P_symm`, `P_idem`). The defect of asking twice through the record, P − (PTP)², is Lᵀ L with L = (1 − P) T P (`defect_is_LL`). It is zero exactly when every record value forces the answer (`defect_zero_iff_forced`). With J = 2P − 1, the signed return done twice, (JT)², is −1 on what the record keeps exactly when every record value leaves the answer balanced (`quarter_iff_balanced`). Then it is −1 on its image by T too (`quarter_on_image`). Before, checked on 1,500 random records.

- **Step 16's count of arrangements, for every count** (`../checks/Arrangements.lean`, 6 theorems). A(m, n), the ways to arrange m yes and n no, built from the last case, is (m + n)!/(m! n!) (`A_fact`). It is 1 exactly when the answer is forced, no cases at all counting as forced (`A_one_iff`), and most when balanced (`A_max`). Moving one case toward balance never lowers it, because (m + 1) A(m + 1, n) = (n + 1) A(m, n + 1) (`A_ratio`). The gap 4mn is zero exactly where A is 1, and balance is a largest point of both (`gap_ends`, `A_max`); that they are largest at the same places is checked by number (N < 80), not proved. Before, checked up to 199 cases.

## Step 31's law is what asking does

The table said step 31's law is the known rule for asking charges silent to each other, and is not in the register. It is now derived from what asking does (`../checks/Law.lean`, 8 theorems).

- **What asking is.** A table of amounts. Each charge acts on it by its word. To ask c and hear r is to keep the part of the table that gives r: f + (±1)·W(c) f. That is F15 and F16: what the reply leaves, and what it forces.
- **The sign rules of `word` are enough.** A question squares to +1; silent charges commute and other charges anticommute; the word of a b is the word of a after b, with the sign `left`. From these alone: after asking, c is forced with the reply (`c_forced`); every forced charge silent to c stays forced, with its reply (`kept`); fused forced charges are forced (`fused`); charges forced together in a table that is not zero are silent to each other (`forced_silent`).
- **So the law follows** (`law_from_asking`): take a full set of charges forced in a table, ask a question, keep a reply. If anything is left, what is forced is exactly what step 31's law gives. A reply against a forced one leaves nothing (`wrong_reply_empties`), and a free question can give either reply (`free_gives_either`).
- **For .obl's own words** (`Charges.words`, `charges_law`): the words of Obl.lean's charges, acting on tables over n wires (flip where the charge swaps, change the sign where it marks), obey the sign rules, for any n. So the law holds for them.

## The price of order is forced

Step 5 read the price of putting u before v as u₂·v₁: `change` of the mark of u and the swap of v. The table said that reading was not from .obl. It is forced (`../checks/Order.lean`, 5 theorems).

- **A sign rule** is a price β of putting u before v that adds up in each charge, whose two orders differ exactly by otherness (β(u,v) + β(v,u) = other), and for which the swap and the mark are questions.
- **On one pair it is u₂·v₁ or u₁·v₂** (`price_one_pair`). The two differ only by the sign of J (`relabel_J`).
- **On any number of wires** every sign rule gives the same questions as .obl's own change (`own_forced`). Each is .obl's `left` up to giving each word a sign (`rule_is_left`). `left` is one (`left_is_rule`).
- **`word` has this sign**: .obl's words on tables compose with exactly `left` (`Charges.words` in `../checks/Law.lean`).

So, once the swap and the mark are questions (step 7), which other charges are questions, and the sign of every product, follow from otherness alone, for a price that adds up in each charge, up to naming signs. Without that condition there are 8 such prices on one pair, giving four different sets of questions.

## One state, one next act

Step 12 assumed that the state fixes the next act ("`put` is a function of S"); the register leaves which act is enacted open (A2). What the register gives (`../checks/Next.lean`, 5 theorems, with Obl.lean's `present_is_enough`, `same_futures_step` and `least_state`):

- **If the next act is a function of the trace**, that is, among the outcomes of the trace (F21), then two traces of one state (F22) do the same next act (`act_fixed`) and reach one next state on each input (`next_fixed`).
- **The least machine.** Every machine that does the same holds at least the state of F22 (`machine_refines`), and the states of F22 are themselves such a machine (`f22_machine`, `f22_exact`). Before, checked on 200 machines.

This moves the assumption; it does not remove it. That the act is a function of the trace at all is A2. What the register leaves to a formulation (F12) is the need that picks the act: "Which port next" above shows that the need, once given, picks the port.

## Step 23's message bits are the least

Step 23 crosses a forced answer with one message, and a free question whole, or a link to a third side, with two message bits. `../checks/Least.lean` (23 theorems, over any ordered field; `../checks/least_checks.py`) shows the message bits are the least, whatever links are spent (for a link to a third side, under the conditions below), and so are the links. The branch forms it assumes always exist over the real numbers; over the fractions they are assumptions. The model is one round, one way, with no errors.

- **Messages count** (`messages_count`). A shared state is any table on the two sides' cases, so it holds any links. Side 1's steps for its input are any maps on its own cases, one per message, that keep the weight together. Summed over the messages they change nothing side 2 can read. So if side 2 always answers right, there are at least as many messages as values: k bits tell at most 2^k values. A forced answer, two values, needs one bit.
- **Carrying whole** (`carry_count_any`, with Bessel's inequality, `bessel`). If side 2, after a fix-up that keeps sizes, ends up holding a table side 1 had, beside any leftover shared with side 1 (spare links included), carrying apart states every two at right angles takes as many messages as states. A reading by side 2 counts as a step that keeps sizes, with a blank wire added on side 2 (that step is not written out in Lean).
- **A free question needs two bits** (`free_needs_two_bits`). Side 1 puts one of the four charges of step 20 on its wire, shared with a wire of side 2; the four are every two at right angles (`bell_orth`). Carrying the wire whole leaves side 2 holding the charge, so it takes four messages.
- **A link to a third side needs two bits.** It holds for a link that joins a full A–B link, whatever B does (`third_side_bits`): with B as side 1 and A and C together as side 2, B can put one of the four charges on its end of the A–B link first, which on a full link is the same as putting it on A's end. So any protocol that makes a full A–C link leaves A and C holding one of four charges at right angles. The new link must join the given A–B link: in every branch, before side 2's fix-up, A's end a of that link is fully linked into side 2. This is needed, since the rest of the start may already hold an A–C link, and then no message is needed. From any links, partial or not, the same holds when A and C share nothing at the start (`third_side_any`): read from B, side 2's start fills a product of the room of A's part times the room of C's part; summed over the messages, B's steps change nothing side 2 can read; and a branch holding a full A–C link, wherever its ends lie in A and in C, fills at most a quarter of that product; so at least four messages have a branch that happens. Fix-ups are by A and by C, each on its own side. The start's form, A's links on one part of B and C's on another, is no extra assumption: A and C share nothing exactly when B's cases split that way after a size-keeping step of B, if B may add blank cases; this is known mathematics, not written in Lean. The Schmidt forms and frames it uses always exist over the real numbers.
- For a free question, one full link and four messages do it (`least_checks.py`), so two bits are exactly the least.
- **The links are the least too.** Measure a link by how much of a state's weight one product direction, a direction of side 1 times one of side 2, can catch: a full link, at most half. With more pairs of wires, links that are not full can together meet this, so it means "at least as linked as one full link". If every branch after side 1's own steps is at most half caught, so was the state before (`link_monotone`; with Cauchy–Schwarz summed, `cs_sum`). So side 1's own steps cannot make every branch at least as linked as one full link from a state that is not. A full link times any shared state is at most half caught (`branch_half_any`). So if the acting side starts with its part of the shared state and a state of its own, and every branch is a full link across times any leftover, the shared state is at least as linked as one full link (`link_needed_local`). Carrying a free question whole needs this (`link_needed`). No link fails it (`no_link_fails`), and so does one link that is not full (`partial_fails`).
- **A link to a third side needs both links** (`swap_links`). Across A | B C, the acting side holds the B–C link as its own state; across A B | C, it holds the A–B link. So `link_needed_local`, on each cut, asks each link to be at least as linked as one full link, with neither assumed full.

## Steps 13 to 18's main claims, for many questions at once

Steps 13 to 18 were proved for one pair (the questions X and Z). `../checks/ManyQuestions.lean` (34 theorems, over any commutative, linearly ordered ring, and five over an ordered field; `../checks/many_checks.py`) proves their main claims for any number of questions every two other (not step 16's count of arrangements, wear over many steps, or when a single table lies on the surface), on any number of cases. A state is any mix of tables; a question is symmetric, done twice is the plain table, and two questions are other when they anticommute.

- **The cone becomes a ball** (`cone_many`). The leans of any state along such questions add up, squared, to at most the whole squared. The reason: a combination of the questions, done twice, is the sum of the squared amounts times the plain table (`comb_size`), and Cauchy–Schwarz does the rest.
- **Right angles** (`forced_balanced`). A state forced on one of the questions is balanced on every other one.
- **Forgetting** (`forget_parts`, `forget_many`). Mix the state with one question c of it. The lean on c stays, the leans on the others are dropped, and the gap grows by their squares, up to scale (the mix has twice the whole).
- **Five axes** (`five_axes_ball`). On three wires, step 25's five axes give a five-way ball.
- **The ball is full** (`ball_full`, `five_axes_full`). With at least two questions and at least one case, every point with t > 0 whose squares fall short of the whole squared by a sum of squares (one square over the real numbers, four over the fractions and the whole numbers; over other ordered rings a real condition) is a state, up to a factor above zero: the columns of t plus the combination of the questions, and plain tables of those weights. On the way, each question is traceless (`tr_zero`), and a combination done twice is the sum of the squared amounts times the plain table (`pair_sum`). One question can fail: with the plain table as the only question the ball is not full (`one_plain_not_full`); two suffice, and the construction uses that each question is traceless. That a single table lies on the ball's surface is not shown, and it is false for some sets.
- **Pushes and turns keep the form** (step 15; `push_parts`, `turn_parts`, `push_form`, `turn_form`). A push along a question c, the step a + b c, mixes the whole with the lean on c and multiplies the other leans by a² − b². A turn in the plane of c and d, the step p + q c d, turns those two leans and multiplies the whole and the other leans by p² + q². So both keep the form of any two states, whole times whole less leans times leans, up to (a² − b²)² or (p² + q²)², and so the gap. The push is step 15's push by weights (a + b)² and (a − b)², up to 2. With a = ±b, or p = q = 0, the factor is zero; the form also gives a distance (below).
- **The distance** (step 15; `form_states`, `lor_rev_cs`, `lor_nonneg`, `lor_perp_cs`, `triangle_many`). The form of two states is never below zero, and its square is at least the product of their gaps, so cosh d = form / √(gap gap') ≥ 1 is defined; pushes and turns keep it. It is a distance: over an ordered field the triangle inequality holds, from Cauchy–Schwarz at right angles to a state. The lines on evidence along one question are the one-pair ones (`checks/Distance.lean`).
- **The gap closes on a question of the span** (step 16; `forced_closes`, `gap_zero_forced`, `gap_max_balanced`). Forced on a combination whose amounts' squares add to one, the gap is zero. Over a field the converse holds: with gap zero and whole above zero, the state is forced on the combination with amounts lean / whole. Over the whole numbers it can fail: the table (2, 1) on one wire has gap zero and no whole-number combination forces it. The gap is the whole squared exactly when every lean is zero.
- **The gap, read on a state and its copy** (step 16; `dbl_symm`, `dbl_sq`, `dbl_commute`, `wear`, `whole_copy`, `copy_gap`). Put a state and an independent copy side by side. A question asked of each, doubled, is a question on the pair; the doubles of questions every two other commute in pairs. Leans multiply (for two states, one step), so the gap is the whole of the two copies less their leans on the doubled questions. For one question c this is step 16's count of pairs that differ: with m and n the weights of the state's yes and no parts on c, it is 4mn, twice the 2mn pairs that differ (algebra, not written in Lean). With two or more questions it is not a count of pairs that differ: on one wire the table (1, 0) is forced on Z, has gap zero, and still differs from its copy on X in half the pairs.
- **What a record tells and hides** (step 18; `record_law`, `record_edges`, over an ordered field). A record read jointly with every question of the set (a label on which table, or a record on other wires) splits a state into branches, one for each value. The lean squared before looking, what the record tells (the spread of the branches' leans) and what stays hidden (each branch's gap over its whole squared, weighted) add up to one, the last two at least zero. So every record lies between the cone and the cylinder of step 18. Nothing is hidden exactly when every branch's leans have squares adding to one (its gap zero; over a field, forced on one question of the span); nothing is told exactly when every branch leans as before looking. The adding up to one is algebra; only hidden ≥ 0 uses the questions.

## The two fields, for any number of pairs

Step 30 found the two fields for one pair: x X + z Z + e E squares to x² + z² − e², and its sign says the field. `../checks/Fields.lean` (11 theorems; `../checks/fields_checks.py`) does it for combinations of charges every two other, on any number of pairs, from the sign rules of `word` alone. Other combinations are not covered: X on two wires squares to no plain number.

- **The square law** (`square_law`). A combination of charges, every two other, squares to a plain number: the sum of the squares of the amounts, with a minus for each turn.
- **What the sign says** (`fields`, `port_square`). Below zero, no direction is kept. At zero, every kept direction is sent to nothing. Above zero, with a root r, every kept direction is turned by r or by −r, and 2r times any table splits into such parts. With whole numbers a kept direction needs the square to be the square of a whole number (`port_whole_root`): X + Z, square 2, keeps none. For more pairs the kept directions come in larger families, not counted here.
- **Step 30's counts, for one pair** (`two_ports_exactly`, `one_port_exactly`, `no_root_no_port`). Two ports in different directions, and every port along one of them, when the square is k² with k > 0; one port when the square is zero and the element is not nothing; none when the square is not the square of a whole number. So step 30's table holds with whole numbers, the exterior when its square has a whole root.
- **The ends are the two fields** (`ends_other`, `end_own`, `ends_square`). On whole-number tables over n wires, the 2n ends, as words by `50-Pairing`'s dictionary, are every two other; an exterior end is a question and an interior end a turn. So a combination of the ends squares to the exterior amounts squared less the interior amounts squared.

## Step 22's port, from step 29's ends

Step 22's port is one free answer on many wires: every two wires agree, and X on all wires is forced. Step 29's ports are ends. `../checks/PortRing.lean` (8 theorems, for any number of wires; `../checks/ring_checks.py`) shows how the one comes from the other.

- **Ends read as words on wires, one to one, keeping otherness** (`phi_iso`, `phi_psi`, `psi_phi`). The dictionary is `50-Pairing`'s: the exterior end of a wire is Z on the wires before it and X on it; the interior end is the same with J on it.
- **The ring pairing is one answer on all the wires, along X** (`ring_is_xport`). Pair each wire's interior end with the next wire's exterior end. Each such line reads as X on two neighbouring wires (`line_reads`), and the fusion of all ends reads as Z on every wire (`all_reads`). The last line of the ring is the fusion of the others and of all ends.
- **Each wire's own quarter turn exchanges X and Z on it** (`turns_swap`). It is own to its wire as a word. Read on ends, it is a turn by an odd charge on that wire's ends and the earlier wires' ends, so by `Links.lean`'s rule it is not a step of one wire's ends alone.
- **So step 22's port is the ring pairing, seen after each wire's quarter turn** (`port_from_ring`): a charge is forced by the ring pairing exactly when its word, after every wire's quarter turn, is forced by the port. The port is written here as the charges silent to Z on each two neighbouring wires and to X on all wires. That these are exactly the charges the port table of `Obl.lean` forces is checked by number for 2 to 5 wires (`ring_checks.py`), not proved. The dictionary is the one `50-Pairing` states in its own comments.

## Steps 19 to 28, audited

Every result named in steps 19 to 28 of DERIVATION.md is a Lean theorem (`../checks/Obl.lean`, and the files the table lists). They hold for any amounts, and for any number of sides or wires where the text says so. Four claims there were checked only by number, and one count was left as algebra. Now they are proved (`../checks/ManySides.lean`, 10 theorems; `../checks/GroupRun.lean`, 6 theorems; `../checks/Unlink.lean`, 4 theorems):

- **A port of any number of wires** (`two_of_port`, step 22). With three wires or more, two wires always agree and hold no link: their joint numbers, the rest summed out, are 1 for 00 against 00 and for 11 against 11, and 0 for all else. With two wires they are the shared state, linked. Before, counted for 3 to 8 wires.
- **The five axes of three wires** (`five_axes_other`, step 25). Obl.lean's `five_axes` used five axes on three wires without checking them; they are questions, and every two are other.
- **The sphere on four wires** (`sphere4`, step 25). The nine questions on four wires that are all other to each other, X and Z among them, are a full frame: the squares of the nine leans add up to the square of the whole, for every state. The nine are given as charges, and Lean checks that they are questions and other to each other (`axes_questions`, `axes_other`). Before, checked on 300 random states. With `axis_count` and `no_full_frame`, step 26's bounds are proved for every number of wires: a full frame on one to four wires, none from five on, and at most 10, 11, 13 and 17 mutually other questions on 5 to 8 wires. That sets that large exist with X and Z among them, and the unseen patterns of five wires, are found by search (`stop_checks.py`), not proved.
- **Step 28's short record, along any run** (`../checks/GroupRun.lean`, `run_table`). One number for each group and one hand for each side are the whole state. From any start of groups that share no side, after any run of meetings between groups (either reply) and leavings (any direction), the full table of 2ⁿ amounts is exactly the one the short record gives, with no rescaling. A group left with no member stays in the record with no side, as a common factor. Each step: two groups meet and merge, number z w, or z times w turned over with the second's hands turned over (`meet_step`); a member leaves along w, standing alone with w, the rest keeping z w turned over or z w by its hand (`leave_step`); two of one group meeting is forced (`inside_forced`). Before, walked on 840 random steps with 2 to 6 sides (`group_checks.py`).
- **Which questions of side 3 unlink sides 1 and 2** (`../checks/Unlink.lean`, step 21), over any ordered field, so for real directions: with T above zero and a square root of T at hand, exactly two directions, not along each other (`two_unlink`; with whole-number directions this needs T to be a square); with T zero, exactly one, or all when the link's form is zero (`one_unlinks`, `all_unlink`); with T below zero, none (`none_unlinks`). Before, the count for T ≥ 0 was left as the algebra of one quadratic.
- **Leaving one by one, for any number of sides** (`leave_one_by_one`, step 27). From the state made of `change`, any number of sides leave, at any places, each asking itself along any direction. On every two that remain, "both together" is still forced, to −1. The reason: the state stays the sign of `change` times a number fixed by the parity of the yes answers (`leave_agreed`), and on every such state "both together" is forced (`agreed_forced`). Before, checked for 3 to 7 sides. The state stays nonzero as long as each direction is nonzero (`leave_weight`).

Left in steps 19 to 28, not proved: the readings (sovereign, private, no common clock; step 24 is read from steps 20 to 23); the search results of step 26 named above. (Also proved since the audit: a forced answer is copied to any number of wires, `copy_forced`; and once every side has asked itself one time, in turn, every side is a group of one times a number, `all_asked`.) Adjacent, named only to place it: this is known mathematics of real two-answer states. Twice the link, without its sign, is the concurrence; T is Cayley's hyperdeterminant (four times its size, over the square of the whole, is the three-tangle, which is never below zero); the sphere is Bloch's; step 23 is teleportation and entanglement swapping; `no_copy` is the case of no-cloning by `other` onto a blank wire; the four-wire sphere is the eight-square identity; and the stop at four wires matches Hurwitz's theorem.

## Two contacts and the order of their lifts (step 35)

The Dec 31 peer proofs (coherent contact cover, mixed-sign concurrency, pinned at 32e210f9) lift a contact x, y to (x + y)/√2 and ask when two lifts commute up to a sign. Step 35 reads this in the derivation's words (`../checks/Contact.lean`, 26 theorems; `55-Contact`; `../checks/contact_checks.py`, 13 lines; `../contact/CONTACT.md`).

- **The lift** is not a word, but it is the parent times the quarter turn by the line (`lift_factor`), so its action is `enact` and comparisons.
- **The criterion**: if the two lines have different grades, equal up to a sign exactly when both lines are private (`private_iff_constant`, `orders_by_parents`); the sign is one parent of each side against the other. With lines of one grade (equal or opposite) it fails.
- **Five places** for the difference, for given parents: grades (8 tables), a parent's sign (4), a bare port of the joint side (the 2 checkerboards, `delta_silent`), the scalar (1111), nowhere (0000) (classes: `level_counts`).
- **The number of ports decides, for contacts with independent grades**: own choices of parents never change it (`own_rank`); 1111 is reachable exactly with one port (`sign_needs_one_port`); with two ports the table is never constant (`two_ports_not_constant`). Contacts that share a charge can get −1 with two ports.
- **Steps 29, 32, 33**: sides holding disjoint ends share one port and silent lines (`ends_one_port`, `ends_lines_silent`), and give 1111 when all four parents are odd; silent sides get no sign from their own turns (`no_sign_from_silence`); one meeting from silence makes exactly the tables with at most one port (`meeting`, `one_meeting`, `from_silence`, `pair_breaks`, `meeting_rank`); the go-between and its one-sided action are supplied.
- **The rooted comparison** (the root is supplied): only the parents need a branch (`rooted_factor`); a branch-conditioned word is three signed quarter turns (`three_turns`); on the constant tables the root reads the sign, +1 or −1, and needs to meet one contact; no action of the orders alone reads the sign (`global_sign_hidden`).
- **In .obl** (`55-Contact`, 1,561 claims, each fact once; `../checks/contact_mutation_checks.py` sees each listed change refused, apart from the one meant to pass): all 16 tables on three wires with their relations and independence proved; stripes and checkerboards with the two orders computed in words, every image pinned by two word identities that force it; the root's X pushed through signed quarter turns for 0000 and 1111, pinned after each block, also with one contact; ends g1 to g4; meetings from silence and own turns to 1111; the substitute −x, which the root cannot tell apart.

## The actual fixtures (steps 36 to 38)

Step 35's port count applied to the actual receipts (`../checks/Square.lean`, 11 theorems; `../checks/RealTurns.lean`, 17; `56-Square`, 418 claims; `57-Reading`, 469 claims; `../contact/SQUARE.md`, `REALTURNS.md`, `READING.md`).

- **R, an actual hit** (`R_one_port`, `R_turns`): one port with (39, 103) and (71, 7); a different own turn for each gives 1111.
- **Report 20's silent pair** (`start_silent`, `one_port`, `middle_1111`): silent to the start and one port with the later receipts, both by construction; one own turn gives 1111 with the middle receipt.
- **The order sign** needs only the comparisons (`orders_constant`). **Real turns need odd actors** (`any_turn_needs_odd`); then R's route works wherever R's own turn is live, and the silent pair's route needs the phase i (`own_turn_real`, `silent_pair_needs_i`); Report 20's all-one choice works in 32 of the 64 real structures (`all_one_choice`).
- **PairFold**: two ports, a bare port (`pairfold`).
- **A root reads the sign** (`57-Reading`): it meets R only, every branch claimed, every block, quarter turn and conjugation pinned; it reads 35 against 103 (−1), which the 1111 table makes the order sign, and 3 against 103 (+1) as a control. It uses .obl's phase i.

## Every signed program in real words (step 39)

The shared i (above) makes `word`'s i into J on one shared i-wire. `../contact/realify.py` applies that to any program without `dual`: each power of i goes to J on one more wire. All 11 programs with signed words other than 58 (which is already real), 2,714 claims, hold in their real images, also with i flipped to −J (as "Against the record" found for counts). Dropping the spare J makes 55 claims fail. `58-RealReading` is the real root reading. With the i-wire, for each even g the odd actor J g has a live real turn, g's own turn staying dead (`../checks/SparePair.lean`, 7 theorems; `../checks/realify_checks.py`; `../contact/SPAREPAIR.md`).

## What could not be written in .obl

- Step 35's lift (x + y)/√2: a sum of two words, not a word. Its action is written in words (`55-Contact`).
- In `55-Contact`, the generator (`../contact/emit_obl.py`) picks each branch; the program claims each comparison the branch needs, and pins each result so that a wrong branch is refused (`../checks/contact_mutation_checks.py`).

- Amounts, weights and distance: steps 9, 13 to 16, 18, and most of 7.
- One state of two sides, in amounts: steps 19 to 28. That is links, sharing, the sphere, frames, and "meeting multiplies". Only the signs of the words can be written.
- Step 31 with amounts. For charges it could be tried. It has not been.

These have no .obl words. They stay outside until .obl has a reason for them.

## What is still not shown

- These programs are about records, lines and acts. None of them is an expression. An expression is a running session.
- What an expression needs next is its own question. .obl says what follows from it, and not what it is.

## How it was run

- `checked/` has the receipt and the certificate of each program.
- The compiler needs a library from obelisk-v8 that is not in the collection. `obelisk-core-stand-in/` is a small one that I wrote in its place: the comparison table and the receipt. Another session (`framework-20261223`) wrote its own, without knowing of this one. The first nineteen programs here give the same claims and the same answers with theirs (one, `7-Pass`, numbers its profiles in another way inside), and all 13,086 of their judgments hold with mine. With it, the compiler gives the same results as the five saved example receipts, the same dictionary receipt byte for byte, and the same certificates byte for byte for examples 01 and 04.
- `ForceDictionary.lean` and the 19 files under it were built from the collection. `StandardComplexity.lean` needs Mathlib and was not built. Its import line is taken out of the certificates here. None of them uses it.
- `6-Private` needs `-DmaxRecDepth=100000 -DmaxHeartbeats=4000000`, because it has 16 states. 10 to 49 were run with the same settings.
- The compiler gives a joint record its numbers in the order its rows first appear, and not as bits. A first form of `18-Repeat` got this wrong, and some of its claims passed without testing anything. It was rewritten. No other program depends on it, except three lines of `3-Order`, where the two orders are the same.
- No collected file was changed. All building was done in a scratch folder.
