# A parity measurement renews the contact

In the [signed Pauli reading](../../../whole-board-01a290db/Board.md), take each system to be a real two-rebit register. With \(J=XZ\), \(C=J\otimes J\) is a symmetric involution with rank-two projectors \(P_b=(I+bC)/2\), \(b\in\{\pm1\}\). Assume an arbitrary state \(\rho_{R12}\) supported on \(C_1C_2=s\), with \(s\) unknown and \(R\) an untouched reference. The added operations are a joint Lüders measurement of \(C_2C_3\) and the conditional local correction \(F_t=A_3^{(1-t)/2}\), where \(A=X\otimes I\) reverses \(C\).

**Instrument.** For outcome \(t\), apply \(M_t=(I+tC_2C_3)/2\), then \(F_t\), then discard 2. Let \(\sigma_b=\operatorname{tr}_2(P_b^{(2)}\rho_{R12}P_b^{(2)})\). With fresh \(I_3/4\), the unnormalized branch is
\[
\operatorname{tr}_2[F_t M_t(\rho_{R12}\otimes I_3/4)M_t F_t^T]
 = \sum_b \sigma_b\otimes P_b^{(3)}/4.
\]
Indeed \(M_t=\sum_b P_b^{(2)}P_{bt}^{(3)}\). Tracing 2 kills cross terms between different \(b\), and \(F_t\) sends the \(bt\) sector to \(b\). Each \(\sigma_b\) has \(C_1=sb\), so every output has \(C_1C_3=s\). Each outcome has probability \(1/2\) and yields the same normalized state. The entire \(R1\) marginal survives in each branch, including its correlations. Relative phase across the two sectors of 2 disappears, as seen by comparing sums and differences of the same two product vectors with opposite \(b\).

**Collision and repair.** The readout \(t\) is uniform for either \(s\). Uncorrected branches carry \(C_1C_3=st\), and summing them gives \(\rho_{R1}\otimes I_3/4\). With equal sector weights and matching \(R1\) marginals for opposite signs, this is a collision that no local correction on 3 can resolve after forgetting \(t\). Feedforward of the one-bit record suffices and renews a pair for the next contact.

**Premises.** Deterministic transfer holds for any initial extension to 3, since \((C_1C_2)(C_2C_3)=C_1C_3\). Unconditional preservation of \(R1\) follows from trace preservation on 23. For an independent ancilla \(\tau\), conditional preservation of \(R1\) for every input holds exactly when \(\operatorname{tr}(C\tau)=0\), since branch weights are \(\operatorname{tr}(P_{bt}\tau)\) and a mixture of opposite \(b\) detects unequal weights. For a general instrument with the same effects and fresh \(I_3/4\), transfer for every input is equivalent to every branch Kraus operator sending the input sector \(C_2=b,C_3=bt\) into \(C_3=bt\) before correction. Positivity forces this on each Kraus operator. Flipping both registers after projection preserves the measurement parity and violates this condition.
