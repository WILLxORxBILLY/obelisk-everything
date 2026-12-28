# Reading the rank manuscript against Obelisk

[Results and proofs](Report.md) · [Source on alphaXiv](https://www.alphaxiv.org/abs/2612.birch-and-swinnerton-dyer-rank-conjecture)

The source is OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*, alphaXiv identifier 2612.birch-and-swinnerton-dyer-rank-conjecture. I used the full text returned by alphaXiv. The extraction exposed no separate version number. The saved extraction has 3,334,063 characters and an unbroken run of printed headings 1 through 896. Sixteen SOL 6.2 medium readers divided that text into 56-page assignments. I read the organizing arguments and rechecked the specific transfers against the text. This is whole-manuscript coverage by a team. There was no independent verification of every lemma, external preprint, or diagram. Formula layout in extracted text can split symbols, so the page and theorem references identify the intended passages. [Coverage check](verified.txt)

## The two implications and the dependency boundary

Theorem 1.1 asserts equality of the Mordell–Weil rank over the rationals and the central order of the L-function. Theorems 1.2 and 1.3 give the two implications separately. The manuscript explicitly excludes the general leading-coefficient formula from its result. Neither implication needs finiteness of the Tate–Shafarevich group as a conclusion assumed up front. Its dependencies are nevertheless substantial. On p. 11 the authors identify the restriction constructions of [34,36], the input from [35] through [36], and [66,67] on arithmetic tensor geometry. The bibliography on pp. 894–896 lists those companion works. The statements below describe what the manuscript argues. They do not independently establish the rank conjecture.

| Printed pages | Role in the manuscript | What to retain when translating |
|---|---|---|
| 1–12 | Examples 1.4–1.5 turn intersections into failure to prescribe two restrictions independently. Definition 1.6 identifies their common quotient. | Work on one source. A shared image constraint can be tested without coordinates. |
| 13–20 | Weighted prime-power terms and correlation averages give a limit for the central order, using [36]. | The triangular weight follows from overlap of translated windows. It is specific to the averaging law. |
| 21–117 | Bound the same height change from two sides. Lemma 3.87 locates shared local conditions. Example 3.90 prevents simultaneous interpretation of all pair laws. | Equal pairwise marginals may admit no common realization. Three disjoint events of probability 1/2 are impossible. |
| 118–298 | Chapter 4 develops translation, register comparisons, recoding and control of minimizing cuts. Definition 4.111 concerns presentation invariance. | A reconstruction independent of a presentation must survive its stabilizer. This alone does not establish separation. |
| 299–352 | Bring translated flags together on a common space of sections. | A comparison of subspaces needs a common space and control of what the comparison forgets. |
| 353–416 | Compare the translated flags locally and extract a correlation correction. | Preserve the joint test before averaging. Agreement of a score law need not identify the particular cut. |
| 417–505 | Chapter 7 proves the estimates in Part I on simultaneous choices. In the proof sketch, suppressing controlled errors, 2m ≤ W ≤ m+Q. Averaging Q gives the analytic bound. | Optimizing separate experiments with unrelated witnesses would not give this squeeze. |
| 506–556 | Vary the coupling while keeping marginal widths fixed. The model loss in (8.0) is r times the squared mixed degree under the stated width hypothesis. | A mixed response can reveal a direction silent in either marginal. Do not transfer the coefficient r. |
| 557–615 | Introduce enough perturbations to recognize degrees and compare optimizer intersections. In §9.14 two placements share a pressure, but a further small penalty probes intersection rank, leading to (9.45). | Test an overlap in addition to total rank. The two previous handoffs give a finite example. |
| 616–730 | Compatible products, commuting projectors and second moments turn a rank bound into simultaneous directions. Example 10.79 has full-rank mean with rank-one samples. Lemma 10.80 controls the spectral deficit. | Inspect a common realization. The mean of outer products of independent random signs is the identity regardless of their individual rank one. |
| 731–792 | Chapters 11–12 arrange translation and compatible quaternion actions. The four real coordinates per quaternion have to be reconciled with the required number of directions. | Counting coordinates is distinct from counting independently usable directions. No quaternionic structure follows for Obelisk. |
| 793–827 | Joint translation cost. Example 13.21 shows why rank-one variation misses the determinant. The manuscript then uses flatness and additional reference tests. | This is the direct entry into the ordered port problem. Our inverse is finite integral linear algebra with its own hypotheses. |
| 828–871 | Local recurrence, simultaneous comparison and a positive-rank return. | A witness selected independently for each condition cannot simply be treated as one fixed witness. |
| 872–888 | Support identification via diagonal comparison, a fixed nonzero test, rationality, and a separate independence argument. See Lemmas 15.5, 15.12, 15.14–15.15 and §15.8. | Being localized to a unique support, being definable over the desired field, and being independent are separate claims. |
| 889–896 | Chapter 16 applies the proposed rank formula to counts, twists, extensions, Selmer coranks with further input, congruent numbers and a termination criterion. References follow. | An equality can close a pair of opposing certificates. Only the certificates established in the finite model are used here. |

## Reading notes by assignment

* [Pages 1–56](notes/P001.md)
* [Pages 57–112](notes/P057.md)
* [Pages 113–168](notes/P113.md)
* [Pages 169–224](notes/P169.md)
* [Pages 225–280](notes/P225.md)
* [Pages 281–336](notes/P281.md)
* [Pages 337–392](notes/P337.md)
* [Pages 393–448](notes/P393.md)
* [Pages 449–504](notes/P449.md)
* [Pages 505–560](notes/P505.md)
* [Pages 561–616](notes/P561.md)
* [Pages 617–672](notes/P617.md)
* [Pages 673–728](notes/P673.md)
* [Pages 729–784](notes/P729.md)
* [Pages 785–840](notes/P785.md)
* [Pages 841–896](notes/P841.md)

## Evidence and reproducibility

Run `bash verify.sh` here. It depends on the sibling frontier study’s path primitives and native launcher, the installed Python and NumPy, Node, the checked Obelisk executables and the shared Lean cache. It writes only in this study. The earlier frontiers are imported as read-only inputs.

* [Lean declarations](proof/Probe.lean) and [axioms](proof/verify.log) cover the decoder, original exchanges, rank-one invisibility and cancellation. General matching, lower-bound and continuation proofs are written in the report. The finite scripts test them.
* [Quadratic laws](test/ports.log) and [unimodular panels](test/gen.log) exhaust the stated binary and integral problems. The code uses exact fractions for the determinants.
* [Native outcomes](test/native.log) include 225 Born probabilities from all 15 six-endpoint matchings, reconstruction of each, exact fixed menus at four and six, and the indispensable-rank adversaries at eight, ten and twelve. The native array limit prevented a single eight-endpoint optimization request. The larger cases use independent collision pairs plus a simultaneous constructive decoder. The local compiler independently checks four and six. Complex states use the real block embedding, with half the doubled density to preserve trace. [Native script](test/native.py)
* [Integer prefix replay](test/bridge.log), [fixed](test/cuts.log) and [adaptive checks](test/adapt.log), [future spans](test/future.log) and [display checks](test/view.log) give the remaining evidence. The interactive figure uses actual operator signs on the chosen vacuum input. Its optional two-sign change is a counterfactual state, independent of the prefix.
