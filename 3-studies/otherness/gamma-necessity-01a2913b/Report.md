# Which distinctions must survive at Γ?

[Explore the two wirings](View.html) · [Native realization](Autonomous.obl) · [General proofs](Probe.lean) · [Run log](verify.log) · [Separate free-turn results](Free.md)

**On the original degree rule, asking the current record to enact one continuing interaction forces a unique coarsest partition of 97 viable preparations into 29 classes.** No preferred sender, observable, comparator output, minimum size, turn order, geometry or clock enters the lower bound. Every deterministic record that can do the job must distinguish different classes. A single record can simultaneously merge every pair the bound allows.

This closes a specific gap in [the previous reduction](../gamma-reduction-01a2913b/Report.md). Existence of a path in the underlying graph alone places no requirement on a separate record. The extra premise here is operational. **The same record must be able to make the same named send and determine its own next record.** A hidden selector reading extra contacts would be part of the operating record. This premise requires neither a report about a contact nor a promise to recover yesterday's state.

Three records can now be separated. The letters below are local mathematical notation.

|Requirement on a fixed wiring|Answer|What forces it|
|---|---:|---|
|C can direct one indefinite continuation|29 classes|Every pair in a fibre must admit a common continuing word|
|R can accept every named continuing request, with unavailable requests acting as identity, and can still change|33 classes|Ambiguous permission would freeze a live record|
|P retains every distinction compatible with one reversible update on all branches|32 values|All sufficiently long paths from a given preparation synchronize at equal length|
|C together with P|97 preparations|A common word can be cancelled when its endpoint agrees|
|Smallest reversible supplement Z to C|16 values|A recurrent C class has 16 preparations. An explicit phase shift attains the bound|

C and R are **coarsest** sufficient records for their respective operations. P is the **finest** reversible factor. These directions matter.

## The supplied system

I use [the contact rule](../participation-trace/selector/Probe.lean#L168), [the linked witness](../witness-29078/Read.md), [the two wiring completions](../origin-29078/Read.md) and [the prior synchronization calculation](../interference-29078/Read.md). The original graph has a unique leaf A adjacent to receiver D. A stays fixed. The D contacts to the remaining eight positions are s. Bit zero is B, then C E F G H I J. Integer masks, class numbers and the order in the viewer are encodings. No distances are assigned.

For the fixed graph away from A and D let M_i be the neighbor mask of i, and L_i the members of that mask with strictly lower degree in the fixed graph. For a common neighbor, the two extra incidences to D cancel in comparing degrees. The rule reduces exactly to

    legal(i,s) ⇔ s_i = 1 and |s ∩ L_i| = 1
    next(i,s) = s XOR M_i    when legal.

|Wiring|M in bit order|L in bit order|
|---|---|---|
|0|76 84 59 181 110 156 147 104|0 0 35 161 98 128 131 0|
|1|206 213 35 161 98 156 147 107|76 84 0 0 0 28 16 104|

Iteratively remove states with no legal successor remaining, including the initially empty preparation. A finite state survives precisely when it admits an infinite path. Each wiring leaves 97 states and 119 continuing edges. There are 79 states with one such send, 14 with two and four with three. “Continuing” below means the edge stays inside this greatest fixed point. A legal exit that must eventually stop is excluded. This explicitly supplies indefinite continuation as the regime. The original unique-send run is contained in it. Requiring uniqueness at every step from the start leaves 39 states and 15 live classes, a different 15 from the earlier counting obstruction.

The formal interfaces are [D4](../../../ArkenOS/qntm-oblsk/obelisk/spec/D4/text.md), [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md), [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md), [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md). D4 checks that equal surviving records give equal required answers. F18 gives the turn. Its application here is the contact write for a positive comparison. The degree rule supplies a further guard. F19 licenses a rewrite given the interaction. F21 compares futures given a view. The reduction below obtains a necessary view **before** asking the compiler to minimize any prescribed view. The ArkenOS transcript pp. 47–49 and 151–158 and Volume VIII pp. 4 and 8 enter through the prior [boundary analysis](../gamma-reduction-01a2913b/Report.md) and [witness](../witness-29078/Read.md). This pass tested their execution question on the actual rule. It makes no claim to a new audit of all earlier sessions or papers.

## 1. Derive the distinctions without a sender list as the output

Write x →ᵢ y for a continuing interaction. A record W supports enactment when for each attained value w there exist a sender i(w) and a next value f(w) such that every x in its fibre has x →ᵢ y with W(y)=f(w). There is no condition on unused sends. Define relations from the graph itself.

    K₀ = all ordered pairs
    Kₙ₊₁ = {(x,y) | ∃ i, x →ᵢ x', y →ᵢ y', (x',y') ∈ Kₙ}.

Monotonicity makes these descend. At every depth, W(x)=W(y) implies membership. Use the sender of that common record and repeat the argument at its successor. This is [Continuing.enacted](Probe.lean). Hence every operating record refines K∞, regardless of its size or which policy it executes.

Two checks are essential. A common word for each pair need not define an equivalence relation. Even if it does, three preparations could admit {i,j}, {j,k}, {k,i} respectively and loop on every offered letter. Every pair shares a word, yet the triple has no common sender. So check both transitivity and a **single action with a single successor class on the entire fibre**.

For each wiring the ordered pair counts are

    9,409 → 2,815 → 981 → 777 → 765 → 761 → 761.

The rows of the final relation agree whenever they overlap. They give 29 classes. Every class passes the whole-fibre test. Choose any of its common sends, and use its uniquely determined next class. This proves simultaneous attainability, hence the unique coarsest partition C. The reasoning generalizes to any finite deterministic labelled partial action system passing both checks. The two tests are explicit in [common.py](common.py). Failed pairs carry a finite impossibility certificate with depth at most five.

### What becomes compulsory

On wiring 0 mask 48 has contacts GH and can only send G, reaching 94. Mask 56 has FGH and can send F to 141 or G to 86. The two starting preparations are equivalent in C, and 94 and 86 also belong to one class. **G is compulsory if this permissible identification is made.** A larger record may distinguish 48 and 56 and choose F. There is no unconditional claim that nature minimizes memory.

Exactly 24 classes have a single common choice. These are the five remaining choices in wiring 0.

|Members of C|Common sends|
|---|---|
|69, 70, 77, 78, 85, 86, 93, 94|E or I|
|150|E or G|
|164, 172|E or H|
|176, 184|G or H|
|200, 204, 216, 220|F or I|

There are precisely 32 stationary sender maps on the coarsest record. Every such realization has exactly 29 distinct infinite sender streams. Equality of streams implies membership in K∞. Conversely a deterministic class policy emits one stream per class. Even if direction comes from the entire preparation, [policies.py](policies.py) counts all 2¹⁴·3⁴ = 1,327,104 stationary policies for each wiring independently by bit-parallel enumeration. After six sends only a forced alternating H,I tail remains. Eight letters therefore decide stream equality. The histogram for lengths of the minimal record is identical on both wirings.

|Classes|29|30|31|32|33|34|35|36|
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|Policies|32|2,512|32,032|137,520|329,120|443,888|302,368|79,632|

[Autonomous.obl](Autonomous.obl) computes C from the contacts and the sender solely from the five bits of C, then applies the row write. [realization.py](realization.py) checks each of the 97 rows and all 32 Core partitions. This implementation takes the first listed option at the five ties. Boolean interpolation is performed off line and is claimed only on the viable domain. The original linked start 26 gives G E F H I H I and the return to 250. Its transient is preserved.

## 2. Force the full permission record and the one missing bit

Now offer every named request, treating a request without a continuing edge as identity. This is a semantics for an attempted request. The original guard does not itself require attempts at unavailable interactions. Let W update consistently under each name. Require only that some named request can still change W at each attained record.

Equal records admit a common active word of every length. At each step choose any request changing that record. Both underlying states must move, since an identity cannot change a record. On every actual continuing edge x →ᵢ y, the two ends have **no common active word of length two**. The 119 pairs of endpoints give 24 paths of one shared send and zero of two. For example, 69 →ᴱ 126 shares I, taking the pair to 214 and 237, which offer E and H respectively.

If an active request left W fixed, this edge would contradict the common-word test. Consequently

    i continues at x  ⇔  W(request_i(x)) ≠ W(x).

The right side is determined by W alone. This derives the obligation to preserve permission without requesting a permission output. See [movement and derived](Probe.lean). The same flag for all future requests gives the minimal R by F21. Core refinement gives 13 → 27 → 33 classes, stable. Conversely this record really changes on every continuing edge. As a separate check, closing each possible merge under all requests leaves exactly 314 viable unordered merges, the pairs within R. The 39 unique-forever cases give 5 → 13 → 15.

R refines C. Construct a bit e without using R. Ask whether some continuing sender at the preparation is absent from the common choices of C. Let h be true if e holds now or at any one continuing successor. On wiring 0,

    e = 1 at 56, 77, 93, 216, 220.
    h = 1 at those five and 164.
    R ≡ (C,h)   up to bijective relabelling.

Exactly four C classes split. They contain 48, 69, 164 and 200 respectively. Current permission alone misses the last temporal distinction between 164 and 172. Both offer E and H. Request H to reach 56 and 48, where only 56 also offers F. Thus **one step of possible future disagreement is necessary and sufficient** for this construction. All 256 raw parities fail as single supplementary bits, even allowing the polarity to depend on the C class. A nonlinear bit is necessary on the raw contact encoding. Wiring 1 gives the corresponding additional state 81. [Enact.obl](Enact.obl) checks both directions of the 33-class identification, its failure without the extra step, and reconstruction with Z. [Choice.obl](Choice.obl) checks the two collisions with force.

### Exact algebraic degree of the missing bit

There is a sharper result if the supplementary bit must be computed from the eight raw contacts alone and must give **exactly** R together with C. Its minimum Boolean polynomial degree is four, even allowing arbitrary relabelling of that bit separately in each C class.

In wiring 0 use the affine set 23 XOR span{8,128,39,81} in contact coordinates. All 16 points are viable. Exactly one, 56, has h=1. Every C class occurs an even number of times on the set. Any replacement bit f giving exactly R must equal h XOR g(C) for some function g. This follows fibre by fibre, including classes that do not split. Consequently f has odd parity on the 16 points. Every polynomial of degree at most three has even parity there. Substitute the four binary parameters. Every resulting monomial omits at least one parameter, so its contributions cancel in pairs. The same proof on wiring 1 uses 37 XOR span{2,12,16,65}.

[Degree0.obl](Degree0.obl) and [Degree1.obl](Degree1.obl) check cancellation for every monomial through degree three and every class indicator, then refute it after adding h. [degree.py](degree.py) obtains a degree-four polynomial by elimination and evaluates it at all 97 preparations in each wiring. [degree.json](degree.json) lists monomial masks, with zero denoting the constant one.

If surplus distinctions are allowed the minimum degree falls to two. For wiring 0 take F XOR (C AND F) XOR (G AND J), with C here denoting the C contact. For wiring 1 take C XOR (C AND F) XOR (G AND J). Either bit combined with the 29 classes yields 40 classes that refine R. No affine supplement suffices. This is the degree of a function on raw inputs. A circuit given the already computed class for free has a different cost model.

## 3. Extract the reversible phase from the same guard

The earlier [interference result](../interference-29078/Read.md) found a common eight-send endpoint P(s) and showed why it is the finest reversible deterministic reading. I recomputed all paths. At depths 0 through 8 the sizes of the image are 97, 72, 56, 43, 35, 33, 32, 32, 32. Some start still has two endpoints at depth five. At six every start has a unique endpoint. Eight makes the map identity on the eight recurrent four-cycles. For every continuing edge s→t, P(t)=U P(s), where U is the recurrent permutation. Any reading evolving through one injective map factors through P by cancellation of eight updates. Eight is a proof depth. No step count enters the current law.

**A direct formula eliminates that lookahead.** Put Ω equal to the union of the lower-neighbor sets. Check two structural properties on each row that can act. Its intersection with Ω equals L_i, and d_i = |L_i| is odd. M is invertible. Write x = M⁻¹s in binary arithmetic. A send toggles x_i alone. Define

    k(s) = |s ∩ Ω|
    n(s) = k(s) + Σᵢ (3 − dᵢ) xᵢ   modulo 4, over acting rows.

Exactly one lower neighbor is present. Toggling the row changes k by d_i−2. Toggling x_i changes the correction by ±(3−d_i). Both signs agree modulo four since d_i is odd. Thus **n(t)=n(s)+1 mod 4 on every legal edge**, even those leaving viability. This argument applies to every invertible symmetric binary wiring with the stated row conditions and the same guard. The modulus is also sharp for a unit advance on this system. A four-cycle forces any such modulus to divide four. The formula attains four. The zero of phase can be shifted independently on each connected component.

|Wiring|Ω|Correction added to k|Three conserved parities u₀,u₁,u₂|
|---|---|---|---|
|0|BCHIJ|twice parity of FGIJ|CEG, BFIJ, CFGHI|
|1|EFGHI|twice parity of CGHJ|BFJ, CEGH, CFHIJ|

These three parities are coefficient bits of the rows that can never send. They label eight cycles. Together with n they equal P up to relabelling on the viable domain. The 32 recurrent preparations have distinct tuples and the tuple is unchanged after eight sends. [Phase0.obl](Phase0.obl), [Phase1.obl](Phase1.obl) and [clockless.py](clockless.py) check the formulas on all 256 preparations and 256 legal directed sends per wiring. The binary high bit of k is the XOR of all two-contact products in Ω, since it equals the parity of the number of unordered pairs. No global clock, Euclidean basis, angle or history register was added.

## 4. Why the two records reconstitute the current state

Suppose two preparations have equal C and P. Use a common continued word of length eight. Both endpoints equal the same P. Every fixed letter acts by a cancellable XOR write on its active domain. Cancel backwards along the common word. The original preparations are equal. The argument works for any record affording a common word and any synchronizing depth with cancellable labelled steps. [Probe.lean](Probe.lean) proves the live-request version. The same cancellation applies immediately with the common-word witness from enactment. This derives joint recovery from the two mechanisms. No demand for full reconstruction was imposed to construct either one.

![Incidence of the two records](Incidence.svg)

Each filled cell represents one preparation. The highlighted example is 56. In wiring 0, 19 and 23 have the same C and different P. Conversely 13 and 113 have equal P and different C. Every function determined by either record separately must be constant along chains of shared rows or columns. There are exactly two connected components. Indeed, every state shares P with a recurrent state. On recurrence, C only distinguishes H and I. Both alternatives occur, and equality of C implies a common eight-letter word and the same next recurring sender. The same reasoning holds for R. Thus the entire shared information is a bit b. Set b=1 for H at the recurrent image. In wiring 0 it is 1 XOR parity(BCHIJ). In wiring 1 it is parity(EFGHI). The convention naming H fixes polarity. The bipartition itself is forced. In particular 250 and 245 have the same b, but n is 0 and 2 on wiring 0. A live controller need not retain the full phase.

### Remove exactly the redundant bit

Let Z=(u₁,u₂,n+u₀ mod 4). All sends advance the last coordinate by one. Given C, recover the parity of n from b. Comparing it with the parity of the third Z coordinate recovers u₀. Subtract it to recover n. This gives P and hence s. Sixteen values suffice and are necessary since a single recurrent C class has 16 members. The same supplement works with R. The shift uses a designated invariant to give one explicit implementation.

Every reversible 16-value supplement factors through P. On each of the two recurring C classes, all 16 labels must appear once. Equality of supplementary labels therefore pairs recurrent states across opposite phases, compatibly with U. Within one four-cycle an involutive pairing commuting with rotation would shift by zero or two, neither of which exchanges phases. Pair distinct cycles instead. Eight cycles have 7·5·3·1 = 105 pairings. Each pair has two odd alignments. All 105·2⁴ = **1,680** partitions work, since equal C already determines the phase bit. [reduction.py](reduction.py) enumerates them. Label permutations are ignored. A chosen realization is not uniquely determined by minimum size.

## 5. What remains supplied at Γ

The port labels must refer consistently to the same actions. Treating the two possible wired preparations as distinct underlying states, the 194-state union has 56 classes for enactment and 64 for all named requests. Of 44 masks viable in both completions, 20 disagree even on b. At 250 one wiring sends H and the other I. No decision function on bare D contacts can handle both without an additional distinction. A current wiring, a discriminating comparison or an equivalent internal distinction is essential here. The two implementations have identical counts and different answers.

If interaction is allowed to occur somewhere independently of the record, the constant record survives all substitutions. If a record must enact one interaction, C is unavoidable. If it must remain responsive to every offered request, R is unavoidable. If a system chooses more distinguishing structure, other sends can be made. The five remaining choices on C do not follow from continuation. Neither the formal language nor this theorem proves that the physical boundary selects the coarsest possible realization, that an interaction fires spontaneously, or that all Obelisk models have this guard. The [free-turn analysis](Free.md) tests which results survive removing it.

## Reproduce

Run `bash verify.sh` here with the adjacent studies and cached toolchains available. [verify.log](verify.log) records hashes and outcomes. The original compiler executes the .obl programs, while [Core](native/) replays checked finite requests. The Python scripts construct the domains, search the relations and evaluate alternative wirings. The Lean files prove the abstract lemmas and check specific finite certificates. [Certificates.lean](Certificates.lean) verifies joint distinctness on the supplied C tables and the two cycle walks. It does not formally derive the input tables from the ten-vertex rule. [Phase.lean](Phase.lean) verifies the arithmetic implications. [Obligation.lean](Obligation.lean) handles the separate free-turn theorem. No Lake build or change to a frozen checkout is needed. Viewer controls were tested with a JavaScript DOM test double. No claim of field-wide priority or physical validation is made.
