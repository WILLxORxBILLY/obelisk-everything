# 21.13 · Rejoin the common experiment

![The exact entrance rows and four reachable state counts](atlas/06.png)

Use the [512 entrance rows](../19/source/packet.csv) of name 286 in [20 D5](../20/PACKET.md). Initialize the corrected ten-bit point $z$, receiver $y$ and eight-bit exterior $u$ by $(u\bmod64,u\bmod64,u)$. The common transaction chooses G or A. On A select 63 or 94. Both implement the same numerical A. Commission the selected-slot program as a separate continuing register on A, with G leaving that register fixed. The original two parities remain demanded. This explicitly states how the commands are shared. There is no assertion that disjoint banks have been acquired or that the numerical transaction causes the witness to run.

For reproducibility the binary columns acting on $z$ are
$$
 A=(96,80,136,308,522,521,68,131,304,651),
$$
and $G=A\circ R_0$ with $R_0=(1,2,4,8,16,32,640,256,128,320)$. On both choices use columns $(32,16,8,52,10,9)$ on $y$ and $B$ on $u$. The [Python calculation](joint.py) instead builds the two operations on $z$ from the original five and seven turns. All reachable counts below allow all finite issued words from those starts.

<!-- page -->

## 21.14 · Exactly one bit at each refinement

**Theorem.** With those demands the four reachable tuple counts are

| Required outputs at each cut | Values | Fixed binary width |
|---|---:|---:|
| Numerical triple and count parities | 7,956 | 13 |
| Also witness grade | 15,912 | 14 |
| Also witness sign in the fixed calibration | 31,824 | 15 |
| Also signed service target | 63,648 | 16 |

**Proof.** The base count is the finite closure in 20 D5. For an explicit certificate, start with the stated tuples and zero parities. For every newly reached tuple append each of the three letters once. Stop when the queue is empty. Each insertion has a predecessor, the final set is closed, and the space is finite. [Rust](checks/audit.rs) and [Python](joint.py) perform independent closures, using quaternion bits and literal signed turns respectively.

Above the A parity the two shift coefficients have one free bit. Above their sum there is just one central bit. The service sees $C$ once per A and $C^2=-1$, so A count modulo four contributes at most one further bit. These bounds hold at every cut. Append eight A calls. All numerical signals return, as checked on the displayed columns. The count modulo four is unchanged. Every even element of the quaternion group is achievable in eight letters. Indeed eight identical letters give identity, six of the first followed by two of the second also give identity, and interleaving these counts with one crossing gives minus identity. Seven of the first followed by the second gives the mixed product up to sign, and reversing gives its negative.

Finally compare GAGA with GGGG. Both restore $z$ since $(AG)^2=G^4=1$. The other two registers make the same four advances. For an actual loop append four more G calls to each. The parities return, but the A count differs by two. Eight A calls can independently correct the even witness difference. Hence all bounds are attained. The tuples update by permutations, and distinct required present answers cannot be merged.

<!-- page -->

## 21.15 · History, return and consumption

The count table is for the displayed two-shift menu. The ten-shift demand in 20 F6 and its calibrated literal counts are different. Its formal scalar normalization is not assumed in the A-service price here. If exact start and length-$h$ chronology are required and every letter is free, the count is $512\cdot3^h$, or $512\sum_{j=0}^h3^j$ through horizon $h$. Those are counts of histories even when two starts share the same packet. Unbounded chronology has no finite code. An equal product admits inverse synthesis without identifying the original list. Only the sealed one-of-each promise permits decoding that list here.

**Resource ledger for the two-call witness.**

* Eight original positions, 13 E or 10 U mount hits, one positive product birth, and the inverse mount and child discharge on cleanup. Two unused basis positions are retained throughout. Sealing and source acquisition require independent justification.
* The resident pair takes 24 issued operations after birth, 22 hits and two misses. It takes the same again to reverse. Counting individual positive repeated offers instead of primitive signed inverses changes the price. For each reversed direction flag on a hit add two offers. Across the round trip each forward hit is paired with exactly one inverse hit, so the total is $48+44=92$ offers before mount, reads and discharge. The separate, unpadded implementation takes 22 operations forward, with 20 hits. It has a second selection.
* Protection adds four child positions, four births, fourteen writes, five binary answers, zero or two correction hits, fourteen inverse writes and four discharges. The answer register, command issuer and any materialized product scratch are additional resources. Slots count continuing operands. Read depth counts answers. None is a circuit-depth bound.
* The numerical service separately needs the five- or seven-turn advance, the live auxiliary dimensions and the associated exterior, receipt and refusal resources of [Report 19](../19/README.md). A missed scan has to be issued. A missing required event has no mathematical timeout here.

<!-- page -->

## 21.16 · What was checked

**Algebra.** The [proof file](proof/Stock.lean) proves the transfer update, exchange, selector identity, child reduction, indistinguishability and finite quaternion and fault certificates. Its [dependency log](proof/Stock.log) gives the exact dependencies. The mathematical reductions to these lemmas, stock assumptions, controller and operational lower bounds are written proofs. No general formalization of execution is claimed.

**Native.** The [native programs](native) exercise the supplied model and actual word operations. Each uses an explicit issued list. The sign calculation has its own spelled root words. Hit-dependent multiplication is expanded by a generator on known grades, with native admission checks in the resident and separate cases. The recovery tests check the signed branch and its supplied corrections. A driver verifies that reversing just one judgment changes just its satisfaction while preserving the computed verdicts. This covers 41 judgments across seven programs. The small Anchor program has an archived raw certificate failure from an absent import. Removing that import alone permits 36 declarations to check individually in Lean. The [execution log](checks/core.log) and [certification script](checks/cert.sh) keep the two outcomes distinct.

**Countermodels.** The algebraic observation collapse occurs with exact data and continuing mathematically defined slots. Positive production and a closed read resolve order in the sealed program. They cannot force custody, stability of a chosen reference, progress or observed occurrence. The fault code corrects a precisely timed error after all descendants are present. Its own success on a consistently substituted source supplies an explicit negative control.

**Replay.** See the [source and shared proof ledger](LEDGER.md), [exact files](data), [operating instructions](README.md) and [offline viewer](atlas/index.html). Geometry is audited separately from the word proofs. The Schlegel drawing and all views are scientific illustrations with declared charts. Neither the lens nor the viewing time defines a new law.
