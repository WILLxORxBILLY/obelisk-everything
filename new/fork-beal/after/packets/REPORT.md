# Report 14 · Which prefixes can we discard?

[Interactive atlas](atlas.html) · [Ten static plates](README.md#ten-views) · [Reproduction index](README.md) · [Report 13](../issue/REPORT.md) · [Exact starting commit](https://github.com/WILLxORxBILLY/obelisk-everything/commit/c5900c29e52a78b36d80fa18fdc62e277834609b)

We assume a fixed polynomial-clocked $D_m$ when invoking exclusion. On a disclosed circuit enabled on at least half its tapes, with exactly one nonblank colour among $m+1$, it returns any different colour. On every failed promise its normalized answer is arbitrary. $m\ge1$ is fixed. The results below leave the universal implication to deterministic dense witness search open.

## 0. A smaller target for general syntax

[Weak-to-strong theorem and exact converse](BOOST.md) · [Six executed cuts](boost.json)

A uniform compiler can free a fixed fraction of each new problem and still reach the full C2 budget. First complete each upper tree into an exactly countable superset. Retain the first power-of-two block of survivors for inspection and carry the uninspected tail forward. Use survivor ranks to form the next disclosed circuit. This works if the weak guarantee holds on those restricted maps at the **same absolute rarity cutoff**. The arity changes by at most $b$ bits. For fixed fractional gain and fixed $q$ the number of circuit recompilations is constant. For a general inverse-polynomial gain the clock bound breaks. A separate compiler for intervals keeps the total cost polynomial even then.

This reduces how much a successful single step must certify. Supplying that step uniformly remains equivalent to general dense search under $D_m$. The examples below show how to do it on explicit classes and why relying exclusively on small local readings fails.

## 1. Two positions do not remove the product cost

[Proof, converse and cost](MATCHING.md) · [Actual circuits](matching.py)

Two samples needed zero matching products on Report 13's adversary. Two independent dot products and two tags change the price to exactly $r-2$ products at width two, even with arbitrary extra tape, correlation, validity flags and syntax-aware matching. Cycling the tags at width four costs zero. This is the matching price alone. The printed two-point exclusion circuit for $r=6$ takes 174,038 bits.

Without a product budget, requiring two distinct positions whenever possible, one flagged item per ordered pair, has the same universal strength as the entire menu of Report 13. Sorting balanced packets and choosing neighbouring ranks proves the constructive direction conditional on promise zero-error simulation. No such simulation follows here from exclusion alone.

## 2. A uniform compiler that goes beyond peak two

[Proof and clock](QUADRATIC.md) · [Literal decoder](quadratic.py)

Work on the actual issued answer circuit, including all illegal branches. Pull necessary quadratic equations through disclosed triangular changes of variables. Pack the equations as coefficients of a polynomial over a small binary field. Weight each tape by its fraction of roots. A simultaneous zero gets one, every other tape at most the degree divided by field size. Sum exactly on a prefix by quadratic character elimination, then floor. The same weight applies at every depth. There is no accumulation of estimation errors and no supplied solution cover.

This handles polynomial unions of complete recognized terms and provides a checked budget test even with opaque gates. It admits arbitrary rank and arbitrary masks of earlier bits. A single system fails on a rare Hamming ball, even after an arbitrary triangular change and polynomial exceptions. A polynomial union can evade that obstruction. The difference matters for the full-cube program.

## 3. An optimal budget test using the observations we can afford

[Theorem and adversary](DUAL.md) · [Exact prices](dual.json) · [Composition and clock](FOREST.md) · [Native-input circuit and CNF](forest.json)

The compiler can combine information beyond a single system of equations. Give each local gate a table of possible outcomes and enforce consistency on shared variables. Compute a polynomial list of expectations directly from the gates. Maximize the weight of the remaining candidate labels subject to those observations. The dual prices are a pointwise upper charge. Their prefix sums give conservative capacities. A feasible primal table above budget proves **no such choice of prices** works with those observations. This is an exact characterization within the chosen linear proof system. A second construction merges identical residual programs, paying for overflow in full and stopping early where simpler proofs apply.

The first construction pays $15/64$ instead of $10/32$ for a three-test control. The second handles a uniform family containing a large Hamming ball and a high-rank inner-product graph on different branches. The 190-bit instance needs 1,271 state visits. The 52-bit case includes the full printed source and a checked 88,838-bit tagged CNF. The class can be recognized by running a bounded compiler and checking its root. No recognition of the true prevailing colour or proof of exact density is required.

The strongest negative result concerns information available to the price calculation. A rare linear image on $h$ bits can agree with the uniform cube on **all** groups of $\Theta(k/\log h)$ raw bits. Even an informed choice of real coefficients on those observations must charge the whole cube. Read two independent long parity checks from those same gates and a quarter suffices. This is a positive example of how disclosure changes the answer. It also limits any conclusion from the obstruction.

## 4. What the actual record can authenticate

[Proof, sparse decoder and costs](SITE.md) · [Fixed native program](native/Lane.obl) · [Native Force controls](native/Receipt.obl) · [Peer replays](native/peer.log)

A deterministic search can propose a different successful word. A verified model proves feasibility. Attributing selection to a particular invocation requires a record separating the relevant histories. In the positive-turn fixture two requests can return identical echoes and restored profiles with neither, one or both actual contacts. An authentic intermediate tap distinguishes each contact. XOR of both taps again loses double contact. Among all 32 names in the [word audit](../issue/OBSERVER.md#o5-the-32-words-force-and-actual-service), naming an operation grants no access to an erased intermediate value. The same [Force convention](../../PROVENANCE.md) distinguishes an empty fibre from a free bit on a nonempty fibre.

On a full $d$-bit address cube, for at most $t$ distinct labels of odd multiplicity, the minimum address degree for additive moment recovery is exactly $\min(d,\lceil\log_2(t+1)\rceil)$. There is a uniform polynomial acquisition and decoding algorithm attaining it. It assumes protected contact taps and charges even silent opportunities. Repeated identical untagged events cancel at every degree. Fresh identities or a different retention operation change the observation.

## 5. Back to the December 21 fork

[Historical evidence and exact boundaries](../../PROVENANCE.md) · [Word cube](../../Cube.lean) · [Shared bank](../../Algorithm.lean) · [Cap](../CAP.md) · [Exclusion](../exclusion/PROMISES.md) · [Uniform equivalence](../issue/WINDOWS.md#w4-conservative-capacities)

In the original CNF application exactly one distinguished prefix extends. There may be many completions. Each polynomial panel on a fixed list sees a partition into attained records. Full support asks for every answer word on one record. A minimal odd product forces odd population in **each** projected word cell. Applying this to the difference of two histories gives the sparse lower bound in §4. Existence alone does not give odd population. Nor does the ability to form a product authorize an observation. The first two-sample theorem counts products for point formation with unrestricted sharing. The solver clock counts all the other operations too.

For the [finite cap and exclusion bridge](../README.md), the premise at level $m$ includes both $\mathrm{NP}=\mathrm{RP}$ and $D_m$. We use only the latter for the conditional capacity problem. A universal uniform capacity producer even on the **specified** G1 implementation would imply $S$ by walking to free space and using the almost-full reduction. Under $D_m$, $S$ conversely gives general capacities and is equivalent to promise bounded-error versus zero-error equality as detailed in W4. Thus the remaining question is whether exclusion alone pays for a universally adequate observation family, or some different sufficient construction. Neither specific LP failure, sparse decoder success nor an exponentially wide exact graph proves anything against all such algorithms. These are new deductions and finite executions. No recovered proof text or foundational rule was changed.
