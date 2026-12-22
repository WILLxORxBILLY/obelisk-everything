# When does a comparison become a charge?

[Proofs](Birth.lean) · [Checks](check.log) · [Obelisk trials](recovery.json) · [Replay with “Change one round”](../access/index.html)

In the [Obelisk comparison calculus](../../Obeliskal-Theory/Otherness.tex#L156) hold a common probe $r$ open. The disagreement of charges $x,y$ defines an answer at every probe.

$$r\longmapsto B(x,r)\oplus B(y,r)=B(x+y,r).$$

That profile defines the charge $x+y$. A single fixed answer is one bit. A profile specifies how the result can enter further comparisons. Whether a device has an actual representative of the profile is a [separate question](../../minimum-recovery/presence/README.md).

## Following one comparison through the device

Use the exact four initial histories from the [access study](../access/README.md). The stored bits are $i,j$. Let $m=i\oplus j$. A cell's stored bit is its comparison with $h=A+B+C+e$. With the natural direct sum of the two comparison spaces, the joint question $(h,h)$ already represents mismatch at every time. Neither cell has a wire that reads the joint question. In the original simultaneous loop neither cell can ever determine $m$ alone.

Here the right cell moves first in round 7 only. A round number denotes the state before that update. These are the first occurrences for the specified records, with the round known. Each row is ordered 00, 01, 10, 11.

| Round | Record | Values | Meaning |
|---|---|---|---|
| 8 | Right charge plus incoming public bit | (B,0), (BCde,0), (B,1), (BCde,1) | The two inputs together determine mismatch. |
| 15 | Right charge $y$ alone | BDd, BCDe, Dde, ACDe | First recovery from the local charge alone. The single question $B(y,A)$ gives 0110. |
| 16 | Right register $B(y,e)$ | 0, 1, 1, 0 | The register now carries mismatch. |
| 16 | Right operation | A, C, e, A | First recovery from the action. Both mismatches remain distinguishable. |
| 18 | Right operation | C, A, A, C | First operation represented by exactly one axis per outcome. |
| 19 | Right A coordinate | 0, 1, 1, 0 | The selected charge has acted on the next state. |

The distinction between rounds 15 and 16 has a simple mechanism. At 15 the right register is $1\oplus j$. The turn is K when $i=0$ and B when $i=1$. Only K flips the register, yielding $(1\oplus j)\oplus(1\oplus i)=m$. This proves the write. It does not establish a unique causal path through any one redundant coordinate.

For the stronger requirement at round 18, call an axis a representation of the comparison alone if its identity is fixed by $m$ and the two values choose different axes. At 16 the mismatches choose different axes, and at 17 opposite outcomes share K. At 18 the selected charge is

$$q_m=C+m(A+C),\qquad B(q_m,r)=B(C,r)\oplus m B(A+C,r).$$

This identity holds on every one of the 64 possible probes. The axis is itself the operand in $y'=y+B(y,q_m)q_m$. So there is both a reusable comparison profile and an actual use. At this round the right charge before the update by itself fails to determine $m$. The incoming message matters again. The earlier local encoding was transient.

## Prediction and valence

A mechanism for predicting one response without first changing the charge is available algebraically. For the permitted turns,

$$B(T_q x,r)=B(x,T_q r)=B(x,r)\oplus B(x,q) B(q,r).$$

A device could use the current charge to answer a transformed question about a possible next state. Comparing two such predictions before acting would be a small test of self-simulation. The selector in the experiment is a lookup rule. Predictive evaluation inside the device has not been established.

To illustrate direction, suppose the system has a criterion under which error 0 is preferable to error 1. Define improvement by the old error minus the new one. The changes $1\to0$ and $0\to1$ have the same XOR and opposite improvement. No score on that XOR alone can be the improvement. The reference and preference are extra inputs. In particular the two old bits in this trial are invariant. Their mismatch cannot by itself score progress toward changing them.

This is a proposed functional interpretation. Neither felt valence nor subjective experience follows from the algebra.

## Verification

Run **bash check.sh /Users/will/Developer/obelisk-v6** with the sibling checkout built and the local recovery executable present. Lean checks the pre-15 and pre-16 collisions, the register write, the two-axis criterion, and the sign obstruction. The [finite replay](test.py) independently checks the four histories and submits five records to Obelisk Local. The last four flags in each log row indicate recovery from combined local inputs, recovery from the right charge, recovery from the action and exact two-axis encoding.
