# Can otherness select the preparation?

The [same-dynamics construction](PHYSICAL.md) left the initial state of a flag free. That freedom persists even if the flag is encoded in a pure preparation whose every proper marginal is known and whose energy is known to be the ground energy of the very Hamiltonian used for the trial.

## The Preparation Phase Theorem

For any \(n\ge 2\) encode the flag in the two GHZ states

\[
|G_\pm\rangle=\frac{|0^n\rangle\pm |1^n\rangle}{\sqrt2}.
\]

Trace out at least one qubit. The all-zero and all-one labels on the part traced out have inner product zero. Consequently the two terms carrying the relative sign vanish, and the reduced density matrix on any proper subset \(S\) is

\[
\rho_S=\tfrac12\bigl(|0^S\rangle\langle0^S|+
                         |1^S\rangle\langle1^S|\bigr).
\]

The same holds if either sign is replaced by an arbitrary phase \(e^{i\theta}\) of modulus one. The entire computational-basis distribution is also unchanged, even when all those basis outcomes are read together.

Let \(P_-=|G_-\rangle\langle G_-|\). The original canonical and rival reversible gates \(U_\oplus,U_\star\) give one fixed unitary

\[
W=(I-P_-)\otimes U_\oplus + P_-\otimes U_\star.
\]

It is a self-adjoint involution. Use the same positive Hamiltonian \(H=\frac{\pi\hbar}{2\tau}(I-W)\) for both preparations. Each ready state \(|G_\pm\rangle|0,0\rangle\) is fixed by \(W\), so each has energy zero and is an exact stationary ground state of \(H\). The zero-profile identity makes the ready-state calculation independent of either rule. Across the original calibrated two-name input subspace the two gates agree, including for coherent inputs. All those retained records therefore agree in the two preparations.

Run the same visible continuation as before. First compose original names 1 and 4, then compose that output with name 5. The plus phase gives the fourth profile, and the minus phase gives the rival. The same original probe 8 reads 1 and 0, respectively. The Hamiltonian and the two physical preparations are explicit, and this comparison is a conditional prediction of the model.

With the continuous phase family, write

\[
|G_\theta\rangle=\tfrac12(1+e^{i\theta})|G_+\rangle+
                 \tfrac12(1-e^{i\theta})|G_-\rangle.
\]

All such ready states are pure with the same proper marginals, computational-basis probabilities and zero ground energy. In this quantum model the fourth-profile probability after the continuation is \(\left|1+e^{i\theta}\right|^2/4=\cos^2(\theta/2)\). Every value in \([0,1]\) is compatible with the retained records. This probability uses the ordinary quantum measurement model to show nonidentifiability. It is not a probability law inferred from otherness.

## The Local Ground-State Obstruction

Suppose a preparation Hamiltonian is a sum of terms, each supported on a proper subset of the \(n\) flag qubits. The expectation of each term is determined by that subset's density matrix. It is therefore the same on \(G_+\) and \(G_-\). If one has ground energy, the other has ground energy too. For a finite Hermitian operator equality in the variational lower bound implies that the state lies in the ground eigenspace. So this class of Hamiltonians cannot uniquely select either phase as an exact ground state.

The bound on support is sharp for this encoding. For \(s=\pm1\) put

\[
H_s=\sum_{i=1}^{n-1}\frac{I-Z_iZ_{i+1}}2+\frac{I-sX^{\otimes n}}2 .
\]

The adjacent-pair terms are positive projectors with common zero subspace \(\operatorname{span}\{|0^n\rangle,|1^n\rangle\}\). The last term annihilates only \(G_s\) within that subspace and is also positive. Thus \(G_s\) is the unique ground state of \(H_s\). The two Hamiltonians are conjugate by \(Z\) on one site. Both signs supply valid preparation mechanisms with the same spectrum and different selectors. This is an example of the extra physical information a preparation mechanism can carry. The support bound concerns static energy minimization. It does not exclude building a preparation by a sequence of local interventions.

One measurement of \(X^{\otimes n}\) separates the two phases. Equivalently measure \(X\) on each qubit and retain the product of the jointly obtained signs. For the two GHZ states every proper marginal of those \(X\) outcomes is uniform and their full parity differs. The comparison as a new record can identify which phase was prepared. The gate and interventions restricted to the visible registers in this model preserve the two phase sectors, so those operations alone give no procedure for converting a minus-sector input into a plus-sector preparation.

## Verification

[Preparation.lean](Preparation.lean) proves the phase independence of the partial trace at any finite cut, the equality of local expectation values, the computational-basis diagonal identity and the fixed ready state in the encoded phase basis. It also proves sector conservation for arbitrary finite words of the specified visible interventions and controlled-gate uses. The Hamiltonian spectral and probability arguments above are written proofs. Run **bash check-preparation.sh** with the built v6 checkout. [Verification log](preparation.log)
