# Track T · Native geometry and transport

**Passive result, g=0.** On the actual odd-ring grid with mean faces the pooled sensor is jointly observable for every n≥2. See the [all-size hand proof](passive/JOINT.md) and [evidence ledger](passive/README.md). It needs no spectral separation, new meter or exchange change.

[Prime theorem plate](passive/primes.pdf) · [Passive interactive atlas](passive/atlas.html) · [Horizon plate](passive/horizon.pdf) · [Sharp fast precision](passive/SHARP.md) · [Publication plate](passive/passive.pdf) · [Staircase bounds](passive/STAIRS.md) · [Complementary path inverse](passive/LIFT.md) · [Sibling handoff](HANDOFF.md)

**Every prime size has the full staircase.** [The computer-assisted proof](passive/PRIMES.md) gives rank min(n+k(n−1), n(n+1)) through every order k. The order-(n+1) kernel is a line. The [semiprime theorem](passive/SEMIPRIME.md) proves sharp recovery at n+2 for every odd semiprime. The [last slow column](passive/IMPULSE.md) gives sharp recovery at n+2 on every odd prime power and at 3p^a for p≥5 prime. [RESIDUAL](passive/RESIDUAL.md) computes the first residual digit and [TRIPLE](passive/TRIPLE.md) proves maximal rank through n at 3p. For every size the [uniform saturation bound](passive/MIRROR.md) is n+O(√n), so the ratio of the last order to n tends to one. The [odd-size prefix](passive/PREFIX.md) is maximal through at least n+1−ceil(2√n). General composite timing is open. See [even sizes](passive/EVEN.md), [cut factors](passive/CUTS.md) and [the earlier composite prefix](passive/RECOVERY.md).

**Composite grids.** [Rational residuals at every digit](passive/BOUNDARY.md) give a cubic precision bound for detecting either outcome at a specified size. The [odd transfer calculation](passive/TRANSFER.md) reduces order n+1 to [η rows on η+1 columns](passive/CARRY.md). [Prime squares](passive/SQUARE.md) admit a further binary test using polynomial arithmetic of degree O(√n). It certifies the full formula at 169, 961 and 1369 rings. The [tower result](passive/TOWER.md) and [power-of-two result](passive/DYADIC.md) prove maximal growth through order n−1 at all powers of the primes up to 19. The exact composite timing question remains open.

## Earlier work with exchange

**All-size recovery with the original pooled sensor.** If the arena allows choosing partner exchange, [one fixed strength outside a finite exceptional set](exchange/FIXED.md) recovers the whole state on every given strictly ascending host with mean faces. On rational rings, [one periodic two-strength schedule with explicit rational times](exchange/CYCLES.md) guarantees recovery within n²−n+2 cycles, using only boundary snapshots. The timing ratio depends on the host. This uses an added control.

[Exchange results and claim ledger](exchange/README.md) · [Interactive blind curve and switch](exchange/atlas.html) · [Exchange plate](exchange/exchange.pdf) · [Controlled decoder](exchange/CONTROL.md) · [Sibling handoff](HANDOFF.md)

At two rings the [complete phase diagram](exchange/PERSISTENCE.md) has exactly one positive blind strength per ratio. Even the standard host loses one dimension there. A single switch repairs it in the minimum five snapshots. At n=2…7 the periodic schedules attained the minimum n+3 snapshots. Their exact inverse gain enclosures expose a severe noise cost.

## Free transport at g=0

**Strictly ascending rings and arithmetic mean faces do not force pooled observability.** The first counterexample is at three rings. Two distinct proofs certify a real root where both sheets individually return nonzero signals and the sum vanishes at every time. The exact odd-ring theorem above requires its specific arithmetic.

[Interactive atlas](atlas.html) · [Print plate](plate.pdf) · [Source and claim ledger](LEDGER.md) · [Sibling handoff](HANDOFF.md)

![Rank, shared rates, overlap and finite-window noise](plate.png)

## What is forced

| Result | Domain | Proof |
|---|---|---|
| One-dimensional loss only at the last predicted increment | Four isolated real examples at n=3…6, g=0 | [Exact certificates and minimality](COUNTEREXAMPLE.md) |
| Punctured neighborhoods attain the entire staircase. Sensitivity vanishes linearly | Same examples. An observable rational n=3 neighbor costs >10²³ in worst inverse gain at T=1 | [Local theorem](LOCAL.md) |
| One free cut-current amplitude at any nonzero blind eigenvalue. Exact joint test including rectangle resonances | All strictly ascending rings with mean faces, n≥2 | [Transport §§1,3](TRANSPORT.md) |
| Rank n+k(n−1) for k≤⌊n/2⌋ by simultaneous first arrivals | Positive ascending affine rings, including the actual standard grid, and geometric rings | [Transport §2](TRANSPORT.md) |
| Finite-window and cluster bounds, exponential weak directions, low-order contrast | Known generator, calibrated norms and clocks | [Stability](STABILITY.md) |

**Collision and minimal repair.** On the certified line, adding one independent scalar reading such as the E apex amount restores recovery. On the four admitted sheet-presence cases a single additional bit suffices. With the original observation alone no later free evolution repairs the collision. Under a shared rate the relevant quantity is independence of sensor images on the entire eigenspace.

**Open boundary.** The all-n late-rung claim for r_i=2i+1, the complete set of exceptional strengths beyond n=2, and physical realization remain open. These counterexamples do not decide joint observability for all rational strictly increasing rings. [Next reduction and calibration requirements](HANDOFF.md) specify exactly what still has to be checked.

## Reproduce

Use Python 3.12 with [requirements.txt](requirements.txt). The two existence proofs alone require only SymPy and mpmath. Run without Python optimization, because the checkers use assertions. From this directory run

```sh
python3 certify.py
python3 independent.py
```

Use `python3 certify.py --find` to regenerate the rational centres from the supplied approximate seeds. No trust in the search is required. `boxes.json` and the polynomial equations define the actual roots. The verifier checks inequalities for the whole box without rounding any inequality to floating point.

For full replay install the Python dependencies, Chromium for Playwright, Lean 4.36.0 and Cargo with Rust 2021 support. Have lean and cargo on PATH. The ZIP includes exact copies of hosts.py, evaluate.py, the original Rust interpreter source and the documented core stand-in. The toolchains and external packages are separate dependencies. From the unpacked track-t directory use

```sh
sh replay.sh
```

In a repository checkout instead use `sh replay.sh /absolute/path/to/obelisk-v6` from new/track-t. Inputs are checked against pinned hashes. The scripts regenerate the local outputs and create an isolated .runtime.* build directory. For an independent native run use `sh native.sh ../.. /path/to/new-build-dir` in the checkout. This compares all ten JSON receipts byte for byte. For ZIP export from the committed branch run `python3 bundle.py /absolute/path/to/obelisk-v6 /path/to/track-t.zip`. The archive includes REVISION and SHA256SUMS. Open passive/atlas.html, atlas.html and exchange/atlas.html locally with scripting enabled. GitHub's source viewer does not run the interface.

### Verification record

A fresh ZIP replay of implementation c2ecb959 ran to completion on Python 3.12.14, Rust 1.101.0, Lean 4.36.0, Playwright 1.62.0 and Chromium 156. The five Lean lemmas used propext, Classical.choice and Quot.sound, with no sorry. The Rust runs returned 13 and 9 satisfied judgments. This uses the actual historical evaluator with the core shim, not a restored full v8 build. The exact checks covered four boxes, the independent three-ring density proof, the rational neighbor, the standard grid through n=8, and eight rival/host choices at n=4. The two numerical Gram passes at 65 and 90 decimal digits agreed within relative tolerance 10⁻¹⁰. The offline atlas passed all ten host choices, extreme controls and widths 360, 768 and 1280. The headless check injects the self-contained document into Chromium. The managed browser disallowed direct file-URL navigation.

A second fresh ZIP replay at implementation [c3eaaff9](https://github.com/WILLxORxBILLY/obelisk-everything/tree/c3eaaff988668dc2b79084f033a33277ed6d7ebc/new/track-t) passed the original and exchange suites. Every listed SHA256SUMS entry still matched after regeneration. The additional tests included two symbolic determinants, four positive-strength boxes, the constructed grid inverse on 166 basis inputs across n=2…7, the tolerance certificate, twelve periodic inverse enclosures, eight symbolic preparations, the second atlas at three widths and eight more Lean components. The three Rust receipts gave 13+9+15 satisfied judgments. The final documentation update leaves the executable inputs unchanged.

The passive suite at [3b9b2670](https://github.com/WILLxORxBILLY/obelisk-everything/tree/3b9b2670a3c88334f7a5ddfa8cd154d3ea93283b/new/track-t/passive) ran from a fresh ZIP using [these commands](passive/README.md#checks-and-scope), exit status 0. All manifest entries matched before and after regeneration. The new Lean components check with Std, using only the axioms listed in [lean.txt](passive/lean.txt) and no sorry. All 49 native judgments across the four historical and current fixtures were satisfied, including 12 for passive/line.obl. The full passive theorem has not been formalized in Lean or independently peer reviewed.
