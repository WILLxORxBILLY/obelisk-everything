# Core LV — Recognizing a two-expression response costs exponentially more than decoding a promised pair

## Main theorem and scope

Core LIV proves that a known unordered pair of distinct n-bit profiles can be decoded from 2n−1 adaptive binary responses. But the foundational issue raised in Review Codex Sessions is logically prior: is a response actually the disagreement of two expressions? In the full finite Boolean question algebra this is an exact property, not a statement about physical time.

Let N=2^n, n≥2. A scalar additive response L on all Boolean functions on a set of N profiles, with L(1)=0, is uniquely represented by an **even subset** Y of profiles: L(f)=Σ_(x∈Y) f(x) mod 2. The access contract permits any Boolean question f, returning this one parity bit. The response represents exactly two distinct endpoints iff |Y|=2. No pair promise is now given. We distinguish three tasks:

| Task | Sharp worst-case answers |
|---|---:|
| Decode an already promised pair | 2n−1 adaptive (LIV) |
| Certify exactly two endpoints, without identifying them | N−2 adaptive |
| Certify and identify both endpoints | N−1 adaptive |
| Certify with fixed questions only, n≥3 | N−1 |

Thus at rank eight: 15 answers to decode a promise, **254** to certify a pair, and 255 to certify and identify it. The earlier rank-eight result of 62 or63 concerns a different, already restricted stationary-turn scalar-interface family. This theorem concerns all even responses on 256 profiles and does not overwrite that result.

## 1. Adaptive lower bound: N−3 cannot certify

An adaptive leaf after k parity questions is an affine coset in the even subspace of F₂^N (dimension N−1), of dimension at least N−1−k. On an accepting leaf every possible response must have weight two. An affine subset consisting only of weight-two binary vectors has dimension at most two: each coordinate on it is constant or balanced. If c coordinates are constantly one and j vary, then expected weight is c+j/2=2, so j≤4. For j=4,c=0, affine dimension three would fill the entire even parity space on the four variables, including weight zero. For j=2,c=1, remaining parity limits dimension to one. Constant coordinates add no dimension.

If k≤N−3 at every accepting leaf, every leaf containing a pair has exactly dimension two and consists of four weight-two vectors. On such a leaf each of the four varying coordinates occurs in exactly two of the four edges, so the leaf contributes even degree at each profile. The disjoint accepting leaves would partition all edges of the complete graph on N profiles into even-degree pieces. But each vertex of this complete graph has degree N−1, odd because N is even. Contradiction. Some accepting path requires at least N−2 questions.

This is a sharp worst-case decision-tree lower bound, including fully adaptive choice of questions and arbitrarily expensive deterministic computation between queries.

## 2. Explicit attaining certificate algorithm

Pair the N profiles into M=N/2 two-element blocks. Read parities of M−1 blocks; the last follows from overall even parity.

* Exactly two odd blocks: each contains exactly one endpoint. For each other (even) block, read one coordinate and reject if nonzero (that block would contain two further points). Uses (M−1)+(M−2)=N−3 bits.
* No odd block: both coordinates in each block are equal. Reduce to binary variables indicating fully occupied blocks. Because M is even, pair these variables into M/2 pairs. Read parity of each pair, requiring exactly one odd pair; on each even pair check one variable is zero. This certifies precisely one occupied original block in M−1 additional answers, for N−2 total.
* More than two odd blocks: reject.

All tests are genuine Boolean scalar questions, not an assumed endpoint oracle. It is the combination of parity and composition that certifies the relation. Exact worst-case N−2. The successful leaf need not identify which end of an odd block is populated.

To certify and identify, each accepting leaf must contain a single response rather than multiple pairs. This requires its affine dimension zero, hence at least N−1 independent binary questions. Reading N−1 individual coordinates and inferring the last attains it.

## 3. Fixed certificate lower bound N−1 for N≥8

Any fixed panel of fewer questions has nonzero kernel vector k in the even subspace. If its decision exactly recognizes all and only weight-two responses, translating every pair by k must still give weight two. That is impossible for N≥8: for |k|=2 choose a disjoint pair; for |k|=4 choose a disjoint pair; for |k|≥6 choose a pair inside its support. In each case the translated weight is not two. Hence kernel is zero and N−1 independent fixed questions are necessary and sufficient. N=4 is exceptional: complementing all four coordinates preserves weight two, permitting the two-query fixed certificate.

## 4. The foundational distinction this establishes

The original endpoint theorem says when a scalar response must be expressible as exactly two unordered endpoint evaluations, given access to the whole Boolean algebra. The access cost is now sharp. A compact reconstruction of an assumed relation is **not** a compact certificate that the purported relation is the right one. This is the critical binary exponential in a concrete model: O(n) identification under a promise versus Θ(2^n) black-box certification. It is an information/query distinction, not a proof of P≠NP or an unconditional physical time lower bound.

The result also explains why the new Blueprint 38 at 8e8a032859a8496d443a05da6fed3502b0cbddea matters. Its geometry can select the next effective address even through indefinite positive change, but occurrence and exhaustive exploration remain separate. A successful short run and an elegant endpoint decoder do not certify a full hidden-source assertion. The phase controls and canonical operator chain of L–LIII likewise derive exact actions under their interface while not supplying independently grounded physical occurrence. The three notions—existence of a mathematical relation, identification with an admitted promise, and complete operational certification—must remain distinct.

The new Native Arithmetic dimension-penalty result 69543f18b5fd86f7dfe9600a7ef8c2d923a570a9 establishes dynamic causal repair scaling in another contract, not this decision-tree lower bound. This proof makes the exact access and composition cost explicit so those programs can be joined without equating different resources.

## Replay and status

The companion enumerates every even subset for N=4,8,16, including every malformed response, and verifies exact decisions and attained worst-case success depth. No physical query interface, native executable or kernel proof is asserted by this finite replay. The argument is elementary affine geometry and decision-tree reasoning; priority has not been assessed. Source relation: Review Codex Sessions `47ea83327ba87d5e44ed9e0067d023a60507869f`; Core LIV `60f8ba02ddfdbcbd99c5afaf657bb5e4957b94ae`.
