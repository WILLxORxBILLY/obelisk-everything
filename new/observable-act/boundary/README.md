# The observable act · from evidence to motion

[Try the route replay](Act.html) · [Rotate the contact plate](cad/Contact.html) · [123-solid STEP](cad/Contact.step) · [Full study](../README.md)

**One extra moving Obelisk root makes a locally invisible act observable. A quadratic interaction then selects every legal downhill turn for either requested return sign.** The last implication, from a downhill direction to motion, requires dynamics. Two independent realizations make that assumption testable. The results concern the archived finite F18 bank and the explicitly stated extensions. No external manuscript conjecture enters any proof.

![The shared sixth cut, with both target signs and all five competing contacts](cad/Plate.png)

After ABCDEB both targets have X=132 and W=96. With the positive interaction, A lowers energy by one and C raises it by three. With the negative interaction, A is flat and C lowers energy by one. The target is encoded in the coefficients. The point selected in the image has the same two operand values in both experiments. On the preceding E, X remained 228 while W went from 4 to 96.

## Follow the reductions

| Question | Derivation and limits | Independently fetched checkpoint |
|---|---|---|
| Can the silent service produce an internal record? | [Shared turn and quadratic receipt](SHADOW.md). Search all 256 prospective roots on 431 histories. Choose 64, the only qualifying installed coordinate root. | [dc8cc33](https://github.com/WILLxORxBILLY/obelisk-everything/commit/dc8cc338b3f5a5d4510a6a420bb2af73fe4ec40e) |
| Can the pair decide what is permitted next? | [Feedback](GATE.md). Eliminate repeatable doubles from the 44 original successes, then derive a static rule preserving all 8 remaining words per sign. Five joint linear sensor bits suffice and are necessary for those menus. | [b4ab4ea](https://github.com/WILLxORxBILLY/obelisk-everything/commit/b4ab4eaa80792cb3577eb36b6a32a48d56e39556) |
| Can a loaded source force execution? | [Passive receiver](DRIVE.md). With N steps, storage C and loss allowance L, the exact guarantee is S > N−1+2C+L. A deliberate stall at equality defeats a weak inequality. | [26a19f3](https://github.com/WILLxORxBILLY/obelisk-everything/commit/26a19f33bd63c1ee9319c0c78bb0ab443de15c7d) |
| Does symmetry alone permit a guaranteed negative sign? | [Arbitrary paired banks](ANONYMOUS.md). Conditional suffix exchange bounds negative probability by one half. A local earlier-arrival mark repairs the choice where feasible. | [7cfb4c7](https://github.com/WILLxORxBILLY/obelisk-everything/commit/7cfb4c7aa9f8ec2d8c5a91b5ecd441ccf0d7134b) |
| Can the interaction itself replace a separate supply and online gate? | [Quadratic landscape](LANDSCAPE.md). All 290 tests of contact drops. Minimum degrees two for fixed sign and three with a sign input. Time-complete dissipative motion traverses exactly nine contacts. | [685bfb0](https://github.com/WILLxORxBILLY/obelisk-everything/commit/685bfb03b1bc9cc4e4e0a1be20c593eb59f5cd9b) |

The exploratory order matters. The [original obstruction](../joint/THEOREM.md) holds for its restricted observer. Here a common command writes both X and W. This enlarges the observation and changes the implementation. A command ignored on both operands remains undetectable. Pure algebra still permits indefinite silence. Four different realized words can have the same final pair, so recording the actual word still costs two more bits given that pair within this task.

## Verification and replay

Extract the entire [archive](../Observable-Act-Complete.zip) and open either viewer offline. In Act, use Inspect E and compare S=10 with S=11. The lower contact panel recomputes the policies from the two quadratic potentials without reading a word list. The timing plot belongs to the independent receiver model. In Contact, choose Plan and Isolate to inspect a single cut. The model is a dimensional plot, with heights measured from the base top. It is not an operating device.

From the extracted observable-act directory run

~~~sh
sha256sum --quiet -c CONTENTS.sha256
bash boundary/replay.sh
~~~

The [tested run](replay.log) exited 0. It used Linux, Python 3.12.14, Rust 1.90.0 with locked packages, Swift 6.0.3 in Swift 5 mode and Lean 4.15.0 with Std. Install those tools on PATH. Cargo needs its dependencies cached or available. Set TMPDIR to writable staging space to keep temporary builds outside the study. The script preserves the staging directory printed at launch. The temporary path is omitted from the archived log.

* The runner builds the [archived interpreter](../Atlas/REPLAY.md) with its documented stand-in dependency and the separate [Swift finite compiler](../Atlas/src/core/README.md). It regenerates 12 Core requests with responses and 12 native fixtures with 47 judgments plus 47 reversed controls. Intentional failures exit 2 and may print a mismatch message. All [data](data) files must match byte for byte. No new native keyword was added.
* [Receipt](Receipt.lean), [Gate](Gate.lean), [Drive](Drive.lean) and [Landscape](Landscape.lean) were checked locally, with zero sorry admissions. The printed dependencies are propext, Quot.sound and in some arithmetic proofs Classical.choice. The kernel covers the reduced incidence invariant, sign trees, scaled cut bounds and finite slopes. The coordinate map is checked separately. The all-size symmetry proof, sensor and degree lower bounds, and continuous dynamics have written arguments and independent finite controls where specified.
* The optional LP discovery rerun uses SciPy 1.17.0. Equivalent solvers may return a different feasible coefficient vector. The shipped certificates are checked with integer arithmetic. For the following optional commands set OBL and FINITE to the freshly built executables in the printed staging directory. The viewer and CAD commands overwrite generated products, so run them in a copy.

~~~sh
cd boundary
export OBL="$work/build/debug/obelisk-lang" FINITE="$work/finite"
python3 landscape.py --search
python3 check_view.py
python3 cad.py
python3 render.py
~~~

Set the shell variable work to the absolute build directory before exporting OBL and FINITE. [Browser checks](check_view.py) compare 160 displayed states and 800 candidate drops with the saved exact traces, exercise drive controls and check narrow width. [CadQuery 2.7.0](cad.py) builds 100 signed height samples, 18 route pins, four fork guides and a plate, validates the STEP reimport and screens all 7,503 solid pairs. [Dimensions and sample data](cad/validation.json) · [Viewer source](cad/template.html) · [Render checks](render.py). Playwright uses /usr/bin/chromium and software WebGL for replay. CAD timestamps and rasterization can vary. Release verification uses the committed product bytes.

The remaining experimental question is whether a real coupling simultaneously satisfies the shared-write and mobility assumptions. Blocking E, allowing an unrecorded discharge or closing the contact at capacity are specific falsifiers. The graph model has an additional sharp error test in [§3](LANDSCAPE.md).
