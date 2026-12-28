# S₄ under one shared lift

Of the [83 remaining normalized triples](ledger83.json), the calculation excludes **29 with arbitrary raw linear embeddings**. All 24 rank-four patterns fail already on fourth-order data. Five rank-five patterns fail on the actual target, with higher readings used in the final search. The other **44 rank-five and 10 rank-six patterns are open**. In the [original numbering](normal.json), this gives 145 exclusions out of 199 when combined with the [earlier 116](../deficient/RESULT.md). There is no matching circuit here and no unrestricted 32-AND lower bound.

Every degree-tight 31-AND realization of the actual target must therefore use at least five independent original directions among the first three gates of **any** topological order. At raw rank five it also avoids IDs **29, 56, 60, 65, 69**. The argument is a mathematical reduction and executable exhaustion with kernel-checked parts. No enumeration of all higher-rank raw embeddings is claimed.

| Raw dimension | Incoming | Excluded for arbitrary linear forms | Open | Remaining coordinate cases |
|---|---:|---:|---:|---:|
| 4 | 24 | 24 | 0 | 0 |
| 5 | 49 | 5 | 44 | 0 |
| 6 | 10 | 0 | 10 | 0 |

See the [interactive map](Map83.html), [rank-five derivation](FIVE83.md), [per-pattern ledger](ledger83.json), [summary verifier](summary83.py), [counts and open IDs](counts83.log), and [replay entry point](replay83.sh). All IDs start at zero. The parent folder contains copies of previous fixtures. This file supersedes the local copies named REPORT.md and RESULT.md.

## Record and gates

Take the [16 original star masks](../../s4-top-four/target.json). In complemented activation variables z, f is the OR of the sixteen four-edge star monomials on the four-cube. E denotes the XOR over accepting points. E1 = 1, Ez = 0. Put H = E[zzᵀ], T(a) = E[a zzᵀ], Q(a,b) = E[ab zzᵀ]. Inside products a means the linear form a·z. H² = I. All moments use actual Boolean multiplication including repeated indices.

The record is the normalized Walsh spectrum W_f/2 modulo 32. [walsh83.py](walsh83.py) recomputes 41,449 frequencies of weight at most four by signed inclusion-exclusion. A star union with free edge set L contributes zero unless the frequency avoids L. Otherwise its term is the inclusion-exclusion sign times −(−1)^wt(t) 2^|L|. The constant character correction 2^31 vanishes, as do unions with at least five free edges. The mixed difference on four distinct coordinates equals −16 times the integer accepting monomial sum modulo 32. Lower orders work with the corresponding powers of two. The run checked all 35,960 fourth parities, with 19,256 ones, and matched the 1,082,368 ordered entries of H,T,Q, repeats included. [Log](walsh83.log).

Inputs to the circuit are affine XORs of raw bits and available products. AND gates are binary, with unrestricted fan-out, cancellation and affine output. As in [the prior formal-operand argument](../deficient/RESULT.md), take the last AND tapped by the output. For s gates, introduce s−1 formal product bits. The graph indicator has degree at most 2s in 32+s−1 bits. Odd accepting parity forces s≥31. At equality the product of the 62 affine operands supplies the entire top coefficient, the determinant of their linear parts. Thus they form a basis. Absorb translations and within-pair basis changes by propagating affine product corrections through every later use. No disjointness of gate cones follows or is assumed. The first six formal rows can use only two earlier products, so their raw rank is at least four.

For a fixed prefix, take the same d independent raw directions for all its cells, and use the same exterior lift for all columns and tests. Omitting the first three consistency conditions leaves 28 graph factors on the exterior operand pairs. Their mass is one by the determinant. One-operand-per-pair moments are constant by determinant replacements. Center the exterior operands by their singleton means. Repeats reduce by idempotence, and each same-gate pair on this graph can be replaced by its affine tail. Consequently second and third exterior moments belong to V, the span of one and the first six operand readings on the cells. The conditional fourth moment is the sum of three products of pair moments modulo V. See [the explicit expansion](five/RESULT.md) and [the rank-six version](six/RESULT.md).

## Rank four, including arbitrary dense changes of variables

Here V = span(1,x₁,…,x₄,y₁,y₂) on sixteen cells, where y₁,y₂ are the first products. Write p,S,R for cell sums of 1,z,zzᵀ. The third product Y leaves p in Y+V. Expanding the last indicator against centered exterior moments gives **one** choice of L,M,B,C with entries in V such that

    S = pL + M
    R = p LLᵀ + LMᵀ + MLᵀ + B + pC.

On p=0, M must extend S. On p=1, A=L+M must extend S. For every test m annihilating V and supported on one side, the sum of R against m must equal the sum of A∧S on side zero or SSᵀ+MMᵀ on side one. Write u∧v = uvᵀ+vuᵀ. Free extension coefficients are common to every test. The second side also admits necessary rank tests on the same kernel of adjustments, as derived in the [earlier calculation](../deficient/RESULT.md).

### Why fourth order suffices even where the program reads deeper entries

For any fixed four linear forms, two targets agreeing through order four give equal p. To recover a cell at x expand its indicator in the monomials indexed by subsets J containing the support of x. With a single extra raw bit the only undetermined term has |J|=4, so the difference in S is a constant column t. With a raw pair the undetermined terms have |J|=3,4, so the difference in R is an affine matrix D. Transfer the entire lift by

    L' = L,    M' = M+t,    C' = C,    B' = B+D+Ltᵀ+tLᵀ.

Every changed entry stays in V. This works simultaneously on every pair, including the diagonal. Thus the exact target's cell data can be used as a representative even in checks evaluating fifth and sixth moments. The extra readings in the [rank-four subreport](four/REPORT.md) and earlier sparse screening do not make these particular lift contradictions depend on those readings. [Transfer.lean](cert/Transfer.lean) checks the four-bit subset tail, the complemented literals, and the common lift transfer for general index types. Relating the moments to the Walsh record and applying the reduction to the enumerators are written deductions.

### Exhaustion

* [unique4.py](unique4.py) starts with 1,792 admissible pattern and parity-word pairs. The columns of S lie in V+pV. Pairing this space with the four raw axes must have rank four, since any silent nonzero raw form would annihilate H. This leaves 688 words in 16 patterns. [Probe.lean](cert/Probe.lean) checks all 128 alternatives in each of the eight lost patterns and the packed H involution. Its cover computation partitions the cube stars by color. For the union of the missing black stars, every white star must have an edge in this union outside the queried pair for the number of white completions to be odd. The packed parity XORs over the black choices.
* Independently, every one of the 1,792 words has a monochromatic four-cell affine plane killing V. Its indicator q forces E q=0, E[qz]=0, rank E[qzzᵀ]≤4. Indeed each V-column on four such cells has even weight, and the even space modulo its dot-product radical has dimension two. Two copies suffice. [four/REPORT.md](four/REPORT.md) describes the exhaustive 11,251,321 direction orbits and 25,148 surviving indicators. When their mandatory normals span four dimensions, the two covers test 6,267,487 and 4,197,582 candidate spaces, with repeats possible. All 936 words fail. When the span is three, 13,507 three-space representatives lead to 108 residual labeled systems on one fourth vector. All contradict. [Triangle.lean](four/Triangle.lean) checks all 108 extracted XOR sums. [solve3.py](solve3.py) also checks all three edges. This rules out 734 further words.
* Of 122 words with normal span two, exactly 24 intersect the 688 above. Only IDs 103, 183, 198 enter the following test.

### The last 24 words

[Planes.lean](cert/Planes.lean) checks each change of chart from the original gate masks, including the parity shift and slope readings. Number the resulting directions a,b,c,d with bits 1,2,4,8. The parity word is 0xaaa4 or its complement. Let σ=p(0). Both q₄=(1+a)(1+b) and q₈=a+c+d+cd annihilate V and pV and are supported on p=σ. Use F=A if σ=0, F=M otherwise. It agrees with S on the opposite side. On a=b=0 both F and S are affine in c,d by even sum. The c and d slopes of F are the opposite-side sums E[a(1+b)d z] and E[abc z]. The charts certify these as identities on every V generator.

    N = Q(a,b),    P = T(a)+N,    G = H+T(a)+T(b)+N
    x = Gc,        y = Gd,        u = Pd,          v = Nc
    σ=0  requires G = x∧u + y∧v
    σ=1  requires G = x∧y + u∧v.

Indeed x,y are the d,c slopes of S in that order. Summing products of affine functions on the plane pairs opposite slopes. Also cᵀGd=σ, E[acd]=0, E[bcd]=1 and c,d are H-orthogonal to a,b. The second test q₈ requires T(c)d=H(a+c+d).

Of the 9,392 origin-containing planes, 8,928 have rank four and 464 rank two. At rank four the four wedge vectors must span im G. At rank two and σ=1, x∧y=G, so u=0, v=0 or u=v. At rank two and σ=0 the vectors x,y are dependent, and cannot both vanish. If y=0 require u in im G, if x=0 require v there, and if x=y require u+v there. These are homogeneous linear systems on (c,d) once a,b are fixed. [pairsys.py](pairsys.py) compiles them.

Choose the smallest projection among c,d,c+d. It must be nonzero. Fixing it makes the remaining equation T(c)d=H(a+c+d) affine by T(c)c=Hc. Solve the whole fibre, then test the scalar conditions and the matrix equality. [audit2.py](audit2.py) verifies coverage under all 384 symmetries. For fixed a, exchanging b with b+a and swapping c,d preserves the system, exchanging P,N. The [second pass](gray.cpp) reverses basis order and updates the quadratic by its cross terms.

| Rank of G | Jobs completed | Nonzero projections | Reach matrix test | Pass |
|---|---:|---:|---:|---:|
| 4 | 75 / 75 | 22,021 | 46 | 0 |
| 2 | 54 / 54 | 111,956,258 | 467,357 | 0 |

The 54 jobs are six branches on each of nine marked planes. Branches can overlap. See [rank four](cross4.log) and [rank two](cross2.log). This complete second pass supersedes any partially capped preliminary run.

## Coordinate test across all 83

This separate test assigns each independent raw direction of the stored representative to a different original coordinate. Normalization may mix raw forms. This covers the stated coordinate test on each representative and leaves general linear embeddings for the 54 open patterns. A cell in [the ledger](ledger83.json) is a normalized pattern. The ordered input count weights assignments by orbit size. Rows retain a choice of directed coefficient table and one symmetry representative.

[first83.cpp](first83.cpp) uses the 26 nonempty products taking at most one of the six centered operands from each gate. It requires their determinant data and the first columns to share a coefficient table and a labeling. [lift83.py](lift83.py) uses the [common insertion equations](../fifth-joint/REPORT.md). For the pure product subspace U coming from dependencies in the raw rows, first cofactor arrays have their gate index in U-perp. The corrections for the three product readings must be a single alternating array with both indices in U-perp. A solution and the same kernel of corrections are carried into the Hessian test, which uses the Gram bound in [the rank-five proof](FIVE83.md). It suffices to find a violated necessary condition. Passing a relaxation would leave the relevant case open.

| Stage | Number |
|---|---:|
| Ordered pattern and label assignments | 7,729,386,240 |
| Surviving representative and table rows | 7,002 |
| Rejected by simultaneous alternating array | 3,198 |
| Rejected by a quadratic raw test after fixing first readings | 3,670 |
| Rejected by a higher test | 132 |
| Left for a separate identity | 2 |

The initial screen and some fixed first readings use full target information. A separate [projected rank-five test](five/RESULT.md) allows every missing high moment on its 254 supplied rows. Of 508 parity branches, four fail the mass correction, 36 the first equations and 468 a fourth-order pair. The [rank-six test](six/COORDINATE.md) rejects 6,608 of 6,742 supplied rows through order four. The other 134 fail by order five in that test. This gives a sufficient order for each test, without asserting it is minimal. The two rows left by the alternating and Hessian screen are ID 105, codes 4030 and 4075. Both require E[m z₂₅]=0 for

    m = z₅ (1+z₃) (1 + (z₁₁+z₁₂)(1+z₁₆) + z₂z₁₆).

The actual value is one. [Last.lean](six/Last.lean) checks the packed dual certificate. The assignment counter was corrected to retain the highest attained stage over all coefficient tables. [The recount](recensus.log) matches the saved rows byte for byte in [checkhit.txt](checkhit.txt) versus [pass83.txt](pass83.txt). Counts and ranks are distinct, and no collision of screenings substitutes for a shared lift.

## Obelisk collision and minimum repair

Restrict the adversarial domain to the actual target and its XOR with one affine five-flat. The free coordinates are among 2,3,5,11,12,16,25. Fix all others at one. Impose z₂+z₃=1 and z₂+z₅+z₁₁+z₁₆=1. Every one of the 32 points is accepted by f. Therefore the Walsh/2 change at every frequency is a character sum on the flat, either 0 or ±32. The full mod-32 record agrees. The desired bit E[m z₂₅] flips. If the future operation is the identity or another toggle of that flat, no decoder from the record alone can recover this bit, and adjoining one bit suffices by XOR with the toggle. This is exact minimal repair on this two-target domain. The edit repairs the two first profiles but fails a further Gram check. It supplies no circuit. [Native replay and recovery](native83.json), [counterfactual](six/counter105.py).

## Verification and use

Work from this folder. The sources outside the study are read-only. No Lake build is used. The replay scripts assume the existing directory layout, Python 3.12, Clang and the specified Lean 4.36 cache.

* Run `bash replay83.sh verify` for the digest list and ledger assertions, or `bash replay83.sh cert` for consecutive Lean checks. The latter uses the shared [one-file checker](../check.sh). The new files print their axioms. No custom axioms, native decisions or placeholders are used.
* The modes `coordinate`, `four`, `five`, and `native` regenerate the respective calculations. The first two stages have large enumerations. The shorter `residual` mode reuses the plane list and the three-space screen. For preservation run the regenerating modes in a copy at the same directory depth. Some prior-study intermediate logs are retained for comparison.
* The [rank-four proof log](cert/proof.log), [chart checks](cert/planes.log), [transfer checks](cert/transfer.log), [rank-five projected checks](five/projected-lean.log), [last two completions](cert/lastfive.log) and [ID 105 checks](six/last.log) delimit the kernel coverage. Translating a general circuit to these tables, computer enumeration, Walsh extraction and the source-to-table verification are mathematical and executable steps outside Lean. The complete lower bound has not been formalized.
* The native receipts use the current core with an expected SHA-256 on the second pass. The local recovery suite agrees on the collision. Prior controls and signatures are in [canon.log](canon.log), [replay.out](replay.out), [later.log](later.log), [control83.log](control83.log) and [the original hash checks](orig-after.check). The old five/five.sha256 predates the expanded five/RESULT.md. The current five/final.sha256 supersedes it.

## Residual problem

The six rank-five IDs 30,31,32,33,110,118 have 4,456 coefficient charts left in the two marked orbits. Their largest affine fibres have dimension 22. The other 38 rank-five and 10 rank-six families have only partial arbitrary-embedding screens. The direct next test on the six is to contract the remaining pair equations with every common linear combination of annihilators before expanding a fibre. The ID 60 failure shows specifically why checking only a basis of scalar rank inequalities loses information. No inference about asymptotic P versus NP follows.
