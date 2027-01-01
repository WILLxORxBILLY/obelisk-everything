# How much of the 34-turn history may safely escape?

**Forced result.** For the historical placement and the gate-only signed read service of [the hit proof](branches/Feedback.md), exactly **seven** distinguishable history labels may remain in a discarded environment. Starting from the accessible four-bit hit panel, converting it to the finest safe history costs exactly **one** extra binary product, or **one Toffoli** with free reversible affine gates and no work bit. The original 34 issue slots, the existence of a coherent gate and access to its record are separate costs. This solves the first placement of the [orbit cleanup problem](THEOREM.md#4-next-irreducible-reduction).

### Supplies and test

Use all 32 logical words x=(u,f,v,c,d) in the original little-endian row order, phase-free involution g toggling c,d by w=uv. The 34 hits reduce by linear operations to the panel

    P=(u,w,D,C)=(u,uv,ud,uc),     P(gx)=(u,w,D+w,C+w).

Supply arbitrary input density matrices, diagonal tests of P and the spectral projections (I±g)/2, any number of applications of g, one terminal read. Tag processing is restricted to accessible reversible classical basis operations with the correct phases. All residual discarded tags must be functions of the original panel. This last condition defines *keeping an audit*, and excludes leaking extra raw-input coordinates. If the hits are supplied in a coherent 34-wire register, each is a linear function of P and conversely. A reversible linear change of basis exposes the four coordinates and zeros the remaining 30 on this bank. An uncontrolled copy anywhere invalidates that reduction.

**Necessity and sufficiency.** Under a reversible tag update the joint map on clean input is |x⟩ ↦ |gx⟩|e(P(x))⟩. The pullback of the signed permutation has nonzero entries precisely on the pairs (x,gx). Its entry there is multiplied by the overlap of those two tags. Hence the tag vectors must coincide within every moving pair, by the two relative superposition tests. Conversely this preserves the permutation and the diagonal tests. Those observables and their transforms under the gate generate an algebra supported on the same pairs. The condition is stable under reuse and inverse, with fresh output tags and no other interactions. The seven labels are exactly the five fixed panel values plus two exchanged pairs. The environment can store the orbit label. A coarser tag can also work. This does not preserve arbitrary coherences between orbits. For unrestricted identity-channel accuracy a seven-way orthogonal record still incurs half diamond distance 6/7 by the pinching argument.

### Exact repair

Perform the following on the panel while retaining the output data. Here d′=d+w.

1. C ← C+D.
2. D ← D+w(1+d′).

The second line is a Toffoli with a negative control (or a positive control and one CNOT). Since w implies u, the resulting D is (1+w)D_original. Each update is invertible with its controls held, so reverse order gives a lawful inverse on the joint interface. Only one product is used. The final tag is

    (u,w,(1+w)D_original,C_original+D_original).

For w=0 this retains both low coordinates. For w=1 it keeps just their parity. It attains the finest safe partition. Its sizes are 16,2,2,2,2,4,4 and equal counting gives 9/4 bits, dropping exactly 1/4 bit of entropy. Its abstract alphabet fits three bits. The reversible construction leaves the tag on four wires. The entropy calculation is a loss of audit information and gives no thermodynamic cost.

**Lower bound.** Any affine output bit in the old tags and new data that is a function of the panel has zero coefficients on f,v,c′,d′, since all four vary independently with u=0. Only affine functions of the panel remain. Invariance at w=1 forces equal coefficients on C,D. Thus every safe affine panel factors through (u,w,C+D), with just five values. The fixed rows 1 and 25 collide there despite different D. The pair 5 and 29 must merge to retain its signed read. A nonlinearity is necessary even with unlimited affine outputs and constant work bits. The two-step construction is sharp. The result assumes the coherent tag is still accessible *before* discarding.

[Native extension](Cleanup.obl.inc) appended to [the 34-turn program](branches/Gate.obl) tests these claims on actual generated hit columns. [Replay](cleanup.py) also exhausts all 512 affine coefficient patterns up to constants. It certifies the Boolean gates and all 1,024 ordered pairs. Quantum necessity is the written operator argument.

### Next reduction

For a family of reversible gates and a common observed audit, connect two audit labels when a required off-diagonal matrix entry joins underlying words with those labels, including every permitted future pullback. Taking connected components is necessary and sufficient for the finest safe deterministic tag, by the identical Gram calculation for each nonzero entry. This solves the partition problem given the effects. It does not synthesize an allowed reversible cleanup. On a transitive graph the only safe tag is constant. The outstanding question is to price simultaneous, clean, phase-correct realization of the actual routed menu with the permitted F18 actors when there is no free external controlled XOR. The one-Toffoli proof above supplies a target to compile, without assuming the cleanup gate has itself left no hit record.
