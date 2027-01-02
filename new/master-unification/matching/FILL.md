# Complementary sectors with finite leakage

This lemma removes the non-effective equality step in [Master X](../stability/POWER.md). Use [the contact contract](COEFFICIENT.md), with f≥b. Take complementary eights P,Q and P′,Q′. Suppose both tr[(I−P′)Ψ(P)] and tr[(I−Q′)Ψ(Q)] are at most t² with 0≤t≤2⁻¹⁵.

**Two conclusions.** First f≤b+4t. Second every rank-six R≤P has P′Ψ(R)P′≥P′/100, and likewise for Q. We require the second conclusion only on six-dimensional inputs. This permits deletion of two ranks in a single fidelity test, avoiding any estimate on the variation among individual rays.

## Round the label blocks

Set W=U†(I⊗P′)U and let Wⱼ be its average diagonal block in group j. Put Aⱼ=1[Wⱼ≥1/2], Z their repeated block sum. Write Xⱼ=Fⱼ(P), Yⱼ=Fⱼ(Q). The mean over j of tr[(I−Wⱼ)Xⱼ] and that of tr[WⱼYⱼ] are each at most t². Rounding costs

    tr[(I−Aⱼ)Xⱼ], tr[Aⱼ Yⱼ] ≤ 4t².

In each Wⱼ eigenline its summed loss is at least the distance to the nearest bit times the corresponding diagonal of Xⱼ+Yⱼ≥mI. Hence

    ‖W−Z‖₂² = 8 Σⱼ tr min(Wⱼ,I−Wⱼ) ≤ 32t²/m < 49t²    (t>0).

At zero all errors vanish. Integral ranks imply rank Z=128. On Aⱼ, the compression of Xⱼ is at least m−4t². Each Aⱼ has rank at least seven by trace eight and norm at most 5/4 for Xⱼ. If ranks are seven and nine, measure membership in the smaller range on Xⱼ/8 for both groups. The larger image misses at least two dimensions in the following trace sense. Its eighth and ninth eigenvalues are at least m−4t² by the compression bound, so any rank-seven projection misses at least twice this amount. Thus

    f ≤ √(1−(m−4t²)/4)+t ≤ 1−m/8−m²/128+2t < b.

Here √(1−x)≤1−x/2−x²/8 for 0≤x≤1. Consequently both ranks are eight.

## Bound the loss and align the pass

Order the principal cosines of A₀,A₁ as s=s₁≤⋯≤s₈. Project optimal purifications of Xⱼ/8 onto Aⱼ. Each tail has length at most t/√2. In principal coordinates the cross Gram is diagonal with entries sᵢ. The absolute contribution of a row is bounded by its cosine times the mean of the two squared row norms. The mean is at least (m−4t²)/8, the total at most one. Monotonicity under D therefore gives

    b ≤ f ≤ 1−[(m−4t²)/8] Σᵢ(1−sᵢ)+√2 t,
    Σᵢ(1−sᵢ) ≤ 1−c+16t,     s≥c−16t.

For the last inequality use (8√2+4t)/(m−4t²)≤16. With N the incident clean projection, [the miss triangle](COEFFICIENT.md#3-the-price-of-a-missing-direction) gives √e(Z)≤√(1−h)+7t/4. Order the groups so a₀≥a₁ where aⱼ=‖Aⱼ e‖². Write λ=a₀−a₁ and d=2h−1. Then e(Z)=(1−λ)/2. The difference of two equal-rank projections has largest eigenvalue d₁=√(1−s²) by the principal-plane decomposition. Thus

    d−3t ≤ λ ≤ d₁,      s ≤ 2√e(Z)√(1−e(Z)) ≤ c+4t.

The function 2x√(1−x²) has slope between 0 and 2 here. Charging only this smallest cosine in the fidelity inequality gives **f≤b+4t**. These bounds remain linear at h=1. Also d₁≤d+10t by s≥c−16t and c≤√15/8, d≥7/8 (rationalize if d₁>d). The second largest positive eigenvalue is at most √(40t), since 1−s₂≤20t.

Let Π be the first principal plane. On its complement the positive spectrum is at most √(40t). Since ⟨e,(A₀−A₁)e⟩=λ and d₁−√(40t)≥4/5,

    ‖(I−Π)e‖² ≤ (d₁−λ)/(4/5) ≤ 17t.

Let W₊ and W₋ be the pullbacks through U of the pass ray times P′ and Q′ respectively. Let D₀ be the eight copies in group zero of the normalized A₀e. In tr(W₊ N) replace N by ZNZ at cost at most 2√8·7t≤40t. Indeed ‖(I−Z)W₊‖₂≤7t, and one can telescope in Hilbert–Schmidt inner products. Use I−Z similarly on W₋. Since ZNZ≤a₀D₀+a₁(I−D₀) and (I−Z)N(I−Z)≤(1−a₁)I,

    16h ≤ 8(1+λ)−λ tr[W₊(I−D₀)]+80t.

Thus tr[W₊(I−D₀)]≤200t using λ≥4/5 and λ≤d+10t. Let R₀ be the eight copies of the first principal line in A₀ in group zero. The squared distance of that normalized A₀e to the line is at most 17t/a₀≤22t. Every unit w in W₊ therefore has ‖(I−R₀)w‖≤√(200t)+√(22t)≤20√t.

## Delete two ranks

For R≤P of rank six, let Hⱼ=Fⱼ(P−R), of trace two. On H₁/2 the miss of A₁ is at most 2t². On H₀/2 it is at most (√(1−b²)+√2 t)² by binary root fidelity at least b. To see this, represent each binary distribution by the positive unit vector of its square roots. Their angular separation is at most arccos b. The sine of the first angle is bounded by the sine of the second plus √(1−b²).

Let x be the weight of H₀ on the first line of A₀. Projecting √H₀ onto A₀ costs at most 2t in Hilbert–Schmidt length. In principal coordinates the squared length outside A₁ of the projected matrix is at least (1−s²)x. Therefore

    √((1−s²)x) ≤ √(2(1−b²))+4t ≤ √(m(1−c)/2)+4t,
    x ≤ m/2+20t.

For the last bound, the squared numerator is at most m(1−c)/2+6t, and 1−s²≥1−c²−5t≥7/10. Subtract from the X₀ compression. Every line in R₀ has weight at least m/2−20t−4t²≥.37 under T=diagᵢ Fⱼ₍ᵢ₎(R), whose operator norm is at most 5/4. More precisely R₀TR₀ is scalar there because the group blocks coincide. For every unit w in W₊,

    ‖√T w‖ ≥ √.37 √(1−400t) − √(5/4) 20√t ≥ .4.

The last bound also follows from √.37≥.60, √(1−400t)≥.99, √(5/4)≤1.12 and √t≤1/180. Keeping this pass block alone and dividing by 16 proves the claimed 1/100. Apply the same argument with Q,Q′ first, rounding its own group blocks. No common optimal basis across time has been assumed.
