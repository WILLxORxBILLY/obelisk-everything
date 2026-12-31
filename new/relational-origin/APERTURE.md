# Where did the change happen?

[Animated trajectories](aperture.html) · [44 · Coupling](REPORT-44.md) · [45 · Selection](REPORT-45.md) · [46 · Hidden installations](REPORT-46.md) · [F1–F22 and all 32 words](APERTURE-LEDGER.md) · [Blueprint and Dynamics fixture](aperture/README.md)

**The bare comparison rules leave room for a false receipt.** A stronger positive result is available when the implementation is open to intervention. A rank-eight transfer built from eight fixed turns on two orthogonal copies of the bank forces equal changes on both sides exactly when the full transfer and any seven distinct single-gate omissions are reciprocal. This does not specify the actor of any turn. No prescribed order of physical activation follows.

## First experiment · Withhold a gate

Compare the two probe directions across the diagonal. In the [native matrices](aperture/joint.json), three implementations agree on every ordinary input. On stationary 23 and 255 both final banks even agree. Suppress the first actor and run again.

| Paired cube | Split control |
|---|---|
| ![Reciprocal omission](evidence/ap-paired.svg) | ![Nonreciprocal omission](evidence/ap-matrix.svg) |

The split circuit fails on six omissions. An honest single changed recipient supplies a receipt through its before and during values. At a stationary aggregate, observing the old and new numbers alone cannot do so. A fixed observation point, the two-bank circuit model, minimal number of turns, real interventions and physical attachment have separate roles. [The proof and counterexamples](REPORT-44.md) show which inferences survive removing them.

## Second experiment · Let the relationships choose

The actual operators from Dynamics have 176 admissible hidden frames. These fall into two symmetry classes. At stationary input 23 the local rule sees a unique center on one graph. On the other, a symmetry interchanges the only two active sites.

| Four active sites | Two active sites |
|---|---|
| ![Cube with unique selected center](evidence/ap-cube.svg) | ![Other frame with indistinguishable pair](evidence/ap-dense.svg) |

After one batch the cube still has three leaves to serve. Its residual and receipt are visible separately. The other frame has already delivered the entire batch.

![First actual transfer](evidence/ap-center.svg)

In the [offline explorer](aperture.html) press **Play** or step by batch. Try 255 to see eight simultaneous transfers on both graphs. Try zero for a silent input. The four preparations marked native come from [repeated evaluator calls](evidence/ap-native.txt). For all 16 stationary inputs the viewer computes eligibility from the same relational rule. Motion shows a change across a batch. It establishes no finer ordering inside a batch.

## Third experiment · Allow one more exit

At 23 on the 20-edge graph, admit a single inverse before completion. One forward move and that inverse now give an arbitrarily long unpaid path for the demand that both sites be served. Change the obligation to either site and the first real hit already suffices. A copied receipt can still defeat the latter requirement.

| Immediate return | Same-value substitute |
|---|---|
| ![A two-state avoiding loop](evidence/ap-diamond.svg) | ![A shadow can avoid the bound target](evidence/ap-shadow.svg) |

The diagram shows the actual remaining and delivered profiles. Only transitions to the intended bank count. **Fixed priority 7** is an externally oriented comparison case. The graph itself does not distinguish 7 from 16 at this input. The staged guard can be weakened as long as no reachable unpaid termination or infinite extension remains. See [42](REPORT-42.md) for exact shortcut rules and [46](REPORT-46.md) for decisions with hidden installations.

A separate experiment in 46 grants the four common sites as an unordered set. It then **can** single out 16, yet after that actual hit the remaining legal commands of the twins are disjoint. One initial distinction suffices for the two possible active supports. A deterministic full order needs three initial alternatives. The two-hop circuit has richer access because it reads the actual installed neighbor relation.

## Fourth experiment · Repeat at a stationary public state

![One of twelve controller orbits on the cube](evidence/ap-rotor.svg)

Each step here supplies exactly one service. The retained controller states must encode enough orientation to cover every actor from every start. The least number is the faithful symmetry group size times the smallest number of actor cycles of one of its elements. It is 96 for the cube and 128 for the other frame at 255. The [proof](REPORT-45.md) constructs both bijections. This controller has a different job from the one-way transfer. Neither the viewer's playback timer nor its cursor is a controller input.

## Replay

Extract the bundle and follow `START.md` for Rust and Cargo 1.90. With Python 3.12, Lean 4.15.0 and `B` pointing at the absolute path of the built evaluator, run from `new/relational-origin`

```sh
bash aperture/replay.sh --visual
```

Set `LEAN415` for a nonstandard Lean path. The visual suite uses Python Playwright and Chromium, with `CHROMIUM` optional. Omit `--visual` to skip only the browser regression. The standalone HTML needs no installation. The full replay regenerates the two data packets and native expressions in memory. It compares outputs to committed files and checks the printed theorem dependencies. [Replay script](aperture/replay.sh) · [Bundle source](direction/bundle.py)

| Evidence | Scope |
|---|---|
| [Omission.lean](aperture/Omission.lean) · [dependencies](evidence/ap-Omission.txt) | Rigidity from the two transfer factorizations, independence, paired transports and defect identities. The matrix reduction and sharpness argument are written proofs |
| [Guard.lean](aperture/Guard.lean) · [dependencies](evidence/ap-Guard.txt) | A dual-bit swap, undo, availability, two-batch clearance and persistence of a symmetry under deterministic feedback |
| [Omission audit](evidence/ap-omit.txt) | All one-, two- and three-turn circuits over a plane excluding zero actors, plus eight-dimensional negative controls |
| [Group audit](evidence/ap-twins.txt) · [local steps](evidence/ap-guard.txt) | All orthonormal frame alternatives, relabelings, static prices, recurrent controllers and all premature inverse permissions on stationary inputs |
| [Native packet](aperture/joint.json) · [shadow judgments](evidence/ap-shadow.txt) | Paired matrix columns, same-body iteration, calibrated sparse differences, twelve individual reversals |
| [Visual regression](evidence/ap-visual.txt) | Eight SVG plates, both trajectories for all stationary inputs, 27 probe panels, eight permission cases, 28 controller laps, three widths, motion and pause |

Earlier work includes [Reports 42–43](SERVICE.md) on the rational PairFold deadline. Its ten values solve the observation problem under the stated acquisition contract. The binary theorem above does not assume the rational fold is itself a transvection. The [premise ledger](APERTURE-LEDGER.md) identifies where a physical bridge would still have to be supplied.
