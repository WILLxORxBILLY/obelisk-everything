OPENQASM 3.0;
include "stdgates.inc";
// Obelisk Sovereign Quantum Lowering — model TwoItems

// Active 2-end lines (1 logical differential modes)
qubit[1] line_q;
// line_q[0] := span_ab across distinct boundary ends (0, 1)
