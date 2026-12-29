## F20. Trace
A trace is an ordered collection of enacted interactions: `h = a₁a₂⋯aₙ`. The empty trace is `ε`. Extending a trace by an action gives `h' = ha`.

**Reading.** Traces form the free monoid over admitted actions (concatenation, identity ε). This supplies the successor structure that O4.3 asked for: State = traces with identical observable futures (D4 table), Memory = retained distinctions of the trace.

**Determinism**
- A trace is a finite sequence with a fixed order: two runs agree iff their traces are equal as sequences (trace equality, F14).
- Still open: **which** actions may extend h (execution law A1, presumably `𝒜` as a function of h) and **which** one is enacted (selection A2). The free monoid is everything permitted syntactically; the law cuts it down.
- *Vocabulary to fix:* "trace" now names (i) a sequence of enacted interactions, (ii) the equality on them, (iii) the execution record. These coincide, which is desirable. "Action" (F20) and "interaction" (F19) are used for the trace's elements; proposed: one term.

