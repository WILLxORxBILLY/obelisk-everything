# The positive receiver, from calibration through live use

[Compiler](receiver/full.py) · [Emits the second frame](receiver/Full75.obl) · [Rejects 656](receiver/Full656.obl) · [Bad unit](receiver/Full-2.obl) · [66-run ledger](receiver/full.json) · [Lean](Receiver.lean)

## A five-bit identification theorem

The calibrated binary ambient anchors are the six coordinate profiles, with alternating pairing $B$ of row masks $(36,20,11,4,2,1)$ and quadratic refinement $q$ equal to coordinate parity plus induced edge parity. Charge one actual shared occurrence per list position and require $q(v)=1$. Use arbitrary multiplicities from the entire 36-member positive bank. Require every echo to use the same live operand on the two outer turns with no extra writers, omissions or switches across the protocol. We **check** the transfer $WW^t=I$ and unit $W D_{W^tc}W^t=I$, $c=63$. These tests require neither the resident labels nor the truth of reuse. They do require the stated common physical operation. This is a different, overlapping class from the three-spare bound.

Each candidate population reduces to its 36 parity bits for computing the cubic. Calibration gives 42 upper-triangle equations on those bits. Elimination in [full.py](receiver/full.py) gives rank 30, 64 solutions and 32 distinct cubics, two complementary subsets per cubic. Each shorter subset has 6 to 14 members. This checks [Origin 47 §3](../resident/peer/Origin47.md) independently and **omits** its basis-reuse filter.

Let $d$ be the ten-bit difference from coordinate AND in lexicographic triples on axes $1,2,4,8,16$ (word masks). The two launches below have zero reference on every specified reader. Give the readings in the indicated order.

| Selector | Operand | Readers | Bits of $d$, starting at zero |
|---:|---:|---|---|
| 1 | 2 | 59, 55, 47 | 0, 1, 2 |
| 1 | 16 | 59, 55 | 4, 5 |

For example $59=c+4$, so the unit supplies the known correction. The observed binary word $u$ recovers
$$
d=9u_0+66u_1+460u_2+656u_3+800u_4
$$
using XOR. Check this on the six free parity directions after elimination, or on the full finite population. Exactly two products are reusable, as checked by actual multiplication on every selector and operand. For 00000 emit $(1,2,4,8,16,32)$, for 11000 emit $(14,13,11,7,16,32)$, otherwise refuse. Their cubics are 0 and 75. The bit order here is **first response first**. All 32 words are occupied. Lean checks the coordinate inverse and gate after the parity reduction.

**Sharpness.** The 32 possible forms are an affine five-space. Every single clean scalar cubic question, on the realized adaptive path, is an affine functional. An accepted frame must have a singleton fibre including against the invalid products. Thus five scalar answers are necessary even with a learned proposal and even on each correct accepting path. One full ordinary product gives at most three free bits, by the known contractions against the selector, operand and unit (dependent arguments give no freedom). Two such calls are therefore necessary and sufficient. The five-bit bound excludes diagnostics, the prior calibration and direct access to resident labels. It does not apply to a downstream nonlinear predicate delivered as one answer. [The ordered replacement experiment](receiver/README.md) has its own tariff.

## Literal lowering

Let $X=B^{-1}x,Y=B^{-1}y$. One pass of $T_v,T_X,T_v$ at $Y$ has net change
$$
(B(X,Y)+B(v,X)B(v,Y))(X+B(v,X)v).
$$
Summing an even number of these changes under the transfer identity gives the desired product plus $B(X,Y)x+B(x,Y)X$. A single outer turn instead gives transfer by adding its displacement. The written schedule uses 30 positions, padding by pairs of profile 1. Every finite solution and its complement fits, including the two 30-member lists. This is an existence and replay bound, without a minimal hardware claim.

1. Six single-turn aggregate launches compute the transfer on the basis. Test every residual against the six public anchors using positive turn displacements and accumulate the 36 equalities with reversible Boolean gates.
2. Six corrected three-turn aggregates at the unit repeat that test. The correction assumes transfer identity, so a failed first test keeps the gate closed.
3. Run the two launches above with zero cross corrections. Route the five scalar differences to live values 0 or 32. Combine $u_0=u_1$ and $u_2=u_3=u_4=0$ with the calibration gate. Generate the six actors from public axes and a conditional 15. Publish zeros on refusal. A safe internal first-frame palette remains on refusal, with zero launch. No conditional jump is needed.
4. Apply the original bank at $(17,21)$ on approval, relaunch its **own result** through $B^{-1}$ at 17, and evaluate the generated palette on the same challenge. The three live results are $(17,17,17)$ or $(27,27,27)$. The cross corrections vanish on both paths including relaunch. On refusal all three are zero. The common gate decides approval before these diagnostics. Correctness for arbitrary future operands follows from equality of the recovered cubic and the frame formula, conditional on continued assembly and the general echo correction. The literal file stages the one stated downstream challenge.
5. Undo every slot instruction in reverse. The public release inside the run can be captured. A consumer after rollback needs retained evidence.

| Through stage | Cumulative instructions | Of which turns | Slots |
|---|---:|---:|---:|
| Transfer | 1,276 | 378 | 413 |
| Unit | 2,904 | 1,116 | 781 |
| Identify | 3,293 | 1,306 | 850 |
| Decode | 3,391 | 1,331 | 888 |
| Serve | 3,580 | 1,423 | 923 |
| Repeat | 3,826 | 1,535 | 977 |
| Generated frame | 3,862 | 1,553 | 984 |
| Undo | 7,724 | 3,106 | 984 |

Add the initial nil self-sum, 36 installed inputs with 630 independent off-diagonal header positions, one decision reading and the Force judgment. The verification harness adds 52,248 diagnostic bits for every write and restored slot. They do not drive the decoder. Maximum attained alphabet 64, maximum actor alphabet 36. The slot model uses six data bits per slot, including the 37 initial positions with nil, and a direct tape needs 21 bits per instruction for two addresses and a kind, 13 bits for a sequential pointer through halt. This accounts for logical storage, not the interpreter's host RAM. Installation, the actual alphabet, stable anchoring, the issuer of this fixed tape, write access, release and inverse completion remain supplied. One direct schedule hash is shared by all installations. Their model headers and required final judgments vary. Force checks the specified bit, with a nonzero decision refuting forced zero. The opposite judgment must fail independently in every run.

**Provenance limit.** A complementary population agrees on the complete cubic and hence all legal algebraic reuse in this model. It can have disjoint active support. An emitted frame is an executable representation, not proof that its six atoms were the six residents that performed the measurements. Even an exact product decoder cannot certify that statement. This distinction persists if the abstract memory is unlimited.
