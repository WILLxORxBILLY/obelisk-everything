# What can the language recover about itself?

[Original D4][D4] · [D5][D5] · [D7][D7] · [F11][F11] · [F12][F12] · [F16][F16] · [Lean](Locality.lean) · [native fixtures](boundary/) · [enumerator](boundary.py)

## Strip the proposed feature vocabulary

On cases X with supplied Boolean inputs S and one, the **least** family containing these inputs and closed under other and change is exactly the Boolean columns constant on joint S-fibres. Inclusion follows by structural induction. Conversely form each occupied fibre indicator as a product of its matching literals (complement by other with one). XOR the disjoint indicators where a requested column is one. This is a construction and does not make any specific fibre order necessary. Without a unit, all expressions vanish on the zero record. In that variant every covered column vanishing there is expressible by expanding the same construction into monomials with zero constant coefficient, assigning zero to a missing zero record.

The same proof holds **on a space of candidate actions**, once their readings are supplied. It cannot create those readings from nothing. Under a constant record every expression is constant. More sharply, D7 evaluates pointwise. The two banks p=(0,0) and q=(0,1) agree at the first row but global coverage by a constant differs. Even with a unit, no uniform expression marks that judgment on every row. [Lean](Locality.lean) checks this for arbitrary syntax, and [Global.obl](boundary/Global.obl) runs the external judgment. Inlining finite acyclic sharing preserves the result. A machine allowed to inspect whole banks can decide this question. D7 explicitly places recover outside the term grammar. The obstruction concerns internalization and does not prohibit the external algorithm.

Even the richer judgment vocabulary plus equivariance cannot pick a first member of an orbit without a fixed point, by the [earlier symmetric example](../discovery-orbits/THEOREM.md). The force status of a fibre is intrinsic. Its first witness can depend on order.

## Strip the metric

D5 and F11 explicitly retain a particular convention for solution cost. Removing it is a counterfactual weakening. Even keeping it tells us no exchange rate between finding a circuit and enacting it.

Take the exact F11 carry on all eight assignments. With zero and one supplied, count shared binary gates by (other, change). The attainable Pareto minimum set is

* (3,1) for a + (a+b)(a+c)
* (2,2) for ab + c(a+b).

Zero changes leave an affine expression. With at most one XOR every wire is a monomial or the product of a monomial with the sole two-term sum, since this sum is idempotent. Thus no wire has the three distinct squarefree monomials ab, ac, bc in its unique multilinear form. It remains only to rule out (2,1). The [ledger](boundary/boundary.json) tests all 420 states at that price. A state is the set of previously computed truth columns. Every pair of distinct available columns can be the next gate. Equal operands or an already present result cannot occur in a Pareto-minimal program because such a node can be replaced at all uses. States with equal sets and equal cost have equal futures. This proves the finite test covers arbitrary reuse. [Both circuits](boundary/Carry.obl) also pass native force and covers.

For positive prices u per other and v per change, (3,1) uniquely wins in resource counts iff u < v. The other point wins iff u > v. The exact tie is u = v. Two opposite strict preferences need one extra bit to select the winning **count**, verified by Swift repair on that two-case task. This bit is external. The semantic data are identical. With a tie allowed as a third required answer the alphabet would instead need three symbols. The same argument applies to discovery methods trading preparation for per-use savings whenever the deployment horizon is unspecified.

## A constructive direction from the grammar

For every Boolean context f of one hole, even a repeated one, f(b) = f(0) + (f(0)+f(1)) b. The two coefficients are forced by evaluation. For output demand t on domain P the exact inverse of a+b·u requires a=t on P where b=0 and u=a+t where b=1. [Lean](Locality.lean) checks both statements. Applying this identity to successive term positions derives a language of residual demands. It supplies no ranking of contexts.

## Replay

With the [pinned build](../force-discovery/build.sh), from this directory on Linux, Lean 4.15.0 and Python 3.12.14, run

```bash
lean Locality.lean | diff -u Locality.log -
export CORE="$build/finite" OBL="$build/engine/w/fundamental/rust/target/release/obelisk-lang"
out=$(mktemp -d)
OUT="$out" python3 -B boundary.py
diff -r boundary "$out"
```

Both checks exited 0. No sorry. The first two printed theorems use no axioms and pull uses propext. Native checks use the repository v8 stand-in for Space and receipts. The 65 ms initial Python process observation includes native calls and the exact small-state audit. Failed development attempts and proof design are outside that replication.
[D4]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md
[D5]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D5/text.md
[D7]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md
[F11]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F11/text.md
[F12]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md
[F16]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md
