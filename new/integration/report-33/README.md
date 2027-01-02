# 33 · What five qubits would have to erase

[Interactive atlas](index.html) · [Four plates](figures/Plates.pdf) · [Paper](figures/Report.pdf) · [Verification](data/replay.log) · [Handoff](06-ledger.md)

**Can a non-Clifford sender use five qubits?** No if the sender can still read three independent logical Pauli labels exactly, even with arbitrary history rotations. The price in that class is exactly **64 dimensions**. Separately, no if the sender can still read even one nontrivial sharp binary question about the old register alone. That forces at least **36 dimensions**. A fully general sender need not preserve either kind of question. The unrestricted two-write bracket remains **19–64**.

**Can a joint redesign eliminate the last overhead qubit?** At four writes, no Clifford sender can do so even after arbitrary history rotations. At all lengths, a design reaching $2T$ qubits must pass the fixed-suffix algebra test below. In a product-writer circuit using Clifford gates and single-Pauli rotations it must also cancel at least $4^T-1$ distinct coefficients. Whether an unrestricted design passes all the tests and attains $2T$ for any $T\ge4$ remains open.

| Scope | Necessary price or exclusion |
|---|---|
| Two writes with three readable labels and their products | $Q=64$ minimum. Five qubits fail even at $10^{-6}$ localization error |
| Two writes with an old-only sharp question | $Q\ge36$ without any Pauli premise |
| Two writes at five qubits | At least four single-Pauli rotations in the stated circuit model, six on a product writer |
| Every $T$ on a product writer | $Q=8^T$ minimum when $2T-1$ independent Pauli labels remain readable |
| Every $T\ge4$ at the dimension floor | For every fixed suffix after three writes, no preserving full matrix factor of size above 32 on either side |

1. [The support lemma](01-channel.md) turns a coefficient of a general retained observable into a forced plane test.
2. [Force and repair](02-force.md) gives the two-parity certificate and its stable form.
3. [Global circuits](03-horizons.md) prices both independent rotation directions and dependencies.
4. [Fixed suffixes](04-suffix.md) bounds the surviving algebra even with arbitrary twists.
5. [An old-only question](05-old.md) gives a second obstruction and an explicit countercontrol against assuming Pauli labels.

The experiment uses the historical 4,320 rays, $16^T$ persistent dimensions, no released intermediate outputs, and a quantum-only message on the recovery branch. Only the path owner has coherent command control. No testing bit, proof average or selector is supplied to the sender. The results are about exact mathematical recovery. They do not certify physical execution.
