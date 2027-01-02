# How long can a physical replacement hide?

**A path can return the entire input through a different bearer between every pair of recorded cuts. A private stop inside the interval changes the answer.** With bounded interaction speed there is a sharp detection law, including the exact tradeoff for transmitting one through four qubits of the stopped data to a remote verifier. On the original real bank the sharp law at intermediate message widths requires access beyond unassisted real operations. One shared pair of two-state real systems suffices. The required fraction of quaternionic planes in the narrowest uniform menu is exactly 1,120/5,440.

This is a prospective theorem. No laboratory runs are reported. The effective time parameter, continuous evolution, physical port, message link and protected reference are supplied in the enactment layer of [the algorithm, §4.1](../../algorithm-20261223/ALGORITHM.md). All comparison coordinates are from [the original 32-word replay](NATIVE.md).

## 1. What is forced

Use a calibrated 16-dimensional physical port S throughout an interval of duration T. Insert half of a fresh maximally entangled pair Φ, retaining R. No earlier signal announces the audit time. Compare against identity transmission, or work in a known moving frame that removes the intended dynamics. Let

    f(t) = Pr[Φ on RS at t]           θ(t) = arccos √f(t)
    β = arccos(1/16)                  A = β − √255/256.

The probabilities refer to the unprobed prefix. Assume θ(0)=θ(T)=0 and angular speed at most Γ. Set H=ΓT. A hidden replacement means that at some instant the channel onto S is constant on all inputs. The apparatus may have kept the complete input elsewhere. Replacement forces f=1/256, hence θ=β. This implication does not run backwards.

**The game.** Supply a single private stopping time uniform on the interval, no second stop, and a reliable one-way quantum message of dimension m=2,4,8 or 16 from the port to the verifier. No other output of the apparatus is used after the stop. Require zero false alarms on perfect transmission at the selected time. Independent shared resources are allowed. Maximize worst-case detection over devices with a hidden replacement. This is the F12 target, optimized jointly over the possible displaced times. At H<2β a replacement is impossible. At H≥2β the exact value is

    v_m = c_m A / H,          c_m = (1−1/m²)/(1−1/256).

| Message dimension | c_m | Minus-type menu probability |
|---:|---:|---:|
| 2 | 64/85 | 7/34 |
| 4 | 16/17 | 9/34 |
| 8 | 84/85 | 7/34 |
| 16 | 1 | 0 |

Even the one-qubit message catches at least 64/85 of the optimal full-port probability. At H=4, for instance, the full-port guarantee is 0.36146944 per trial. If a replacement occurs in every unprobed schedule conditional on the past, the chance of no detections in N trials is at most (1−v_m)^N with fresh private draws. This uses no independent-device premise. An absolute control allowance on each detection probability can be subtracted before exponentiating.

**The time law.** In dimensionless time s=Γt a peak at τ forces pointwise loss

    1−f(s) ≥ K(s−τ),           K(u) = sin²(max(0, β−|u|)).

The speed bound gives the triangular lower envelope on θ. The endpoints force β≤τ≤H−β, giving the full area 2∫₀^β sin²r dr = A. The same proof works at any threshold b≤π/2, replacing β by b and A by b−sin b cos b. Thus a sufficiently small true mean loss excludes even a short threshold crossing. The cubic small-angle behavior, 2b³/3 to leading order, matters when the target is near perfect.

**One detector attaining the law.** The 256 normalized Bell vectors (I⊗J_x)Φ have syndrome B(w,x) under J_w⊗J_w. This tensor is a real symmetric involution, even when J_w is skew. The eight original comparison directions distinguish every x. To send only ℓ=log₂ m wires choose a random nondegenerate 2ℓ-space W of grades as in §3 and test whether all its syndrome bits are zero. This is projection onto the Bell vectors with x in W⊥. Every nonzero grade is rejected with exactly probability c_m. Consequently the alarm probability at the chosen instant is exactly c_m(1−f), including arbitrary coherent errors, by diagonality in the Bell basis. No model of stochastic grade errors is required.

## 2. What is supplied, and which collision it removes

The persistent port is physically specified in advance. The speed bound concerns this port relative to the chosen ideal motion. Physical replacement here means total loss of the state from S at an instant. Exchanging hardware labels without losing any exposed information is a different target. One sufficient physical condition in units with ℏ=1 is a joint unitary dilation with arbitrary memory and residual Hamiltonian H₀ satisfying

    ‖(I−P) H₀(t) P‖ ≤ Γ,        P = |Φ⟩⟨Φ| on RS tensored with memory identity.

Differentiate f=⟨P⟩. The cross term gives |f′|≤2Γ√(f(1−f)), proving the angle bound by integration on the open range and continuity at the endpoints. A memory-only Hamiltonian drops out. The analogous skew real generator suffices. A rate bound only on external commands does not bound hidden transfers. More generally one can run the test in accumulated action time by integrating a known time-dependent speed bound and sampling uniformly in that coordinate.

The apparatus evolves independently of the stopping choice up to that instant, even if it knows the sampling law. Memory is initially independent of the fresh pair. The stopping action must reach S before the device can react. The tester at S can use local ancillas and a private system shared with the lab independently of RS, then emit the single m-dimensional message. The lab can use its share, R and the message jointly. Neither a classical side message nor access by the sender to R is free. Common independent randomness is allowed. If the device is warned, it can schedule its excursion around the test when the gap permits. If arbitrarily fast motion is allowed, a transfer and its inverse fit in an arbitrarily short time. Endpoints then remain perfect and the worst-case one-stop power is zero.

**The collision is an actual transfer.** In memory with orthonormal flags |x⟩ define two orthogonal isometries

    V₀ t = t ⊗ |0⟩,        V₁ t = Σ_{x ≠ 0} J_x t ⊗ |x⟩ / √255.

Run V(r)=cos r V₀+sin r V₁, with r=max(0,β−|s−τ|). A rotation between the two ranges realizes this path with speed one and returns exactly. At the peak the 256 amplitudes are 1/16. More explicitly put |x⟩=(J_x⊗I)Φ on two spare systems M,N. Orthogonality of the real matrix basis gives Σ_x (J_x)ᵢⱼ(J_x)ₖₗ=16 δᵢₖ δⱼₗ. Therefore

    V(β) t = Φ_{S M} ⊗ t_N.

The input is on **another system** at the peak and the original S is half of a fresh pair. The unprobed endpoints are identical to an idle wire for every input. In [excursion.obl](excursion.obl) the constant terminal reading fails both covers and force for a clean instantaneous grade. The two full menus recover it. The grade calculation alone cannot assert that this continuous path took place.

## 3. Minimum repair

### Converse for arbitrary local encoders

At the peak the reduced channel is completely depolarizing D. At every other time the example above has channel

    (1−h) Id + h D,               h = sin²r / (255/256).

The proof uses the full 256-grade twirl. Consider any local encoder, even with pre-shared entanglement. Write A for the outgoing message and E for everything already in the lab besides R. Under ideal transmission let the state before the verdict be ρ_RAE, deferring lab processing. Under D it becomes ρ_R ⊗ ρ_AE, because S has the same marginal and its correlation to R is gone. Since R and E were independent and cannot signal before delivery,

    I(R;AE) = I(R;A|E) ≤ 2 log₂ m.

Indeed the two conditional entropies of A lie between ±log₂ m. By data processing relative entropy to the binary verdict, a test accepting the ideal with certainty accepts D with probability at least 2^(−I) ≥ 1/m². The statement applies to real circuits as a special case of complex ones. The mixture therefore gives detection ≤c_m sin²r. This proves the converse for every stopping time, including encoders that know that time. Integration gives equality with §1. The information inequalities are standard, see [Wilde, Quantum Information Theory](https://arxiv.org/abs/1106.1445).

### Native construction and the quaternionic cost

Use prefixes of length 2ℓ in one of the following ordered lists. Adjacent entries form pairs.

    plus      6,33   9,18    105,106   151,255
    minus     1,2    6,33      9,18    104,148

Use the minus list with the probability in §1, then relabel all entries by a common uniform q-isometry. [excursion.py](excursion.py) samples that isometry by the hyperbolic frame procedure of [Continuity §3](CONTINUITY.md) and traverses the charged and nonzero singular orbits by the original eight compiled actions. The program checks pairings and counts using the Rust interpreter. No giant group table is needed. At ℓ=4 always choose plus.

With n=16/m, the complement has n²−1 nonzero grades. Its charged count for plus is n(n−1)/2. For minus and ℓ<4 it is n(n+1)/2. Hence the sole flattening weight is

    [120(n²−1)/255 − n(n−1)/2] / n = (n−1)(16−n)/(34n).

At ℓ=1 the minus planes are precisely the 1,120 anisotropic planes in the original bank. To see transitivity, identify the ordered basis of any such plane with (1,2), then identify the two complements of equal quadratic type by successive hyperbolic splittings. The same argument applies to the plus planes. The plus planes number 4,320 since each has two singular generators with 135·64 ordered choices. Both are needed to flatten. Their two generator squares distinguish ℍ and M₂(ℝ) even though their pairwise comparison bit agrees.

To measure this syndrome with one m-dimensional message over complex systems, for each listed basis vector w use the Hermitian involution i^q(w) J_w on S and its complex conjugate on R. The chosen pairs obey Pauli X,Z relations and different pairs commute. Their simultaneous Z eigenspaces have equal dimension by the X flips. Choose a basis of the all-positive eigenspace and transport it by the commuting flips. This explicitly splits off ℓ logical qubits. Send just those qubits and measure their joint Bell projector against the corresponding reference factors. Phases cancel across the two sides. All operations for plus can be real. In a minus pair the two signed squares require an additional compatible phase.

**One catalytic pair in the real theory.** Set L=XZ on a rebit and share

    ω=(I⊗I + L⊗L)/4.

This is a real state, the normalized rank-two projector on equal-product sign +1. A real Bell pair can prepare it by randomizing one side by I or L equally. On each side replace a complex unitary U in the preceding construction by Re U ⊗ I + Im U ⊗ L acting locally on its token, using the same U for the two basis changes. These are real orthogonal transformations. In the complexified analysis the two token labels are (+i,−i) or (−i,+i) equally. Thus the two transformations are conjugate on the two sides in either block, and the Bell measurement gives the same real syndrome projector. The lab's final Bell test uses ordinary real wires. No token crosses with the message. The tokens stay block-diagonal in those labels. A common private random choice between I⊗I and Z⊗Z interchanges the two blocks half the time, restoring ω independent of all other systems after forgetting the coin. This includes residual memory correlations. The catalyst is entangled over real states since any real product has vanishing L⊗L expectation. The two complex product labels show why this need for a shared real phase disappears over complex scalars. The two-rebit entanglement phenomenon is standard, see Caves, Fuchs and Rungta, *Entanglement of formation of an arbitrary state of two rebits*. The connection here is its sufficiency for implementing the exact minimax mixtures and the obstruction below to all unassisted real channels.

### Strict need for assistance over the reals

For 1<m<16 and **strict slack H>2β**, no unassisted real encoder can match the value in §1, even allowing time-dependent channels, arbitrary readout and shared classical randomness. This is a claim about the stopping game, stronger than the list-count constraint.

First analyze equality at a fixed time against the completely depolarizing channel. Absorb private ancillas into a channel Λ from S to the m-dimensional message A and a verdict effect E on RA. Condition on any shared classical draw. Write ρ=(id⊗Λ)(Φ) for the ideal state (Φ here denotes its projector), σ=Λ(I/16), d=16. Since ρ_R=I/d, an eigenvector of ρ with eigenvalue λ has reduced rank at most m, so λ≤m/d. Perfect acceptance implies E dominates the support projector and thus (d/m)ρ. The depolarized acceptance obeys

    tr[E(I/d ⊗ σ)] ≥ tr(σ²)/m ≥ 1/m².

Equality implies σ=I/m and E=(d/m)ρ is a projector. Thus ρ has rank n with eigenvalues 1/n. Its eigenvectors give n real Kraus maps of size m by d, by multiplying the reshaped normalized vectors by √m. Their vertical stack is square and orthogonal by trace preservation. The encoder therefore splits the real input into factors m and n by an orthogonal transformation and traces out n.

For a grade error J_x before such an encoder, the success probability is its squared normalized Hilbert–Schmidt projection on I_m ⊗ M_n(ℝ) in the split coordinates. Indeed Bell overlap on the retained factor keeps exactly its identity coefficient, leaving the complementary factor unrestricted. Orthogonal basis changes preserve transpose. Summing these squared projections over the skew basis gives n(n−1)/2, and over the traceless symmetric basis n(n+1)/2−1. All optimizers thus detect the nonzero singular sector **less** often than the charged sector, by a fixed strictly positive difference at each intermediate width. This survives classical mixtures.

For clarity, why does this matter for a replacement that must pass through the uniform combination at its peak? Split V₁ into the normalized orthogonal flag sums Q and S over 120 charged and 135 nonzero singular directions. In the preceding path replace V₁ by

    cos φ(r) Q + sin φ(r) S,     φ(r)=φ₀+ε sin(πr/β),     cos²φ₀=120/255,

where φ₀ lies in the first quadrant. This tilts both legs toward singular errors and restores the same exact replacement at r=β. The speed per unit r is √(1+sin²r (φ′)²). Indeed the three ranges are orthogonal isometric copies and the coefficient vector lies on the unit sphere. The skew generator rotating that vector to its tangent has exactly this norm, acting with the same coefficients on all inputs. Parametrize by arc length so the speed is one. The total extra time is O(ε²), available by strict slack. Center the peak at H/2. For encoders attaining depolarized equality the reduction in integrated detection on the original time interval is, to first order,

    2ε (D_Q−D_S) sin(2φ₀) ∫₀^β sin²r sin(πr/β) dr,

where D_Q,D_S are their mean detections on the two sectors. It is strictly positive. Arc-length reparametrization changes r at fixed time by O(ε²) uniformly, and the new end pieces cost at most O(ε²). This already rules out exact attainment.

It also rules out approaching the value by a sequence of unassisted schemes. Average each scheme's pair (D_Q,D_S) over its own coins. These pairs range in a compact convex set, the convex hull of continuous images of the finite-dimensional compact channels and effects subject to perfect completeness. Against the centered straight path their weighted detection (120D_Q+135D_S)/255 is ≤c_m, with equality at just the pair computed above. Approaching the game value forces the integral of its deficit weighted by sin²r to zero. By compactness the pair must approach the optimizing pair in this weighted mean too (outside any fixed neighborhood the deficit has a positive minimum). Hence the first-order coefficient above converges to the same positive number, with bounded Taylor remainder uniform in the schemes. A fixed sufficiently small positive ε contradicts near-optimality. The argument permits pre-shared real separable states by revealing their classical mixture to both parties. It shows necessity of some nonseparable real assistance and sufficiency of one shared pair. No minimum entanglement entropy is asserted. At H=2β there is no slack for this perturbation.

## 4. Remaining reduction, timing and other interfaces

**Other clock laws.** The same construction and converse solve any fixed independent law μ on [0,H]. The exact value is

    c_m min_{β≤τ≤H−β} ∫ K(s−τ) dμ(s).

For a finite support the value is zero exactly when some interval of length 2β between consecutive support points or endpoints has no probe in its interior. With k candidate probe times the sharp threshold for positive power is k≥⌊H/(2β)⌋, attained by equally spaced interior points. This counts candidate times for a single random stop. With k below the threshold one complete transfer fits inside a gap. In clock-limited implementations one should maximize this convolution rather than assume uniform time is optimal.

An explicit optimum over all clock laws exists for 2β≤H≤4β−π/2. Stop at H/2, giving value c_m sin²(2β−H/2). To prove optimality mix the two extreme peak times equally. Clamp any stop into the interval between them since K decreases. Its length L=H−2β is at most 2β−π/2≤β. For a point y in [0,L] the mean kernel equals

    [1 − cos(2β−L) cos(2y−L)] / 2 .

This is largest at y=L/2. For general H the uniform-time value c_m A/H lies within a factor H/(H−2β) of the optimum by averaging peak positions uniformly in their allowed interval. More precisely, on a mesh of maximum gap δ on each of the two domains including endpoints, the finite matrix game's value differs from the continuous optimum by at most c_m δ since K is 1-Lipschitz in either argument. Rounding one player's choices at a time gives the two inequalities. A known deterministic stop with positive value exploits the short horizon. The schedule and the speed bound remain essential.

**If only an endpoint projector is available.** At the selected instant apply the private [Continuity](CONTINUITY.md) mask and orbit-uniform native rotations, acting on S only. Let the device finish and compare with the ideal intervened Bell state. Its conditional rejection is at least (119/120)(1−f) by the one-cut bound there, so uniform probing guarantees ≥119 A/(120 H). Arbitrary memory can bypass the gap. This implementation uses no intermediate data readout and permits later dynamics. It has a different supply from the stopping game and no claim of identical minimax value.

**What still cannot be inferred.** A hidden replacement that preserves the exposed information-bearing factor at *all* times, or a transfer outside the designated interval, need not incur any loss. Neither material identity nor occurrence of a past uninstrumented event follows. The present result excludes sufficiently deep excursions of the exposed channel under a supplied speed bound. Distinguish [locating an active pulse](LOCATOR.md) and [probing a coherent occupation](COHERENT.md) from testing loss of a carried state in an interval. It does not assign an observed miss count to a coherent internal path. A mixed process may include rapid transfers on subensembles whose marginal never reaches a replacement. A pathwise conclusion would need a classical decomposition and a bound applying conditionally to its members.

**Replay.** From this directory, use `python3 -B excursion.py "$OBELISK_LANG"` and `lean Excursion.lean`. The [Python check](excursion.py) regenerates the [native source](excursion.obl) and checks all 65,536 comparisons, two native orbits, the menu counts, random samples, phase identities and integral examples. [Lean](Excursion.lean) proves the denominator-cleared mixing constraints and discrete gap arithmetic. The continuous unitary, entropy and compactness arguments above are analytic proofs. The output includes no measured quantum signal.
