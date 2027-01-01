# 79 · The gate itself spends a refusal

[78 · Local test and distance law](REPORT-78.md) · [77 · Protection of W](REPORT-77.md) · [73 · Original eight](REPORT-73.md) · [Interactive experiments](refusal.html)

**All 44 histories, including all 16 strict ones, break the middle refusal at the very next hit on both banks.** The proof uses the positive clique alone. The stronger suggestion that lawful composition should preserve *every* refusal to W would also prohibit the very first direct A hit when applied to recomputed products.

## A refusal that is actually requested

Use the prescribed gate, conditional on its execution. The H grades in letter order are $36,96,67,99,100$. To avoid confusion with bank E call the final H actor Q, of grade 100. The first four letters are A,B,C,D. Each occurs twice in the eight effective calls, in varying order. After four hits there is a stationary negative request by Q on the current X. These are the same original inputs, opening, crossing and five installation writes as [73](REPORT-73.md). The [native programs](refusal/fixtures.py) start from eight declared ports. No external negative operand has been added.

Let $x$ be that middle target, and $a$ the fifth effective actor. Then

$$B(Q,x)=0,\qquad B(a,x)=1,\qquad B(a,Q)=1.$$

The first is the required refusal, the second is effectiveness, and the last holds because H is a positive clique and Q is absent from the eight hit letters. Thus $B(Q,x+a)=1$ and $B(Q+a,x+a)=0$. No assumption about later service, sampling, correction, signed representatives or the geometry of an observer enters the proof. The algebra predicts the result of a new comparison. It does not insert a second actual attempt.

For the mirror order `ABCD[100]DCBA` the old target is 228 and the next actor is 99. Write only X and the target becomes 135. The held 100 now hits it. The transported grade $100+99=7$ still refuses 135. The F19 relation is exact. Treating grade 7 as a new permitted actor or silently changing Q's actual assignment would require additional authority.

If the actual refusal is binding through this step, the prescribed one-position gate is impossible. In this menu one must either end that reliance by this boundary or withhold the hit. Moving both ends is a change of menu and may affect later requests. Nothing entails that a refusal itself authorizes its own release. Conversely the original step is consistent if the refusal was a consumed answer with no outstanding entitlement. In particular the earlier [exclusive succession](REPORT-71.md) requirement to consume a genuine negative request and the new proposal to keep that answer continually valid are logically different.

![Six broken comparisons when only X moves in E, beside the least simultaneous repair with all current silences protected](evidence/rf-cut.svg)

## What if every currently silent resident pair is binding?

Here, for this extra experiment only, require **all** initially silent pairs of the ten roles at the middle cut to stay silent across the fifth turn. Permit the same actor to operate jointly on selected recipients. [Theorem 1 of 78](REPORT-78.md) gives the entire answer by connected components of silent pairs among its hit neighbors.

| Mirror order at hit 5 | Bank E | Bank U |
|---|---:|---:|
| Old zeros broken by the actual X-only update | 6 | 6 |
| Minimum simultaneous recipients including X to break none | 9 | 8 |
| Fewest broken pairs if X moves, Q stays fixed and the rest are optional | 2 | 2 |
| Minimum peak conflicts updating the required block one recipient at a time | 5 | 6 |

The middle two alternatives are hypothetical controls. They are not claimed to implement the original signed gate or keep W still. The peak counts the original old pairs presently positive, with no new obligations added between substeps. A zero-conflict serial implementation of either nontrivial component is impossible.

**Exact one-versus-two release law on all 44 cases.** Keep Q fixed, insist on moving X and minimize the number of old pair obligations that must be lifted across that boundary. For either installation the minimum is

$$1+B(16,a)=\begin{cases}2 & a=A,D,\\ 1 & a=B,C.\end{cases}$$

There are 22 cases at each price per bank. In the induced graph Q is linked to X. The only other possible neighbor of Q is P4 of grade 16. This follows by reading the two installed tables with the current X. P4 is a neighbor exactly when a hits it. Isolating Q therefore gives the upper bound. When P4 is present, the direct edge and an edge-disjoint second path must both be cut. If P4 misses X, use Q, P4, X. If P4 hits X in this case, the possible middle grade is 160 and one uses Q, P4, P1, X. P1 is 96. These step checks can also be made from the following exact enumeration of middle grades by next actor.

| Next actor | Middle X grades |
|---|---|
| A | 128, 160, 163 |
| B | 163, 196, 228 |
| C | 128, 196, 199 |
| D | 160, 199, 228 |

The [census](refusal/law.py) generates the histories by the original effective-hit recurrence and stationary middle condition, verifies both disjoint routes where needed, enumerates every simultaneous recipient mask, and computes serial peaks by the subset recurrence. It is a finite result about these rosters. No choice of a minimum cut is supplied to an executing system.

## Composition makes the proposed guarantee stronger than intended

Return to P of 77, the obligation to preserve all currently negative comparisons **against W**. Write $R_i=B(W,v_i)$ for the current row, excluding W. Suppose one tries to justify P by unrestricted composition, carrying it also to a positive product made from two named positions and **recomputing** the product from the current occupants on each side. This is a test at the level of formulas. It requires no additional resident for the result.

**Theorem.** For single effective resident writes the following are equivalent.

1. All negative W replies to residents and to all recomputed pair fusions remain negative.
2. The same is true for residents and only those pair products whose input pair is positive on both sides.
3. The entire W row is unchanged.

Proof. The first implies the second since positive production and fusion coincide on hits. For the second, rises at residents are already forbidden. Suppose there is a drop at j. If W is fixed, j must be the destination and the actor i hits W. It also hits j before and after. If W is the destination, its actor i hits W before and after, and j drops only when i hits j. Again i and j hit on both sides. In either case the reply to i stays one. The product of i and j therefore has W reply $1+1=0$ before and $1+0=1$ after, a contradiction. This elementary complement step is [Lean `rigidity`](refusal/Release.lean). Finally a constant row fixes the reply to every co-moving binary combination of positions with the same coefficients, by F8. This proves the first condition. An initially positive product ceasing to be positive would give zero under `produce` and creates no extra rise. Defining commitments on initially *silent* `produce` expressions as well would be a different, potentially stronger condition.

The test is sharp in arity. On the intended first hit both A and X hit W. A acts on X. The X reply drops from one to zero, which P permits. Yet the recomputed positive product of X and A changes from grade 164 to 128. Its W reply goes from zero to one. The original W remains grade 164. Thus the singleton rule admits service while the binary rule already forbids it. No higher order expression is needed. For just this intended single write and a fixed family of old silent linear queries, the exact release list consists of those containing X with odd multiplicity. Only that row coordinate changes. For all coefficient masks on the nine non-W roles, exactly $2^7=128$ masks go from silent to positive, since old silence and odd X multiplicity are independent equations (A also hits W). These are formula masks. They are neither distinct physical obligations nor 128 new actors.

There is an important limit to this argument. The pure F11 name for the old product continues to mean the old product. It is not rebound when a new target is constructed. Re-evaluating the same expression on updated operands is a new query. The persistence of an earlier name cannot justify the new obligation. Conversely a formula presented only as a generated meaning cannot demand admission as an actor.

## Exact prices along the original gate

Count *boundaries across writes* where the listed protection must be lifted. Negative replies in the given class are acquired at every cut and must hold at the next cut unless released. A release can cover all conflicts of that write and protection starts anew after it. An indefinite opt-out would make a different counting problem. The eight hits, with the stationary request inserted, form the measured interval. The opening, correction and closure lie outside it.

![Old and newly acquired silences in the eight-hit script](evidence/rf-history.svg)

* **Q's actually issued middle refusal alone.** One release at the fifth hit is necessary and sufficient for that single claim.
* **All W-to-resident silences.** Exactly three boundaries. Only X changes, starting and ending positive against W. The W replies of A,B,C,D are $1,1,0,1$. Each actor occurs twice, so X toggles six times, three falls and three rises. Only the rises require release.
* **Include recomputed positive pair products.** Exactly six boundaries by the theorem. Every fall now breaks a further old zero. At each of the other two writes the W row is unchanged.

The Q obligation can overlap a W release. On the fifth hit there are 28 rises, 10 falls and 6 unchanged W replies among the 44 histories, with all 16 strict histories in the first group. Thus Q plus the resident rule costs three boundaries for 28 histories and four for 16. Q plus the strengthened rule costs six for 38 and seven for six. These are exact counts with no probability assignment. They count conflicts under stated reliance rules, not physical release signals detected in the source material.

## What is forced

Otherness supplies the sign of a current comparison. Lawful crossing supplies its residual after common transport. Under a specified menu, [78](REPORT-78.md) proves exactly when the old answer cannot change even if the participants keep acting. Those consequences coexist with the original gate in which an enacted negative answer is followed by a positive opportunity. A lasting right on particular roles would require a source of that right, its scope across intervening writes, and an allowed means of ending it. None of these is supplied by composition alone.

[Source and replay ledger](REFUSAL.md) · [E fixture](refusal/RefusalE.obl) · [U fixture](refusal/RefusalU.obl) · [Native reversal controls](evidence/rf-reverse.txt)
