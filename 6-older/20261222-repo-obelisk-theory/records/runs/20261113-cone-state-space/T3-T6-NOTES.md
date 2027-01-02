# T3 and T6: notes (tracker #203, Gate 0)

Agent-written 2026-11-13 UTC by Claude Code subagent alpha-trion for the worker session on branch `claude/cone-state-space-af3d66` (worktree at `0ae1dbcb`, not lead). **tracker #203.** Both modules are ADDED candidate encodings and adopt nothing. Nothing here gives a meaning to A, to the 45° angle, to departure, to the surface, or to any item Will is holding (L3, V = L2·L3, the residual space, the density line, H1). Nothing is read as, or measures, activation. No law of motion is chosen. No definition is motivated by Canonicle or any other application.

Files written (and nothing else):

- `theory/proofs/lean/Obelisk/ConeStateSpace.lean` (T6), 699 lines, sha256 `750a90fccce9bc407d5dc6e32be17f49d35ebf0bd5fd49ea3322b0385cd80b47`
- `theory/proofs/lean/Obelisk/ConeMirror.lean` (T3), 574 lines, sha256 `1434f9cd257aea6bb28b4004b4761da3adf0ee92add6962ca5cbe6eb3a848f7e`
- this file

Both compile standalone against the main checkout's existing build, with no errors, no warnings, no `sorry`, `admit`, `axiom` or `native_decide`, and every declaration within `propext`, `Classical.choice`, `Quot.sound` (environment scan below). `lake build` was not run (the brief forbids it); see "Not done".

## Pictures first

**T6, a fact with three outcomes.** Write a state as a 3 × 3 table of numbers ρ, rows and columns "is", "isn't", "neither", symmetric, never giving a negative value to any mixture, with diagonal summing to one. Read three numbers off it: is minus isn't (z), twice the is/isn't cross term (x), and the weight on neither (w). Put the point at horizontal position (z, x) and height w. *Before:* the cone is a solid drawn in space. *After:* the cone is exactly the set of points these tables land on. The table diag(0.5, 0.2, 0.3) lands at radius 0.3, height 0.3, inside. The table of the unit vector (0.6, 0.8, 0) lands at radius 1, height 0, on the rim of the base. The table with all weight on neither lands on the apex, and it is the only one that does. Now take a point outside, radius 0.8 at height 0.5 (departure 0.3). Build the is/isn't block it would need: ½[[0.5 + 0.8, 0], [0, 0.5 − 0.8]] = diag(0.65, −0.15). That block gives a negative value, −0.15, which is minus half the departure. So a point is on or inside the cone exactly when the block it asks for gives no negative value, and how far outside it sits is twice the most negative value. The shape that survives is unchanged: this reads the cone, it does not move it.

**T3, the mirror.** Take the same flat slice through the axis and the same outside point, radius 0.8 at height 0.5. Its arm straight down lands on the surface at radius 0.8 (height 0.2); its arm straight across lands at radius 0.5 (height 0.5). Those two landings and the point are three corners of a rectangle; the fourth corner is radius 0.5 at height 0.2, and it is inside the cone. Its vertical meets the surface where the point's across arm landed, and its horizontal meets the surface where the point's down arm landed: the fourth corner swaps the two landings. In coordinates (radius, depth below the apex) the point is (0.8, 0.5) and the fourth corner is (0.5, 0.8): the swap. On the square of those coordinates the diagonal is the surface, the triangle below it is the outside (where both arms land), the triangle above it is the inside of the cone. On the lattice of `ConeSwitch`, a place cell (i, j) is (cell of the down landing, cell of the across landing) = (radius cell, depth cell), and TheWall's unfold of a pattern on the cone's region to the full square is symmetric across the diagonal: its other half is the mirror image of the region, sitting on the inside of the cone. Nothing changes shape: the cone, its surface and its volume are as they were.

## T6, `Obelisk.ConeStateSpace`

Coordinates: `IsState ρ` is `ρ.PosSemidef ∧ ρ.trace = 1` for `ρ : Matrix (Fin 3) (Fin 3) ℝ` (Mathlib's `PosSemidef`, used directly). `toPt ρ = (!₂[ρ 0 0 − ρ 1 1, 2 * ρ 0 1], ρ 2 2) : Point`. A unit vector in (d) is a pair `u0, u1` with `u0² + u1² = 1`; `blockM_quad` ties the form to the matrix.

| Lean name | Plain statement |
|---|---|
| `block_identity` | (a + c)² − ((a − c)² + (2b)²) = 4(ac − b²). |
| `block_ineq` | If ac ≥ b² then (a − c)² + (2b)² ≤ (a + c)². (The brief also assumed a, c ≥ 0; not needed for this inequality.) |
| `block_eq_iff` | Equality holds exactly when ac = b², for any reals. |
| `disc_of_forall`, `form_nonneg` | A two-variable quadratic form is never negative exactly when a ≥ 0, c ≥ 0, b² ≤ ac (the two directions). |
| `block_of_psd`, `pairs_of_psd` | For a positive semidefinite 3 × 3 matrix: ρ₀₀, ρ₁₁ ≥ 0 and ρ₀₁² ≤ ρ₀₀ρ₁₁; ρ₀₂² ≤ ρ₀₀ρ₂₂; ρ₁₂² ≤ ρ₁₁ρ₂₂. |
| `state_mem_cone` | Every state's point is in `Obelisk.cone`. |
| `pure_isState`, `pure_on_surface` | For a unit vector v, `v vᵀ` is a state and its point is on the slanted surface. |
| `on_surface_iff` | A state's point is on the surface exactly when ρ₀₀ρ₁₁ = ρ₀₁² (its is/isn't block has zero determinant). |
| `mixed_on_surface` | diag(1/2, 0, 1/2) is a state on the surface that is not `v vᵀ` for any v: surface does not mean pure. |
| `toPt_not_injective` | The pure state of (e₀ + e₂)/√2 and the mixed diag(1/2, 0, 1/2) have the same point: `toPt` forgets ρ₀₂ and ρ₁₂. |
| `apex_fibre` | A state's point is the apex exactly when the state is diag(0, 0, 1), all weight on "neither". |
| `diag_slice` | A state with ρ₀₁ = 0 lands in the cone on the slice x = 0. |
| `blockState`, `toPt_blockState`, `blockState_isState` | Every point of the solid cone is the point of a block-diagonal state. |
| `image_states` | The image of the set of states under `toPt` is exactly `Obelisk.cone`. |
| `K`, `dual`, `dualW` | K k = {(y, D) : D ≥ 0, ‖y‖ ≤ kD} in (horizontal position, depth below the apex); duals under ⟪y, y'⟫ + DD' and under ⟪y, y'⟫ + cDD'. |
| `dualW_K` | For k, c > 0 the dual of K k under the depth-weighted pairing is K (c/k). |
| `dual_K`, `dual_K_one` | Under the Euclidean pairing the dual of K k is K (1/k); K 1 is its own dual. |
| `K_inj`, `dual_K_eq_self_iff` | For k > 0, K k is its own dual exactly when k = 1. |
| `cone_eq_K_one` | p ∈ `cone` exactly when (p.1, 1 − p.2) ∈ K 1 and the depth is at most one. |
| `K_one_eq_rays` | K 1 is the set of non-negative multiples of (horizontal position, depth below the apex) of points of `cone`: the rays from `apexPt` through the cone. |
| `blockM`, `blockQ`, `blockM_quad` | B = ½[[t + z, x], [x, t − z]] and its quadratic form uᵀBu. |
| `blockQ_ge_hom`, `blockQ_ge` | uᵀBu ≥ ((t − r)/2)‖u‖², r = √(z² + x²); so ≥ (t − r)/2 on unit vectors. |
| `blockQ_attained`, `blockQ_isLeast` | (t − r)/2 is attained at a unit vector: it is the least value over unit vectors. |
| `blockM_smallest_eigen` | (t − r)/2 is an eigenvalue of B with a real non-zero eigenvector, and every real eigenvalue is at least it. |
| `place_isLeast` | For a `Place` at axis distance √(z² + x²) and height h, the least value at t = 1 − h is −`Place.departure`/2. |
| `state_block` | A state's is/isn't block is `blockM (1 − ρ₂₂) (ρ₀₀ − ρ₁₁) (2ρ₀₁)`. |
| `mem_cone_iff_block_nonneg`, `block_psd_iff` | For height in [0, 1], a point is in the cone exactly when the block it builds is positive semidefinite. |

**What T6 establishes.** Exactly the statements above. With the brief's coordinates, the real 3 × 3 states project onto the solid cone and onto nothing else; the pure states land on the surface; the 45° round cone is its own dual under the Euclidean pairing and no other slope is; departure is minus twice the smallest eigenvalue of the is/isn't block the point asks for.

**What T6 does not establish, and what to flag.**

1. *The apex goes to "neither".* Under these coordinates the apex is the image of one state only, all weight on "neither" (`apex_fibre`). The brief's bet reads A as "the test that sets is and isn't"; this encoding instead puts the apex at the state that is certainly neither. That is a consequence of the coordinate choice, not a reading of A, and it may conflict with the bet's picture. It is a question for Will, not settled here.
2. *Two meanings of "state".* The theory's "geometric state space" (`theory/CURRENT-POSITION.md`, the enclosing region whose volume less the cone's is the residual, held by Will) is a different object from T6's states. T6 bears on that region not at all. A point strictly outside the cone is the image of no state under T6; whether expressions (which sit on or outside the cone, `Place.Outside`) are states is not said.
3. *45° depends on the pairing.* Self-duality holds at slope one for the Euclidean pairing, which measures horizontal distance and height in the same unit (Geometry.lean's true scales). Weighting depth by c makes slope √c self-dual (`dualW_K`). So "self-dual only at 45°" is a fact about the cone together with that pairing, not about the cone alone. It gives no meaning to the 45° angle, whose meaning `CURRENT-POSITION.md` records as open.
4. *A shadow, not a copy.* `toPt` forgets ρ₀₂ and ρ₁₂, the cross terms between "neither" and the other two. The set of states is five-dimensional; the cone is its image. A pure and a mixed state can share a point.
5. *Real only.* Only real symmetric matrices are treated; with complex entries the is/isn't block has a third coordinate and the image is not this three-dimensional cone.
6. *Surface is not "pure".* The surface holds exactly the states whose is/isn't block has zero determinant, which includes mixed states (`mixed_on_surface`).
7. *Smallest eigenvalue, real version.* `blockM_smallest_eigen` is over real eigenvectors of the real symmetric block, which is the whole story for a real symmetric 2 × 2 matrix; no general spectral theorem was invoked.

## T3, `Obelisk.ConeMirror`

Coordinates: `rd p = (‖p.1‖, 1 − p.2)` (radius, depth below the apex); `mirror = Prod.swap` on ℝ × ℝ. The lattice is `ConeSwitch.Place n = {z : Fin n × Fin n // z.2 ≤ z.1}`, z = (down cell, across cell). The arms and landings are `RightAngleLaw`'s (`Law`, `DropMeets`, `AcrossMeets`, `downPt`, `acrossPt`, `coneSurface`), reused through `CastGeometry` (`acrossPt_coords`); `law_iff_rd` goes through `dropMeets_iff` and `acrossMeets_iff` and does not use the cylinder results (W-092: the cylinder is not part of the model).

| Lean name | Plain statement |
|---|---|
| `mirror_involutive`, `mirror_eq_self_iff`, `mirror_surface` | The swap is an involution and fixes exactly the diagonal r = D. |
| `mirror_unitSq`, `mirror_outside`, `mirror_inside` | On [0, 1]² it carries the part D ≤ r onto r ≤ D and back. |
| `outside_union_inside`, `outside_inter_inside` | The two parts cover the square and meet on the diagonal. |
| `mem_cone_iff_rd` | p ∈ `cone` exactly when `rd p` is in the inside part. |
| `law_iff_rd` | Both arms of p land (`Law p`) exactly when `rd p` is in the outside part. |
| `mem_surface_iff_rd` | p is on the slanted surface exactly when `rd p` is on the diagonal. |
| `landing_radii` | When both arms land: the down landing is at surface radius r and the across landing at surface radius D = 1 − h. |
| `mirrorPt`, `rd_mirrorPt` | The fourth corner of the landing rectangle; its radius-depth pair is the mirror of the point's. |
| `mirrorPt_mem_cone` | When both arms land, the fourth corner is in the solid cone. |
| `downPt_mirrorPt` | The vertical through the fourth corner meets the surface at the point's across landing. |
| `acrossPt_mirrorPt` | Off the axis and below the top, the horizontal through it meets the surface at the point's down landing. |
| `mirrorPt_mirrorPt` | Off the axis and below the top, the fourth corner's fourth corner is the point. |
| `mirrorPt_top` | At the top height, off the axis, the fourth corner is on the axis and its fourth corner is the apex, not the point. |
| `halfMirror`, `halfMirror_eq`, `halfMirror_dist`, `halfMirror_fixed_iff`, `halfMirror_reflection` | In (radius, height) the mirror is (r, h) ↦ (1 − h, 1 − r): it preserves distances, fixes exactly the line r + h = 1, and is the reflection in that line. |
| `cornerMap`, `cornerMap_one`, `cornerMap_isometry_iff` | For a counterfactual cone of slope k (`CastGeometry.surfaceK`) the fourth-corner map is (r, h) ↦ (k(1 − h), 1 − r/k); for k > 0 it preserves distances exactly when k = 1. |
| `swap_involutive`, `swap_eq_self_iff` | On Fin n × Fin n the swap is an involution fixing exactly the diagonal (surface places). |
| `swap_region`, `region_union`, `region_inter` | It carries {j ≤ i} (the places) onto {i ≤ j}; the two cover the square and meet on the diagonal. |
| `placeMirror` | The swap as a one-to-one correspondence between `ConeSwitch.Place n` and {i ≤ j}. |
| `cellSq`, `mirror_cellSq`, `cellSq_subset_unitSq` | The cell square of (i, j) in radius-depth coordinates (cells of length 1/n, as `ConeSwitch.mid`); the mirror carries it onto that of (j, i). |
| `cellSq_subset_outside`, `cellSq_subset_inside` | Strictly below the diagonal a cell square is in the outside part; strictly above, in the inside part. |
| `landing_cells` | When both arms land, `rd p` is in the cell square of (i, j) exactly when the down landing radius is in cell i and the across landing radius in cell j: ConeSwitch's (down cell, across cell) is (radius cell, depth cell). |
| `mirrorPt_cell` | The fourth corner of a point in cell (i, j) is in cell (j, i). |
| `tri_swap_add` | `ConeSwitch.tri` (share of a cell square in the outside part) of a cell plus that of its mirror is one. |
| `fold_swap`, `fold_comp_swap` | `TheWall.fold v` is symmetric under the swap, for every pattern v. New here; TheWall proves `fold_surj_symm` (the converse direction) and `netFlow_sq_sym` (a special case of `netFlow_comp_swap`), not this. |
| `fold_on_place`, `fold_mirror_half`, `fold_inside` | On the region the unfold is v (halved off the diagonal); at the mirror cell (j, i), on the inside, it is the same value. |
| `range_fold` | The unfoldings are exactly the swap-symmetric patterns on the square (with `TheWall.fold_surj_symm`). |
| `sqRate_swap`, `netFlow_comp_swap`, `flowStep_comp_swap`, `flowRun_comp_swap` | The square's law with one profile along both directions (`TheWall.sqRate`) is swap-symmetric, so a symmetric start stays symmetric at every step of the run. |

**What T3 establishes.** In `ConeSwitch`'s and `TheWall`'s own indexing, the fold is the swap of radius cell and depth cell; the swap carries the cone's lattice region (the outside, where both arms land) onto its mirror (the inside of the cone in radius-depth cell coordinates), and TheWall's unfold is symmetric under it, so its other half is the mirror image of the region. In the continuum the same swap is the reflection of the slice in the surface line, and it is a reflection only at 45°.

**What T3 does not establish, and what to flag.**

1. *Bookkeeping, not meaning.* That the inside half of the unfold is anything (a state, a store, an image of the outside's dynamics) is not said. "Outside" and "inside" name sets.
2. *The outside part is smaller than `Place.Outside`.* Points beyond radius one, or with height outside [0, 1], have an arm that does not land and are not in the square. The mirror is exact only on the part where both arms land (`Law`, an agent's ADDED candidate encoding of a statement of Will's, recorded as a statement and not a ruling).
3. *The top edge.* The mirror is exact in radius-depth coordinates, but as a map of the three-dimensional space it loses the direction round the axis at height one (`mirrorPt_top`); there the fourth corner is on the axis.
4. *The fold's law is TheWall's encoding.* Half cells and one profile used twice are C-072 item 5's conditions, cited, not chosen; nothing here bears on whether arrivals add (an open item of Will's).
5. *One flat slice.* Nothing round the axis.
6. *`cornerMap_isometry_iff` is an input to T4, not an answer to it.* T4 (self-duality, equal cast arms, the mirror and the wall's product property: one condition or several) is this session's target. Here: self-duality at slope one (T6, Euclidean pairing), equal cast arms at slope one (`CastGeometry.arms_equal_iff_slope_one`), and the fourth-corner map being a reflection at slope one (`cornerMap_isometry_iff`) are three separate Lean facts that all pick out k = 1 in the same counterfactual family; whether they are one condition is not shown.

## Kept apart

- **Approved by Will:** the cone, the apex as A, `Place.departure` (Geometry.lean, approved encoding, not ratified, S52). Nothing new is approved.
- **Research consequence:** the theorems above, under the brief's encodings.
- **Carriers:** unchanged. No edit to `CURRENT-POSITION.md`, `RULES.md`, `CLAIMS.jsonl`, `APPROVALS.jsonl`, the conjectures or any existing Lean module.
- **Lean verifies:** the statements as written, compiled standalone (not by `lake build`).
- **Stale encodings met:** none used. `law_iff_rd` avoids `RightAngleLaw.law_iff` and `law_iff_cylinder`, which mention the cylinder that W-092 removed from the model.

## Known law (not opened; for skyfire)

The circular cone of half-angle θ has dual of half-angle π/2 − θ, so the 45° (second-order, "ice-cream") cone is self-dual; the real 2 × 2 density matrices form a disc (the real Bloch disc), and a real 3 × 3 state's is/isn't block is a scaled copy of one; the least value of a quadratic form on unit vectors is the smallest eigenvalue (Rayleigh); reflecting a region across its edge and extending a pattern symmetrically is the method of images, as C-072 already notes. No source was opened for this work.

## Build record

- Host macOS arm64. Toolchain `leanprover/lean4:v4.34.0` (Lean 4.34.0, arm64-apple-darwin24.6.0, commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`), from `~/.elan/toolchains`. Mathlib `5ed2965256430c3649e86755f9576b54eca72435` (main checkout's `lake-manifest.json`). Nothing installed or downloaded.
- Worktree commit `0ae1dbcb` (`0ae1dbcbc589520bd3d5a9f230727079737021a0`); both modules untracked, not committed. The imported modules (`Geometry`, `RightAngleLaw`, `CastGeometry`, `ConeSwitch`, `ConeFolds`, `DriftDiffusion`, `RectangleSplit`, `TheWall`) are byte-identical to the main checkout's, whose `.olean` files were used.
- Command, per module (writes nothing):

      B=/Users/will/Developer/obelisk/theory/proofs/lean/.lake; LP="$B/build/lib/lean"; for p in Cli LeanSearchClient Qq aesop batteries importGraph mathlib plausible proofwidgets; do LP="$LP:$B/packages/$p/.lake/build/lib/lean"; done; LEAN_PATH="$LP" /Users/will/.elan/toolchains/leanprover--lean4---v4.34.0/bin/lean <absolute path>

- Job counts: not applicable (single-file `lean`, no Lake jobs).
- Final runs, 2026-11-13, on the files with the sha256 above: `ConeStateSpace.lean` 03:55:10Z to 03:55:38Z, exit 0; `ConeMirror.lean` 03:55:38Z to 03:55:44Z, exit 0.
- Warnings 0, errors 0, in both.
- Axiom reports (in-file `#print axioms`): `ConeStateSpace` 35 lines, all `[propext, Classical.choice, Quot.sound]`. `ConeMirror` 47 lines: 41 `[propext, Classical.choice, Quot.sound]`, 3 `[propext, Quot.sound]`, 1 `[propext]`, 2 none. No `sorryAx`.
- Environment scan (each module's text with the `#print` lines removed and a scan of every constant whose name starts with the module's namespace appended, run in the scratchpad): `ConeStateSpace` 79 declarations, all within the three standard axioms; `ConeMirror` 89 declarations, 81 within the three, 8 with none, none other.
- Log SHA-256: `ConeStateSpace` `5865169bbd2ffdee71e4fc6cf493e0cc650781edad3dab4e7c1af6ba66b89ead`; `ConeMirror` `7c081c15f241f559132b3d2a8b415ddeea2aa8f1896a0d2810f899e9d714e97c`. The logs were written to the session scratchpad, which is not kept; their full text is the axiom lines below.

`ConeStateSpace.lean`:

```text
'Obelisk.ConeStateSpace.block_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.block_ineq' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.block_eq_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.disc_of_forall' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.form_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.block_of_psd' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.state_mem_cone' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.pure_isState' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.pure_on_surface' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.on_surface_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.mixed_on_surface' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.toPt_not_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.pairs_of_psd' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.apex_fibre' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.diag_slice' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.toPt_blockState' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.blockState_isState' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.image_states' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.dualW_K' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.dual_K' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.dual_K_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.K_inj' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.dual_K_eq_self_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.cone_eq_K_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.K_one_eq_rays' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.blockM_quad' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.blockQ_ge_hom' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.blockQ_ge' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.blockQ_attained' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.blockM_smallest_eigen' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.blockQ_isLeast' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.place_isLeast' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.state_block' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.mem_cone_iff_block_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeStateSpace.block_psd_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
```

`ConeMirror.lean`:

```text
'Obelisk.ConeMirror.mirror_involutive' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.mirror_eq_self_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.mirror_unitSq' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.mirror_outside' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.mirror_inside' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.outside_union_inside' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.outside_inter_inside' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.mirror_surface' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.mem_cone_iff_rd' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.law_iff_rd' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.mem_surface_iff_rd' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.landing_radii' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.rd_mirrorPt' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.mirrorPt_mem_cone' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.downPt_mirrorPt' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.acrossPt_mirrorPt' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.mirrorPt_mirrorPt' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.mirrorPt_top' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.halfMirror_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.halfMirror_dist' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.halfMirror_fixed_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.halfMirror_reflection' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.cornerMap_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.cornerMap_isometry_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.swap_involutive' does not depend on any axioms
'Obelisk.ConeMirror.swap_eq_self_iff' depends on axioms: [propext]
'Obelisk.ConeMirror.swap_region' depends on axioms: [propext, Quot.sound]
'Obelisk.ConeMirror.region_union' depends on axioms: [propext, Quot.sound]
'Obelisk.ConeMirror.region_inter' depends on axioms: [propext, Quot.sound]
'Obelisk.ConeMirror.placeMirror' does not depend on any axioms
'Obelisk.ConeMirror.mirror_cellSq' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.cellSq_subset_unitSq' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.cellSq_subset_outside' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.cellSq_subset_inside' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.landing_cells' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.mirrorPt_cell' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.tri_swap_add' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.fold_swap' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.fold_comp_swap' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.fold_on_place' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.fold_mirror_half' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.fold_inside' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.range_fold' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.sqRate_swap' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.netFlow_comp_swap' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.flowStep_comp_swap' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.ConeMirror.flowRun_comp_swap' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Not done

- **`lake build`** for either module was not run (the brief forbids it). The standalone `lean` check elaborates the same file against the same built imports, but it is not the project's build, and by the standing rule a proof counts as done only after `lake build` succeeds. Until then: compiled standalone, `lake build` not run.
- **`check/ConeStateSpaceAxioms.lean`, `check/ConeMirrorAxioms.lean` and the two `reproduce.sh` steps** were not written: the brief names only the two modules and this file. Proposed, for whoever is allowed to write them: each check file imports its module and lists every declaration from the environment scan (79 and 89), on the pattern of `lean/check/TheWallAxioms.lean`; each `reproduce.sh` step is `lake build Obelisk.ConeStateSpace` (or `Obelisk.ConeMirror`) followed by `lake env lean check/<Module>Axioms.lean`, tagged tracker #203.
- **Independent review** (starscream) has not happened.
- Nothing committed.

## Candidate questions for Will (plain words, for the lead to put one at a time)

1. In this reading of the cone as what a three-outcome fact can be, the very top point of the cone comes out as the one state that is certainly "neither", and the rim of the base as the states that are certainly "is" or certainly "isn't" or a pure blend of the two. Is that the picture you would want, or should the top point sit somewhere else?
2. In this reading, only points on or inside the cone are states; a point outside the cone is a demand that no state can meet, and its distance from the surface is twice how badly it fails. Expressions in your theory sit on or outside the cone. Should an expression off the surface be read as something no state can be, or is this reading of "state" the wrong one for expressions?
