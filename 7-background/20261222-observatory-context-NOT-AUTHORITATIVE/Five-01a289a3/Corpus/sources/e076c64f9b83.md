# When does reversible return force parity?

[Local return](Autonomous.lean) · [All count observables](Count.lean) · [Replay](autonomous.sh) · [Receipt](autonomous.log)

Every resource actually borrowed can be restored at every encounter even when the history forgets parity. A stronger condition works. Suppose there is a borrowed state whose value at the end depends only on the number of commands, and differs for some two counts. If the history and that state alone suffice for one reversible reset preserving history at every stopping point, then parity is recoverable. No binary alphabet, periodicity assumption or update law for the borrowed state is needed.

## A genuine use of borrowed registers

Use the v7 [asymmetric machine](../../obelisk-v7/core/ObeliskV6/Bridges/SharedBoundary.lean) on every register. The command is the result Z of two distinct active inputs L,R. They remain present and unchanged for one encounter. Borrow left registers a,b and right register c visibly idle with arbitrary hidden slots. The lasting history is p. A line below appends the mixed result to the destination using the machine's persistent update.

    a ← F(L,R)
    b ← F(a,c)
    b ← F(a,c)
    a ← F(b,c)
    b ← F(a,c)
    c ← F(a,R)
    p ← F(b,c)

Use this one fixed composite map at every step. The next command may arrive when a,b,c are all visibly idle again. There is no counter, stop instruction, separate controller state or consultation of prior input. The numbers below describe successive applications for the proof. The system does not receive them.

| Round | a | b | c | Append to p |
|---|---|---|---|---|
| 1 | Z | 0 | L | 0 |
| 2 | 0 | 0 | L | 0 |
| 3 | Z | R | 0 | 0 |
| 4 | 0 | R | 0 | 0 |
| 5 | Z | R | L | Z |
| 6 | Z | 0 | 0 | 0 |
| 7 | 0 | 0 | 0 | 0 |

Only the borrowed registers feed p. In total a receives eight Z writes, b four R writes, c four L writes. Each fourth power is identity. The first return to visible vacancy restores every hidden slot as well. Each composite step is invertible on the entire space, including outside this orbit. No inverse circuit is run during the encounter.

This uses a discrete autonomous map with fixed internal gate order. The clock-free claim concerns iteration of that map. It grants wiring and presentation of one current input until readiness. It does not derive an asynchronous physical realization or select inputs from blank fields. No elapsed-time or input log is available to the endpoint observer.

By Autonomous.allWords the full returned state is the three original loans together with the ordinary asymmetric history. The v7 product AB means B followed by A. AB and C agree from every preparation despite different parity. Autonomous.counter invokes Obelisk.recovery_iff_constant_on_fibres directly, with all three loans included in the reading.

## Why a surviving distinction is different

Write h(w) for the endpoint and f(n) for a borrowed state after n complete commands, before a final reset. Require one injective map sending (h(w), f(length w)) to (h(w), f(0)) for every word w. Holding any other exactly restored resources fixed cannot help separate equal outputs. If reset duration or a residual trace can distinguish words, it must be included in the state. Count.recover uses Obelisk.recovery_iff_constant_on_fibres directly. Equal endpoints must give equal pre-reset states.

For the v7 reusable 16-state machine there are two possibilities.

* In the nonregular case a singleton equals a two-letter product. Prepending arbitrary words makes every positive length equivalent to the next for any observable depending only on length. Reachability gives a nonempty return to the preparation, covering length zero.
* In the regular case AA and ABAB agree, and AAAA returns to the preparation. Prepending the same word of length n gives f(n+2) = f(n+4) = f(n).

Thus any nonconstant observable of length alone distinguishes even and odd exactly. Count.force proves parity recovery and marked regular quaternion history. Count.exactCriterion gives the converse for the existence of some nonconstant binary loan with abstract reversible reset, using [the prior cleanup proof](During.lean). It grants an arbitrary endpoint decoder. Native implementation of that decoder is a separate issue.

Demanding reset of every imaginable loan is stronger still and inconsistent here. Count.tooMuch rules out even a single surviving count state that distinguishes zero from two. The local circuit escapes because all scratch is already returned at every command boundary.

Run sh autonomous.sh here. This is a local research study outside the v7 registry.
