# 02 · The missing bit, for every size

## 1. What is forced

Consider n distinct pairwise hot F18 actors in an alternating binary space. Reuse [the earlier star construction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9482c83c9a6ad3cfd634c27f2df10d38a773f95f/new/joint-acquisition-frontier/GUARDED-SUBSET-KERNEL-20270101.md) and **remove actor independence**. Allow all finite words. Keep only the start and authentic end grade. A hit is a change. No other operand moves.

Let P be the initially hot letters, p its size, N=n+1. Write M for the subset hit oddly. The displacement is the XOR of actors in M. If a nonempty subset sums to zero, pairing with each actor says every membership bit equals the parity of that subset's size. Thus the only possible dependency is the whole set, with n odd. In that case p is even. With no dependency M is linearly readable.

**Dependent theorem.** In the dependent case each reachable endpoint forces exactly one odd set except at 2p=N. At balance every endpoint has exactly two possibilities M and its complement. For any set J of actors the following are equivalent.

* Every history to that endpoint includes a productive act in J.
* J intersects every candidate odd set.

The minimum hit count is the least candidate size. Under ambiguity no single actor is necessary, yet a pair with one member in each nonempty candidate is necessary as a disjunction. If one candidate is empty, no act is necessary.

**Proof.** Encode an odd set by leaf bits P XOR M and one extra bit h=|M| mod 2. A comparison at i is leaf i XOR h. A hit interchanges that leaf with h. A miss changes neither. This preserves weight p and reaches every p-subset since those interchanges generate all permutations. Complementing M complements all N bits, hence is reachable exactly at balance. Moreover each candidate has a realization touching each of its members exactly once. The number of members from P exceeds that from outside P by h, by the weight equation. Alternate these two lists starting from P. At each step the selected unused letter compares positively. This proves the simultaneous avoidance and length assertions, including the empty case. [Native triangular collision](data/Fold.obl) uses A versus C then A XOR C on the actual eight-coordinate form.

**A stronger ordered consequence.** Every individual order within each list occurs on a shortest path. Longer histories need not contain a shortest word as a subsequence. For instance from the original 128, A E C B E D reaches 228. Deleting the two E hits leaves ACBD, which is not a positive path. Distinguish forced participation from an ordered causal explanation.

## 2. What is supplied

The proof uses no progress law. It quantifies over histories consistent with an observed endpoint. Removing complete mutual incidence invalidates the alternating construction. For example a cold B can require a hot A as an intermediary. Take actors A=36, B=96, F=6 at 128 with only A initially hot. Their comparison graph is the path B–A–F. ABFA is productive and reaches 230. Only B and F are odd. A cannot be avoided since B and F both initially fix 128. For the following result even complete incidence can be dropped.

**Arbitrary reversible turn bank.** Form the connected component of the start using only grade-changing edges. Pick a spanning tree and let t(x) be the vector of label parities along its root path. For every undirected edge x —i— y form t(x) XOR eᵢ XOR t(y). Let H be the binary span of these vectors. The exact parity fibre above any y is t(y)+H. Each residual is a closed walk using tree paths to/from the edge. Concatenating these walks realizes every element of H, then the tree path realizes the translate. Conversely telescoping along an arbitrary walk puts its parity in that translate. Thus ambiguity has constant size on the entire component. Exactly the linear questions annihilating H are recoverable. If history evidence were permitted, dim H extra bits would suffice and be necessary to reconstruct full parity given endpoint. For **occurrence**, deleting J and testing reachability is exact even when parity misses compulsory acts. Silent calls can be dropped for these two questions.

## 3. Minimum nonlinear degree of acquisition

Return to the dependent complete case. If p=0 the only history of changes is empty. If 2p=N there is no decoder. Otherwise set

    a = min(p,N−p) > 0, b = N−a, Δ = b−a
    d = min(largest power of two dividing Δ, smallest power of two strictly above a).

**The minimum Boolean polynomial degree of the odd-set decoder is exactly d.** The inputs are the n live actor comparisons. Allow arbitrary linear taps of the current grade instead and the answer stays the same. Each comparison is linear. Conversely, comparisons determine the displacement linearly in the dependent case since the comparison matrix has precisely the whole-set kernel. The start is known. This price measures degree, distinct from either number of changes or elapsed time.

**Reduction.** The n comparison bits r form exactly the two layers of weights p and N−p. When h=0 they are the leaves. When h=1 they complement the leaves. We need only distinguish the layers, since Mᵢ=Pᵢ XOR rᵢ XOR h, and computing any single Mᵢ recovers h with those linear taps.

**Upper bound.** Over the binary field the elementary symmetric polynomial of power-of-two degree d reads the d bit of the weight. Indeed the coefficient of t^d in (1+t)^w follows by multiplying the factors 1+t^(2^j) for the set bits j of w. If d is the low bit of Δ, that bit differs on the two layers. Otherwise choose just a+d−1 coordinates. The small layer has weight at most a<d there. The large layer misses at most a−1 coordinates, giving weight between d and 2d−2. The same polynomial separates.

**Lower bound without assuming symmetric decoders.** Write c=min(a,d−1), m=Δ+d−1. Fix a−c coordinates to one, retain m free and fix the rest to zero. There is room since d≤a+c. The restricted layers have weights c and c+Δ. Both have odd cardinality. In fact m has its bottom log₂(d) bits all one, and the remaining set bits are those of Δ. Both weights are bit subsets of m. The same polynomial identity proves the oddness. For a squarefree monomial on t<d free coordinates, sum its values modulo two over each layer of weight w. The answer is binom(m−t,w−t), interpreted as zero when t>w. By counting a t-subset inside a w-subset and using oddness of binom(m,t) and binom(m,w), this equals binom(w,t) modulo two. Both weights have identical low bits, hence both answers coincide. By linearity no polynomial of degree below d separates two odd-sized layers. This proves sharpness.

Example: n=11,p=2 gives weights 2 and 10. Full symmetric bit testing suggests degree eight. Restriction to five coordinates drops it to four, and the cancellation above excludes every cubic. [Exact elimination](layers.py) checks all distinct nontrivial unbalanced layer pairs through n=15, plus 28 reachable dependent banks and all 127 nonempty subbanks of a seven-actor pool for the period theorem. [Results](data/layers.json)

## 4. Next irreducible reduction

With all original operands unchanged, a stationary E may still be inserted or erased. To retain its occurrence with one live grade, exact equality of the physical grade with the old logical target has to be relaxed, or an independent historical observation has to enter. The size of that relaxation is a separate F21–22 question.

**Correction to 6f6db70.** The example ABFBA with F=3 had an inactive fourth call. The replacement ABFA with F=6 is checked step by step in the replay. The period argument and degree certificates are unchanged.
