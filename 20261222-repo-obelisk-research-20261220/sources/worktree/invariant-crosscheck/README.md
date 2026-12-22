# What can a third profile force?

[Rotate the construction](five.html) · [Lean](Outside.lean) · [Checks](check.log)

December 17 cross-session review. Screened recent responses from 33 other main threads and 227 agents, including archived history and indexed threads since December 12. Four agent windows lacked assistant text. This samples recent turns. For earlier history see the [broader screen](../anonymous-continuation/session-compass/Review.md). The proofs below have separate verification scopes.

## The Outside Witness Theorem

Let B be symmetric and Boolean with silent diagonal. A profile is the entire row of an existing position. Counting different profiles never identifies the positions themselves. Set K(x,y) positive exactly when profiles differ and B(x,y) is negative. Applying this definition twice is a mathematical test, with no physical recursion required.

By [Obelisk.recovery_iff_constant_on_fibres](Recovery.lean#L7), for fixed B a decoder of B rows from K rows exists exactly when identical K rows imply identical B rows. [Lean](Outside.lean#L14) proves this holds iff every positive pair has a distinguishing probe whose profile differs from both endpoints, equivalently K(K(B)) = B. Probes duplicating an endpoint cannot help. For a positive pair the two K rows are both silent on both endpoint classes. Elsewhere K flips both answers. A negative pair with different rows already separates at its own endpoint. This gives a uniform inverse on tables passing the test. K itself requires the original direct answers to construct. The earlier [D alone](../fixed-point-otherness/README.md) omits them.

## The Isolated Triangle Theorem

Add just positive-pair closure. For B(x,y)=1 some z has row equal to the pointwise disagreement of the x and y rows. [Lean](Outside.lean#L85) proves that the preceding criterion fails iff an isolated triangle of profiles exists. The three profiles see each other and no outside profile sees any of them. If no third profile distinguishes x,y, every outsider answers 00 or 11. For a 11 outsider t, closing x,t supplies a witness answering 10. Its row could equal y only if t had z's row. Hence every outsider beyond the triangle gives 00. Conversely an isolated triangle hides all three positive pairs. No finite bound, global addition, separation axiom or choice of next interaction is needed.

## The Ten Profiles Theorem

Under the same closure, even ONE positive pair x,y with an outside witness w forces an induced copy of the ten charges in the [pentagon study](../anonymous-continuation/generated-reference/README.md). The bound is sharp. This is a written proof with a [finite check](check.py), separate from the Lean theorems.

Orient x,y so w sees x alone. Since w and y have different profiles, some t sees exactly one of them. None of x,y,w does that. Label x=12, y=23, w=14. Give t the label i5. Pick i in {2,3} if t sees y and {1,4} otherwise. In either case choose the endpoint belonging to 12 iff t sees x. Thus the four labels form a tree on five marks, with comparisons exactly incidence at one common end. The marks are proof coordinates.

For any path in this tree, its end pair is represented by a row. Induct on length, joining the last edge to the shorter path. Indeed a path's row is the pointwise disagreement sum of its edge rows. Against any tree edge the answer is the parity of shared ends with the path's end pair, since internal marks occur twice. The last edge therefore compares positively with the shorter path, licensing each induction step. By symmetry the same cancellation computes comparisons between any two resulting paths. No sums of arbitrary negative pairs were postulated.

The ten end pairs have different rows. Adjacent pairs distinguish themselves. For disjoint pairs, join an end of the first to the unused fifth mark. This probe sees just the first. The ten pairs alone satisfy closure since 12 and 23 generate 13, up to permutation. Thus ten suffice. Taking 12,23,34,45,51 exhibits a pentagon. No particular pentagon or history is selected.

## Where the sessions meet

* [Two extensions](codex://threads/01a267da-5bd6-7c51-bf2e-f64102058b6e) leaves disagreement conditional. [Probe deletion](codex://threads/01a27121-e1d3-7c90-bca8-7a13e392a77b) gives a route under extra recovery requirements. [Third witness](codex://threads/01a267c5-5c63-7a83-9d43-d949105ef3ca) shows external visibility is independent of the existence of a distinction.
* [Fixed point](../fixed-point-otherness/README.md) demands every pair with different rows be positive. The ten-profile witness rules this out since y and w differ yet compare negatively. Under positive closure and a positive pair, fixedness gives exactly three profiles. Failure of fixedness alone does not force ten. A triangle plus silence has four profiles.
* One correction matters for recovery claims. The [operand note](../consciousness/operand/README.md#L38) overlooks 11. Both equal-input rows cancel the coefficient. By Obelisk.recovery_iff_constant_on_fibres the complete next-reading map leaves four candidate rules, requiring two bits to identify an unrestricted rule. See the [calculation](../minimum-recovery/SESSION-JOINS-2026-12-17.md). The specific two-circuit example survives.

Next test which restrictions of the disagreement law to existing probes suffice to force the ten profiles. With no closure the four tree edges alone already witness the distinction. With closure but no outsider the triangle suffices. A sharp test is whether all ten can still be compelled if each generated row agrees only on the four tree probes. Matching restrictions alone does not establish comparisons between generated rows.

Run `sh replay.sh` here. The four count columns in check.log group tables by (closed, outside criterion) in order 00,01,10,11. The final four lines enumerate the possible t signatures and masks of generated rows. Only Recovery.lean and Outside.lean were checked in Lean in this review.

## The Four Probe Theorem

The proposed weakening above has a sharp answer. Ten distinct signatures are still forced. Extend each tree path by one seed edge at a time. Every comparison authorizing an extension involves a seed, and canceling internal marks works on the four seed coordinates alone. Different end pairs have distinct signatures since the symmetric difference of their endpoint sets would otherwise have equal membership across each tree edge, hence be empty or all five marks. All five is impossible by even size.

The induced geometry can fail. Keep all comparisons involving the four seeds in the ten-pair model and delete every positive comparison between nonseeds. Every remaining positive pair still has a representative for its disagreement on all four probes. The resulting graph has vertices of degree below six, so cannot be the ten-charge geometry. The final line of check.log verifies the example. Next isolate the minimum additional comparisons required to certify the geometry when the signatures are fixed.

## The Missing Comparisons Theorem

For exactly ten positions with the ten fixed signatures, every nonseed pair sharing an end can independently be present or absent. Disjoint pairs cannot be positive under the weakened law since their four-end signature is absent (the same tree argument separates all even subsets). Thus by Obelisk.recovery_iff_constant_on_fibres, with the whole labeled law as target and the signatures as reading, the minimum extra binary reports are exactly 9 or 10. Indeed there are 30 incident pairs in total, and 24 minus the number of adjacent seed pairs touch a seed. The four trees have 3 or 4 adjacent seed pairs. All remaining bits are independent, so omitting any one of them from direct tests leaves two laws identical on every queried entry. Reading them all suffices.
