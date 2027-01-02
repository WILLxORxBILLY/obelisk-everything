# A record of passage without a lap counter

For the canonical three-bank route, take **grades 9, 115, 143, 231, 36** on two consecutive visits to the same cross-section. The pair of frames determines both the initial signed projector among all 4,320 and the positive integer lap j, with no upper bound, given exact normalized readings. The observer needs order and adjacency. Four adjacent frames supplied in either temporal direction even recover which direction is forward. This measures circuit passages under a preparation promise. It gives no absolute time.

## Proof

Use the source and basis in [the construction](bridge.py). Write P = 16 times the unit-trace initial covariance. Its entries are integral. With d = 5043 = 3 · 41² and A = dU integral, the g reading is

    y_g(j) = tr(J_g A^j P (Aᵀ)^j) / (16 d^(2j)).

All the following small matrices and tests can be reproduced by [echo.py](echo.py), with [exact entries](data/echo.json). Work modulo m = 41². Let F be the first four columns of A, H the inverse of the top four rows of F followed by restriction to the first four coordinates (i.e. restrict first, then invert). Set D = HA, R = HAF. Direct multiplication gives

    HF = I₄,   A = FD,   AF = FR,   R invertible,   DDᵀ = 0  (mod m).

Consequently for every j ≥ 1 the scaled state is F X Fᵀ where X = R^(j−1) D P Dᵀ (Rᵀ)^(j−1) over this ring. Of the 4,320 values of D P Dᵀ, **none vanish mod 41**, only 4,296 distinct values survive mod 41, and **all 4,320 are distinct mod 1681**. These finite checks enumerate a signed native orbit from one commuting subgroup. The identity part disappears since DDᵀ = 0. There is no claim that the physical circuit performs modular arithmetic.

For each of the five grades put Q = Fᵀ J_g F. The ten scaled observations on adjacent laps pair X with the five Q and then the five Rᵀ Q R. On upper triangular entries of X, with off-diagonal coefficients doubled, this ten-by-ten system has determinant **20 mod 41**. Thus it is invertible mod 41 and mod 1681. At least one of the ten integer numerators is a unit mod 41 for every lap. Five instruments are minimal for this *linear inversion of an unrestricted symmetric four-by-four matrix in two frames*. Fewer could suffice on the restricted orbit.

Let h(y) be the largest exponent of 41 in the reduced denominators of the frame. We have h(yⱼ) ≤ 4j and h(yⱼ₊₁) ≤ 4j+4 with at least one equality. Therefore

    j = max(h(yⱼ), h(yⱼ₊₁) − 4) / 4.

Now scale each frame by its own known denominator 16 d^(2k), invert the ten-dimensional system mod 1681, undo the R congruence, then look up the unique initial projector. The two-frame maximum depth lies between 4j and 4j+4. Two disjoint adjacent pairs in a consecutive four-frame run have strictly increasing maxima. This proves the direction test. [Lean](Echo.lean) checks the depth and direction implications and injective propagation from the hypotheses. Python certifies the actual matrices, determinant, codebook and test decodes through lap 1024. The all-lap conclusion uses induction, independent of that test horizon.

## Bounded precision

The unbounded result spends unbounded information. One denominator alone needs at least 4j log₂41 bits, and d bounds the exact rational input length by O(j) per reading. Fixed-size modular matrix powering takes O(log j) constant-size multiplications once j is known. Integer scaling and reduction still pay for those O(j)-bit operands. Storage for the direct 4,320 × 10 residue dictionary is at most 475,200 packed data bits at 11 bits per residue plus indices and lookup overhead. Any fixed finite output alphabet over a fixed number of frames eventually aliases. A bounded ten-dimensional output also has no uniform positive separation for infinitely many distinguishable pairs.

For j = 1 through 32 the [grid certificate](data/finite.json) covers all 138,240 ordered possibilities. Floor each coordinate after multiplying by 262,144. The minimum integer infinity-norm distance is **12,342**. A nearest-neighbour search proposes a witness. The independent integer check partitions the first three coordinates into cells of width 12,342 and exhausts every same or neighbouring cell pair. No closer pair can escape. Real minimum distance exceeds 12,341/262,144. Thus nearest exact template decoding tolerates total per-reading error up to 6,170/262,144 (about 0.02354). An ideal six-bit midpoint ADC over [−1,1] spends 0.015625 of this allowance. Include drift, normalization, and imperfect wiring in the same error budget. This is a dimensionless deterministic bound, not a laboratory noise measurement.

Uniform saturating b-bit bins indexed by min(2ᵇ−1, floor((1+y)2^(b−1))) give [these exact counts](data/adc.json).

| Bits per scalar | Distinct records |
|---:|---:|
| 2 | 53,473 |
| 3 | 137,242 |
| 4 | 138,239 |
| 5 | 138,240 |

Four bits fail only on zero-based IDs 124162 and 127222, indexing (j−1)·4320 + source. Swift Core on this sole unresolved fibre selects the fifth bit of the second channel of the first frame, grade 115. Native derive and reversed controls check the repair. Integer re-enumeration confirms the **41-bit** record. The one extra bit is minimal relative to retaining these 40 unchanged. This construction presumes the first frame is identified. It has no claimed positive margin around bin thresholds. The counting lower bound for a general code is 18 bits. A direct packed template list for this code uses 708,480 bytes excluding indexes. Brute lookup costs up to 138,240 comparisons.

## The counterexample that limits the claim

If arbitrary real pure preparations are allowed, choose any v and launch Uv instead. Frames j,j+1 then equal the frames j+1,j+2 from v, including arbitrarily many following frames. Unknown initial energy can absorb uniform loss. Therefore even pure states and perfect normalized observations do not force an epoch. The discrete preparation family, fixed route, stable normalization and honest adjacent observations matter. A second device can replay the same values. Neither an authenticated bearer nor a historical launch follows from equality of readings.
