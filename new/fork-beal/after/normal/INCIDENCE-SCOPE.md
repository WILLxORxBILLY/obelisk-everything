# Report 18 · Formal scope of the frame theorem

[Incidence.lean](Incidence.lean) imports the actual [Report 17 theorem](../reuse/Four.lean).
All 36 theorem dependency lists appear in [Incidence.log](Incidence.log).
The statements use a symmetric binary table `T.g`. A frame consists of
orthonormal labels resolving every pair of table entries. Separation means
equal columns imply equal labels. The parameter monoid is additive and
commutative. The intended example is a binary vector space.

## 1 · From fourth moments to membership

`quartic_iff` assumes separation and resolving frames at every parameter.
Vanishing fourth-moment sums on the anchored parallelograms
`0,p,q,p+q` are equivalent to additivity of every membership bit after
subtracting its value at zero. The implication uses `FourFrames.four_frame`.
An arbitrary family passing checks at a few inputs is outside this conclusion.

## 2 · What a finite certificate actually proves

Fix a family with **affine membership flags**, for example the extrapolation
of the sampled sets on a binary basis. Assume resolving frames only at
zero and a finite list of generators. Here generation means every parameter
is a sum of a subset. The following are equivalent.

1. Every extrapolated set is a resolving frame.
2. Active labels with nonzero mutual pairing have equal linear parts.
3. Every sum of two distinct generators gives an orthonormal set.

`sampled_iff` and `pair_iff` prove both equivalences. In (2), `sampled`
and `from_samples` reduce activity and direction equality to the original
samples. For distinct adjacent labels the intercepts must then be opposite,
since they cannot coexist in a sample. In (3), full resolution at the
pair sums is unnecessary. The proof of the converse in (2) matches each
base atom's whole set of hits to one sampled frame, then transfers those
local identities to all table rows using `local_resolution`.
`determined` proves uniqueness among affine extrapolations. For dependent
generators a consistent affine extrapolation needs a separate check.
Application to a declared affine tensor requires verifying that the
sampled frames realize its entries and that the extrapolation agrees on
all parameters. These hypotheses cannot be inferred for hidden data.

## 3 · Orthogonal alternatives and resource counts

`equal_dir`, `complementary` and `orthogonal` separate active labels by
linear part. Each direction slice depends on just the value of that one
bit. Opposite slices are disjoint, span the same space of table columns,
and have the same cardinality (`equal_span`, `slice_size`). The transfer
of binary coordinates has a proved left inverse wherever the destination
resolves the source rows. Under separation, a nonempty slice that switches
has size at least four. Each departing label has at least three hits and,
in size three, all departing labels would have identical columns
(`three_hits`, `min_four`). These slice statements group equal directions
together. They allow several disconnected components with one direction.

If the finite union of active labels has size N, the base frame size is r
and f labels have constant presence, `support_card` proves N + f = 2r.
The proof splices every nonconstant direction to its opposite state.
`flipAt` uses classical choice for this counting identity.
`flip_generator` shows that a finite generator scan suffices to realize
each separate flip. A common parameter for all those flips need not exist.

## 4 · Rewiring and replay

`splice_frame` permits arbitrary independent local presentations selected
once per direction. Every such combination resolves the table.
`quartic_splice_iff` also permits the selections to depend arbitrarily on
a new additive parameter. With separation, the resulting family satisfies
the fourth-moment law exactly when each active direction's selected bit
changes additively relative to zero. This criterion concerns the induced
bits, even if the selection algorithm itself branches. It does not prove
attainability under the original control map or certify source execution.

For Lean 4.36 use the bundle's mathlib search path. From this directory
build the imported module in a temporary directory and prepend it to
`LEAN_PATH` before checking this file.

```sh
set -eo pipefail
work=$(mktemp -d)
lean -j2 -DwarningAsError=true --root=../reuse -o "$work/Four.olean" ../reuse/Four.lean | diff -u ../reuse/Four.log -
LEAN_PATH="$work:$LEAN_PATH" lean -j2 -DwarningAsError=true Incidence.lean | diff -u Incidence.log -
```

The checked results concern table mathematics. The Python recognition
algorithm, graph refinement into connected components, generated native
programs, physical provenance and holdout assumptions have separate checks
or arguments. None is imported as an extra Lean assumption.
