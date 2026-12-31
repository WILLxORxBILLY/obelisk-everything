# Which services become compulsory?

[Interactive trajectories](service.html) · [42 · Local choices and repair](REPORT-42.md) · [43 · PairFold and undo](REPORT-43.md) · [Prior leaf result](TOPOLOGY.md) · [Source snapshots](heads-48.tsv)

**A continuing device can be forced to pay a particular recipient while still having choices.** First specify which actual transitions pay. Then test what can happen while those transitions are withheld. On a finite system, an unpaid stop or cycle defeats the guarantee from any start that can reach it unpaid. When neither exists, the longest unpaid path gives an exact bound. A forward step and an immediate complete inverse already form such a cycle if neither serves. A stored fact helps exactly where it changes the continuations or which actual transfers are possible.

## One bound recipient

Use the repaired routing from Report 41 as a baseline. Number the tour from the designated outgoing leaf dart. At a junction one arrival may also use a different arrival's exit. **It may borrow a later exit. Borrowing an earlier one creates an unpaid loop.** There are 320 independent optional exits on the six-link tour, alongside 224 installed exits. Any one of the remaining 320 defeats the guarantee. If every allowed exit must itself extend to a reversible routing within the menu, only the installed exits survive.

![Loop avoiding the leaf and all the starts that can reach it](evidence/obl-loop.svg)

In [the explorer](service.html) choose **Unpaid loop** and trace 16 steps. In the diagram above, the exit at position 12 lands at 5. Only the three later starts force the *next* visit. Choose **Forward skip** for a permission that preserves the leaf demand. The guarantee concerns that address alone.

![A legal forward shortcut with finite worst waits at every position](evidence/obl-skip.svg)

For several individually required addresses, cut before each. The allowable shortcuts are exactly the forward ones within each resulting interval. A single demand payable at several addresses instead admits interleavings of those intervals. Two additions that work separately can fail together. [Exact formulas and three-step counterexample](REPORT-42.md#which-addresses-can-be-exchanged) · [Independent enumeration](evidence/obl-blocks.txt)

For a fixed set of paying darts, repairing an installed permutation for several demands costs $F-p$ swaps. Here $F$ counts its orbits and $p$ counts the most connected groups into which the orbits can be partitioned with every demand covered in each group. The [proof and memory prices](REPORT-42.md) explain why opening a junction cannot be replaced by internal memory for all starts. On an initialized periodic orbit, the least number of memory values instead equals the smallest possible maximum number of departures from a state in a covering circulation.

## A deadline without a tick input

The native circuit advances one held six-bin table and captures from three taps. It sees which requested cells are full and whether the last fold is open for reading. Only a genuine fold can open that shutter in the declared interface. Only a successful transfer can fill its cell. The menu allows any order within a layer. Four folds and ten captures use exactly 14 commits in all 144 orders. The measured rank reaches ten for the first time at fold four.

| Fold two on input I | The cell for tap 2 can now capture 3,456 |
|---|---|
| ![Mass and the next priority sum](evidence/obl-mass.svg) | ![Receipt array with a single ready cell](evidence/obl-progress.svg) |

**Try a stationary table.** Under the uniform preparation the mass never advertises that it has advanced. Erase the shutter after one fold and the device folds again. Fabricate the shutter without folding and it tries to capture too soon. The same displayed value can therefore be correct or spurious. The coupling of actuator and evidence is the physical assumption that separates these trials. The 32 words supply conditional operations and judgments. They supply no activation or guarantee that the observed wire reaches the intended recipient.

![A visible open flag without a fold](evidence/obl-false.svg)

The fixed feedback body uses leftmost priority already available in the ordered bins. **Next commit** selects from the current evidence. The tap buttons let you choose a different ready cell. The slider reconstructs the fixed order. The viewer spends history on **Undo last** after arbitrary choices. With fixed priority and known margins there is a separate [inverse with no command tape](obligation/undo.py).

![Completed ledger for I](evidence/obl-complete.svg)

| Question on the stated interface | Exact cost |
|---|---|
| Separate folding and reading with full mass and occupied receipts already visible | One more bit. Zero extra bits if the first capture commits with the fold |
| Reproduce the fixed commands on a constant observation | Seven states to cycle, fifteen to stop at the first complete experiment |
| Allow all valid orders and recognize exactly their remaining commands | 25 states |
| Undo the actual order autonomously when all choices remain legal | 144 terminal distinctions, eight bits beyond the final cells. There are 599 ordered prefixes including the empty one |
| Repeat the fixed forward and reverse commands with known margins | 28 directed control states, one orientation bit at interior cuts |

## Restoring the mass

At every positive fold count, recovering an arbitrary symmetric input from the whole current table costs one initial cumulative cut per reflection class. This is the minimum among linear scalar headers. The known initial margins already provide those cuts in the specified task. Without a way to restore the plant, a mathematical inverse alone cannot perform an undo.

![The three initial cuts that suffice](evidence/obl-minimum.svg)

Substituting cut 4 for 3 duplicates the class of 2 and loses one direction.

![Three measured cuts covering only two classes](evidence/obl-missing.svg)

## Replay and scope

Extract the [archive built from the committed tree](direction/bundle.py) and follow `START.md` to build the pinned Rust evaluator. From `new/relational-origin` with Python 3.12, Lean 4.15.0 and `B` set to the absolute executable path, run

```sh
bash obligation/replay.sh --visual
```

Set `LEAN415` to the Lean executable if needed. Use Python Playwright with Chromium for the visual pass. Set `CHROMIUM` for a nonstandard executable or omit `--visual` to skip that pass. The interactive document itself opens locally with no build or network.

| Check | Scope |
|---|---|
| [Order](obligation/Order.lean) · [dependencies](evidence/obl-Order.txt) | Exact ordered-menu theorem, rigidity, inverse bounce |
| [Frontier](obligation/Frontier.lean) · [dependencies](evidence/obl-Frontier.txt) | Progress, availability, 14-step completion length and loss of a distinction |
| [Kernel](obligation/Kernel.lean) · [dependencies](evidence/obl-Kernel.txt) | Band induction and stability of the kernel of powers under the stated hypotheses |
| [Graph audit](evidence/obl-net.txt) · [address contracts](evidence/obl-blocks.txt) | All 27,783 nonempty menus on the triangle with leaf, independent swap distances and both multiple-address tests |
| [Measurements](evidence/obl-fold.txt) · [inverse](evidence/obl-undo.txt) · [headers](evidence/obl-side.txt) | Integer rank, exact rational reconstruction, 322 one-step inverses, 23 return cycles and kernel counts through ten bins |
| [Native](evidence/obl-native.txt) · [controls](evidence/obl-flips.txt) · [raw receipts](obligation/run.json) | One unchanged body, 23 parallel inputs, faulty wiring and 11 isolated judgment reversals |
| [Browser regression](evidence/obl-visual.txt) | Eight SVG plates, three widths, 36 exit choices, all 144 acquisition orders and all 32 header selections at six bins |

The graph reductions, memory optimizations and general spectral formula are written proofs. The evaluator executes a forward circuit with full plant access. It counts committed scalar transfers at the specified boundary. It cannot certify physical isolation, perpetual operation or service of an address by its printed name alone.
