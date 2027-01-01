# One matrix, three kinds of saving

## 1. What is forced

Consider the same active matrix H on m binary inputs. It can have three different operational roles.

| Experiment | Individual requirement | Joint requirement | Exact exponential criterion |
|---|---:|---:|---|
| Early pair before dense late suffix | 4^m messages | N(H) messages | E ν(S) = Ω(m) on fair subsets |
| Same-case completed bits u on the full cube | 2^m answers | 2^r answers | m−r = Ω(m) |
| Population law of those bits, including stock | 2^m scalar basis size | 2^r scalar basis size | m−r = Ω(m) |

Here r=rank H. Answer count is the communication price when an informed sender has no receiver side information and no late tests. Scalar basis size assumes unrestricted inventories and independently priced linear totals. Subtract one if stock is supplied. If the population target consists solely of the separate expected values of the rows of H, it requires just one nonconstant total for each distinct nonzero row on the full cube. That is weaker than asking for their joint distribution.

**Equal rank can give opposite asymptotics.** Set m=2r. For r disjoint parity pairs, the dense savings ratio is (16/14)^r. For a second family use H=[I_r | A] with a binary r by r matrix A. Under fair restriction choose a identity columns and b columns from A. Quotienting by the chosen identity columns leaves a matrix of size (r−a) by b. Under independent fair entries of A, this remaining matrix is uniform. For any uniform p by q binary matrix with q≤p, the expected number of nonzero kernel vectors is (2^q−1)2^(−p)<1 by summing over nonzero vectors. Its expected nullity is therefore <1. For q>p apply the same bound to the transpose and add q−p. Averaging gives

    E_A E_S ν(S) ≤ 1 + E(a+b−r)₊ ≤ 1 + √(r/2).

The chance of any zero column in A is ≤r/2^r. Conditioning on none increases this upper bound by at most the reciprocal of the remaining probability. Thus there exist all-active rank-r matrices with O(√r) dense log savings, compared with Θ(r) for the paired family. No unproved random matrix assertion is required. Both families give the identical 2^r contraction **after** all bits are acquired. The dependence on partial incidence is genuine.

## 2. What is supplied

Fix a completed stream fibre. Its hidden bit vector may describe sign, actual successful issuance, gap membership or other recorded evidence. Its attainable set A must be derived from that interface. A full cube of sign bits for independent copies is supplied by the 28/16 split. On a public tuple of ambiguous streams with independent success or pooled failure available, success flags also give a cube. A tuple of **visible signs** cannot simultaneously certify those flags. Availability on independently chosen words never entails simultaneous access to the required coordinates of one occurrence.

## 3. Minimum repair

Suppose the aim is a population histogram of Hu, not just the individual parity means. For each binary test b of the output, the pulled-back character is χ_(Hᵀb). Exactly 2^r distinct characters occur on the full cube. Any two distinct are orthogonal under counting, by pairing every input with the result of toggling one differing coordinate. They span the output-cell indicators, since averaging all output characters weighted by their value at a candidate output vanishes off that output and is one on it. Consequently a menu of parity totals plus stock identifies this histogram iff **every nonzero vector in the row space** is available. If a nonzero h is missing, the two nonnegative inventories 1±χ_h agree on every available total and disagree on the target. This is the precise obstruction even when individually requested parity marginals are known.

A menu with complete same-case access on subsets from a downward-closed family J supports exactly characters whose support lies in J, under free Boolean postprocessing and linear aggregation. Thus the largest required joint probe order on the full cube is the largest Hamming weight of a row-space vector. For H=[1 … 1] a single joint scalar beyond stock suffices yet its support has size m. For identity H the output law requires all 2^m−1 nonconstant characters. For the global parity answer, entropy order m, zero paid ANDs after acquisition and one scalar total beyond stock hold simultaneously.

For arbitrary attained A, replace all characters by their restrictions. The output histogram dimension is |HA|. The exact criterion becomes span containment. Missing a particular character label need not matter if its restriction is already spanned. With incidence u₁=⋯=u_m, every even parity is constant and every odd parity is one observed coordinate. In contrast independent success flags require all coordinates to certify all-success with no syndromic alias. [Swift comparison, unrestricted](data/unrestrictedall.core.json) · [Linked](data/linkedall.core.json)

## 4. Next irreducible reduction

On a declared support-test interface, convert the attained reply cells and surviving histories into the widths in [the packing law](THEOREM.md). With all queries costly and no availability flags, a missing context incidence can instead produce an all-denial twin. No scalar span or rank calculation produces the absent contact. Separately, if a paid test gives a *destructive* observation rather than a stable one, the state must include its transition. The exact finite replacement is a decision recursion: a set is resolved when its target is constant, otherwise choose an allowed test and require resolution of every attained successor branch at the remaining budget, carrying the original identity along. A sender alphabet K exists iff its input cases can be partitioned into K resolvable sets, for an informed sender. This is the adversary implemented in [the small-bank control](laws.py) in the stable case.
