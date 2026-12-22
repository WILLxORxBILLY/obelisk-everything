# Where the metric entered the wording

All dates below are December 2026 in Chicago time. These are Git timestamps. A commit author field alone cannot tell us who typed a sentence or who approved it.

## v5 prose

| Time | What changed |
|---|---|
| Dec 3, 9:45:50 p.m. | [342505b](https://github.com/WILLxORxBILLY/obelisk-v5/commit/342505bef7e8984453f9e8ae3467c6db182b5ee7) put the cone in Euclidean space and put both units on a common length scale in README primitive 2. |
| Dec 3, 10:03:53 p.m. | [480c6e1](https://github.com/WILLxORxBILLY/obelisk-v5/commit/480c6e1c354249e74f5c7737ef8e5714116f9f19) wrote the Euclidean line element and volume element into that paragraph. |
| Dec 5, 2:32:46 p.m. | [c73108d](https://github.com/WILLxORxBILLY/obelisk-v5/commit/c73108d8c70aee3367e5560774fa2900b50ddd91) removed them from primitive 2 on the correction branch. The [provenance note](https://github.com/WILLxORxBILLY/obelisk-v5/blob/c73108d8c70aee3367e5560774fa2900b50ddd91/reviews/research-frontiers/metric-free-core.md#L1-L7) says it found no sign-off for the addition. |

On Dec 11, the remote head for `claude/combine-65-68` was `c73108d8`. The remote head for [v5 main](https://github.com/WILLxORxBILLY/obelisk-v5/blob/cfbdb4f35d75b9655751015c1f8d19ead8c0c8f5/README.md#L10) was `cfbdb4f3`. The latter still calls the Euclidean reading provisional in primitive 2. The correction is absent from that main branch.

## v6 assumptions and definitions

* On Dec 6, [PermanentCone](https://github.com/WILLxORxBILLY/obelisk-v6/commit/e7ee2d9a35f4ebeb1398d1c0471740c2b2b25109) and [MatrixChart](https://github.com/WILLxORxBILLY/obelisk-v6/commit/5862704333b13fba149738dc70ab699388ff2e25) declared the length of a coordinate pair as extra input. On Dec 10, [FormBoundary](https://github.com/WILLxORxBILLY/obelisk-v6/commit/6cb497850e64e487ccbf5748c0b5882e2cfb3156) used it as an explicit hypothesis for a comparison with a symmetric form.
* On Dec 10, the [System P text](https://github.com/WILLxORxBILLY/obelisk-v6/blob/0fa795a741ef7a19f4da2fafb5c7145c34b080f1/THEORY.md#L31-L56) was authored at 7:26:55 p.m. and committed on the line leading to main at 8:38:07 p.m. as `0fa795a`. Under **Axioms**, P4 gives $r^2=x^2+z^2$ and explicitly calls it a chart choice. [O1](https://github.com/WILLxORxBILLY/obelisk-v6/blob/0fa795a741ef7a19f4da2fafb5c7145c34b080f1/THEORY.md#L67-L70) separately posits an inner-product space. Those assumptions are stronger than the locked invariants. P4 assigns a Euclidean length to a coordinate pair. It does not supply the full v5 line element on the underlying points.
* The Dec 11 remote v6 head `a1c9250` and the checked worktree `bcc0082` have identical THEORY.md and Primitives.lean contents. The [locked Lean definitions](../../chatgpt-intake/core/Obelisk/Primitives.lean#L22-L73) carry no distance, norm, measure or angle. The initial v6 header mentioned 45 degrees. The Dec 9 change replaced the header, and the Dec 10 package move changed the path.

I compared v6 commit `eddfadc:Obelisk/Primitives.lean` and the current `core/Obelisk/Primitives.lean` from the line beginning `namespace Obelisk` through the end. Both SHA-256 digests were `32b24f4d4db24504c6a5d71ce08abb1343231d56de21236f46b39996b84d67fa`. The full current file also matches the repository's hash lock.

## Correction to the earlier reconstruction

The earlier answer treated the additional P4 coordinate choice as a starting point for reducing Obelisk. That overstated its status. The old one-law calculation used an amplitude representation and a Gram construction, then made a Euclidean identification when translating its determinant to a radius. The [setpoint proof](Setpoints.lean) is independent of all three steps. Neither project's source files were edited.
