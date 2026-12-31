# Shared-junction preservation · Handoff

[Interactive laboratory](junction.html) · [24 · Right actions](REPORT-24.md) · [25 · Equal blocks](REPORT-25.md) · [26 · Unmarked incidence](REPORT-26.md)

**What follows from the original operation?** The four-port collision $E_{pq}E_{qr}=E_{ps}E_{sr}=E_{pr}$ leaves the intermediate label free. Any deterministic continuation from that same exposed value has identical behavior. Keeping an unrelated copy of the *name* $q$ does nothing. An actual third connection incident at the shared physical node can change the result. Its continued availability is a hypothesis. All recovery claims condition on a join having occurred.

## Results another session can use

| Admitted exterior | Exact condition |
|---|---|
| One line from the hidden junction to a public head. Right commands with observable refusal. | Possible continuations distinguish all candidates iff at most one unprobed candidate is unreachable. A single live run works iff one walk can visit all but one. |
| Same interface, recovery at every future cut, with no route supplied | Each reachable terminal strongly connected component admits at most one unprobed external candidate whose own port can be avoided on entry. [24](REPORT-24.md) gives the exact repair price. |
| Unmarked outgoing arms with all endpoint membership tests | Only simultaneous reversed pairs with every arm dead on both choices obstruct recovery. With a safe outlet, the minimum number of new individual right actions is the vertex-cover number of the obstruction graph. |
| Two actual arms with different other ends | For every port $q$, the product of the two endpoint readings equals the indicator that $q$ was the shared end. The rank-four [native example](junction/Live.obl) uses actual first endpoints as live controls. |
| Forward-reusable homogeneous orbit with original $q$ phases | One terminal child phase is available iff $q\mid d/\gcd(d,k)$ for every positive collision gap $d$. Returning the reusable child forces distinct counts iff $\gcd(q,k)>1$, in the sense that coprime arities admit a $q$-state model. |

The first two rows cannot be silently combined with the third. A public socket and all unordered incidence readings are different observations. The fourth row uses actual static wiring with a specified orientation for the executor input. It requires no generated profile to become a port. No theorem supplies a schedule, forces a connection to be maintained, or infers a past event from a configuration also attainable without it.

**Counterexample to test first.** In the [explorer](junction.html), switch between Chain and Bypass. Both menus allow reaching exactly the same vertices. Permitting the composite $t\to b$ lets two hidden alternatives pass a previously compulsory contact with $a$. The two states at $b$ are now inseparable. With $m\ge3$ candidate names and no direct probes, the smallest safe menu has $m-1$ actions if issued stepwise and $(m-1)^2$ distinct actions if closed under legal right-line precomposition. Generator count and register width are separate.

## Plates

[01 · Bypass](evidence/junction-1.svg) · [02 · Reversal](evidence/junction-2.svg) · [03 · TwoBits](evidence/junction-3.svg) · [04 · Arity](evidence/junction-4.svg)

## Reproduction

From the report root with the native interpreter built as in [CHECKS](CHECKS.md), or after the archive's `START.md` build, use

```sh
bash junction/replay.sh --visual
```

Omit `--visual` to run only the mathematical, finite and native checks. The observed toolchain was Lean 4.36.0 with Std, Python 3.12.14, Cargo 1.90.0, Python Playwright 1.62.0 and Chromium 156.0.8078.79. Set `CHROMIUM` for a different executable path. The visual test loads the supplied HTML string offline, checks 320, 768 and 1380 pixel layouts and all controls, compares all 32,768 graph settings to an independent transition search, and regenerates each SVG in memory. `python3 junction/visual.py --write` regenerates the four files on disk. No browser is needed to check the formal results.

[Lean 24](evidence/shared-lean.txt) · [Lean 25](evidence/arity-lean.txt) · [Lean 26](evidence/stars-lean.txt) · [Browser audit](evidence/shared-visual.txt). No placeholders or user axioms in the three new Lean modules. Reported dependencies are subsets of `propext`, `Quot.sound` and `Classical.choice`. Lean covers the local and all-cut reachability equivalences, gap and arity lemmas, and the reversal, two-arm and outlet lemmas. The closed-form prices, design bounds and depth formula have written proofs with finite checks. The native 73 individual judgments are each also negated and rejected separately. A separate generated file checks every pair of 20 lines. The negative type test must fail. Output receipts and source names are excluded from the operational readings.

[First](heads-34.tsv), [intermediate](heads-35.tsv) and [last](heads-36.tsv) branch inventories pin the comparison. [Blueprint 10's proof guide](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cf089b81/new/blueprint-tree/lean/README.md) specifies a stronger split task on encoded ordered shapes. Restoring a known junction in the label model does not by itself implement that codec. [Observer 26](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1df77244/new/observer-composition/REPORT-26.md) is the source of the turn program. The new contribution is the incidence criterion, its costs and the tied contact realization.
