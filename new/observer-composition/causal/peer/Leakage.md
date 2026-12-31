# What five labels disclose

[28-call construction](../internal/mixed/README.md) · [Independent audit](audit-b635dadc.py) · [Measured fibres](audit-b635dadc.log) · [Lean lemma](Leakage.lean) · [Replay](README.md)

In the rank-six mixed strategy consider the actual pivot hit and the four positive polar receipts selected by the residual tree, before the seven extra hits. This is a projection of the delivery. The request history also contains other measurements. In particular the first nine scalar requests may have produced other hits. None of those other measurements are included in this five-label experiment.

**The same five pairs identify one law under the issuer's policy and exactly 424 laws as bare equations.** The policy conclusion is uniform over all possible mixed runs, and the number 424 has a short derivation independent of the search.

## From the issuer

Let the first receipt span the plane $P$. Put $W$ equal to the span of both endpoints of the remaining receipts. Their measured positions are original-coordinate labels. By construction the residual endpoints lie in the orthogonal complement of $P$, and their equations are a certificate of the residual nondegenerate law among all such laws.

For any even residual dimension $d\ge4$, a certificate for a nondegenerate law in that dimension must span the whole residual space. Otherwise its endpoints lie in a hyperplane. The restriction of the true law to the hyperplane has one-dimensional radical. Each extension giving a nonzero coupling between this radical and a final basis vector is nondegenerate. This leaves $d-2$ independent choices of bits. Thus the certificate would admit at least four different nondegenerate laws.

It follows that the labels themselves recover $W=P^\perp$, with no knowledge of the projected frame. Any policy-compatible rival gives this same decomposition, agrees on $P$ by the pivot hit and agrees on $W$ by the certificate. A change of frame within $W$ can only transport the same certificate. All cross terms vanish because the rival also followed that policy. Bilinearity gives identical laws on the entire space. [Lean](Leakage.lean) checks this last implication under the stated decomposition hypotheses. The spanning argument and the rank counts below are written proofs.

## From the equations

Now withhold the assertion that $W$ is orthogonal to $P$. There are still two disclosed complementary subspaces. Among the six coefficients of the four-dimensional restriction, four independent equations leave four possibilities. Independence follows since a dependent row could be removed, contradicting the four-receipt lower bound. Exactly one possibility is nondegenerate. The other three have rank two, as the positive equations exclude rank zero.

* For the nondegenerate restriction, represent the two cross columns by vectors $u,v$ in $W$ using its form. Subtract their contributions from the two pivot vectors. Their adjusted pairing becomes $1+B_W(u,v)$. Full nondegeneracy requires $B_W(u,v)=0$. There are 16 choices of $v$ when $u=0$, and eight for each of the fifteen nonzero $u$. This contributes 136.
* For each rank-two restriction let $K$ be its two-dimensional radical. The cross pairing of the pivot with $K$ must be invertible. This is sufficient too. A radical vector of the whole space first pairs with $K$, killing its pivot component. Pairing with $W$ puts it in $K$ and pairing with the pivot then kills it. The invertible block has six choices. The other four cross bits are arbitrary. This contributes 96 per restriction.

The total is $136+3\cdot96=424$. Every such law admits 36 plus charts. Disclosing that the cross terms vanish therefore changes the verification problem even without a literal list of zero equations.

## Independent replay

The standard-library checker reads only the two decision trees and the extension table. It enumerates the population by the exact truth-table weight and reissues the interleaved requests. The table uses the twelve delivered positive addresses in their specified order. The columns count distinct messages, each containing actual addresses.

| Projection | Messages | Unique law by policy | Unique law by equations | Laws left by equations |
|---|---:|---:|---:|---:|
| Pivot and four | 50,592 | 50,592 | 0 | 424 |
| Final seven | 44,640 | 44,640 | 0 | 104–152 |
| First eleven | 57,040 | 57,040 | 0 | 2–8 |
| All twelve | 57,040 | 57,040 | 57,040 | 1 |
| All twelve sorted | 44,640 | 44,640 | 44,640 | 1 |

Even the complete ordered positive list leaves 2 to 30 possible **pairs** under the actual policy. As bare polar equations it leaves all 36 charts over its one law. The extra information in the order and choice of proof list cannot replace the actual role measurements. None of these observations identifies all events in a past execution.
