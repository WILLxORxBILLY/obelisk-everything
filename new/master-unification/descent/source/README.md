# The sign of a quadratic form changes the cost of writing its charge

[All ranks divisible by four](UNIFORM.md) · [Native discovery](check.py) · [Classical trials](data/Charge.obl) · [Force controls](data/Domain.obl) · [Compiled paths](data/compiled.json) · [Full exclusion](exclude.cpp) · [Lean](Evidence.lean) · [Order experiment](paths.py)

## 1. The distinction to retain

Let V be a binary space of dimension r with nondegenerate polar B of a quadratic form q. Use plus or minus for the sign of its Gauss sum Σ(−1)^q. For the [ten-case construction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/efc318ad6d3f026e9d13702740ee4f0e7700eb07/new/joint-acquisition-frontier/core-concordance-v1/PROOF.md) take S in this order

    24 205 242 132 96 144 72 88 152 219.

For x in the eight-bit cube c(x) records the parities x·s in this order. The check derives B by overlap parity and q by half the weight modulo two. It recovers the annihilator 0,481,542,1023, giving two blocks of five with independent even supports. It checks B against all ordered native charged pairs and recovers the same charged population. This takes S as the specified case bank. It does not infer those ten historical rows from bare otherness.

**Task.** Receive x in V, a four-state marker (t,e) in an arbitrary unknown initial state, and any fixed list of charged actors k, so q(k)=1. Each instruction asks one direct comparison B(k,x) and conditionally performs one permutation of the marker. Every input x is admitted. Require the reversible map (t,e) ↦ (t,e+q(x)) on all four starts. No stored auxiliary bit, changed x or branching read schedule is allowed. Price the number of instructions including repeated queries. Arbitrary permutations on either answer and fixed permutations between instructions are allowed. Move the zero-answer permutations to one end by conjugation. Their product must be identity since q(0)=0. Thus we can normalize each zero answer to identity.

**Theorem.** Under these rules the exact costs are

| Dimension | Plus | Minus |
|---:|---:|---:|
| 4 | 6 | **7** |
| 8 | **11** | 10 |

In particular the original pair of cells, priced separately, costs 7+7. Their joint square charge costs 11. A single aggregate answer loses the two individual answers. If the same aggregate is requested but each instruction is restricted to one of the local cells, at least 14 are necessary by setting the other cell to zero in turn. Concatenation attains this. A joint program must therefore use nonlocal actors to attain 11.

The theorem is invariant under change of basis by the standard binary quadratic classification. For clarity, split off symplectic planes. A plane is hyperbolic if it has a nonzero singular point, otherwise it is anisotropic. Two orthogonal anisotropic planes contain a hyperbolic pair by adding the same charged vector of the second to both generators of the first. The residual plane has positive Gauss sign by multiplicativity, so is hyperbolic. This gives the two normal forms.

## 2. Why the ten case reads are insufficient in the charged grammar

On a dirty marker let F toggle t, H add t into e and V toggle e. Chronological H,F is an order-four motion whose square is V. Apply that motion once per positive case predicate x·s. Cancellation restores t. Its square law writes exactly q(x), even on an unknown old e. [Lean](Evidence.lean) verifies the all-size half-weight identity. The same computation on x, y and x+y writes B(x,y) by polarization if the three inputs can be submitted successively.

On the ten-case source all ten position reads have **singular** B-dual keys, namely 231,37,38,33,6,9,18,115,143,36. In the even support model the key for a position is the other four points of its block. Its half-weight is two. The cancellation computation is valid with those supplied predicates and fails the charged-only access rule. This mismatch survives arbitrary changes of the four-state permutations, as proved below.

**Matching upper bounds for the other sign.** Take even words independently on blocks of lengths (3,3) or (3,7). The Gauss sums are respectively +4 and −16. A dual key for a single position is now the other two or six points of that block. Its charge is one, so each quarter-turn uses exactly one allowed read. [Replay](paths.log) verifies every key and full reconstruction.

## 3. Exact lower bound

Write n for the instruction count and C for the linear image of x in the n control bits. C has dimension r. Otherwise adding a nonzero element of the kernel would preserve q everywhere, making that element polar-radical.

**The singleton collision.** A shortest program has no identity instructions. If the unit vector at coordinate i belongs to C, some increment d changes just that control. Yet q(x+d)+q(x)=q(d)+B(x,d) takes both values. On a pair with equal output the common incoming permutation covers all marker states and the common outgoing permutation is injective, so the conditional permutation at i must be identity. The unequal pair contradicts that conclusion. This is the [formal cancellation lemma](Evidence.lean). Consequently n>r.

**One extra query.** For n=r+1 the only parity equation must use every bit. Any pair of hits is attainable. Identify four states with the two-bit affine plane. Every permutation is affine since 4·6=24. The linear parts of any pair must multiply to identity. Hence they all equal the same involution L. L=I would give a linear answer. Otherwise choose coordinates so L(t,e)=(t,e+t). The first coordinate of the output displacement is linear, so the requested nonlinear flip has to lie on the second axis. Thus all first-coordinate translations on hits are the same by the two-hit tests. They must be one, or the answer is linear. The resulting quadratic on C is the half-weight function plus a linear term, since each earlier hit contributes once to every later hit. Each coordinate's B-dual is the complement of that coordinate, of weight r. For r divisible by four its half-weight charge is zero. The linear correction would have to take value one on all r+1 duals, which sum to zero in odd number. This proves n≥r+2 for every such rank, including both ranks of the table.

**Two extra queries.** Now dim C⊥=2. Each parity-check column is nonzero by the singleton collision. Name the three possible column types 1,2,3 by order of first appearance, which is allowed since GL(2,2) permutes them freely. At least two types occur. A singleton type in a two-type word would be a permanently zero control. The following is a finite proof by exhaustive elimination, reproduced by [exclude.cpp](exclude.cpp) with no random choices, orbit oracle or external optimizer.

1. Enumerate the column type strings by appending a seen type or the next new type. The first 1 and 2 give pivot positions. Filling the other bits freely and solving the two equations lists exactly C. Denote the embedding by X and its coordinate linear forms by coord.
2. Two positions of one type can appear as the only hits. Their GL(2,2) parts must be inverses. A class of size at least three therefore has a single involutive linear part. Enumerate all six choices for the first occurrence subject to that restriction. Reject if the linear part of the product is ever nonidentity.
3. Give each command two unknown translation bits. For every control pattern the total translation is linear in these unknowns. The code scans the group product from the left, adding each translation transformed by the preceding linear factors. Thus the rightmost factor acts first. The enumeration includes every order. Set the preserved bit to zero. Set the answer on each support larger than two equal to its quadratic interpolation from weights one and two. The constant is zero. This gives a homogeneous binary system.
4. Eliminate using the least set bit as pivot and back-substitute to generate a kernel basis. Reject if a nonzero vector is polar-radical for all answers on the basis. Every allowed answer would have that same radical element by linearity. Otherwise enumerate every nonzero kernel combination, reject singular polar matrices and solve B(k,–)=coord separately for every instruction. Keep only those with all q(k)=1. Finally compute the Gauss sign.

| n | Type strings | Linear choices passing | After common radical test | Translation assignments checked | Full rank | All charged | Target sign |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 6 | 115 | 1,498 | 190 | 47,426 | 16,768 | 40 | 0 negative |
| 10 | 9,831 | 99,450 | 11,045 | 45,196,507 | 5,027,840 | 480 | 0 positive |

The [exact output](exclusion.log) includes opposite-sign controls, avoiding an exclusion by an empty model. With m=r+2 there are at most 3^m strings, 6³ linear choices per string, 2^(2m) translations and 2^r evaluation points. This is fixed-rank synthesis with exponential worst-case search. The r+1 lower bound is analytic. No asymptotic separation in general circuit complexity follows.

## 4. Deriving and implementing the missing read

Use the same elimination in reverse. A word template assigns H, F or H followed by F to each control and optionally V. Search binary control spaces on which t is restored and its initial value has zero coefficient in the answer. For hit pattern z with conditional parameters u,v,w, the exact answer is

    Σᵢ wᵢ zᵢ + Σ_{i<j} uᵢ vⱼ zᵢ zⱼ.

Here u toggles F and v triggers H before F at that instruction. The first term allows changing the linear convention. Retain a full-rank answer of the required sign with charged coordinate duals. The compact witnesses below use bit zero for the first instruction. Type 1 means F, 2 means H and 3 means H then F. The V mask toggles e after these.

| r | Types | Basis of admissible hit strings | V mask |
|---:|---|---|---:|
| 4 | 1323312 | 68,10,81,98 | 8 |
| 8 | 21231333323 | 5,1032,18,35,67,1152,259,1538 | 27 |

[The compiler](check.py) starts from these abstract templates and recomputes an isometry by adjoining one vector at a time with the prescribed charge and pairings. It next finds each allowed key by comparing with that basis. The joint actors in order are 139,1,17,53,243,224,238,245,148,104,168. [Domain](data/Domain.obl) rejects the first read alone, forces both attained fibres free and the absent fibre infeasible, then derives the target with the completed reads. The unrestricted Boolean derive judgment alone gives no lower bound for the reversible program.

**Execution.** Do not ask q of just one charged resident. That would be constant. Supply two charged residents a,b and represent x=a+b. All 256 values occur. The two cell experiments use two members of the same cell. Each B(k,x) is the XOR of B(k,a), B(k,b). For each component involution in the command, apply the [full-target switch](../../recorder/SWITCH.md) first for a, then for b. This implements the XOR control even on a dirty marker. Adjacent factors within a command retain their prescribed order. The 1,7,3,5 marker uses (2,27) for F, (1,7) for H and (2,4) for V. The native production tree and every successor are regenerated before synthesis. Only the third resident changes. Contact attempts include misses.

| Calculation | Conditional switches on individual residents | F18 attempts | Host starts checked |
|---|---:|---:|---:|
| First cell | 22 | 1,236 | 400 |
| Second cell | 22 | 1,320 | 400 |
| Joint | 42 | 2,424 | 57,600 |

These are upper bounds on elementary contacts, excluding the installation of produced actors, controlled selection of a stream and any physical meter. [Charge.obl](data/Charge.obl) executes six full native paths, one positive and one zero output per word. The host exhaustive check uses the native transition table. The marker can be reused on either old answer, and reversing the complete word is legal. A coherent implementation on an antisymmetric e state realizes the sign (−1)^q without exposing the answer. The preparation, coherent lift and private history are additional hypotheses.

## 5. A source test without an idle path

[Source test and countermodel](SOURCE.md). Two ordered histories cancel common per-actor phase errors and permit a quantitative stopping test. A successful closure or a calculated sign by itself does not establish that a particular bearer was present.

## Replay

Run `python3 -B synthesize.py | diff synthesize.log -` for the all-rank discovery and checks. Run `bash replay.sh /path/to/readers` with the historical reader directory, Lean 4.36.0, Python 3.12, NumPy and a C++17 compiler. The parent build explains the historical Space stand-in. [Native log](native.log) · [Receipts](data/receipts.json) · [Lean log](lean.log). The finite S4 enumeration is separate from the three Lean lemmas. The general affine permutation and Gauss facts and reversible branching-program method are standard. The finite charged minima here are specific to this fixed comparison service.
