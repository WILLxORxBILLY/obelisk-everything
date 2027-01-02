# Is reciprocal promotion forced?

**No.** Computing an answer, using that answer as an actor, and preserving it under reversible reuse do not require a fixed grade representing the entire question.

[Smallest native countermodel](native/Plane.obl) · [Universal three-turn control](native/Gate.obl) · [Lean](Reuse.lean) · [Inputs](evidence/sources.tsv)

Write P(u,v) = other(turn(u,v),v). For f(x) = B(a,x)B(b,x), use the fixed expression c(x) = P(b,P(x,a)). Its output is f(x)b. Hence B(c(x),x) = f(x). It can immediately act on a second grade y by turn(c(x),y). A second use restores y. When a,b are positive, no fixed c can give the same answer for every x. The model uses all four grades of the original rank-two bank.

This continues fe89f74e. Its mandatory extra plane enters only after we insist on a common grade across independent probes of the question. The computation here keeps the original inputs or uses the computed value. A program and a particular value have distinct reuse contracts.
