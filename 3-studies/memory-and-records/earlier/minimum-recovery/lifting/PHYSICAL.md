# The Same Dynamics Theorem

Obelisk's complete static comparison table and every original two-name calibration admit two reversible quantum realizations with different outputs on the same three-name trial. They can also be realized as two preparations under one fixed, time-independent Hamiltonian. This extends the [static counterexample](README.md) to an explicit dynamical model.

The [Preparation Phase Theorem](PREPARATION.md) extends this result to pure ground-state preparations with identical proper subsystem states.

## Two reversible gates

Use the 1,024 profiles as labels of an orthonormal basis in each of two registers. Keep the same static probes on these labels. For \(m=\oplus,\star\), define the controlled permutation

\[
U_m|x,y\rangle=|x,m(x,y)\rangle .
\]

The original label \(x\) stays in its register. Associativity, the common zero and self-cancellation give \(m(x,m(x,y))=y\). Thus this is an involutive permutation of a basis. It is a unitary and its inverse is itself. In a real basis, complex conjugation also takes it to its inverse.

On the 4,096 ordered pairs of original names the two operation columns are identical. By linearity the two gates agree on any coherent superposition supported on those pairs, including when the state is entangled with an unchanged ancillary system. This equivalence covers experiments using one gate on that calibrated input subspace. Repeated uses can leave the subspace.

## The same Hamiltonian

Add one two-level flag \(c\) and form one unitary

\[
U=|0\rangle\!\langle0|\otimes U_\oplus
  +|1\rangle\!\langle1|\otimes U_\star.
\]

It is a self-adjoint involution. At any fixed \(\tau>0\) the time-independent Hamiltonian

\[
H=\frac{\pi\hbar}{2\tau}(I-U)
\]

gives exactly \(e^{-iH\tau/\hbar}=U\). On the \(+1\) eigenspace the Hamiltonian is zero and the phase is one. On the \(-1\) eigenspace the phase at \(\tau\) is minus one. In particular the Hamiltonian, time, visible comparison observables and calibrated mapping can all be the same in the two descriptions. The difference is which initial flag value is prepared. The probes act as identity on the flag. Its absence from the record is explicit. The two gates on the visible registers alone already give two realizations without the flag. The flag exhibits the stronger claim about one common law.

## The continuation that separates them

The first application to original names 1 and 4 returns the same profile \(x=D_1\oplus D_4\) in both preparations. Use that profile with original name 5 in the second application. The canonical fourth profile is returned for \(c=0\), whereas the rival returns the exchanged profile for \(c=1\). An original readout, probe 8 on the second register, gives 1 and 0 respectively. These are exact output values of the two ideal models.

A single yes/no projection onto the canonical output profile would distinguish that output from every other orthogonal profile at this chosen input. This is a physical discrimination test within the stated quantum model. The earlier record contains no result of this test, and one input test does not determine every other action of the gate.

There is therefore no implication from the supplied otherness and calibration to a unique realized operation, even in the reversible quantum setting. The construction uses standard finite-dimensional quantum mechanics to give a countermodel. It does not identify Obelisk's actual interaction or posit a hidden flag in nature.

## Verification

[Realization.lean](Realization.lean) verifies the reversible permutations, inner-product preservation for their action on amplitudes, equality on coherently calibrated inputs with an arbitrary reference index, and the two opposite probe readings. It rules out a decoder even when arbitrary common static data are added to the complete two-name calibration record. The Hamiltonian construction is a written argument. Run **bash check-realization.sh** with the built v6 checkout. [Verification log](realization.log)
