# Exact closed acquisition without extra axes

[Compiler](zero.py) · [Interactive tours](zero.html) · [Independent tests](zero-check.json) · [Sensor-only repair](SENSOR.md) · [Source ledger](ZERO-SOURCES.md)

**Theorem.** Supply the binary F18 plane, a fixed nonzero sensor b and a finite set of nonzero required linear questions. Let S be their union with {b}, k=|S|, r=rank S and h=k−r. Relations are subsets with XOR zero, including the empty subset. For k=1 the optimum is zero turns. For k≥2 the exact minimum is

    2k + 2 · [ h=1 and the unique nonempty relation has odd size ].

A deterministic polynomial-time compiler achieves it without extra charge axes, permutation search or analytic hypotheses. The price includes restoration. For example {1,2,3} costs eight. All seven nonzero three-bit masks cost fourteen. Every panel with k>n+1 attains 2k. In particular, a full-rank distance-three linear code with distinct nonzero rows has at least n+2 rows since deleting any two preserves injectivity. Its panel attains 2k.

Use [CARRY](CARRY.md)'s full-cube contract. The initial charge is (0,s). Turning by (u,v) adds it to (x,y) exactly when u·y+v·x=1. Actors and order are synthesized before seeing s. We may reorder questions and restore answer order. Every observation requires x=0 on the entire cube. One ordinary sensor returns b·y nondestructively. Present every required row itself, even if dependent, and return to (0,s). The optimum excludes prescribed order, merely decoding the span, feedback in the nominal word and transient charge inspection. All vectors below are binary columns.

## 1. Lower bound for arbitrary F18 words

At a clean boundary the prepared map M from s to y is invertible by linearity and injectivity of turns. Consider any block of l turns between clean boundaries. Put the dual and prepared actor components in the columns of U and V. On initial prepared vector y the activation vector is c=L Uᵀy for invertible lower unitriangular L. Each bit equals its initial comparison plus a linear combination of earlier activations. Cleanliness requires Uc=0 for every y. Consequently rank U ≤ l−rank U. The prepared change Vc has rank at most floor(l/2).

At least k changes of question occur around a closed walk through k vertices. Each costs at least two turns. If at most 2k+1 turns suffice there are exactly k changes, each with a block of length two or three and rank-one change. A single unchanged turn acts identically on prepared data and may be merged into an adjacent block. Write a₀=b,…,aₖ=b and dᵢ=aᵢ+aᵢ₊₁. Since bᵀMᵢ=aᵢᵀ, the changes have the form

    Mᵢ₊₁ − Mᵢ = vᵢ dᵢᵀ,       b·vᵢ = 1,       Σ vᵢ dᵢᵀ = 0.

The span of the dᵢ consists of even-cardinality sums of vertices by telescoping paths. In the unique odd case, the map from the even subset space of dimension k−1 to that span is injective. The only nonzero relation on the k edges is their full sum. Closure coordinate by coordinate forces all vᵢ to equal v. Now Mⱼ=I+v(aⱼ+b)ᵀ sends the nonzero v to (aⱼ·v)v. Hence aⱼ·v=1 throughout, contradicting the odd relation. Even one extra turn is insufficient.

Remove one vertex c≠b in that relation. The remaining vertices are independent. Tour them with a common direction hitting each, starting and ending at b. Append b→c→b with any direction hitting both. These two loops use k+1 changes.

## 2. Certificates and insertion

Label each edge by pᵢ hitting both endpoints, meaning aᵢ·pᵢ=aᵢ₊₁·pᵢ=1. Require the ordered product of Rᵢ=I+pᵢdᵢᵀ to be identity. Each factor is involutive since dᵢ·pᵢ=0. The prefix Mᵢ=R₀⋯Rᵢ₋₁ satisfies bᵀMᵢ=aᵢᵀ. Use

    vᵢ=Mᵢ pᵢ,     uᵢ=Mᵢ⁻ᵀ dᵢ,     T_(uᵢ,0) then T_(uᵢ,vᵢ).

The activations agree since uᵢ·vᵢ=0. On (0,Mᵢs) the pair adds vᵢ(dᵢ·s) to the prepared half and cancels the dual change. This realizes Mᵢ₊₁. Cyclic rotation preserves closure, so any included vertex can start. Insert any list of additional vertices hit by pᵢ on its edge, retaining that label on each segment. The updates telescope since every new difference annihilates pᵢ. In particular, a common hitting direction suffices whenever the equations a·p=1 on S are consistent.

The physical directions satisfy vᵢ=pᵢ+Σ(j<i) vⱼ(dⱼ·pᵢ). Thus p and v spans agree by a unitriangular transformation, even before closure. We maintain the stronger invariant **direction rank < h whenever h≥3**.

## 3. Two covering directions and one even relation

Suppose p,q are independent and every vertex hits at least one. Any h≥2 supplies a nonempty even relation E by appending 1 to each vertex and finding a dependency. Form a multigraph on the three nonzero members of P=span{p,q}. For each a∈E draw an edge between the two members it hits. Its type is the third member z, their sum. Each type has even count. Indeed the pairs (a·p,a·q) are the three nonzero two-bit patterns. Their sum vanishes so their count parities agree, and the total is even. The nonisolated graph is connected with even degrees. Follow an Euler circuit. Its edge names give the cyclic order of vertices a, and the direction after traversing a gives the label for the move from a to the next vertex.

At vertex a consecutive labels differ by its type z. The physical directions thus differ by Mᵢz, since the preceding R fixes its own label. Each prefix preserves P and maps the unique nonzero z in P killed by a to the unique nonzero member t of P killed by the starting row. Take the incoming label at vertex zero as a formal initial physical direction using M₀=I. Physical directions alternate between two values differing by t. There is an even number of vertices, so the last physical direction equals that formal initial one. Hence

    Σ vᵢdᵢᵀ = Σ (vᵢ₋₁+vᵢ) aᵢᵀ = t (Σ aᵢ)ᵀ = 0.

This argument does not presume closure. The circuit uses at least two distinct labels, spanning P. Insert every remaining vertex by §2. Direction rank is two.

## 4. Find a cover or a useful cut

Try the common hitting system first. On inconsistency h≥1. Handle h=1 by §1. Otherwise try partition into two independent sets by the [Edmonds](ZERO-SOURCES.md) augmenting-path method. Solving the all-one equations separately gives a cover. The two functionals are independent since a common one was impossible.

The compiler maintains two independent lists and inserts one uncovered vertex at a time. A candidate can finish by entering either list independently. Otherwise, for each list not already containing it, draw arcs to every member of its unique expansion. Breadth-first search finds a shortest path to a finish. Move each displaced member onward. In each list the replacement coefficient matrix on removed members is triangular with diagonal ones in path order. A coefficient on a later removed member would shorten the path. The terminal insertion is independent of its original destination list. Hence both lists stay independent. On failure the reachable set T consists of the new vertex and reachable members in the lists. Its intersection with each list spans T by the expansion rule. Thus |T|>2 rank T.

After such failure remove any coloop a (a vertex in no relation) if present. Recurse on the remainder B with unchanged nullity. If the first label fails to hit a, choose q annihilating B and hitting a, and a coordinate functional f hitting that label. Replace every label p by p+f(p)q. Evaluations on B are unchanged, so physical directions transform by the same linear map by the prefix recurrence. Closure persists, rank cannot increase, and insertion works.

With no coloops seek a nonzero cut functional w on S. Put B={a∈S : a·w=0}, A=S∖B. We need

    3 ≤ h₀ = |B|−rank B < h.

The strict upper inequality follows since a relation uses a removed vertex. If rank T<r take w killing T and hitting some other vertex. A simple binary set of size greater than twice its rank has rank at least three, so B has ample nullity.

If T spans, k≥2r+1. It suffices to retain r+2 vertices. For r≥5 take a spanning sample of 2r+1. A uniformly chosen nonzero functional on its span has expected weight (2r+1)2ʳ⁻¹/(2ʳ−1)<r+1. Obtain weight ≤r deterministically by fixing basis coefficients in order and choosing the smaller conditional mean. An evaluation with any free nonzero coefficient contributes one half before exclusion of the all-zero choice. Excluding it changes only the denominator. Use integer cross products. This is counting in the compiler.

If weight equals r, the r+1 zero positions define the residual evaluation map. Its kernel contains w. If the kernel is larger, a vector independent of w in it must separate two of the sample's remaining positions because the sample spans. Find one by pair tests. Otherwise the image has dimension r−1 in length r+1. A two-row parity-check matrix on more than three positions has a zero column or two equal columns. Some nonzero image word has weight at most two. Find a preimage q by testing supports of size one or two. In either case the lighter of q and q+w has weight ≤2+floor(r/2)≤r−1, as required.

In rank four test all 15 functionals and all pairs. The complement among the 15 points has size at most six. If it contains a line {x,y,x+y}, use a pair whose common kernel is that line together with zero. Otherwise the complement is hit by one functional, yielding seven retained points, unless it has a minimal odd relation. Such a circuit must have size five (no triangles, rank four). The ten pair sums of the five members are distinct and outside the circuit. No sixth point can lie in the complement without a line. Choose a functional hitting four independent circuit members. Its kernel contains only the fifth from the complement and hence six from S.

In rank three the dense case is the entire Fano plane. In basis coordinates list 1 through 7, with outgoing labels **3,2,5,4,4,2,7** in dual coordinates. Multiplication gives identity and rank three, below h=4. This is also replayed natively. There is no smaller dense case.

## 5. Extend the tour across the cut

Recurse on B. Let D have edge columns dᵢ and V physical columns vᵢ. Closure gives VDᵀ=0. The nullspace of D has dimension at least h₀ while rank V<h₀. If w already lies in the direction span every outside vertex hits some label. Otherwise choose λ∈ker D outside the row space of V by elimination. Put

    V′=V+wλᵀ,      lᵢ=Σ(j<i) λⱼdⱼ,
    p′ᵢ=pᵢ+w(λᵢ+lᵢ·pᵢ).

All edge rows annihilate w. Thus Mᵢw=w and lᵢ·w=0. The new prefix is Mᵢ+w lᵢᵀ by induction, since its product with p′ᵢ is precisely vᵢ+wλᵢ. Endpoints still hit and l at the end is zero. The new span contains w because there exists t with Vt=0 and λᵀt=1. Direction rank rises by at most one, to at most h₀<h. Insert all remaining vertices and rotate to b. This proves the invariant and finishes the induction.

## 6. Census, costs and arithmetic

For 3≤k≤n+1, the number of exceptional unordered k-subsets of the nonzero n-bit rows before choosing an anchor is

    (2^(k−1) − k) · ∏(j=0…k−2) (2^n−2^j) / k! .

Order the vertices, choose an odd support of size at least three in 2^(k−1)−k ways, leave its last member blank, choose the other k−1 independently in the linear sense and fill the blank by XOR. This is bijective. Outside this range the count is zero.

![Exception census on four bits](zero.svg)

For N=n+k all ranks, relation bases and solves involve O(N) rows of O(N) bits. Each list insertion visits O(N) vertices with O(N³) bit work per expansion. The residual search uses O(N³) solves. At most N recursive levels each make a single recursive call. A conservative schoolbook bound is O(N⁷) bit operations after set construction and O(N³) working bits with streaming candidate solves and retained frames. Linear indexing suffices in O(mkn) for m questions including repeats. The explicit tour uses O(kn) bits. Exhaustive tests are separate. The reference Python uses recursion and bounded machine resources. A loop with a stack of pending insertions suffices for arbitrarily deep instances.

Each turn costs O(n) Boolean operations in the bit simulation with O(log(n+1)) fan-in-two depth. The sequential route uses O(kn) Boolean work and O(k log(n+1)) depth, plus sensor calls. An ordinary circuit evaluating the same parities directly can use O(kn) gates and O(log(n+1)) parallel depth. This optimizes turns under the supplied interface.

The uniform inert-bank implementation uses the original n labels with **no extra prime search**. Use b all ones, Q=2 and K=ℚ(√F) for given distinct odd primes 3 or 5 mod 8, M their product and F=2+((−M) mod 8)M. See [the local proof](SYNTHESIS.md) and [integer precision](CARRY.md). With L total input label bits, D≤M<2ᴸ, F needs at most L+3 bits, and exact h-fold parameter 2/(D+1) uses at most L+1 denominator bits. Schoolbook setup and each full product rebuild cost O(L²) bit operations, or evaluate from reduced residues in O(n) work per call. A fixed rational parity sensor such as 313 on the original bank also works directly. Historical instances retain their 21-bit data range and 20 or 22 turns. Only the earlier orders are certified for the [fault controller](SENSOR.md). The theorem does not produce prescribed prime partners for a sealed rational carrier.

Run `python3 zero.py 3 1 1 2 3 4 5 6 7`. The second argument is the sensor. Choose nonzero masks in range. A pair [u,v] means F18 actors (u,0),(u,v). The CLI returns labels, physical pairs, construction stages, nullity and prices. No unknown input s enters the compiler.
