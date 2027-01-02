# 22 · The price of a missing turn

**Review Symmetry and Entropy Papers**, [routing §1.10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1aa2273bc7935746ea3e607b9fda0ea186966dda/new/joint-acquisition-frontier/FULL-RESEARCH-ROUTING-20270102-0204.md#L36), branch `research/frontier-symmetry-permanent-a7402301`, from [21](../21/README.md) at 1f2e2ac50. [Heads](upstream.txt).

* [Seven and only seven](Stock.md). Rigidity, exact signed synthesis, linear-work logarithmic-depth preparation on the hard family. Sparse A needs exactly five layers at seven turns.
* [Observability and paid frames](Access.md). The full coherent live sign space costs two. On the full extension even approximate unitary implementation retains the quadratic obstruction. Closing the six contextual visits costs 14, 10, 8 or 6 rotations with zero through three preparations.
* [Lean](Seven.lean) · [Axioms](seven.log) · [Native](Spin.obl) · [Judgments](native.json) · [Certificate](Spin.cert.lean) · [Axioms](cert.log).

## Attribution and limits

The seven-factor **existence** construction belongs to the inherited [growth proof](../17/Growth.md) and is also explicit in Gargiulo, Herringer and Zeier [arXiv:2606.09773v1, pp. 158–159, Table XVII and (308)–(309)](https://arxiv.org/abs/2606.09773v1). Their Definition 27, Lemmas 28–30 and (75)–(78) treat pathological transvections and the Clifford extension. See also [Pllaha, Volanto and Tirkkonen, Theorems 1–2](https://arxiv.org/abs/2102.11380v1) on symplectic factorization, [Sjöstrand, Theorems 1.1–1.3](https://arxiv.org/abs/2312.03933v1) on transvection orbits and [Dehaene and De Moor, Theorems 1–2](https://arxiv.org/abs/quant-ph/0304125) on binary Clifford phase calculus. The prior-art check used selected proof passages. No publication priority claim. Here the center itself is forbidden as a paid direction, we classify **all** shortest factorizations, charge fanout-enabled preparation separately, and price the signed experiment. The fixed-roster and stocked metrics cannot be substituted for one another.

## Replay boundary

Python 3.11, Lean 4.36.0 and the [inherited pinned compiler build](../replay.py). Run `lean -DwarningAsError=true Seven.lean`, `python3 -I native.py` with LEAN36 set, then the matching Python sources stock, short, signs, prepare and tour. Compare stdout against stock.json, short.txt, signs.json, scale.json and tour.json. The compiler replay checks all 36 single-verdict mutations and 76 certificate statements under the inherited unused-import restriction and build stand-in described in [21](../21/README.md#formal-and-executable-boundary). Lean covers the moment and rank-two exclusions, integer budget implication and cocycle calculations. The dimension reduction, quantum distances, large searches and induction on preparation are written or computational proofs outside Lean.
