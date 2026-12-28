
# Charge and otherness

[Interactive experiment](charge.html) · [Derivations and tests](output/pdf/charge.pdf) · [Reproduction commands](#replay)

A two-port transport can change in exactly one nontrivial reversible way while preserving its action on every Hermitian form, under the whole-group hypotheses below. An alternating pair distinguishes the two choices in a phase comparison. In a charged spherical model the corresponding field sign cancels from the gravitational response.

Open the experiment and select **Reverse charge**. Then select **Zero charge**. Reversal leaves the tidal curve in place, whereas removing the field moves it. The lower panel varies the cost of a separate measurement while keeping the geometry fixed. It illustrates why a detector cannot set a universal coupling without an independent physical calibration.

## Results and assumptions

| Question | Result | Scope |
|---|---|---|
| Which transformation can preserve every Hermitian reading? | Besides the identity, only $C(U)=U/\det U$ | Full complex linear group with determinant of modulus one. Continuous group automorphisms acting trivially on each induced Hermitian transformation. Only dimension two admits this extra rule for $d\ge 2$. |
| Which measurement reads the sign? | A coherent comparison of alternating pairs sees the relative determinant. Its imaginary part changes sign. | Requires common endpoints, fixed orientation and a phase reference. The scalar phase of an isolated state is invisible. |
| Must electrical and stream energy couple equally? | Yes on the tested radial field range, given the hypotheses on PDF pages 5–7. | Requires one smooth geometry, Lorentz covariance, strictly local field data, total stress conservation, flat asymptotics and sufficiently varied pulses. Page 7 exhibits pulses for which the inference fails. |
| How sensitive can a detector be? | $3\lvert g\rvert\le 2W$ for equal response in three calibrated directions. A single Bell pair attains it. | Fixed phase queries of total exposure $W$. Arbitrary source-independent operations, without free postselection. |
| How much information must cross the cut? | The optimal log dimension saved per $Ns^2$ tends to $(\sqrt Q-\sqrt{2\gamma})_+^2/2$ in natural units. | A weak independent source approaching the fully mixed state. One memory, purification fidelity, no free flags. A common code for unknown, possibly noncommuting settings uses the least $Q$. |
| What follows for gravity? | The largest compatible nonnegative coupling is $4W^2/(9\ln 2)$ with the stated normalization. | Additional assumption that a physical beam's leading log slot count tracks its area, with a subleading reliability reserve and a separately sized aperture for each beam. No equality law is forced by capacity alone. |

“Otherness” here means the unique nonidentity automorphism over the specified action. The discarded scalar phase is the relevant freedom. Obelisk's original determinant-one joins have $C(U)=U$ identically. The phase extension, coherent access, the spin transport with two independent shear directions, and the identification with electromagnetism all add structure. The classification does not turn a binary swap into a continuous field by itself.

**Why the unrestricted version fails.** If an aperture has to retain every protocol a user can choose, one permitted choice is an unexposed Bell pair. Its marginal stays maximally mixed, so vanishing error requires almost the entire initial memory. Positive focusing would take away a leading fraction of the needed slots. Thus the unrestricted area requirement forces zero nonnegative coupling on an active source. A positive law must specify which physical records have to cross the cut.

## A quantitative test

In the static exterior, measure the signed electric field $E$ from the determinant phase and two orthonormal curvature coefficients $a,b$ of the time–radial and time–transverse planes. For nonzero $E$ the mass cancels from

$$
\widehat\kappa=-2(a+2b)/E^2 .
$$

The reconstruction from simulated quantum means at the finest reported grid produced $f=0.805000010$ against $0.805$ at $r=10$. The four-face averages give raw coupling estimates $0.998347$ at $r=10$ and $0.996646$ at $r=20$ with the calibration chosen for one. The tested analytic metric family is the [charged Vaidya solution](https://arxiv.org/abs/1512.02422) with the [static charged exterior](https://www.damtp.cam.ac.uk/user/tong/gr/grhtml/S6.html). The derivation uses an assumed local response and conserved matter. The simulation uses that response for radial evolution. Neither result establishes that the physical vacuum implements the detector or selects the maximal coupling.

Two provisional numerical error constants failed. The forward transverse face has a predictable radial component of first order in its width. The mass-cancelling ratio amplifies curvature errors. The logs preserve the raw results and separate the extrapolation from the raw readings. The proof concerns a continuum limit. The numerical examples use simulated mean values with no counting noise.

## Replay

Run these commands from the directory containing this README. The numerical and symbolic checks used Python 3, NumPy 2.0.2, SciPy 1.13.1 and SymPy 1.14.0.

    ./replay.sh

Optional Lean checks use Lean 4.36 and a built Obelisk v6 checkout with Mathlib. The five standalone sources use only Mathlib. Their 33 logged statements cover finite identities and inequalities. The continuum, group classification and weak-source arguments are given as paper proofs.

    OBELISK_ROOT=/path/to/obelisk-v6 ./replay.sh

The repository full check passed and [commit ceac0e4](https://github.com/WILLxORxBILLY/obelisk-v6/commit/ceac0e4a57cbd69af78431688a9c2bbad9e34909) reached main. The [integrated module](repository/HermitianDualLift.lean) and [guard](repository/Guard.lean) work in the repository's Hermitian coordinates. The 11 repository theorems include seven identities also in the standalone lift file. They prove the exact kernel and uniqueness of the invariant alternating amplitude, among other results. No claim that the full gravitational derivation has been formalized is made.

| File | Evidence |
|---|---|
| [links.py](links.py) | Exact matrices, two loop orders and phase reversal |
| [field.py](field.py) | General spherical geometry, divergences, constitutive freedom, Einstein components and connection |
| [profile.py](profile.py) | Pulse rescaling, two explicit nonrigid families |
| [probe.py](probe.py) | Exact three-gate identities and 1,000 four-dimensional state tests |
| [compression.py](compression.py) | Finite ranks and the varying-source limit. The finite optimum agrees with [Farber and Gour](https://arxiv.org/abs/2610.14785) in the root-fidelity convention. |
| [lattice.py](lattice.py) | Evolution from flux, shared links, angle and charge controls, net determinant on a cube |
| [from_readings.py](from_readings.py) | Recovered geometry from Pauli means with independent oblique consistency check |
| [invariant.py](invariant.py) | Four-face measurement of coupling and mass with two signs, two radii and a neutral control |

The HTML runs offline. To repeat its UI tests with Node and Playwright, run `node check_ui.cjs`. An optional environment variable `CHROME_PATH` can supply a Chromium executable. To rebuild the PDF use `python3 build.py` with Tectonic, pypdf and ReportLab. The PDF contains source links and notes on normalization.

Verify the archive contents with `shasum -a 256 -c SHA256SUMS.txt` before regenerating any files.
