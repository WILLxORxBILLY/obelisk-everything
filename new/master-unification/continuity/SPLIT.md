# Where the coherence went, and how much can be recovered

[Two-port proof](BRIDGE.md) · [Independent resets](TRANSFER.md) · [Unitary gauge case](intake/LEAKAGE.md) · [Native bank](data/Sectors.obl) · [Compression](data/Compress.obl) · [Checks](split.py)

## A larger target at the very same cuts

Take the [matched service](TRANSFER.md) with n odd, n≥3. Permit all middle grades b in {0,96}ⁿ independently. Keep the same exterior identities, eight matched settings, two private masks and paired work layouts. Call this the **wide score**. The **narrow score** accepts just b=0 or b=ā. If measuring the whole terminal Bell label of the audit in the D′ J_b C frame, both scores are available by classical membership. A yes/no measurement of one subspace alone does not supply the other. A terminal local label measurement suffices since every Bell vector is a product in wire order.

Write Fw for the sum of permitted path weights and pw for wide acceptance. Then

    Fw ≤ pw ≤ Fw + 7(1−Fw)/8.

Indeed the [local obstruction](BRIDGE.md) was already computed modulo 96. A bad middle alone still fails every row. A bad exterior still loses a row at one local wire. The one-hit lower example and the [entire setting-exclusion bound](EXCLUSION.md) apply unchanged. This is where the forced native four-case comparison matters. Two independent eight-way searches would pay for many unnecessary paired settings.

At Fw=1 let Aᵢ denote the local A=J₉₆, s the n eigenvalue signs, P_s their joint projections. Ingress is clean. The middle is an isometry controlled by s, since products of the Aᵢ span precisely the P_s by Fourier inversion. Delivery acts as identity on data tensored with an isometry on the span of reached memory vectors by nonnegative loss, just as for the two-dimensional plane. Thus the matched advance on every physical vector ψ is

    ψ ↦ Σ_s P_s ψ ⊗ e_s,                         ‖e_s‖=1.

Every such family occurs. Narrow F=1 further requires e_s constant on each level of ∏sᵢ. This is exactly Fourier support on the empty and full subsets. Distinct hidden labels can violate that requirement even when they do no damage to the encoded logical state.

## Deriving the missing read

In the [original charts](../reference/READER.md) the issued turn from h=produce(1,2) interchanges the two active axes up to sign. Write B=J₃ A, Y=iAB, L=A^⊗n. Label the commuting gauge signs of Gᵢ=L Aᵢ by τᵢ=sᵢ∏sⱼ. Each even sign vector τ indexes the pair s=τ,−τ of energies +,−. Put

    N=2^(n−1),    γτ=⟨e_{−τ},e_τ⟩,     φ=mean γτ,     μ=|φ|,     q=mean |γτ|².

The letter N here counts sectors. These means come from equal ranks on Ωₙ(P). Products of even numbers of Aᵢ commute with every logical word j(J)=J^⊗n. Each τ block has the same dimension and the logical matrix algebra acts there by copies of its defining representation. Hence the masked input, also with an entangled logical reference, is uniform over τ with the same logical state and a maximally mixed remaining multiplicity. In each block the energy off-diagonal acquires the factor γτ. There is no assumption of a stochastic error during the advance.

For the two real panels keep the actual paired local outputs Cᵢ=(A⊗A+B⊗B)/2 and Hᵢ=−J₃⊗J₃, including the flag when Cᵢ vanishes. The two registers in a pair require independent matched preparations and advances. For each nonempty subset F consider the product of Hᵢ there and 2Cᵢ elsewhere. The algorithm asks which of these reads together with the Gram gain force the target, the mean squared distinguishability of energy in the purifying memory conditional on τ.

[split.py](split.py) takes the native comparison tables and constructs the first odd case on the active factors, A=Z and B=X in Pauli notation. It contracts all 27 strings on each panel, using (u,v)=(3,4)/5 and its quarter, for each of the 625 assignments γτ∈{0,±1,±i}. These are lawful continuations by the dilation below. The target comes from the overlaps independently. In [Sectors.obl](data/Sectors.obl) gain is 4+4 Re φ, bins and escape are scaled by 16. The Rust reader returns free on cleanliness at gain 4 and coverage by the eight entries. Every single deletion fails. In particular dropping the full flag leaves cases 0 and 468 (all zero versus all i) indistinguishable. Dropping the sum of proper bins in the [compressed record](data/Compress.obl) leaves cases 0 and 7 with escape 16 and 8. [All least pairs](logs/split.log) use zero-based lexicographic case order. The three compressed entries cover and each is necessary in that menu. The search and arithmetic contraction are host work. The native algorithm decides force and cover on the emitted banks. The following argument extends the repairs beyond that finite calculation.

## Exact two-part law

For T=u²+v²>0 let c=(R₀+R₁−T)/T as in the [two-panel inverse](TRANSFER.md). Define

    Kᵢ = mean product of the n flags on the advanced pair in panel i,
    H = 2T−S₀−S₁−K₀−K₁,
    Z = Π(2Cᵢ+Hᵢ) − Π 2Cᵢ − Π Hᵢ,       Z* = E₀ Z + E₁ Z.

Here E₀,E₁ average the respective advanced pairs. The unsubscripted H is a scalar, distinct from the local flag. Then

    c = Re φ,                (K₀+K₁)/T = (Im φ)²,
    H/T = 1−μ² = I + E,
    I = Z*/T = q−μ²,         E = (H−Z*)/T = mean (1−|γτ|²).

I measures dispersion still indexed by the retained signs. E is the mean squared trace distance between the two pure energy records at fixed τ. The bound concerns the whole purified complement with the sign sector given. Observing only a fragment or forgetting τ can reduce distinguishability. For example exchanging orthogonal tags on half the sectors gives E=1 and identical unconditional tag distributions.

**Proof.** In sector τ the B coordinate changes from v to v Re γτ, and the imaginary coordinate from zero to ±v Im γτ. On the second panel replace v by u. For products of 2C on all sites only the all-A and all-B strings survive. Any mixed string of A with B or Y flips a nonempty proper subset of the s bits, taking the state out of that τ block. Thus the [Gram identities](TRANSFER.md) hold with γ replaced by φ, including the full flag. On a nonempty proper F only the all-B choice on its complement survives. The resulting one-copy operator equals

    i^|F| χ_F(τ) L^|F| j(B),      χ_F(τ)=Π_{i∈F} τᵢ.

It reads the real component for even |F| and the imaginary component for odd |F| up to sign. The two independent copies square that Fourier coefficient, and the two panels contribute v²+u². Each character on even signs has exactly two representatives, F and its complement, of opposite parity. Removing empty and full deletes both constant coefficients. Parseval gives Z*/T=q−μ² even for arbitrary disk-valued overlaps. Diagonalizing a difference of two rank-one projectors gives 1−|γτ|² as the squared trace distance. This proves the split.

**Sharpness.** The entire triangle I,E≥0, I+E≤1 occurs. Take γτ=√(1−I−E) ± i√I with equal counts of each sign and rotate all by any common phase. For each τ choose e_τ=|0⟩ and e_{−τ}=conj(γτ)|0⟩+√E |1⟩. Two complex memory dimensions suffice, one iff all overlaps are unimodular. A conditional unitary, deterministic sector dispersion and a perfect external record are illustrated by constant i, balanced ±i and constant 0. All have identical five original Gram scalars and perfect wide acceptance. The additional summaries separate all three. Individual Bell labels or the narrow score may already differ. At T=0 all these active differences disappear.

No extra layout or prepared imaginary axis is used. The streaming cost, sampling ceiling and instrument assumptions are in [Parity leakage](intake/LEAKAGE.md). Processing one trial costs O(n²) direct bit work even though there are exponentially many Fourier coefficients. The exact-mean law gives no polynomial sample guarantee. A choice of all individual bins requires every bin at every odd n, by using a nonconstant sign character or i times that character versus zero, and the two corresponding constants for the empty and full choices. This minimality does not extend to arbitrary real encodings of a record.

## What the summaries buy operationally

Use logical entanglement fidelity on the maximally entangled logical input. Optimize over all postchannels, knowing the actual device, with no access to its purifying environment. If the gauge has already been discarded the optimum is Fdrop=(1+μ)/2. With the gauge it is

    Fkeep = (1 + mean |γτ|)/2.

Indeed the retained output is block diagonal, so the recovery restricts to a channel in each orthogonal sector, with unused independent multiplicity. One may read Gᵢ without measuring the energy. Rotate away the phase of the coherence, then each sector is a mixture of identity and L with weights (1±|γτ|)/2. For any postchannel with logical Kraus operators K, the sum of entanglement fidelities for those two errors is at most one. Apply Bessel's inequality to I,L in normalized trace and sum over K, using Σ K†K=I. Thus the larger weight is optimal, attained by phase correction. Without the gauge the identical argument uses φ. Exact recovery with the sector is equivalent to E=0. Exact recovery after discarding it requires both E=0 and I=0. The phases themselves may be unknown even when these optima are certified. The conditional operation is a supplied resource and arbitrary phases can require a table of N entries.

**Sharp inverse from just the summaries.** Put Q=Nq, R=Nμ, k=⌊Q⌋ and

    Lmin = max{R, k+√(Q−k), √max(0,2Q−R²)}.

Then all and only the following optimal device fidelities are compatible with the exact two-panel summaries and perfect wide acceptance, ignoring finer audit labels.

    (1+Lmin/N)/2 ≤ Fkeep ≤ (1+√q)/2.

For example N=4, μ=0, q=1/2 gives the exact interval [3/4,(1+1/√2)/2]. The tuples (1,−1,0,0) and (1,1,−1,−1)/√2 attain opposite ends with identical summaries. Discarding the gauge gives 1/2.

**Proof.** Let rᵢ=|γᵢ|, l=Σrᵢ. To obtain resultant length R we need l≥R and max rᵢ≤(l+R)/2. These suffice by the polygon inequality with closing edge R. For completeness, lengths of the resultant of the first j vectors fill an interval by connectedness of the angle torus. Appending a segment of length t increases the upper endpoint by t and makes the lower endpoint the distance of t from that interval. Induction gives max(0,2 max rᵢ−l). One final rotation realizes the required φ, including its measured real component.

For fixed l≥R cap every length at m=min(1,(l+R)/2). The minimum Σrᵢ² is l²/N by equalization, feasible for l≤N since N≥2. The maximum packs entries to the cap and then one residual. Moving mass from a smaller positive entry to a larger unsaturated entry increases the sum of squares. The feasible simplex with caps is convex, so every intermediate square sum is attained. With cap 1 the maximum is ⌊l⌋+(l−⌊l⌋)². Requiring this to be at least Q is equivalent to l≥k+√(Q−k). With only cap (l+R)/2 the maximum is (l²+R²)/2 since at most two entries suffice, also when l=0. With both caps the smaller of these maxima is the exact maximum because the constraints are nested. Requiring both gives the other radical. Finally l≤√(NQ) is necessary by the minimum square sum and is attainable at equality since R≤√(NQ). This proves both endpoints and the interval. Use the earlier two-dimensional dilation with √(1−|γτ|²) in place of √E separately for each τ. The theorem gives an interval of device optima, not a universal correction determined by the summaries.

## A sharp scaling obstruction under approximate acceptance

With M=2ⁿ=2N sign strings and defect δw=1−Fw, the telescope in [Transfer](TRANSFER.md) gives distance at most

    min(1, 2√((2+M) r δw))

to a fixed controlled isometry on inputs of rank ratio r. Indeed replace the middle projection by the wide one. The sum of squared norms of unrestricted delivery errors on the M signed combinations is M times the loss d by Walsh orthogonality. Restricting each to its own column block only decreases it. Thus the three terms cost √a+√b+√(Md) before normalization, then at most twice that. Drift adds as before. For Z each advanced pair contributes an uncertainty at most 4(3ⁿ−2ⁿ−1) times its one-copy distance, by trace distance and the product bound. Only use the inverse on compatible ideal moments. This estimate loses an exponential factor for the wide test.

**That loss of uniformity is necessary even with both Gram panels.** On a clean ingress have the middle coherently write τ to orthogonal apparatus labels, without writing the energy. Its expansion uses only even A products. It preserves every encoded state on the data. At delivery, conditional on tag τ apply a spectator flip X only on the matching data sector Π_τ, otherwise identity. Use X=j(J₆), which commutes with both active axes and anticommutes with the spectator j(J₅₄) in both charts by the [native basis](../reference/READER.md). X is traceless within each sector. The partial normalized trace of delivery on each memory tag is therefore 1−1/N. Consequently

    Fw=(1−1/N)²,       1−pw ≤ 2/N−1/N².

In fact the exact rejection is

    1−pw = 1/N + (N−1)/(4N²).

To see this, expand each Π_τ in its N even A products. Each coefficient has magnitude 1/N. For a fixed tag, the identity coefficient of delivery is 1−1/N. The N grades translated by X have weight 1/N² each and always fail since no original turn takes 6 or 6+96 to 0 or 96. The N−1 remaining nonconstant A products have the same individual weight, and fail exactly when the right turn hits 96, two of eight settings in either table. The squared coefficient operators are scalar on the tag memory, so summing over the middle is legitimate. [Exact checks](logs/split.log) sum the path counts through n=9.

For every odd n≥5 even the rejection **number** can be matched exactly by a service with identity work action. With probability 8(1−pw) take a one-hit ingress fault and undo it at the middle. Otherwise do nothing. This service has the same active Gram data and overall wide score. One can also match each row's mean over masks by assigning a different fault mass to each row equal to that row's conditional rejection. These masses sum to 8(1−pw)≤1. This claim does not condition on individual mask labels.

In work mode the tag **always** matches. The spectator flips with certainty. A real logical common +1 eigenstate of A and J₅₄ gives T=1 and an orthogonal delivered spectator, at distance one from every s-controlled comparison law, since all such laws preserve that spectator. Such an eigenstate exists by commutation and zero traces of the two words and their product. All active C,H paired statistics on both panels are identical to those of perfect transmission because X commutes with the local active reads and the tag has no effect on the masked state. This assertion excludes extra spectator outcomes, full audit labels and the narrow score. Thus a factor of order √N is necessary in a square-root bound with fixed r, even at arbitrarily small wide rejection. The narrow audit excludes this detour by disallowing the tag. No independence or calibration premise has been violated.

The original narrow certificate, the wide decomposition and the [shared-sign impossibility](TRANSFER.md#absolute-boundary-under-correlated-substitutions) answer three different questions. A device that passes the narrow test perfectly cannot hide internal dispersion. Permitting arbitrary sign sectors makes the split measurable at exact acceptance and sacrifices uniform approximation. Correlated repetitions can defeat even perfect narrow acceptance when inferring the single-use marginal from real paired data.

## Repair by a blank intervention

The preceding collision suggests asking the same terminal question with **both ports left untouched**. Keep a private Bell input and its isolated reference. Do not disclose the audit role. In the [E](data/BlankE.obl) and [U](data/BlankU.obl) banks the two active comparisons leave 0 and 6 inseparable. The native cover and all deletions on the 256 labels give the same seven sufficient comparisons in both charts,

    1, 6, 8, 16, 32, 64, 128.

These span the annihilator of 96. A fixed binary linear test for membership in {0,96} must have kernel contained in that two-element set, hence rank at least seven. Equivalently, on a Bell word the signs of conjugation by each real word give the tested characters. A full Bell measurement can just coarsen its labels. This cost counts fixed linear questions per wire. An arbitrary subspace projection can return a single bit.

**Theorem.** Let p₀ be wide acceptance on that blank setting at the matched initialization. In normalized Hilbert–Schmidt norm the whole work isometry is within √(2(1−p₀)) of a single s-controlled isometry. Hence the input trace-distance penalty is at most √(2r(1−p₀)), including a reference. The constant in the squared Hilbert–Schmidt estimate is optimal.

**Proof.** Write Z for the work isometry. Its orthogonal projection on the wide word space is Σ_s P_s⊗h_s, where h_s is the mean of the memory-valued diagonal entries of Z in that block. Thus ‖h_s‖≤1. Bell acceptance is precisely mean ‖h_s‖². The closest controlled isometry normalizes each h_s, with any unit choice at zero. Its squared distance is 2(1−mean ‖h_s‖) ≤ 2(1−p₀), with equality when each norm is zero or one. A controlled traceless spectator flip on any subset of blocks realizes this equality. Purification gives the rank-ratio claim. In the tag example p₀=0 at every n.

Use this bound for transfer to the Gram summaries and retain the original eight settings for the exposed cuts. The blank by itself accepts a bypass undone before the read. It establishes no location at an earlier cut. Conversely the aligned tag family proves that zero extra settings cannot give a dimension-independent vanishing error guarantee from **just** the wide pass rate and active summaries, for certification against the perfect-passing case by a tolerance on rejection. One extra setting suffices in this augmentation model. It uses neither masks nor positive turns, and costs a fresh matched Bell trial per sample. It does not remove the need to bound source drift, mask exposure or repeated-use correlations. The joint proof is conditional on the specified initialized process, including that a purported blank is physically the ordinary work path.
