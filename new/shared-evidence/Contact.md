# From a positive grade to a retained observation

[Theorem](Theorem.md) · [Noisy verification](Verification.md) · [Shared ledger](LEDGER.md)

## D1. A generated chart need not be an installed frame

Use the two exact alternating forms, with rows as little-endian masks.

| Rank | B | Marked volume w satisfying $Bw=51$ |
|---|---|---:|
|6|36, 20, 11, 4, 2, 1|51|
|8|22, 41, 73, 134, 97, 146, 148, 104|204|

A mark can be a profile, a retained operand or a resident of the unknown multiplication. These demands differ. The square chart $(3,35,4,68)$ has volume **96**. Its sum is neither the zero XOR of the four target locations nor the archived 204. The following test strengthens the fixed-roster check of Correspondences 10.

**Simultaneous residence criterion.** In even rank greater than four let $w\ne0$. Four pairwise B-positive grades summing to w can all be columns of one g-orthonormal frame iff w is even, $w\ne u$, and there is an odd p with $g(p,w)=B(p,w)=1$ such that on

$$ L=\{v:g(v,u)=g(v,p)=g(v,w)=B(v,p)=B(v,w)=0\} $$

both restrictions $g|_{L\times L},B|_{L\times L}$ are nonzero.

Indeed with p the first mark, the other three have the form $p+w+a,p+w+b,p+w+a+b$. Solving the equations with p and w gives $a,b\in L$. The remaining requirements reduce to $g(a,b)=B(a,b)=1$. Conversely the two radicals cannot cover L if both restrictions are nonzero (for two incomparable proper subspaces add an element exclusive to each). Choose a outside both. The two nonzero functionals on b can simultaneously give one, whether equal or independent. Substitution gives the desired marks. The all-hit binary Gram is nonsingular. The g-complement is nonalternating precisely when $w\ne u$, as the projection of the characteristic vector onto these four columns is w. Complete using A. Necessity of even weight follows by summing four odd columns.

At rank eight $Bw=51=u+w$, making both required pairings impossible for odd p. At six the sixteen candidate p split into eight with only g nonzero on L and eight with only B nonzero. [contacts.py](contacts.py) checks these restrictions and independently enumerates all actual orthonormal frames. Neither bank permits simultaneous residence of all four archived marks **in any orientation**.

| Rank | Ambient marked sets | Generated from axes | Most simultaneous residents | Most among generated sets |
|---|---:|---:|---:|---:|
|6|160|40|2|2|
|8|10,752|896|3|2|

The maxima are exhaustive over subsets and attained with explicit frames in [contacts.json](data/contacts.json). To enumerate, choose distinct positive p,q hitting w with $p+q\ne w$. A third grade must hit p,q,w and the fourth is then forced. The three constraints are independent. Deduplicate unordered sets. Positive closure uses only sums on hits, starting separately with E and U. At rank eight only the selected edge $(39,103)$ admits a completion with volume 204. Of its 32 ordered completions, 12 lie in this 120-element positive closure. At most one mark of a completion belongs to each fixed roster. These claims do not rule out installing new operands.

## D2. Two different order questions

For independent grades with positive within-pair comparisons, let signed involutions be $x,y,z,w$ and use normalized signed parent sums U and V with fixed endpoint signs. This is the conditional signed convention. In the four distinct grades of UV, the ratios for VU are $(-1)^{M_{ij}}$ where M consists of the four cross hits. Thus two-letter words agree for 0000, are opposite for 1111 and are nonproportional in every mixed case. Equal ambient conjugation implies proportionality by nondegeneracy. Grade turns themselves commute at even cross weight, leaving six mixed patterns undetected by grade order. The [native programs](native/) produce independent parents for all sixteen matrices in each rank, apply both turns to every axis, reverse both words and compare restored grades. [contacts.py](contacts.py) separately computes all sixteen sign choices per case using ordered monomials, without floating point normalization.

The cover at 32e210f9 concerns a common all-anticommuting chart. Coordinate-disjoint edges there have cross matrix **all ones**, unlike genuinely silent pairs. The mixed extension allows a central minus from disjoint edges or an incident pair with equal endpoint coefficients in its stated simple-edge convention. Its replay counts 15,472 central and 153 noncentral cases. The new all-length result in Papers 11 sharpens the two-letter test. A negative scalar power of UV occurs precisely at binary rank one. The first scalar exponent is 2 for constant matrices, 4 for even mixed, 6 for odd mixed. The independent products in this release test all powers to that first scalar. In particular the mixed selected witness $(3,35;39,103)$ has a delayed minus at four, whereas $(3,35;36,100)$ is silent. The latter needs extra grades. The all-hit $(3,35;4,68)$ gives opposite orders immediately. The terminal grade and sign action under conjugation cannot read a central sign. This computation issues no coherent control. Signed orientation fixed across reuse is a premise.

## D3. Actual execution and the break in the inference

* **Selection.** In [Actual8](upstream/origin/Actual8.obl) the logged cuts decode to 103, 39, 39, 103, 39, 39. The output banks carry the three repetitions of 103, 71, 7, 39 with respective extra outputs 16 and 22. The new [generated-operand program](native/SquareRawU.obl) starts with supplied 7, 39 and 3 and public axes. It commands the 64 turn, produces 35 from 3 and 32, 4 from 3 and 7, and 68 from 35 and the proposed 103. The six pair sums are positive productions. Input binding across those two programs is a mathematical match of grades. The interpreter has no primitive proving persistence across launches. The [denied control](upstream/origin/Denied.obl) checks refusal of an invalid port promotion.
* **Service.** The [controller](service.py) receives only scalar answers for its issued commands. The installation harness compiles a fixed body and supplies the actual bank in the 20-port header. The setup pilot uses the internally restored resident and two probes. Normal responses check return of the transport words and the masked result. A live same-resident product is required for the inference from the pilot. For the selected pair of native programs the comparison at s329 changes between the transported and original reader. All three transports and inverses remain charged. Their controller uses only the scalar. Diagnostics with full versions, hidden bank names, compilation and testing use separate harness access. The rank-eight square program has 106 turns and nine productions per data launch, including its preparatory turn. A ten-call local decoder with setup pays 1,260 turns and 90 productions. A five-call mixed E/U decision alone pays 730 turns with setup. The demonstrations inject errors at positions 0 and 2 separately for each task.
* **Held and switched.** The universal width-one control of C2 captures the first four **coordinate** axes (different from the selected W) using 11 scalars. Thereafter every raw query starts with a vector vanishing on these four positions. E and U agree on its entire product with any other vector. Switching banks on any subset of remaining requests is therefore invisible, even to an audit of those product vectors. Each command still uses its local mounted bank. The receiver can recover the initial frame even though all 46 later rank-eight calls, or all seven later rank-six calls, have changed bank. This is a numerical countermodel to external continuity inference. Full pilot transcripts or source-labelled channels are not part of this release contract. [installation.py](installation.py) also checks all 16 switch words for the four-call Observer 42 test. Eight agree from E and four from U.
* **Identical substitutions and stopping.** Already one positive pair in alternating rank two suffices. After a production retain the same pending history. F20 permits stopping. A scheduled turn gives a different history. No predicate on the pending cut separates the two. If a later report is obligatory, add one isomorphic copy and let the pulse move with the copy. Every numerical query, including comparisons among retained numerical answers, can be coupled inductively while the required source identity differs. One hidden binary alternative and one unobserved boundary suffice. A skip with a protected original pulse, a clone leaving the original unattended and damage fail in the native controls. Moving the pulse and the copy together passes. A silent no-action continuation makes no terminal report at all. Treating it as a reported zero would grant a clock or an end signal. A protected deadline or positive progress witness is additional.

For deterministic exact scoring of the joint obligation, two histories with identical observed records and opposite required answers force worst-case zero-one loss one, even when the numerical verification loss is zero. If abstention pays a separate penalty, this lower bound for compulsory decisions must be changed. For a given policy the exact criterion is constancy of each required answer on every feasible observation fibre, including source, authorization, restoration and sign when requested. A finite end or comparable progress observation must itself be supplied for a total decision. These conditions give a lookup on completed finite histories. They do not realize an actuator, an independent return channel or a reversible implementation.

## D4. Bill and boundary of the replay

| Stable U with T = 2 and flips at 0, 2 | Released data bits | Status bits | Native turns |
|---|---:|---:|---:|
|6 direct|11|12|1,023|
|6 width-one prefix plus remainders|18|19|1,576|
|6 captured pilot chart|36|1|214|
|8 direct|20|21|2,300|
|8 width-one prefix plus remainders|57|58|6,185|
|8 captured pilot chart|64|1|264|

The scalar prices are $154+79N$ and $200+105N$ with N data calls. Setup itself releases status only. Each launch supplies 400 binary header pairings (on 10 or 8 ambient bits), public calibration, command masks, a compiled body, fresh initialization and status routing. Every chart bit is explicitly tapped and returned. Capture adds $2ra$ turns to setup for transport length $a=5,4$. In the ordered-chart error model used here, for two substitutions the receiver enumerates the radius-two ball and tests orthogonality. Different unordered frames differ in at least four columns (the remaining orthogonal group on at most three axes only permutes them), with at least two bit changes per differing odd column. Thus distance at least eight suffices. Stable complete transfer is required even here. Host generation, storage, decoding and harness inspection are extra costs. The scaled theorem counts scalar calls and polynomial work. It does not extrapolate these small native tariffs to arbitrary rank.

For the seed control, the paid menu supplies 24 named ports including the candidate and all fifteen complement sensors, 576 header entries per fresh comparison. Each inspection produces a single comparison bit. The additional full diagnostic tables include ten edge comparisons and all fifteen sensors for each of four cases. The eight E/U utility shots are raw data commands, separately from admission. Their numerical predictions assume calibrated banks. [Papers 08](LEDGER.md) uses $m(r+1)+\binom m2$ comparisons beyond monitoring at fixed surplus for its complete word and mutual incidence boundary. This owes its total quadratic work to genuine same-space comparisons or separately established calibration, complete event capture and the stated cost model. It permits rejecting malformed episodes. It cannot be substituted for noisy scalar-only identification. A stored checksum or a second computation on an unbound copy does not establish the transfer premise.

## D5. Chronology and positive counts

[orbit.py](orbit.py) applies the 527 actual actors to each of eight archived 535-bit starts at each of 512 positions and reverses every transition. That is $2\cdot8\cdot512\cdot527$ commanded turns, with 4,096 distinct twelve-bit leaves. The phase taps, tag and marked response agree with the pinned CSV on all rows. The same six-bit tap 36 at phases 0 and 8 has successors 50 and 12. The marked bit is $g(51,x)=B(w,x)$ in both ranks and is set at 256 of 512 phases. The archived versus selected volume distinction persists. The table is an exact replay, without an inferred time law.

The [six-bin writer](upstream/writer/pairfold.py) receives the two committed E/U decisions under the prescribed trades. At each age use all four directed attempts with boundary stay and fold. Integer path counting agrees with the rational recurrence after multiplication by $4^t$. The cumulative cut through bin 2 at ages 2 and 3 has numerators $3+u_6$ and $21-3u_8$ over 96 and 384 after normalizing the six initial entries. This is a count of paths at declared ages. Independent starts or a preserved intermediate history must be paid. Different hidden installations that commit the same two bits give identical writer output. Ground 13's reversed pool also checks directly in both ranks. It supplies a transverse grade where the old U6 pools failed. A grade retained at a different interface does not force its physical use or make it a resident.
