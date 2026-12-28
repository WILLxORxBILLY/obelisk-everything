OPENQASM 3.0;
include "stdgates.inc";
// Obelisk Sovereign Quantum Lowering — model SovereignQuotients

// Active 2-end lines (6 logical differential modes)
qubit[6] line_q;
// line_q[0] := e_ac across distinct boundary ends (0, 2)
// line_q[1] := e_bc across distinct boundary ends (1, 2)
// line_q[2] := e_sc across distinct boundary ends (3, 2)
// line_q[3] := e_as across distinct boundary ends (0, 3)
// line_q[4] := e_bs across distinct boundary ends (1, 3)
// line_q[5] := e_cs across distinct boundary ends (2, 3)

// BENNETT_REVERSIBLE_EMBEDDING 'q_prod_a': dissipative 4-class quotient requires history ancilla rail on coherent qubits

// Bijective reversible quotient 'q_turn_a' (3 classes -> 2 coherent qubits, 0 garbage)
