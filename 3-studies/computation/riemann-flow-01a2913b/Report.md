# What the record determines

[Interactive study](explorer.html) · [Riemann proof](Riemann.md) · [Navier–Stokes proofs](Flow.md) · [Verification](Evidence.md)

I took Riemann to mean the Riemann hypothesis for ζ, and Navier–Stokes to mean the unforced, incompressible 3D periodic smoothness problem. Both are addressed as mathematical problems in their own settings. The [Obelisk recovery theorem](../../obelisk-v7/core/Obelisk/Recovery.lean) supplies the question. Which inputs agree on the present reading, and can an allowed further interaction distinguish them?

The [previous boundary study](../selection-01a2913b/Reading.md) separated the size of a realization from the history one can read. Here the question is whether the interaction responsible for a given response can be reconstructed. The two problems yield different answers to this same question.

## Riemann

Form a real matrix from values of the completed log derivative strictly inside the absolute convergence region. Each new sample supplies all of its mixed entries against earlier samples. The negative index in the limit counts distinct zeros on the right of the critical line. Every sample sequence tending to infinity with divergent reciprocal sum works, including every tail of the primes. The proof uses an involution on the actual zero coordinates and a density argument. The coordinates are used for the proof alone.

On the actual ξ function both tested 48-sample schedules give positive definite matrices. On a matched synthetic family the first four readings coincide exactly while the final index differs. Even all 16 initial positivity decisions agree. It is the 17th prefix that first exposes the quartet. A general construction proves finite ambiguity among even functions obeying the same strip constraint. It does not preserve the arithmetic Euler product.

The outstanding mathematical requirement is uniform positivity of every prefix for ξ, or a certified violation. [Derivation and countermodels](Riemann.md)

![Riemann calculation](preview.png)

## Navier–Stokes

Two fields can have the same power at every mode and opposite signs of enstrophy growth. On 128 exact examples Obelisk finds 14 instantaneous stretching values and 16 states under all sign interventions. Each state contains exactly the eight half-period translations of one field.

For generic finite Fourier cubes the analogous continuous experiment recovers all phases up to spatial translation. A triple difference of scalar stretching readings isolates each triad. At most 12(m−3) settings suffice for m conjugate mode pairs. The four-triad example reuses readings and takes 38 settings. It succeeds on every one of 256 translation-fixed quarter-turn inputs.

The unforced full equation has a different test. Starting with a bound B on enstrophy, observe the signed transfer minus a portion of viscous loss using a cutoff proportional to B/ν². Double the allowance when the integrated reading reaches B. A finite-time singularity is equivalent to infinitely many of these stages finishing in finite time. The missing step is to exclude such accumulation for arbitrary smooth data, or construct it. The phase experiment requires controlled interventions. The continuation test instead reads the true solution, without interventions. [Derivation and resolution obstruction](Flow.md)

![Fourier interventions](flow.png)

## What carries back to Obelisk

The sharper comparison is between two ways to obtain a mixed reading.

* For the completed log derivative, two individual samples already determine their mixed entry. The analytic identity supplies it for free. The obstruction lies in extending finite positivity to every prefix.
* For the fluid, the spectrum leaves out the three-mode interaction. A measured third difference cancels all other terms. The complete response determines the field within the chosen fixed-amplitude family up to translations. The allowed interventions determine which distinctions count as the same state.

In particular, the translation calculation identifies a geometric equivalence class from agreement of response functions. Spatial Fourier geometry and the PDE were supplied to this experiment. The calculation does not derive physical space or time from the Obelisk primitive. It establishes exactly what survives after the specified observations discard an origin.

These are research derivations and reproducible calculations. Neither Millennium problem is resolved, and no priority or independent peer-review claim is made.
