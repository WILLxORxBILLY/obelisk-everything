# F22's open claim: does every query built by otherness enact itself as a trace?

Agent-written, Dec 26, 2026. Corrected after an audit (`audit5/AUDIT5.md`). The first version answered "no". That was the wrong reading.

**The claim.** `sources/spec/F22/text.md` line 8, "Open (author)": "the stronger claim that every recursively generated comparison query necessarily enacts itself as a trace." F21 says what a trace is as a query: Q_h(t) = view(ht).

**The answer: every query is a trace.** Carry a thing y through the trace, by turns (F18), then compare y with what it became.
- One item a: y is other to T_a(y) exactly when a is other to y.
- Two silent items a, c: carry y through a, then c.
- Two other items a, b: carry y through a, then b, then a. (Together they turn by a + b.)
- Any query: replace each other pair u, v among its parts by u + v, whose turn is u, v, u. Drop equal pairs. What is left is mutually silent. Carry y through those turns. Then y is other to the result exactly when the query says yes to y.
- Nothing: the empty trace.
[Lean, any table, any size, start items only: `every_query_is_a_trace`, by the auditor. My own code: 1,098 queries on every table with up to 4 things, and 3,000 larger random ones, 0 failures. `obelisk-lang`: all 16 queries of two silent pairs, on all 16 things.]

**Does it happen by itself?**
- Not from comparison alone. A law may do nothing (blueprint, `Decisions.md` line 37; D6 amendment).
- If every turn by a start item is performed and the results are kept, then yes: for every query and every present thing y, the carried y is present, and comparing it with y gives the answer. [Lean: `under_a_law_that_performs_everything`] Whether Obelisk's law is that law is open (D7).

**What is left of the first version.** "Odd or even" does not say whether a query can happen. It says whether an odd or an even number of mutually silent turns is needed. It also limits which meanings a single present thing can have, if only present things act, by positive turns, from an independent start.

**Choices in it.** The view, "is y other to what it became?", is supplied: F21 leaves the view to the formulation. The turn is F18.

**Earlier work**
- `HOW-A-WITNESS-HAPPENS.md` line 13: "Otherness between two items becomes otherness of one item to its own past." This is the one-item case.
- `composition-forcing/README.md` line 11: s_F(x) = B(x, Fx) = B(x, a + b), the case of two silent items.
- `enactment-3e80/Proof.md` settles a weak form with another encoding: one fixed view, and extra actors.
- `formation-3e80/Report.md` line 39 answers another strong form with no: the zero query is not the future of any state in its machine.
