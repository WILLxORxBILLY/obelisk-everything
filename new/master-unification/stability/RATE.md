# A quantitative rate at the coherent threshold

[Native rank bank](data/Ranks.obl) · [Sharp boundary and slow modes](sharp/README.md) · [Calculator](rate.py) · [Confidence region](calibration/README.md) · [Private control](GUARD.md)

## 1. What is forced

Use [IX's contact cut](../returning/COHERENT.md). Visible dimension d=2n, here 16. Complete participating hidden memory E has dimension ≤d. With the feedback route disabled, the visible success probability after tracial visible input and one fixed joint unitary U is at least h>1−1/d on some hidden state. Visible pass φ is rank one. A pure hidden input e does at least as well by linearity. The success projection has rank dim E and the incident density has norm at most 1/d, forcing dim E=d.

Each performed service call uses a fresh uniform visible label i, with n labels of each type j=0,1. The tag σ_j is independent of incoming memory and reference conditional on i. A single CPTP processor D consumes memory and tag, returning only E. Write F_j(X)=D(X⊗σ_j). Require

    ‖F_j(I)−I‖∞ ≤ ε,   0 ≤ ε < 1/(n−1),   0 ≤ f ≤ ‖√σ₀ √σ₁‖₁.

I is unnormalized. Take n≥3. The root fidelity bound can hold for unknown mixed tags. Define

    m=1−ε,   M=1+ε,   c=2√(h(1−h)),   b=1−m(1−c)/n,   μ=n(f−b).

**Assume μ>0.** Compute the following finite recursion.

    B_k = [1−(k−1)ε] (√(min(k,n−k)/d) − √(1−h))² / 2     (1≤k<n)
    B_n = min{ [1−(n−1)ε]/4, μ²/8 }
    w_n = 1
    w_k = w_{k+1} + (B_n + k ε w_{k+1}) / B_k             (k=n−1,…,1)
    C = Σ_{k=1}^n w_k,     γ = B_n / C,     A = C / w₁.

The actual hidden update is Ψ(X)=tr_S U [diag_i F_{j(i)}(X)] U† / d. For any prescribed sequence obeying these bounds, the trace distance between two hidden inputs falls by a factor at most A(1−γ)^t after t completed contacts. Half diamond distance to replacement by the output for a fixed comparison input is at most

    min{1, d A (1−γ)^t} ≤ min{1, d A exp(−γt)}.

For a fixed device use its unique stationary state as comparison input. It may be biased. Thus ⌈log(d A/η)/γ⌉ calls suffice at error η. The recursion costs O(d) scalar operations. The [calculator](rate.py) rounds in the direction of a proof.

For fixed h and ε, C has a finite positive limit at the threshold. The exponent has order (f−b)² and the [two-plane construction](sharp/README.md#3-the-exact-slow-mode) proves this power cannot improve. At h=1, ε=0, d=16 the guaranteed γ is asymptotic to (f−7/8)² while a surviving mode can have gap asymptotic to 4(f−7/8)². No optimal constant is claimed. The [larger-defect theorem](sharp/README.md) handles the additional rank regimes in dimension sixteen.

## 2. What is supplied and what the native collision means

The [December register](../native/README.md) and [§4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1190) separate force on a bank from the physical instrument. Use [VIII's sensor](../reset/SENSOR.md). The cases are its sixteen terminal labels in binary order. A candidate return asks one nonzero comparison of those four signs. The target distinguishes the last k labels. [Native execution](native.py) finds that only rank eight is exactly recoverable, at mask 8. Adjacent failed covers expose pairs (8,9) and (0,7). For the selected groups now allow every subset of size k and every Boolean decoder of the bit. The [census](data/ranks.json) counts disagreements with the returned column. Each decoder has weight 0,n or d, giving minimum loss

    D_k = min(k, |n−k|, d−k).

Nearest constant or nearest complete group attains it. This uses all four corners of the [corrected IX rank test](../returning/COHERENT.md#3-two-pure-tags-exact-solution). Zero loss at n selects the only cut needing a tag test. Below we extend the miss count to fractional readings and arbitrary rotating hidden subspaces.

The signed representation, Lüders reads, actual execution, cap, tracial score procedure, grouping and isolation are supplied. Earlier signs can carry history. Count every continuing return inside E or isolate it before acquiring the suffix. The same U must operate in calibration and service. No persistent tag, old clock, measurement register or routing copy may re-enter elsewhere. We trace out the old visible output. Conditioning a future service on an external transcript is another experiment.

## 3. Derive losses for moving cuts

For rank k hidden projections P,Q at input and output define

    ℓ=tr[(I−Q)Ψ(P)],       r=tr[Q Ψ(I−P)].

The difference satisfies |r−ℓ|≤k ε since mI≤Ψ(I)≤MI. We prove ℓ≥B_k for k<n and ℓ+r≥B_n for k=n.

### 3.1. Transfer the miss count

Set W=U†(I⊗Q)U, R=U†(|φ⟩⟨φ|⊗I)U, N=I⊗|e⟩⟨e|. R commutes with W and RW has rank k. Let W_j be the average over the n diagonal label blocks of W in group j, a positive contraction. Let L_j be its top k projection, breaking ties arbitrarily, and L the repeated block diagonal. Put

    a = tr[(I−W)L]/d = tr[W(I−L)]/d,
    A_j=F_j(P),      B′_j=F_j(I−P).

Then ℓ=mean_j tr[(I−W_j)A_j] and r=mean_j tr[W_j B′_j]. Since tr A_j=k and A_j≤MI, the cheapest allocation to I−W_j fills the k−1 least-cost entries to M, then places 1−(k−1)ε on the kth. Thus ℓ≥[1−(k−1)ε]a. Only the diagonal of A_j in this basis was needed.

For a projection Z define

    e(Z) = min_T ‖ZN−T‖₂²/d

over rank k subprojections T of N with Hilbert–Schmidt norm. Diagonalizing NZN on N gives the sum of misses on its k largest eigenvalues plus the sum of its remaining eigenvalues, divided by d. The nonzero eigenvalues of ZNZ are the same. Applying this fact also to I−Z shows that any pass projection commuting with Z with ranks k,d−k on its parts has score at most 1−e(Z) against N, by maximizing the eigenvalue sums independently. Thus e(W)≤1−h. The triangle inequality gives

    √e(L) ≤ √(1−h)+√(2a)

since ‖(L−W)N‖₂²≤‖L−W‖₂²=2da. The readings of NLN on its label basis are the two numbers ⟨e|L_j|e⟩ repeated n times each. Their miss function is the minimum of affine assignment costs, hence concave and bounded below by the least corner cost D_k/d. Combining proves ℓ≥B_k for k<n.

### 3.2. The middle rank

Now k=n. Write q=ℓ+r. Suppose q strictly below both candidates in B_n. Round each W_j at 1/2. If fewer than n eigenvalues round high, ℓ≥[1−(n−1)ε]/4 by the missing mass of A_j and the group weight. More than n gives the analogous conclusion for B′_j and r. Hence the rounded projections are L_j. Write p=2a and

    τ_A = mean_j tr[(I−L_j) A_j],     τ_B = mean_j tr[L_j B′_j],    τ=τ_A+τ_B.

For each eigenvalue w of W_j put u=min(w,1−w). Its contribution to the group loss is u times the corresponding diagonal of F_j(I) plus (1−2u) times the wrongly assigned mass. The mean sum of u is p. The low-side sum and high-side deficit each total p across the two groups by tr W=tr L. Hence each u≤p and

    q ≥ mp + (1−2p)τ.

We have p≤q/m<1/8 since μ≤m. We will charge subspace rotation and processor error to this one budget.

Let s be the smallest principal cosine of L₀,L₁. If z=√e(L), then 1−2z² is the absolute difference of their e readings, at most ‖L₀−L₁‖∞=√(1−s²) by the principal planes. Thus s≤2z√(1−z²). The latter function is increasing with derivative at most 2 on [0,1/√2], and z lies in that interval. The clean transfer gives

    s ≤ c + 2√p.

Feed P/n and its normalized complement to the common processor. Root fidelity of A₀/n and A₁/n, and likewise for the B′ images, is at least f by channel monotonicity. We claim

    n(1−f) ≥ (1−s)(m−τ_B) − 2√(M τ_A).

Choose optimal purifications of the unnormalized A images with norms √n. Split space into a common principal two-plane for s and its orthogonal complement. For s=1 the claim is immediate. Inside the plane use the respective leading unit lines of L_j and their perpendiculars. Call the corresponding environment row norms x_j,y_j. The absolute overlap in the plane is at most

    s x₀x₁ + x₀y₁ + x₁y₀ + y₀y₁.

On its complement it is at most the mean squared norm there. Thus the deficit of the total overlap from n is at least (1−s) mean_j x_j² − √M (y₀+y₁), since x_j≤√M. The first mean is at least m−τ_B by the lower bound on F_j(I), and mean_j y_j²≤τ_A. This proves the claim. The complementary n-spaces have the same principal cosines, so interchanging A and B′ gives the other inequality.

Average the two. With q≥mp+3τ/4 we obtain

    μ ≤ 2m√p + τ/2 + √(2Mτ)
      ≤ √[(4m+8M/3)q] + 2q/3
      ≤ √(20q/3) + 2q/3 ≤ √(8q).

The second line follows by Cauchy–Schwarz on the two square-root terms. The last uses q≤1/8. This contradicts q<μ²/8. The argument does not require pure tags or a spectral gap in an unknown input observable.

### 3.3. A contraction that tolerates drift of the maximally mixed state

A one-step Hilbert–Schmidt estimate on states can fail when balance is imperfect. Work on observables instead. For Hermitian X with descending eigenvalues x_i use the seminorm

    V(X)=Σ_{i=1}^n w_i (x_i−x_{d+1−i}).

By the eigenvalue maximum principle this is a maximum of linear functionals, pairing X against unitary conjugates of diag(w₁,…,w_n,−w_n,…,−w₁). It is subadditive and insensitive to adding a scalar. For osc(X)=x₁−x_d we have w₁ osc(X)≤V(X)≤C osc(X).

First pull back an arbitrary projection Q of rank k<n. Let P be the top k projection of Ψ*(Q), an effect with eigenvalues in [0,1]. The first k eigenvalues fall short of one by total ℓ. The remaining ones total r. Relative to V(Q) the loss in the first k positions is at least w_k ℓ, and any gain below them is at most w_{k+1}r. Therefore

    V(Q)−V(Ψ*Q) ≥ (w_k−w_{k+1})B_k − k ε w_{k+1} = B_n.

For k=n the loss is at least w_n(ℓ+r)≥B_n because the entire bottom half has negative weights. Larger ranks follow by complementation, as Ψ* is unital even when Ψ is biased. Now expand X as x_d I plus its nested spectral projections with coefficients x_i−x_{i+1}. This sum is exactly additive in V before applying the channel. Subadditivity afterwards gives

    V(Ψ*X) ≤ V(X)−B_n osc(X) ≤ (1−γ)V(X).

No common eigenbasis across time was required. Iterate in reverse order and use trace-distance duality with effects to obtain the claimed unamplified estimate. For a stationary service existence of a fixed state follows by Cesàro averaging and uniqueness by contraction. For a switched sequence compare with its output for a fixed initial state. Expand a pure input with a reference in Schmidt coordinates. Each diagonal matrix unit differs from the comparison input by trace norm at most two. Each off-diagonal unit is a sum of two traceless Hermitian parts, one multiplied by i, each of trace norm one. The sum of products of Schmidt amplitudes is at most d. The triangle inequality, convexity and purification give the complete bound of §1.

## 4. Uncertainty, reuse and limits

* **Tag confidence.** A lower bound on tr(σ₀σ₁) gives its square root as a lower bound on f since the trace norm dominates the Hilbert–Schmidt norm. A nominal pair with individual purified distance errors u,v gives f≥max(0,f_nom−u−v) by the triangle inequality for the Bures angle and |cos a−cos b|≤sin|a−b| for angles in [0,π/2]. The two errors are charged successively. Only the lower end of the score and fidelity intervals and the upper end of the balance interval enter. If the admitted family contains the extremal pair on the forbidden side, the obstruction is genuine.
* **Joint evidence.** If one only knows h−H_IX(f)≥δ>0, then h≥1−1/d+δ and μ≥2(1−2/d)δ−ε is a simple conservative bound. Indeed 2√(x(1−x)) decreases on [1−1/d,1] with slope magnitude at least 2(1−2/d). When H_IX equals its constant branch use the overlap threshold at 1−1/d. A much better implementation evaluates the difference at the two closest endpoints using convexity of −2√(x(1−x)). Thus at d=16 one may take

      μ ≥ (1−ε)[1−2√((15/16+δ)(1/16−δ))] − [1−√15/8].

  To see it, put u=H_IX(f), so n(1−f)≤1−2√(u(1−u)). The function (1−ε)(1−c(u+δ))−(1−c(u)) need not be increasing for arbitrary ε. If its value at u=15/16 is positive, it is increasing on the remaining range. Indeed g(x)=1−2√(x(1−x)) has g′(x)=(2x−1)/√(x(1−x)). Its log derivative g′/g is increasing for x≥15/16, as follows by differentiating 2(1+√(1−z²))/(z√(1−z²)) with z=2x−1. Hence g(u+δ)/g(u) increases, and so does g(u) times the positive relative margin. Use this sharper formula only in the positive case. [The paired test](calibration/README.md) gives certifiable δ without prior tag tomography.
* **Unequal rows.** If the true tag varies inside each declared group, comparisons of group averages alone may mislead. [Private averaging](calibration/README.md) enforces the two-state model. Alternatively if each row is within trace distance ξ of its modeled group, the error in ℓ is at most kξ by trace-distance data processing on P/k. Likewise the error in r is at most (d−k)ξ. In the recursion subtract kξ from each B_k for k<n and dξ from B_n, requiring all positive. Use an independently justified bound ε on both the modeled conditional defects and the true output defect. No persistent hidden dependence may enter through the choice of a row.
* **Service.** A later contact can renew old information from uncounted equipment. A prescription that branches on the old trajectory is outside the switched bound. Exactly eight reads and 49 positive turns implement one tracial preparation once the signed source is installed. Each unmasked service step adds a tag preparation, one use of D, one U and isolation of both discarded records. An additional visible replacement is needed when returning a clean port. There is no implication of lawful reversal of disposal, autonomous performance, or a lower clock rate. Inserting these blocks before both [Master VII panels](../reset/TRIALS.md) incurs the sum of their trace-distance errors only if each ideal service uses the same comparison initialization as its corresponding actual block.
