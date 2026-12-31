# 02 · Counting outcomes, planar returns and the entropy of a wrap

[14-page PDF](Notes.pdf) · [Living index](../README.md) · [Download the offline laboratory](lab.html) · [Branch snapshot](upstream.txt) · [Primary digests](sha256.txt)

## Scientific result

**The strongest analytical result is a uniform exponential estimate.** For independent densities on an interval of length $\Delta$, finite absolute entropy integrals and natural logs, put $m=\log\Delta-\max h_i$ and $S=\frac12\log(e^{2h_1}+e^{2h_2})$. For the infimum $F_\Delta$ of the modular output entropy,

$$0<S-F_\Delta\le 12e^{-m}.$$

At equal entropies we also obtain $[1+1024m(1+m)]e^{-2m}$ as an upper bound. [Proof](Tail.md). The method uses the ordinary EPI after rearranging, so it does not supply an independent proof of the ordinary EPI. The [discrete correction](Kesal.md) and [phase law](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ebea478a02a6784dce2297aaf19917e2d0de0818/new/entropy-geometric-frontier-20261228/mass/Free.md#L20-L32) explain precisely what can be carried to the signed disk.

**The cleanest executable result is a price for reading a planar loop.** For odd $k\ge3$, nonzero charge-plane slots, known alternating color sum, nonconstant population and a fixed anchor away from that sum, exactly $2(k-1)$ binary head readings are necessary and sufficient, even allowing adaptation and requiring restoration with external transcript. The plane action may be transitive even when every strand must return to its starting point. [Proof and interface](Pasting.md).

**The prime theorem changes exception at the next categorical level.** For prime global dimension of the unit's endomorphism category, Tannakian symmetry is exactly the obstruction to invertible simple objects under the cited classification. This resolves the signed meridian into three simples in two components. Independently, across separate line gaugings, the simple counts give an optimal binary decoder for all degree-four phases on an elementary binary group. [Proof and hypotheses](Meng.md).

For [even registers](Even.md), the same price holds with a single anchor when the alternating sum is nonzero. At zero sum the reflection obstruction persists with one anchor. With two anchors and at least four slots the price is still $2(k-1)$ even after deleting all constants.

## Primary sources, coverage and ledger

Acquisition on 31 December 2026. The three arXiv submission histories showed v1 only. Times below are UTC. Checked title, author list, version and source against the records and PDF title pages. No journal status assumed. The downloaded bytes, including the TeX archives, are identified by [SHA-256](sha256.txt).

| Record and primary files | Coverage | Evidence |
|---|---|---|
| Yue Meng, Andrew Schopieray and Zhiqiang Yu · [2612.46733v1](https://arxiv.org/abs/2612.46733v1) · Dec 29 14:50:38 · [PDF](https://arxiv.org/pdf/2612.46733v1) · [source](https://arxiv.org/src/2612.46733v1) | Full eight pages, including proof and open questions | [M1–3](Meng.md) · [gauge plate](gauge.svg) |
| Pablo Bustillo Vazquez · [2612.47110v1](https://arxiv.org/abs/2612.47110v1) · Dec 29 18:21:53 · [PDF](https://arxiv.org/pdf/2612.47110v1) · [source](https://arxiv.org/src/2612.47110v1) | **Partial direct reading.** Point diagrams, scalar composites and their automorphisms are the focus. All 1,022 pages and 1,326 proof environments indexed. The full monograph reading remains open. | [B1–3](Pasting.md) · [braid plate](braid.svg) · [page](pages.tsv), [chapter](chapters.tsv) and [proof](proofs.tsv) locators |
| Mustafa Kesal · [2612.45513v1](https://arxiv.org/abs/2612.45513v1) · Dec 28 20:13:33 · [PDF](https://arxiv.org/pdf/2612.45513v1) · [source with Lean](https://arxiv.org/src/2612.45513v1) | Full nine pages, four figures, Pollard appendix and selected Lean statements and proofs | [K1–3](Kesal.md) · [K1b–c](Tail.md) · [entropy plate](entropy.svg) |

| Claim | Correspondence or failed map | Evidence class |
|---|---|---|
| M1 | Prime dimension of $B=\Omega\mathcal C$ leads to an object test through module categories. Prime rank would not supply the hypothesis. | Written corollary of cited 1- and 2-category classifications with exceptional module calculation |
| M2 | $V_{[e]}$ is the free simple over the identity coset, distinct from the monoidal unit. | Written computation using DY, existing mirror formula |
| M3 | $[F/2]\mapsto\partial_gF(h)$ via the singleton obstruction. Binary query count equals dimension. | Written proof, exact ranks through 8 variables, Lean Klein calculation |
| B1 | Native crossing gives an extra local system. The component-color string is its maximal quotient through permutations. | Written proof, complete small orbit checks |
| B2–3 | Three nonzero binary profiles become Fox colors. Homogeneous tests lose the antipode. | Written proof, positive-word minima, interpreter and restricted certificate |
| B4 | On an even register the constant direction is radical on the fixed-sum difference space. At nonzero sum its transvection supplies the missing translation. | Written proof, known second-weight exclusion, [four-slot adaptive minimax and pure orbits to eight slots](even.log) |
| K1, K1b, K1c | Bound the ambiguous residue strip by a tail density controlled by the hypothetical negative gap. | Written estimates, [conditional Lean scalar implication](Scalar.lean) and numerical checks. Outside the author's formal claims |
| K2–3 | Unit-cell smoothing adds a Jensen–Shannon correction. Strict entropy gain is equivalent to strict averaged disk gain for the installed sign and an independent hidden delay. | Subgroup counterexample, written proof and exact installed-word calculations |

The papers' results remain attributed to their authors. The extensions are derivations in this session. The pointed-module criterion, slant products, configuration topology, Fox action, polynomial minimum-weight bound and entropy-mixture inequalities are prior techniques. The literature checks do not establish priority for the combinations. No novelty claim.

## Replay

Run in this folder in a clone retaining the [pinned objects](upstream.txt). For the optional primary audit put the PDF and source archive of each paper at the six basenames in `sha256.txt` in `PRIMARY`. The TeX source is read directly from the archive. The page inventory uses Poppler 25.03.0. Its font-type warning during extraction did not prevent indexing all pages. Source archive repackaging may change digests.

```sh
set -eu
python3 -I sources.py "$PRIMARY" | diff -u sources.log -
python3 -I checks.py | diff -u checks.log -
python3 -I even.py | diff -u even.log -
lean -DwarningAsError=true Small.lean | diff -u lean.log -
python3 -I plates.py
git diff --exit-code -- '*.svg' Orbit.obl
cd ..
python3 -I replay.py Orbit
python3 -I audit.py
```

* [Independent checks](checks.py) and [log](checks.log) cover 21 and 506 orbits on the two complete populations, joint and pure actions, every shorter fixed positive return, three- through nine-slot odd cases, line ranks, all nine nontrivial cyclotomic orders for the 512-phase observation and 12 rational hidden-delay cases. The scalar carry comparison and 625 uniform-plus-arc entropy examples use floating point. [Plot tests](plates.py) render three vector plates, compare 312 register states against ternary transport, four gauging settings, 605 entropy settings, SVG bounds and mobile layout. Open [lab.html](lab.html) locally. No network is needed.
* [Core Lean 4.15.0](Small.lean) and [axioms](lean.log) verify seven lemmas covering the plane relation, square, cube, ternary encoding, two-bit line decoder, prime squeeze and a finite degree comparison. [Native program](Orbit.obl), [receipt](native.json), [restricted certificate](Orbit.cert.lean) and [axiom log](cert.log). [Replay script](../replay.py) built the original Rust tool with Cargo 1.88.0 and the same documented [walkthrough stand-in and import restriction](../README.md#reproduction-and-proof-scope). Five positive/negative judgments passed and each individual inversion failed. Unmodified certificate generation encounters the missing unconditional `StandardComplexity` import. Only that unused import is removed. All 15 emitted statements passed with 20 compiled modules on Lean 4.36.0. Both Lean checks use at most `propext`, `Classical.choice` and `Quot.sound`, with no `sorryAx`. This does not verify compiler correctness, general analytic estimates or a physical machine.
* [Primary audit](sources.py) and [log](sources.log) verify all six digests, the supplied hashes of 82 Kesal modules, a source trust scan and matching author axiom reports for 618 names. See `anc/Circular.lean` L89, `IntervalPower.lean` L52, `UniformLimit.lean` L64, `CirclePower.lean` L38, `Improved.lean` L83–94 and L120–128, `Split.lean` L147 onward, `Audit.txt` L99, L188 and `audit/Readback.lean`. Lean 4.33.1 and Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`. The official binary cache returned HTTP 403. The fallback build completed locally from source. [Rebuild](kesal.log) and [readback](readback.log) both passed. See the details below.
* The first group of replay commands completed successfully, with the expected negative controls and raw import failure handled by the replay. The source and page scan is separate from checking proofs. No primary paper is republished in this directory.


## Independent formal supplement

[Scalar.lean](Scalar.lean) L61–69 gives the precise implication formalized in Lean 4.33.1 with the paper's pinned Mathlib. Its variable $G$ is the **loss** $S-h(W)$, the negative of the signed gain in [K1b](Tail.md). Inputs are conditioning, the double-mixture inequality with the nonnegative terms dropped, and the one-sided mixture estimate for every log width $x$ with $e^x\le1/4$. The last uses the actual clipped mass $p$ instead of its upper bound. The proof establishes the dual entropy inequality, uses its slopes $A-1$ and $B$ to get $p\le4e^{-A}$, picks the admissible cut and obtains $G\le12e^{-m}$. This alternate derivation avoids the numerical root estimate for $p$. The [axiom printout](scalar.log) uses only the standard three. The measure-theoretic steps to the two mixture bounds and the further K1c estimates remain written proofs. Reproduce from the configured ancillary project with `lake env lean -DwarningAsError=true /absolute/path/to/Scalar.lean`.

## Kesal verification record

The prepared copy of the arXiv ancillary directory used the correct Lean release archive (SHA-256 `890afd185370f85666025b883914ab4f4b339136f8c96167b69cfb62aecaf235`). The Mathlib tag is v4.33.1. The eight transitive revisions were taken directly from its manifest. All nine revisions matched the independently generated Lake manifest. The source audit in [sources.py](sources.py) checks the primary source files against the paper's logs. The following commands show the subsequent clean source build and proof checks with that dependency checkout in place. Start in `anc` with the matching Lean distribution on PATH, after resolving packages. Set `FRONTIER` to the absolute path of this report directory.

```sh
set -eu
export LEAN_NUM_THREADS=4
lake build $(grep -h '^import Mathlib\.' *.lean | cut -d' ' -f2 | sort -u)
lake env python3 verify.py --jobs 3 --keep src-check
lake env printenv LEAN_PATH > ../leanpath
LEAN_PATH="$PWD/src-check:$(cat ../leanpath)" lean -j1 -DwarningAsError=true audit/Readback.lean > ../readback.log
cmp ../readback.log audit/Readback.txt
lake env lean -DwarningAsError=true "$FRONTIER/Scalar.lean" > ../scalar.log
cmp ../scalar.log "$FRONTIER/scalar.log"
```

All commands exited zero. Lake completed 3,115 jobs. The project verifier compiled into a new directory with one Lean thread per module, warnings as errors and an axiom audit. Module order in the log can vary. It passed all 82 files, including the index, and all 618 named statements. The 17 readback axiom lines, including two helpers, match the supplied text byte for byte. This is an independent local recompilation using the author's verifier, not an independent kernel implementation. The author's additional `leanchecker` passes were not repeated. None of these 618 statements includes the new uniform bound. Its additional scalar proof has its own log and explicit hypotheses.

## Portable edition

[Notes.pdf](Notes.pdf) contains the three detailed investigations, the two sharper tail estimates and the even-arity supplement. The embedded figures are vector drawings. Regenerate with `python3 -I print.py Notes.pdf` using Inkscape, Pandoc 3.1.11.1, XeLaTeX, Liberation Sans, Liberation Serif and DejaVu Sans Mono. Its links refer to the mathematical source checkpoint `64c43b76`. This live index contains the subsequent full Lean replay result.
