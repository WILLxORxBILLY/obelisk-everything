# Operable Dynamism Probe: Live Canon $D$ under Declared $Q^*$ and Running $H$

**Experiment ID:** `operable_dynamism_probe`
**Founder Rulings:** `[R-041]`, `[R-042]`, `[R-045]`, `[R-046]`
**Status:** `explore`
**Verdict:** `PASS`

---

## 1. Purpose

Check the live canonical dynamism $D = L_2(1 - L_3)$ for prepared states under declared excitation capacity $Q^* > 0$ and running generator $H$ as ratified in `[R-046]`.

Under `[R-046]`:
* $L_1$ is binary: $L_1 = 1$ when the system state is defined with respect to the apex, and $0$ otherwise.
* $L_2 = \eta / Q^*$ where $\eta = \operatorname{Tr}(R)$ is the excitation above rest.
* $L_3 = L_{3,\text{mpc}}$ computes stasis/entropy from motion against the running generator $H$, state purity, and spatial connectivity $\kappa_{\text{conn}}$.
* $D = L_2(1 - L_3)$ gives a concrete, single operable readout of system dynamism.

---

## 2. Experimental Setup

We construct an 18-cell `ObeliskSystem("Fixed A", ...)` with default `reference=None` (legacy cell-span path, supporting the prepared-readout regression rather than an `[R-038]` `ApexReference`-enabled run) across three radii bands ($T, M, B$), orders $(18, 14, 36)$, and declared capacity $Q^* = 1.0$.

Five distinct preparations are tested:
1. `rest`: Vacuum state ($\eta = 0$).
2. `stationary_ground`: Ground state eigenvector of stiffness $L$ with $H = L$.
3. `moving_superposition`: Coherent superposition $(v_0 + i v_1)/\sqrt{2}$ against $H = L$.
4. `contiguous_arc`: Contiguous 3-cell footprint along an angular arc (native ports 9, 10, 11).
5. `three_separated_blobs`: Fragmented 3-cell footprint separated by gaps (native ports 9, 12, 15).

---

## 3. Results

Recorded in [`results.json`](results.json) (legacy cell-span path) and [`apex_results.json`](apex_results.json) (declared `ApexReference(apex_alpha=-2.0)` path):

### Declared `ApexReference` Arm ([`apex_results.json`](apex_results.json), `run_apex.py`):
| Preparation | $L_2$ | $L_3$ | Dynamism $D$ | Motion | Purity | Connectivity $\kappa_{\text{conn}}$ |
|---|---|---|---|---|---|---|
| `rest` | $0.000$ | `null` | $0.000$ | $0.000$ | $1.000$ | $0.000$ |
| `stationary_ground` | $1.000$ | $1.000$ | **$0.000$** | $0.000$ | $1.000$ | $0.156$ |
| `moving_superposition` | $1.000$ | $0.809$ | **$0.191$** | $0.500$ | $1.000$ | $0.383$ |
| `contiguous_arc` | $1.000$ | $0.330$ | **$0.670$** | $0.857$ | $1.000$ | $0.781$ |
| `three_separated_blobs` | $1.000$ | $0.964$ | **$0.036$** | $0.828$ | $1.000$ | **$0.044$** |

The [interactive mode projection](replay.html) uses [generated data](replay-data.js) from the Apex preparations and observe–write loop. It plots the coherent mean's squared overlaps with the three lowest computed eigenmodes of $H_A$ and reports the intensity outside those three modes. The positive-time control is recorded in the Apex result file.

---

## 4. Legacy cell-span findings

1. **Stasis Suppression:** When motion against $H$ is zero (`stationary_ground`), $L_3 = 1.0$, which correctly yields zero dynamism $D = 0$ despite full excitation $L_2 = 1.0$.
2. **Fragmentation Penalty:** The fragmented footprint (`three_separated_blobs`) has near-zero spatial connectivity ($\kappa_{\text{conn}} = 0.043$), forcing $L_3 \to 1$ ($0.972$) and suppressing dynamism to $D = 0.028$.
3. **Contiguous Coherent Motion:** The contiguous moving arc has high connectivity ($0.781$) and motion ($0.775$), giving the highest dynamism of the five preparations at $D = 0.606$.

## 5. Separate apex-reference probe

Run `.venv/bin/python -m lab.operable_dynamism_probe.run_apex` from the repository root to reproduce [the apex results](apex_results.json). This exploratory arm uses the same 18 cells, capacity, prepared-state readout and native-port indices. It installs a declared `ApexReference(apex_alpha=-2)` on the `(3,6)` resolved chart with 40 retained interior modes and records its own principal generator `H_A` at `u=0`. The prepared contiguous and fragmented scores are `0.669858` and `0.036476`. The stationary and rest scores are zero to floating-point precision.

A separate contiguous-state propagation at `u=0.05` under `H_A` makes the non-cell intensity rise from `0` to `0.373552` out of total intensity `1` and changes `D` to `0.541454`. The construction audit records the installed apex and the protocol's scope. No interior or exterior field query or observation assimilation occurred, so the full construction audit returns false. These are finite-fixture readings. The legacy results above remain a separate prepared-state comparison.

## 6. Apex observe–write loop

A separate synthetic fixture on the declared Apex chart prepares a Gaussian coherent mixture, evolves under `H_A` for `0.05`, and queries both fields. It assimilates one passive homodyne with retained power `0.5` and a fixed innovation of `0.2`, performs a declared coherent write, and reads `D`. The covariance changed by Frobenius norm `0.064899`, and the complete construction audit passed. The four stages read `D=0.443339, 0.396678, 0.380881, 0.388334`. These are checks of the executed model path.

Holding the final field, Hamiltonian and trial space fixed, the three spatial quadratures gave connectivity `0.550735, 0.550793, 0.550796`. This measures quadrature sensitivity on this fixture. The trial-space approximation remains separate.
