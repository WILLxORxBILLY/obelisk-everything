# The native comparison behind the nonreal ray

[Code E](ECode.obl) · [Code U](UCode.obl) · [Single sweep E](ECycle.obl) · [Single sweep U](UCycle.obl) · [E under feedback](ESwitch.obl) · [All traces](traces.json) · [Cycle trace](cycles.json) · [Sharp search](opt.cpp) · [Rigidity](rigid.py)

Use the [original mounts of 45, §3](../../REPORT-45.md) and the [signed additive test of 46](../../quantum/Bridge.md). The evaluator gets an ordered eight-slot chart and a program. No extra slot, phase scalar, probability or real inner product is supplied. Ordinary integer differencing of a returned batch and all algebra on that difference are **external mathematical operations**. Neither a Gram measurement nor a history-dependent phase is part of the emitted native programs.

## What the octet can read

Positions are numbered 0 through 7. A two-digit word ij applies the current i to the current j, left to right. For a tap, ij means comparison of those positions. In the ordered two-trit basis $10,01,11,12$, a binary report f defines four signed integers
$$d(f)_q=f(q)-f(-q).$$
Only the trit indices use the field of three elements. The minus on measured bits is integer subtraction. A common reversal of the chosen orientations changes the signs of the columns consistently. The clean simultaneous flip is available as 02 03 in this chart. Its input-output relation is also that of $H^2$ on the nine clean preparations.

On these four opposite-pair differences the actual signed permutation $R=HZ$ from the prior report gives
$$C=R+R^3,\qquad C(a,b,c,d)=(-c-d,-c+d,a+b,a-b).$$
This sum is in the additive envelope. It obeys $C^2=-2I$ and $C^T=-C$ with respect to the cancellation form of the four columns. Write $e_0,e_1,e_2,e_3$ for the columns. Then $Ce_0=e_2+e_3$ and $Ce_1=e_2-e_3$. The nonreal test of [46](../../quantum/Calibration.md) requires the two rows
$$s=e_0+Ce_1=(1,0,1,-1),\qquad Cs=(0,-2,1,1).$$
These span one line over the algebraic scalar C. Simultaneous orientation changes transport the whole calculation. There is no inference of an absolute imaginary sign.

**Exact acquisition in this service.** Two attempts followed by three simultaneous scalar questions from the same cut suffice. Let $a,b,c$ be the three raw opposite-pair difference rows in the written order.

| Bank | Two attempts | Terminal taps | Recover s | Recover Cs |
|---|---|---|---|---|
| E | 42 23 | 23 13 03 | $2a-b+2c$ | $3a-b+c$ |
| U | 72 23 | 35 23 03 | $-a-b-c$ | $-a-2b$ |

On E the raw rows are $(0,-1,0,1),(1,0,-1,1),(1,1,0,-1)$. On U they are $(0,0,-1,1),(0,1,0,-1),(-1,-1,0,1)$. Substitution verifies the decoded answers. Every tap uses live arguments. Reverse the two attempts in reverse order. The arm positions X and Y are restored and the six remaining positions were never written. Reuse on the original chart follows from this exact equality for the specified run.

As a formal response on a column u the squared length of projection onto this line is $((s^T u)^2/3)+(((Cs)^T u)^2/6)$. The two terms are orthogonal by skewness. On $u=e_0+e_2$ the value is $3/2$ and on $u=e_0-e_2$ it is $1/6$. The input squared length in both cases is 2. Knowing the rows predicts that contrast under the additive semantics. A sequence of returned Boolean readings on the separate input preparations is **not** an application of that projector to an unknown state. A literal ordinary chart can return every one of these bits without any such physical projection.

**Sharpness.** Assume a fixed forward word of turns on any of the 56 ordered distinct pairs, one cut with any live binary comparisons, then common rational linear processing of their odd rows. For a fixed two-row service this asks for both target rows to lie in the span of the readings. At zero and one attempt the span of even the entire terminal bank of questions fails this inclusion, by exact rank for all 57 choices in [rigid.py](rigid.py). Three taps are necessary regardless of depth. Two would both have to lie in the target plane. A row there has form $(a,-2b,a+b,-a+b)$. All components of a single binary contrast belong to $\{-1,0,1\}$. Thus a is integral, so b is integral from the third entry, and then $-2b$ forces $b=0$. Consequently two such rows are dependent. These bounds concern **linear** use of an odd signal over the complete input space. Nonlinear lookup from a known launch label is a different test.

**Single uninterrupted native sweep.** Start at the original 10, do the two attempts, read the three taps, then undo. Repeat after each hop around
$$10,12,11,21,01,02,22,20,10.$$
The eight hops are 13 03 02 12 03 12 13 02, each a hit. The closed run visits each nonzero input, performs 40 attempts, of which 26 hit and 14 miss, and returns 24 comparison bits. It restores all eight grades. In the staged contract with a clean read and its chronological inverse at each of the eight preparations and a closed walk, at least eight between-preparation attempts are necessary and thirty-two in-station attempts are necessary. Both are attained. The eight preparation transitions are a closed walk, not the textual reverse of the first four. If a palindromic outer preparation is required, use seven forward hops and their inverses, with measurements at the eight outward stations, for 46 attempts. The [paired samples](witness.py) instead prepare the four basis inputs separately from the original stock, call the contrast on each of the two opposite launches, and undo every preparation. They charge 12,20,16,14 attempts, totaling 62, and 24 taps. The extra zero test costs 16 more attempts and 6 taps.

The emitter supplies the entire address sequence. No stored unbounded phase, fourth input, initiating event, admission clock, physical proof of address selection or compulsory enactment is implied. The harness retains 24 binary outcomes on the sweep and reconstructs both rows in ordinary integer arithmetic. Relative subtraction, the coefficients, their signs, alignment of the preparations, interpretation of the terminal probes, any later pool and the authenticity of the delivered procedure are external to the octet. The native evaluator retains its expression versions and exposes intermediate values to the verifier. These are not extra live operands.

## What the result forces about the actual routes

Fix one bank, common input chart, two attempt positions followed by three terminal comparison positions and the indicated decoder. Leave **every one of the five contacts unspecified**. Permit repeated choices freely. For a single common fixed program there are $56^2\,28^3=68{,}841{,}472$ hypotheses per bank. Merely requiring the two decoded rows s and Cs on all four opposite pairs forces exactly one of these programs, the one displayed above. The equation is over the actual finite live-slot model. It applies even if an attempted turn misses. It does not identify who supplied the chart or force every return route.

Proof by exhaustive reduction, [rigid.py](rigid.py) and [receipt](custody.json). For each of the 3,136 write words compute the 28 available rows with the full list of probe addresses producing each. On E, for each candidate first row a set $c=a+s-Cs$ and $b=2a+2c-s$. On U for each candidate second row b set $a=-Cs-2b$ and $c=Cs+b-s$. Every valid triple must be generated this way, and one verifies its equations and membership. Enumerate the Cartesian product of the three address lists. The unique answer is reported for each bank. The independent histogram in the receipt uses the three **raw** contrast rows. Restricting to subsets of whole launch pairs with all three contrasts, 10,01,11 suffice. No two suffice. For each write word intersect the three address agreement masks, multiplying their multiplicities, then sum over masks containing a given subset.

Single-run custody is markedly different. In order $10,01,11,12,20,02,22,21,00$, the counts of distinct two-write schedules returning the **entire** specified terminal roster are

| Bank | Counts |
|---|---|
| E | 60, 52, 926, 56, 1, 1, 54, 52, 62 |
| U | 1, 1, 44, 34, 36, 38, 362, 40, 40 |

One bit of feedback suffices to defeat fixed-program rigidity. Permit one pre-read and issue a different first actor on a specified result. On E, if 12 reads zero, replace 42 with 12. On U, if 26 reads one, replace 72 with 52. The intended and alternate actor both miss in each selected case. Repeat that replacement on undo. Thus every held value, issued-turn guard and tested terminal reply agrees, including the inverses, while the actual first operand differs in some histories. This is a difference of programs despite the identical decoded panel. Zero information is insufficient for a genuinely distinct passing fixed program by the exhaustive result. The [E](ESwitch.obl) and [U](USwitch.obl) files show one paired sample per bank. [witness.py](witness.py) varies the concealed policy from native prefix results on all launches. That harness is an external selector. Its one-bit budget is an information bound. The extra pre-read is charged. If the **address** of calls or the additional reads are observed, the competing policy can be distinguished.

## Other shortest physical rows

For a row $v=(a,b,c,d)$ the two coefficients over C are $a+C(c+d)/2$ and $b+C(c-d)/2$. The line is nonreal in this chart precisely when $a(c-d)-b(c+d)\ne0$. The test is a vanishing determinant. Two raw binary contrast rows span some such C-line exactly when one is nonreal and the other is in its real plane with its C-multiple but independent of the first.

The following minima are forward attempts before a single cut. An ij term in the output columns means its raw contrast, with the minus sign applied externally. Here $D=(1,0,0,1)$.

| Service | E writes | E outputs | U writes | U outputs |
|---|---|---|---|---|
| Direct s, with Cs added from two taps | 01 20 40 03 | 34, −13−23 | 12 20 30 | −06, 01−07 |
| D and CD | 13 34 40 20 | −06, 03 | 24 41 63 | 23, −13 |
| Some nonreal line, two taps | 52 32 23 | 12, −13 | 42 23 32 | 13, −25 |

In the last row the first covectors are $(1,0,-1,0)$ and $(0,1,-1,0)$ respectively. All four early positions return cleanly after undo. The shortest direct s **alone** takes three moves on either bank. The word 02 32 23 suffices, tapping 34 on E or negated 35 on U.

[opt.cpp](opt.cpp) independently propagates the entire Gram table, each contact storing the eight simultaneous launch bits. When i acts on j the new $B(j,k)$ is the old $B(j,k)+B(i,j)B(i,k)$ over the binary field for every k distinct from j. All 56 ordered moves are exhausted, then all 14 rail writes, then the six-letter menu of 45. Drop only calls silent on every launch or immediate identical involutions, since removing those preserves the cut with lower cost. Every cut tests all comparisons. Labels 0 to 7 in the [log](opt.log) denote direct s, direct s with summed Cs, D, D with CD, one nonreal row, any nonreal v with Cv, an arbitrary two-row span giving a nonreal line, and an arbitrary three-row span containing both s and Cs. For the last test require rank three and collinearity of the images under the quotient $(a,b,c,d)\mapsto(-2a+b+2c,2a+b+2d)$, whose kernel is exactly the target. The two-row test uses the squared orthogonal projection identity on v,Cv. Output addresses in this search are signed representatives of rows up to overall sign. The native files separately check the signs for the programs in the tables.

## A discrete obstruction and an exact limit on phases

A single classical partition projection respecting the antipodal split cannot do the same job on the four odd differences. Such a partition is invariant under the antipodal permutation. Blocks exchanged by it give disjoint signed indicators on the four pairs, while fixed blocks give no odd direction. For rank two, enumerate two nonzero disjoint signed indicator rows up to signs and order. Of 58 choices, the four C-stable planes are precisely those generated over C by $e_0,e_1,e_0+e_1,e_0-e_1$. All are real in the specified chart. [rigid.py](rigid.py) exhausts the supports and tests the commutators exactly. A bank of overlapping scalar contrasts with external integer decoding is a stronger kind of access.

There is a new clean action already using the six commands of 45. The trit shear $(x,y)\mapsto(x+y,y)$ costs exactly eight attempts, 32 12 02 32 02 12 32 12. [E](EShear.obl) and [U](UShear.obl) and the generated tests recover all nine outputs with exact tails. Clean maps reached in four steps from identity and three reverse steps from target are disjoint by [rigid.py](rigid.py), as every letter is involutive. The search uses each projected coordinate plus both radical bits, and a map on all nine preparations.

Every projected six-letter word is affine on trits by the colour rule of 45. Those fixing zero act linearly. The shear S with H and Z generates all 48 elements of $\mathrm{GL}_2(3)$, checked on signed odd columns. Exactly the original sixteen elements commute with C, none conjugates C to its negative, and the orbit consists of $C,SCS^{-1},S^2CS^{-2}$. These three sum to zero and every distinct pair has anticommutator $2I$. Their common stabilizer is quaternion of order eight, by enumeration including six elements of order four and only one nonidentity involution. Thus arbitrary clean extensions need not even preserve the chosen C. A C-preserving single word belongs to the original sixteen. Those generated by Z and H carry each coordinate line to a real line since each differs from a real matrix by at most one common scalar factor. They cannot by themselves supply the nonreal ray as an output starting from a coordinate line.

## Replay

Set B to the pinned native evaluator and run `bash verify.sh`. This reruns the finite search, odd-sector and custody calculations, native sweep, and paired samples. A C++20 compiler, Python and SymPy are required. There are 62 successful full models, 388 singly reversed verdicts and 20 native prefix runs. Fourteen representative model files are stored. All models are generated deterministically on replay. The verifier checks each produced profile against the binary evaluator and checks source digests and the index of every deliberate failure. [Traces](traces.json) and [cycles](cycles.json) include all contacts and hit bits. Native replay tests the declared program and its visible data. It cannot supply occurrence, the scalar adjoint convention, a physical sum of amplitudes or an identified exterior witness.
