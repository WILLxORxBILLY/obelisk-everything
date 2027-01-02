# Quaternionic table rigidity: minimum production certificate and error distance

2027-01-02. Addendum for **Reopen Quaternionic Research Program**, **Unify Obelisk Foundations**, with interfaces to protected-code and algorithm lanes. This strengthens the original-eight table calculation in [global anomaly](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a5647ae989323378bb669a388ffa630945ce1498/new/joint-acquisition-frontier/QUATERNIONIC-GLOBAL-ANOMALY-20270102.md). It does not promote arbitrary functions to cubic cohomology classes.

## 1. Derive the test menu from the actual native production

Use the original eight basis grades, row masks (22,41,73,134,97,146,148,104), q(e_i)=1, nonsingular B, q(a+b)=q(a)+q(b)+B(a,b). Let X={v:q(v)=1}. For any bit table f:X→F2, impose

    f(a)+f(b)+f(a+b)=1  when a,b∈X and B(a,b)=1.

These are quaternionic plane tests. Put g=f+1, so the homogeneous condition is g(a+b)=g(a)+g(b).

The actual positive-production menu is exactly this rule on grades. Generate each new grade c=a+b from two earlier charged grades with B(a,b)=1. Select the first pair in lexicographic order in each previous wave (ties by grade), and one row for every birth. Starting from the eight basis grades:

| Wave | Known grades | New tests | Cumulative tests |
|---|---:|---:|---:|
| 0 | 8 | 0 | 0 |
| 1 | 20 | 12 | 12 |
| 2 | 68 | 48 | 60 |
| 3 | 120 | 52 | 112 |

Each row has exactly one newly introduced coordinate in birth order, so these 112 rows are independent. Given the initial eight bits, choose the unique linear functional ℓ with ℓ(e_i)=g(e_i). Induction forces g(v)=ℓ(v) at every birth. Consequently all 1120 tests hold. Conversely any family of fewer than 112 binary linear triangle equations on 120 independently available bits has solution dimension greater than 8, so cannot force this property. Thus the optimal number is **112**, down from 1120; it is constructive using the native birth relation, not a supplied complete table. In the full 255-coordinate nonzero-grade table, fixing all singular entries to zero requires a further 135 independent singleton equations in the specified triangle-plus-singleton menu, for total 247.

On the charged table there are precisely 2^8 solutions, with f=1+ℓ. On all nonzero grades with singular entries zero, f=q+qℓ. This is stronger than degree≤3 fitting: every arbitrary table obeying the tests necessarily has this evaluation. If a cubic representative is sought, the earlier inflated-cubic proof already identifies its cohomology class. Nothing here shows that other cohomology classes have no invisible component.

## 2. All-size theorem (both nonsingular types, n≥8)

Let V be a binary nonsingular quadratic space of even dimension n≥8, X its charged grades. Any g:X→F2 satisfying the homogeneous triangle rule extends uniquely to a linear character on V.

Proof. For nonzero singular s, define ℓ(s)=g(a)+g(a+s), where a∈X∩s^⊥. Such a exists because q descends to a nonsingular form on s^⊥/⟨s⟩, which has dimension n−2≥6. If a,b∈X∩s^⊥ have B(a,b)=1, the two triangles (a,b,a+b), (a+s,b+s,a+b) show the definition has the same value for a and b. The adjacency graph on charged points of the quotient is connected: every distinct nonadjacent pair u,v has a common charged neighbor by imposing B(u,w)=B(v,w)=1. On the affine space of solutions the direction has codimension two; its polar restriction cannot vanish because its dimension m−2 exceeds m/2 for m≥6 (m=n−2). Thus q is nonconstant on the affine space and some w is charged. Adjacent pairs need no intermediate. Each quotient vertex has neighbors and each edge lifts to all four pairs of lifts, so the doubled graph is connected as well. This proves independence of a.

Define ℓ=g on X and ℓ(0)=0. For any charged endpoints a,a+z, we have ℓ(z)=g(a)+g(a+z): the triangle rule covers charged z, the preceding definition singular z, and equality is immediate at z=0. For independent x,y choose a solving B(a,x)=q(x), B(a,y)=q(y)+B(x,y), with q(a)=1. Again the codimension-two affine flat has nonconstant q. Then a,a+x,a+x+y are all charged. Telescoping gives ℓ(x)+ℓ(y)=ℓ(x+y); dependent x,y give the identity immediately. Uniqueness follows because any nonzero singular vector is a sum of two charged vectors. ∎

The argument starts from binary incidence and does not introduce a measure, Euclidean or Hilbert structure. It does require a nonsingular quadratic form already declared; it is not a derivation of that form from bare otherness.

## 3. Sharp low-dimensional failure

Rank-six plus type does not obey this general extension theorem. Take the even subsets of eight symbols modulo the all-ones vector, q(S)=|S|/2 mod2, B(S,T)=|S∩T| mod2. All 28 charged grades are uniquely represented by pairs. Quaternionic triangles are exactly triangles of K8. Every admissible homogeneous table has g({i,j})=u_i+u_j (use triangles through a fixed vertex); u is determined up to a constant, giving dimension seven. Such table is linear on the six-dimensional quotient iff Σu_i=0. A single marked vertex supplies an explicit nonextending table, so the all-size result cannot be blindly applied in this low rank.

Exact elimination controls in standard binary forms:

| Dimension | Plus points / rank / nullity | Minus points / rank / nullity |
|---|---|---|
| 4 | 6 / 2 / 4 | 10 / 6 / 4 |
| 6 | 28 / 21 / 7 | 36 / 30 / 6 |
| 8 | 120 / 112 / 8 | 136 / 128 / 8 |
| 10 | 496 / 486 / 10 | 528 / 518 / 10 |

## 4. Distinguish noiseless certification from error correction

For original eight the homogeneous table code is a binary [120,8,56] code (the inhomogeneous set is its translation). The computed complete weight census is 1 zero word, 120 words of weight 56, 135 words of weight 64. Analytically write ℓ(v)=B(t,v) using nonsingularity. For t≠0, the signed sum restricted to X equals −(1/2)Σ_v (−1)^{q(v)+B(t,v)}=−8(−1)^{q(t)} by shift v→v+t and the plus-type quadratic Gauss sum 16. Thus weight is 60+4(−1)^{q(t)}, proving the census and distance. A complete noisy table uniquely determines its closest valid table if at most 27 entries flipped; at 28 flips two minimal-distance words can tie. This does not imply the sparse 112 measurements themselves are 27-error correcting: these tests are independent and their syndrome can be arbitrary. It does not prove measurements of a physical source are available. The separation between certificate, correction and operational observation is load-bearing.

## 5. Exact replay and prior art

[Exact standalone checker](https://github.com/WILLxORxBILLY/obelisk-everything/blob/355642241e7e5d5e669b55316bf5c5405bbd776c/new/joint-acquisition-frontier/quaternionic-table-rigidity-check.js) derives the birth roster without supplying it, checks rank and all 256 initial calibrations against all 1120 triangles, and reproduces all eight low-dimensional controls and code weights. Run with Node. Independently executed by the parent in JavaScript, not compiled Lean or enacted native .obl.

Prior art: Hall's [Linear representations of cotriangular spaces, 1983](https://doi.org/10.1016/0024-3795(83)90108-8) explicitly treats binary representations of the orthogonal/triangular cotriangular geometries. [Universal binary embeddings](https://aeb.win.tue.nl/preprints/udim24a.pdf) frame the corresponding line-incidence quotient. These are direct classical comparison points, so the abstract incidence rigidity is not asserted as a new theorem in the literature. The Obelisk-specific contribution here is the exact certificate derived from the actual original-eight production order and its separation from global anomaly, native observability, and protected memory.

## 6. Handoff

- Quaternionic: replace free cubic table fitting with this exact minimal certificate; keep orientation twist, physical cycle witness, and noninflated class classification separate.
- Master: add the production-derived test rank, affine table freedoms and correctable full-table distance to the shared proof graph. Do not conflate with the ten-setting tomography optimum, protected physical reference, or actual native execution cost.
- Algorithm/compiler: produce the same roster from actual native operations, then independently establish whether a physically available observation menu really evaluates each triangle equation and what it costs. No preinstalled row table as derivation.
- Protected-code lane: distinguish raw parity-table distance from quantum error correction and noisy syndrome acquisition.
- No new user prompts required: integrate this addendum in the shared branch at the next hydration.
