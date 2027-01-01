# 75 · The actor must act. Must it reach the target?

[74 · Primitive obstruction](REPORT-74.md) · [Opening and sign convention](REPORT-73.md) · [Lift](REPORT-67.md) · [Exact census](passage/check.py) · [Signed identities](passage/Signed.lean) · [Explore the paths](passage.html)

**A terminal witness can verify a sign while making it possible to bypass the current actor.** For the first A hit on both original-eight installations the exact prices are as follows. We compare the full returned bank to the result of one requested write, allowing arbitrary positive temporary writes in the interval.

| Question | Nine roles | Ten with W held fixed | Ten with W temporarily writable |
|---|---:|---:|---:|
| Can the actor slot have no outgoing use? | impossible | impossible | impossible |
| Minimum writes avoiding direct A to X, signed | 4 | 4 | 4 |
| Minimum writes with no path from current A to returned X, grades | impossible | impossible | 4 |
| Same question, full signed values | impossible | impossible | 5 |

The actual [pinned contract](https://github.com/WILLxORxBILLY/obelisk-everything/blob/236709c22440870b68d6deb5b2673135c3f27af8/new/joint-acquisition-frontier/ORIGINAL-EIGHT-TERMINAL-WITNESS-20270101.md) holds W, fixes the ordered service and requires a genuine refusal. The last column tests weakening continuous custody to restoration. The detours are rival explanations under an explicitly larger menu. They would fail a requirement for exactly the original action trace. No test below reads an intervening wire.

## 1. A necessary use from two algebraic boundaries

Freeze the roster of occupied roles during the interval. Only an effective F18 write by resident i into a different resident j may change payloads. The roles can otherwise vary freely, including use of a temporary actor. An inverse at a hit has the same grade shear. No extra row, opening, silent addition, overwrite, reset or cast from a generated meaning is admitted. These are restrictions on possible explanations. The hypothesis that actual transfers implement those semantics does **not** follow from the 32 words.

For a quadratic refinement q of B lift a grade v to $l(v)=(v,1+q(v))$. On a positive addition $l(v+u)=l(v)+l(u)$. Another refinement changes coordinates by an invertible shear. Equivalently the relations among the lifted columns are exactly the grade relations of even defect D from 67. Thus no calibrated q reading is being granted. Write $l_i$ for the columns at entry.

**Theorem.** Suppose the observed final list agrees with the initial list except $l_x$ has become $l_x+l_a$ on a hit. Put $C=\operatorname{span}\{l_i:i\ne a,x\}$. Then

$$
\text{span excluding slot } a \text{ changes}
\quad\Longleftrightarrow\quad l_a\notin C.
$$

When this holds, every explanation uses a as an actor. This is true even if a itself can be rewritten.

Proof. The two spans are $C+\langle l_x\rangle$ and $C+\langle l_x+l_a\rangle$. In the quotient by C two binary vectors span the same subspace iff equal, including at zero. A write into a leaves the other columns unchanged. A write between two other slots performs an invertible elementary operation on those columns. Thus if a never acts the span cannot change. Equivalently choose a linear form vanishing on C and equal to one on $l_a$. It vanishes on all slots except possibly a on exactly one side of the interval. [Lean `mustUse`](passage/Role.lean) proves the induction for any such test and arbitrary finite lists of writes. The converse above concerns change of span. A conserved span need not make a positive path feasible.

There is a stronger conclusion if **only x can be written**. Its displacement is the sum of the fixed lifted actors with their multiplicities mod two. Hence a must be used directly an odd number of times. This is a derived incidence requirement under the specified write menu. It cannot authenticate which conductor supplies that logical input. No result of this form applies to a stationary refusal by payload alone.

**The exact gate.** In the nine-role list the sole grade relation is the five mutually positive H entries, with defect $5+10=1$ mod two. Hence all nine lifted columns are independent. Adding W through the positive hit of X and A creates exactly one lifted relation

$$k=e_X+e_A+e_W.$$

Every subsequent hit from i into X transports this unique relation by toggling $k_i$ while $k_X=1$ persists. Thus removing the current target leaves independent columns at **every gate hit**, even where two grades agree. In both menus the requested actor is outside the span of the remaining columns after deleting actor and target. This is why the theorem applies at each hit on all 44 histories when the two local boundary banks are given. A single reading of the fully restored final bank cannot supply those intermediate boundaries.

## 2. Participation, transmission and joint contact

A path here follows a particular *input at the start of this window* along retained data and edges from actor to recipient in increasing write order. Availability, address selection and permission tests are separate. We compare fixed words. There are no input-dependent side channels in the path claim.

Track symbolic columns starting from the identity and applying the same column additions as the actual list. The resulting matrix M is invertible and the final lift is $L M$. Entry $M_{ij}$ is the parity of contributions from initial i to final j. In particular a one proves a path. A zero may reflect cancellation. [Lean `path`](passage/Role.lean) checks parity implies reachability, and the [enumerator](passage/check.py) tracks reachability separately by Boolean union.

With nine roles lift independence forces $M_X=e_X+e_A$ for the first hit and similarly for every individual gate hit. With ten, for the **first A hit** the only two possible columns are

$$ M_X=e_X+e_A\quad\text{or}\quad M_X=e_W. $$

These are the two representatives modulo the sole relation k. If W is never a recipient, $M_W=e_W$. Invertibility then excludes the second alternative. Thus a contribution from A must reach X, whatever temporary changes happen elsewhere. Holding W is sufficient here. Returning its value at the end is weaker. A general form of this argument excludes any candidate target column in the span of untouched other coordinate columns.

### Shortest indirect relay

Choose another H resident J that hits both A and X, for instance 67 at entry. Use arrows for actor to recipient. Use the following four positive writes in order.

$$J\to X,\qquad A\to J,\qquad J\to X,\qquad A\to J.$$

The third comparison is $B(J+A,X+J)=1+1+1=1$. The fourth remains positive. Right products give $(XJ)(JA)=XA$ and $(JA)A=J$ since both selected H actors square to one. No direct contact occurs in either direction. The current A contribution travels through J. No W or extra role is required. The same construction works at every scheduled H hit. The five H grades sum to zero, so the set of hot H actors is even and contains the chosen actor. Every other hot H actor hits it. A choice among three eligible relays is a mathematical witness, not an autonomous selection rule.

**Why four is minimal.** If a direct write is forbidden, the mandatory outgoing use of a is into another slot j. This slot must be restored and hence changed at least twice. The target changes at least once. In a length-three candidate these are all the writes. Both updates to j add the same grade a, since the actor slot did not change. The single write into x requires the grade a. No other initial slot has that grade by $l_a\notin C$, and the temporary grade $j+a$ cannot equal a because a hit required $j\ne0$. This excludes every shorter realization, even allowing the reverse edge from x to a.

## 3. The witness can do the work of the missing present input

At opening let $A=36,\ X=128,\ W=164$ denote roles by initial grade. The signed convention is $W=XA$, $A^2=W^2=1$, $X^2=-1$ and $AX=-XA$. In particular $WX=A$. In the writable-witness experiment use the following word. Each entry is the signed value **after** the indicated transfer.

| Transfer | A slot | X slot | W slot |
|---|---|---|---|
| Entry | A | X | W |
| W to A | AW | X | W |
| X to W | AW | X | A |
| W to X | AW | W | A |
| A to W | AW | W | W |
| W to A | A | W | W |

The identities $A(AW)=W$ and $(AW)W=A$ explain the last two rows. All five comparisons are positive. At the third write the W slot has the **same signed value A** as the actor had at entry. It acquired that value solely from the old witness and X. Its formula for the new X is $X(WX)$, independent of the current A operand. No later step touches X. Only the fourth write uses the actor slot as an actor, precisely as the span theorem required. Even a path from the first A input to the last X is absent.

This experiment does retain an earlier causal dependence through the original opening of W. It severs the dependence on the A input **within this request**. The terminal comparison, entire returned signed bank and every subsequent value-only continuation agree with the direct hit. Five repeated direct hits give the same duration and all the same signed values. The actual F20 traces and intermediate permissions differ. Attach any identical permitted suffix, including the remaining gate, correction and closure, to the common returned state. Nothing in that suffix can restore an omitted distinction unless it can consult something else.

**Sharp lower bound for absence of a path.** If the current A input cannot reach X, $M_X=e_W$. Therefore W must change at least twice to restore its grade. A different auxiliary recipient would also need at least two writes and X requires one. In four or fewer steps only X and W can be destinations. A must feed W after the last W to X on any candidate without a path. At least one X to W before a W to X is needed to cancel the original X coefficient. For completeness the exact four-write possibilities are below.

* X to W, W to X, X to W, A to W.
* W to X, X to W, W to X, A to W.

To see exhaustiveness, exclude any one-off contribution from another fixed slot. Its coefficient would enter the two rows X,W and remain nonzero under invertible updates between them. The required symbolic columns for this pair have support only on A,X,W by the sole relation k. Two such uses cannot fit alongside the three necessary edges. Within the triple, an A to W cannot precede a W to X. The first two necessary cross writes leave the W column $e_W+e_X$, which a lone A addition cannot restore even in grade. Repeating an adjacent cross write cancels at grade level. The three cross writes must alternate, with A to W last. A second consecutive A to W instead cancels. This leaves precisely the displayed swaps.

Their forward signed outputs (X,W) are respectively $(W,-W)$ and $(-W,-W)$. In the first order reversing the sign convention to inverse multiplication on the first X use changes the resulting X sign and still fails. In the second order the possible inverse of the intermediate grade X changes the target sign but leaves the witness wrong. The census checks all 16 forward/inverse choices on each. Thus **four writes suffice for grades and five are necessary and sufficient for signed restoration** in this menu. Only positive right products or multiplication by the current inverse are allowed. There is no free central correction.

[Signed.lean](passage/Signed.lean) proves the relay and the five-step identities for abstract products with the displayed premises, including insensitivity to A at fixed X,W. Give the current A a separate sign reversal after opening while keeping W fixed. The direct hit and relay follow that reversal and the five-step output does not. This extra pair of inputs separates the mechanisms by sensitivity. It is a counterfactual control. The old preparation relation $W=XA$ excludes one member, and the original words do not issue a private new disturbance. Even such sensitivity cannot distinguish the relay from a direct hit.

## 4. Verification and limits

[Exact census](evidence/pa-check.txt) uses both installed E and U from [73](REPORT-73.md). The check joins forward and reversed grade paths through their entire ordered midpoint. Each path of length at most four is split at its unique floor midpoint. A hit is its own inverse on grades. It enumerates every matching word, tests actual ancestry separately, and tries every sign orientation of all path-free candidates. It also checks 2,816 signed four-write replacements across 1,408 individual hit windows, each on all 256 initial sign choices. [Native E](passage/PathE.obl) and [native U](passage/PathU.obl) construct from the original eight, replay the four scripts on the prepared and independently perturbed data, and certify the Force collisions. The route predicates are audit ground truth. The interpreter does not sense a transfer.

The proof isolates the role of **preserving a relationship**. Continuous protection of W has an algebraic consequence that correctness of its final value lacks. Within positive writes it can exclude an explanation with no causal input from A. Genuine direct service still requires a tighter permission, for example only the target writable, and actual contact still requires that the names denote the working inputs. Opening, the silent crossing, real refusal, permitted closure, issuance and progress remain as in [71–73](SUCCESSION.md). An unexecuted request, even when uniquely enabled, is compatible with the bare value laws.
