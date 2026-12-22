OPENQASM 3.0;
include "stdgates.inc";
// Obelisk Sovereign Quantum Lowering — model ThreeSlotQuaternion

// 3-slot symplectic factor-passage braid 'reg_p2' (6 steps, cost=0)
qubit[3] br_reg_p2;
swap br_reg_p2[0], br_reg_p2[1];
cx br_reg_p2[1], br_reg_p2[2];
swap br_reg_p2[1], br_reg_p2[2];
cx br_reg_p2[1], br_reg_p2[2];
swap br_reg_p2[1], br_reg_p2[2];
cx br_reg_p2[0], br_reg_p2[1];
swap br_reg_p2[0], br_reg_p2[1];
cx br_reg_p2[1], br_reg_p2[2];
swap br_reg_p2[1], br_reg_p2[2];
cx br_reg_p2[1], br_reg_p2[2];
swap br_reg_p2[1], br_reg_p2[2];

// SignedWord 'w_j' (width=1, phase=i^0, cost=0)
qubit[1] wq_0;
z wq_0[0];
x wq_0[0];

// SignedWord 'w_minus_j' (width=1, phase=i^2, cost=0)
qubit[1] wq_1;
gphase(pi);
z wq_1[0];
x wq_1[0];

// SignedWord 'w_j2' (width=1, phase=i^2, cost=0)
qubit[1] wq_2;
gphase(pi);

// SignedWord 'w_dual' (width=1, phase=i^2, cost=0)
qubit[1] wq_3;
h wq_3[0];
z wq_3[0];
x wq_3[0];
h wq_3[0];

// SignedWord 'w_unit' (width=1, phase=i^0, cost=0)
qubit[1] wq_4;
