# Which futures must survive?

[Original sources and pair theorem](FORCE.md) · [Total controller](CONTROLLER.md) · [Legal moves only](LEGAL.md) · [Valuation](VALUE.md) · [Static readout](PULLBACK.md) · [SVG](demand.svg) · [Replay](replay.py)

**The comparison foundations alone do not require an observer to care about any particular outcome.** One nonconstant observation and a continuation law can nevertheless force the entire reusable state and even the entire space of static future readings. The proof needs no preference among nonconstant observations.

![Controller pair horizons, legal-only obligations and prices](demand.png)

## The stripping experiment

| What survives | Forced conclusion |
|---|---|
| Bare comparison, construction and force | Constant and distinguishing demands remain compatible with the same structure. A constant view needs one record value. F2 positivity does not say the retained view must distinguish anything. |
| One unspecified nonconstant view, no execution law | A two-block view is possible. The actual partition and its future stability remain undetermined. |
| Five push letters and pop, denials leave the prefix unchanged | Every nonconstant view requires all 231 states. The sharp worst-case separation horizon is 22 steps. |
| Same letters, denial absorbing | Every nonconstant view requires all 232 states. The sharp horizon is 23 steps. |
| Only legal steps require an update | 1,604 pairs must stay distinct in every nonconstant reusable record. Minimizing class count selects depth parity up to complement. There is no coarsest nonconstant stable partition. |
| No selected valuation | Preservation gives a partial order. Two Boolean demands can reverse the ranking of the same controller records. |
| Supplementary labels and free decoding | The largest number of required outcomes in any record fibre is the exact minimum alphabet. These local prices cannot all be differences of scalar state values. |
| One fixed nonconstant Boolean view, every word, static free affine readout | Its continuation columns and one span every Boolean reading. The live controller needs exactly 220 additional shared changes on its original interface. |

## What was derived

**Demand.** Regard all possible observations as cases. A hypothesized merger of two states imposes equalities on their future labels. With total actions the resulting graph gives an exact force test. Connectivity excludes every nonconstant compatible view. Disconnection constructs a counterview. With partial actions, close the merger under equivalence and forced successor equality. The two tests answer different questions precisely because a denied action no longer has a required successor.

**Value.** The full family of possible repair questions recovers the D4 preorder. No feature weights enter. The two-stage repair counterexample already uses the four profiles of F5. A price in bits requires a coding contract. A price in products uses F9 and F11. Requiring zero additional changes for each future reading is stronger than having enough memory to continue. This explains why a controller needing eight stored bits can require 220 separately computed nonlinear basis elements under a different workload.

**Limits.** Permission to form a reading does not oblige a system to preserve it. The 44 words, legal prefix relation, availability of pop and handling of denials are model inputs. The state analysis concerns the logical prefix controller, with no inference about the full physical host. The common action alphabet is available at every state only in the two totalized models. The static readout calculation does not include obtaining the word, choosing an XOR mask, evaluating XORs or implementing the state transition. No global time saving is claimed.

## Evidence and work charged

The four new Lean modules prove generic implications and counterexamples, with dependency lists in adjacent logs and no sorry. Controller instances are checked by C++ and Python, with native Rust judgments and Swift minimum repair and memory refinement. The finite checks have independent cross-checks as documented in each report. The pinned Rust runtime uses the repository v8 stand-in for Space and receipts.

[Measured replay](timing.json) took 5.792 seconds wall and 5.842 CPU seconds with tools prepared. Peak child RSS was 280,672 KiB. This includes all four Lean invocations, compiling the pair algorithm, checking both total action laws, subsets and horizons, the partial merger census, price comparisons and rank certificates. The [previous dependency rebuild](../discovery-cost/cold.json) took 250.509 seconds, giving an estimated 256.301 seconds including that build. Proof design, exploratory attempts, toolchain installation, rendering, network, publication and model inference are outside the repeatable measurement. Those costs are not assigned zero. The original exercise supplies no common unit to add them to memory and gate counts.

## Reproduce

Use the same historical Git objects and [build instructions](../force-discovery/README.md). Tested with Linux, Lean 4.15.0, CPython 3.12.14, GCC 14.2.0, Rust 1.91.1 and Swift 6.0.3. Run from the repository root.

```bash
cd new/discovery-demand
sha256sum --quiet -c SHA256SUMS
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
python3 -B replay.py "$build"
MPLBACKEND=Agg python3 -B figure.py
```

The replay uses independent scratch storage and compares the proof logs and four evidence directories byte for byte. It reports fresh timing separately. The optional figure regeneration uses NumPy and Matplotlib 3.10.8. All listed experiment checks exited 0.

[Earlier discovery-language tests](../discovery-language/README.md) · [Previous orbit results](../discovery-orbits/README.md) · [Archived CAD and initial runs](../discovery-archive/README.md)
