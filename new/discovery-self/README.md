# What comparison can force about its own use

[Direct derivation](DIRECT.md) · [Transport theorem](TRANSPORT.md) · [Generated controller](generated/transport.json) · [Measured replay](timing.json) · [Vector figure](self.svg) · [Prior demand experiment](../discovery-demand/README.md)

**The original comparison has to distinguish something. It cannot, by itself, instruct an observer to remember that distinction, execute a particular word, or spend a particular amount of time.** There is a constructive result inside that boundary. In the exchangeable turn model two occupied points can trade places while the visible state returns unchanged. Following those points recovers the controller's terminal signs. Consistency around triangles then forces a two-bit labelling of the roles in every one-product update. This gives the entire optimal family by formula.

![One exchange trajectory, all 44 outcomes, and separate gate and state prices](self.png)

The upper strip follows A B B D E C A D C starting at the occupied leaves A,C. The squares below it are in lexicographic word order. E is a passive marker. Panel A counts products on the indicated legal inputs. Panel B uses a separate rank-two fusion model, a logarithmic vertical scale and one reset. The dashed line is the capacity of one machine that works indefinitely.

## The three commitments

| Question | What survives removal of the supplied choices | Where another premise enters |
|---|---|---|
| Nonconstancy | [F2] supplies a positive pair a,b. The column of a has values 0 and 1 at a and b. Any image retaining that positive pair and self-silence separates them. | No rule requires a separate retained output to be that image. An idle observer with one state is consistent with exactly the same underlying D. It cannot itself instantiate F2. |
| Continuations | [F4] gives algebraic substitution. Requiring a reusable record to respect it and forbid positive mergers forces complete recovery exactly when available translations span. [F18] gives a different, intrinsic family of turns. | The same algebra admits a schedule doing nothing, all substitutions, or only productive turns. [D6] separates execution from selection. [F22] does not make every query enact itself. Spanning does not prescribe an order. |
| Resources | [F9] and [F11] stipulate a product price. Removing it still leaves exact cardinality requirements for fixed interfaces and componentwise comparisons of operation counts. | The [carry example](../discovery-language/BOUNDARY.md) has Pareto minima (3 XOR, 1 product) and (2 XOR, 2 products). Positive prices can reverse them. No exchange rate from products to discovery, storage or execution time follows. |

The countermodels vary the extra observer, permitted histories or valuation while leaving the original comparison and its mathematical operations fixed. An intrinsic witness of variation is weaker than a universal demand to preserve it. An additional notion of autonomous execution would need its own testable law.

## Checkpoints and proof scope

1. [Reuse](REUSE.md) proves the span boundary. At rank r, r independent translation directions suffice. With full translation, exactly 2^r−1 positive witnesses suffice and are necessary if those are the only forbidden mergers. Native force, covers, derive and Swift minimum repair check the four-profile instance.
2. [Reversible decoder](DECODER.md) allows an arbitrary two-sample Boolean decoder. Given comparison on every fusion, an onto zero command and silent equal samples force XOR. The reachable record has 2^(r+1) values.
3. [Literal display](PRICE.md) proves a different exact price from one reset. With N=2^r profiles and reversible commands, reporting the last answer directly takes (3N−1)·2^(T−3) states for horizon T≥3. At rank two and T=12 this is 5,632 versus eight for a reusable relative display. An observer retaining a previous sample must account for it.
4. [Alternating completion](EXTENSION.md) proves a raw product cannot be a comparison on all generated probes. On m distinct nonzero occupied profiles of rank r the minimum shared product count k=m−r for all readings gives the minimum comparison dimension d=r+2k. The same products construct the extension. Checked on 33,861 labelled positive graphs through six vertices. The controller's ten grades give k=6 and d=16.
5. [Return language](RETURNS.md) constructs all 44 words without an input word bank. [Transport](TRANSPORT.md) removes the sign statistic from generation. It recovers all 44 answers, including 16 exchanges. Every one of the 231 prefixes matches. Exactly 25 of 60 forward legality classes split, giving the 85 signed classes. Pop retains all 231.
6. [Circuit search](UPDATE.md) exhausts 512 reference systems. [Direct derivation](DIRECT.md) then recovers exactly the 192 optima by triangle constraints. With fully symmetric roles, choosing one optimum needs an advice alphabet of size 12. An existing role order suffices. The formula needs one product on active moves, two if the same update must handle all silent marker cases. These are minima for the orientation subproblem with a uniform command input. The earlier static four-product flag computation remains a different task.

The controller construction assumes independent exchangeable spanning roles, occupation seeded by those roles, productive closed walks covering every role with minimum counts, the first even rank allowing exchange, and one silent reversal-fixed marker preserving identities. Coverage and closure force at least two uses per role, achieved simultaneously. Thus every positive per-role price agrees on the active minima. The first possible exchange has rank four. Neither the rank selection question nor the marker convention is a theorem of F2. This was designed after seeing the source. The generators run separately from the [archived contract][contract] and [atlas] check. The experiment tests a reconstruction, with no blind prediction claim.

[Reuse.lean](Reuse.lean), [Decoder.lean](Decoder.lean) and [Extension.lean](Extension.lean) check the general implications identified in their reports. The closed forms, reconstruction and triangle classification have written proofs and executable checks. Native Rust evaluates the supplied finite judgments with the repository v8 stand-in for Space and receipts. Swift checks the reported finite memory and repair instances. The Python generators, proofs and choice of interface were supplied by the researcher.

## Discovery bill

* If even the labelled n-point comparison must be acquired by single pair questions under F2, full recovery costs exactly n(n−1)/2 worst-case questions for n≥3. There are 2^(n(n−1)/2)−1 possible matrices, and asking every unordered off-diagonal pair suffices. At n=2 positivity alone fixes it. This is an information bound for full recovery. It is not a lower bound for every specialized task.
* For one rank-four start the return search visits 50 states and tries 118 productive extensions. The separate ordered exchange search reaches three states at rank two and 20 at rank four. The rank-six control and all six rank-four starts are included in replay. The circuit search tries 32,640 different unordered mask pairs and 65,536 ordered checks on each of two domains. Direct construction needs a frame and fixed wiring. Its validation additionally checks 384 descriptions and 4,608 relabellings. Discovery originally included the search even though subsequent construction can omit it.
* [Local replay](timing.json) with prepared tools took 2.928 s wall, 2.961 s CPU, peak child RSS 253,464 KiB. This includes three Lean runs, generation, native checks, both circuit methods and file comparisons. Transport generation took 0.015 s. Search including validation took 0.104 s. Direct construction **with** family validation took 0.039 s. Single-run measurements include interpreter startup. The [previous cold build](../discovery-cost/cold.json) took 250.509 s separately, for an estimated 253.437 s combined if rebuilt once. Graphics, Git transfer, exploratory failures, reasoning, drafting, model inference and prior investigations are outside these timers. Their costs are unknown, never assumed zero.
* A shortest return saves eight products over the same standard active update with E skipped externally in both. For extra fixed cost D in product equivalents, strict savings start at floor(D/8)+1 returns. With unshared per-return overhead b, use 8−b instead, and there is no break-even for b≥8. With the uniform marker requirement the product saving is zero. No processor speedup or measured end-to-end amortization follows from these observations.

## Reproduce

Use a checkout containing the pinned history in the [build script](../force-discovery/build.sh), Lean 4.15.0, Rust/Cargo, Swift and Python 3.12.14. Figure regeneration uses Matplotlib 3.10.8.

```bash
cd new/discovery-self
sha256sum --quiet -c SHA256SUMS
build=$(mktemp -d)/build
bash ../force-discovery/build.sh "$build"
python3 -B replay.py "$build"
python3 -B figure.py
sha256sum --quiet -c SHA256SUMS
```

[Replay](replay.py) copies only the two generator sources into a fresh working directory for generation. This separates inputs by construction, without claiming OS sandboxing. It compares three Lean logs and 37 evidence files byte for byte and writes new measurements to scratch. [Earlier indexed archive and CAD](../discovery-archive/README.md) · [Discovery language](../discovery-language/README.md) · [Orbit policy](../discovery-orbits/README.md).

[F2]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F2/text.md
[F4]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F4/text.md
[F18]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md
[D6]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md
[F22]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md
[F9]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md
[F11]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F11/text.md
[contract]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/contract.json
[atlas]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/evidence/atlas.json
