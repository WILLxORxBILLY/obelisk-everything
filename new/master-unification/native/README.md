# Native execution and contact compatibility

**[The theorem, assumptions, counterexample and proof](Theorem.md)** · [Replay log](replay.log) · [Lean checks](Compatible.lean) · [Axioms](lean.log) · [Raw results](receipts)

The first rank-six charge-one Toffoli fixture implements the Boolean gate but fails one of its requested input shifts. Our test identifies the incompatible comparison, derives exact shift words on a one-entry correction and prices their common actor stock. At rank six with 36 charge-one grades, only 51,840 of 129,600 ordered gate codes support both shifts. This is a claim about the specified local F18 interface.

## What was read

* The complete [pinned edition](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-obl-foundations/obl-complete-edition/Complete.md) was read from first through last line, including the implementation audit and coverage appendix. Its Git blob is `5d40aba1f48aad1ab3f8fb0f5d138f77f8d47d60`, identical at the relocated consolidated path. The archived counts and prior runs remain source reports.
* All 29 [register texts](https://github.com/WILLxORxBILLY/obelisk-everything/tree/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec) were read in full, together with [algorithm §4.1 and its immediate cautions](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1215). See [digests](receipts/source-digests.json). These texts and the historical scripts and samples used here have identical source bytes at `698b9e129806a8346010fb2fbdc15400f938306c` and the consolidated pin below. Only selected other passages of ALGORITHM.md, implementation functions, historical examples and linked studies were examined. No full review of the earlier provider histories or of the compiler is asserted.
* The two contact papers linked in the theorem, the [Origin 82–84 contact summary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/367df332e3b7b92196c4ac6a522305efe0ecb3e6/new/relational-origin/CONTACT.md), the [observable-act replay contract](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f3f5749ee8594573a1e1e553a9cab31f1d4dfa50/new/observable-act/Atlas/REPLAY.md) and original Swift finite compiler inform this construction. A representative historical sample is rerun below.

## Register, notation and price

Use [the original register](https://github.com/WILLxORxBILLY/obelisk-everything/tree/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec) as the exact text for the following operational précis. All terms outside the historical 32 spellings are mathematical or host descriptions.

| Register | Meaning retained here |
|---|---|
| D1, D2, D3 | One total query $X\to\{0,1\}$. The comparison grammar is `input` or `other(p,q)`, over supplied reusable probes, pointwise XOR. A literal repeated single leaf gives at most two meanings. |
| D4 | External judgment $R(x)=R(y)\implies q(x)=q(y)$. Force, recovery, memory, reuse, state, minimality and counterexample are applications. General factorization through inputs is stronger in expressive power than XOR-only synthesis. |
| D5, D6, D7 | Add paid `change(p,q)` for Boolean multiplication. Final grammar is `input`, `other(q,q)`, `change(q,q)`. External `recover(R,q)` is checked by `covers`. Graph, force, geometry, quantum realization etc. require construction or further assumptions. A1 admits interaction, A2 selects. |
| F1, F2, F3, F4 | Available items $U$, binary reciprocal self-silent $D$ with a positive witness. Anchor $a$ gives $q_a(x)=D(a,x)$. Recursion $[p,q](x)=p(x)+q(x)$ has no syntax depth ceiling. |
| F5, F6, F7, F8 | In an ordered positive pair the two rows are 01,10, their sum 11 and self-sum 00. These are frame-relative charges. Neutrality is $[p,p]=0$. Fusion is XOR. On generated profiles the bilinear extension is $B(r_u,r_v)=u^TDv$ for coefficient vectors, with radical identified. The nonlinear refinement $q$ used in the contact theorem is separately supplied. |
| F9, F10, F11 | $B(pA,qZ)=pq$ needs transverse axes and controlled placement R1. A unit gives NOT as $1+x$ and the selector as $b+c(a+b)$. Programs are finite acyclic named queries with distinct named products paid once. Structural merging of repeated expressions is a separate policy. |
| F12, F13, F14 | Fix $(X,S,T,\mathcal A,C)$, then name required equality E. A derivation records justified ordered constructions. Distinguish syntactic, extensional, mechanical, trace, resource and contextual equality. Additional provenance language in the edition does not revise the register. |
| F15, F16, F17 | $R\vdash q$ iff $\Delta q\subseteq\Delta R$ for arbitrary outcomes. Force is the attained answer set on a fibre. Empty is infeasible, either singleton forced, both free. Unknown records exhaustion only. $S^\perp$ is the pairs agreeing on all inputs. On aligned finite Boolean banks with constants and products, derivability equals $S^{\perp\perp}$ by XOR of attained-pattern indicators. Without one, a nonempty bank additionally requires zero output at any attained all-zero pattern. |
| F18, F19 | The turn is $T_a x=x+B(a,x)a$. The crossing takes $(a,x)$ to $(T_a x,a)$ and preserves $T_a T_x=T_{T_a x}T_a$. An algebraic crossing still swaps on silence. A guarded refusal has a different law. |
| F20, F21, F22 | Enacted traces concatenate. $Q_h(t)=\mathrm{view}(ht)$ over allowed continuations. State identifies equal future profiles and $Q_{ha}(t)=Q_h(at)$. Observable permissions must survive. Automatic enactment is open. F23–F24 remain withdrawn. |

The native dictionary was queried in the recorded run. Its ordered compatibility words, as opposed to D7 syntax, are

```text
model   port       line   case    word      bit     read   compare
other   change     branch turn    braid     produce witness compose
compile enact      covers force   switch    perp    cancel derive
reuse   reversible build  encode  decide    perp_inf prove refute
```

The [edition's 32 entries](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-repo-obelisk-obl-foundations/obl-complete-edition/Complete.md#L372-L711) bind each word to a specimen. The tests run all five examples. In particular `compile` constructs a quotient and `enact` operates on signed words. Neither authorizes a live act.

## Execution of §4.1

The search first invokes [the Rust engine](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs#L1020-L1258) on [Futures.obl](Futures.obl). The three `compile` calls take endogenous turns and the current observation, with **no expected state count**. The engine derives the closed classes. Its `force`, `covers`, `perp`, `derive`, `build`, `reuse` and `reversible` judgments distinguish a collision, a derivation, a budget and a reusable machine. The raw [51 judgments](receipts/Futures.obl.json) include actual formulas, least pairs and costs.

[replay.py](replay.py) passes the computed future classes to [Swift Core](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/3-studies/apps-and-tools/earlier/obelisk-core/Sources/Finite.swift#L156-L247) as targets. Core independently closes the original observation under the chosen translations and searches all subsets of the three raw probes for minimum repair. It compiles the winning decoders and updates. Its own `apply` executes every graph on all occupied keys including inverse checks. The winning probe sets feed [Selected.obl](receipts/Selected.obl), rerunning the native machine with every single-column deletion challenged. The Python checks independently compare all reachable shifts, all probe subsets, and every pair. The ordered joint support in the log uses masks $0,2,4,6$ for the two-shift case, giving first witness indices. Rust selects pairs lexicographically. Swift selects the first conflicting arrival. These conventions agree on these initial failures. The native and Swift results are bounded finite executions, with no extrapolation to arbitrary parser inputs.

A separate search [shifts.py](shifts.py) enumerates the code family from the two contact papers, tests Gram preservation directly and computes minimum actor words on the first witnesses. It emits native `turn` and `compare` terms. The host supplies the operand grades. The interpreter computes the eight target updates using the moving actor, and each recovery and shift, with every grade checked at all six comparison probes. Host bitmask checks bind the coordinate outputs and the original compass columns. [stock.py](stock.py) checks the shared-stock reduction. The all-size proof, counts and costs in [Theorem.md](Theorem.md) are written arguments.

## Reproduction

From this directory, with the repository history including `d92abba426b55635cc47e15e88d22c280556e9bf`, on Linux x86-64, use Rust/Cargo 1.89.0, Swift 6.0.3, Python 3.12.14 and Lean 4.36.0. The toolchains and locked Cargo dependencies must be installed or retrievable. [The Swift download and exact archive digest](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f3f5749ee8594573a1e1e553a9cab31f1d4dfa50/new/observable-act/Atlas/src/core/README.md) are recorded upstream.

```bash
set -euo pipefail
work=$(mktemp -d)
bash build.sh "$(git rev-parse --show-toplevel)" "$work/bin"
python3 -B replay.py "$(git rev-parse --show-toplevel)" "$work/bin" "$work/receipts" > "$work/replay.log"
diff -r receipts "$work/receipts"
diff replay.log "$work/replay.log"
python3 -B stock.py | diff stock.log -
(lean --version && lean -DwarningAsError=true Compatible.lean) | diff lean.log -
```

[Build inputs](build.log) are extracted from the pinned Git object database into a fresh directory. The unmodified historical Rust `obelisk-lang` compiler is linked with the repository's **stand-in** `obelisk-core` for Space and receipt, since the original v8 Rust dependency is absent from this pin. This run does not certify that missing crate. The separate original Swift `Finite.swift`, `Sign.swift` and `Wire.swift` are used directly with the two Linux name substitutions for Darwin in the staged Wire copy and the [JSONL dispatcher](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f3f5749ee8594573a1e1e553a9cab31f1d4dfa50/new/observable-act/Atlas/src/core/main.swift) from Observable Act. No archived shell runner is invoked. The Swift request budget is 4,000,000 per frame. The synthesis domain here uses eight rows, never exceeding the 64-bit mask limit. The generated `encode` Lean exporter is outside the proof chain.

Every source run and reversed-polarity control was issued twice, checking exit codes, complete output equality, source bindings, verdicts and evidence. Exit 2 on the deliberately false [archived reject.obl](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/3-studies/outside-problems/c76-fusion-2cat/obelisk-gauging-reduction/obl-composition/reject.obl) preserves its intended collision $(0,3)$. The remaining twelve sources exit 0 and their twelve mutants exit 2. [Ledger](receipts/ledger.json) records exact hashes, command counts and expected failures. A fresh second generation matched all receipts. [Lean](Compatible.lean) checks five declarations including arbitrary-word isometry and the necessary obstruction, the two-turn lower bound under the displayed displacement assumptions and the concrete pointwise commands. It does not establish general counting, compiler correctness, the stock classification or hardware enactment. [Axiom report](lean.log) records `propext`, `Quot.sound` and, for the concrete result, `Classical.choice`. No admissions were used.
