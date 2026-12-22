# Three changes recover a growing boundary

[Interactive experiment](Index.html) · [Finite .obl machine](Machine.obl) · [Proof kernel](Probe.lean) · [Literature and scope](Frontier.md) · [Verification](verify.log) · [Reproduce](run.sh)

**The selection question has two different answers.** All 64 sender-dependent allocation rules in this experiment keep one reciprocal crossing alive. Exactly 17 preserve every prepared distinction through the future permissions of a second crossing. Among those 17, one changes the fewest permission answers across the possible preparations in each full cycle of the sender pattern. It is **230**. The rule has a second property. Three changes in permission, with their interaction counts and without their orientations, determine the entire predictive state. There is an exact unbounded obstruction at two.

This is a result about the specified family. The actor, copying mechanism and cost criterion are explicit. No claim of universal selection, a new physical law or priority in the literature is required.

## 1 · The formulation at Γ

Read [F12](../../../ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md), [F16](../../../ArkenOS/qntm-oblsk/obelisk/spec/F16/text.md), [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md), [the 32 words](../gamma-growth-01a2913b/Words.md) and the [prior construction, §§3–5](../gamma-growth-01a2913b/Report.md). Γ₀ is the lateral interface below the apex with r = 1−h in [Primitives](../../obelisk-v7/core/Obelisk/Primitives.lean). Use the prior finite comparison realization, with the two setpoint conditions unchanged. No metric or common clock enters the step rule. Numeric position below counts completed interactions along a single ordered trace. Uncounted arrivals alone cannot implement this observer.

- **X** consists of preparations made by any finite string of allowed allocations 0,1,2,3 from the same [63-port seed](../gamma-growth-01a2913b/connected.json). Each expansion completes a restoring six-turn F19 cycle on C,D and the unique admissible F18 send to the designated receiver T. Three prescribed R occurrences are added and then three V occurrences. The digit c sends c copies to V0 and 3−c to V4. F8 fixes the reciprocal rows. Keeping copies as separate participants, committing the six writes and choosing the receiver are supplied A1 operations. Unrestricted other sends are outside this experiment.
- **S** is the permission for the A,B pair to keep crossing from either order, including refusals. In the stronger restriction, read only F7 disagreement of successive permissions. Exercising an admitted pair for six turns restores it.
- **T** is the whole permission future, initially allowing every common continuation of allocations. We ask if one fixed sender-dependent law preserves this equivalence relation after every preparation. Its digits are fixed once for all preparations. There is no choice of experiment at readout.
- **Operations and charges** distinguish F11 products, storage, interaction counts, graph writes and a new, explicit count of changed permission answers. The latter is a proposed selection criterion, separate from the language's product charge. A2 does not follow from F16.

Let t count completed expansions and b count V0 copies. Every integer 0 ≤ b ≤ 3t is attained by distributing b among t slots of size three. The sender guard depends on three differences x, initially (1,0,0). Sender i fires when xᵢ is positive and its predecessor is zero. It decreases xᵢ by one and increases xᵢ₊₁ by two. Starting with m in one slot, after d<m sends the cyclic values are m−d, 2d, 0. The next block has length 2m. Sender runs are consequently 0,1,2,0,… with lengths 1,2,4,8,… . This derivation uses the graph degrees, with no power of two in the execution rule.

The earlier proof extends to varying c. Both V types touch all R and neither touches T. They have equal degree. All sender and sensor increments are independent of the allocation. C,D keep their marker triple and sufficient outside degree. A,B have sector sizes 5+b,1,2. The V members see at least 9+3t outside contacts, enough for 6+b. The sole remaining non-marker test compares the outside degree 6+2t−x₀ of z to 6+b. Thus

    f(t) = 2t−x₀(t)               q(t,b) = [f(t) ≥ b]
    f(0) = −1                    Δf by actor = (3,2,0)
    (t,b) → (t+1,b+c)           Δ(f−b) = (3,2,0)ᵢ−c.

Consequently (t,b) is sufficient for every continuation by induction. Different orders with the same counts can be forgotten for this interface. Necessity follows below. This strengthens the fixed-c experiment by allowing arbitrary preparations. A run subject to a single law from birth visits just one b per t.

## 2 · A law determined by a stated preservation objective

A law is a triple of digits indexed by the enabled sender. Write its increments as (a,e,−d) = (3−c₀,2−c₁,−c₂). For every sufficiently late n, the number of reachable b at age n whose permission changes on one expansion is exactly the absolute increment. The two integer thresholds are f(n) and f(n)+increment. The crossed levels lie inside [0,3n] because n−1 ≤ f(n) ≤ 2n and increments have magnitude at most three, for n≥4. This counts one representative per preparation class, without a probability distribution. For consecutive runs of lengths s,2s,4s, where s=8ᵏ≥8, the count is exactly

    s V      where V = a + 2|e| + 4d.

Every complete law needs both signs. With one sign the permission steps are monotone. For example if increments are nonnegative, two already-granted b at the same age stay granted forever. If nonpositive take two refusals. Thus V≤3 forces d=0, e=−1, a=1. This is **230**. No cost below three can work. Rule 320 has zero disturbance, freezes every current answer and fails. If the requirement is only indefinite C,D reciprocity, all 64 survive. Completeness alone leaves 17. If both V templates must occur at every expansion, only digits 1,2 remain and **221** wins at V=5. That additional premise changes the result.

The local implementation of 230 needs no new Boolean product after the three guard bits. For one-hot senders g₀,g₁,g₂, the low allocation bit is g₁ and the high bit is other(g₀,g₁). The six writes still cost resources. This is the sense in which a present query participates in changing the future. Enactment of arbitrary generated queries remains open.

## 3 · Proof that 230 attains the minimum

Write C(n) for the number of V0 writes through n expansions of 230 from birth. At a preparation (t,b) set L=b−C(t). The future at delay h is [K(t+h)≥L], where K(n)=f(n)−C(n). Under the fixed rule L is invariant. K has increments +1, −1, 0. Put s=8ᵏ and r=(s−1)/7. A block starts after s−1=7r expansions. Earlier blocks lost exactly 1+8+⋯+8ᵏ⁻¹=r units. The four successive endpoint values are

| n | 7r | 14r+1 | 28r+3 | 56r+7 |
|---|---:|---:|---:|---:|
| K | −1−r | 6r | −8r−2 | −8r−2 |

A change is indexed by the **first observation with the new value**. The rise occurs at R=8r+1+L iff −1−r<L≤6r. The fall occurs at F=20r+2−L iff −8r−2<L≤6r. A rise implies this block's fall. A fall implies the next block's rise because r becomes 8r+1. Both occur in every sufficiently late block. The observation origin may be partway through any block.

Let j<u<w be the first three positive change positions relative to the observation origin, discarding the starting value and all orientations. There are exactly two cases.

| First event | w−j | j+u | Recover L |
|---|---:|---:|---|
| Rise | 8s | 4s−1−2t | j+t−8r−1 |
| Fall | 20s | 12s−1−2t | 20r+2−t−j |

Only the fall gap is divisible by five. Recover s, then t, then L, then b=L+C(t). C(t) uses the actor counts, or for weights v=1,2,4 the counts are v r + clamp(t+1−v s,0,v s) using the block containing t. No reference phase, reset, intervening choice, or initial polarity is required. The same argument works after discarding any known finite prefix. It also excludes eventual equality of different states' differential futures, because the update at matched delay is injective (subtract the uniquely known last allocation from the known predecessor age).

This proves the exact F22 quotient of all preparations for the full control menu, for the single closed rule, and for the differential trace of that rule. Equal counts suffice and unequal counts are separated. The projected states through age H number

    N(H) = (H+1)(3H+2)/2.

An exact fixed-length record takes ceil(log₂ N(H)) bits by collision counting, attained by numbering the triangle in order of t then b. Only H+1 of these are on the single autonomous trajectory from the untouched seed. Those H+1 are already pairwise necessary if the observer can start at any one of them.

## 4 · The sharp price of stopping at two changes

For every H≥0 the largest number of preparation classes with the same first two unoriented change positions is

    M(H) = 1 + #{ k≥1 : 2·8ᵏ−5 ≤ H }.

**Upper bound.** With j,u fixed put A=(j+u+1)/2. At a given scale the rise-first candidate has t=2s−A and the fall-first candidate t=6s−A. Each uniquely fixes L. The possible spacings u−j are 1 through 2s−1 for rise-first and 4s+1 through 8s−1 for fall-first (only the attainable parity is needed). Hence at most one fall-first scale S works. All rise-first scales accompanying it are at least 8S. With m≥2 rise-first candidates only, age spread is at least 2(8ᵐ⁻¹−1). With a fall and m−1 rises, the largest age is at least (2·8ᵐ⁻¹−6)S. For S≥8 this implies H≥2·8ᵐ⁻¹−5. For S=1 the fall-first preparation has t≥1 because (0,0) starts with a rise. Therefore A≤5 and the same bound holds.

**Attainment.** (1,2) gives (j,u,w)=(1,8,21). At every s=8ᵏ with k≥1 set t=14r−3 and b=28r−9. Here C(t)=22r−6 and L=6r−3, so the first three events are (1,8,8s+1). Each preparation is inside the rising run one step before its rise. This supplies one new case at each exact threshold. Even retaining the initial sign leaves arbitrarily many of the rise-first cases indistinguishable at two. The worst additional fixed-width tag after two positions is **ceil(log₂ M(H))** bits, attained by numbering within the observed fibre. This grows as log₂ log H up to additive constants. At three positions it is zero.

For H=128 the experiment has 24,897 classes, 24,569 distinct two-position records and maximum ambiguity three. The fixed-width prices are 15 bits from scratch, 2 more bits after the first two positions and 0 more after the third. The third position itself costs time and storage. It is not a free bit. The latest third event is at delay 11,777. A uniform prior on the preparations gives Shannon entropy log₂ N(H) for the three-event record and at most one bit for one instant. A deterministic preparation has no such random source.

**Latency.** Take the first s=8ᵏ≥21H+8. Then r>3H≥|L| and the block starts after H. Both changes occur, followed by the next rise by 16s. Conversely for a fixed t=H and common b-independent allocation schedule, each observed permission is a threshold in b. Every one of the 3H adjacent pairs must be cut. At least 3H raw observations, including the starting one, are required in the worst case. The access order is Θ(H) even though decoding three binary-encoded positions only needs O(log(H+2)) bits of arithmetic space. Event counts require a local counter. If even the positions are erased, every record is just a sequence of identical changes.

## 5 · Why the full 64-way classification is decidable here

For the law under test use C for its cumulative allocation and K=f−C as before. Put m=a+2e−4d. In each block the four endpoint values of K are exactly

    −1−m/7 + (s/7) yᵢ,     y = (m, m+7a, m+7a+14e, 8m).

The three segments are arithmetic progressions with steps a,e,−d. [Census](Census.json) lists these parameters and the counterexamples. [Audit](audit.py) evaluates the following finite proof, separately comparing it to the permission words for all 425 preparations through age 16 out to delay 8,192.

1. **31 bounded on one side.** If y is weakly one-signed, one side of K is bounded by −1−m/7 forever. The witnesses use ages 128 and 129 and extreme allocations b=0 or 3t. Their thresholds are on the same constant side of the bound. For the all-zero and all-three controls this also follows immediately from n−1≤f(n)≤2n.
2. **17 complete.** For each, an increasing or decreasing segment of unit step has endpoints of strictly opposite asymptotic sign. In sufficiently large common blocks every fixed threshold has a rise and a fall, both far from the block ends. There is exactly one of each because the slopes have the order nonnegative, arbitrary, nonpositive. Increasing the threshold weakly delays the rise and weakly advances the fall. It strictly moves the unit-step crossing. If two futures were equal with different origins, both absolute crossings would have to translate by the same amount. The two weak inequalities force zero translation. The strict one then forces equal thresholds. This argument uses the same block for both origins because their fixed age difference is eventually smaller than both distances to the block ends.
3. **16 skip levels.** Each of the remaining sign-changing cases misses some integer h forever after age 511. Compare (511,C(511)+h) to its neighbor with b larger by one. They differ exactly on visits to h. To certify absence, test h in −6,…,6. At s≥512, nonzero y endpoints are beyond this range, and any zero endpoint among these laws has m=−7 and value zero. On a nonconstant segment whose range spans h, membership is equality modulo the step magnitude with the starting endpoint. For step sizes 1,2,3 all residues are exhausted by s=8 and 64 as representatives for the congruence calculation only. Indeed s modulo 3 alternates, (s−1)/7 modulo 3 alternates, and for k≥1 their parities are respectively even and odd. No constant segment at height h is omitted in these witnesses. A direct enumeration of the segments and residue classes gives the listed missed levels, each with two reachable preparations. This is an infinite obstruction. The additional simulation through a billion delays uses run lengths.

The prices of all complete laws sorted by V are in [audit.log](audit.log). A one-sided bound or a skipped level can destroy recoverability even though the new contacts cost the same and the standing pair stays repeatable. The 230 optimality proof only needs both signs and its own decoder.

## 6 · Where the half comes from

Fix H and use a common window long enough to include the first three changes of every preparation. Include the initial permission. Let x be a binary word in that window. Its consecutive disagreements ∂x determine it up to complement ηx by successive XOR. The decoder proves that the set of realized words contains exactly one word per preparation and **at most one member of any complement pair**.

Now supply the real or complex Hilbert space with these **ambient binary words** as an orthonormal basis. P projects onto the span of the realized words. Q projects onto functions of ∂x in the counting inner product. Since the two words in each fibre carry equal weight, Q=(I+η)/2. Hence

    2PQP = P + PηP.
    PQP = P/2  iff  no realized word has a realized complement.

This is a support criterion, with no Ising assumption. On a single chosen word and its complement, P picks one coordinate and Q the equal combination. If both are represented then PηP has an off-diagonal entry. The preparations (1,2) and (11,19) have complementary words from delay 0 through 20. At length nine their encodings are 257 and 254 with the initial bit least significant. The half law fails in that short window. Unequal inner-product weights can also change the coefficient. If only realized words are included in the ambient space, the differential already separates them and its projection there is identity. These distinctions matter. This P is a record subspace, distinct from the [ordered contact projectors](../gamma-half-01a2913b/Report.md) unless a separate intertwiner is proved.

For the existing signed cycle construction, append the last-to-first difference (determined by the others). Put V[y,x]=2^(−n/2)(−1)^(y·∂x) on n-bit words. Orthogonality of binary characters gives V†V=I+η. Thus **V restricted to the realized subspace is an isometry exactly at the half criterion**. The [all-cycle result](../../obelisk-v7/core/ObeliskV6/Bridges/DefectShadowAll.lean) gives V²=(I+η)T for the corresponding shift. The first squared-entry table is uniform. The normalized coherent double has output supported equally on Tx and its complement. Its columns for distinct preparations have disjoint supports. A map acting on the uniform intermediate column cannot produce these different outputs, while monitoring and composing the uniform tables stays uniform. The second leg on the even image uses V/√2. This is a statement about a supplied signed linear realization. The scalar permission dynamics are deterministic.

More generally, if the only persistent memory is a d-dimensional quantum register and the **same** subsequent readout must recover each of N preparations, its decoded effects Eᵢ sum to identity. For density operators ρᵢ, success averaged uniformly is at most Σ tr(Eᵢ)/N=d/N since ρᵢ≤I. Whole-record error ε therefore requires d≥(1−ε)N. Exactness requires mutually orthogonal supports, attained by storing the preparation label. This lower bound concerns retained information at the observation cut. Additional fresh workspace or an unbounded clock is not part of a finite total-memory claim. Free external state, or an error criterion only on individual bits, changes the question.

## 7 · Verification and costs

[Machine.obl](Machine.obl) computes the receiver tests, sender, allocation and new counters from initial degrees for 36 preparations × 201 observations. Ten-bit registers suffice here. There are 20,904 named change nodes in this emitted circuit, with no optimality claim. [Differential.obl](Differential.obl) independently checks directly generated output columns. [Packet.obl](Packet.obl) tests coverage on all 1,617 preparations through age 32. [Laws.obl](Laws.obl) uses F16 on the externally certified classification and cost columns. The language does not allocate unboundedly many ports. [Graph replay](graph.py) performs that operation outside the interpreter. The cost and classification proofs are not hidden inside an assumed language primitive.

For every one of the 64 laws, after 64 expansions there are 447 ports, rank 50, 42,840 links, 42,562 new links, 4,800 T flips, and 1,024 C,D flips. Six new copies per expansion cost the same across controls. Optional A,B diagnostics restore the carrier and separately cost six turns and 4(8+b) flips per grant. Graph inspection, diagnostic work, degree updates, a six-bit lookup table if generic, event counters and retention are separate costs. Explicit adjacency uses quadratic space in total expansions. Compressed evolution uses finitely many counters of logarithmic width. A literal indexed graph simulation with quadratic inspection per expansion is polynomial in unary horizon. Counting along an emitted trace still takes linear access in the worst case. No claim about polynomial time in a binary horizon for emitting all steps follows.

[Core](Core.json) rechecks the four record prices at H=1,2,4,8,11 using within-fibre binary labels. [Fibre](Fibre.json) separately checks tag minima through 33 alternatives in the explicit worst family. Both use replayed expected hashes. The large all-preparation census is Python and independent JavaScript, with [per-horizon results](Price.json) and [test log](view.log). The JavaScript checks ran in a simulated DOM. No browser rendering test was performed.

[Lean](Probe.lean) verifies the least-cost arithmetic, rise and fall endpoints, chaining, scale separation, uniqueness for a fitting triple, the two-case collision, finite price via Obelisk's exactRepair, the entrywise compression criterion, spacing and the arithmetic witness family. [Axiom log](lean.log) contains only the allowed dependencies. The graph reduction, completeness classification, full two-event counting theorem and linear-operator interpretation above are written proofs. [Manifest](manifest.tsv) records four .obl files and 830 successful judgments. [Preflight](pre.sh) also replays the parent study's seed, expansion, panel, universal control and two prior Core receipts. Frozen inputs are read-only. Run bash run.sh from this directory to repeat the experiment offline with the installed tools.

## 8 · What remains undetermined

Given complete future recovery at minimum V in this class, the allocation table is forced. The competing rule 320 answers the different objective of keeping today's permission unchanged with zero disturbance. Immediate reciprocity cannot choose between those objectives. The exact outstanding issue is whether another law of the boundary obligates *all separation of previously accessible futures to survive* and charges precisely these changed answers. A stronger or different notion of cost may prefer another rule. The adjacent-level counts, output signs and distribution of preparations have been kept distinct throughout.
