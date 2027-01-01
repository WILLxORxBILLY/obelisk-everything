# Critical binary exponential forces entropy under quantitative irreducibility
New exact composition of the original critical binary exponential/multiplicity theorem, binary count entropy, and F09/worst-pair distinction. This is a refinement of the prior source's multiplicity argument, not a new entropy axiom. Priority unverified.

Let U be a family of XOR-closed binary markings on demanded distinctions X. Fix a distribution μ on X, independent of the chosen report; or equivalently finite uniform counted sites. A minimum covering panel has width d≥1, so its report R has exactly K=2^d−1 nonzero possible words (assuming no zero and all demanded). Suppose every panel of d−1 admissible markings fails to cover μ-mass at least ε>0. Zero markings are allowed by XOR closure when the marking family nonempty. Then:
1. Every nonzero report word v has probability μ(R=v)≥ε.
2. Kε≤1, i.e. d≤log2(1+1/ε). Conversely, in any optimal report there exists a d−1 panel whose failure mass is at most 1/K.
3. In bits, the exact universal Shannon lower bound under this frequency-floor assumption is
```
H(R) ≥ h2((K−1)ε)+(K−1)ε log2(K−1),
```
with zero for K=1. Maximum is log2 K. Both bounds are attainable across instances when the probabilities are permissible; for a finite uniform count use integer floor t rather than arbitrary ε, giving the extreme histogram (N−(K−1)t,t,…,t).
4. More generally for every positive Rényi order the same heavy-one, all-others-at-the-floor distribution simultaneously minimizes H_α, since it majorizes every allowed distribution.

Proof. For each nonzero v choose an index j with v_j=1. Add that coordinate into precisely the other selected coordinates and delete j. The exact-loss theorem says the zero fibre of this shorter panel is exactly the previous v fibre. Hence its μ-mass is at least ε, and summing proves 2. For the entropy claim write each probability as ε plus a nonnegative remainder. The maximally unequal vector puts all excess on one coordinate. Its descending partial sums are maximal, giving majorization; Shannon and positive-order Rényi entropies are Schur-concave. The formula follows by grouping the small probabilities. Attainment: X=F2^d minus zero, U all linear markings, each minimum cover invertible. A d−1 panel has a nonzero kernel and therefore at least ε mass if all words get at least ε. Choose the desired extreme or uniform distribution.

**Important limit:** a bare critical exponent does not force a comparable Shannon entropy. In the same example take one point mass arbitrarily close to one, all other points positive but tiny. Width d and all K possible reports survive, while H(R) tends to zero. The positive lower bound is due to the quantitative irreducibility premise, not merely orthogonality. This makes a precise distinction among the critical binary exponential, actual occupancy measure, and the geometric entropy maximum.

In the full-domain transvection detector experiment with r-dimensional quotient, uniform independent pairs give every nonzero difference report the same conditional probability 1/(2^r−1), so the bound saturates at log2(2^r−1). In the matched quantum carrier theorem, adding one outside actor doubles classical coset count but can leave total carrier dimension unchanged. Thus robust proof of irreducibility, count, probabilities and physical realization can be composed without confusing four different prices.

Sources: [Saturation.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-drive-obelisk/obelisk-v6-wt/minimum-recovery/critical-cover/Saturation.lean), [original entropy counting](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-drive-obelisk/obelisk-v6-wt/minimum-recovery/entropy/Counting.md), [joint critical/classical/quantum law](CRITICAL-EXPONENTIAL-COMPOSITION-20270101.md).
