# Which paid operation can the answers themselves justify?

**Result.** There is a sufficient test that removes a choice of optimization strategy. If a currently available product would become free on receiving the required answers, and is not already free, buying it now reduces the remaining minimum by exactly one. I proved this for the archived program model. Applied to all 47 Blueprint 25 outputs together, the test found just **one independent direction** on admissible keys. It then stopped. On the zero-extended function it stopped immediately.

This is a statement about the remaining optimum. It does not mean every optimal circuit contains that literal gate, or that one fewer gate suffices for the original problem. The separate 254-gate upper bound below uses additional construction choices.

## From the original words to a price

1. [F5][F5] fixes a related pair and an ordered frame. The archived Swift comparison engine gives `01, 10, 11, 00` for is, isn't, both, neither. [Frame.obl](evidence/Frame.obl) checks a consequence. Given disagreement 1, the conjunction must be 0. Given disagreement 0, it can be either. Keeping the first reading too repairs the collision. [F16][F16] describes the status of a fibre of cases. Its four statuses have a different role from those four profiles.
2. [D2][D2] identifies `other` with XOR. [D4][D4] requires the same retained reading to give the same answer. Test that rule also on **subsets of cases**, reading each column by its parity on the subset. Include constant one. Two subsets with the same readings differ by an even subset cancelling every available column. If an answer is odd there, no free program can supply it. Conversely if no such subset exists, the parity of the answer is a well-defined linear function of the readings, hence a combination of the columns. See [cancel_complete][cancel]. Passing to parity is justified by the free language. Ordinary `covers` alone allows arbitrary decoding.
3. [D5][D5], [F9][F9] and [D7][D7] supply `change`, an AND. [F11][F11] permits reusing named results. I use the [archived Build recursion][build] with free constants and XOR, arbitrary reuse and one unit per named AND. The [formulation][F12] must specify which cases and answers count. The frame alone specifies neither a workload nor this cost.
4. [Prices.obl](evidence/Prices.obl) gives native `build` only columns and budgets. It returns price one for the joint full adder and two for a cubic. The cubic also rules out an always-available first step of the kind proved here. Every first product has degree at most two, yet the only new target direction has degree three.

### The exchange proof

Write V for the span of current wires including one, T for all answers, W for the span of V and T. Let p be `change(a,b)` with a and b in V. For **any** p in W outside V, and every k,

```text
Build(k+1, V, T)  iff  Build(k, V plus p, T).
```

Follow an arbitrary successful program until p first becomes free. This must happen because all of T eventually becomes free. At that step there is just one new wire g, so p equals g XOR an earlier free expression. With p given up front we can omit g, recover g by XOR and run the rest unchanged. In the reverse direction just buy p first. This proves the rule independently of search order, scoring and the unknown optimal circuit. See [Exchange.lean](Exchange.lean) (`grant` and `forced_drop`). It does not guarantee preservation of XOR count, depth or runtime.

## Blind discovery on the controller

The fixed input to [first.py](first.py) is the [case bank][bank] and [atlas][atlas]. I kept the offered actions, grades, sign convention, history coding and bit layout. I reconstructed every answer from the atlas and cross-checked the supplied bank. The [Swift engine][swift] recomputed 85 signed forward classes, 231 pop classes, a four-probe minimum among the supplied grade probes with five tied masks, and necessity of all six supplied history bits given grade for pop. This does not minimize over new code assignments. There are 231 keys and 230 distinct joint replies. The outputs are terminal, negative-terminal, five seven-bit offer responses and a ten-bit pop response. The reference circuit is consulted only for comparison after construction.

**Search.** Take the 45 pair products of the ten readings and let D be their span together with V. Every product of two affine readings lies in D. Modulo V, the dimension of the intersection of D and W is `dim D + dim W − dim(D+W) − dim V`.

| Cases and stage | V | D | W | D+W | Intersection modulo V |
|---|---:|---:|---:|---:|---:|
| 231 live keys | 11 | 53 | 57 | 98 | 1 |
| Same, after purchasing p | 12 | 57 | 57 | 102 | 0 |
| All 1,024 keys, zero elsewhere | 11 | 56 | 58 | 103 | 0 |

An intersection might require a sum of products. Reduce the pair columns modulo W. Here the kernel has dimension four. Of its 15 nonzero coefficient vectors, eight survive modulo V. Check if the off-diagonal coefficients equal `aᵢbⱼ XOR aⱼbᵢ`. A nonzero pivot gives two candidate rows, since the corresponding two-by-two determinant is one. Reconstruct all entries to check. Squares and constants contribute only free terms. Four matrices work. The code takes the first representation, a convention independent of price. This finite implementation stops if a required kernel search exceeds 16 dimensions. Its enumeration can be exponential.

The output index was discovered by expressing the product in V plus all of T. The first representative gives

```text
p  = change(other(r1,r8), r9)
a1 = other(r9, p)
```

[Independent enumeration](check.py) checks all 522,753 unordered distinct nonzero linear factor pairs, finding 12 pairs in four planes, all the same direction modulo V. Adding constants cannot change this conclusion. [First.obl](evidence/First.obl) checks every live case. [Quotient.obl](evidence/Quotient.obl) has `build` solve the resulting four profiles. The eight keys `501 510 574 757 885 901 917 933` cancel all inputs and one, yet have odd a1. [Trade.obl](evidence/Trade.obl) confirms the obstruction to price zero. Thus the **standalone** minimum is one. The previous standalone slice costs five. Joint sharing precludes claiming four gates saved from that comparison.

The live rank deficit is 46. After p the deficit is 45, but the next product cannot reduce it. By exchange the joint live price is at least **47**. The 46 in [results.json](evidence/results.json) is the initial rank bound before [the second test](evidence/first.json). A zero intersection rules out this certificate only.

**Removing the promise.** The run checks 230 accepted edges, 925 denied offers, 230 pops and the root. Starting live and obeying the interface preserves the promise. If arbitrary keys must work, the shortcut fails on 240 of 793 unused keys, first at 512. In the reference function the positive fibre of a1 is exactly

```text
r0 AND (NOT r1) AND r2 AND (NOT r3) AND (NOT r8) AND r9.
```

[OffBank.obl](evidence/OffBank.obl) checks both claims on the entire cube. Five products suffice. [full_lower](Exchange.lean) applies [odd_cube_bound][odd] on these six axes, proving necessity. The identification of the finite column with this expression is checked computationally. The lower bound for the expression is checked in Lean.

## Where the strategy disappears entirely

Require that *every* later Boolean question on m distinct admitted keys be available with zero further changes. This is stronger than asking for 47 particular answers. If the initial free rank is r, the exact price is **m − r**. Each paid wire adds at most one dimension. Conversely, whenever the span is incomplete some basis wire times an original reading must escape it. Otherwise closure under multiplication by each input, plus one and XOR, gives every singleton indicator by multiplying literals. Those indicators span everything. Accept **any** escaping product. Its parity witness proves that it adds a dimension. This proof needs distinct readable keys.

Here the minimum is 231 − 11 = **220**, also an upper bound for the live joint price. [Forward](evidence/universal.json) and [reverse](evidence/reverse.json) orders took 2,169 and 2,129 product tests and 44,669 and 42,185 basis XORs respectively. [check.py](check.py) checks all 440 witness parities against all earlier wires. For independent k inputs modulo constants, queue each nonconstant basis wire once and try the k original readings, at most k(m − 1) attempts. Elimination takes O(km²) packed column XORs, each over m bits. The witness code also sorts pivots and computes parity products. This charges for constructing the space. Computing the coefficients and XOR readout of later answers still costs work. The cases are given explicitly and m can be exponential in k.

## The full joint function

**Bounds of 51 to 254 paid operations.** The lower bound combines a finite rank calculation with a degree argument. In Boolean multilinear coefficients, the ranks of the 47 outputs projected to degrees strictly above d, for d from 1 through 10, are `47 47 47 47 47 46 46 11 1 0`. Thus a nonzero output combination modulo affine wires has degree at least six. A k-product circuit has degree at most k+1. Treat its first product as a fresh variable, apply induction to the rest and substitute the quadratic for that variable, which occurs at most once per multilinear monomial. The first nonzero intersection with the required directions therefore costs at least five products. At least 46 more are needed, one per remaining dimension. This joint bound is a mathematical argument with computed ranks, outside the two Lean theorems.

**Upper bound and where I supplied a strategy.** [discover.py](discover.py) asks native [derive](evidence/Domain.obl) for the domain indicator. The returned formula has 580 tree changes, reduced to 24 named products by sharing and Boolean identities. I chose to distinguish each live key inside that mask, a stronger obligation than the output requires. On each unresolved cell the [native finite procedure][swift] finds a collision and a minimum sufficient subset of the ten readings. I split on the first returned probe, using `change(cell,probe)` for one child and XOR with the parent for the other. Every binary split order reaching 231 singletons uses 230 splits. The chosen one adds 230 products. The 230 calls examine 60,605 row pairs and 235,520 subset masks across cells, with further subset propagation. There are 235 Swift calls including setup and controls.

For each output I minimize the number of XOR terms over that fixed tree by comparing the two possible node coefficients for each incoming parity. I then name repeated pairs in deterministic order, scanning 128,148 pair occurrences. These decisions, the elimination implementation and the choice of representation are supplied engineering. Neither force nor minimum probe count dictates a globally cheapest circuit. [Apply.obl](evidence/Apply.obl) checks all 47 differences by `force` over all 1,024 keys, alongside an independent packed evaluation and scalar comparison. No input split or gate from my previous 4+6 design enters discovery.

| Realization | change | other | Depth | Scalar ns per call, two runs |
|---|---:|---:|---:|---:|
| [Blueprint 25][bp] | 1,163 | 1,917 | 28 | 172.10 / 170.62 |
| [Earlier manual 4+6](comparison/prior.py) | 332 | 1,111 | 19 | 356.84 / 323.21 |
| [Derived split circuit](evidence/circuit.json) | 254 | 1,353 | 54 | 323.51 / 581.12 |
| [Native covers decoder](evidence/Decoder.obl), 8 KiB | separate model | | | 1.42 / 1.41 |

## Discovery bill

[Five-run medians and trials](evidence/costs.json) and [repeat](repeat/costs.json) are warmed, local, process-level measurements. Costs here start with an existing case bank, engine binaries and Git objects. All machine timings are observations on this host.

* The live intersection and factor search took 0.742 ms after loading inputs, the two stop checks 7.36 ms. The first-step process including setup, native checks, transitions and old-slice comparison took 95.62 ms wall. Separate exhaustive verification with both universal witnesses took about 97 ms on replay.
* The split construction took 117.08 ms, verification 735.58 ms and auxiliary bounds and both universal constructions together 79.42 ms. The entire circuit process including startup, controls and inputs took 983.66 ms wall, 989.08 ms CPU. These timings include work that would be skipped if only a witness were wanted. They do not price an optimizer as free.
* [benchmark.py](benchmark.py) used GCC 14.2.0 `-O3` on AMD EPYC 9V45, warmed scalar function calls, rotating order, a fixed pseudorandom stream of 65,536 live keys, 15 measured rounds, all 47 answers packed. The benchmark process took 6.09 s including 1.19 s for combined compilation. [Raw trials](evidence/benchmark.json) and [replay](repeat/benchmark.json) show variation. The circuit saves 909 paid operations per evaluation, but **has no CPU break-even here**. The standalone bit took about 1.4 ns either way. No speed claim follows for it.
* [decoder.py](decoder.py) asks `covers(key,joint)` for its decoder and serializes the actual reply as 1,024 little-endian 64-bit entries. It starts with the explicit table of cases. This is ordinary direct addressing, with a memory access and no gate-count comparison. [Witnesses](evidence/essential.json) show that omitting any single raw bit fails on the full cube. This does not imply storage minimality. Generation and verification took 166.37 ms. With an existing lookup routine, the estimated threshold against Blueprint is `ceil(166370928 / (172.098796 − 1.421939)) = 974772` calls, 966,673 on replay. This excludes loading the table, cold misses and integration. It compares against the scalar circuit, without claiming an advantage over another lookup.
* In any common cost unit the total is setup plus discovery plus verification plus calls times evaluation cost. Absent a price converting host work to `change` units, there is no justified common-unit break-even for the gate count. Rebuilding tools, preparing the source data, formulating and proving the rule, human or model time and development trials are outside these run costs. In particular, no experiment here discovers its own formulation from an empty input.

## Reproduce

Use this directory inside the repository with the pinned objects available. The toolchains used were Linux x86-64, Python 3.12.14 without `-O`, Swift 6.0.3, rustc and Cargo 1.91.1, Lean 4.15.0 and GCC 14.2.0. Use a fresh build path. The build needs access to the locked Cargo crates or a populated cache.

```bash
cd new/force-discovery
sha256sum -c SHA256SUMS
build=$(mktemp -d)/build
bash build.sh "$build"
bash replay.sh "$build"
```

[build.sh](build.sh) verifies the [14-file manifest][manifest] against [the engine snapshot][engine]. The missing v8 dependency uses the repository's [stand-in][standin] for Space and receipts. The Swift upstream files are hash-checked, with Darwin changed to Glibc for Linux in the build copy. The historical `build` truth mask accepts 1–64 cases. Native `build` is used for small certificates, `derive`, `covers` and `force` on larger banks. Python runs the general search and compiler. The native interpreter alone did not synthesize the joint circuit.

I rebuilt the complete [Chain.lean][build] with `lean -o Chain.olean Chain.lean > Chain.out`, exit 0, matching the archived log byte for byte. I also exercised `bash build.sh "$T/packcheck" "$T"` using that checked Chain cache, rebuilding both engines and checking Swift smoke output, then `bash replay.sh "$T/packcheck"`, both exit 0. [Replay](repeat/replay.log) found all deterministic artefacts identical. [Exchange.log](evidence/Exchange.log) lists only `propext`, `Classical.choice` and `Quot.sound` for both new conclusions, with no sorry or extra axioms. The deliberately inverted [FrameFlip](evidence/FrameFlip.receipt.json) exits 2 with exactly the expected failed claim. All nine other native files exit 0. Receipts retain source and response hashes and judgment summaries. [Core calls](evidence/core.json) retain request and response sizes and hashes. All scripts write new replay evidence to a temporary directory when invoked through [replay.sh](replay.sh).

[bank]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/native/DeriveControl.obl
[atlas]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/evidence/atlas.json
[swift]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/core/upstream/Finite.swift#L156-L194
[bp]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/89b0c458b87620048ef282efb66c466da6ee318d/new/blueprint-derive/REPORT-25.md#L197
[cancel]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/checks/lean/Chain.lean#L1667
[build]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/checks/lean/Chain.lean#L8250-L8261
[odd]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/checks/lean/Chain.lean#L8602
[manifest]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-dec21/archive/engine.sha256
[engine]: https://github.com/WILLxORxBILLY/obelisk-everything/tree/40b85a58275272ba094c78797fd6b204e1c877b2/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust
[standin]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/40b85a58275272ba094c78797fd6b204e1c877b2/obl-20261223/obl/obelisk-core-stand-in/src/lib.rs
[D2]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D2/text.md
[D4]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md
[D5]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D5/text.md
[D7]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md
[F5]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F5/text.md
[F9]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F9/text.md
[F11]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F11/text.md
[F12]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md
[F16]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md
