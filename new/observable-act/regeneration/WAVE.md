# 02 · A local condition for inevitable return on an unbounded tape

## 1. What is forced

Consider sites 0,1,2,… on a ray, a single phase bit at each site, optional data and a fixed set G of sites i≥2 with an additional comparison to i−2. The following result is for **every order of effective local acts**. Infinite sequences consisting of idles are excluded from that quantifier.

**Return theorem.** Every infinite legal sequence updates every fixed site infinitely often iff G is infinite. G can have density zero. Any finite legal prefix admits another act. There is an exact attained bound on how much work can intervene before a specified return. With every possible link installed, the (k+1)st change of site 0 occurs by act **k(k+1)+1**, with equality possible. There is no fairness assumption and no hand-chosen order of visits.

[Original comparisons and local permits](data/Permit.obl) · [Two-site collision and Core repair](data/inward.core.json) · [Exact finite graph search](wave.py) · [Lean bound](Wave.lean)

### Hardware rule and proof coordinates

Start with hᵢ=i. Each actual act at i increases hᵢ by two. These integers are **proof coordinates**, inaccessible online. The live phase is floor(hᵢ/2) modulo two. The only required fixed geometric labels are even versus odd site, adjacency, optional inward links and a root endpoint.

* An even site requires all immediate neighbors to have its phase. An odd site requires all to have the opposite phase.
* If i is in G it also requires the phase two inward to differ from its own.
* An enabled site flips its phase while writing its next data bit. Other sites are untouched.

Heights of neighbors differ by exactly one initially. Under this invariant the first test says i is a strict local minimum. At a minimum, h at i−2 is either the same as hᵢ or two greater. The second test requires the latter. Raising the minimum by two preserves the edge invariant. There is no inspection of elapsed time, wave number or total work.

### Exact price of withholding a root update

Let uᵢ=(hᵢ−i)/2 be the number of updates to i. Then uᵢ₊₁≤uᵢ≤uᵢ₊₁+1. For gated i, uᵢ>0 implies uᵢ≤uᵢ₋₂−1, by looking at the last permitted rise at i. Define

    b₀=b₁=0
    bᵢ=max(bᵢ₋₁, bᵢ₋₂ + [i in G]).
    cᵢ(k)=max(0,k−bᵢ).

The number bᵢ is the maximum number of edge-disjoint two-edge intervals ending at installed gates up to i. Exclude the last interval or take it and skip the competing one. Induction gives **uᵢ≤cᵢ(k)** whenever u₀≤k. The c vector itself satisfies both sets of inequalities, since b increases by zero or one. [Wave.ceiling, feasible and dense](Wave.lean) check these claims for arbitrary link sets. The dynamical attainability argument follows.

Set Hᵢ=i+2cᵢ. If any vertex lies strictly below its cap, an allowed increase below the cap exists. To see it, follow a lower neighbor while possible. That neighbor also lies below its cap by the unit edge gradient of H. If a minimum is blocked at a gate, its two-inward site has equal current height. The cap there is at least the current site's cap, since that site still has a positive allowed update count and bᵢ≥bᵢ₋₂+1. Move there. Each move decreases the pair (height,index) in lexicographic order, terminating at an enabled site below cap. The increment fits because gaps are even.

Consequently the exact maximum length of any prefix with at most k root updates is

    W(k)=Σᵢ max(0,k−bᵢ).

When finite, it is achieved by repeatedly choosing such an increment. This also proves ordinary extendibility by taking k one above the current count. If W(k) is infinite, the same procedure yields an infinite sequence with bounded root count. Infinitely many gates give unbounded b (greedily keep nonoverlapping intervals). Finitely many gates give bounded b. This proves both directions. Once the root progresses without bound, the edge inequalities force the same at every fixed site. For G all sites from 2 onward, bᵢ=floor(i/2), giving W(k)=k(k+1). For G empty, firing 0,1,2,… once each is already an escaping sequence.

**What has been eliminated.** The condition that an arbitrarily chosen recipient is served infinitely often no longer has to be assumed separately from unbounded productive activity. The system can make only a finite, explicitly bounded number of other moves while that recipient stays behind.

## 2. What is supplied

The ray, initial periodic phase pattern, constraints on allowed local writes and one coherent local sample per act are supplied. The argument applies to serial actions or linearizable concurrent histories. An infinite trace of productive acts might occupy finite or infinite physical time. A finite stopped trace remains possible under the unconstrained primitive register. Maximality with respect to appending an enabled productive operation would exclude it by definition. It is not derived here.

## 3. Minimum repair

For this phase representation, radius one cannot enforce the extra decision. There are two possible local minima with identical phase readings and different inward tests. [Permit.obl](data/Permit.obl) and [Core](data/inward.core.json) exhibit the collision and the one-comparison repair. More strongly, consider rules that only veto some current minima using the three phases, the fixed local labels and a constant blank payload. If every site is to fire unboundedly, every site must admit both alternating minimum patterns. Those are the only patterns present at a minimum. The escaping wave then survives. Thus a longer reach is necessary in this class. Extra mutable memory or a different geometry changes the question.

**The phase buys a cheaper fault repair.** Only opposite-phase targets are ever requested. The [search](phase.py) found the following pairs inside the eight original coordinates.

| Phase | Payload | Clean representatives |
|---|---|---|
| 0 | 0 | 9, 41 |
| 0 | 1 | 6, 22 |
| 1 | 0 | 195, 207 |
| 1 | 1 | 51, 63 |

Each cross-phase pair of clean grades compares positively. The two comparison rows of either target symbol have disjoint supports. One error can extinguish at most one option. Four disjoint noisy sets occupy 64 total grades. One representative cannot work by the [rank lower bound](CELL.md). This attains two per symbol in the actual form. [Native decoder](data/Phase.obl) · [Two write panels](data/Write0.obl) and [second half](data/Write1.obl) · [128 requests and all hot choices](data/phase.json). The decoder uses all eight installed probes in this design. The [local logic fixture](data/Local.obl) additionally checks all 256 four-symbol neighborhoods for the three-input gate used in the tape experiment. The fixtures test composable interfaces separately, without introducing a new native scheduling word.

## 4. Next irreducible reduction

The exact budget grows with gate spacing even when every site must return. How much of an unbounded computation can that returned signal expose, and can a limit be acquired at any finite cut? The geometry and the acquisition contract matter independently.
