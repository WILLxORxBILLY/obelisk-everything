# From the two constructors to exact residual demands

[D7 and cost boundary](BOUNDARY.md) · [Native computation](response.py) · [Inverse statuses](response/law.json) · [Lean iff](Residual.lean)

Given one supplied bank, close the input readings and one under other to obtain A. Ask what can happen along a path in a D7 expression. At a step with one unresolved child, other translates the demand by the fixed sibling. Change discards the rows with zero sibling if their demand is already zero, and passes on the demand on the remaining rows. These rules are forced preimages. The unrestricted rules can also leave the sibling unresolved and retain the joint relation on both children. On a shared DAG repeated names must agree.

For the part with siblings in A, merge consecutive translations by XOR. The grammar along a path becomes

    L₀ = A
    Lₖ₊₁ = { a + b u | a,b ∈ A, u ∈ Lₖ }.

Here k is a grading by occurrences of change along the path. A unit allows padding. This is the entire fragment with at most one unresolved nonlinear child at each step and all fixed siblings free. It is only a fragment of F11. Choosing to evaluate this fragment first is an evaluator decision.

Let Fit(k,P,t) mean that a term in Lₖ agrees with t on P. Then

    Fit(k+1,P,t) iff some b ∈ A satisfies both
        Fit(0, P ∩ {b=0}, t)
        Fit(k, P ∩ {b=1}, t).

The native primitive table evaluates wrong = other(change(b,u),e), with e = t + a. Force on the compatible rows yields free, infeasible, forced 0, forced 1 in (b,e) order 00, 01, 10, 11. Covers refutes dropping any one of the three readings for wrong, derive returns an expression and Swift repair confirms minimum three in that vocabulary. The table supplies the exact local relation, without any least witness entering the rule.

If a fits on the discarded rows and v fits on the retained rows, form a+b(a+v). Conversely a+b u supplies a on the discarded rows and a+u on the retained rows. Every Lₖ is closed under translation by A. [Lean](Residual.lean) proves the equivalence for arbitrary case types, predicates P and XOR-closed A. This removes the earlier extra requirement that the globally zero-padded discarded part of t be affine. The correction a can have arbitrary values outside the discarded rows.

The restriction is real. For q=x₁y₁+x₂y₂ on the full four-cube every nonconstant affine b has a three-dimensional zero fibre. No such fibre can be isotropic for a nonsingular alternating form of dimension four. The base condition fails on every possible proper first cut. Constant cuts either require q to be affine or defer the same problem. Yet two parallel changes plus other compute q. Testing a fragment can supply witnesses but cannot exclude an unrestricted DAG on failure.

## Replay

Use the build and exports in [the boundary replay](BOUNDARY.md#replay) in this directory.

```bash
export LEAN_PATH=$(mktemp -d)
lean -o "$LEAN_PATH/Locality.olean" Locality.lean | diff -u Locality.log -
lean Residual.lean | diff -u Residual.log -
out=$(mktemp -d)
OUT="$out" python3 -B response.py
diff -r response "$out"
```

Exit 0. Lean 4.15.0 reports propext for residual, no sorry. The empirical repair is relative to the three offered local columns. No new source primitive is assumed.
