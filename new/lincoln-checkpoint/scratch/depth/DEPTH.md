# What the law fixes with no order, and what it leaves free

Agent-written, Dec 27, 2026. Corrected after two audits (`audit11/AUDIT11.md`; `audit12/AUDIT12.md` for D6).

**The question.** `settle/SETTLE.md` ended with "the law without an order fixes none of this". So: what does "every positive pair performs" fix in every order, and what is free?

**Premises.** A finite start that holds a positive pair. An item is how it was made (F13, F14): a start item, or [u, v]. Results are kept and nothing is replaced (decision 2). One item per ordered pair, no copies (F14 leaves O14.1 open, so this is a premise). A run is a sequence of single acts (F20). An allowed act stays allowed. No positive pair waits for ever ("complete").

**D1. What there is, is fixed.** Every complete run makes exactly the same items: all whose every act was on a positive pair. [Lean, any size: `ByDepth.lean`, `same_in_every_order`. Complete runs exist exactly when the start holds a positive pair: `audit11/Exists.lean`, `complete_run_exists_iff`]

**D2. Depth and size are facts about an item.** Depth: the longest chain of acts behind it. Size: the start items used, with repeats. The items of depth at most d are the items of round d, and their counts obey the round rule. [Lean: `rounds_are_depth`, `once`, `round_rule`]

**D3. But a sort is an order under another name.** One complete run of single acts holds, at certain moments, exactly the items of depth at most d, for every d in turn. [Lean, by the auditor: `sort_is_a_schedule`] The same goes for size. [Computer, and by hand] So to read shares along depth, or along size, is to choose a complete order. The first version said that results on rounds "need no order". That was wrong. `MEASURE-FROM-THE-PROCESS.md` line 13 stands: "Every share and weight result depends on this choice".

**D4. Two natural orders disagree.**
| | more than three meanings that hang together | one pair |
|---|---|---|
| oldest first (depth) | shares end equal | shares swing for ever, in a way that depends on the start; an equal start stays equal |
| smallest first (size) | shares end equal only from an equal start | the same |

*By size* [written proof, completed by the auditor]. Let A(z) be the sum of (items of size n) z^n, by meaning, with all amounts at least 0. Then A = z x_0 + M(A). At the largest z_c, with A_c, the table 2K(A_c) has largest value 1. Its vector v gives the shares of the very large items, with size n weighted by z_c^n. (Plain shares by size can alternate for ever: from x, y the even sizes hold only x + y, and the odd sizes none.) Since 2K(v) A_c = v, the start's shares can be read back from v whenever K(v) has an inverse.
- One pair: always. The determinant is 2abc.
- Not always: on the 36-meaning family (three pairs) K(v) has 15 negative values at the equal start and 16 at a start from 3 to 10^9. So it has no inverse somewhere between. There, two different starts have the same v. [Auditor, 40 digits; the 15 and 16 checked by my own code at 50 digits] It takes a very unequal start. On the other families none was found, and there is no proof.

**D5. One pair by size is a triangle.** The shares a, b, c of the very large items are the sides of a triangle, always acute, and the amounts at z_c are half the cosines of its angles. From x, y the sides are √3 : √3 : 2. [Algebra]

**D6. Shares are completely free.** Let S be the reached meanings, hanging together, and let p be any positive shares on S. Then some complete run, each pair once, has shares that tend to p. [Written proof, mine; audited: it holds. The auditor adds, in a written proof that nobody else has read: "hanging together" is not needed, shares of zero can be reached too, and shares can also wander for ever]
1. Go oldest first until there are N_0 items. Ratios across a turn stay bounded (`settle/SETTLE.md`), so every meaning has at least cN_0 items, with c > 0 not depending on N_0.
2. From then on, at the n-th act: if n is a square number, perform the pair that has waited longest. Otherwise make the meaning w that is furthest below p(w)N.
3. That is possible. At least 2x(u)x(w + u) ordered pairs make w, and at most N of them are used. Until N reaches 2N_0 / min p, each count is at least cN_0, so there are more than enough pairs if N_0 is large. After that the counts are near p(w)N, and there are again about N² pairs.
4. A meaning above its target is not made in step 2, except by the square-number acts. So its surplus falls, and by N = 2N_0 / min p every surplus is at most of order √N. Then every count is p(w)N up to order √N.
5. The square-number acts perform every pair in the end.
[Computer: three targets on one pair, three on a family of 10, 120,000 items, each target met to three decimals]

**So.** Run as the algorithm (F16): given the law and a start, "does this item ever exist?" is forced, yes or no. "What share does this meaning end with?" is free, for every positive answer. The law gives what there is. Every statement about amounts in the long run needs an order as well.

**Not claimed.** That depth or size is Obelisk's own order. Both are read from the derivation, which decision 4 does not let selection read.

**Earlier work.** Same items in every order: `noclock/NoClock.lean`. "The order inside a round does not matter": `CHAIN.md` line 274 and `related/Pusey-third.md` line 73. Items as trees: `audit3/AuditKeeper.lean`. Counting by size over all terms: `MEASURE` lines 150 to 164, "a supplied choice of counting". `SEQUENTIAL-TRACES.md` line 31 says that the rich process "needs the rounds". D1 shows single acts give it too, if no pair waits for ever. Outside: Drmota, Lalley and Woods (counts by size).
