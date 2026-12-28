# Quantum Confinement-Clock & Finite Visibility Theorem

The same finite family of move histories lets either participant identify geometric confinement. On that sector, one tick exchanges two orthogonal clock phases. The result concerns accessible operators. A particular monitored run can remain inconclusive at the stated horizon.

## Model checked by Lean

`ConfinementClock.lean` is self-contained apart from the read-only Obelisk and Mathlib cache. The structure `Device` at line 119 supplies a positive integer d, a finite complex Hilbert space, six orthogonal rank-d vertex projectors resolving the identity, and a unitary tick U split into two routed blocks. The blocks obey T_b P_i = P_{step(i,b)} T_b. The involutions alternate on the hexagon. Thus a move reverses along the same edge when repeated. These block equations encode the nearest-neighbor wiring. Finite dimension turns the stated left inverse into a two-sided inverse.

The fairness condition excludes every nonzero U-invariant subspace supported on one edge. An edge-supported orbit would span such a subspace. Conversely any such subspace supplies a permanent edge orbit. With only the two indicated moves, projecting an input onto one endpoint cannot conceal an exit from the other because the two exits land at distinct sites. The room dimensions are derived in `two` and `three`.

The left and right algebras can be any complex unital star subalgebras containing U and their respective local projectors. Left labels in vertex order are 0,1,1,2,2,0. Right labels are 0,0,1,1,2,2. Neither algebra needs the joint vertex projectors as generators.

## Proof guide

1. **Shared move theorem.** `pinchEq`, `twirl` and `joint` prove that the right pinching equals the complement of the left pinching in U. Both local algebras therefore contain A and B. The word operator applies the first symbol first.
2. **Finite escape theorem.** For each three-site arc, iterate the subspace of inputs still inside after every possible next move. A strict step loses a dimension. The stable room is invariant under U and each vertex projection, hence reducing by finite dimensionality. `maximal` proves it contains every such candidate. The sum over arcs is `total`.
3. **Coherent split theorem.** In `forced` and `cannotReturn`, suppose two first branches survive on their respective edges for another 2d−1 moves. On one edge, the descending chain must lose exactly one dimension at the first step. Adding the starting fibre back to that first safe room spans the whole edge. The opposite endpoint must therefore return entirely into the starting fibre. Equal ranks and injectivity fill that fibre. A return from the other endpoint would violate injectivity. This closes the gap between excluding a prescribed edge and excluding an unresolved split.
4. **Visibility theorem.** `E` sums K†K over length-5d words fitting no three-site arc. A nearest-neighbor walk visits a connected set, so this means at least four sites. `rotWalk` removes any dependency on which vertex the test uses as origin. The residual of a kernel vector perpendicular to all stable rooms stays perpendicular under each move. A switch fixes a unique covering arc. With 3d moves left, a surviving branch would already be in its stable room. The split argument eliminates the remaining possibility. Hence `visibility` gives ker E = total. The proof of `kernel_mem` puts its orthogonal projector Q in either algebra.
5. **Confinement clock theorem.** The second length-5d test retains only words fitting the arc centered at their starting vertex. Its nullspace gives the center projector Q₀. The outer projector is Q₁ = Q − Q₀. `clockProjections` checks the projection laws. `confinementClock` proves U†(Q₀ − Q₁)U = −(Q₀ − Q₁) on the entire space, with both sides zero on the complement.
6. **Short clock theorem.** `ok` accepts no switch or an even first switch, numbering the change between moves 1 and 2 as index 1. The effect F sums the rejected words at length 2d. `shortClock` proves I − proj(ker(QFQ)) = Q₁. This is a support statement. A sampled word need not reveal the bit with certainty.

## Exact controls

The independent rational replay uses 18 basis states. Two four-cycles and a ten-cycle are mixed by orthogonal 3/5, 4/5 rotations within fibres. It propagates all nonzero word products, verifies normalization at each depth, and checks kernels by annihilation and exact elimination. At depth 15 the two effect ranks are 10 and 14. The retained dimensions are 8 and 4. The clock splits 4 + 4.

**Single-block ambiguity theorem.** In a separate permutation control the two devices have the same A block. Exchanging B successors at columns 1 and 9, then 4 and 13, merges the three cycles. All cycles in both devices visit at least three vertices. The trapped ranks change from 8 to 0. In a permutation each basis trajectory stays distinct, so a bad word effect detects its originating basis state without cancellation. The replay establishes the concrete collision. The Lean theorem `twoDeviceRepair` applies `Obelisk.recovery_iff_constant_on_fibres` directly to the two-device record. Exactly two distinguishable repair values suffice and are necessary. The device bit with second-coordinate decoder attains this. This lower bound concerns an A-only record. The two local algebras already have U.

Pair preservation alone also allows the identity channel. It fixes the signed clock. The flip theorem requires the routed unitary tick. The single-edge swap control illustrates why fairness matters for visibility. Every word effect there is scalar even though a bipartite sign flips.

## Verification

Run `sh verify.sh` from this folder with the existing Lean 4.36.0 cache. All generated check files go in local tmp. The file and the guarded probe are checked separately with one thread and warnings as errors. The audit checks 92 axiom reports including the imported recovery theorem. The independent replay uses only Python's standard library. The native and prior adversarial checks in fixtures are separate from the Lean proof. The two parent snapshots cover the 223 files under Reveal outside this folder.
