# Coherent phase along clockless rebit routes

Grant a common real phase factor \(J_0\), labelled rebits with \(J_i=X_iZ_i\), and local access to [c05](../c05/Report.md)'s directed rotors on the edges of a relay graph. Thus \(A_i=X_i\), \(B_i=J_0J_i\), \(C_i=Z_i\), and \(A_iB_i=J_0 Z_i\). Keep a reference \(r\) outside the relays. Edge arrival triggers the next local move in the chosen walk.

For a move \(i\to j\), take \(W_{i\to j}=U_{ji}^{-1}U_{ij}\), rightmost first. Using \(D=Z_iZ_j\) and \(DX_i=-X_iD\), multiplication gives
\[
W_{i\to j}=\tfrac12(I+X_iX_j+D(X_j-X_i)).
\]
In the \(X\)-basis with \(Z|s\rangle=|-s\rangle\), this sends \(|s,t\rangle\) to \((-1)^{[s=+,t=-]}|t,s\rangle\). In particular the reverse move is its inverse. Conjugation sends \(X_i\mapsto X_j\), \(Z_i\mapsto Z_jX_i\), and \(B_i\mapsto B_jX_i\), since \(J_0\) is fixed. Hence a receiver prepared with \(X_j=t\) releases the old slot in \(X_i=t\) and transports \(D_{ri}\mapsto tD_{rj}\), including its coherence with any reference. A \(+\) bath gives exact state transfer and recycles every released slot, including revisited sites.

For an arbitrary walk, label the initial carriers by their sites. Each move swaps the active carrier with the carrier at the destination. Write \(\pi\) for the resulting permutation and \(T\) for the initial spectator carriers crossed an odd number of times. The entire signed permutation applies \(\pi\) and the sign \((-1)^{[s=+]\sum_{b\in T}[t_b=-]}\), where \(s\) is the active \(X\)-label and \(t_b\) are initial spectator labels. Thus two routes agree on arbitrary coherent inputs exactly when both \(\pi\) and \(T\) agree. Distinct permutations differ on some single-minus basis input. At equal permutation, a single minus in the symmetric difference of the two \(T\)'s witnesses the phase discrepancy.

For fixed spectator eigenstates and common endpoints, equality requires the same output spectator assignment and the same crossed-minus parity. Opposite circuits around a triangle transpose the same two spectators but cross respectively the first and second spectator twice. Opposite spectator signs then give identical classical outputs and opposite relative phase on an active superposition. One parity bit resolves that collision, and applying \(-X\) at the endpoint for odd parity repairs the signed transfer exactly. With all spectators prepared plus, the parity vanishes for every route. Labelled factors, rotor access and fresh preparation are extra permissions beyond the [ordered-port identities](../../../whole-board-01a290db/Ports.md).
