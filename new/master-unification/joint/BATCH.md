# A check on actual slots, with no independence of the errors

[Executable verifier](batch.py) · [Examples](logs/batch.log) · [The eight groups](AUDIT.md) · [Coherent limitation](activity/README.md)

## 1. A direct finite certificate

Consider a sealed batch of completed contacts. Slot identifiers and the order of production are hidden. Each slot has a private group w∈{0,…,g−1} from [the minimum partition](AUDIT.md#3-lower-bounds-and-rigidity), a binary occurrence truth q and a complete **classical** exposed transcript z, including any visible meter, timing class and correlated earlier return. The group label selects a disjoint output address block. Given a slot, the privately corrected address is uniform inside that block using independent fresh signs. A slot is sampled uniformly in private after the records are fixed. The selector receives z. The bank may have arbitrary drift, missed detections and correlations. In particular the addresses need not be empirically uniform. For the Bell test the live action on a slot must be the stated conjugation on the same input, independent of the exposed transcript conditional on the address and correction. Equivalently use a late routed common payload and authenticated program records. These are physical hypotheses.

Let n(z,w,q) count actual slots, c_w(z) their sums over q, n_z the total at z and n the grand total. Omit empty z.

* A question is exactly readable iff it is constant at every z. For q the best error is Σ_z min{n(z,0),n(z,1)}/n, here summing over w. The proof chooses the majority independently in each fibre. The same bank gives the least twins by scanning in slot order. Independent truth labels are necessary to **measure** decoder error. A meter cannot supply its own truth.
* The exact worst conditional trace distance after selection is max_z TV(c(z)/n_z, uniform on g). Conditioning on one z attains it on a Bell input. Every randomized filter gives a convex mixture. This part needs only the verified group and complete transcript. The minimum positive acceptance of that particular witness z is not fixed, since the selector can thin it.
* The greatest number of slots one can privately retain while attaining exact conditional protection under uniform service selection is g Σ_z min_w c_w(z). Each exposed fibre must retain equal counts of every group. Taking the minimum in each attains it. A zero yield means the policy must decline service. Padding, replacement and fresh extra averaging would be different resources.

These are exact empirical statements at the same frozen source. Releasing the selected slot ID, using a predictable assignment or omitting an accessible tag changes z. A device can append w secretly, leaving the whole recorded ledger invariant but permitting bias 1−1/g. For example the one-slot-per-group balanced bank and the same bank with a hidden group copy realize the sharp gap between zero and that upper limit. Consequently **no analysis of the recorded columns can certify that the observer has no other wire**.

## 2. Maximum private retention at a specified tolerance

Fix z. For an intended positive integer retained size h let k=⌊h/g⌋, l=h−gk, and u=h−Σ_i min(c_i,k). The least possible variation conditional on this z is exactly

    [g u − l min(u, #{i:c_i>k})] / (gh).

Indeed variation is one minus total overlap with the uniform law. An item in bin i gives full unit overlap until k, then l/g for the next item, then zero. Filling all available full units, as many partial ones as possible and then arbitrary remaining capacity maximizes overlap. The verifier checks all h since integer rounding can make feasibility nonmonotone. This is O(g n) after histogramming, using O(g times the number of exposed symbols) counters plus the actual routing inventory. Count arithmetic has O(log n) bits apart from the requested tolerance. Input includes a declared group count and a rational tolerance, for example

~~~sh
python3 -B batch.py examples.csv 8 0
python3 -B batch.py examples.csv 8 1/32
~~~

The CSV columns are z,w,q,count. Include every accessible distinction jointly in z. An aggregate table can price a policy but requires the physical index to route the kept slots. [Default controls](logs/batch.log) include all 625 four-group histograms of capacities at most four at six tolerances. In the 4,096-case constructed aligned return the worst error is 3/124 and 3,968 slots remain at zero tolerance. No device data were collected.

## 3. Sampling the same inventory

For a declared stratum z with N slots, sample n<N of them uniformly without replacement using a trusted private shuffle. The remaining N−n are the actual service pool. For any group subset J let H be the unknown number of positive slots in the original stratum and k their observed count. Compute the largest integer U with

    Σ_{i≤k} binom(U,i) binom(N−U,n−i) > α binom(N,n).

The summation runs over i≥0 and impossible coefficients vanish. For fixed H the true lower-tail probability at the observed k is ≤α with probability at most α, by discrete cumulative summation. The tail decreases as H increases by coupling one more marked slot. Therefore H≤U except on an event of probability at most α. No independence among slots is used.

Apply this to each nonempty proper J and stratum with α=δ/[number of strata · (2ᵍ−2)]. Except with probability δ, the maximum of

    (U−k)/(N−n) − |J|/g

over these tests, capped at 1−1/g, bounds the worst conditional reset bias on the remaining bank. The maximum is simultaneous, allowing later choice of selector. This is a frequentist guarantee over the sample, with no claim of a posterior confidence level after selectively publishing a successful audit. For a fixed occurrence decoder the same one-sided calculation applies to its independently checked errors. If the decoder is chosen on the test outcomes, protect the whole menu or use a second sample. A uniform sample in one 512-slot stratum with 32 observed in each of eight groups among 256 tests gives bound 5/32 at δ=1/20. [Verifier](batch.py) checks all 3,078 small hypergeometric populations through size 20. It uses O(2ᵍ n log N) binomial terms per stratum, with integers of up to order N bits. The exponent is in the group count. This is a sufficient confidence bound. No optimality is claimed for simultaneous coverage.

A fresh correlation established after the sample, an observable difference between service and audit, an unlogged replacement or a retained unmeasured quantum register invalidates the reduction to this fixed classical population. It also does not guarantee safe repeated sampling. Recheck after composition.

## 4. Reuse is a different question

For t≤n uniformly sampled **ordered distinct** slots write z⃗ for the exposed transcript tuple and n_{zw} and n_z for its multiplicities with and without the private word w⃗. For the fixed inventory c, the exact conditional probability of a given w⃗ is

    ∏_{z,w} (c_w(z))_{n_{zw}} / ∏_z (n_z^{bank})_{n_z},

where (x)_j=x(x−1)…(x−j+1). Count injective assignments of slots to the specified positions. The worst distance on t uses is the maximum over attainable z⃗ of variation from uniform on gᵗ words, via independent fresh within-block signs and a tensor of Bell inputs. With one z and a single slot per group, two calls have distance 1/g despite perfect single-shot certification. The absent diagonal supplies precisely that deficit. For a uniform balanced stratum of size n, the two-call value is (1−1/g)/(n−1), by comparing diagonal probabilities. With replacement and no additional output correlations, independent hidden choices restore the product law. Reuse requires an actual reset or a fresh physical instance, with erased or isolated history. The finite ledger does not supply either by permission.
