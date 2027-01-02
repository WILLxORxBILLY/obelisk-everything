# F22 with F9, by a trace that is really enacted

Agent-written, Dec 26, 2026. Not audited yet.

**Why.** `audit8/AUDIT8.md`: the record in `f22/F22.md` is a stored list. Recording an item enacts nothing, and all the turning happens when y arrives. F20 says: "A trace is an ordered collection of enacted interactions". So the question stayed: can a trace of real acts do it?

**Setting**
- Start: one thing of every meaning.
- An act (u, v): a present thing u turns a present thing v that it is other to (F18). The result is a new thing, and everything is kept (decision 2).
- View: is y other to more than half of what is present? It reads the present things only, not their order or origin (decision 4). y is compared. It does not act.

**N1. The tie.** At the start, every y except nothing is other to exactly half. [Lean, any size: `tie`]
**N2. One batch tips one thing.** Let z turn, once, each start thing that it is other to. Everything this leaves is other to z, and every other y is other to exactly half of it. So the balance tips for z and for nothing else. [Lean: `added_self`, `added_other`]
**N3.** So for every query of F4 and F9 (`other`, `change`, any depth, no constant) there is a trace of real acts after which, for every y, the view gives the query's answer. [Lean, any size: `every_query_is_enacted`. `one_pair` and `two_pairs` show that the premises can be met. `obelisk-lang`: all 8 questions on one pair, 5 on two pairs]
**N4.** Traces add up: h then h' remembers what each remembers. [Lean: `both`]

**Example, one pair (a, b, c = a + b).** "a and b" is yes only at c. The trace: c turns a, c turns b. Present afterwards: nothing, a, b, c, b, a. c is other to 4 of 6. a and b are other to 3 of 6.

**Limits**
- **The acts are chosen, and only start things turn start things.** If a visitor turns everything present, made things included, one visit still marks exactly the visitor, and so do two visitors silent to each other. Two visitors that are other to each other also mark their sum. With more visits the remembered set has no simple rule that I found: "closed under making" is false.
- **It is built from the answers:** one batch for each y with a yes. The cost is half the number of meanings for each yes. So it is a table spread over the things present, not a program made from the term.
- **Where `change` comes from:** "more than half" is not a sum of readings. It is supplied, as a view (F21). So the nonlinear step sits in the view here, and not in an act by y (R1).
- **Supplied:** a start with every meaning, the choice of acts, the view.
- It does not touch the strong reading of F22: nothing forces these acts.

**Earlier work.** Blueprint section 07 (stored table and lookup). `enactment-3e80/Proof.md` (enacted turns, `other` only). `continuation-readout/imprint` (a recipient recognizes itself from the present state). Known mathematics: every yes/no function is a threshold of parities.
