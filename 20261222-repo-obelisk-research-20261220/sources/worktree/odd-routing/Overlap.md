# Continuing before the previous loan returns

[Lean](Overlap.lean) · [Strict replay](overlap.sh) · [Receipt](overlap.log) · [Previous local circuit](Autonomous.md)

Overlap permits indefinite reversible continuation with no recoverable encounter parity. A stronger requirement reverses this conclusion. If every successive encounter keeps one active label on its original side and replaces the other with the third active label, the current ordered pair contains parity relative to the starting pair.

## What is counted

An encounter contributes one active mixed result to the ongoing asymmetric memory p. The source registers also have persistent histories. A handoff activates the incoming source before returning the outgoing source, holding the other participant unchanged. The same held register is used for the next encounter. There is never a return to global vacancy. Every individual loan is returned, including the hidden slot.

Count the transfers separately. The example takes eight productive transfers for seven registered encounters. Counting every transfer instead makes the live pair alternate. If every mixed gate is counted, the fixed circuit uses 39 attempted writes per round, including idle writes. There are 39 nonidle writes per seven rounds, seven into p and four for each of eight productive transfers. These counts answer different questions.

## Fixed circuit

Take four left registers a,b,c,d and three right registers e,f,g. Prepare a with A, e with B and the rest idle, initially with zero hidden slots. The persistent destination p starts arbitrarily. At every round append the seven mixed results of ae, be, ce, de, df, dg, ag in that order. Exactly one is active. Then perform these same eight transfers in order.

    g → f holding a      d → a holding g
    f → g holding d      e → f holding d
    c → d holding e      b → c holding e
    a → b holding e      f → e holding a

For u → v holding t, first write F(u,t) into v. Then write F(v,t) into u three times. Every source pair crosses the two fields. In a productive transfer v was idle, the first write activates it, and F(v,t) is the original label of u. The three further writes complete four copies including the original activation. The inactive transfers write only idle. The forward circuit never replays an earlier encounter.

| Encounter | Active registers | Left, right | Result in p | Participant held into next encounter |
|---|---|---|---|---|
| 1 | a,e | A,B | C | e |
| 2 | b,e | C,B | A | e |
| 3 | c,e | A,B | C | e |
| 4 | d,e | C,B | A | d |
| 5 | d,f | C,A | B | d |
| 6 | d,g | C,B | A | g |
| 7 | a,g | A,B | C | a |

Between 7 and 1 the right loan goes from g through f to e, B through C to B. The intermediate pair a,f is used for transfer only. The final right participant is a different register with the same label. This is the only consecutive repetition of a label pair, including the wrap.

The semidirect history receives C A C A B A C chronologically. This acts as identity on every preparation. All seven source registers also return to their initial states. A single fixed reversible map runs forever, with no phase register, changing input, command list consulted at runtime or independent clock. The fixed gate order and the initial active pair are supplied. The cycle demonstrates existence, not arbitrary externally chosen continuations or emergence of the wiring from the mixed table.

Overlap.reversible checks the inverse on all states. Overlap.shared, handoffs, released and forever check continuous sharing and individual return along the orbit. The full state after one encounter equals the full state after eight. Overlap.lost applies Obelisk.recovery_iff_constant_on_fibres to this collision.

## Exact dividing line for three active labels

Color (A,B), (B,C), (C,A) one way and their reverses the other way. Exchanging colors makes no difference. Suppose successive ordered pairs have distinct active entries and keep a label on the same side. Replacing the other label by the third flips color. Keeping its label preserves color. Hence

    parity of encounter transitions
      = initial color XOR current color XOR parity of repeated label pairs.

The observation starts just before the first encounter, so n transitions correspond to n completed encounters. Overlap.accounting proves the identity. Overlap.criterion applies Obelisk.recovery_iff_constant_on_fibres directly. For any observation retaining the live pair, encounter parity is recoverable exactly when the parity of repetitions is recoverable. Overlap.strict covers the no-repeat case. Overlap.cost proves the minimum information repair for this circuit. Every successful tag separates times 1 and 8, and one binary answer suffices. This is an information bound. No native counter is assumed.

The strict result concerns the live pair on an admissible stream. The earlier [count theorem](Count.lean) asks for recovery from the reusable history alone over all words. To apply it one must also show that the needed live information descends to that history and that the domain covers the required experiments.
