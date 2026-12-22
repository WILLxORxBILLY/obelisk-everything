# Joint-wire collision on the complete SAT template

On the complete four-variable 3-CNF sign template, vary eight activation bits x₀,…,x₇ for the eight signed clauses on variables 1,2,3, and a ninth activation bit z for one fixed signed clause on variables 1,2,4. Fix every other activation bit to zero. The selected clause on 1,2,4 can always be made true by choosing variable 4 after choosing 1,2,3. Therefore the restricted UNSAT indicator is U=∏₀⁷xᵢ, regardless of z. This is a 9-dimensional affine restriction of the complete 32-bit sign template.

Define P=∏₀⁶xᵢ, F=P x₇ and G=P z. Each circuit forms P in six ANDs, reuses P, then forms its second wire using one AND. The complete joint value histogram of (P,F) and (P,G), under uniform inputs, is identical. In each case the counts for (0,0), (1,0), (1,1), (0,1) are 508,2,2,0. The two circuits have identical dependency graphs, fan-out patterns, degrees and exact output-wire entropies. Every possible output value 0 and 1 occurs.

Yet F=U throughout the slice. G differs from U on exactly two inputs, integer masks 255 and 383 with x₀ the least significant bit. In particular inputs 127 and 255 have the same G-circuit record (P,G)=(1,0), while their U values are 0 and 1. The full joint-wire distribution, even together with circuit topology, cannot decide recoverability of this target.

## Exact repair

No decoder from (P,G) alone can recover U because of that collision. Add the bit x₇. The decoder U=P∧x₇ then works on all 512 inputs, so one bit is necessary and sufficient for this pair and population. It costs one additional AND if the decoder is restricted to XOR-AND gates. The alternative G circuit plus this gate is the explicitly shared 8-gate DAG containing P, G and F. The extra wire G can still be used elsewhere. The repair is a supplied input coordinate and is not a uniform lower bound on every possible future observation.

## Native tests and boundary

`experiment.py` enumerates all 512 inputs, invokes core `boolean` on both circuits in the same shared DAG, checks every computed record, and sends the collision to both core `finite` and local `recovery`. The returned core hashes are embedded as expected values in the requests. The engine confirms a one-bit repair on the collision. The argument identifying U on the full-template slice is a written proof. No SAT solver or Lean verification of that embedding is claimed. This experiment fixes the population, distribution, circuits and possible added coordinate explicitly. A record retaining labeled input-output correlations distinguishes these circuits, so the result does not rule out all joint-wire invariants.

A natural strengthened record is the full evaluation relation between the input and every wire. It distinguishes F and G, but it already determines the circuit-computed function. Proving that this enriched record cannot realize the complete template within polynomially many product steps remains open. This collision targets the user's requested opening by showing exactly which joint invariant fails and how to repair it on a concrete slice. It does not prove a superlinear lower bound for the complete template.
