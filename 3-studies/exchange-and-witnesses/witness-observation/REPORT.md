# Which constituent carries the quarter-turn?

Obelisk · Witness observation · 12 December 2026

**Otherness on individual constituents leaves this undecided. If the two constituents can be renamed independently without changing which records agree, and a change in one constituent alone remains detectable, the composite can tell.** No joint probe formula is needed for that result. If instead the question is which exact bit a probe should return, there is a separate uniqueness theorem below.

[Explore the two observation rules](explore.html) · [Run a test](observe.py) · [Verification log](verify.log)

## Starting point

The [otherness study](input/OTHERNESS.md#L15) proposes symmetry and a zero diagonal for a binary comparison. These do not themselves guarantee a quarter-turn. We study a turn once one exists. The [question language](input/minimum-recovery/recursive-otherness/Terms.lean#L12) compares answers by disagreement. Taking identical profiles as equal gives the [completed comparison algebra](input/minimum-recovery/identity/Identity.lean#L55) with binary pairing $B$. For active $d$, a witness satisfies $B(d,t)=1$. Its [partner](input/minimum-recovery/witness/Family.lean#L65) $Jt=t+d$ complements every witness answer. A quarter-turn satisfies $I^2=J$.

A composite record may be the entire row of answers to admissible probes. Write $\sim$ for equality of records. Our question is whether $(It,s)\sim(t,Is)$. We assume the starting pair is known and compare the two candidate inputs. Distinguishability means a separating answer exists. Physical access to that answer is a further issue.

## The Independent Renaming Theorem

**If a joint record preserves all distinctions in the first slot with the rest held fixed, and its equality relation respects independent comparison symmetries on that slot, then $(It,s)$ differs from $(t,v)$ for every $v$.**

Suppose the records agree. A comparison-preserving change of names $g$ that fixes $d,t$ and moves $It$ gives $(gIt,s)\sim(t,v)$. The two equalities imply $(gIt,s)\sim(It,s)$. This contradicts preservation of first-slot distinctions.

Why does such a change of names exist? The entries $t,It$ are neither equal nor partners since $I^2=J$ and $J$ has no fixed point. The [separator proof](input/Symmetry.lean#L67) finds a direction $b$ missed by $d,t$ and detected by $It$. The [comparison symmetry](input/minimum-recovery/origin/Origin.lean#L69) $z\mapsto z+B(z,b)b$ does the job. This is a symmetry argument about equality of records. Performing that transformation as a physical operation is unnecessary.

For four mutually different original names the argument uses even less. The witnesses are the odd subsets, each a singleton or its complement. The permutations fixing a witness fix exactly it and its complement. Some original permutation therefore fixes $t$ and moves $It$. In the picture extend the step $A\to B$ to the cycle $A,B,\bar A,\bar B$, with a second cycle on the remaining witnesses.

![Two name assignments and the forced collision](renaming.svg)

All 24 permutations and all 12 square roots of the partner permutation passed the 96 root/input cases. Independent renaming is meaningful if only comparison structure is retained. If particular names, an oriented turn, or a correspondence across constituents are part of the input, fewer renamings may be allowed. Simultaneously renaming both sides is a different requirement. [Lean proof](Renaming.lean#L15) · [8K plate](renaming-8k.png)

## The Single Question Theorem

**One fixed question can locate the turn, possibly after one known update, if its leaves each read one side, its connective is disagreement, and it detects the first sign reversal at the starting pair.**

Let $F$ be the bit returned by the question. Set $u=It$, $j=Jt$, $v=Is$. Compare the two candidates before and after advancing just the first system.

| Setting | Turn originally on the left | Turn originally on the right |
|---|---|---|
| Unchanged | $F(u,s)$ | $F(t,v)$ |
| First system advanced | $F(j,s)$ | $F(u,v)$ |

Their four-bit XOR is $F(t,s)\oplus F(j,s)=1$. Thus exactly one setting separates the candidates. This is a test of two known possibilities, with the separating setting selected by calibration. It needs neither a second probe nor every combination of local probes. If an update preserves equality of records, a difference after the update certifies different records before it.

The reason is the *mixed difference* of $F$ on a rectangle,

$$M=F(t,s)\oplus F(u,s)\oplus F(t,v)\oplus F(u,v).$$

Every local leaf occurs twice or four times in that XOR. Disagreement preserves cancellation at every depth. Conversely if all rectangles have $M=0$, fix any reference $a,b$. Then $F(t,s)=F(t,b)\oplus F(a,s)\oplus F(a,b)$, a disagreement of local readings. This converse allows arbitrary local functions. If both candidates agree at both settings while the sign is detected, the displayed rectangle must have $M=1$. That is the missing interaction, measured directly.

On a pair of four-cycles, any bit that complements under either partner change has form $k\oplus l\oplus h(y,z)$ for phases $2k+y,2l+z$. The four values of $h$ give 16 possibilities. Eight have no mixed term. The other eight contain $yz$. Equal linear coefficients give four readings of the sum and unequal coefficients four readings of the difference. This follows by expanding $h=c+ay+bz+eyz$ modulo two and using the carry in addition or subtraction.

![Phase grid with two tested settings](question.svg)

[Lean characterization](Observation.lean#L33) · [Interaction certificate](Observation.lean#L55) · [Detector](Observation.lean#L66) · [All-length consequence](Observation.lean#L121) · [8K plate](question-8k.png)

## The Unique Extension Theorem

**The XOR rule follows if unchanged spectators preserve the original comparison and every fixed probe is built from local answers by disagreement.**

Let $C(t,s;p,q)$ compare states to probes. With $p,q$ fixed, three corners of the rectangle are known. They are $C(t,q;p,q)=B_1(t,p)$, $C(p,s;p,q)=B_2(s,q)$ and $C(p,q;p,q)=0$. Zero mixed difference forces the fourth corner,

$$C(t,s;p,q)=B_1(t,p)\oplus B_2(s,q).$$

With all probes available, the [joint profile proof](input/Glue.lean#L51) identifies exactly simultaneous partner reversal. The [recursive uniqueness proof](input/minimum-recovery/recursive-otherness/Terms.lean#L102) fixes the evaluation of an expression once its leaves are specified. It does not say which expressions a composite admits. In particular a new comparison with *two variable* arguments can generate a mixed term. [Lean extension proof](Observation.lean#L79)

## The Half-Change Theorem

**Every comparison factoring through a shared phase must change exactly half the directed local quarter-turn readings on each pair of phase cycles.** No assumption about a local expression is needed.

Consider the two comparisons

$$C(t,Is;It,Is),\qquad C(It,s;Jt,s).$$

The two first arguments have equal total phase, as do the two second arguments. A shared-phase table must give the same bit to both. The original local bits $B(t,It)$ and $B(It,Jt)$ are complements by [root contrast](input/Root.lean#L89). Exactly one reading has changed. Summing over all $t,s$ counts every directed first-slot edge twice, since both turns are bijections. The argument also applies to the other slot. The eight-witness test found 64 changes in 128 readings.

Even **two** correctly retained edge answers suffice to rule out the identification at that starting pair if record equality survives one left update and comparisons depend on records in both positions. [General Lean proof](Observation.lean#L105) · [Concrete check](Models.lean#L89)

## The Two Extensions Theorem

**The same one-register comparison has coherent extensions giving opposite answers to the location question.** Both preserve the complete solo comparison with any number of neutral registers, allow permutation of positions, reverse every answer under a single partner change and preserve all one-slot distinctions with other entries fixed. Preserving distinctions only requires distinct rows. Preserving a particular comparison bit is stronger.

Use the [eight-witness coordinates](Models.lean#L4) $(x,p)$ with address bit $x$ and phase $p=2k+y$. Against $(z,2l+w)$ the local comparison is $k\oplus l\oplus xw\oplus yz$. Advancing $p$ by one is $I$.

* **Signed observation.** XOR all local comparisons. For arbitrary tuples with independent probes, equality of profiles means each changed local response is constant over probes and the constants sum to zero. These are exactly even sets of partner reversals. Local phase parities remain visible.
* **Shared observation.** Keep the address set $A$ of positions with bit one and the sum of phases modulo four. For packed records $(A,2k+y)$ and $(D,2l+w)$ use the following binary comparison, constructed as a counterexample.

$$k\oplus l\oplus [A\ne\varnothing]w\oplus y[D\ne\varnothing]\oplus [A\setminus D\ne\varnothing][D\setminus A\ne\varnothing].$$

It is symmetric with zero diagonal. On a single position the last term vanishes and the original table returns. Appending a neutral register to both arguments changes nothing. From probes with empty address and phases 0 and 1 recover $k$ and whether $A$ is nonempty. A full address at phase 0 recovers $y$. For nonempty $A$, testing singleton addresses at phase 0 then reveals all positions outside $A$. Thus the comparison separates exactly the packed records. Concatenation concatenates addresses and adds phases, so regrouping is immaterial. A fixed other input can be cancelled in either code.

Both constructions define legitimate otherness tables to which the same recursive question language can be applied. Once two rows agree, recursively comparing them to further expressions cannot separate them. They differ in how the original tuple enters the table. In the eight-witness example 48 local comparison symmetries preserve the signed record equality independently on the first input. Only four preserve the shared record equality that way.

[Lean solo agreements](Models.lean#L30) · [Exact shared profile](Models.lean#L57) · [Opposite outcomes](Models.lean#L68) · [Checks](check.py)

## The Complete Witness Theorem

**If the composite of two eight-witness systems must itself consist of all witnesses of one active distinction, the earlier three possibilities reduce to the signed record.** This selects equality of records. It does not fix every bit of the comparison table.

The [earlier classification](input/Compact.lean#L145) uses [faithful singletons, spectator insertion and cancellation, and transitive updates preserving agreeing swaps](input/Transport.lean#L10) including [address flips, sign controls and a turn](input/Registers.lean#L130). It leaves 64 literal, 32 signed or 16 shared records on a pair.

In a finite completed binary comparison algebra the form is alternating and nondegenerate. Its rank $r$ is even. Indeed one positive pair spans a nondegenerate plane, and splitting off its orthogonal complement repeats the argument. One active probe takes value one on half the space. Therefore a complete family has $2^{r-1}$ witnesses, an odd exponent. Only 32 qualifies. It is realized by pairing successive bits of $(k_1\oplus k_2,1,x_1,y_1,x_2,y_2)$ in rank six, which gives the signed comparison directly.

There is a table-only version of this test. Distinct rows of a complete witness family are closed under XOR of any three rows, since three positive responses add to one. No witness row is zero because it sees its partner. Conversely, for a symmetric zero-diagonal table with distinct nonzero rows closed under triple XOR, translate its rows by any fixed row. They become a vector space. The original rows form an affine hyperplane in their span since zero was absent. The comparison descends to a nondegenerate alternating pairing on the span by quotienting formal combinations by identical responses. The functional cutting out this hyperplane is represented by some active distinction under that pairing. Thus this is exactly a complete witness family.

In both examples the binary comparison rank is six. The signed 32 rows are already closed. The shared 16 yield 32 rows on taking triple XOR. These additional rows are new questions. They do not split a single original equality. Requiring all generated witnesses to be represented by actual tuples is an extra surjectivity condition.

## The Count of Shared Tables Theorem

**Exactly 1,808 labeled pair tables satisfy the following shared-record conditions.** Use two address bits and a total phase. Require symmetry, zero diagonal, single-sign complementation, invariance under exchange of the two addresses, exact solo comparison with a zero spectator, and distinct rows for all 16 records.

Sign complementation reduces the table to eight representatives with high sign zero. Of their 28 unordered edges, eight are fixed by slot exchange, leaving 18 orbits. The solo table fixes six. The [enumerator](check.py) tests the remaining $2^{12}=4096$ tables. Exactly 1,808 have distinct rows, including 144 of rank six and 1,664 of rank eight. These counts refer to labeled tables at length two. No all-length extension is claimed for every one.

## Backend and verification

Use [observe.py](observe.py) to test any binary question on the two settings. The function returns a certificate relative to that question. Failure to separate with one question alone does not prove that the full profiles are equal.

~~~python
from observe import inspect
from check import signed, shared

step = lambda p: (p + 1) % 4
for rule in (signed, shared):
    trial = inspect(lambda x,y: rule((x,y),(0,0)), 0,0,step,step)
    print(rule.__name__, trial.distinguishes, trial.mixed)
# signed (False, True) 0
# shared (False, False) 1
~~~

Run **bash verify.sh** with Lean 4.36.0 and Python 3.9 or newer. In the workspace **bash verify.sh ..** also checks the bundled proof dependencies against earlier sources. [Log](verify.log) covers 17 Lean modules and exact Python checks. Lean verifies independent renaming, the mixed-difference and edge criteria, the forced comparison, and the concrete two-register countermodels. The extension to arbitrary lengths of the example, closure argument and counting proof are given above with finite checks. [Plate generator](plates.py) rebuilds both SVGs and the interactive experiment.

The remaining choice is which distinctions, renamings or forms of closure the word *composite* carries. If it means two independently relabelable constituents with faithful local information, the location is observable. If a shared orientation is part of the joint input, independent relabeling can fail and the local table alone cannot decide.
