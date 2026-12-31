# Blueprint 15 · Reading a walk back in time

[Atlas](visual/index.html) · [Execution and costs](ACCESS.md) · [Restoration proof](math/README.md) · [Lean guide](lean/README.md) · [Replay](REPLAY.md)

**A single supplied program can advance positive masses, take ten timed readings, recover the initial pairing, use a private reply to engage the next recipient and undo the entire computation.** The history matters. In one experiment, dropping just the eighth reading removes every observed trace of a change at the two rightmost cuts. In another, two different inputs have the same entire table after one tick. These are different losses with different repairs.

## 1 · The experiment

Load 21 independent mass registers subject to a preparation promise, three installed response registers, a public choice of margins and eight comparison axes. The mass is measured in units of $1/24$. The program computes four new tables by the historical sealed rule. It has three fixed vertical taps. After each tick it takes one scalar from each scheduled tap.

|Tick|Denominator|Taps in order|Numerator widths|Stored bits|
|---:|---:|---|---|---:|
|1|96|1, 2, 3|7, 7, 7|21|
|2|384|1, 2|9, 9|18|
|3|1,536|1, 2, 3|11, 11, 11|33|
|4|6,144|1, 2|13, 13|26|

The data path is **declared masses → load → advance → activate and sample → unwind all four work tables → check ten receipts → decode → discharge initial mass rails → act on the result → undo**. On the accepted path the decoder can use the ten numerators, reference selector, guard bit, constants and clean scratch. There is no incoming hidden matrix. After a successful discharge, all 105 working bits of the input table are zero. Reversal starts from this delivered packet with its installed environment. It does not read a checkpoint of the initial table.

The tests use two public references. Base has one count per cell and three more at $(5,5)$. Its row counts are $(6,5,4,3,2,4)$ and column counts $(1,2,3,4,5,9)$. II has twelve each at $(1,3),(2,2)$. Its row counts are $(0,12,12,0,0,0)$ and column counts $(0,0,12,12,0,0)$. Every nonnegative integral table of total 24 with either pair of margins is admitted under its respective selector. All ten alternating square directions are possible around Base. The native circuits assume that preparation contract. A false selector or an out-of-class table is outside the guarantee.

![I and II on the folded mass triangle](visual/walk.svg)

## 2 · From PairFold to the ten readings

Use the [historical generator](peers/PairFold.lean) and the discrete step of [Walk](peers/Walk.md). The integer numerator evolves by $S=4I+\mathrm{sealedL}$. For each occupied pair $(i,j)$ with $0\le i\le j<6$, send its numerator once along each of four attempted moves. Move one coordinate by one, clamp to $[0,5]$ and sort. At equality the two moves in the same direction have the same destination, accounting for the doubled diagonal temperature. At an outer wall the blocked move stays in place. This gives the sealed stencil column by column, conserves physical mass and scales numerator totals by four. Advancing both coordinates simultaneously would implement a different operator. The Lean theorem `PF.rooted` connects the 21 integer outputs to the archived rational definition. Rust independently uses flux differences.

For a table $X$ of counts with public reference $R$, put $V=(X-R)/24$, extended by zero below the diagonal. Lift to $W=(V+V^\top)/2$ and take double prefixes $H_{ab}=\sum_{i<a,j<b}W_{ij}$. The two initial margins of $V$ vanish. At $a<b$ the reflected part sums complete columns to zero. Thus
$$ U_{ab}=48H_{ab}=\sum_{i<a,j<b}(X-R)_{ij},\qquad 1\le a<b\le5. $$
For propagation extend $U$ symmetrically with zero diagonal. For triangular reconstruction use the **strict upper part alone**, zero everywhere else, including cuts 0 and 6. These extensions play different roles. Taking mixed differences of the latter recovers every signed cell. In particular the ten coordinates are free on the signed space. Nonnegative preparations must satisfy the cell inequalities.

The lifted difference retains zero marginal by the reflecting law. Summing the stencil across the boundaries of a prefix gives
$$ H(t+1)=(AH(t)+H(t)A)/4 $$
for the five-cut path adjacency $A$. The diagonal after tick zero must be evolved too. At cut $k$ its entry is the physical difference of the cumulative vertical masses because both coordinates lie below $k$ exactly when their maximum does. In integer units let $LZ=AZ+ZA$. Reading $(t,k)$ gives the **absolute** numerator $\sum_{i\le j<k}(S^tX)_{ij}$. After subtracting the known reference numerator its residual is
$$Y_{t,k}=(L^tU)_{kk}/2.$$
No scalar acquisition uses an off-diagonal prefix.

![Exact sensitivity of each scheduled reading](visual/history.svg)

## 3 · Exact decoder

Order the residuals $y_1,\ldots,y_{10}$ by the schedule. Order the ten columns by $12,13,14,15,23,24,25,34,35,45$. The plate gives the matrix $M$ with $Y=MU$. Each column can also be obtained by running the physical numerator stencil on a signed unit square. Its determinant is $-12$. Explicit inverse rows are

$$\begin{aligned}
U_{12}&=y_1 & U_{13}&=y_4\\
U_{14}&=y_6-2y_1-3y_2 & U_{15}&=y_9-y_4-4y_5\\
U_{23}&=y_2-y_1 & U_{24}&=y_5-2y_4\\
U_{25}&=4y_1+3y_2-3y_3-3y_6+y_7 & U_{34}&=y_1-y_2+y_3\\
U_{35}&=4y_4-y_9+y_{10}/4 & U_{45}&=-3y_1+2y_6-y_7+y_8/3 .
\end{aligned}$$

Substitution on ten basis columns proves the inverse. The two special divisions are exact on honest records. Retain all 98 scalar bits, subtract the first nine reference values modulo 64 and the last modulo 256. Drop the two low zeros of that last difference. Multiplication by 43 implements division by three modulo 64. A signed six-bit lift is unique since $|U|\le24$. A tighter bound is 12 by the two fixed margins. Write $F$ for the strict triangular extension. The decoder adds
$$F_{i+1,j+1}-F_{i+1,j}-F_{i,j+1}+F_{ij}$$
to each reference count modulo 32. The true answer lies in $[0,24]$. XORing this prediction into the old rails clears them exactly. The Lean result `PF.accepted` covers any two matching 24-unit tables for the arithmetic specification.

The supplied schedule works on the whole ten-dimensional signed space. Fewer than ten linear scalar observations cannot inject that space. The sharp placement theorem belongs to Ground. On the finite Base class discreteness even permits deleting reading 1 alone or reading 4 alone. This does not imply that either deletion preserves arbitrary rational histories.

## 4 · What physically changes the next action

In [the guarded version](guard.py) the same fixed circuit samples all three installed **identity registers** before and during a pulse. Only the selected scalar is acquired. An effective pulse licenses writing its numerator. The receipt contains both the slot and a reversible phase counter. The second contact also supplies a private bit $b$. The response rule, supplied explicitly as program logic, sends the next effective pulse to
$$ 1+\big(b\mathbin{\mathrm{xor}}[U_{23}\ne0]\big) $$
if every acquisition passes. The two continuation opportunities are issued in a fixed order, each gated in the native expressions. On failure neither recipient changes and the original rails remain. This next contact records its own identity and reply without taking an eleventh scalar.

|Preparation|Tick 1|Tick 2|Tick 3|Tick 4|Recovered change|Next when $b=1$|
|---|---|---|---|---|---|---:|
|II|0, 0, 36|0, 36|0, 120, 540|120, 780|0|2|
|I|0, 12, 48|0, 36|36, 228, 648|120, 780|$U_{23}=12$|1|
|Base|3, 11, 23|12, 44|44, 168, 360|176, 672|0|2|
|Odd|3, 11, 23|12, 44|44, 168, **363**|176, 672|$U_{45}=1$|2|
|Late|3, 11, 23|12, 44|44, 168, 360|**177, 676**|$U_{15}=1$|2|
|Negative|2, 10, 23|12, 44|39, 160, 357|176, 672|$U_{12}=-1$|2|

I and II are the [original preparations](peers/Pairs.lean) in the indicated bins. I has twelve each at $(1,2),(2,3)$. Their initial $H_{23}$ difference is $1/4$. Both tick-one gaps are $1/8$. Changing just $b$ on II leaves all ten values fixed and sends the continuation to 1. The change in Odd is only $3/1536=1/512$ at one opportunity. Every initially odd band is invisible to **all** tick-four endpoints by parity. Even the complete tick-four endpoint map has rank only three. Its largest tie on the Base lattice has 375 members. The [mathematical supplement](math/README.md) exhibits the remaining even-band dependence and the exact ranks.

![Which contact survives the same readout](visual/contacts.svg)

## 5 · Where reversal actually comes from

There are three separate inverse problems.

1. **Recover the numerical input from ten readings.** With the known margins and trusted reading provenance, the inverse above suffices. Retaining a single lossless abstract history index has a 15-bit optimum on Base and 4-bit optimum on the I/II class. The machine deliberately stores the actual samples for audit.
2. **Recover the numerical input from a full terminal table.** The first step kills three independent signed directions. Known initial margins fix all three. If those margins are unavailable, even the whole positive-time trajectory can leave twelve possible inputs at total 24. Four additional bits are sharp. Native `P.obl` and `N.obl` demonstrate exact equality of all 21 first-step cells with different initial margins. By determinism every later physical table agrees. The sharp twelve-member fibre and its mixed-radix repair are checked separately in Rust and Lean.
3. **Reverse a computation including the actual replies and receipt.** Every register instruction has a distinct, unchanged source and is an involution. Reverse the fixed tape under the same installation with the intact delivered registers. The continuation, decoded fields, acceptance, transcript, phase work and loader are all uncomputed. Discarding a private answer, changing the installation or allowing other writes on the way back invalidates this guarantee. A numerical inverse by itself cannot recover which physical opportunities were issued.

![Two distinct predecessors with identical future tables](visual/restore.svg)

The key practical boundary is that **knowing which change to make is a different obligation from showing where and when it occurred**. The program supplies the law and order. A fixed monitor supplies the location evidence. The grammar alone does not enforce exclusive write access or issue its next word. [The execution ledger](ACCESS.md) gives the assumptions, attacks and complete costs.
