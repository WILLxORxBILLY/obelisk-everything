# Formal certificates for the joint record

[Unlabelled inversion](Undo.lean) · [Exact counts](Census.lean) · [Intermediate charge](Live.lean) · [Geometry](Geometry.lean) · [Pooled controls](Charge.lean) · [Replay](replay.sh) · [Axiom audit](lean.log)

## What must survive

The unlabelled decoder sees the state alone. At the root it returns no predecessor. On a viable nonempty prefix it returns the last bound event and the exact prior state. Use newest event first in the Lean lists. If two codes coincide, decoding either gives the same answer. One list cannot be empty and the other nonempty. The last events agree and the prior states coincide. Induct downwards. Conversely, given any encoding separating viable prefixes, define the predecessor on codes of viable prefixes by their unique lists. **Exact decodability is equivalent to separation** on this prefix-closed domain with a detectable root. This general statement works on arbitrary event types. If authenticated source distinctions are part of the event to be recovered, keep them in the alphabet.

For a fixed visible reading, restrict the injectivity argument to that cell. Its number of viable prefixes is a lower bound on the remaining alphabet. Indexing each cell proves the matching abstract capacity. The finite check rebuilds the [44-word language](../../gate/lean/Gate.lean) with E attempted after four successes. It obtains 231 distinct prefixes, with 59 at grade 128. Even retaining the signed future function leaves 28 terminal prefixes in one cell. The signed quotient widths from zero to nine are
$$
 1,2,6,10,18,18,14,10,4,2.
$$
The construction filters the lexicographic word list by each prefix and keeps the ordered suffix-answer list and grade. The [live charge](Live.lean) check applies the ordered-product reading to every prefix on both signed installations of [Report 40](../../service/lean/Terminal.lean). The peak over grade and formal charge is 43. All 24 possible prefixes immediately before E have unchanged grade and charge after E, yet distinct rollback states. A measured scalar cannot authenticate that transfer.

## Two entropy accounts

On the attached sixteen the signed record and complete rollback at cut six are masks $(3,32)$ and $(1,2,32)$ respectively in the original six positions. The Lean test uses low-to-high packed coordinates for the four selected bits. In each complete prefix cell, toggling packed mask 4 gives the unique other route. It reverses the formal answer. Thus, conditioned on this prefix and **any further reading**, the remaining route entropy equals the formal sign entropy. One can index the two possible codes by the sign itself. If their relative masses are $p,1-p$, the normalized all-character loss is
$$
 1-p^2-(1-p)^2=2p(1-p),
$$
half the single-sign F09 loss. The relation persists if only one code is attained. Cut seven identifies the whole route on this attachment.

The Lean counts validate $70,70$ twice and $58,58$ twice at the forward cut. The eight prefix cells are two copies of $(38,34),(32,36),(30,26),(28,32)$. The operator proof specializes the real F09 identity to the two possible signs. Combining the actual counts gives $U=42671/42840$, $0<C<1$ and counted folded $r^2=1199351/1574370$. The shell residual is strictly positive. In the continuous relaxation split each $N,N$ stock in proportions $(1+t)/2,(1-t)/2$ on one prefix and the reverse proportions on its mate, for $N=70,58$. The active address then has $U=1-t^2$ and $C=g(t)$. At $t^2=1/2$ it realizes equal variance. The whole counted fold satisfies neither half radius nor the crossing there.

The formal sign and an actual signed read need not agree. On any fixed cut-six prefix let $(a,b,c,d)$ be the joint counts in row order, with formal rows and measured columns. Define $F$ as the unnormalized drop of formal F09 loss on learning the measured sign, $M$ conversely. With positive margins the proof gives
$$
 F(a+c)(b+d)=M(a+b)(c+d)=\frac{4(ad-bc)^2}{a+b+c+d}.
$$
The entropy drops agree without those factors by the chain rule. Lean proves the latter identity for strictly positive entries. Continuity gives the boundary. Thus a measured read can consume sign and route uncertainty even when the read is imperfect. No measured frequencies are assigned here.

## A second integer obstruction

Pool $K$ whole laps at the original exposures. Require exact pooled row margins, fair signed returns under the new rollback prefix without the edit, and retention of the old prefix's full residual uncertainty once the edit is visible. A new prefix with its edit recovers the old prefix. In an old cell with counts $(a,b)$, editing $(x,y)$ costs unnormalized defect
$$
 \frac{4(bx-ay)^2}{(a+b)(x+y)(a+b-x-y)}
$$
for a genuine split. Equality requires $bx=ay$ including the unsplit cases. Strict binary concavity gives the same equality requirement for entropy.

For one paired outward choice use the two old positive-oriented cells $(38,34)$ and $(30,26)$ and their respective mates $(32,36)$ and $(28,32)$, multiplied by $K$. Under equality the edits from the first two are integer multiples of $(19,17)$ and $(15,13)$. Fairness forces complementary fractions in the mates. If the first multipliers are $a,b$, margin preservation gives $35a+29b=64K$. All feasible solutions are
$$
 a=K-29t,\quad b=K+35t,\quad t\in\mathbb Z,\quad |35t|\le K.
$$
The Lean integer certificate solves all eight sign-count variables simultaneously, including nonnegative bounds and sufficiency. The exact cost is $128(K-t)$ per pair. The two pairs are disjoint, giving minimum $256(K-\lfloor K/35\rfloor)$ changes. Half of each code must be edited below 35 laps. At 35 laps 8,704 changes suffice instead of 8,960. This concerns pooled counts and an available choice on each occurrence. Requiring the margins or entropy equality separately on each lap changes the feasible set.

## Replay scope

Run `bash lean/replay.sh | diff -u lean/lean.log -` from the rollback directory. Set `MATHLIB` to the prepared Mathlib checkout at fc4f59e577feb1a4956671bc04ac18aaaf8cd842 with Lean 4.36.0. The rebuild checks the 512-phase table, recompiles 39 gate and 33 signed results, and audits 42 new theorems. These are mathematical certificates for the declared histories and accounting rules. Neither event custody nor permission to perform a physical measurement follows from them.
