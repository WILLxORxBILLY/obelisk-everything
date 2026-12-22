# What must differ for a relationship to transmit?

[Prior authority result](AUTHORITY.md) · [Lean proofs](Transmission.lean) · [Native tests](transmission.py) · [Replay](transmission-full.log)

## A counterexample built from the existing charges

Take the binary alternating comparison B, contact centres x,y with B(x,y)=1, and a constituent w. Write i=B(w,x), j=B(w,y), q=x+y. The old joint turn is T_q(w)=w+B(w,q)q. There are two internal candidates for the charge undergoing the turn.

* For w itself, the increment is (i+j)q.
* For the relative charge w+x, the increment is (i+j+1)q. Reading back relative to the same x gives L(w)=T_q(w+x)+x.

The additional unit is exactly B(x,q)=B(x,y). It comes from an existing comparison between the centres. No negated verdict, designated inactive channel, extra charge or reward signal is supplied. Forming and acting on the relative charge is an additional choice of coupling. It is not an iteration of fixed-centre turns on the unshifted w.

By linearity and T_q(x)=y, L(w)=T_q(w)+q. Choosing y as the reference gives exactly the same result. Each map undoes itself on a second application. Equal increments to both wings in a triple cancel in its aggregate.

| Incoming view | Turn on constituent | Turn on relative charge |
| --- | --- | --- |
| 00 | 00 | 11 |
| 01 | 10 | 01 |
| 10 | 01 | 10 |
| 11 | 11 | 00 |

The relative charge moves precisely at equality of the original answers. At 00 the relation w+x still compares differently to x and y. Thus local equality and complete absence of active relationships are distinct. If B(x,y) vanished, the offset would vanish. The underlying turn always needs a positive comparison between its actual operands.

In Authority's previous wiring, a nonzero single-site record changes the next answer precisely when the new input is tied and the transmission channel moves. On the original view after verification, difference means agreement with evidence and equality means disagreement. The relative construction therefore reverses which event permits memory to participate. Both are driven by actual displacement.

## Three different claims

1. **Signalling whether the source distinguishes.** Both movement bits recover the predicate i≠j directly by Obelisk.recovery_iff_constant_on_fibres (transmits). This assumes a known occasion on which absence of motion is observable. The two codings have identical fibres. Neither indicates which answer was positive. On the two orientations 01 and 10, Obelisk.recovery_iff_constant_on_fibres gives a collision for either activity bit and exactly two auxiliary labels are necessary and sufficient (orientation_min).
2. **Selecting when a reversible view changes.** Among reversible binary view maps commuting with exchange there are four possibilities. They move neither pair, the unequal pair, the equal pair, or both. Fixing 00 leaves only identity and swap (anchored). No polarity assumption is needed. The fixed point follows for any sequence of turns applied to the unshifted constituent about charges from the span of x,y (quiet_word). This conclusion requires reversibility on views themselves. Hidden state can invalidate that premise.
3. **Transmitting a distinction between the two endpoints.** Let a deterministic sender give two outputs from any alphabet, with swapping inputs swapping outputs. If its outputs ever differ, they differ exactly on unequal inputs (directed). Equal inputs are fixed under exchange, so their outputs must be fixed too. The two unequal inputs exchange with each other. The stronger conclusion depends on the binary input and the absence of a hidden orientation. This theorem does not say that a movement bit itself conveys orientation.

## Checks

The native test compares 130,968 triples with positively related centres, verifies the aggregate in 1,152 ordered triple configurations and enumerates all 24 binary view permutations. Centres were supplied throughout. The earlier anonymous selector also identifies both at entry in 864 orderings. The general counterexample concerns the existing contact acting on its internal charges, without a theorem of autonomous centre selection.
