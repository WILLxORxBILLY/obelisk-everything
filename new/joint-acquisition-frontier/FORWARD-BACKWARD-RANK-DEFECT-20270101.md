# Forward/backward rank and exact history-projection defect

Same [Blueprint 24](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c1f933a5861ad81c6aa9864153a18506f087e9bc/new/blueprint-transfer/REPORT-24.md) fixture as the [derived controller](ALGORITHM-DERIVED-CONTROLLER-20270101.md) and [all-size reduction](PAIRED-HIT-STRUCTURAL-REDUCTION-20270101.md). This uses the actual admitted paired-hit words and their signed multiplication law. It does not grant a new physical measurement, an issuer, or a probability prior.

![Forward and backward, three different contracts](forward-backward-rank.svg)

## Exact reduction

Let H(h,w) be the terminal sign of legal concatenation hw, zero if not legal. Take the finite bank of all live prefixes h and live suffixes w; every omitted row or column of the full infinite word table is zero. Let v=(c,e) denote labeled counts plus stationary issue status, and r(h) inversion parity of paid letters. Complementary exact terminal multiplicities and the E bit determine v from w. Hence rows from different profiles have disjoint column supports. The legal suffixes within v are identical: comparison, quota and cut guard depend on count, not signed order. The signed concatenation law factors the block:

    H(h,w) = (-1)^r(h) (-1)^r(w) (-1)^(Σ_{i>j} c_i(h)c_j(w)).

The cross term depends only on v since all suffix counts are complementary. Each nonempty block has rank one with entries ±1. Rank H = number of live profiles. This is exact for any finite fixed-terminal-quota language with a count-determined grammar and this sign cocycle, not arbitrary guarded languages.

For the fixture: 44 completed words, 231 prefixes, 231 suffixes, 85 distinct signed rows, 85 distinct signed columns, **60 nonzero blocks and rank 60**. In 25 profiles both signs occur; 35 have only one orientation. Unsigned rank is also 60. The block minor gives the lower bound for every real linear word-series realization of this terminal-sign function: if m-dimensional, H factors as a prefix matrix times a suffix matrix, so rank ≤ m. The explicit construction below attains 60. This standard Hankel rank principle is not presented as a new general theorem (Carlyle–Paz, 1971). The load-bearing result is the exact decomposition on the native Obelisk fixture.

Let e_v be a basis vector per live profile. M_j e_v = sign(j,v) e_{v+j} for admitted j, zero for inadmissible j. The sign is (-1)^(sum of counts of higher paid letters) with +1 for E. A fixed j is injective on the admitted profiles, so M_j is a signed partial permutation. Read the completed coordinate at the end. Its transpose reverses the supplied j on its image. A zero vector on denial is a convention of the series; a real denied transaction does not replace the state by zero.

There is no contradiction with the 85 distinct signed future rows, 231 exact history states or six retained bits over grade. They are different contracts. AACB and CBAA have identical v=(2,1,1,0,0), r=1, grade 163 and the same sole positive future EBDDC, yet the actual last actor is B versus A. No deterministic unlabelled inverse of that signed state can recover both. The 60 directions are not a physical Hilbert-space derivation, and no linear recombination operation is established.

## New: exact defect of forgetting the actual history

Use a formal real Euclidean space with an orthonormal basis |h> for the 231 actual prefixes, solely to quantify the linear forgetful map. This inner product is a mathematical choice, not derived from bare otherness or charge. Let n_v be the number of prefixes in v, m_v the number of complementary suffixes, and

    u_v = (1/sqrt(n_v)) Σ_{h in v} (-1)^r(h) |h>,
    P = Σ_v |u_v><u_v|.

The Gram matrix H H^T has eigenvalue n_v m_v on each u_v and zero on its orthogonal complement. Thus the exact normalized signed pooling has rank 60 and nullity 171. Its loss on individual history h is

    ||(I-P)|h>||² = 1 - 1/n_v.

This is a projection loss, not entropy itself. Under a separately declared uniform distribution conditional on a profile, the history entropy is log₂ n_v; the terminal fibre contains 44 histories. Knowing final sign further splits that fibre 28/16.

Now let A_j be actual append on the history tree, A_j|h>=|hj> when admitted and 0 otherwise. The unnormalized map Q|h>=(-1)^r(h)e_v satisfies Q A_j=M_j Q. Its adjoint cannot identify actual past. With normalized pooling W|h>=(-1)^r(h)e_v/sqrt(n_v), W*W=P, we obtain instead

    W A_j W* e_v = sign(j,v) sqrt(n_v/n_t) e_t,
    t = v+j.

Reason: append maps the n_v signed source coordinates bijectively to the subset of the n_t target coordinates that end in j. The remaining target coordinates come from other last actors. This gives the exact compression defect
```
D_j = P A_j* A_j P - (P A_j P)* (P A_j P)
    = P A_j* (I-P) A_j P,
<u_v,D_j u_v> = 1 - n_v/n_t          (admitted edge)
                 0                    (denied edge).
```
It is diagonal in the u_v basis: the target profiles of different admitted sources for fixed j are disjoint. This is the historical Dec 21 F09 loss-factorization in the more general append/adjoint form; it does not assume A_j is a full involution. Purely signed forward equivalence is compatible with exact positive defect on reuse in a history-sensitive backward query. Zero defect occurs exactly if every target history came through that j. For each nonroot t, sum over incoming j of n_{pred(t,j)}/n_t = 1 by the partition by last actor. The conditional backward weight under equal counting is therefore n_{pred}/n_t. It is not a physical probability law or an unlabelled inverse.

Exact checks: 85 profile transitions (18 each A–D, 13 E); 37 have zero defect, 48 positive. Maximum defect is 10/11, at two edges: A from (0,2,2,2,1) to (1,2,2,2,1), and C from (2,2,0,2,1) to (2,2,1,2,1). Each admits 2 histories into a 22-history fibre. Thus one deterministic signed state can propagate the required terminal answer correctly while the corresponding normalized history record loses 10/11 of squared length under actual append. This is an exact bridge from forward/back reaction, minimal record and F09 to a genuine history query; it does not equate this finite defect with the Dec 21 continuous maximum-entropy locus.

## Replay and next step

[Executable replay](forward-backward-rank.cjs) independently enumerates the original Gram grammar; checks every signed entry and every admitted derivative and transition, both exact integer ranks, last-actor partition, edge ratios and the collision. [Output](forward-backward-rank-replay.json). Counts and matrices are exact; square roots enter only the analytic normalization formula. Ran the independent JS in V8 with strict assert equivalents; no new native or Lean run. Background research supplied the signed block-rank observation; the exact per-edge F09-like defect and weighted backward law are additional deductions here.

Use in existing Blueprint and hidden-return lanes to compare the native lawful forward operation, labeled algebraic reversal and unlabelled rollback. Historical [Dec 18 Formalization Frontier & Proof Roadmap](https://chatgpt.com/space/page_0c35191d09ec81919aeb3d0bf0ddd92a) separates complete positivity from physical port closure; that older distinction is consistent with this result but not proved by it. No change to the existing session instructions is required to investigate this native benchmark.
