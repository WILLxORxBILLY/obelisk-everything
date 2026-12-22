# Conditional coherence of the positive signed power

**The unrestricted $1/e$ bound remains open.** I found a sharp failure of the near-optimal-energy shortcut and an entropy estimate that specifically uses the actual power. There is no construction here with a persistent energy advantage. The five-direction incidence star gives the weakest bound among all five-site geometries in the flat example.

[General proof](Proof.md) · [Finite certificates](Certificates.md) · [Interactive block explorer and Hilbert projection](explore.html) · [Lean](Probe.lean) · [Axiom audit](audit.txt)

![Block geometry, spectral power and conditional entropy](overview.png)

## Question and scale

Use the [previous normalization](../README.md) on a single odd cube component, $M=2^{r-1}$, $B=\|T\|$, $H=T/B$, $k=Mr$. The target is $\lim_r\max_\sigma B^2=1/e$. The positive half $\rho^+=H_+^{2k}/\operatorname{Tr}H_+^{2k}$ has the even power's diagonal $p$. Put $s=M(\ln r)^\gamma/r$ for fixed $0<\gamma<1/10$. The [prior proposal](../README.md#4-next-foundational-reduction) asked for the singleton gap $G=H(p)-\sum_i c_i(\rho^+)$ to be $O(s)$. This would control the effective number of levels at a stronger scale than the [necessary Bell test](../../Proof.md#3-a-necessary-condition-at-the-actual-power). It would still leave the Bell eigenvectors to control.

## What the actual power buys

For any rival state $\tau$ of at least the same signed energy,
$$
 S(\tau)\le S(\rho^+)+2M/(r-1)+e^{-(2-\ln2)M}.
$$
Every completion of the full conditional singleton record has that energy. Thus its maximum possible entropy differs from the actual entropy by $o(s)$. The proof in [§3](Proof.md#3-a-bound-special-to-the-exact-power) compares the even power with an exponential on the entire spectrum.

For any fractional cover $w$ let $G_w=H(p)-\sum_A w_A C(A)$, where $C(A)$ is the conditional coherence on block $A$ after observing the outside bits. The exact bound is
$$
 S(\rho^+)\le G_w\le G.
$$
The excess over $S(\rho^+)$ is a weighted sum of conditional mutual informations with the purifying system retained. [Section 7](Proof.md#7-exact-location-of-the-loss-with-quantum-side-information) separates three nonnegative quantities controlling $G_w$ up to $o(s)$. They are the log partition function, the signed energy deficit multiplied by $2k$, and this information sum. The latter two are additional demands of the local entropy approach.

## Finite positive powers

| Quantity in nats | Three directions, maximizing class | Five directions, flat signing |
|---|---:|---:|
| Power index | 12 | 80 |
| Singleton $G$ | $0.329509824\pm10^{-9}$ | $3.66705\pm0.04$ |
| Incidence-star $G_w$ | — | $2.48159\pm0.0067$ |
| Five-direction state entropy | — | $1.11694\pm0.00124$ |
| Limiting singleton $G$ as $k\to\infty$ | — | $2.4262833\pm0.000023$ |

All 4,368 five-site choices fall into 11 symmetry classes. The incidence star is uniquely weakest up to symmetry. Every other orbit improves the bound by more than 0.004 nats. Comparing the two best candidates remains unresolved at the certified precision. In the pure-state limit the conditional quantum contribution vanishes but the classical dual total correlation stays positive. The global optimality of the five-direction signing is unknown. [Singleton checks](precision.txt) · [Star comparisons](stars.txt) · [Inversion checks](invert.txt)

## Verification

Run `bash finish.sh` here for the new work, or `bash finish.sh replay` to include inherited tests. This uses Python with NumPy, SciPy and SymPy, Obelisk local and core, Node, macOS sips and the read-only Lean cache. [Canon](canon.txt), [guarded signatures](signatures.txt), [replay log](replay.log), [native results](gap_native.txt) and [visual checks](visual.txt) are included. The inherited floating search emitted matrix multiplication warnings while matching its earlier receipt. The new ordering certificate checks the proposed eigensystems in integer arithmetic. The interactive plots use the five-mode approximation and were exercised in a mock DOM. The static render was visually inspected.

[Lean 4.36.0](lean.txt) ran with a single worker and warnings as errors. [29 new declarations and two imported checks](probe.txt) use standard axioms only. No Lake build ran. Lean covers the finite cover argument, centered Gram expansion, binary determinant and variance calculations, residual and spectral tail implications, exponential majorant, entropy completion implication, order comparison, moment error accounting and recovery logic. Quantum entropy inequalities, the noncommuting high-moment count, convex elimination, interpolation and asymptotics are written proofs. The finite matrix and logarithm certificates run separately. The entire asymptotic theorem has not been formalized.

## 1. What the record forced

For the actual three-direction positive sector, the full singleton record determines the complex state by an injective linear system. The same holds on the five leading positive modes of the five-direction flat signing. The second statement requires an explicit support promise. The actual finite power also has weight outside that subspace. All counts above concern complete conditional matrices. Their aggregate entropies alone are weaker records.

## 2. What it did NOT force

At three directions, uniformly random Z masks and uniformly random even Z masks applied to the actual top ray give identical matrices on every proper conditional block. The global entropies differ by $\ln2$. These examples need not stay in the positive subspace.

At growing dimension put $u=1/(r\sqrt{\ln r})$. For a maximizing signing, allowing transposition, there are states sharing every conditional matrix on at most $\lfloor0.05Mu\rfloor$ sites and all signed power expectations through $2Mr$, with entropy separation $\Omega(Mh(u))\gg s$. Their weights outside the positive spectral interval $[1-3u,1-u]$ are exponentially small. Projecting into the interval makes the support exact and the record match approximate. A separate example obtained by conditioning the actual power on a thin spectral bin commutes exactly with $H$ and has large $G_w$ for every fractional cover. Its mass under the unconditioned power is uncontrolled. [Construction and limits](Proof.md#4-large-gap-arbitrarily-near-the-optimum)

## 3. Exact minimum repair

For the two native states, one extra binary label is necessary and sufficient to recover the entropy. The probability of $(I+X_{\rm all})/2$ is $1/2$ versus 1. These are exact expectation records. A single shot can be ambiguous. [Local recovery](gap-native/repair.out.json) · [Core SHA-256 replay](gap-native/joint-replay.out.json)

For independent dephasing compared with all rivals matching the first $t$ orders of mask moments, the minimum degree for entropy error $o(Mh(u))$ is $\Theta(Mu)$. The upper bound uses $\lceil12Mu\rceil$ and the lower collision uses $\lfloor0.05Mu\rfloor$. This is order-sharp. The optimal constant and a general measurement count remain open. [Proof](Proof.md#6-order-of-the-repair-for-the-dephasing-experiment)

## 4. Next foundational reduction

For one maximizing signing in every sufficiently large odd dimension, bound the pressure $\ln\operatorname{Tr}\exp(2Mr(H-I))$ at the necessary scale $O(s\ln r)$. At that scale this is equivalent to the log-multiplicity target. A proof through $G_w$ also needs the energy deficit and conditional information terms from §7. The thin-band counterexample prevents replacing the exact power by a nearly optimal commuting state. The finite orbit ordering cautions against assuming that the physical stars give the tightest cover. What remains is to exploit the actual weights across the near-top spectral bins, followed by control of the Bell eigenvectors.
