# 18 · The price of passing through

[18-page illustrated report](Notes.pdf) · [Interactive 3D atlas](atlas.html) · [Five-wire STEP](Transit.step) · [Proof map](map.svg) · [Source pins](upstream.txt) · [Previous result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/675bef722f91a06ab444d539277706f13046016c/new/paper-frontier/17/README.md#L1-L7)

**For the last independent sign in the total-call model**
$$
 \tfrac32d^2-O(d)\ \le B(d)\le\ 2d^2+O(d).
$$
Both coefficients have sharp interpretations on the path family. A mere all-rotation causal network needs leading cost 1.5. A reversible linear controller with three complete passes needs 2. The unrestricted coefficient remains open. Neither price is a physical runtime.

![Five carriers and two schedules](wires.svg)

| Question | Proof | Evidence |
|---|---|---|
| Why does one hidden direction cost so much? | [Cyclic lower bound](Transport.md) | [Residence audit](ledger.py) · [Checks](ledger.txt) · [Overtakes](overtake.svg) |
| What prevents three cheap sweeps? | [Flag obstruction](Passes.md) | [Pivot replay](flags.py) · [Data](flaglog.txt) |
| Can any roster cost more at leading order? | [The universal two-route and token theorem](Ceiling.md) | [Tree correction](chord.py) · [Data](chord.txt) · [Map](routes.svg) |
| What word actually achieves the coefficient? | [Construction](Controller.md) | [Compiler](compiler.py) · [Direct generator](sweeps.py) · [Finite transitions](states.py) · [Prices](prices.txt) |
| Is a successful panel enough? | [Exact continuation width](Memory.md) | [Refinement](memory.py) · [Results](memory.txt) · [Ordered sign comparison](probes.svg) |

At dimension 520 the new word costs 534,573 against the earlier 797,233. The direct constructor reached 2,117,677 calls at dimension 1,032 with every column of its final residual checked. These are upper witnesses. The previous exact maximum in dimension ten is unchanged.

## Visual guide

Open the HTML locally. Choose the controller or the three reversal scans. The gold horizontal line is a suffix boundary. Scrub the vertical marker through its exchanges. After each exchange the age and wait plot follows the same residents through the previous and following periods. The second-oldest age plus the greatest wait must stay strictly below the number of cut exchanges. The [events](events.svg) and [clocks](clocks.svg) are the default example, nine tokens and a six-token suffix. The [normalized plot](scaling.svg) uses every fourth dimension beginning at twelve. The left endpoint of the green curve is the finite floor before integer rounding, orange counts the new controller, and blue is the previous construction. Only the displayed family is being compared.

[Three.js](scene.js) · [Layout](index.in) · [Bundle](bundle.py) · [Plates](figures.py) · [Browser checks](browser.py) · [STEP generator](cad.py). The CAD model shows the five positions of dimension twelve through all 157 calls. Each call advances two drawing millimetres axially. Wire centers are nine apart laterally. At an exchange two smooth quartic arcs separate by six in depth at mid-call. Radii are 0.48. The reimported compound has five valid solids. The interactive view scales time and depth separately. Neither model asserts metric geometry of the underlying experiment.

[All-input dependencies](depend.svg) · [Flag pivots](pivots.svg) · [Print source](print.py)

## Verification and scope

The general proofs are written mathematical arguments. They use the earlier root saturation and residual lemmas, a classical line graph characterization, elementary flag elimination and the finite six-vertex lemma from Checkpoint 17. No literature-priority assertion is made. The rank test concerns invertible linear head maps and the stated low-rank endpoint condition. The unrestricted lower bound uses only causal dependence after the algebraic reduction.

[Lean source](Law.lean) · [log](law.log) · [native input](Witness.obl) · [emission](emit.py) · [results](native.json) · [certificate](Witness.cert.lean) · [axioms](cert.log) · [fixture](fixture.json) · [direct reconstruction](panel.py). Lean proves the conditional counting recurrence and checks the 157-call fixture on its eleven unit columns and the eleven probes. The Python replay independently checks all 2,048 guards. The .obl program has seven judgments and includes the raw and endpoint-corrected continuation tests. One deleted call passes the sign comparison even though eight probe masks fail. The correction assumes an available ordered representative. No scheduling, physical receipt, Hilbert space or statistical source is inferred.

## Replay

Use the full checkout with the referenced Git objects and [inherited build dependencies](../README.md#reproduction-and-proof-scope). The standalone source archive does not include the repository history. Use Lean 4.36.0, the pinned Rust build and the inherited comparison stand-in. The native certificate drops only the unused unavailable StandardComplexity import. The checked environment has NetworkX 3.7, CadQuery 2.7, Playwright, Chromium and GNU/Linux. Install the locked JavaScript dependencies outside the checkout.

~~~bash
work=$(mktemp -d)
cp package*.json "$work/"
npm ci --prefix "$work"
export NODE_PATH="$work/node_modules"
export LEAN36=$(command -v lean)
./verify.sh
~~~

[Replay script](verify.sh) checks source spans, controller cycles, panel products, continuation classes, Lean, native inversions, chord routing, flag tests, temporal networks, CAD round trip, browser interaction and the generated vector outputs. STEP and raster previews are compared by construction and inspection rather than byte identity across graphics engines.

The recorded replay checked 20 imported modules, 86 certificate statements and seven native judgments with their separate inversions. Both Lean logs passed the check for errors and `sorryAx`. Browser tests checked 220 event endpoints and both export controls. Rebuild the illustrated reading copy with `python3 print.py Notes.pdf` using Inkscape, Pandoc, XeLaTeX and the Liberation and DejaVu fonts. The hyperlinks pin the proof commit.

**Next decision.** Either prove that a near-optimal short word necessarily admits three almost-complete passes after a cyclic rotation, or exhibit and analyze the missing class. The flag proof quantifies how many wires must be missed to beat coefficient two with a fixed head. The second priority is the exact maximum at twelve.
