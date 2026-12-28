# Round 9 check: the reach-monotonicity proof, read line by line

Setting as in the paste: A at the origin, t = depth, C = {t ≥ |u|} (the vector cone into K, self-dual since it is the 45° Lorentz cone), K = C ∩ {t ≤ 1}, D = fan(p) a closed convex cone containing C, R = |p − A| < √2, E = D ∩ ball(R), H = conv(K ∪ E).

## Supporting-plane inequality (2): for x ∈ ∂H ∖ C with supporting n·z ≤ h touching at x, h x − |x|² n ∈ C

- h ≥ 0 since 0 = A ∈ K ⊆ H. **h = 0:** n·c ≤ 0 on K, hence on C by scaling; −n ∈ C by self-duality; the vector is −|x|² n ∈ C. ✓
- **h > 0.** The face F = {z ∈ H : n·z = h} is the hull of the contact sets of K and E. An E-contact f has |f| = R (else scale it up inside D ∩ ball, increasing n·z). The E-contact set is convex and lies on the sphere of radius R, so it is a single point f. If there were no E-contact, x ∈ K ⊆ C. ✓
- (3): f_ε = R (f + εc)/|f + εc| ∈ E for c ∈ C, ε ≥ 0 (D is a convex cone ⊇ C). One-sided derivative of n·f_ε at 0 is n·c − h (f·c)/R² ≤ 0, i.e. (hf − R²n)·c ≥ 0 for all c ∈ C; self-duality gives W_f ∈ C. ✓
- K-contacts for h > 0 and non-vertical n: the unique rim point b in the direction of the horizontal part of n (a linear functional on the rim circle has a unique maximum unless constant). Vertical n: contacts are the base disc (and, if R ≥ 1, the point (0,0,R) ∈ C), all in C, so no outside x. Side generators give h = 0. ✓ Normalization n = (1, 0, m), b = (1, 0, 1), h = 1 + m, with m > −1 from h > 0 and m < 1 because m ≥ 1 puts n/|n| in C and then the E-maximizer R n/|n| ∈ C. ✓
- (4): W_f·b ≥ 0 gives h (f·b) ≥ R² h, so f·b ≥ R² and L = 2 + R² − 2 f·b ≤ 2 − R² < 2. ✓
- Expansion: with |x|² = 2(1−λ) + λR² − λ(1−λ)L one gets h x − |x|² n − λW_f = (1−λ)[h b − (2 − λL) n] = (1−λ) V with V = (m − 1 + λL, 0, 1 − m + mλL). ✓ (also checked numerically to 1e-15, `check_round_9.py` (a))
- V ∈ C: V_t ± V_1 = λL(1+m) ≥ 0 and (1−m)(2−λL) ≥ 0. ✓ Convex combination of two points of C is in C. ✓

Numerical check of (2) itself on the teardrop fan (`check_round_9.py` (b)): 330, 150, 1345 and 940 outside face points at four cells, no failure.

## Turning toward the cone

- ẋ = |x|² c − (x·c) x preserves |x| (x·ẋ = 0) and stays in span(x₀, c), moving the direction through d₂ + τc, τ ≥ 0, toward c; it reaches d = αd₂ + βc with α > 0 at finite τ = β/α (d is outside C, so d ∦ c). ✓
- At an outside boundary point with outward normal n: n·ẋ = −(h x − |x|² n)·c ≤ 0 by (2) and self-duality. ✓
- Intermediate directions stay outside C: if d₂ + τc ∈ C then d₂ + τ′c ∈ C for τ′ ≥ τ (C + C ⊆ C), so d would be in C. ✓
- Invariance: for a closed convex set and a locally Lipschitz field that is sub-tangential (n·ẋ ≤ 0 for every outward normal) at every boundary point the trajectory can meet, trajectories starting inside stay inside (Nagumo's viability theorem; the paste's Grönwall sketch is the standard proof). All boundary points met are outside C, where (2) holds. ✓
- Conclusion: r d₂ ∈ H ⇒ r d ∈ H ⇒ reach(d) ≥ reach(d₂). ✓

## Transfer to the repo's V(p) = conv(K ∪ Sec(p))

The paste's E is not floor-clipped; the repo's Sec(p) = E ∩ slab is. For R < √2 every point of E below the floor (depth > 1, distance < √2) has horizontal radius < 1 < depth, so it lies in C. Any point of H outside C is (1−λ)k + λe with k ∈ K, e ∈ E (two convex sets), and e ∉ C (else the point is in C), so e is above the floor and the point lies in V(p). Hence H ∖ C ⊆ V(p) ⊆ H and reaches along outside directions agree. (`check_round_9.py` (c))

## What is now established

For cells nearer than the rim (s_p < √2), with d₂ = dir(q) for q ∈ V(p) and d ∈ fan(q) outside C: reach_V(d) ≥ reach_V(d₂) ≥ s_q, so A + s_q d ∈ V(p); fan(q) directions inside C contribute only points of K. Hence Sec(q) ⊆ V(p), V(q) ⊆ V(p): **V is hereditary**. For s_p ≥ √2, V = Sec, `Sec_hereditary`. With round 5's minimality and the hand-checked Properties 1 and 2, **V = conv(K ∪ Sec) is the smallest hereditary union rule satisfying both the straight-pull and the A-frame properties.** Prose proof, external plus desk-checked; not Lean; not reviewed by starscream.

The "attainment qualification" concerns cells above the apex, which TC-020 excludes (cells lie in the slab below A); not applicable.
