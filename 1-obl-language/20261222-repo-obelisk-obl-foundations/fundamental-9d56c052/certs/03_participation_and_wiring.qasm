OPENQASM 3.0;
include "stdgates.inc";
// Obelisk Sovereign Quantum Lowering — model StarAndSharedPorts

// Active 2-end lines (6 logical differential modes)
qubit[6] line_q;
// line_q[0] := e_ac across distinct boundary ends (0, 2)
// line_q[1] := e_cb across distinct boundary ends (2, 1)
// line_q[2] := e_ca across distinct boundary ends (2, 0)
// line_q[3] := e_cs across distinct boundary ends (2, 3)
// line_q[4] := e_ba across distinct boundary ends (1, 0)
// line_q[5] := e_ab across distinct boundary ends (0, 1)

// SignedWord 'w_left' (width=2, phase=i^0, cost=0)
qubit[2] wq_0;
x wq_0[0];

// SignedWord 'w_mid' (width=2, phase=i^0, cost=0)
qubit[2] wq_1;
z wq_1[0];
x wq_1[1];

// SignedWord 'w_right' (width=2, phase=i^0, cost=0)
qubit[2] wq_2;
z wq_2[1];

// SignedWord 'w_enacted' (width=2, phase=i^0, cost=0)
qubit[2] wq_3;
z wq_3[0];
x wq_3[0];
z wq_3[1];
x wq_3[1];
