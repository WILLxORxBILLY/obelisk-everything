# A controller using only local admissions

## Exact procedure with declared permissions

On the optimal orbit of [the confinement theorem](Floor.md), suppose an attempted directed product either emits its actual legal result or reports refusal and returns the unchanged operand. Assume the three named unit sides P, Y, Q can be addressed, repeated, and applied in the indicated order. A successful result becomes the next operand. Begin on the B ray. Each iteration uses the same program. No outside phase or numerical test is required.

1. With current X try $K(X,Y)$. If refused, use $K(X,Q)$ and then put P on the left of that result. Finish this return.
2. If the first attempt succeeded with H, try $K(P,H)$. If refused, use $K(Q,H)$ instead. Finish this return.

The first test on the B ray is exactly $(292/21)r^2\le1$. At the top and middle bands even the smallest radius $bw$ violates it. On the bottom band even the largest radius $b^2$ passes it. In the first case the fallback returns $bX$ with legal intermediate. In the second case P accepts exactly when $8r\le1$ and returns $8X$. Otherwise Q returns $aX$. Indeed $a b^2<1$. The [two-step survival test](lean/Section.lean) proves this is exactly the viable branch at every attained bottom site. At equality both choices are viable. The initial irrational radius avoids it.

The controller uses the same first intermediate for both expansions. The second attempted operation is the missing comparison. The first acceptance alone leaves both possible next answers even in the first six returns. The pair of outcomes, taking an unattempted second probe as zero, distinguishes three gain labels. No single Boolean label can determine all three at one cut. This two-bit lower bound is for a fresh stateless gain report. Applying an accepted step can itself carry state.

This is an execution *reduction* to supplied guarded products. The finite programs have no native real-product instruction. The installed refusal and recovery mechanism would have to be authenticated independently. If refusal destroys the operand, the very first attempt at B already blocks this implementation. More generally a finite controller from a fixed start with no scale-sensitive feedback cannot choose the optimal infinite gain word. Until an informative reply it has only finitely many internal states and a single deterministic successor. Without any replies its autonomous outputs are eventually periodic. Even allowing nondeterministic finite choices with every infinite path required correct would admit an ultimately periodic path. This argument does not apply to arbitrary precision private state or a supplied stream of choices.

## Count real attempts before assigning a clock

In n complete blocks there are $6n$ successful products, $2n$ refusals at entry and $n-H_n$ refusals of P on the bottom band, totalling $9n-H_n$ attempts. The exact first 512 blocks require **4,377 attempts**, including 1,305 refusals. Storing the phase modulo three can remove the first two refusals in each block. That uses another state contract. No universal cost per attempt is inferred.

Under one credit per attempted product, with each credit assigned to its source block, top radii have density proportional to $9-1_{R\le1/C}$ against $dR/R$. Divide by $L(9-\theta)$. This shifts the logarithmic centre upward. Indeed smaller R belongs to the shorter branch. With one credit per block there is no such bias. Giving credits instead to the actual intermediate states requires the separate pushforward along each executed gate. Hence even this deterministic model has several observer laws.

## What the native comparisons can see

Reduce signed occurrence triples with odd denominators modulo two by sending the three coordinate directions to a, b and `other(a,b)`. This matches the explicitly used parity interpretation of [Reentry](../native/Reentry.obl). P, Y, Z and the three probes yield a, b, a+b, b, a+b, a. Thus Y and Q have identical comparison profiles in that quotient. At B, $K(B,Y)$ is refused whereas $K(B,Q)$ is legal. The factor two in the original product sends every accepted result to zero in this quotient. A total turn fixes that grade. Even recording all such comparisons after the first product cannot extract the missing scale. A reader of an applied operation may distinguish side names if the physical labels remain separate. It cannot learn the scale from this quotient alone.

[Grade.obl](Grade.obl) checks this seed collision and the separate four-grade transition problem by `perp`, `reuse`, `compile` and `reversible`. [Gate.obl](Gate.obl) tests the acquisition claims on 1,536 ordered returns. The two-bit records appear in order 00, 10, 11. The fourth label is infeasible. [Orders.obl](Orders.obl) tests all ten gain scripts and the [orientation ambiguity](Receipt.md). [Window.obl](Window.obl) tests a hidden high bit on the 623-state horizon display. These use `force`, `covers` and `derive` on the supplied finite columns. The actual signed coordinates and both intermediate tests are recomputed independently outside the interpreter.
