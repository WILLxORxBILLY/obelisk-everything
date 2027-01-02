# Choosing the encounter

[Enumeration](routing.py) · [Results](routing.log) · [Prior readout proof](README.md)

This is a mathematical derivation with finite checks. The new classification has not been formalized in Lean.

## Readout and motion

Take a finite nondegenerate alternating binary space of dimension d at least two. The evaluator r and origin s are nonzero. The trace m=r+s encodes s given r. The prior proof classifies two calibrated additive answers. If we use the origin answer to move r by r+B(s,q)q, taking q=r when B(s,r)=1 gives zero. Thus this answer cannot drive that update on all active states while keeping r active. The ordinary answer can. This obstruction concerns motion, not the validity of reading B(s,q).

## One internal turn

Grant a deterministic choice q(s,r) including zero for no action. Require it to commute with simultaneous relabeling by every turn. Apply the ordinary turn about q to r, keep s fixed and recompute the trace. These are assumptions, especially the fixed role of s. They do not derive the occurrence of an encounter.

Every v orthogonal to both inputs generates a turn fixing them. It must therefore fix q. Thus q belongs to the double orthogonal complement of their span, which in finite nondegenerate geometry is their span. The choices are 0,r,s,r+s.

When B(s,r)=0 all choices leave r fixed, even for distinct r and s. There can be a two-turn route via a common positive witness z using r+z and z+s, by [the existing reachability proof](../recognition/Recognition.lean). No such z can be chosen equivariantly from the two silent inputs alone.

When B(s,r)=1 the possible outputs are r, r+s and s respectively for controls 0 or r, s, and r+s. The last control is unique even without symmetry since a nontrivial turn adds its control. All positive ordered pairs are equivalent under turns. To see this, move the first endpoint to its target by the common-witness route. With that endpoint a fixed, let b and c be the old and desired partners. If they pair positively use the turn about b+c. Otherwise first send b to b+a by turning about a, then use the turn about b+a+c. Each control is orthogonal to a. Thus the output choice on one positive pair fixes it on every positive pair.

The three maps are identity, an involution interchanging r and r+s on positive pairs, and an idempotent sending positive pairs to s. All three respect relabeling. If both compulsory change on positive pairs and reversibility on (s,r) are required, only the involution remains. Requiring a second identical step to leave the result unchanged instead selects return, given the same compulsory change. Neither extra test follows from mere difference.

## Information displaced by return

For fixed s, the return map sends s and the entire positive half-space to s. This gives 1+2^(d-1) possible predecessors. Any injective implementation with blank auxiliary storage and the same visible output must distinguish them elsewhere. Exactly d binary bits suffice and are necessary for a fixed-width register. Store the old m, then recover r by adding s. An injective assignment on blank inputs extends to a permutation by matching unused inputs and outputs. If only positive inputs are admitted the cost drops to d-1 bits by indexing that half-space. A surviving physical controller or changing constituents may already supply this information. The bound counts all residual distinctions and does not require an extra dedicated register.

The finite checker uses the charge table from the consciousness execution study. Run python3 -B routing.py here. It checks fixed controls under the common orthogonal turns, possible outputs, one-step returns, silent two-step routes, and fiber sizes. It does not enumerate all possible physical implementations.
