# Proof and replay

The main bounds are deductions in a finite binary comparison algebra. The group action on the complete register, the native readout, the stock of references and the borrowed-register instruction set are separate hypotheses. All dimensions here are algebraic. No Hilbert-space memory optimum, physical force or biological mechanism is inferred.

## What was checked

| File | Check |
|---|---|
| [Lean source](Frontier.lean) · [log](lean.log) | Selector identity, doubled-space cancellation for commuting involutions, and the order-table identity for arbitrary isometries with inverses. |
| [Register](space.py) · [log](space.log) | Every elementary generator on the address labels and register basis for every \(k\) in ranks 4, 6 and 8. All 512 full maps of the smallest compact example. Native pairing, decoding, the smaller decoder-only construction and single-swap defects. |
| [Order curve](curve.py) · [log](curve.log) | All intermediate sizes and all coordinate direction pairs for \(2\le k\le d/2\) at \(d=4,6,8\). Computes the table directly from compositions. |
| [Matching](matching.py) · [log](matching.log) | Calibrated probe pairing, matrix rank and support at every budget in even ranks 4 through 12. Cross-checks the [3D stack](stack.html) edge lists. |
| [Observation](sight.py) · [log](sight.log) | All 4,356 ordered proper stock pairs in rank four. Depth, compiled cuts, corners and basis costs through rank eight. |
| [Borrowing](borrow.py) · [log](borrow.log) | Primitive reversible words. The private example in rank four checks all 4,096 input triples for a selected swap. Larger dimensions use the explicit full or sampled coverage in the log. |
| [Expression compiler](gram.py) · [log](gram.log) | All 16,384 two-flip selector candidates, 65,536 ordered compositions in a plane example, small sample obstructions and every stock for tuple swaps in ranks two and four through three slots. |

The Lean file proves the stated identities over the repository signature. The dimension estimates, existence constructions and classification arguments in this reader are mathematical proofs in prose. Computations test specific instances. The two-flip impossibility uses an exhaustive finite check as part of its proof.

Run **bash replay.sh** from the extracted folder with Python 3.9 or newer. This compares the exact outputs to the six saved logs and regenerates the private trace viewer in a temporary directory. Run **bash prove.sh** for the Lean checks using the included toolchain pin. The three base files are copies of the corresponding files in the workspace's shared-probe/input directory. The [reader build script](reader.cjs) uses Node 22 with marked 15.0.12 and KaTeX 0.16.22. The finished reader uses native MathML and opens offline. All five diagrams support rotation and scalable vector export.

## Relation to earlier mathematics

There are close antecedents. [Anantharaman and Sule](https://arxiv.org/abs/2010.14601) study linear representations of finite-field maps and the groups they generate. [Barry and Wong](https://doi.org/10.1017/S1446788700018760) study abelian 2-subgroups of finite symplectic groups in characteristic two. [Coppersmith and Grossman](https://doi.org/10.1137/0129051) establish alternating-group generation in related constructions. In particular, alternating-group generation on its own is a poor candidate for a priority claim.

The specific question here fixes an address action, an encoder with prescribed readout and the original probe pairings, and asks how the rank of an order test varies with ambient dimension. The proofs are self-contained under those hypotheses. This targeted comparison with prior work does not establish publication priority.

