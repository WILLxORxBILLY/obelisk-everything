# Why a common lift eliminates five more unrestricted patterns

This is the proof and executable search guide for IDs 29, 56, 60, 65 and 69. It also gives a finite restriction for IDs 30, 31, 32, 33, 110, 118. Letters denoting linear forms also denote their evaluations. All sums of bits are in F₂. [Reproduce](replay5.sh). [Main results](REPORT83.md).

## One map covers every test

Use [the conditional expansion](five/RESULT.md) on five independent raw linear forms, with V the seven-dimensional span of one and the six operand readings. Write A and B for the local parts of the two restored indicators, and p=AB+D₀ where D₀ lies in V. For each raw column i there is a lift hᵢ of 28 coefficients, the V coefficients of Lᵢ,Mᵢ,Nᵢ,Pᵢ. Let C have rows hᵢ. If Y has columns pV, AV, BV, V on the 32 cells, then for every cell function r,

    E[r z] = C Yᵀ r.

For λ killing Y, E[λ zzᵀ] = C g(λ) Cᵀ. The 4 by 4 block table for g is

    p  A  B  1
    A  0  1  0
    B  1  0  0
    1  0  0  0

where a block u means the 7 by 7 matrix Σcells λ u Vᵢ Vⱼ. These follow by multiplying the restored indicators and replacing the exterior fourth moments by the three pairings modulo V. This fixes one C for every r and λ, even when there is a large kernel of individual lifts. For the 5,406,720 charts passing the local rank requirement we take all the weight-eight quadratic λ that kill VV, τV, Y₃V and ABV. Here τ and Y₃ are the two residual products, called τ and Y in the subreport. Each λ is a product of two independent affine factors. The resulting g has rank at most four as checked by the local enumeration. In particular the original raw realization must use the [same 25,148 planes](four/planes.json) as in rank four. These are necessary conditions. Coefficient charts are counted with multiplicity, independently of raw embeddings.

Here is a direct rank check. On the eight points of λ, V is totally isotropic for the ordinary dot product since λ kills VV. Hence the dimension is at most four. All three relevant blocks p,A,B are alternating on this restricted space, and kill its constant direction. The plain block vanishes. If the effective dimension after constants is at most two, the matrix has rank at most four because its bottom-right block is zero and the first block has at most two rows. Otherwise the restricted V is four-dimensional and self-dual. A and B are in that space because λ kills AV and BV. Triple multiplication followed by summation gives an alternating three-form modulo constants. Either this is zero or the images of A,B are dependent since λ kills ABV. Thus the two off-diagonal blocks together have rank at most two. The remaining alternating block on the kernel of that pairing has dimension at most one when the off-diagonal rank is two. If that rank is zero the only block left has size three. In both cases the full rank is at most four. The [explicit census](verifycap.log) independently checks **every** chart–plane incidence, with ranks 0, 2, 4 occurring 79,872, 559,104, 16,711,680 times.

[sets5.cpp](sets5.cpp) and [planes5.py](planes5.py) give 172,032 charts with no such λ and 1,351,680, 2,908,160, 974,848 with normal spans of dimensions two, three, four. In 15 patterns this dimension is always at least three. In 11 of those every chart contains a family of three tests

    λ₁ = ab,     λ₂ = ac,     λ₃ = a(b+c)

for independent local linear forms a,b,c. [pencils5.py](pencils5.py) joins the actual target planes with common factor a and closes the neighbors under b+c. There are 67,120 marked choices (a, span(b,c)), reducing to 221 under the 384 symmetries. Every marked choice was recovered by expanding the list back. A rigid search must allow all six ordered bases of the second space.

## The quotient that fixes three directions

Write d(r)=Yᵀr. Let D have columns d(a), d(b), d(c), d(bc), d(abc). In raw coordinates their required images are

    D' = [Ha, Hb, Hc, T(b)c, Q(a,b)c].

Denote g₁,g₂,g₃ by g and their required images Q(a,b), Q(a,c), Q(a,b+c) by G. Compare E[bc], rank D, each rank gᵢ, rank [D gᵢ], rank [g₁ g₂] and rank [D g₁ g₂] to their target values. Also pass to the quotient by the image of D. With π any linear map of kernel im D, take ranks of πgᵢπᵀ and their joint column space. Since CD=D', C induces a map on the quotients. All image ranks are bounded by source ranks. A basis change of b,c permutes the tests, preserves the span of D' since E[ab z]=E[ac z]=0, and preserves E[bc] since the first moments vanish. Thus these comparisons lose no labeling. [restrict5.py](restrict5.py), [restrict.in](restrict.in), [deep5.cpp](deep5.cpp).

For each of the 11 families, each chart is rejected or has a selected pencil with rank D=5, zero projected forms and a required target among precisely two marked orbits. The representatives in the original zero-based coordinate masks are

| E[bc] | a | b | c |
|---:|---:|---:|---:|
| 0 | 0x101 | 0x103 | 0x20200 |
| 1 | 0x101 | 0x103 | 0x20002 |

The target matrices in both cases are E∧w₁ and E∧w₂ where here E denotes the fifth column of D', the coordinate vector at index 24. The two w's are independent modulo D'. [force5.py](force5.py) checks this for all twelve labelings.

Zero projection gives an exact decomposition gᵢ=Σⱼ Dⱼ∧wᵢⱼ. Pick functionals dual to the five D columns and successively remove their wedge terms. The program checks zero residual. Modulo D', the first four wᵢⱼ per matrix must be sent to zero and the last ones to two independent vectors. This follows by contracting with a dual to each D' column before passing to the quotient. A lift violating this independence is impossible. The [log](deep5.err) counts 148,480 early rejections. The counter called bad counts attempts on alternate pencils, and extra counts directions added as free variables. Neither contributes to the rejection count. No chart went uncovered.

## Solve both remaining directions together

Complete the local basis by d,e. Stack the five D columns with the fourteen d(r) obtained by multiplying each of d,e by 1,a,b,c,ab,ac,bc. For clarity, d(r) here denotes Yᵀr even when r contains the variable d. The required image of each added column is linear in d or e under the fixed matrices H,T(a),T(b),T(c),Q(a,b),Q(a,c),Q(b,c). Each linear dependence of the 19 source columns supplies 32 scalar equations. Also impose their local scalar moments, including abcd and abce. Express the wedge terms above in the same columns, retaining extra free directions when necessary. For each matrix and their sum, project away the D' combinations multiplying those free vectors. This is a relaxation. Every remaining entry is linear in the same 64 bits. The system has to hold for at least one of the six labelings associated to the scalar E[bc]. See [all5.cpp](all5.cpp), [aff5.cpp](aff5.cpp), [affine census](jointtally.log). The 1,441,792 starting charts leave 25,872.

Add de, ade, bde, cde to the column tests and impose all seven scalar readings of de times 1,a,b,c,ab,ac,bc. The corresponding vector readings are bilinear in d,e, using the actual cubic and fourth arrays. [bilinear.cpp](bilinear.cpp) enumerates the least-dimensional projection among d,e,d+e of the affine solution space, always of dimension at most eight here. On a fibre the remaining tensor equation is affine. For the sum projection this uses Boolean idempotence. Solve by elimination and keep only fibres containing independent directions. With one projection fixed, if it lies in span(a,b,c) all solutions are dependent. Otherwise at most 16 choices of the other vector can be dependent. Testing up to 32 distinct points thus suffices for this existence test. The search leaves **6,376 charts** across eleven patterns. Everything to this point uses moments through order four.

| IDs | Charts per ID | Largest remaining fibre dimension |
|---|---:|---:|
| 29, 56, 60, 65, 69 | 384 | 8 |
| 30, 110, 118 | 640 | 22 |
| 31 | 864 | 22 |
| 32 | 648 | 22 |
| 33 | 1,024 | 22 |

The [remaining signatures](open5.json) index [the affine systems](bilinear.in) and [fibre counts](bilinear.log). They include the five rows subsequently exhausted. The [counts](final5.log) are upper bounds before removing dependent points within surviving fibres.

## Finish the five smaller cases on the actual function

[small5.cpp](small5.cpp) recovers the full chart behind every retained small signature. [expand5.cpp](expand5.cpp) enumerates all independent d,e. [slab5.py](slab5.py) tabulates actual moments using the original star unions. [profiles5.py](profiles5.py) and [pair5.cpp](pair5.cpp) check the full mass and first equations. Here the fifth mass and higher first readings are supplied, so this stage is an actual-target test. For each relation λ the rank of its required pair matrix is at most rank g(λ). Dropping some expensive tests only enlarges the possible set.

For a simultaneous check, lift each first column once. Append a basis of the homogeneous kernel. On this enlarged list take the Gram matrix of g(λ) and add the required pair matrix in its upper-left corner. Call the result R and its kernel-indexed rows Rₖ. If a shared correction works, the graph of the corrections is totally isotropic. In the graph-plus-kernel basis the upper left block vanishes, forcing rank R ≤ 2 rank Rₖ. [check5.cpp](check5.cpp) implements this necessary inequality. The [first log](pair5.log) and [second log](check5.log) give the following counts with multiplicities.

| ID | Independent completions | Full p,S | Pair rank | Individual Gram | Common lift |
|---|---:|---:|---:|---:|---:|
| 29 | 614,400 | 307,200 | 5,114 | 0 | 0 |
| 56 | 614,400 | 307,200 | 5,114 | 0 | 0 |
| 60 | 608,256 | 304,128 | 4,890 | 2 | 0 |
| 65 | 614,400 | 307,200 | 4,416 | 0 | 0 |
| 69 | 608,256 | 304,128 | 4,224 | 0 | 0 |

The last two completions share signature 183327 and have d=65792, e=67633184. The labelings interchange b,c. [last5.py](last5.py) recomputes all nine tests directly from the cover. Each individually gives ranks (2,1). The XOR of tests one and three gives ranks **(2,0)**. Its monomial bit mask is 8 XOR 1792 = 1800, i.e. ab+d+ad+bd in this local order. On raw pair (0,24) every common lift predicts one and the true bit is zero.

[LastFive.lean](cert/LastFive.lean) checks each packed local moment matrix, annihilation, and the final pair prediction against the supplied data. In moment coordinates let J be the stored linear choice of lifts. For every true lift h of u, h=Ju+(I+JY)h. The checked bilinear product annihilates all pairs of residual columns and both cross terms with the chosen representatives. Hence it fixes the predicted bit on the entire fibre. The argument applying the checked table to arbitrary columns is written. [Axioms](cert/lastfive.log).

For a separate check, only nine raw coordinates are involved. Summing over the omitted coordinates kills every star union failing to include all of them. XOR equal projected monomials. The resulting 24-term ANF was evaluated by the pinned native engine on all 512 assignments, with the two labelings and observed columns 1,z₀,z₂₄,z₀z₂₄. Both four-word records agree with the kernel inputs. [Native compiler](native60.py), [receipts](native60.json), [output](native60.log). The postprocessing and coverage of the entire search remain outside the kernel. [The replay](audit5.checked) reproduces 17 saved files exactly.
