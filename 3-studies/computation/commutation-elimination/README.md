# Canonical elimination of competing commutation structures

Obelisk · 17 December 2026 · [Proofs](RESULTS.md) · [3D explorer](index.html) · [Calculator](fast.py) · [Core algorithm](eliminate.py)

**The test is to keep a competitor alive while making the calibration form fail.** Two parity bits per fundamental dependency decide whether this can be done. If it can, independent wedge constraints remove every remaining rival. The resulting record depends on the input relationships, regardless of the basis or witness used to compute it.

## Scope

Use the [fixed Obelisk experiment](Contract.md). There are n cells, m=4ⁿ labels, minimum price q=2ⁿ and a universe U of sorted compatible triples (a,b,a XOR b), where a and b are distinct, nonzero and orthogonal under the paired-bit calibration form B. All future additions from U are allowed. Write β for the minimum common local dimension of arbitrary calibrated devices. A triple t is free above S if

    β(S ∪ T) = β(S ∪ T ∪ {t})    for every T ⊆ U.

The set of free triples is the full record C(S). A live triple admits a distinguishing T. Free triples stay free under further additions, so adding the entire record preserves every future price. Conversely equal future prices imply equal records by definition. This is the earlier Future Closure Theorem.

The new elimination gives three levels of information.

* It calculates the exact predictive record for whether β remains at its minimum, on every input.
* For the model using arbitrary native alternating commutators it calculates the exact record for all prices. Here a native commutator is a sign (−1)^K(x,y) bilinear in the original label bits.
* For arbitrary devices it gives the full record when the order certificate applies or when word equalities and minimum-price separations cover all targets. [The Double Deletion Theorem](RESULTS.md#the-double-deletion-theorem) proves this for 1,596 further instances. The general all-device problem remains open as an efficiency question.

The record is canonical for the fixed label coordinates. Choosing a basis affects intermediate work. Reordering the input, choosing different elimination pivots or taking a different valid separating circuit cannot change the exact membership set. Relabeling by a symmetry of B carries the set along with the labels.

## The four-cell calculation

[Search output](fast.log) · [Machine-readable witness](five.json) · [Independent check](verify.log) · [8K matrix view](plates/forms.png) · [8K proof order](plates/lines.png)

Start with (16,64,80), (17,68,85), (1,16,17), (4,64,68), (5,80,85). The original B-sign shortcut misses (1,4,5). The program receives only those five inputs. It finds the missing target and the second form K itself. This witness differs from the earlier hand-built example. The 23 free form bits describe 8,388,608 possible forms including zero. The targeted search used 26 rank evaluations and one competing branch. The closure is exactly the five inputs. Every other one of the 5,355 triples is live.

| Stage | Viable forms including zero | Actual β |
|---|---:|---:|
| Five inputs | 8,388,608 | 16 |
| Seven added lines close the distinguishing cycle | 65,536 | 16 |
| Fifteen further independent wedge directions | 2 | 16 |
| Add (1,4,5) | 1 | ≥32 |

The two remaining forms before the last step are zero and K. K is nonsingular. After the last step only zero remains. The last price is a lower bound. No minimality of the 22 additions is claimed.

## Checks and limits

| Experiment | Finding | Reproduction |
|---|---|---|
| All 32,768 two-cell selections | Exact native and minimum records matched the independent enumeration. Six full records differ from the native prediction | [reference.py](reference.py) · [reference.log](reference.log) |
| Two-charge test on synthetic binary systems | 4,000 systems × 64 extensions checked. 263 separations required a path between differently charged circuits | [charges.py](charges.py) · [charges.log](charges.log) |
| Three-cell comparisons | 359 of 360 generated instances fit the independent sign-enumeration budget. All 359 matched. In 92 the native and minimum records differ | [verify.py](verify.py) · [verify.log](verify.log) |
| All double deletions | 370,770 live and 131,970 free decisions. In 1,067 inputs the original B was viable and still missed live targets | [pairs.py](pairs.py) · [pairs.log](pairs.log) · [8K plot](plates/pairs.png) |
| Arbitrary-device verification | Every one of the 44,190 extra free decisions followed from word identities | [all_devices.py](all_devices.py) · [all_devices.log](all_devices.log) |
| Calculator boundary | The general test leaves 289 targets open on the earlier 26-line family | [check_examples.py](check_examples.py) · [cli.log](cli.log) |

The 26-line example is deliberate. Its native forms have collapsed to zero. The earlier direct-record package independently proved the 289 external targets live using lifted Pauli devices and commuting cliques. The generic competing-form solver does not import that special answer. The six exceptional two-cell inputs likewise require the earlier intermediate-price analysis. The archived comparison data in regression.json comes from direct-record. It is used only by the reference check.

There are at most 2ᵏ branches, where k is the surviving binary form dimension. The [Defect Bound Theorem](RESULTS.md#the-defect-bound-theorem) bounds k by both n(2n−1) and the excess incidence nullity. This gives a fixed-parameter algorithm for the competing forms. Worst-case polynomial time in the explicit label count and an unrestricted all-price elimination are still unproved.

## Run locally

All commands below run inside this directory. The Python code uses the standard library. Use Python 3.9 or newer with assertions enabled. The two optional C++ helpers handle group tables. Use modest caps for the explicit label count because each table name stores m transitions.

    python3 -B fast.py
    python3 -B eliminate.py 3 pair24-42.json --full
    c++ -O3 -std=c++17 probe.cpp -o probe
    c++ -O3 -std=c++17 table.cpp -o table
    python3 -B fast.py 3 pair24-42.json --words 60000
    python3 -B fast.py 3 central16.json --order 60000

Without arguments fast.py reruns the five-input example and saves five.json. For a file input the calculator returns live, free and unresolved lists for full β. Only full_exact=true certifies an entire full record. The separate floor_unknown list flags incomplete minimum-threshold work. The optional --branches limit counts competing branch evaluations, excluding rank checks and B. The core eliminate.py returns the two liveness lists for the minimum threshold and native model. Its default cap is 256 competitors. For complete=false both lists are certified lower bounds on liveness for those respective models. They must not be interpreted as full β classifications.

For the finite audits, run charges.py, reference.py, pairs.py, all_devices.py, verify.py and check_examples.py in that order after compiling the two helpers. Each prints its results to standard output. Saved outputs use the same names with .log except check_examples.py, which writes to cli.log by redirection. Regenerate the self-contained HTML via render.py. The optional browser check uses Playwright, PW_PATH and CHROMIUM via browser.sh. [browser.log](browser.log) covers all 24 stages and mobile and desktop layout. The SVG and 8200 × 5860 PNG exports are in plates/.
