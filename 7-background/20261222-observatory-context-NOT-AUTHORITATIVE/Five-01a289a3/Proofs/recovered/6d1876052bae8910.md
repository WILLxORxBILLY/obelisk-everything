# Exact readout forces intertwining

Use Lean 4.36.0 with a built Obelisk v6 checkout. This module imports Mathlib only. The recorded source revision is b52ee00427ee9f7ac1e694f1b616ac3aac4450c8 and Mathlib is fc4f59e577feb1a4956671bc04ac18aaaf8cd842.

Run the ordinary check, or add a fresh kernel replay of Witness including all its imports.

    bash replay.sh /path/to/obelisk-v6
    FRESH=1 bash replay.sh /path/to/obelisk-v6

The script uses a temporary build directory. It compiles with warnings as errors, matches all six theorem names to their axiom reports and accepts only propext, Classical.choice and Quot.sound. See [the recorded ordinary check](replay.log).

## The exact link

[Witness.lean](Witness.lean) proves the analytic implication in the delayed-memory argument. Let $E_{ja}:V\to K$ be bounded linear branch maps between complex Hilbert spaces, with finite visible flag $j$ and finite internal index $a$. The normalization premise is $\sum_{ja}\|E_{ja}x\|^2=\|x\|^2$. A reader $H_j$ is a self-adjoint contraction, the same for all branches of one visible flag. The requested operator $P$ is a self-adjoint norm-preserving bounded linear map.

The main theorem **DelayedProbe.delayed_readout** assumes exact expectations only on unit vectors. Complex polarization upgrades that premise to

$$
  \sum_{ja}\langle E_{ja}x,H_jE_{ja}y\rangle=\langle x,Py\rangle
$$

for all vectors. Expanding the squared residuals gives

$$
 \sum_{ja}\|E_{ja}Py-H_jE_{ja}y\|^2
 \le 2\left(\|y\|^2-\operatorname{Re}\sum_{ja}\langle E_{ja}Py,H_jE_{ja}y\rangle\right).
$$

The right side vanishes. Every branch therefore satisfies $H_jE_{ja}=E_{ja}P$, and every same-flag cross product $E_{ja}^\dagger E_{jb}$ commutes with $P$. The separate **lossless** theorem treats a single isometric encoding. **residuals** gives the displayed inequality without exactness. **each_component**, **cross_commutes** and **polarize** supply the intermediate implications.

This is the bridge from exact unit-vector tests to the commutant. Applying it to each generator is legitimate because the encoder is fixed. The reader can change with the requested observable. The Kraus model, the structure of Pauli blocks, the flag packing argument and the decoder construction are supplied by the accompanying mathematical argument. They are outside this module. Unequal branch dimensions may be padded into a common output space.
