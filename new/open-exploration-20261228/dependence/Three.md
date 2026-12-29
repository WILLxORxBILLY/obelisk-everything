# A crossing that preserves the composite and loses a distinction

[Native turns](Three.obl) · [Finite table](Three.py) · [Question](README.md)

Only three ordered factors are needed. Use [F19](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md), allowing either adjacent crossing exactly when its own comparison is positive. A crossing replaces a pair (x,y) by (x+y,x). The composite transformation stays fixed. Call the two crossing positions L and R. The only immediate reading is which of them are possible.

Write p,q for the two adjacent comparison bits, and r for the outer comparison. The resulting triples of bits are

    L if p=1     (p,r,q XOR r)
    R if q=1     (p XOR r,q,p).

Start with (a,b,a) for any positive pair a,b. The reachable transitions are exactly

| State | p q r | L | R |
|---|---|---|---|
| A | 110 | B | C |
| B | 101 | C | unavailable |
| C | 111 | A | D |
| D | 011 | unavailable | A |

These four rows are exactly the F22 states for the internal permissions. Only A and C have the same immediate permissions, and one more L separates them. Every state is reachable from every other. Each active crossing changes the future permission function, and applying it three times restores the factors themselves.

**At A, compare L with LLR.** These experiments reach B and D, with opposite permissions. After the first move L they reach C and C. No subsequent permission test distinguishes them. This remains true though both test words are legal from both starts. The native [Three.obl](Three.obl) computes the underlying positive turns on one plane. It witnesses the new collision in rows 2,3.

**Every permitted step at every state loses a distinction.** The following table gives nonempty witnesses read left to right. All intermediate actions are positive.

| Step | First test | Second test | Before | After |
|---|---|---|---|---|
| A → B | L | LLR | B,D | C,C |
| A → C | L | RR | B,D | A,A |
| B → C | LR | LLL | D,B | C,C |
| C → A | R | LL | D,B | C,C |
| C → D | R | RRL | D,B | A,A |
| D → A | RL | RRR | B,D | A,A |

The same table applies to distinct independent initial factors (a,b,a+u), where u is a nonzero element of a second plane orthogonal to a,b. Independence is invariant under the crossings. Two factors alone have just one unchanged comparison and cannot exhibit this loss. This gives minimality in factor count for this adjacent-permission model.

There is no collapse of the ability to keep operating. Even the same four possible future states remain reachable from every point. What changes is which *particular experiments* lead to distinguishable futures. The endpoints need only agree on future permissions in this example. [Two mutual triples](Frames.md) give identical literal endpoints with equal-length tests.
