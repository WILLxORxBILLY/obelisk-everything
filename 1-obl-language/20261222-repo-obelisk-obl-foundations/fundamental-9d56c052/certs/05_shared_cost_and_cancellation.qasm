OPENQASM 3.0;
include "stdgates.inc";
// Obelisk Sovereign Quantum Lowering — model SharedCostAndComplexity

// Shared reversible crossing block 'j3' (inputs=2, paid_ccx=1, outputs=1)
qubit[6] q_j3;
bit[1] c_j3;
x q_j3[3];
cx q_j3[0], q_j3[3];
x q_j3[4];
cx q_j3[1], q_j3[4];
ccx q_j3[3], q_j3[4], q_j3[2];
cx q_j3[1], q_j3[4];
x q_j3[4];
cx q_j3[0], q_j3[3];
x q_j3[3];
x q_j3[5];
cx q_j3[0], q_j3[5];
cx q_j3[1], q_j3[5];
cx q_j3[2], q_j3[5];
c_j3[0] = measure q_j3[5];


// Shared reversible crossing block 'j4' (inputs=3, paid_ccx=1, outputs=1)
qubit[7] q_j4;
bit[1] c_j4;
x q_j4[4];
cx q_j4[0], q_j4[4];
x q_j4[5];
cx q_j4[1], q_j4[5];
ccx q_j4[4], q_j4[5], q_j4[3];
cx q_j4[1], q_j4[5];
x q_j4[5];
cx q_j4[0], q_j4[4];
x q_j4[4];
x q_j4[6];
cx q_j4[0], q_j4[6];
cx q_j4[1], q_j4[6];
cx q_j4[3], q_j4[6];
c_j4[0] = measure q_j4[6];


// Shared reversible crossing block 'j5' (inputs=3, paid_ccx=1, outputs=1)
qubit[7] q_j5;
bit[1] c_j5;
x q_j5[4];
cx q_j5[0], q_j5[4];
x q_j5[5];
cx q_j5[2], q_j5[5];
ccx q_j5[4], q_j5[5], q_j5[3];
cx q_j5[2], q_j5[5];
x q_j5[5];
cx q_j5[0], q_j5[4];
x q_j5[4];
x q_j5[6];
cx q_j5[0], q_j5[6];
cx q_j5[2], q_j5[6];
cx q_j5[3], q_j5[6];
c_j5[0] = measure q_j5[6];


// Shared reversible crossing block 'j7' (inputs=3, paid_ccx=2, outputs=2)
qubit[9] q_j7;
bit[2] c_j7;
x q_j7[5];
cx q_j7[0], q_j7[5];
x q_j7[6];
cx q_j7[1], q_j7[6];
ccx q_j7[5], q_j7[6], q_j7[3];
cx q_j7[1], q_j7[6];
x q_j7[6];
cx q_j7[0], q_j7[5];
x q_j7[5];
x q_j7[5];
cx q_j7[0], q_j7[5];
x q_j7[6];
cx q_j7[2], q_j7[6];
ccx q_j7[5], q_j7[6], q_j7[4];
cx q_j7[2], q_j7[6];
x q_j7[6];
cx q_j7[0], q_j7[5];
x q_j7[5];
x q_j7[7];
cx q_j7[0], q_j7[7];
cx q_j7[1], q_j7[7];
cx q_j7[3], q_j7[7];
c_j7[0] = measure q_j7[7];
x q_j7[8];
cx q_j7[0], q_j7[8];
cx q_j7[2], q_j7[8];
cx q_j7[4], q_j7[8];
c_j7[1] = measure q_j7[8];


// Shared reversible crossing block 'j8_panel' (inputs=3, paid_ccx=0, outputs=3)
qubit[8] q_j8_panel;
bit[3] c_j8_panel;
x q_j8_panel[5];
cx q_j8_panel[0], q_j8_panel[5];
c_j8_panel[0] = measure q_j8_panel[5];
x q_j8_panel[6];
cx q_j8_panel[1], q_j8_panel[6];
c_j8_panel[1] = measure q_j8_panel[6];
x q_j8_panel[7];
cx q_j8_panel[2], q_j8_panel[7];
c_j8_panel[2] = measure q_j8_panel[7];


// Shared reversible crossing block 'j10_panel' (inputs=3, paid_ccx=2, outputs=1)
qubit[8] q_j10_panel;
bit[1] c_j10_panel;
x q_j10_panel[5];
cx q_j10_panel[0], q_j10_panel[5];
x q_j10_panel[6];
cx q_j10_panel[1], q_j10_panel[6];
ccx q_j10_panel[5], q_j10_panel[6], q_j10_panel[3];
cx q_j10_panel[1], q_j10_panel[6];
x q_j10_panel[6];
cx q_j10_panel[0], q_j10_panel[5];
x q_j10_panel[5];
cx q_j10_panel[0], q_j10_panel[5];
cx q_j10_panel[1], q_j10_panel[5];
cx q_j10_panel[3], q_j10_panel[5];
x q_j10_panel[6];
cx q_j10_panel[2], q_j10_panel[6];
ccx q_j10_panel[5], q_j10_panel[6], q_j10_panel[4];
cx q_j10_panel[2], q_j10_panel[6];
x q_j10_panel[6];
cx q_j10_panel[3], q_j10_panel[5];
cx q_j10_panel[1], q_j10_panel[5];
cx q_j10_panel[0], q_j10_panel[5];
x q_j10_panel[7];
cx q_j10_panel[0], q_j10_panel[7];
cx q_j10_panel[1], q_j10_panel[7];
cx q_j10_panel[2], q_j10_panel[7];
cx q_j10_panel[3], q_j10_panel[7];
cx q_j10_panel[4], q_j10_panel[7];
c_j10_panel[0] = measure q_j10_panel[7];

