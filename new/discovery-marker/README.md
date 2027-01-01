# A symmetric update through silence, rejection and undo

[Order-free derivation](SYMMETRY.md) · [Remove the price](STRIP.md) · [Complete circuit](ROUTE.md) · [General tree theorem](FLOW.md) · [Measurements](MACHINE.md) · [Replay](replay.py) · [Vector figure](marker.svg)

**A single new product suffices on the actual logical controller to carry a symmetric bit through every push, marker, rejection and pop.** The previous [two-change obstruction](../discovery-self/DIRECT.md) remains true for a bit defined by the grade alone up to a choice of local order. This construction uses distinctions already present because the controller has to reverse history. The bit equals the required sign at all 44 returns. There is no assumption that it reports the instantaneous physical ordering of the points at every prefix.

![Forward and reverse witness, gate counts and measured times](marker.png)

**Replication caveat.** The [remote replay](verification/README.md) reproduced every functional result. The compact scalar timing advantage reversed in that run. All 15 subsequent pinned runs favoured the compact circuit. The figure includes all 18 run medians per stream, including the reversal. Only the operation counts are deterministic.

## The rule

Start with s=0. Let L be the moving roles unavailable at the root. Write event for membership of the committed letter in L, with every letter pulse zero on denial. The same event covers pop as well as push.

    s' = other(s, change(Q(history), event))

Q is invariant under relabelling. On every edge with event=1 it must have equal values at both ends for reversal to work. Combine these forced equalities with symmetry. Each resulting component has one column giving its effect on the eleven orbits of terminal answers. The [generator](symmetric.py) obtains those answers from the movement of the two points in [the earlier reconstruction](../discovery-self/TRANSPORT.md) before consulting any controller table. When Q must vanish at terminals, of all invariant choices for L only the outside pair can work. A unique least-support solution marks 40 prefixes. In the full controller a parity of 31 existing signals reads Q. Another parity of 39 reads s itself, so the diagnostic can be exposed without a new register. E changes the prefix record, holds s and can change Q. This timing is essential.

The [integrated 67-output net](invariant/active.json) starts with **ten raw pins and three request bits**. It produces the entire 64-bit logical response plus Q, s and s'. The first 64 outputs include all 47 static outputs, request success, next ten pins, committed letter pulses and pop status. Their all-key contract includes both reserved commands. The extra three readings are specified on valid states. No dispatch, role comparison, grade conversion, branch or table read is hidden in the input. A [dual parity witness](invariant/test.json) excludes any invariant additive correction by XOR alone on the existing 257-product wiring. The resulting **258** is an incremental optimum on that wiring. The basic 257-product net already returns the original terminal sign and requires no extra diagnostic.

Removing the support price yields a second route. Elimination gives 34 inclusion-minimal corrections. Three can read both Q and s by XOR from this circuit. Only one of the three has Q zero at terminals. [Native force, covers, derive and Swift repair](STRIP.md) expose the ambiguity of each test separately. Without the terminal restriction the implementation is underdetermined.

## Complete cost comparisons

| Interface | Baseline changes | New changes | Baseline XORs | New XORs |
|---|---:|---:|---:|---:|
| All 47 answers on all 1,024 keys | 254 | 208 | 1,353 | 1,044 |
| Compact raw request and 64-bit logical response | 303 | 257 | 1,461 | 1,152 |
| Linear record for all future readings, same response and 230 next bits | 465 | 235 | 4,799 | 4,986 |

The [first comparison](TENSOR.md) uses the [previous split compiler](../force-discovery/README.md#the-full-joint-function). The second charges the same new dispatcher to both compilers. The third compares separate push and pop products with a single product per undirected edge. These are different internal state contracts. The third circuit does not save time here.

For any rooted prefix tree with idle and pop, the crossed edge formula is

    change(other(parent, pop), other(child, offer)).

The impossible parent-child intersection and simultaneous offer-pop terms vanish. This gives the exact n−1 mixed product price for a full linear next record even with arbitrary free state-only and request-only functions. Successful-pop reporting adds one in the nondegenerate case. A complete three-bit decoder adds four. [Lean and the rank argument](FLOW.md) establish the scope of the result. For the 231-state machine with no separate decoding requirement, unrestricted fusion remains between 232 and 235 products in this model.

## Discovery, verification and amortization

The [complete repeat](timing.json) used 13.253 s wall, 13.287 CPU seconds, peak child RSS 276,956 KiB. It includes Lean, isolated generation, the original transversal test, both rank searches, native checks, all request and flow comparisons, the invariant correction, the alternatives with no support score, code emission, [128 presentation tests](PRESENTATIONS.md), C compilation and benchmarking. The earlier [cold dependency build](../discovery-cost/cold.json) took 250.509 s separately. Adding it once gives 263.762 s. This is a prepared-runtime replay and a separate cold estimate. The discovery of the mathematical model by the researcher, failed experiments, model inference, source hydration, prior research, graphics, publication and network traffic are outside the replay bill. They are unpriced, not free.

The cut program tries both raw and transformed banks, examines every pin partition or excludes it by a preparation bound, and uses rank elimination and dynamic programming. The [first one-product proof](HISTORY.md) uses no circuit enumeration. The order-free solution uses 2,346 subset transitions per root in the two nontrivial choices, over six roots. The [separate elimination](STRIP.md) visits 80 candidate solutions. The pinned build uses the archival runtime's v8 stand-in for Space and receipts.

| Median ns per dependent step, [repeat](repeat.json) | Returns plus undo | Mixed including denials |
|---|---:|---:|
| Earlier compact split with routing | 429.06 | 430.64 |
| New compact circuit with routing | 154.21 | 161.75 |
| New wide record | 1,620.10 | 1,594.86 |
| 65,536-byte direct response table | 2.05 | 1.85 |
| 3,696-byte dense closed-loop table | 1.49 | 1.51 |

All timings consume the full 64-bit response. The additional diagnostic was tested separately. The wide version also updates 230 bits. [Methods, first run and limitations](MACHINE.md) include state admission costs. These single-host medians differ between trials. No universal throughput or hardware claim is implied.

Charging the entire repeat to one implementation, with the baseline already deployed, gives break-even at floor(13.253108876 × 10^9 / saved ns per request)+1. This is about 48.2 million return-stream or 49.3 million mixed requests for the compact gate circuit versus the prior split circuit. For dense versus direct lookup it is 23.5 billion or 38.8 billion. Charging an additional cold build multiplies those estimates by about 19.9. In the slower remote run, the compact circuit has no CPU break-even. These are conditional projections using one replay bill. The additional remote replay and CPU sweep cost 14.142 and 19.996 seconds respectively, for 47.391 seconds across those three verification jobs alone. Hardware products have no supplied conversion to host nanoseconds. The actual total discovery threshold cannot be known without pricing the unmetered work.

## What is still supplied

The [archived request contract][host], original state coding and paired answers define the compatibility target. Permitted histories are the declared reconstructed returns and their prefixes, with pop undoing a step and denials staying put. The underlying rank selection, exchangeable turns, shortest comprehensive returns, reversal-fixed passive marker and signed observation are hypotheses of [the reconstruction](../discovery-self/RETURNS.md). Neither [D6] nor [F22] supplies an imperative to run this controller. The implementation uses the [F9] and [F11] product convention, binary request coding, the chosen factorization family, Boolean elimination and engineering choices for joint synthesis. No proof claims that static comparison picks those choices, or that 208 is the unrestricted joint optimum. This covers the logical controller only. The bank, twist, host diagnosis and physical effects are separate.

## Fresh replay

Use a clone containing the earlier pinned objects, Lean 4.15.0, CPython 3.12.14, GCC 14.2.0 on little-endian Linux, Cargo and Swift. Matplotlib 3.10.8 regenerates the figure.

```bash
cd new/discovery-marker
sha256sum --quiet -c SHA256SUMS
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
python3 -B replay.py "$build"
python3 -B figure.py
sha256sum --quiet -c SHA256SUMS
```

All checks exited 0. The generator runs with only its three sources in a separate directory. This is an input separation test, without OS sandboxing. Replay compares 43 artifacts byte for byte including the Lean log and verifies C stream checksums. Fresh times are saved in scratch. Printed axioms are in [Flow.log](Flow.log). Only the indicated general lemmas are Lean-checked. The controller instances have written arguments and finite executable checks.

[host]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/compiler/gate.in#L1-L67
[D6]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md
[F9]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md
[F11]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F11/text.md
[F22]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md
