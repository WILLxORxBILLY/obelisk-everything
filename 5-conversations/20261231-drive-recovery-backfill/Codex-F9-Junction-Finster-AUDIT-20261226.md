# Independent synthesis: the cost of asking, the cost of reading, and the loss from restricting the record

## 1. F9: degree barriers are an operation-menu theorem

The four new Lean files have SHA-256 prefixes `775158cb`, `24acee9d`, `4547aaab`, `e5e5119e`, matching the framework's reported values. The source reports Lean 4.15.0 core success, no sorry, propext only; this archive verifies the source bytes, not that compiler run.

Let $V$ be an F2 vector space with alternating bilinear $B$, and $T_a(x)=x+B(a,x)a$. Fix the initial anchors. Each fixed-anchor turn is linear, hence any word is a fixed linear map $M$. The reading against the original input is $q(y)=B(y,My)$, a quadratic polynomial in the Boolean coordinates. XOR of such readings is still degree at most two. A product of three independent readings has nonzero third Boolean difference on their independent three-cube: it cannot be produced by this menu. If the anchor interaction graph splits, each component's update only references the readings in that component; the sum has no mixed monomials between components. This is not a limit on arbitrary measurements or a universal restriction on the information already held in y.

If y may be used as an actor, put $f_w(y)=B(y,M_w(y))$ and $p=B(c,y)$. Denote appending letters in chronological order. The identity
$$
p f_w = f_{w,y,c}+f_{w,c}
$$
follows from bilinearity, since the first inserted turn changes the comparison to c by $p f_w$, while preserving the reading against y itself. Single letters implement each degree-one reading. Induction on the number of factors constructs every nonconstant monomial as XOR of words, then sum of monomials represents every polynomial with zero constant coefficient. Thus input-dependent action supplies the missing computational power; the operation manifest must say it is permitted and count its cost. The program is not a single fixed trace of start actors.

There is a separate single-word question. For the four-anchor path, the exact 15 word witnesses in F9One were independently evaluated on all 16 inputs (240 tests). For one interacting pair, allowing all three nonzero fixed actors as well as y, the reachable maps on the three nonzero original inputs are exactly nine; reading vectors are 000, 011, 101, 110, 111. The AND vector 001 is impossible, even with that enlarged actor menu, whereas on only two of the three inputs a constant can be achieved. The seven-letter silent-anchor AND was checked across all 64 alternating matrices on F2^4, all ordered silent anchor pairs and all inputs, 154,624 tests. The general single-word criterion in the source is attributed to an omitted written proof; these cases do not establish it. In particular, "no constant" needs a common-silent input in the target domain. Made.all_present requires closure under every positive move with result retained. No claim that R1, execution inevitability, or F9 cost was derived.

## 2. Ten mutually-other axes are not an informationally complete record

Under the real amplitude signed-permutation interpretation, $P_{x,z}e_b=(-1)^{z\cdot b}e_{b+x}$, addition and dot product over F2. For $a\ne0$ consider normalized $f_\pm=(e_b\pm e_{b+a})/\sqrt2$. A diagonal probe x=0 gives the same expectation for both. A nonzero shift x≠a gives zero expectation for both. For x=a the two expectations differ precisely when $z\cdot a=0$, in which case they are opposite signs of magnitude one. Thus to distinguish all these sign pairs, a fixed signed-Pauli expectation panel must contain at least $2^n-1$ distinct nonzero symmetric shift classes. One pure shift per class suffices for this restricted family, not full tomography. The mutually-other pairing matrix on m axes has rank m for even m, m−1 for odd m; hence m≤2n+1. For n≥4, this is below $2^n-1$. Norm saturation of an expectation frame is not information completeness.

At five wires the source reports exact max 10; its general count uses classical quadratic forms beyond the cited Lean lemmas. Example panel:
$$
(1,0),(0,1),(3,3),(5,7),(7,13),(9,15),(11,9),(13,11),(15,21),(31,5).
$$
All 45 pair comparisons and 310 numerator pairs checked exactly. At shift 17 and base 0, all ten retained expectations vanish for both states, while omitted pure shift (17,0) reads ±1. Seven missing shifts give complete zero records; 22 give equal records. This is a model-level witness, not fresh .obl amplitude certification or device data.

## 3. Junction: eventual identifiability vs all-word horizon vs actual acquisition

Use the pinned graph model: n-cycle, one minority vacancy, majority bits modulo common complement, named legal moves, fixed edge pivots, equality sensor on edge (n−1,0). Legal crossing $B(a,b)=(2a-b,a)\pmod4$ transports token labels by a permutation with known bit additions. For two starts the additions cancel. Track integer signed vacancy displacement d, with virtual label origins at site 0. A sensor comparison is available for displacements in strips $qn+1,\ldots,qn+n-2$, each strip comparing one consecutive pair of original token identities modulo n−1. Equality involving the vacancy is always false. A connected comparison graph recovers relative labels; a disconnected component can be complemented invisibly. This is true regardless of fixed pivot choices.

For all words of length at most L from known vacancy x, the accessible interval is [x−L,x+L]. Strips reached have consecutive indices; n−2 consecutive comparison edges connect all n−1 tokens. Consequently the sharp horizon is
$$
L(x)=\min_{s\in\mathbb Z}\max\{0,x-(sn+n-2),(s+n-3)n+1-x\}.
$$
Writing n=2h+1 gives max((h−2)n+x+2,(h−1)n+1−x); n=2h gives (h−2)n+min(x+2,n+1−x). Check by choosing the closest one or two strip blocks; further translations increase the maximum. Worst start: odd (h−1)n+1; even (h−2)n+h+1. On the seven-ring the maximum is 15. Exact interval enumeration n=3 through 12 independently confirms these expressions; prior direct mod-four all-word partition for n=3..9 also agreed.

For a single run, the visited interval [x−A,x+B] costs at least A+B+min(A,B), attained by a one-reversal walk. At x=0, n≥4, reaching n−2 strips on one side costs at least (n−3)n+1. For strips on both sides write their consecutive indices −a..b, a≥1,b≥0,a+b=n−3. The closest endpoints give A=(a−1)n+2 and B=bn+1, so A+B+min(A,B)≥(n−4)n+4. Equality occurs at b=0: one step forward then reverse to −[(n−4)n+2]. For n=3 the minimum is one. Unified endpoint result is $(n-2)^2$. Adaptive direction choices cannot beat the lower bound: on a shorter branch the observed comparison graph is disconnected; flip one initial component, and every actual response (including refusals) stays unchanged, so the policy follows the same branch. A fixed random seed has the same obstruction. Extra refusals add no label information.

Seven sites, one sensor e6: per-vacancy costs [25,24,25,26,25,24,25]. Install one more sensor e0..e5: worst costs [20,14,11,11,14,20]. Optimal second sensor e2 or e3; e6+e2 costs [11,10,11,11,10,10,11], worst all-word horizon 7. Schedules padded to 11 moves by starting vacancy 0..6:
`+11, +11, -11, +1 then -10, +11, +11, -1 then +10`.
The seven schedules independently separate all 32 relative states per vacancy under actual mod-four moves. Prior separate exhaustive one-reversal search evaluated 175,232 histories, agreeing with interval minima for the one-sensor and optimal two-sensor cases. The second sensor saves 15 crossings (58%) in worst-start actual acquisition, not just in hypothetical prediction depth. All counts assume reading each installed sensor at each position; not physical clock time.

## 4. Finster: a finite-menu global minimum without convexity

The fifth-pass report is at the new framework head. It reports a numerical search only: two cells, four free eigenvalues, ten-word action 6.8 at κ=1/8, formula 97.7% and 250 searches, a source-reported 38% proved floor. The unrestricted optimum is open; this archive does not certify these searches. FOUR §5's harder-model old 99% figure (7.26 of 7.31 at κ=1/7) is corrected in the report; §§1–4 not thereby invalid. The nested exact files remain missing as README specifies.

Independent witness within a prescribed menu: eight octagon directions $\theta=j\pi/4$; set $x_\theta=(I+\sqrt2(\cos\theta Z+\sin\theta X))\oplus(I+\sqrt2(\cos\theta Z+\sin\theta X))$. Eigenvalues $1\pm\sqrt2$, each twice; trace 4. For angle difference with $c=\cos\Delta$, product roots duplicated solve $\lambda^2-2(1+2c)\lambda+1=0$. For c≤0 all root magnitudes equal one; c>0 gives positive reciprocal pair. Under the specified action at κ≥0, the kernel is $K=16κ+C\max(0,c(c+1))$, $C=16+64κ$. At κ=1/8 first row is $[50,14+12\sqrt2,2,2,2,2,2,14+12\sqrt2]$. Independent coefficient check: the two alternating square distributions each have energy 14, cross energy $8+6\sqrt2$, equal mixture $11+3\sqrt2>14$. Signed difference $12-12\sqrt2<0$ gives non-PSD even on zero-mass vectors.

Nevertheless exact global minimum on these eight menu points holds for every κ≥0:
$$
E=16κ+2C\left(\sum_i w_i^2+\alpha\sum_i w_iw_{i+1}\right),\quad
\alpha=(1+\sqrt2)/2>1,\quad w_i\ge0,\ \sum w_i=1.
$$
The bracket equals half the sum of squared pair totals on the two alternating perfect matchings plus $(\alpha-1)\sum_i w_iw_{i+1}$. Each matching's four totals sum to 1, so each sum of squares ≥1/4. Equality requires both sets of totals uniform and adjacent products zero, exactly the two alternating squares. Therefore minimum $8+48κ$, mixture excess $C(\sqrt2-1)/8$. This finite-menu certificate does not solve the unrestricted free two-cell problem or claim a competitor below 6.8.

## 5. Load-bearing connection

The F9 barrier isolates which operations are actually granted. The five-wire counterexample isolates what fixed measurements omit. Junction quantifies the difference between recoverability in principle and acquiring a record in a single allowed history. The Finster example shows that even a small fixed menu can have a nonconvex action while admitting an exact global bound. Across all four, a declared interface, resource budget and relevant domain are indispensable: more power is not inferred from bare pairing, an observed count, or a later completion. These are independent continuation results; none supplies a missing native transcript segment.
