# CXXX — Original S1 channel-resolvability counterexample, exact finite error, and the physical nappe annulus

The pre-cutoff portfolio [S1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/programs/S1.md) was ranked second. The [archived long finding draft](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/sources/supplement/open-probs/equality-resolvability-rate-and-quantum-capacity/POST.md) already contains the partial-trace counterexample and asymptotic Wedderburn expectation formula (and records its proposed attribution). This note independently verifies the core counterexample against the original named conjecture, extends the sector calculation to exact worst-case finite trace error, and places it on the original generated Q8/nappe spin annulus. It does not adopt unrelated claims in the long finding draft or assert worldwide priority.

The actual primary source [Atif–Pradhan–Winter, arXiv:2306.12416v3 Definition 27 and Conjecture 33](https://arxiv.org/pdf/2306.12416v3#page=14) defines resolvability by the rank of a replacement input approximating a target channel output in half trace norm, and conjectures Q(N)≤R(N) (p.16). It does not require the input replacement to preserve a purifying reference. This distinction is exactly why the historical proof works.

## Exact finite-error sector theorem

Consider a declared conditional expectation onto the block algebra on ⊕_s (C^{d_s}⊗C^{m_s}):

    E(X)=⊕_s Tr_{m_s}(X_{ss})⊗I_{m_s}/m_s.

For every ε∈[0,1), the smallest rank bound r such that **every** E-output can be approximated in trace distance ≤ε by an E-output of input rank at most r is

    r_ε = max_s ceil((1−ε) d_s/m_s).

This is at least one. For n uses, r_ε(n)=ceil((1−ε)(max_s d_s/m_s)^n) with the same minimum one. Thus the old asymptotic formula follows with positive part of the logarithm.

Proof: write the target's reduced block spectra as λ_{s,i}≥0 in decreasing order, with total sum one across all blocks. Any rank-r input gives each reduced block rank at most r m_s: each pure-vector component can contribute at most m_s Schmidt directions. For any such simulated output, the sum of the target mass inside the retained block supports is at most S=∑_s∑_{i≤min(d_s,r m_s)} λ_{s,i}. Testing against the complementary projector gives trace distance ≥1−S.

Conversely truncate each block to its leading r m_s eigenvectors, and renormalize the entire retained spectrum by S (if S>0, as it must here). The resulting distance is precisely 1−S, since both are diagonal in the target block eigenbasis. For each block group the truncated eigenvectors into r packets of at most m_s. Purify each packet into a vector in C^{d_s}⊗C^{m_s}, with squared norm equal to its packet weight. Assemble the j-th packet vectors from all sectors as one direct-sum vector Ψ_j. The rank-at-most-r mixture ∑_j |Ψ_j><Ψ_j| has exactly the truncated target under E; cross-sector coherences are discarded by the channel. Hence the lower bound is attainable.

For any block mass p_s, its top min(d_s,r m_s) weights have sum at least p_s min(1,r m_s/d_s). Therefore all targets can be approximated iff min_s min(1,r m_s/d_s) ≥1−ε. Uniform spectrum wholly in the bottleneck sector gives necessity. Tensor products multiply d_s and m_s, so the worst ratio multiplies exactly. The argument also recovers the historical single-discarded-factor rank shift.

## Exact same-annulus application

CXXVII gives the original generated quaternionic pair on the complex two-sector annulus C²⊗C², with first factor the irreducible Q8 action (central −1 acts globally) and second factor the independent nappe ± sector. Consider two distinct *declared accessible algebras*, with their trace-preserving expectations:

1. Q8 observable algebra only: M₂⊗I₂. The nappe multiplicity is discarded and refreshed (E_hide=Tr_nappe⊗I₂/2). Its resolvability is zero; every output including the full maximally mixed I₄/4 has an exact **rank-one** preimage by purifying the first factor in the hidden second. For n uses the same result holds because d=m=2^n.
2. Q8 with the independent nappe projection accessible: M₂⊕M₂ on the two nappe sectors. Here d_s=2,m_s=1. Worst rank at error ε is ceil((1−ε)2^n), so asymptotic R=1.

Both quantum capacities are exactly one qubit/use. Achieve by encoding a qubit in the first factor with fixed nappe. Concordantly, for either n-use output all states are mixtures of states carried by the 2^n-dimensional main factor and a classical or independent nappe register. Their Schmidt number relative to an external reference is at most 2^n, unchanged upward by any local decoder; any maximally entangled target of dimension Θ has overlap ≤2^n/Θ by the rank bound on each pure component plus convexity. Thus no better asymptotic quantum rate is possible. Under the author's Definition 27, the first case gives R=0<Q=1, the historical S1 named-conjecture counterexample in the same Q8/nappe algebra. Neither the output rank nor its classical resolution rate certifies preservation of the reference or the independent nappe sign.

This is not a claim that the actual C76 apparatus currently implements either abstract conditional expectation. It gives an exact operational consequence if those declared observable algebras are the returned interfaces. The two algebras have identical action on the Q8 factor but different retained nappe information; this is why the previous independent geometric sector exchange and native Boolean nappe character cannot be treated as redundant.

Checks: four sector families, four error thresholds, including rank-one Bell purification of I₄/4, exact rational spectral inequalities. The all-size assertion has an analytic proof. The prior named conjecture was independently checked in the actual paper text; a targeted search did not locate a newer primary resolution, which does **not** establish priority. The historical archive itself marks this as prior work and has an attribution field; do not republish without reconciling authorship.

Sources: [S1 historical manuscript locator](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/programs/S1.md), [CXXVII generated quaternion annulus](https://github.com/WILLxORxBILLY/obelisk-everything/tree/a2dac00a8905040d1e8df6ec3ca465f7fb3c0ccc/new/joint-acquisition-frontier/core-concordance-v1/core-cxxvii-quaternion-port-loop-annulus), [CXXIX relative reset](https://github.com/WILLxORxBILLY/obelisk-everything/tree/af0c0ecf4789f266c401858b8ec87939b2f33cfa/new/joint-acquisition-frontier/core-concordance-v1/core-cxxix-relative-reset-certificate).
