# Six readings determine the signed record

[Lean certificate](SixReadings.lean) · [Exact checks](exact.log) · [Finite Obelisk controls](receipt.log) · [Physical circuit](../c76-encoded/Ten.lean)

## 1. What is forced?

Keep the [four real contrasts](../c76-encoded/README.md) v = (a,b,c,d). A contrast is the difference of totals on opposite high marks at a given visible label. The earlier single-exchange theorem characterizes futures by two numbers x,z. Giving the observer a second choice of exchange changes the equivalence relation.

Use the old physical alphabet. Write T for the ten-write exchange with actor 3, U for the same word with actor 1. The [bridge columns](../c76-encoded/Bridge.lean) give the induced actions exactly. Two ordinary pushes P,Q are also available.

    T(a,b,c,d) = (a,c,b,−d)          U(a,b,c,d) = (a,−b,d,c)
    P(a,b,c,d) = (−b,a,−d,c)         Q(a,b,c,d) = (−c,d,a,−b)
    z(a,b,c,d) = a² − b² + c² − d² + 2(ad + bc).

Take six raw z scores on copies of the same input, in chronological word order

    F(v) = [I, T, U, TU, UT, TUT].       TU means U(T(v)).

Then **F(v) = F(w) if and only if w = v or w = −v**. Initial squares, energy, single-mode probabilities and a complex chart are unnecessary for this inference. Every subsequent signed permutation commutes with overall negation. Consequently equality on these six tests is also equality on every future z experiment. The kernel theorem SixReadings.decoder goes further. Every function of v into any small type factors through F on its image exactly when it ignores global sign.

### Exact error certificate

For differences h = F(v) − F(w) with indices 1 through 6, let

    S = Σ hᵢ² + (h₁−h₆)² + (h₂−h₅)² + (h₃−h₄)²
    D = ‖v−w‖² ‖v+w‖²,        E(v) = ‖v‖².

For w = (i,j,k,l) define

    p = aj − bi − cl + dk
    q = ak − ci − dj + bl
    r = al − di − bk + cj.

The polynomial identity is

    S = 3D + 3(E(v) − E(w))² + 4(p−q+r)²
    6D − S = 4[(p+q)²+(q+r)²+(p−r)²].

This gives **3D ≤ S ≤ 6D**. Both constants are attained. Take v = (1,0,0,0) and either w = (1,2,2,0)/3 for the lower bound or w = 0 for the upper. In particular there is no accidental collision at zero. On unit vectors, writing δ for the smaller of the distances to w and −w, D = δ²(4−δ²). Thus 6δ² ≤ S ≤ 24δ². This gives a quantitative guarantee for approximate responses too. The norm here is on the chosen real representation.

## 2. What is supplied?

Repeated access to the raw quadratic score is essential. The former theorem implemented T at the level of signed counts. It did not install a z meter. The raw score is not a trajectory of visible charges. For normalized mode weights, scale disappears. On nonzero vectors normalized equality identifies the real line, as follows by applying the certificate to vectors divided by their norm. No claim is made about non-disturbing repeated measurements of one physical specimen.

The experiment compares six continuations of one initial record. Six unrelated starts do not satisfy that hypothesis. If T alone is allowed with the pushes, [Scores.iffFuture](../c76-encoded/FuturesSpin.lean) is the correct two-coordinate theorem. A different answer becomes possible because we allow U.

### Minimal depth and fixed probe count

Take v = (0,0,√3,√3), w = (1,1,0,2). Both have energy 6. The exact readings are

| Input | I | T | U | TU | UT | TUT |
|---|---:|---:|---:|---:|---:|---:|
| v | 0 | −6 | 0 | 6 | −6 | 6 |
| w | 0 | −6 | 0 | 6 | −6 | −6 |

All 21 words of length at most two over P,Q,T,U agree. Depth three is sharp. For arithmetic checks replace v by (0,0,1,1) and multiply its raw scores by three. This also supplies integer histories for the normalized test. Depth counts logical operations. Each exchange uses multiple mixed writes.

[Exact closure](menu.py) gives 48 transformations, with only these six score forms up to sign. For each omitted form, precompose the above pair by a common word that puts its sole disagreement there. [Receipt driver](receipt.py) constructs all six pairs. Any fixed list of fewer than six word scores therefore fails for general uncalibrated inputs. This is a finite proof about this menu. It makes no adaptive query-count claim and does not include actor 2.

## 3. What is the minimum repair?

Under the earlier calibrated reading (four squares and z), the exact auxiliary cost rises from **one bit to two**. Here are three distinct ways of paying for the same information.

* **Two adaptive relative signs.** At full support, learn the sign of bc. The squares determine its magnitude, and z then determines ad. Ask the sign of ab to join the two pairs. With at most three nonzero entries compare every other live entry to the first. Four vectors (1,b,c,−bc), with b,c independently ±1, have the same four squares and z = 0. Their (z after T, z after U) pairs realize all four possibilities (±4,±4). A one-bit repair fails.
* **Three fixed additional word scores.** Use U,TU,TUT. Subtract the known diagonal contribution and divide by two to obtain ac−bd, ab+cd, −ab+cd. Thus ab and cd are known. Each of the pairs (a,b) and (c,d) is known up to sign. Their relative orientation is determined by ac−bd and the old ad+bc since their squared sum equals (a²+b²)(c²+d²). If a pair vanishes, only global sign remains. Every pair of extra word probes fails on vectors with coordinates in {−1,0,1}, even granting the third actor. [Enumeration](exact.py) checks all 18,336 pairs in the 192-element group.
* **Four fixed pair signs.** Compare ab,ac,db,dc. This graph connects the live support whenever both sides {a,d} and {b,c} are occupied. With only one side occupied z fixes its sole product. Each cross edge is necessary by restricting support to its endpoints. This counts pairwise agreement tests with the old squares known.

These are written deductions with exact controls. They explain why a bit count alone cannot specify a circuit.

## 4. What changes for mixtures or additional actors?

Take a distribution of records and average their separate scores. The relevant object is M = E[vvᵀ]. Under a signed permutation g, the score is a linear functional on M. The exact ranks below use the ten independent entries of a symmetric four by four matrix. K is the complex-axis operator of [Spin](../c76-encoded/Spin.lean) before normalization.

| Allowed letters | Operations | Score forms up to sign | Linear rank | Invisible dimensions at fixed trace | Distinct gKg⁻¹ | Up to sign |
|---|---:|---:|---:|---:|---:|---:|
| P,Q,T | 16 | 2 | 2 | 7 | 1 | 1 |
| P,Q,T,U | 48 | 6 | 6 | 3 | 3 | 3 |
| P,Q,T,U,V (actor 2) | 192 | 12 | 9 | 0 | 12 | 6 |

The closure computation uses exact signed permutations and rational elimination. Every score matrix is traceless. Rank nine recovers M at known trace. This makes explicit the difference between recovering a rank-one record and recovering mixed second moments. Fixed complex linearity fails with U, yet transporting J by gJg⁻¹ always gives gJ = J′g. Keeping the precise transported axis requires as many labels as its attained orbit. A transition from one axis to the next is conjugation by the next letter. There is no claim that all those labels are needed for population prediction.

For a concrete obstruction choose 0 < t < 1. Give vectors (1,0,0,j) weights (1−jt)/4 and (0,1,j,0) weights (1+jt)/4, j = ±1. The diagonal moments all equal 1/2. The cross moments bc and ad are t/2 and −t/2. Their signs agree for every t. The current mean z is zero and the next mean after T is 2t. No finite auxiliary alphabet can distinguish the continuum of exact answers on this one calibrated fibre. One real cross-moment suffices for the original P,Q,T menu. The script uses twice these weights, so its raw totals are 4t.

The rank-one bit theorem scores **after aggregating signed totals**. The counterexample aggregates **after scoring**. This is the same physical distinction that appears when the boundary keeps alternatives together versus recording which route occurred.

## 5. The six scores decide purity even when they cannot reconstruct a mixture

This is a written consequence of the kernel bounds with [independent integer checks](purity.py). Absorb nonnegative weights into the vectors by square roots. For a finite collection let

    M = Σᵢ vᵢvᵢᵀ,    t = tr M,    H = Σᵢ F(vᵢ),
    I = t² − tr(M²),    G = 6t² − S(H).

Then **6I ≤ G ≤ 12I**, sharply. In particular, at known positive trace, six readings detect rank one exactly even among mixtures of unbounded length. For trace one, the impurity lies in [G/12,G/6].

Proof. For vectors v,w write e = ‖v‖², f = ‖w‖², c = v·w and b = p−q+r. The Lean identity at w = 0 gives S(F(v)) = 6e². Polarizing the same identity gives the exact weighted inner product

    ⟨F(v),F(w)⟩_S = 6ef − 6(ef−c²) − 2b².

Indeed D = (e+f)²−4c². Expansion gives p²+q²+r² = ef−c², so b² ≤ 3(ef−c²). Summing over all ordered pairs gives

    G = 6I + 2 Σᵢⱼ b(vᵢ,vⱼ)²,    I = Σᵢⱼ (‖vᵢ‖²‖vⱼ‖² − (vᵢ·vⱼ)²).

Every term of I is nonnegative, vanishing precisely on dependent pairs. Thus G = 0 iff all nonzero components share one real line. Pair the first basis vector with (0,1,1,0) or (0,1,−1,1) to attain the lower or upper ratio. This proves both constants sharp.

**What the six readings lose.** Take the two rows of each bracket as separate inputs, summing their scores.

    A = [(0,0,2,−1), (1,1,0,−1)]
    B = [(0,0,1,−2), (1,−1,−1,0)]

Both have trace 8 and H = (0,−2,0,−4,−2,−4). Their moment matrices differ. Actor 2 (V) immediately gives 8 versus 0. Even the exact impurity is ambiguous. A, B and their equal probabilistic mixture share H and t, but the first two have I = 28 and the mixture has I = 136/4 = 34. At unknown trace even purity is ambiguous because adding a positive multiple of the identity changes no traceless score. Purity here is a property of the real second moment. No interpretation of that moment as a physical quantum preparation is needed.
