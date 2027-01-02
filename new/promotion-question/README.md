# Is reciprocal promotion forced?

**No.** Computing an answer, using that answer as an actor, and preserving it under reversible reuse do not require a fixed grade representing the entire question.

[Smallest native countermodel](native/Plane.obl) · [Universal three-turn control](native/Gate.obl) · [Lean](Reuse.lean) · [Inputs](evidence/sources.tsv)

Write P(u,v) = other(turn(u,v),v). For f(x) = B(a,x)B(b,x), use the fixed expression c(x) = P(b,P(x,a)). Its output is f(x)b. Hence B(c(x),x) = f(x). It can immediately act on a second grade y by turn(c(x),y). A second use restores y. When a,b are positive, no fixed c can give the same answer for every x. The model uses all four grades of the original rank-two bank.

This continues fe89f74e. Its mandatory extra plane enters only after we insist on a common grade across independent probes of the question. The computation here keeps the original inputs or uses the computed value. A program and a particular value have distinct reuse contracts.

[Proof and independent lower bound](Proof.md) · [Typeset paper](plates/Proof.pdf) · [Offline lab](index.html) · [Replay](Replay.md) · [Handoff](HANDOFF.md)

![Live and frozen comparisons](plates/1.svg)

## What can be forced

A single correct grade for every pair of test inputs separately imposes no restriction beyond f(0) = 0. A single correct grade for each triple x, y, x+y already forces additivity. The obstruction is joint agreement. It does not depend on elapsed time.

| Required operation | Exact result | Inputs and costs |
|---|---|---|
| Return the grade B(a,x)B(b,x)b for a fixed positive pair | One turn at rank two, two at every larger separated rank | Free XOR, sharing and the two named axes. Lower bounds allow all grade constants. |
| Return B(x,y)z with variable x,y,z | Three turns | No named constants, free XOR and sharing. |
| Change x reversibly only on positive products | Impossible using a,b,x alone | Any program in grade XOR and turn. |
| Apply a fixed transverse turn only when the product is one | Three turns | A supplied nonzero t silent to a and b. Rank at least four. |
| Select from a list of grades to give a quadratic reading vanishing at zero | One plus half the polar rank | Counts distinct candidates. Selection itself may require computation. |
| Keep a variable positive-pair question for arbitrary fresh probes | 2r−2 bits | Fixed bank and code, no side information about the pair. |
| Give one product a fixed reciprocal grade on every old marked input | Rank r+2 with some old sums split | [Earlier expansion theorem](../reciprocal-expansion/Proof.md). Preserving all old sums as well is impossible. |

![Three-turn gate](plates/2.svg)

## A characterization of the whole language of grade terms

With no named constants, every such program returns a sum of its input grades with coefficients depending only on their pairwise comparisons. Conversely **every** such choice of coefficients is executable by the gate above and XOR. With named spanning inputs this permits all finite functions into the bank. Preparing, holding and accessing those inputs are separate costs.

A second characterization uses substitutions between spans, including collapses. A proposed operation on rank r is computable in that language exactly when it extends consistently to rank r+2 under such substitutions. The larger space is used to test the rule. The compiled program runs on the original bank. Sections 6 and 7 explain why testing at rank r alone can fail.

![Reversible action on the original bank](plates/3.svg)

![Projection test](plates/4.svg)
