# Exactly 87 private labels

Consider the eight-charge instrument and the common interval optimum in [the proof](Proof.md). Count the private alphabet **in addition to** the eight-bit public report. Names can be reused for different public reports. Include any shared random choice in this private register unless it is already determined by the report. Keep exact basis recovery and eight quantum levels.

**For every noise from the switch through 20%, inclusive, 87 private labels are necessary and sufficient.** Every even report requires at least 87. One common instrument uses exactly 87 at each even report and 58 at each odd report. The smallest possible count for an odd report considered separately is 44, as in [Capacity](Capacity.md). We have not minimized the sum of the two counts. The sharp 87 concerns their maximum.

This is a written proof with two finite certificates. [Explore how the balance works](balance.html).

## Why only 22 triangles are left to find

Use the [equality characterization](Proof.md#4-what-equality-forces-in-the-physical-instrument). At this optimum every nonzero flag stores eight errors differing by one bit from a private center c. For an even report g let w(c) be the sum of squared scales for that center. The row amplitude at y is proportional to z_|y|. Put

    C_j = t^j (1−t)^(8−j) / z_j² .
    Σ_i w(y ⊕ e_i) = C_|y|     for even y.

Here and below the C_j are individual word weights and are distinct from the contrasts denoted C₂ and C₄ in [Reuse](Reuse.md). These equations count each individual word, without binomial coefficients. The center is odd. Distinct centers require distinct private labels. Splitting a center cannot reduce the count.

The difference from the symmetric solution is complement invariant by the weight-four Walsh argument in [Capacity](Capacity.md). Therefore each singleton center outweighs its complement by d₁ and each triple outweighs its complement by d₃, where

    d₁ = (C₀−C₈)/8,      d₃ = (C₂−C₆−2d₁)/6.

These follow by subtracting the equations on a complementary pair of errors of weights 0,8 and 2,6. Both differences are positive throughout the stated range. Indeed the stationary equation reads

    C₂+C₆ = (C₀+C₈)/4 + 3C₄/2 .

Also C₆/C₄ = r²(z₄/s)² ≤ 9/16 since r=t/(1−t)≤1/4 and s≥1/18. Thus 6d₃=3C₄/2−2C₆+C₈/2>0. All 64 centers of weights one and three are compulsory.

Define v_i=w(complement of {i})/C₆ and u_T=w(complement of triple T)/C₆. Apply the equations for errors of weights eight and six to obtain

    Σ_i v_i = δ = C₈/C₆ = (rs/z₀)²,
    Σ_{T containing i,j} u_T = 1−v_i−v_j.                    (1)

Here 0<δ<1/64. To see this, evaluate D(1/9) from [the proof](Proof.md) after dividing by (1−t)^8 r⁴. With X=r²+r⁻² the result is

    (567/4)(X²−2) − 2268X + 4725/2.

This is increasing and positive for X≥16. Hence s<1/9 and s/z₀<1/2. In particular at least one weight-seven center is necessary.

It remains to show that at least 22 triples T have positive u_T. This lower bound allows the v_i to vary arbitrarily within (1). It is independent of the balancing required for common visibility.

## Exhausting all smaller supports

Regard (1) as nonnegative triangle weights on eight vertices, with each edge load in [1−δ,1]. Assume at most 21 triangles are used.

**Case without a singly covered edge.** Each vertex belongs to at least seven triangles, and some vertex belongs to exactly seven since 3·21<8·8. Its link graph on seven vertices has all degrees two. Up to permutation this is a seven-cycle or a disjoint triangle and four-cycle. These are the first two seeds in [triangles.cpp](triangles.cpp).

**Case with a singly covered edge.** Its unique triangle H has weight at least 1−δ. For any cut the total weight of triangles entirely on one side or the other equals total weight minus half the crossing edge load. Each crossing triangle has exactly two crossing edges. Total weight is at most 28/3. A 5 versus 3 cut has crossing load at least 15−5δ, since each v_i is counted at most five times. Thus its internal triangle weight is at most 11/6+5δ/2. Any two triangles sharing a vertex fit on the side of size five. For disjoint triangles put them on opposite sides of a 4 versus 4 cut, whose internal weight is at most 4/3+2δ. Both bounds are strictly less than 2−4δ. Consequently every singly covered edge belongs to H.

Let B be the other five vertices. Each edge from H to B must be in at least two triangles having just one vertex in H. In fact at most two triangles meeting H in two vertices can contribute, each with weight at most δ because it shares an edge with H. A single remaining triangle would have weight at least 1−3δ, contradicting the cut bound with H.

Edges within B have total load at least 10−4δ. Triangles with one vertex in H contribute at most 15/2 to this load, by counting crossing edges. Thus triangles inside B have total weight at least (5/2−4δ)/3. Each has weight at most 1/3+3δ by the disjoint cut with H. Since δ<1/64 there are at least three of them. At most 21−1−3=17 triangles have just one vertex in H. For each of the three vertices its link on B has minimum degree two. At least one link has just five edges and hence is a five-cycle. This is the third seed. The search leaves all triangles with two vertices in H available.

**Certificate.** Given a seed the enumerator requires two coverings per edge, relaxed to one inside H in the last case. It picks an unmet edge and decides all remaining triangles through it at once. It visits every subset that can meet its demand within the budget. Each added triangle supplies three edge incidences and an even number of incidences at each vertex. If unmet counts sum to R and have O vertices of odd degree, any completion of size b needs 2(3b−R)≥O. On the chosen edge, excess above demand is at most 3b−R. The code also visits all supersets within budget after meeting every demand. The seeds and these necessary conditions cover every hypothetical smaller support.

For a leaf with k triangles form its 28 by k incidence matrix M and the edge by vertex incidence matrix N. Integer elimination on [M | 1 | N] produces a row

    [0 | a | b]    with    max_i |b_i| < 64 |a|.

But (1) implies a=b·v, impossible since v is nonnegative with sum below 1/64. Every elimination step multiplies and subtracts rows and divides out a common positive divisor. Bounds in the code keep all operations inside signed 64-bit range. The [replay](triangles.txt) excludes 111,682, 99,907 and 3,587,934 leaves. These counts refer to search leaves and do not count inequivalent designs. This proves the lower bound 64+1+22=87.

## Constructing the common optimizer

For an even report start with v₀=δ and all other v_i zero. Use the 22 triples in [labels.py](labels.py). Their integer multiplicities m_T cover every edge six times. The seven flagged triples f_T=1 form a Fano plane on the other seven points, covering every edge away from vertex zero once. Put

    u_T = (1−δ)m_T/6 + δ f_T .

This satisfies (1). Recover the singleton and triple weights by adding d₁ and d₃ to the complementary weights. The weight-four equations follow from stationarity and the incidence check below.

Identify the eight coordinates with three-bit integers 0 through 7. Define A_μ to be those coordinates whose binary dot product with μ is odd. Set a_μ(g)=|g∩A_μ| mod 2. Translate all eight coordinate names by bitwise XOR with

    g₀ + 2a₂(g) + 4a₄(g),

where g₀ is the least significant bit. This permutation uses only the public report. It preserves the public law. On its own this sparse choice gives a small but real imbalance between different interval entries.

For odd g take the 44-center design from [Capacity](Capacity.md). Replace its 14 planes P by an equal mixture of P and the 14 images R under the coordinate permutation (0,1,2,4,3,6,7,5) in list notation. The two families are disjoint. All other centers are unchanged, giving 58 labels. Perturb every P weight upwards by the same signed amount and every R weight downwards by that amount. Each odd error is incident to the same number of planes of each family, so this adjustment leaves the public law intact.

### The exact cancellation

Write L=(1−t)/t and Z=5z. Scale all probabilities and entries by K=24 Z₀² Z₂²/t⁸. For even reports the code uses weights K w/25 multiplying Z_i Z_j. For odd reports use K w/64 multiplying 1. In these latter units the half-weight of a plane is 12 L³ Z₀² Z₂². Add to each plane in P and subtract from each in R the quantity

    (D*/4096) Σ_{μ=2,4,6} (−1)^a_μ(g),     D* = 153600 s²(1−8s)².

This is strictly smaller in magnitude than the half-weight. The ratio is at most (3/200)L⁻³ ((1−8s)/(1−7s))². The other odd weights in [Capacity](Capacity.md) are positive since L≥4.

For an input x assign its special pair of coordinates the common high bits a₂(x)+2a₄(x), ignoring the low bit. Let m be the number of requested endpoints in that pair. Relative to the mean over intervals, the **even reports** contribute exactly

    (1−2m) ε,      ε = D*/(128K).

There are 15, 12 and 1 intervals with m=0,1,2. The **odd reports** supply the negative of this deviation. To see why, the character sum on the difference of plane families is 16 for each mask A_μ. Each endpoint i contributes a sign (−1)^a_μ(e_i) when changing variables from report to center. The three signs multiplied by (−1)^a_μ(x) sum to 3 if i belongs to the special pair and −1 otherwise. Summing the two endpoints gives 4m−2, so multiplying by 16D*/(4096K) gives exactly the required correction.

[labels.py](labels.py) checks the even deviation and also recomputes the full sum directly. For each x and endpoints i,j it ranges over all g. The only possible centers are x⊕g⊕e_i and x⊕g⊕e_j. It adds both contributions, for all 128·28 entries. Every resulting entry agrees. All rows are tight in the spectral inequality, so the common value is the optimum. Taking the square roots of the scales times the prescribed amplitudes implements the channel with the basis-preserving filter and per-shift reader in [the proof](Proof.md).

### Why the finite replay covers an interval

The checks are polynomial identities in independent variables L and s after clearing denominators. The bidegree is at most (8,4). The weight-four incidence equation uses the stationary expression (4(C₂+C₆)−C₀−C₈)/6 for C₄. The degree bound holds even after multiplying the even scales by two amplitudes. The program checks all equations on nine distinct integer L values crossed with five distinct s values. Interpolation in each variable proves them identically. These evaluation points test identities only. Positivity and the stationary equation hold in the physical parameter range by the separate arguments above.

Run `bash triangles.sh` and `python3 -B labels.py` from this directory. The first requires a C++17 compiler with overflow instrumentation. The second uses the Python standard library.

## Direct replay and precedent

[replay_labels.py](replay_labels.py) reconstructs the Kraus filters at 20% in the original probability units using only the 22 triples from the other implementation. It checks the 32,768 public probabilities and adds the outer products for every pair in every branch. Disabling the correction by assigning the mean odd contribution to every interval lowers the minimum from 0.238715862691976… to 0.238715699611680…. This is a numerical cross-check. The polynomial calculation above is exact.

The equal-load design problem is classical. See [Colbourn and Lindner, §1](https://www.sciencedirect.com/science/article/pii/009731659290017O) on triple systems with repeated blocks and [Colbourn and Mahmoodian](https://doi.org/10.1016/0012-365X(93)90482-9) on index six. In (1) putting v=0 and taking u=m/6 recovers that special storage ingredient. The lower bound needs a continuum of unequal edge loads. The upper bound needs the distinguished seven-point subdesign and uniform quantum entries after summing over public reports. No priority is claimed for the number 22 or for the channel result.
