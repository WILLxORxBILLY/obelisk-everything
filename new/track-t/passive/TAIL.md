# Exact high valuations of complete histories on odd grids

Use n odd ≥9, s=floor(log₂ n), b=max(1,v₂(n−1)−1). Let e_i be the ordinary Smith valuations of the complete passive history on the density lattice. A count of e_i≥r is the dimension over the binary field of initial differences modulo two which lift to histories invisible modulo 2^r forever. It is a lower bound for that count at order n+1. This concerns arithmetic precision.

**Theorem.** For every r≥7,

    floor(n/2^(r−4)) ≤ #{i:e_i≥r} ≤ floor(n/2^(r−4))+1.                       (1)

Moreover s+4 ≤ max e_i ≤ s+6. Thus even at odd primes, where the exact line is proved, *no fixed precision* can certify it from the ordinary stack by reducing the number of surviving input directions to one. For example, as soon as n≥2^(r−3) at least two survive even the entire history. The single extra direction allowed by (1) has an exact test in (2). This separates the compulsory losses of the host from the remaining rational obstruction.

Use the interior read B, the primitive v of RESIDUAL, and let u_k be the valuation of the difference of bins k and k−1 of Bv for 1≤k<n, using the final bin itself for k=n. Infinite valuations are allowed. For j≥6 set

    t_k=v₂(k),                 c_k=max(0,4+t_k−j),
    d_j=max(0, 6+b−j, max_{1≤k≤n}(6+b+t_k−u_k−j−c_k)).
    Σ_i max(e_i−j,0) = Σ_k c_k + d_j.                                        (2)

Successive differences give every high multiplicity. Only the slow section and cut data enter.

## 1. Separate the free direction

Take Λ and Λ₀ from [BOUNDARY](BOUNDARY.md), and project 2^j Λ into the group of fractional coordinates modulo the ordinary lattice Λ₀. Its log₂ size is the left side of (2). Fast inputs drop out already at j≥2. Use exterior and interior endpoint coordinates. On the exterior make the integral unit change of coordinates of [CUTS](CUTS.md), so the k-th exterior coordinate is the k-th cut of its reading divided by k.

First take the subgroup with interior parameter z in (1/32) times the ordinary interior lattice and integral value and slope. This requires 32z in ker P modulo four, P=BD−LB. It is sufficient because the slope gives the section U/32 up to an element of (1/32) times the primitive kernel line. That line has integral high outputs at this scaling. The remaining section of Λ adds one generator with interior parameter v/2^(6+b) and zero total value, up to unit scaling. This follows by the low cancellation in BOUNDARY §1.

For every j≥6 the first subgroup, after multiplication by 2^j and passage to fractional coordinates, is exactly the direct product of cyclic groups of orders 2^c_k in the exterior cut coordinates, with no interior contribution. For containment, every 32z as above satisfies B(32z) constant modulo two by RESIDUAL §2. Indeed the proof there gives LB(32z)=0 and eliminates every nonconstant prefix. Hence the nonfinal cut differences of Bz have valuation at least −4. The final cut is odd. Any integral total value is allowed and the exterior reading is this value minus Bz. This proves the upper inclusion. Only cuts divisible by eight can contribute.

## 2. Four local lifts give the reverse inclusion

For each cut k divisible by eight, 1≤k<n, take an integral vector x with the following digits at positions k−4,…,k+3 and zero elsewhere, truncating at n. Let y be in the normalized exterior basis of PRIMES with two entries equal to 2 and all others zero.

| n modulo 8 | x | positions of the two 2s in y |
|---|---|---|
| 1 | 21311000 | k−5, k−1 |
| 3 | 20033310 | k−5, k−1 |
| 5 | 03111002 | k−1, k+3 |
| 7 | 00011312 | k−1, k+3 |

Write A,T for the normalized exterior panels, so T=LA. The identities modulo four are

    Bx=Ay,          BDx=Ty,          Δ_l Bx = 2[l=k] for 8|l, 1≤l<n.        (3)

Here Δ_l takes a cut difference. In particular Px=0 modulo four. Use z=x/32 with integral total value zero, so the exterior reading is −Bx/32. On the contributing cuts the coefficient matrix after extracting each 2^(−c_l) is the identity modulo two, up to odd cut factors and signs. It is therefore invertible at two. Coordinates with c_l=0 vanish in the fractional quotient, giving the full product claimed above.

For clarity, (3) is a finite local check with a size reduction. The [verifier](tail.py) uses the exact panels of [PRIMES](PRIMES.md) §4. All inputs lie in [k−5,k+3]. Every local lookup is within four sites of its input, including the checkerboard correction. Outside [k−9,k+7] the output contributions are binomial polynomials of degree ≤6 on each side. These statements apply also to the divided slope. Moving the left wall by 32 sites while translating k and inputs, or moving the right wall by 32 without translating k, preserves the local data and the tail coefficients modulo four by the shift proof there. In particular the cut test is preserved because outside the local interval the first two equalities imply that the readings on the two tails are zero. Interior inputs have only rightward tails and exterior inputs only leftward tails.

More explicitly, when k≥56 remove 32 sites at the left. When n−k≥53 remove 32 at the right. The shorter gap then still has at least 21 sites, so the shortened outer interval beyond the local lookups contains at least seven consecutive sites. If (3) holds at the shorter size, vanishing of the tails there propagates by seventh differences. Cuts touching the local interval match with their immediate neighbors. The shifted cut labels are unchanged modulo eight. These reductions leave k≤48 and n−k≤52, hence n≤100. The code checks all odd n from 9 to 113. No extrapolation of a numerical rank sequence is involved.

## 3. The exact additional charge

After scaling by 2^j, the remaining generator has interior denominator exponent max(0,6+b−j) by primitivity. In exterior coordinate k its exponent is max(0,6+b+t_k−u_k−j). Modulo the product in §1 its order therefore has exponent exactly d_j. This proves (2). Since each j+c_k is max(j,4+t_k), each entry in the maximum defining d_j decreases by zero or one at a step. Subtract (2) at j=r−1 and r to obtain (1).

For the maximum bound, u_k≥b at every nonfinal cut. When b=1 this follows from Bv constant in residue. For n≡1 mod 8 use IMPULSE §§1–3. Its primitive vector agrees modulo 2^b with e₀+(n−1)x/4. Here B e₀ is constant modulo 2^b and Px is even, so Bx is constant in residue. Unit scaling preserves the assertion. Small sizes for which IMPULSE uses a direct section are checked in tail.py. The final cut has t_n=0. Since b≤s, (2) now gives zero at j=s+6. The lower bound follows from the cut 2^s in (1). Both endpoints are attained, for example n=25 and n=19 respectively.

The sharper bound permits a=s+6 in the *cutoff* of BOUNDARY. Its code conservatively retains the original working denominator to reproduce the coordinates of every fixture. The independent comparison in tail.py diagonalizes the whole slow map at value, reduced slope and one hot curvature coordinate. This calculation verifies (2) at selected sizes, independently of the symbolic product decomposition.
