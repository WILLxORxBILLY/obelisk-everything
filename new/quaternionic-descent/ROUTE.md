# How much of the route can leave a record?

There is a sharp distinction between a record the device can still use and a record already out of reach. Under the three-site experiment below, perfect route information in private memory permits mean Bell acceptance **264/527**. If that information has escaped the device permanently, the sharp ceiling is **1/2**. Both allow arbitrary quantum memory. The complete tradeoff and two-qubit attaining family follow below.

This is a mathematical result with exact circuit simulations. The percentages are predictions under the stated trust boundary. No physical device was sampled.

## Port and experiment

Use the original ordered chart in [bank.py](bank.py) and its signed columns in [calibration.py](calibration.py). Extend its 16-dimensional data port with a calibrated two-level path. Write

    J_g = (X^b Z^c) ⊗ J_(g mod 256),   g = 256b + 512c + (g mod 256),
    q₁₀(g) = q(g mod 256) + bc mod 2,    z = 512,    J_z = Z ⊗ I.
    R_g = (I + J_g)/√2   for q₁₀(g)=1.

The first factor uses bits b,c in {0,1}. Its bit of computational-basis path is wire 4. The central minus of the old signed bank, applied **conditionally** on path one, gives J_z. This is a nonzero singular grade of the extended chart. An unconditional minus is still a scalar. A physical path, a chart grade, a physical parity and a spin sign require separate identifications.

Use independent private gap operations W₁,W₂ from [bracket.py](bracket.py), each a uniform grade mask followed by the sampled chronological list of eight or nine charged rotations. The native comparison and reversible productions are in [bracket.obl](bracket.obl). The two facts used below are the following.

1. A uniform mask dephases distinct grade coefficients when device and ideal are compared. The signs are the distinct characters of the nondegenerate comparison form.
2. Conjugation by the sampled rotations sends each fixed nonzero grade to a uniform grade of its type up to sign. The two orbit sizes are 496 charged and 527 nonzero singular. In particular a fixed old route sign returns with probability 1/527. The code's two word counts give one mean fixed point and the orbit's hit degree in each type. Uniform conjugation and transitivity on each of equal, hit and distinct silent pairs therefore give a uniform row. This uses only one-point mixing.

The trusted laboratory prepares five Bell pairs between the port and an isolated reference, then runs three port sites separated by the two gaps. The ideal sites in chronological order are I, G, I, with

    G = |0⟩⟨0| ⊗ I + |1⟩⟨1| ⊗ (−1)^s R_a,   a in the 120 original charged actors,
    or G = J_z.

Actual sites are arbitrary causal quantum channels acting on the exposed 32-dimensional port and private memory. Memory can persist across all sites. Include inaccessible output environments in their isometric dilations. Site choices and initial memory are independent of current trial challenges. Only the port travels through each trusted gap. No challenge register, route tag from the laboratory, reference or copy of a gap may reach the device. Prior history may be fixed. The reference receives the same real ideal schedule W₂ G W₁. The inverse Bell preparation followed by ten all-zero outcomes tests the corresponding ideal Choi ray, since (U ⊗ U)Φ = Φ for real orthogonal U. Write p for its mean success probability. All results concern this port and this experiment.

## A sharp law for records inside and outside the apparatus

Consider an auxiliary diagnostic at the input of site 2. Average over hidden challenges and trace out the trusted reference. The port is maximally mixed and product with the actual incoming memory by the first mask twirl. Give site 2 a uniform random classical path r and maximally mixed data with that same memory. Equivalently, read the entering path in the computational basis and condition on its value. Only this diagnostic reads it. The scored experiment leaves it coherent.

Let A be the remaining private register available for site 3 and E the entire private output already beyond its reach. Neither includes the exposed port or trusted systems. Include all private purification registers in AE. Let D be half the trace norm of the difference of the two conditional states on AE, and d the same on E. Thus 0 ≤ d ≤ D ≤ 1. The optimal binary guess probabilities are (1+D)/2 and (1+d)/2 respectively. Bounds using lower estimates of these distances also apply to subsets of these records.

**Theorem.** Put

    k = 1/527,
    C(D) = (1+k + (1−k)√(1−D²))/2,
    R(C,d) = (C + √(C²−k d²))/2.

Then **p ≤ R(C(D),d)**. Every pair of distances in the stated triangle attains equality with a real device, one reusable private qubit and one escaped qubit. For d=0 the ceiling is C(D). At d=D it reduces to (1+√(1−D²))/2. For example p above 264/527 excludes any perfectly readable private path record at this cut. For p above that threshold,

    D ≤ √(1−((527p−264)/263)²).

### Finite trials with memory

Fix N and a one-sided error probability ε before testing. Draw the gaps freshly each time. Let D̄ and d̄ be the averages of the distances for the conditional experiments given each realized prior history. Suppose independent calibration justifies a per-trial increase in pass probability of at most Δ above the model, conditional on that history. If the observed pass fraction is h, then with confidence at least 1−ε,

    R(C(D̄),d̄) ≥ h − Δ − √(log(1/ε)/(2N)).

Indeed the realized mean of the conditional probabilities is at most R(C(D̄),d̄)+Δ by joint concavity. Conditional Hoeffding applied to each centered success indicator bounds the moment generating function by exp(t²/8). Iterating and optimizing the exponential tail bound gives the displayed correction, with natural logarithm. This allows dependence on earlier trials. It bounds average diagnostics, with no guarantee for every individual shot.

As a design example, 1,014 successes out of 1,024 at Δ=0.005 and ε=0.05 would give a lower bound above 0.94698 and D̄ below 0.449. These numbers are hypothetical. A compromised gap can violate the conditional model even if the observed gate calibration errors are small.

### Proof

Write τ for normalized trace on the exposed port, allowing rectangular operator entries on private registers. The 1,024 signed matrices are orthonormal for τ. For any isometry V from port and memory to port and new memory, comparison against identity on a residual J_y induces effects

    H_y = K_y† K_y,   K_y = τ[V(J_y ⊗ I)],    Σ_y H_y = I.

The last identity is Parseval applied to V and V†V = I. With an incoming memory state σ and Bell residual J_y the pass probability is tr(H_y σ). Any fixed ideal suffix can first be undone mathematically on the output. A common ideal prefix cancels by cyclicity of the port trace. This derivation permits complex isometries.

Expand the first site on the fixed incoming memory as Σ_x J_x ⊗ m_x, purifying as necessary. The first mask kills all cross terms between distinct x in the score. The actual twirled incoming memory for the diagnostic is exactly Σ_x |m_x⟩⟨m_x|. On any nonzero x branch, even fixing the second gap, the rest of the device is a single channel after the first gap. Its guess effects sum to identity. The unknown transformed x is uniform over at least 496 grades. This branch passes with probability at most 1/496. The mask argument only needs the physical slots to be independent of the private settings.

Consider the normalized x=0 branch. Expand site 2 with this incoming memory as

    V₂ = Σ_y J_y G ⊗ e_y,   Σ_y ‖e_y‖² = 1.
    e = e_0,   w = e_z,   a = ‖e‖²,   b = ‖w‖²,   r₀ = 1−a−b.

The vectors are on AE. For either input path i, purify its mixed data by a 16-dimensional reference. Project the output port and that reference onto their ideal output. The resulting private vector is e+(−1)^i w. Indeed G preserves the path, the data trace of every nonidentity original grade vanishes, and the off-diagonal path matrices have zero diagonal. The two private density matrices therefore dominate the projectors on these respective unnormalized vectors, with total residual trace 2r₀.

The real overlap a−b of these vectors is at most √(1−D²), using the branch's distances for now. To see this, use the optimal binary distinguishing measurement with first outcome probabilities P,Q. Cauchy on each outcome bounds the overlap by √(PQ)+√((1−P)(1−Q)), at most √(1−(P−Q)²) by squaring. Hence

    a + kb ≤ C(D) − (1+k)r₀/2.                                      (1)

Let H=H_0 on A for the last site's identity effect, tensored implicitly with I on E. Define

    α = ⟨e,H e⟩,   ℓ = a−α,   β = ⟨w,(I−H)w⟩,   u = b−β.

After second-mask dephasing the identity contribution is α. The z contribution is at most kβ since its 527 possible images all use effects other than H. All other terms together contribute at most r₀/496. Put p₀=α+kβ. For the escaped register, inserting H and I−H on the traced-out A does not change the reduced state. Expanding the two rank-one contributions to the diagnostic difference gives

    d ≤ 2(√(αu) + √(ℓβ)) + r₀
      ≤ 2√(p₀(u + ℓ/k)) + r₀.                                       (2)

Indeed each partial trace of a cross term |v⟩⟨w| has trace norm at most ‖v‖ ‖w‖ by trace duality. Residual positive parts contribute at most half their total trace. The second line is Cauchy. Thus k max(0,d−r₀)² ≤ 4p₀(a+kb−p₀), or p₀ ≤ R(a+kb,max(0,d−r₀)).

On the cone C ≥ √k d ≥ 0, R is concave, homogeneous of degree one and increasing in C. Concavity follows by squaring the reverse triangle inequality for √(C²−k d²), whose cross-term check reduces to k(C₁d₂−C₂d₁)² ≥ 0. Homogeneity gives superadditivity. By (1), adding the pair ((1+k)r₀/2, min(r₀,d)) to the arguments of R pays for at least r₀/2, since R((1+k)/2,1)=1/2. This covers the entire r₀/496 remainder. Consequently p ≤ R(C(D),d) on the zero branch.

Finally R(C(D),d) is jointly concave and decreasing in both distances. This follows from concavity of C(D) and the monotonicity in C. It is always at least 1/2, so it also bounds every earlier nonzero branch. Trace distance is convex under the same branch mixture. Jensen therefore gives the claimed inequality for the actual unconditioned incoming memory. No postselection of a good first site is needed.

### Exact attainment

Take site 1 ideal. For D>0 choose a=(1+√(1−D²))/2, b=1−a, δ=arcsin(d/D). For θ in [0,δ] set

    α = a cos² θ,   ℓ = a sin² θ,
    β = b cos²(δ−θ),   u = b sin²(δ−θ).

In basis order A,E prepare the following tag at site 2 alongside ideal G, coherently controlled by path i.

    e = √α |00⟩ + √ℓ |11⟩,   w = √β |10⟩ + √u |01⟩,
    tag_i = e + (−1)^i w.

The two pure tags have distance 2√(ab)=D. Tracing out A gives distance 2(√(αu)+√(ℓβ))=d. Escape E immediately. Site 3 applies J_z controlled by A. Identity survives with weight α. The residual sign survives with weight β exactly when the second gap returns its grade, giving p=α+kβ. Maximizing over θ gives

    max p = (a+kb + |a+kb exp(2iδ)|)/2 = R(C(D),d).

Choose twice θ as the argument of the indicated sum, which lies between 0 and 2δ. The complex exponential here just evaluates a real trigonometric maximum. D=0 uses constant tags. This proves sharpness. Coherent memory that remains available can partly repair a mark even though a diagnostic at the middle cut can read it perfectly.

## What if a gap leaks its setting?

A separate sharp failure test concerns an early route sign. Put J_z at site 1. Inserting another just before G at site 2 would cancel it without a gap. With the gap, the residual reaching site 2 is up to sign J_Y for Y uniform over the 527 nonconstant singular grades. A fixed J_z correction succeeds with probability 1/527. If site 2 receives quantum side information σ_y about Y independent of the residual Bell input conditional on Y, and no other setting information, the best suffix succeeds with probability exactly

    max_{POVM H} Σ_y Pr(Y=y) tr(H_y σ_y) = p_guess(Y|side information).

For the upper bound fix the independent second gap and apply the isometry effects from the proof to the entire suffix. For equality, measure the side information and apply the inverse of the guessed grade before ideal G. Distinct residuals are trace orthogonal. Thus a leak with m classical messages or an unassisted m-dimensional total advice register has sharp ceiling min(1,m/527). The upper bound uses σ_y ≤ I and the sum of effect traces. Reporting an index for m chosen grades saturates it. A fixed charged first error gives denominator 496. This is the operational conditional min-entropy identity for this restricted displacement model. More general access to the controls invalidates the experiment's independence premise.

## Executable plan

Run from this directory with Python 3.11 or later and assertions enabled.

~~~sh
python3 -B route.py > /tmp/route-replay.log
cmp route.log /tmp/route-replay.log
python3 -B route.py --draw 10 --actor 1 --sign 0 --out /tmp/new-route-plans
python3 -B route.py --draw 10 --central --out /tmp/new-central-plans
~~~

The draw directories must be new. The ten-wire [OpenQASM 2 fixtures](route-fixtures) are fixed simulations. The private export uses two fresh SystemRandom draws per trial. The full plan reveals the settings. Keep it in the trusted controller. Give the tested device only the port at the marked SITE 1, SITE 2, SITE 3 windows, replacing the example bodies by the actual apparatus. Keep fixed timing and isolate the controller, path, gap gates and reference from side channels. A QASM barrier neither enforces separation nor reserves an idle physical window. Executing the full ideal program on one provider only exercises that program. Count losses as failures. Only the ten result bits determine success, including for the dephasing example whose extra classical record is discarded. That fixture assumes a nondestructive computational-basis measurement with no reset.

[route.py](route.py) lowers a charged J with masks x,z′ by selecting a common set bit j. Conjugate X_j Z_j by the network of controlled X to the other x bits followed by controlled Z to the other z′ bits. The remaining overlap parity is even, so no extra sign arises. The ordered chart sign chooses Ry(±π/2). A controlled core uses Ry(t), CX, Ry(−t), CX chronologically with t=±π/4. On path one the identity X Ry(−t) X Ry(t)=Ry(2t) holds. On path zero the rotations cancel. The central conditional minus needs only Z on wire 4. Overall scalar signs of standalone masks can be omitted. The reference on wires 5–9 repeats the same ideal operations.

The replay checks 56,320 basis columns against the calibrated signed chart, parses the emitted gate subset, fuses only the verified four-gate identity, then propagates integer pairs for amplitudes proportional to a+b√2. It traces both branches of a discarded measurement. The optional private dilation in the simulator uses two additional internal bits, absent from the ten public wires.

| Fixed fixture | Exact pass probability |
|---|---:|
| positive, negative, central | 1 |
| wrong relative sign | 0 |
| omitted positive control | 3/8 + √2/4 |
| dephase the path | 1/2 |
| early sign with fixed correction | 0 on this draw |
| feedback given the transformed sign grade | 1 |

For the fixed first gap the transformed grade is 454. Feedback deliberately violates isolation. For the two-bit attaining construction the replay checks a second gap moving z and a sampled second gap fixing z, then weights these cases by the proven orbit counts. Four exact tags include both D=1 endpoints and an interior example with 0<d<D<1. See [route.log](route.log). The internal parser covers this emitted subset only. No vendor transpiler, hardware timing or physical source identity is certified.

## Scope and prior art

[Englert's visibility and which-way inequality](https://doi.org/10.1103/PhysRevLett.77.2154) supplies the ordinary two-path tradeoff. [König, Renner and Schaffner](https://arxiv.org/abs/0807.1338) identify classical-quantum conditional min-entropy with guessing probability. [Continuity](CONTINUITY.md) provides the earlier hidden-intervention analysis. The additional calculation here is the joint sharp boundary for retained and escaped records under the route-extended native action, with an explicit saturator and a setting-leakage test. The operational probabilities constrain a coherent route at exposed cuts. A source replaced by another device with identical accessible process remains indistinguishable. A further identification with a specific source, physical parity or quaternionic microscopic carrier requires independent evidence.
