# Occupation without a hit record

The [actual-count theorem](CONTACT.md) requires a classical missed alternative. Remove even that alternative. Allow a coherent superposition of visiting the candidate site and passing around it, with arbitrary recombination and quantum memory. There is still a quantitative boundary.

* A private native double command has a **sharp nonlinear occupation law**. At half occupation the apparatus can achieve signed mean 0.5868460697…, above the classical mixture ceiling 121/240 ≈ 0.50417. Treating the superposition as an actual missed-event count would be wrong.
* One fair private central sign at the site restores the linear law exactly. Its cost is minimal among independent phase randomizations. It screens the occupied weight even on a dummy input.
* A signed random native word with one Bell reference tests both occupation **and the presence of the actual quantum payload** at the site. Eight positive rotations alone already force both in the perfect case. No initial promise of a permanently occupied data port is needed.

All statements concern a supplied local action at a physical sector. An inaccessible isomorphic replacement that inherits exactly that action on every possible probe remains invisible. There is no retrospective definite path in these results.

## 1. Place the contact inside the physical model

Follow [the protocol](../../algorithm-20261223/ALGORITHM.md#41-the-protocol). At enactment the cases X are finite-dimensional devices with arbitrary memory. The old reading S consists of endpoint operations. The new target T is the state of the identified physical sector at the proposed time. The competing completions can carry the input on a spare, then exchange it back. Their endpoints are identical. To refine the cases allow **one private challenge** acting in that sector only, and price the setting, controlled use, trusted final reading and physical isolation separately. The primitive addition is the location of its support.

The incoming isometry has two orthogonal components

    V = V₀ ⊕ V₁,      V₀† V₀ + V₁† V₁ = I.

The first sector is outside the site, with arbitrary dimension. In the second sector there is one native 16-dimensional factor times arbitrary memory. The physical query is I ⊕ (U ⊗ I). Any fixed transformations before and after may be absorbed into V and an arbitrary output isometry W. The occupied weight h is the squared norm of the second component just **before** the private query on a normalized input Bell half. It is the Born probability for a measurement that need never be made. The sector is a physical choice. It need not be an accessible flag or a preserved bit. W can recombine the alternatives coherently.

The source control applies U exactly once, only on this sector. No copy of the current setting reaches V or W except via the query itself. In particular there is no command-dependent propagation in the first sector. Include private initial memory by purification. Test the output against the ideal Bell word and ignore all private output. Equivalently use the private route of [Contact §2](CONTACT.md) on a double, with the actual isometry W(I ⊕ U)V. In this case the Bell success F equals the **signed mean**, and the one-bit pass probability is (1+F)/2. The independent pre-mask on each arm gives the same h marginal as the Bell input. A fixed future after the screened slot cannot change the route-only statistic if it has no access to the route and is trace-preserving.

## 2. The unmodified double command

Use U=Jₓ=Rₓ², uniform over the 120 native charged actors, with the pinned ordered section. The relative phase in the physically controlled use matters. An unknown phase of an **entire** experiment has no effect. Define

    D(h,z) = √(120−119h−9z) + 44√(h−9z) + 60√(h+3z) + 15√(h+15z),
    Φ(h) = max_{−h/15 ≤ z ≤ h/9} [D(h,z)/120]².

**Theorem.** Exactly the maximum F at occupied weight h is Φ(h), allowing arbitrary complex workspaces. It rises from 1/120 to 1 and is strictly below 1 at every h<1. For small missed weight ε,

    1−Φ(1−ε) = (206/7) ε² + O(ε³).

Thus extremely high performance can conceal missed weight of square-root order.

**Reduction to a program.** Under the challenge the pure states have the form

    ψₓ = w ⊕ (Jₓ ⊗ I) v,       ‖w‖²=1−h,    ‖v‖²=h.

The vectors include the reference. Measuring the final Bell output in the 256 grade basis is a decoder of x because those vectors are orthonormal. For an upper bound grant the decoder access to everything. Conversely store the actual input in private memory, prepare exactly this probe independently on the challenged direct sum, optimally measure it and apply the guessed grade to the saved input. A conditional channel can always be dilated. This attains the decoder bound with the stipulated h. This construction is the reason even **unit occupation by a double can concern a probe rather than the input**.

Let ρ be the reduced state of v, with trace h. The Gram matrix is

    Gₓᵧ = 1−h + tr(ρ Jₓ† Jᵧ).

Its optimal discrimination success is concave in ρ. Indeed purify a mixture with orthogonal private flags, putting matching flags on the bypass component. Reading a flag before decoding achieves the average. Any two realizations with the same Gram matrix are isometric on the spanned space. Complex conjugation preserves the optimum because every J is real, so real symmetric ρ suffices by averaging.

**Native symmetry.** From [Native §2](NATIVE.md) recover A by B(u,Ax)=η(u,x). For each original axis a apply the native turn by Aa followed by the turn by a. The eight resulting grade permutations preserve the entire ordered η and act transitively on the 120 charged and separately on the 135 nonzero singular masks. [coherent.obl](coherent.obl) compiles the sixteen actions from the original bank. [coherent.py](coherent.py) checks η on every pair for each composite and traverses both orbits. Preservation of η implements an orthogonal basis permutation on the signed algebra preserving product, adjoint and trace. It therefore takes positive ρ to positive ρ and merely relabels the Gram matrix. Average over this finite group. The invariant real symmetric ρ has the form

    ρ=(hI+zS)/16,           S=Σ_{s≠0, q(s)=0} Jₛ.

The complete ordered multiplication gives S²=135I+6S. Its eigenvalues are 15 and −9 with multiplicities 6 and 10, by trace zero. This gives the displayed interval for z.

**Spectral calculation.** On the skew basis define L by L(X)=(SX+XS)/2. Its matrix is tr(S Jₓ†Jᵧ)/16 by skewness, transpose and cyclic trace. Its diagonal and hit entries vanish. At a distinct silent pair the entry is −(−1)^η(x,y). Each row sums to −9. Splitting the two eigenspaces of S gives L eigenvalues 15,3,−9 with respective multiplicities 15,60,45. Indeed the two diagonal skew blocks have dimensions 6·5/2 and 10·9/2, and the cross block has dimension 6·10. Hence

    G=(1−h)11ᵀ + hI + zL,

where 1 is the all-ones column. The uniform line lies in the −9 sector, so tr √G = D. The replay also verifies the cubic for L and all multiplicities directly.

**Exact decoder.** Realize the states as the columns of √G. The diagonal of √G is constant d=D/120 by transitivity. Measuring in the coordinate basis succeeds with probability d². For each x,

    |ψₓ⟩⟨ψₓ| ≤ d √G

by Cauchy–Schwarz with G^(1/4), also for singular G. Summation against any POVM and division by 120 gives the matching upper bound. This justifies the optimization over one real parameter. The success is concave in h by mixing flagged probes of different weights. Orthogonality at success one requires h=1 since the real part of a hot-pair overlap is 1−h. Concavity and this unique maximum give strict increase.

For 0<h<1 the root trace is strictly concave, has positive derivative in z at zero, and derivative tending to minus infinity at h/9. The replay brackets its unique optimizer with directed rational square roots. Near (h,z)=(1,0) the stationary point is analytic by the nonzero second derivative. The 120 Gram eigenvalues have mean one. For h=1−ε their sum of squared deviations is

    (98880 ε² + 1080(7z−ε)²)/7.

Thus z=ε/7+O(ε²). Expanding the square roots divides the minimized leading term by 480, proving the coefficient above. The leading term is local and is not a global numerical bound.

## 3. Spend one private sign

At the same physical site privately choose U=±Jₓ with equal probabilities, retaining the same target **channel**. Equivalently request two positive turns or two inverse turns, with matched timing and calibrated scalar convention. In the positive-only alphabet six instead of two gives the other sign. A fixed **six**-pulse window is possible if a true idle or timing compensation is supplied for the shorter word. The sign must act only on the occupied arm. A global minus applied equally to bypass and site cannot help.

Averaging eliminates the cross terms between the two components, even after W. The unoccupied part has no x and succeeds with probability at most 1/120 by trace orthogonality. The occupied part can succeed perfectly. Hence

    F ≤ h + (1−h)/120,         h ≥ max(0,(120F−1)/119).

This is sharp for all h by measuring the sector and using a fixed answer on the bypass. No claim that the sector had a definite value before the choice is needed.

**Minimum phase resource.** Among independent random scalar phases on the occupied arm, this linear bound for every h requires zero first moment. For a nonzero mean of modulus r use a Bell probe whose 120 occupied answers vₓ are orthonormal and a unit bypass w. Absorb the phase of the mean in w. With N=120 and v̄ their vector average, measure onto the orthonormal vectors

    mₓ=w/√N + vₓ−v̄.

Assign the remaining normalized uniform direction √N v̄ to any one answer. Success is

    (1−h)/N + h((N−1)²+1)/N² + 2r(1−1/N)√(h(1−h)/N).

It exceeds the linear bound when r>√(h/(N(1−h))), possible for any r>0. With zero first moment no phase atom can have probability greater than 1/2 by the triangle inequality. A discrete distribution therefore costs at least one bit of entropy, with equality precisely for an equiprobable opposite pair. This prices the phase policy with the command menu held fixed, excluding any information leakage from the phase mechanism.

**Transfer to the unprobed input.** Probe just one position, leaving every previous operation alone. Ignore the private route in computing occupation. Its uniform input masks replace the arrived joint data and memory state σ by τ=I/16 ⊗ σ_memory. The missed-weight effect E at the input, including arbitrary V preprocessing, obeys

    tr(Eσ) ≤ 256 tr(Eτ) = 256(1−h).

Indeed pinching on the 16 data basis states dominates σ up to factor 16 by Cauchy–Schwarz, and each pinched memory block is dominated by their sum. The factor 256 for this comparison is sharp on a maximally entangled σ with E its projector. If the effect acts on memory alone, both probabilities coincide. With fresh private signs we get tr(Eσ)≤256·120(1−F)/119. This concerns the state that would arrive without a screen **at this same position**. It needs the same prefix, preparation and preprocessing, with no advance notice of testing. It gives no joint law of histories for incompatible probes at many times.

## 4. Force the payload into the sector

To distinguish the stored-input strategy in §2 from real data presence, expand the occupied map V₁=Σ Jₓ ⊗ vₓ and write

    f=‖v₀‖²,    c=Σ_{q(x)=1} ‖vₓ‖²,    s=Σ_{x≠0,q(x)=0} ‖vₓ‖²,    f+c+s=h.

Thus f is the **joint** probability of being in the designated sector and passing the Bell projection there. At f=1 the entire input is carried in that factor in the declared frame, decoupled from memory. All four weights refer to the same pre-challenge state.

**No extra phase setting.** Even without the fair sign, uniform use of just the eight positive roots has the following extension of [Port §2](PORT.md), with mean Bell rejection ε.

    3(1−h) + (2/5)(h−f) ≤ 4√(3ε) + 6ε.

To see it use the normalized Hilbert–Schmidt norm and set

    Aᵢ = V₀ Uᵢ† ⊕ (Uᵢ ⊗ I) V₁ Uᵢ†,     W Aᵢ = I ⊗ eᵢ + rᵢ.

On every hot edge the real inner product of W Aᵢ Uᵢ and W Aⱼ Uⱼ is now 1−h/2, since the first sector contributes 1−h and the second h/2. The identity terms contribute Re⟨eᵢ,eⱼ⟩/2. The mixed terms are bounded by √3/2 times their corresponding residual norms and the residual pair by their product, exactly as for a full port. Consequently the upper bound on ‖Aᵢ−Aⱼ‖² improves by 2(1−h) from the edge estimate in Port. In the lower bound the first sector contributes exactly 1−h by the Hermitian part of the relative unitary. The second contributes in the mean at least (2/5)(h−f) by the same native 255-coordinate positive-minor certificate. Average over the twelve hot edges to obtain the inequality. Perfect success forces f=h=1. Seven arbitrary charged directions still fail by taking h=1 and compensating a common perpendicular offset.

**Sharp joint experiment.** Alternatively use the [real 16-level design](CONTINUITY.md) with one fresh private scalar sign as in §3. Namely a uniform grade mask, followed by the 6/7-turn orbit-uniform mixture in that proof, and an independent opposite sign on the occupied sector. A calibrated Rₐ⁴ implements the occupied negative. Again this assumes equalized timing. The optimal Bell acceptance for given masses is exactly

    p_max = f + c/120 + s/135 + (1−h)/256.

The last term follows because a detached branch has no knowledge of the random unitary and the uniform mask makes its target Bell projector average to identity divided by 256. The occupied branch reduces to the cut proof of Continuity. In detail, the mask kills all off-diagonal grade terms, the rotations scatter residual x uniformly within its type, and the suffix's correction effects sum to identity by Pauli Parseval. To attain equality use internal orthogonal flags for the four sector masses. In the occupied sector place an offset of the designated type and undo that same offset after the query. Its return probability is the reciprocal of its orbit size, and the zero offset succeeds perfectly. The other sector returns any fixed state. Such a superposition can be realized by an isometry on every input.

Consequently

    h ≥ (256p−1)/255,           f ≥ (120p−1)/119.

Clip lower bounds at zero. For p close to one the fidelity conclusion is uniform on inputs by the finite dimensional norm bound. Writing v=v₀ and allowing arbitrary spectators, the operator error relative to the ideal map into the sector with memory v is at most 4√(1−f). This follows by summing the squared normalized Hilbert–Schmidt residuals in **both** sectors. The experiment locates the quantum data as well as the action, with no classical premise about route occupation.

## 5. Replay and falsification

~~~sh
python3 -B occurrence.py "$OBELISK_LANG"
python3 -B continuity.py "$OBELISK_LANG"
python3 -B coherent.py "$OBELISK_LANG"
lean Coherent.lean
~~~

The Python replay verifies the supplied section, the native transitive action and integer spectral statements. [Lean](Coherent.lean) checks the ranks, trace, local quadratic cost and denominator-cleared implications. The state discrimination argument uses a square-root measurement, standard in symmetric ensembles. The dual inequality above supplies its proof here. Compare Eldar and Forney, [On quantum detection and the square-root measurement](https://arxiv.org/abs/quant-ph/0005132). The specific contribution is the reduction of the ordered 120-actor direct-sum experiment to these four spectral terms and the distinction from its phase-randomized version. Neither experiment has been performed on hardware.

The exact nonlinear law can fail if x has an arbitrary phase relative to the bypass. The private opposite-sign law tolerates a fixed unknown phase per x if the two choices remain opposite. The eight-root inequality uses the specified lift relative to the bypass. Revealing the requested command to the output apparatus lets the entire procedure succeed with h=0. A phase applied to every possible internal carrier, including any replacement, also fails to distinguish those carriers. The interventions above must be **selective for a physically specified sector**. They trade the premise of a classical event record for the premise of a support-selective controlled action. No sharp occupation number can convert a coherent superposition into an observed count of events that were never recorded.
