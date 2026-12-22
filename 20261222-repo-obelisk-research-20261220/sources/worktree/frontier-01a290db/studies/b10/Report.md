# A reversible echo replaces the measured reference

Keep [b09](../b09/Report.md)'s four challenges \(U_w=W_w\otimes I\) and the commuting path bonds \(Q_1=Z_u\), \(D=Q_5=C_LC_R\). In the bit order \(w=(a,b,c,d)\) of [paths.py](../../native/paths.py), the demands give \(c=a+b\) and \(d=1\) over \(\mathbf F_2\). The conjugations of \(Q_1\) and \(D\) have signs \((-1)^a\) and \((-1)^b\), so their flip pairs separate all four candidates.

Prepare two ancillary qubits in \(|++\rangle\). On the blocks apply the multiplexed bond gate \(G\) that applies \(Q_1^iD^j\) on ancillary branch \(|ij\rangle\). Apply the challenge once, then apply \(G\) again. Both controlled bond gates are involutions and commute. On every branch,
\[
Q_1^iD^j U_w Q_1^iD^j=(-1)^{ai+bj}U_w.
\]
Thus for any input \(|\psi\rangle\), including entanglement with a spectator, the output is
\[
(H\otimes H)|ab\rangle\otimes U_w|\psi\rangle.
\]
Apply Hadamards and read the ancillas. The result is deterministic, and the joint state of the blocks and spectator is precisely the one the challenge alone would produce. For literal restoration of the pre-challenge state, the decoded pair specifies the known correction \(U_w^\dagger\). Equivalently, a second application of the same Pauli challenge restores the state up to global phase. The gate order specifies the encounter without a global clock. No absolute bond sign is read or logged.

Four distinguishable final outcomes are necessary for exact identification. There is also a coherent memory bound in the one-use model where every side register counts toward the ancilla. For blocks of dimension \(n\) and a maximally mixed input, a pure ancilla of dimension \(m\) and reversible preprocessing give rank \(n\). Each of the four challenges preserves that rank. Exact discrimination requires four mutually orthogonal supports in dimension \(nm\), giving \(m\ge4\). The two qubits meet both bounds.

The added permission is coherent ancilla-controlled **bond** action before and after the ordinary challenge. In the path-bit circuit, these controls are a CZ from the first ancilla to path bit 0 and CZs from the second ancilla to bits 1 and 2, using the zero-based indexing of paths.py. Availability of these logical gates in the native braid menu is an extra assumption. The rank bound concerns the side space and allows other gate constructions. Measuring the bonds at the midpoint as in b09 would dephase an input with coherence between joint sectors.
