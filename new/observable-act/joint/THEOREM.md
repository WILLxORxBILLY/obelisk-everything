# Joint parity acquisition, successful trials and exact history

[Derivation, original sources and scope](DISCOVERY.md) · [Algorithm and adversaries](laws.py) · [Original study](../Atlas/README.md)

## 1. What is forced

All costs below are worst-case, deterministic and zero-error. A symbol alphabet of size K costs ⌈log₂ K⌉ fixed bits. Prices at different interfaces need separate units. Throughout, **one common case** means the same occurrence, or an explicitly licensed stable replay of it.

### A. The operational quotient

Fix finite admitted pairs (x,y) in D. The sender sees x, the receiver sees y, and the required value is T(x,y). Join two sender cases when some common permitted y gives different answers. The least sender alphabet is the chromatic number of this graph. A conflict forbids sharing. Conversely a color and y have at most one required answer. When all y are simultaneously defined the colors are just distinct rows. For visible refusal, totalize each missing entry with a distinguished symbol before forming rows. If a premise makes a pair impossible without visible refusal, do **not** totalize. For example the five edges of a pentagon as suffixes, defined only on their two endpoints and giving opposing answers there, require three colors. Treating missing pairs as observed refusals gives five different rows. See [checked witness](data/products.json).

This is Obelisk's equal-record test with a declared domain. For a currently public r, shared by both ends, reuse the colors separately for each r and take the maximum. For a public record that must itself survive further steps, first close under all admitted futures, including both contexts for substitution. A one-time color need not survive that closure.

### B. Tensor law and a sharp exponential criterion

Take k copies of the derived four-by-four bit table, with early letters x = ab and late y = cd. Require Hq over the binary field for a specified binary matrix H, where q lists the k signs as bits. Remove unused columns, leaving m. The individual comparator retains the m active answers separately. Each active x has a normalized response shape obtained by subtracting its first entry. Shapes are {00,10}, {01}, {11}, and only the first admits a phase choice. The literal early labels here are bit pairs. The derivation in [joint1](data/joint1.core.json) recovers these distinctions by future substitution.

Assume full Cartesian incidence of early and late vectors. Baseline and independent single-coordinate variations already suffice. The exact joint and individual alphabets are

    N(H) = Σ_{S⊆[m]} 2^(m−|S|) 2^rank(H_S)      I = 4^m.

Varying one late coordinate subtracts out the other coordinates and exposes its shape because the active column is nonzero. For a fixed tuple of shapes, let S index its flexible sites. The baseline contribution of the other sites is known. The remaining baseline ranges over the image of H_S. Equal images give identical answers for every late word. Choosing which of the two rigid shapes occurs off S proves the formula and constructs a code. A full answer vector distinguishes every early row. If all columns vanish N=I=1 on the active domain.

**When is the saving exponential?** Put ν(S)=|S|−rank(H_S) and choose S by independent fair inclusion. Then

    N/I = E 2^(−ν(S)),     L = log₂(I/N) ≤ μ = E ν(S).

Adding a column increases ν by zero or one. For μ>0 the bounded differences inequality gives

    N/I ≤ exp(−μ²/(2m)) + 2^(−μ/2).

Indeed the event ν≤μ/2 has at most the first probability. One proof reveals the m fair bits in turn. The conditional-expectation martingale increments are opposite numbers of magnitude at most 1/2. Their conditional exponential moments are at most exp(t²/8) by cosh(u)≤exp(u²/2). Multiply, apply Markov and optimize at t=2μ/m. The other event contributes at most the second term. Jensen gives the upper bound on L. Consequently **the alphabet ratio is 2^Ω(m) exactly when the mean nullity of a fair column restriction is Ω(m)** along a growing family. This saves linearly many fixed bits. The number of bits itself is not exponentially reduced.

Full column rank gives no saving. One global query gives 2·3^m−2^m messages. For adjacent products, m≥2, the sole nonzero kernel vector uses every column. Only S=[m] compresses, giving 4^m−2^(m−1). Repeated disjoint two-site product queries give 14^(m/2) at even m. Rank alone cannot predict savings. For example disjoint triples with identical columns within each triple have the same overall rank as many independent singletons plus one large repeated block of appropriate length, yet the restriction distributions differ.

**Restricted cases.** Suppose late variations still distinguish shapes. For each allowed shape tuple τ let Aτ be its attained phase vectors and Hτ the restriction to its flexible sites. Then

    I = Στ |Aτ|,      N = Στ |Hτ Aτ|.

Indeed both codes first determine τ. Arbitrarily correlated Aτ are permitted. There is no saving iff Hτ is injective on every Aτ, equivalently each difference set avoids every nonzero kernel element. For a uniformly chosen *admitted individual early row*, let W be the size of its attained joint fibre. Then N/I=E(1/W). Thus exponential saving holds iff there are constants a,b>0 with Pr(W<2^(am))≤2^(−bm) eventually. Sufficiency follows by splitting the expectation. Necessity follows from Markov applied to 1/W, choosing a smaller exponent than the saving. This criterion handles skewed admissibility. For affine Aτ use the dimension of its direction space intersected with the kernel. A transversal can erase all savings even at global parity. Restricting to the fully flexible tuple with every orientation allowed gives a ratio 2^(m−rank H). If late incidence itself fails, use A's conflict graph for **both** tasks. For arbitrary such sequences the exact log saving is the difference of their log chromatic numbers, with no product assumption.

### C. Paid context replay, with an all-size multi-answer packing law

The tensor above has dense suffixes. Integration 25 instead has disjoint successful context supports. Here is the interface unifying them **when a support test is actually available**. A stable hidden case has a support i and a categorical reply z there. A paid trial for i yields z on that support and a common denial otherwise. Other attempts do not change the source. The encoder knows the true case. At most B attempts may be chosen based on the transmitted label and all previous answers. We require output identities refining (i,z). There are cᵢz distinct required identities per cell. Optionally d more identities always deny. Specify whether a live output may be inferred or must show an actual successful test. Never require a hit on a dead case.

For candidate alphabet K put fᵢ(t)=Σ_z (cᵢz−t)₊. The following integer feasibility test is exact:

    K ≥ d;    0 ≤ tᵢ ≤ max_z cᵢz;    tᵢ + fᵢ(tᵢ) ≤ K
    Σ tᵢ ≤ BK;   Σ fᵢ(tᵢ) ≤ K−d   (inference)
                       or = 0       (successful live trial required).

**Necessity.** Follow each label's denial path. Remove repeated and irrelevant tests. After one hit, further queries cannot separate identities in the same (i,z). Hence each of tᵢ labels testing i serves at most one identity per z. Untested identities need distinct fallback labels whose denial path omits i. All fallbacks, including the d dead identities, compete for one place per label. If a hit must occur, no live fallback is permitted. Excess tests above max c can simply be capped in these inequalities. The argument includes adaptive policies.

**Construction.** Place up to one identity from each reply on each of the tᵢ test tasks for i. Assign the fᵢ leftovers individual fallback tasks. Use a bipartite multigraph with supports on one side and B test positions and one fallback position on the other. Fill test positions with ≤K tasks apiece, using parallel edges if needed. Attach the fallbacks to their common position and the dead identities there via separate dummy supports. Every degree is at most K. Pad to a balanced K-regular bipartite graph. For any left subset its K edges per vertex force at least as many neighbors, so a perfect matching exists. Removing successive perfect matchings gives K colors. Color is the label. Each color tests each support at most once, never tests its own fallback, and has at most one fallback. The response decodes the identity. This proves sufficiency with label-dependent nonadaptive panels.

**Exact algorithm.** Reject if some max c>K. Start each t at its least locally feasible value. Up to max c the function t+f(t) is nonincreasing. Each additional slot saves the number of widths exceeding the current t, a nonincreasing sequence. Take the largest remaining marginal first, breaking ties in prefix order. Exchange of a smaller selected marginal for a larger available one proves optimality. Binary search K. The [implementation](laws.py) uses expanded marginals for clarity.

For binary widths cᵢ≥dᵢ and no dead identities, put C=max cᵢ, M=Σ cᵢ, H₀=Σ(cᵢ+dᵢ). The test reduces to Integration 25's

    K(B) = max(C, ⌈M/(B+1)⌉, ⌈H₀/(2B+1)⌉).

The bounds count same-cell twins, one orientation per support, then both. For sufficiency the local floor is (cᵢ+dᵢ−K)₊. If at most B terms are positive their sum is ≤BK. Otherwise it is ≤H₀−(B+1)K≤BK. Starting at all cᵢ, remove R=(M−BK)₊ slots. All cᵢ−dᵢ cheap removals are locally available since K≥cᵢ. Their total is 2M−H₀. Fallback count R+(R−(2M−H₀))₊ is ≤K by the global bounds. [All 328 budgets](data/packing.json) give K(0)=820, K(1)=292, K(20)=28.

If a **successful trial** is mandatory and B≥1 the answer instead is max(d,C,⌈M/B⌉) with C,M formed using maximum widths even for many replies. With no live trial budget a live hit cannot be certified. With no sender information and U possible supports plus a dead case, even the yes/no question “is any context successful?” takes U attempts in the worst case. Otherwise an untested support mimics death. A promise of liveness makes that yes/no question free, while demonstrating a hit still costs U. For overlapping supports the corresponding all-denial lower bound is exactly the minimum hitting set for binary liveness against death. Testing that set attains it.

### D. Explicit tensor-to-packing substitution

If a paid test recognizes **one shape tuple** and returns the joint baseline syndrome, use one support per τ, one reply per attained syndrome. This is an extra test menu. For future answers take one identity per reply. For individual early rows take cᵢz equal to the attained phase-fibre size. For actual spellings sum their multiplicities there. Under full incidence the first two widths are 1 and 2^ν(S). Inactive coordinates add a factor four per omitted early pair when they too must be recovered. If the test returns only a parity at a single arbitrary suffix, its ability to perform this support test must be established separately.

This gives a sharp change of scale. For the full active bank, U=3^m shapes. With no late test the two semantic prices are N(H) and 4^m. With any integer B≥1 their common lower bound is U/(B+1) on one representative per shape and their common upper bound is ⌈U/B⌉ by demanding hits, **if each task receives its own full requested reply on a hit**. Hence exponential separation vanishes in that improved menu. If both tasks receive only the joint syndrome, then actual individual recovery with compulsory hits costs exactly

    max(2^(m−rank H), ⌈(Στ 2^ν(Sτ))/B⌉),

versus ⌈3^m/B⌉ for the joint answer. Inference can only improve either price by a factor at most two for B≥1, since M≤(B+1)K and K≥C. Therefore in this same-syndrome menu exponential saving holds exactly when the maximum displayed above divided by ⌈3^m/B⌉ is exponential. Equivalently either the width term or the average-width term after division by budget dominates at an exponential scale, allowing alternating subsequences. The kernel peak and the number of testable shapes have different effects.

### E. How much more buys the real history?

Suppose the minimal dense joint row and actual late vector are public. With an encoder that sees the full successful spelling vector the least extra alphabet is the maximum multiplicity over those joint cells. On the actual 44-word bank the [derived multiplicities](data/derived.json), rows ab and columns cd, are

    4 4 2 2
    2 2 2 2
    4 4 2 2
    2 2 2 6

For m active independent cases it follows that

    C_history = max_S 6^(m−|S|) 4^|S| 2^ν(S).

Each flexible pair has equal weights over any fixed late reading and both attain four together. Each rigid site has at most six and the last type attains six at suffix 11. Choose the maximizing tuple and suffix independently. Every compatible orientation contributes the product of local weights. Within-cell numbering attains the maximum, while two distinct spellings sharing both records cannot be decoded. For omitted inactive copies whose late pair remains public multiply by 12 per copy, the largest column sum. For one global query the active formula simplifies to max(6^m,8^m/2) for m≥1. For individual signs it is 6^m. This result charges a supplement made **after** observing the spelling. An early sender seeing only ab cannot provide it.

## 2. What is supplied

The dense model separates hypothetical response functions. The context model supplies disjoint support probes on a stable case. The clockless model below supplies only an ordered change stream. No theorem converts one device into another. Label-dependent trials require a persistent case, an identifiable reply and a charged denial. A signed response includes the observed orientation. If incidence or phase response is missing, recompute the quotient and the widths. A blank or a silent update cannot be counted as a hit without an independent success indication. Neither a probability law nor a uniform prior is needed. The random subset in B is a counting identity.

## 3. Minimum repair on the clockless path

Use n≥2 paid actors, quota two, all distinct pairings 1 and self pairings 0, nonempty initially positive set P. Pay j only when

    [j∈P] ⊕ (paid depth mod 2) ⊕ (previous j count mod 2) = 1.

A stationary E must be issued at a known even paid cut from 0 to 2n−2. The observer gets exactly the ordered paid labels except for one initially negative actor D, with silence erased. This assumes the available comparisons can realize distinct nonzero simultaneous codes on visible actors and zero on D. In the original contract the two masks 68 and 103 do so. A freely assignable binary code needs and suffices with ⌈log₂ n⌉ channels for this **letter-by-letter** decoding task. Restricted linear sensors must realize that code. This is not a general lower bound for a final sign alone.

### The erased-pair theorem

A successful word has the same inversion parity as its visible subsequence. Move D to the last place of the actor order, which changes parity by zero since quotas are two. The two D firings both have an odd number of prior visible hits because only visible paid acts toggle D. Each therefore contributes an odd number of inversions. The sign can be predicted after 2n−3 visible hits, conditional on completion, since quota gives the last visible actor. A universal earlier lower bound is not asserted.

Write y for a visible word of length 2n−2. Each visible letter occurs twice. In a successful lift fix the parity of the number of hidden hits before each visible hit by solving its guard equation. Extend these parities with zero before the run and after it. Differences at consecutive boundaries give the parity required in each gap of y. Since two D hits are available, either:

* Two gaps are odd. Each must take exactly one D. Check the D guards. A viable stream of this type has a unique lift.
* All gaps are even. The visible word is legal without D. Insert DD in any one gap with odd visible depth. Both D guards hold and all later visible comparisons are unchanged. Exactly n−1 successful spellings result.

In either case reinsert E at its paid cut, even if it separates the two hidden issuances. A prescribed E must actually be issued. Other parity patterns have no successful lift. Conversely every visible word legal without D has the second type. Such words exist because a positive actor can fire twice to start, and remaining negative actors can be placed as adjacent pairs after the first positive hit, with further positive pairs after the pending positive finishes. When no negative remains among visible actors, use adjacent positive pairs. Thus the worst successful history width is **n−1**, including n=2.

A local prefix with full visible quota cannot contain exactly one D. Every completed visible pair occupies one even and one odd zero-based paid position. One remaining paid position would be even, but the first D requires an odd position. With two Ds the word is complete because the E cut is strictly before the end. With zero Ds an all-even stream can terminate in failure, since D is then disabled. At the last possible E cut one may also be waiting for E. Hence exactly one extra binary distinction is necessary and sufficient for universal finality with a full stream. Pick any visible actor A and count its comparison changes. It changes once per other paid hit. On a full stream this count is 2(n−2) or 2(n−1). One additional continuous counter channel suffices. A single terminal comparison snapshot cannot detect that difference. The counter's comparison tap, event storage and exported decision bit are different costs.

Given success, the extra historical ordinal records the odd gap among n−1 choices in the ambiguous case. To distinguish successful spellings **or** one pooled failure outcome after full visible quota needs n symbols there. If the actual failed prefix is also requested, use separate labels for E pending and E issued when the cut is 2n−2. Restricted admissibility replaces n−1 by the maximum number of surviving gaps per stream. With no live/dead twin left the detection supplement vanishes. A receipt for E can still be necessary **earlier** in the run. Disclosing the stream does not imply access to any of these supplements.

For k independent streams with ambiguous successful lifts the corresponding complete-history alphabet is (n−1)^k. If the only available paid question is a per-copy completion flag, all k answers are needed on the all-success input even for the single predicate “all finished”. An unqueried copy can be replaced by its dead twin. With restricted admissibility and an all-success case, take the minimum hitting set of the nonempty failure-coordinate sets. This proves the exact worst-case cost by following the all-success path, with a matching fixed panel. If success is impossible the predicate is constant.

**A genuine joint history interface.** For a fixed public stream vector let G be the admitted tuples of hidden lifts, possibly including failure. Let u(g) denote actual per-copy receipt bits (for example, completion or an odd-gap indicator). If a device actually returns H u(g), the exact answer alphabet is |H u(G)|. The least supplement for the full bit vector is the largest number of distinct u values in a syndrome cell. For history it is max_z |{g∈G : Hu(g)=z}|. On the unrestricted k-bit cube these become 2^rank H and 2^(k−rank H) for answers and bit repair. If there are h_j(b) lifts yielding bit b locally and the incidence is Cartesian, the largest history cell is

    max_z Σ_{u:Hu=z} ∏_j h_j(u_j).

For arbitrary incidence use the actual joint multiplicities. With success flags on the all-even streams and pooled failures h(1)=n−1, h(0)=1. To infer all-success from a *given* linear syndrome on a full cube requires trivial kernel. A single nonzero kernel element supplies a twin of the all-ones word. On restricted incidence the exact test is that no other attained bit vector has its syndrome. Joint parity of signs by itself is powerless to detect missing DD when failure and completion have identical visible inputs.

### Population and same-case incidence

Let F refine the public R and record all required future answers. The smallest supplementary alphabet for that semantic task is the largest number of F rows over one R value. Adding cellwise balance of specified signed charges is possible iff every F cell has zero sum for each charge. Necessity follows by summing over the finer final cells, sufficiency by local ordinal indexing of F. Actual history can destroy balance. For a singleton history with nonzero charge no exact history code can also balance that charge in every final cell. This compatibility test concerns the **final** record. Requiring balance after a partially informative label or transcript requires checking its actual cells too.

On an explicit bank of distinct binary future rows, write χ_S=∏(1−2a_i) for the sign of a same-case XOR. Over the rationals, expansion and a_i=(1−χ_i)/2 identify the degree-j product span and the parity span through arity j when all constituent subsets are allowed. A nonzero charge annihilating those products has at least 2^(j+1) support points. Split on a separating bit. Both restrictions annihilate products through j−1 by multiplying by that bit or its complement. Induct from the two points needed to cancel stock. On a cube the alternating charge attains equality. This proves the Entropy bound and the parity transfer used here.

For incomplete simultaneous access let W be the actual supplied rational totals including stock and Z the required ones. Exact uniform determination on unrestricted integer inventories is equivalent to Z⊆W (spans understood). Otherwise clear denominators in a rational separating null vector and split positive and negative parts. To recover *all* row totals from an available spanning menu requires row count minus dim W further independent totals. For a particular target subspace the rank increment is a lower bound, attained if arbitrary needed linear totals can be purchased. For restricted probes minimize the number whose span with W contains Z. If even the complete menu fails, unlimited repetition cannot help. These are population statements. Individual marginals do not license a same-occurrence XOR. On the four-cube the [control](data/Trade.obl) uses even and odd inventories of mass eight with equal proper marginals and opposite full parity counts. Given all j input bits, XOR takes zero paid Boolean ANDs and j−1 binary XORs on the full cube. The coincidence of arity and gate cost is not assumed.

## 4. Next irreducible reduction

The derivation ends at identifiable, priced access. To realize a paid support test from grade comparisons one must exhibit a reset or an invariant substitute on the particular hidden case, a success output distinguishable from silence, and a measured cost for accessing the syndrome. If two physical realizations have identical acquired transcripts and different issuance histories, no amount of further computation on that transcript repairs them. A progress law or trusted issued-act coupling remains an additional premise. These theorems neither choose an actor nor force an enabled event to occur.
