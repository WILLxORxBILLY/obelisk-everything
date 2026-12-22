# The next attack is to test three gates before choosing the other 28

The linked [Obelisk thread](codex://threads/01a26fb9-0fad-7540-814b-591a829b5ce7) gives the determinant rule and a fixed-wiring reduction. Its later message at 02:14 Chicago discusses a perturbed cubic. Here the target is the original S₄ from the [16 witness masks](../../s4-top-four/target.json). No perturbation enters the main calculation.

**Result.** No degree-tight circuit for this target contains three of the eight linked pairs in the following broad form. Pick any three distinct pairs in any order. At step i take the next two specified linear forms and XOR onto each operand its own arbitrary combination of all earlier forms, earlier products and a constant. Multiply the results. All other gates may use arbitrary affine inputs, unrestricted fan-out and cancellation. These are constraints on the three specified readings. The other gates need not occur in a contiguous suffix. A new independent raw direction fed into a specified operand falls outside the eight-pair calculation.

**Second result.** A 31-AND realization has at most four gates that literally pair two original clause coordinates, allowing complements. If four occur, just [eight possible matchings](quartets.json) survive. This says nothing about the existence of a completion. It does not bound the number of arbitrary XORs of clause coordinates used in operands.

## 1. Why internal products obey the same test

Write E h for the sum over accepting inputs, in GF(2). In coordinates z = 1 + activation the target is the OR of the 16 witness monomials. It has E 1 = 1 and E z = 0. A k-th moment of distinct z coordinates is the ANF coefficient omitting those coordinates in the activation variables. Repeated factors use Boolean idempotence.

Suppose n inputs and s = n−1 binary AND gates. Formal variables t consist of the n raw inputs and the first s−1 product values. The last gate must occur in the output, since an earlier readout has degree at most s. Let w = M t + c be the ordered list of all 2s affine operands in these formal variables. Each accepting execution is counted once by

    ∏ᵢ (wᵢ₀ wᵢ₁ + rᵢ),     rᵢ = 1 + yᵢ  (i<s),    rₛ = affine output tail.

Summing over t extracts the squarefree coefficient on all 2s variables. Taking any r instead of a quadratic drops the degree. Thus odd mass forces det M = 1. The usual degree bound follows by the same count with fewer gates. Write rᵢ = aᵢ·w + bᵢ. Now w is an affine coordinate system on the *formal* cube.

Choose at most one operand from each of a set of gates. The exact Boolean identity u(uv+r) = u(v+r) replaces the opposite row at each chosen gate. Parity is the determinant of all the new linear rows. Expanding along the unchanged rows leaves the selected principal minor of I+D, where Dᵢⱼ(b) = aᵢ at coordinate (j,1−b). This works for internal wires and the sink. For centered operands f = w + E w, expansion by multilinearity adds the corresponding means to the diagonal, making that diagonal zero. D below denotes these off-diagonal entries with zero diagonal. For selected operands the centered moment is det D on the selected indices. There is one common array D for all selections.

## 2. A two-gate obstruction, using a missing observation

Let two centered operand pairs be (a,b),(c,d). Suppose their cross block of second moments is [[1,0],[0,0]]. The two directed vectors factor the block by the order-two determinant. Both have entries (1,0). For any centered operand h from another gate,

    E b d h = D₁₂(d) D₂₃(h) D₃₁(b) + D₁₃(h) D₃₂(d) D₂₁(b) = 0.

If the functional h ↦ E b d h also vanishes on a,b,c,d, this functional vanishes on every centered operand. Those 2s operands span all centered affine readings of t. In particular E b d zⱼ must vanish for every raw input. This last inference is the extra restriction missed by looking only inside the two planes.

The linked first two pairs in the z chart have masks

    a = 3992977411     b = 4737024
    c =   33554436     d = 1198080

Their cross block is exactly the one above. The full parity histogram on (a,b,c,d) is 0x00cd with a the low bit. The only odd cells are 0, 2, 3, 6, 7. None has b=d=1. Yet the 32-bit vector of E b d zⱼ equals **1431966259**. Bit 0 alone contradicts the circuit. The wedge of masks 126,189,219 used in the linked thread changes none of this contraction because b and d vanish on these low-byte vectors. Its earlier count of 22 failed local triples replays, versus 20 under that same test on the original tensor.

For a general cross block of rank one, use the two kernel directions in place of b,d. For a zero block try every factorization, including both vectors zero. Every product of directions killed by the two corresponding vectors annihilates every exterior operand. Any linear combination of these tests that vanishes on the four local operands must vanish on all raw inputs. This gives the test in [rawpairs.py](rawpairs.py). The surviving edges among the eight linked products are 16, 18, 36, 37, 47, 48 in one-based pair labels. They form the cycle 1–6–3–7–4–8–1 with isolates 2 and 5. No three unmodified products can occur.

### A matching local rival and the exact repair

Complete a,b,c,d,e=z₀ to a linear basis as saved in [certificate.json](certificate.json). Use these four ANDs.

    p = ab
    q = cd
    h = (1+e)(a+c+p+q)
    r = (1+c+d+q+h)(a+b+c+e+p+q+h)

Multiply r by the complements of the remaining 27 basis forms, one gate per form. The result has exactly 31 ANDs. On the five displayed bits it accepts cells 2,3,6,7,16, and only the zero tail survives. It gives the same local parity table as S₄ and E b d z₀ = 0. The target gives 1. On this two-state domain the record consists of all parities of functions of a,b,c,d. No decoder of that record alone works. One extra bit suffices and is necessary, with the identity on E b d z₀ as decoder. This is a repair of an observation, with no implication that one AND repairs the circuit.

The native engine replayed the 31-AND circuit on 167 inputs and the target readings on 8,481 coefficient points in 34 batches with pinned response hashes. The latter are the symmetric difference of witness-union cubes with at most five free coordinates. All other cubes have zero parity against any function on five linear forms, by degree. Both native engines return minimum one. [receipt.py](receipt.py) contains the projection and replay. The cube reduction and arbitrary-tail argument are written deductions.

## 3. Three-gate test with unrestricted remaining wires

For k chosen gates form rows indexed by the 3ᵏ−1 nonempty selections S, choosing neither, left or right on each gate. Define the profile of a centered reading h to be the column with entries E h ∏ₛ f. Let Z contain the 2k chosen operand profiles and X the raw profiles. Choose D compatible with every selected determinant. For each selected gate i, each gate j and side b create a column Cᵢⱼᵦ. Its S entry is zero unless S includes i and chooses b at j. Otherwise it is the (i,j) cofactor of D on S, with the empty determinant equal to one.

Border D on S by one **exterior** operand h. Its diagonal entry is zero. Expanding the new determinant along the new column and row expresses the entire profile of h as

    ∑ᵢⱼᵦ Dᵢₕ(h) Dₕⱼ(b) Cᵢⱼᵦ.

The coefficients are shared over every S. Since the centered operands span the raw readings, a necessary condition is

    col X ⊆ col [C Z].

This relaxation even allows arbitrary coefficients in the cofactor span. Only failure excludes a circuit. For a stronger condition write y′ᵢ=fᵢ₀ fᵢ₁. On the accepting graph it is affine in w, since wᵢ₀wᵢ₁=rᵢ there. Its coefficients on the two own centered operands are both 1, by E wᵢᵦ = 1+aᵢ,(i,1−b). The other selected coefficients on fⱼᵦ are Dᵢⱼ(1−b). Subtract these selected contributions from the profile of y′ᵢ+E y′ᵢ. The residual must belong to col C alone. This also holds at the sink.

**Universal bound.** For k=3 there are 26 rows. The 18 cofactor columns have rank at most 16. For any gate labels λᵢ, weight each column by (λᵢ+λⱼ)Dᵢⱼ(b). The sum vanishes. In each determinant monomial every selected index occurs once at each end. If the undirected support of the off-diagonal entries is connected, these dependencies have dimension two. If disconnected, cofactors between components vanish and at most 2(2²+1²)=10 columns remain. Thus rank X ≤ 16+6 = **22** for any three gates. This is over GF(2), and X uses centered raw inputs. [rankproof.py](rankproof.py) and [rankcheck.cpp](rankcheck.cpp) independently enumerate the 4,096 possible directed tables. Both get maximum cofactor rank 16.

One concrete excluded triple, using pair numbers from [prefixes.py](prefixes.py), is

    h₁ = u₁ v₁
    h₂ = (u₆+1)(v₆+h₁)
    h₃ = (u₇+h₁)(v₇+h₁+h₂).

It passes the local pair and cycle screen. Its 26 raw profiles have row rank 26. The [two sets of packed rows](rankcase.json) include a second example of rank 23. The rank bound alone eliminates 312 of 1,569 survivors in the smaller offset-and-product family. Full column containment eliminates all 1,569. A small rank alone is insufficient.

## 4. Scope of the finite exclusions

[signatures.py](signatures.py) expands the OR by inclusion-exclusion. On each affine projection fibre it retains parity and the XOR of all 32 raw points. A fibre of dimension ≥2 has both zero. One of dimension one contributes its direction. A singleton contributes its point and parity one. This computes all required profiles for arbitrary functions of the linked 16 forms. It checks the parity histogram against a second projection and the raw-valued second products against the full tensor.

For the wide three-gate experiment choose distinct linked pairs in any order. On the second gate each operand can add any combination of the first two forms and their product. On the third it can add any combination of the four preceding forms and both earlier products. Offsets are free. They can be normalized to zero because changing a product by complementing either operand adds earlier affine readings available to every later step. The centered operand readings are unchanged. An invertible within-pair basis change can likewise be undone by affine operations. Arbitrary later computation is allowed. The number of prior raw forms made available is a supplied restriction on these three readings.

| Stage | Tested | Survived |
|---|---:|---:|
| First choice | 8 | 8 |
| Second choice | 3,584 | 962 |
| Third choice after second-stage pruning | 23,642,112 | 272,861 local |
| Full raw profile containment on the survivors | 272,861 | 0 |

[general.cpp](general.cpp) uses a separate factorization screen on each pair and a joint three-cycle check before testing every admissible directed table. [g2](g2) records the run. For the smaller family permitting prior products and offsets, [links.py](links.py) independently checks all 1,569 locally surviving specifications from [shared.cpp](shared.cpp). [positive.cpp](positive.cpp) retained 371 of 371 odd-mass six-variable controls. [control.py](control.py) retained 92 of 92 more odd-mass controls plus the saved 15-AND factor. An early control harness used uncentered raw readings and failed. After applying the theorem's centering, all passed. S₄ has zero raw means, verified directly. Early scratch trials with undersized temporary storage in the pair filter were discarded. The final shared search uses nine slots and ran with bounds and undefined-behavior checks.

For literal coordinate pairs, independence of the lifted matrix forces disjointness. Among 107,880 choices of two disjoint pairs, 41,760 have rank-two cross block. A further 53,496 rank-one cases and all 48 zero cases fail the two-gate test. The 12,576 remaining pairs lead to 38,240 triples, 17,864 quartets and 384 quintuples after local cycle screening. [strong.cpp](strong.cpp) enumerates these directly. The 384 symmetries permute the witness cover and all checks. [finalsets.py](finalsets.py) and [certify.py](certify.py) test the 59 quartet orbits. The cofactor test excludes 17,664, the product residual excludes 192 further quartets, and eight survive. They choose one antipodal pair from each byte. No two distinct surviving quartets share three products, so five products cannot occur. [quartets.json](quartets.json) lists them in adjacent pairs with zero-based coordinates. Separately all 384 locally surviving quintuples fail the raw profile test.

## 5. The next attack

Work on **arbitrary first-three raw spans**, not a longer completion of this particular prefix. For the first three gates, the six operand rows involve only raw inputs and two formal product variables. Invertibility therefore forces the raw rank d to be 4, 5 or 6. More precisely the prefix raw ranks are 2, then 3 or 4, then 4 through 6, increasing by at most two. Within each possible nested sequence of subspaces keep the full raw XOR masks, including dependent ones. Compute the 26 profiles before searching any suffix. Earlier products have degrees at most 2 and 3. A selected product of one operand per gate has degree at most 1+2+3, hence the raw-profile test needs moments only through order seven. Every such moment is a small subset lookup in the witness-union expansion.

Keep candidates passing the rank cap only if one common directed table also satisfies column containment. For reuse, preserve the actual cofactor subspace and the projected input columns, since their ranks alone lose the observation needed by future gates. For the survivors add a fourth gate by extending that same table. A surviving local table is a necessary condition only. There is no proof here that all possible raw subspaces fail. The linked perturbed cubic alone cannot supply all the higher moments used in this test.

## 6. Search and verification boundary

[Coverage](coverage.json) and [session counts](coverage.tsv) cover the local rollout files, archives, SQLite thread history and state index through the stated cutoff. Text was screened across forks with whitespace deduplication, followed by targeted reading. No OCR of historical images, remote-only or deleted sessions, or comprehensive audit of every proof. The linked thread and [the circuit study](codex://threads/01a2847e-4bd6-7a20-bce1-170c1d8df63d) were the direct leads. Replays include the earlier [transport counterexample](../transport/REPORT.md), joint quartic failures, [late clause argument](../force17/LATE.md) and inclusion-exclusion check. The 29-gate promise result and the translated-product exclusions concern additional hypotheses.

[Probe.lean](Probe.lean) and [lean.log](lean.log) delimit the Lean checks. The determinant expansion, cofactor theorem, target reduction and enumeration are separate written arguments and exact calculations. The Boolean engine validates the finite witness and repair. It does not prove a circuit lower bound. No Lake builds were used.

### Concrete continuation

[attack.py](attack.py) takes an arbitrary three-gate description in the original z coordinates. Bit i below 32 denotes zᵢ. Bits 32 and 33 denote earlier products in order. Bit 34 denotes the constant. A gate is a pair of operand masks. Run it without arguments for both checks below.

    python3.12 attack.py '[[1,128],[512,16384],[262144,2097152]]'

The surviving three gates are (0,7), (9,14), (18,21) in zero-based coordinate labels. Their raw profile rank is six. Adding (25,30) gives one of the eight surviving quartets. Each cross block in this quartet is nonzero and fixes both of its directed vectors. For a fifth gate, freeze the 8 bits of its row toward those four gates. Each centered affine operand uses 32 raw and four product coefficients. Its incoming column from the four gates uses four extra unknowns. The bordered determinant equations are linear in these 40 bits, **with the same fixed row used for both operands**. [extend.py](extend.py) projects the solution sets back to the 36 coefficients. Among 256 row choices the dimensions are 28 for one, 29 for 254 and 32 for one. These dimensions only concern the first linear test. The two operands must also be independent modulo the preceding eight operand rows. The size of these spaces explains why testing operands independently is weak.

The immediate experiment is to keep the product residual of that fifth gate. First fix both incoming columns too. On rows selecting only from the four old gates, the new product gives bilinear equations in the two operand vectors, with the correction terms linear. Impose those equations together, allowing all earlier products and raw inputs, before introducing a sixth gate. An impossibility for this quartet would still leave architectures with fewer literal pairs. For the unrestricted problem retain the full rank-4, rank-5 and rank-6 first-three raw subspace cases. The explicit rank-six survivor falsifies a blanket rejection of every prefix at depth three.

### Replay

Use this folder in its original location. Run `bash fixtures.sh` for the saved controls and `bash run.sh` for the main calculation and Lean probe. Both scripts write in this study. The history screen is separate and needs the original local thread store. [Readings.html](Readings.html) works offline. The Lean checks cover the Boolean update, two-cycle cancellation, span transfer, continuation and repair statements, and the two elimination counts on literal row lists. They do not check the extraction of the rows or the general correctness of the elimination algorithm.
