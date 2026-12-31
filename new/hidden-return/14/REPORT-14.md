# Obelisk 14 · When does a return count?

**Hidden return · Fourteenth report**\
[Animated atlas](atlas/index.html) · [Spectral test](MODES.md) · [Finite windows](WINDOWS.md) · [Active evidence](RETURN.md) · [Evidence ledger](LEDGER.md)

**A clock can be forced even when neither sign has a predictor on the permitted graph.** Theorem 14.1 computes a bound from the rational observations whenever a test of joint shift equations succeeds. It covers branching graphs beyond [Report 13](../13/DECISION.md). On a second class, including graphs where that test fails at every depth, Theorem 14.4 gives a sharp common clock of twelve. Eleven recipes suffice and the least C rank is one or two.

**General three-probe decidability remains open.** For one fixed strictly noisy rational input, even the better of two ranks on a supported orbit can be arbitrarily large. The same input admits a small certificate. Thus a proof by bounding the ranks of all witnesses cannot work. This does not rule out computing the least sufficient rank.

![Two forced four-date equations. In the right trial a locally admissible word conceals a contradiction.](atlas/01.png)

A separate fixed-policy experiment gives the exact cost of verifying a private return from trusted active differences. At two sites in four rounds the joint service with site flags needs five ordinary states or nine with reversible updates. Two verdicts alone need eight reversible states. A complete ordered record takes 81 values.

<!-- page -->

## 1 · What the experiment supplies

Use the [Report 13 contract](../13/REPORT-13.md). One preparation, three deterministic pre-action signs A, C, B, one silent wait W, at most two releases. The first read has a compulsory **actual undo to its source**. Promised legal commands, the decision to issue one, disclosed waits, measured responses and permitted receipts are separate. Every entrance date is legal. A fair sign pair at specified mean $x$ has cells $(1+yzx)/4$ at $y,z=\pm1$. Adaptivity selects branches of these same cylinders. There is no distribution over commands.

With primes for one wait, the full data order is
$$
\begin{array}{c|rrrrrrrrrr}
 &0&1&2&3&4&5&6&7&8&9\\
 &AC&AB&CB&BB'&AA'&CC'&AB'&CB'&BA'&BC'\\
 E&k&b&c&d&a&e&f&g&j&i
\end{array}
$$
Subsets are allowed. A constant AC tail from gap two in at least one orientation supplies $k$. For a finite permutation, adding whole orders to the later date implies **saturation** $E A_s C_t=k$ for every pair of dates. Reject conflicting supplied comparisons. A negative index in the proof grants no reverse command.

Average phases and apply a common fair sign. Finite existence is exactly a finite mixture of signed cyclic words with the given means and all saturated lags. Conversely take the word, phase and sign as the physical state. Rotate on W, implement identity reads with identity undo. This constructs a representative, without certifying what another apparatus did internally.

On a stationary law write $d_C$ for the dimension of the span of all shifts of C. A balanced $r+1$ block has equal prefix and suffix laws and meets all internal comparisons. By [13 A1–3](../13/DECISION.md) a singular C Gram on such a block is equivalent to finite feasibility at $d_C\le r$. On different orbits one may instead choose the cheaper endpoint and bound the maximum of those ranks, $r_{\rm mix}$. Either bounded test terminates.

<!-- page -->

## 2 · Which extension is being tested?

**Proposition 14.2.** For saturated windows with no rank restriction, passing every balanced test is equivalent to a stationary two-sided sign process satisfying all requested means. For each passing length, the overlap flow is stationary on words of that length by cyclic decomposition. Take a diagonal limit of its finite marginals on the finite alphabet. Every fixed comparison survives. Conversely restrict. Closing each sampled block of length $n$ by repetition also gives a finite law preserving every AC offset, since even the wrapped pair is internal. Only one in $n$ step edges is replaced, at cost at most $2/n$ per mean. Compare [10 §5](../10/REPORT-10.md). That construction approximates the target.

* An eventually periodic **joint column** with a common bound on transient and period over all starts gives exact finite feasibility. Move beyond the transient, saturate by repeats and mix the finitely many tails.
* In fact $s$ initial atoms with arbitrary deterministic infinite responses already suffice. Across these atoms there are at most $8^s$ columns. Some block of $8^s+1$ columns occurs twice arbitrarily far apart. Compare A in the earlier copy with C in the later copy, reversing their roles for the opposite tail. All pairs inside the block are now saturated. Between two equal columns inside it take the first occurrence inclusive and the second exclusive. Repeating preserves the closing edge on every start. Order at most $8^s$ suffices.
* Under stationarity almost sure eventual periodicity gives a countable mixture of periodic orbits. For fixed period the chance of any violation at or after time zero equals that at or after time $n$ on that invariant eventual-period event, hence is zero. Take the countable union over periods. Unbounded periods need not supply a common clock by this argument.

A fixed cap on the transient or the period alone must be interpreted carefully. The proofs use the same dated pair laws at every entrance. No conclusion about restoration of an unobserved private point follows from closing a response word.

<!-- page -->

## 3 · One direction can conceal infinite memory

**Proposition 14.3.** Offer the ten means with only $g=j=t$ nonzero, $0\le t\le1$. Offer the A-then-C tail, **without** its opposite beyond one. There is an infinite stationary process and every raw finite horizon has a finite reversible fit. A finite recurrent fit to the entire contract exists exactly when $2t\le1$. For $t>0$ in this range the least order is three.

With weight $t$ take iid fair signs $Z_i$ on a bi-infinite tape, $C_i=Z_i,B_i=Z_{i-1},A_i=Z_{i-2}$. Otherwise use independent tapes. The shift is invertible, the reads can be identity and all offered cells agree. A sufficiently long circular iid array works on any bounded horizon. But $C_i A_{i+2}$ has mean $t$ and is unoffered. Saturation would give
$$
 g+j=E[B_{i+1}(C_i+A_{i+2})]\le E|C_i+A_{i+2}|=1+k=1 .
$$
Conversely on a three-cycle sample independent fair A and C arrays. With weight $t$ set $B_i=C_{i-1}$, with another $t$ set $B_i=A_{i+1}$, otherwise use independent B. All comparisons follow by independence of distinct slots. At order one or two $BC'=CB'$ in mean. Thus $t>0$ excludes both. For $t=0$ order two works and one fails on the self steps.

Even almost sure eventual periodicity under an arbitrary preparation cannot evade this obstruction. Move just one of the two dates of a missing comparison ahead by $n!$ after shifting both dates into the far future. The probability that the later sample differs from its unshifted version tends to zero by eventual periodicity. Hence the displayed inequality still holds in the limit. Strict noise is compatible with failure, for example $t=3/4$.

The remaining results concern saturated extension except for the explicitly augmented return service. [Appendix A](MODES.md) looks for a computable period. [Appendix B](WINDOWS.md) bounds a **minimum** when arbitrary solutions can have no such bound.
