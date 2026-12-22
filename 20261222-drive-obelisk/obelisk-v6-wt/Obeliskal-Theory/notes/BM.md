# How much memory can be reused?

*Boundary Memory, BM-001 through BM-019 · handoff frozen 11 December 2026 at 01:09:38 Chicago time*

A device can answer every question on a list if it knows in advance which question is coming. Can one device with the same memory answer them all as the questions arrive? The boundary-memory studies give a four-preparation example where that change of quantifiers costs a classical state.

These are results reported in a frozen, mathematically self-reviewed handoff. The archive contains written arguments, arithmetic certificates, corrections and failed attempts. The audit here verifies the archive and locates its claims. It adds no Codex turn, Lean proof or independent mathematical review.

## One word at a time, or one machine for all words?

In BM-001 through BM-004 the preparation is a planar qubit with row vector \(v=(x,z)\) selected from the four signed coordinate directions scaled by \(\lambda\). The operations are

\[
 A=a\begin{pmatrix}1&0\\0&-1\end{pmatrix},\qquad
 B=b\begin{pmatrix}0&1\\1&0\end{pmatrix}.
\]

A coordinate probe \(c\) returns \(r=\pm1\) with probability \((1+rv_c)/2\), then resets to \(\lambda r e_c\). The classical competitor must carry all persistent information, including any controlling register, in its state count. It uses one encoding, one readout system and fixed stochastic transitions for the two operations. The permitted histories include choices based on earlier outcomes.

For \(0<a,b\le1\) and \(0<\lambda\le1/2\), the reported exact conditions are

| Requirement | When three classical states suffice |
|---|---|
| A separate model for each individual word | \(ab\le1/\sqrt3\) |
| A common model reusable under composition | \(a^{-2}+b^{-2}\ge4\) |

At \(a=b=3/4\) the product \(9/16\) passes the first test, while \(32/9<4\) fails the second. Four classical states are necessary and sufficient for reuse. The predictive table still has nonnegative rank three, and the given quantum system has dimension two. Noninvertibility alone, failure of snapshot closure and connectivity alone had each proved insufficient to explain persistent memory. The extra demand here is keeping the *same* positive transition model under composition.

This example uses a coordinate swap. The other four-state cutoff in the book uses the reflection \(\theta\mapsto\pi/3-\theta\) and a different test. Its threshold belongs to that experiment.

*Sources* · BM-004 main report, lines 32–72, 269–433 and 486 onward. CLAIMS-AND-STATUS.md, lines 7–14.

## What finite probability data can exclude

**BM-005 and BM-006.** On the 24-entry probability table for the identity and the two individual operations, the sharp distance to a common three-state competitor at \(a=b=3/4\) is \(\lambda(8-\sqrt{61})/24\). A Gram lower bound requires adequate preparation and readout capacity to be sharp. At full visibility this capacity fails above balanced strength \(s_c\simeq0.7539361652\).

**BM-007 through BM-011.** Local certificates and a global cover gave the balanced one-step minimax distance \(0.00485873661567\ldots\) at \(a=b=3^{-1/4}\), \(\lambda=1/2\). Within the separately feasible word domain, the reported unique maximizing design is asymmetric. The values \(a\simeq0.7603085813,\ b\simeq0.7593630841\) on \(ab=1/\sqrt3\) give \(0.00485876302124\ldots\) at the same visibility. Its gain is about \(2.64\times10^{-8}\). The decimals abbreviate algebraic certificates. This small probability difference carries no sample-size guarantee.

**BM-012 through BM-014.** The quotient pencil separates optimizer families. The one-step classification extends across the recorded parameter interval \([0.742,0.766]\), with a transition near \(0.7482388261\). The ratio \(\operatorname{tr}([A,B]^2)/(2\det(B-A))\) concerns the quotient operators in the specified class. A universal bound of one fails. Adding the ordered words \(AB,BA\) changes the objective. At \(a=3/4,\ b=4/(3\sqrt3),\ \lambda=1/2\), their activation weight is about \(0.4774401356\). Persistence of the invariant immediately above onset was reported for a nonzero interval whose length remains unevaluated.

*Sources* · CLAIMS-AND-STATUS.md, lines 15–41. BM-009 and BM-010 main reports, opening results. CHECKPOINT-MAP.md identifies the dependencies and subsequent closures.

## A hidden triangle and one sharp exception

**BM-015 through BM-019.** At the same design, with both sequence orders at full weight, the unrestricted distance in the original three-state model satisfies

\[
0.0076389 < d_{\rm native} \le 0.00773455045726281 .
\]

The feasible upper model is reported as a strict local minimum. Its global optimality is open. A contrast-only relaxation admits \(0.00763873\), leaving a gap greater than \(1.7\times10^{-7}\) to the original optimum. That relaxed point cannot be lifted to the full probability model. A convex mixture may require a persistent choice of model. The choice consumes memory too.

A separate reconstruction result assumes saturation \(P=1\), Gram floor \(G\succeq(2/5)I\), positive pencil coefficient \(h\), full-rank initial contrasts and an interior minimum of the pencil quadratic. If the gate traces differ, observable affine drift then fixes the hidden response triangle up to renaming. Equal traces admit two distinct triangles with nonzero drift and identical answers to **every finite word**. The affine aspect invariant in BM-019 differs from the earlier path trace ratio. This is a precise limit on what a record can reveal even when that record includes all future response laws.

The accepted BM-019 cover records 697 nodes and 349 excluded leaves, with no open node at the stated lower bound. The stronger trial levels \(0.007639\) and \(0.00764\) retained 560 and 665 open boxes respectively. The global continuation from onset, the complete minimax value and the operational identification with a particular Obelisk engine remain open.

**Corrections preserved.** BM-010 supersedes stale balanced labels with the asymmetric certificate. BM-016 corrected stale-bound bookkeeping. BM-018 corrected the direction of rounding for lower bounds. BM-019 restored the Gram-floor premise in a resampling test and corrected a serialized tuple/list comparison without changing the exact numbers. Failed sufficient tests supply no new realizations.

*Sources* · CLAIMS-AND-STATUS.md, lines 42–70. BM-019 HANDOFF.md, lines 16–34. CLOSED-ROUTES-AND-REPAIRS.md, lines 24–39. OPEN-QUESTIONS.md, lines 3–35.

## What the second inventory verifies

The ordinary survey skipped files over 200 MiB. This separate streaming check covers the 334,209,791-byte frozen ZIP. All 3,862 direct members passed their recorded CRC and size checks. Their 1,246,323,022 decompressed bytes yield 2,797 distinct SHA-256 values. All 3,857 entries in SEAL.json, 3,856 entries in the main SHA256SUMS.txt and 289 entries in the earlier bundle's manifest match. These sets overlap. The seal excludes its own file and four post-seal receipts. The seal also identifies the BM-019 checkpoint by digest.

The 19 main reports are mapped in reports.tsv. The member index gives paths relative to the common ZIP root in audit.json. Across 297 research-note files, formulas.tsv identifies 4,177 delimited TeX occurrences and 3,930 candidate plain algebra lines. statements.tsv identifies 292 statement and proof openings. Repeated copies retain their own locations. The lexical rules can miss informal arguments and flag nonmathematical lines. All line and column numbers start at one.

No archive code was run and no payload was extracted to disk. Nested ZIPs are counted as opaque direct members. Session reconstructions, private context, command records and computation output were treated as metadata only. The original seal records that the earlier verbatim conversation was incomplete. This handoff cannot substitute for that conversation.


[The nineteen reports](../sources/BM/reports.tsv) · [Member digests](../sources/BM/members.tsv) · [Formula locations](../sources/BM/formulas.tsv) · [Statement locations](../sources/BM/statements.tsv) · [Archive audit](../sources/BM/audit.json)
