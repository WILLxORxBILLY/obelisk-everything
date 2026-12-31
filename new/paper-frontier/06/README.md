# 06 · How much does near equality force?

[18-page illustrated report](Notes.pdf) · [All checkpoints](../README.md) · [Source map](../MAP.md) · [Offline lab](lab.html) · [Computations](exact.json) · [Reveal tests](orders.json) · [27 heads](upstream.txt) · [PDF and TeX archive hashes](sha256.txt)

**The strongest written results concern Nguyen §11 questions 4 and 5.** A sparse tilting obstruction determines the common tolerance to leading order. An entry cap changes the exponent. Comparing predictions in two reveal orders gives a universal row factor that strictly improves $R$ exactly at nonuniform vectors with at least three positive entries. Independently, binary posterior area has a sharp entropy price and a coordinate reversal obstructs sequential levelwise colimits. These are written derivations for review. No claim of priority or general proof certification.

## Source and claim index

I read the six v1 papers in full, including supplementary sections, and compared arXiv histories, PDFs and source archives. 202 pages in total. Dates are December 2026 UTC. These are preprints. The retrieval used the unversioned URLs at the listed sole versions. Revisions can change the bytes. The original papers are linked, not bundled.

| Paper and submission | Paper result | Deduction and limitation |
|---|---|---|
| [15 · Akasaka](https://arxiv.org/abs/2612.39976v1), 23 at 21:10, 45 pp | Commuting adjoints and $\aleph_1$-filtered colimits | [A](Dagger.md) Sequential failure at every nonempty pattern via Miller's theorem. Uniform truncation restores filtered preservation. No fusion input. |
| [16 · Li and Zou](https://arxiv.org/abs/2612.40998v1), 23 at 08:39, 13 pp | Obstruction from microscopic charges and a Gaussian parity contradiction | [LZ](Gauge.md) Exponential joint bound in the explicit state. [Packing](pack.svg). Does not imply a general prohibition on gauge modeling. |
| [17 · Cheng et al.](https://arxiv.org/abs/2612.41194v1), 24 at 16:10, 56 pp | Convexity, transport and weighted Hölder proofs | [Z](Cheng.md) Exact constrained transport and finite matching law. [Z2](Area.md) Sharp binary mixture envelope. [Table](pool.svg) and [disk](disk.svg). |
| [18 · Diez and Wirth](https://arxiv.org/abs/2612.40824v1), 24 at 11:35, 52 pp | Two functional inequality routes, integral traces and embedding | [D](Ricci.md) Sharp dimension-free derivative coefficient and exact sharp-record matrix size. Effects and general von Neumann projections excluded from the size claim. |
| [19 · The Nguyen](https://arxiv.org/abs/2612.40351v1), 24 at 05:26, 21 pp | [N1](Nguyen.md) Random order, row comparison and equality | [N2](Stability.md) and [N2b](Cap.md) sharp rates. [N3](Clones.md) residual clone exponent. [N4](Row.md) universal strict correction. [Blocks](stable.svg) and [third column](triple.svg). |
| [20 · Ohta](https://arxiv.org/abs/2612.40437v1), 24 at 06:50, 15 pp | Boundary uniqueness fails with a totalized integral. Accepted hierarchy has linear slots. | [O](Boundary.md) One-direction local sufficient condition. No mass gap deduction or replay of the inaccessible Zenodo package. |

## Correspondences and dependencies

* **F8 and F18 → A and D.** A nonzero turn supplies an order-two group. Object selection alone loses paths. For sharp record projections in the indicated algebra each nonempty outcome costs at least one matrix dimension. These constructions add different structures to the same finite input.
* **EndpointKernel, [04/X6](../04/Geometry.md) → N1, N4 and Z.** Common depth and radius levels constrain cells by $i\le j$. Active rectangles admit nonnegative Gibbs weights. An all-ones reading background is separate. The smallest fibre is blind to the three-column penalty. The ordered constraint admits the classical Ferrers matching count and an exact entropy optimizer. Uniform matching on legal copies does not infer an actual preparation.
* **[05/U2–3](../05/Correction.md) + N1 → N3.** Positive scaled face weights give a Gibbs law on replicated matchings. The row product after optimal prices still loses a power determined by the squared scaling norm. Signed or complex weights break this route. No circuit hardness follows.
* **Entropy reports 28–29 + Z → Z2 ↔ LZ.** Normalize swept area by $\pi$. It equals the increase in squared conditional sign mean. At a binary mixture label this forces an entropy remainder. Residual radius bounds the success of a parity flip on a compatible ensemble. Fixed charges, sign data and actual compatible measurements are separate hypotheses.
* **[05/Wilson](../05/Wilson.md) and O.** A finite compact integral of a bounded continuous integrand is genuine. The noncompact boundary tests need their own validity witness. [F15](../MAP.md#register-and-execution) requires a single answer on each attained fibre. Sending missing and valid zero to one number destroys that property for the validity question. Ohta's pathology supplies no counterexample to the Wilson theorem.

The finite native witness tests logical determination. Operational use requires access to those readings. Physical realization requires an actual encoding and allowed transformations. Enactment requires a run on the intended system. Retention after further operations requires checking continuations, as [the mixture in X6](../04/Geometry.md) illustrates. A decoder alone supplies none of the other four steps.

## Ranked open questions

1. Determine the optimal row product on positive three-entry supports beyond the strict N4 correction. The inequality compares all ambient sizes. The size-three circulant is only a lower witness.
2. Establish a uniform N3 transition when a positive connecting entry vanishes with clone number. The fixed-support power jumps. The constants used for the binomial estimate need a positive lower bound.
3. Determine the sharp Z2 function for the four-variable conditional-copy restriction. Its coupling constraint rules out the general nontrivial equality example with constant outputs.
4. Separate the best compressed semigroup estimate in D from the sharp rotation derivative, and decide if slice finiteness alone suffices in O. These are separate regularity questions.

## Reproduction

Run from `new/paper-frontier` with the [parent toolchain setup](../README.md#reproduction-and-proof-scope). All listed verification runs passed locally. The PDF is a reading edition. The source reports carry the full links.

```sh
python3 -I audit.py
python3 -I replay.py Parity6
cd 06
python3 -I checks.py | diff -u exact.json -
python3 -I orders.py | diff -u orders.json -
lean -DwarningAsError=true Small.lean | diff -u lean.log -
python3 -I plates.py
git diff --exit-code -- '*.svg'
```

* [Checks](checks.py), Python 3.12.14. Enumerates 1,595 pairs of three-level margins through six copies, including all 713 feasible pairs, and checks both count and conditional table. Verifies reveal orders through $k=8$, exact block permanents and path orbits through nine sites. Entropy comparisons on 2,023 rational posterior laws, small-tilt ratios and clone slopes use floating point. [Two-order checks](orders.py) use rational arithmetic for 27,648 oriented identities on 728 three-row laws and ten four-row laws plus a separate sample. Entropy comparisons use logs in floating point.
* [Core Lean 4.15](Small.lean) checks eight declarations including both algebraic cancellations in N4, deterministic tail forcing and the overlap arithmetic, trace summation, finite actor maps and validity decoding. [Axiom report](lean.log). No external packages or proof holes. These do not formalize the analytic or entropy proofs.
* [Native input](Parity6.obl), [receipt](native.json), [restricted certificate](Parity6.cert.lean), [axioms](cert.log). Rust 1.88 locked build with the repository comparison stand-in, five judgments and five inverted controls. Lean 4.36 checked the model and five declarations with 20 imports after removing only the unused unavailable `StandardComplexity` import as in the parent replay. This is a restricted check. No unmodified full build is claimed.
* [Playwright and Chromium](plates.py) test 800 tilts, 180 triples, 486 posterior laws and a sharp preset, 16 pools, 77 packings, narrow width and all five vector exports. The lab runs offline. The illustrated edition uses Pandoc, XeLaTeX and Inkscape. Run `python3 -I print.py /tmp/Frontier06.pdf` from the edition commit.
* The inputs used from [Nguyen §§2–8](https://arxiv.org/pdf/2612.40351v1#page=5) include the paper's row estimates for N2. N4 uses just random-order entropy and concavity. The literature check included Anari–Rezaei, Brégman stability, the paper's cited comparisons and Miller's mapping-space theorem. These checks do not establish priority. No reported author formalization was counted as locally checked.
