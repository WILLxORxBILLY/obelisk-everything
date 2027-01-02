# Report 1948 cannot be completed at twelve

**Theorem.** Retain just the first six calls of the [causal realization](../causal-reuse/REPORT.md) on its specified branch, with positive Bell tags and the associated frame corrections. Every exact deterministic completion in the stationary hidden-qubit model costs **at least 14 calls in total**. This holds even if all subsequent operations, reports and free measurements are redesigned. There is no bound on the number of paired blanks or on classical storage. The proof uses no sign-purchase contract.

A separate short certificate excludes any one-call rescue of the other outcome of the eleventh comparison. It also shows why the success of the named report fails to extend to its sibling.

These results exclude a **prefix of operations**. The same twelve output bits can describe unrelated operations. Nothing here requires another controller to realize those six calls. The unrestricted interval remains [12–34](../causal-reuse/README.md).

![Sibling rank test and the two continuation checks](rescue.png)

[Replay](replay.txt) · [Pins and commands](HANDOFF.md) · [Ledger](LEDGER.md)

## 1. The immediate sibling

Use the conventions of the [1948 implementation](../causal-reuse/REPORT.md). Set $X_{r,t}=(M_{r,0}+(-1)^tM_{r,1})/2$. This is an invertible linear change of formal matrix variables. In a fixed raw report the term with phase t acts by a sign on the first occupation and by X on memory. The chronological matrix word has the latest factor on the left. Exactness for arbitrary unitary devices forces each forbidden output amplitude on each refined record to vanish as a formal polynomial. Indeed a sum of nonnegative misses can vanish only term by term. Holomorphic uniqueness on the four unitary groups follows by varying the diagonal phases in arbitrary singular vector frames and then allowing arbitrary diagonal values. This includes records that vanish on some or even all physical devices.

Number slots from bit 11 down to 0. After the three free links the eleventh comparison has outcome

$$d=(t_9\oplus t_3)\oplus(t_4\oplus t_2).$$

On the indicated earlier tags and reports the other constraints are

$$t_{11}=t_7=t_6=t_5=0,\qquad t_{10}\oplus t_8=1.$$

The choice d=1 gives 32 prefix columns and, allowing both final phases, 64 candidate words for each final report. **All 64 are linearly independent** for both 1950 and 1951. [sibling.py](sibling.py) evaluates the four formal matrices on 32 explicit reproducible integer tuples and stacks the four entries. Full rank modulo 65521 gives a nonzero integer minor. It remains nonzero as a formal polynomial in characteristic zero. In contrast, applying exactly the same rank witness at d=0 gives 60 for both 1948 and 1949. For these latter reports the displayed number is a sampled rank. The checks in [E](E.obl) and [U](U.obl) compare the equations against both 4096-entry tables.

Thus on the sibling every forbidden coefficient at every phase separately vanishes, for *any* free operations before and after the remaining contact. Early stopping can be padded. Yet the [paired simulation](../phase-deadline/README.md#3-a-paired-simulation-with-a-uniform-affine-posterior) reaches this sibling with positive probability. Its four sampled phase words before the last bit, written with an appended zero, are 1040,1042,1536,1538. Continuing that simulation gives a paired mixture which would have to deliver the cat with certainty. Its cat overlap is at most one half. This is a contradiction. The proof only requires the positive simulated probability. Independence also forces this sibling to occur on some physical device, since a nonzero visible prefix column cannot cancel identically.

## 2. A four-label input at call six

Here is the stronger result behind the six-call cut. Consider the input

$$\sum_{y,u=0}^1 |G_y\rangle |G_u\rangle\otimes
  X_{0,u} \operatorname{tr}(X_{1,y}) Q m,\qquad
 G_j=(|0000\rangle+(-1)^j|1111\rangle)/\sqrt 2.$$

Paired spectators, fixed nonzero normalization and known frames are immaterial. Q is a common right factor generically invertible as a matrix polynomial. Denote this input by its unnormalized ket, as appropriate on a conditioned path. A controller has to be exact wherever the ket is nonzero for arbitrary initial m. **At least eight further raw calls are necessary.** This is a theorem on the indicated family, including deterministic controllers that use the unknown matrix correlations throughout their computation.

To derive the input, write $C=X_{1,0},D=X_{1,1}$. In slots 10,9,8 the two histories with $t_{10}\oplus t_8=1$ have opposite signs from the complemented visit. Their sum at fixed y is

$$C X_{1,y}D-D X_{1,y}C=\operatorname{tr}(X_{1,y})(CD-DC).$$

This is the signed [commutator identity](../phase-orbits/Orbit.lean). Slot 6 reads that old sign, selects the minus case and creates $G_u$ with factor $X_{0,u}$ by the verified sign replacement. The two Bell visits at slots 11 and 7 therefore give

$$Q=C(CD-DC) X_{0,0}.$$

It is generically invertible. For example set $X_{0,0}=I$, take C diagonal with distinct nonzero diagonal entries and D the swap matrix. This is a polynomial witness. Unitary density gives physical nonvanishing as well. Cancelling Q is legitimate on the right of each polynomial identity by adjugation in the polynomial domain. No inverse action is supplied to the device. The two Bell visits can be omitted from this conditional experiment without changing the theorem. With one omitted, the corresponding five-call prefix costs at least 13 in total. Omitting both gives a four-call prefix with the present lower bound 12.

## 3. An unrestricted continuation test

The proof has two layers. The arithmetic layer knows the full remaining operator dependence. The controller layer only requires consequences that every physical tree must satisfy.

### Operator columns

Fix m additional contacts, their chronological report s and all refined free outcomes. A phase word w consists of y,u and m chronological bits. For each forbidden stabilizer bra the coefficients $v_w$ satisfy

$$\sum_{w=(y,u,t)} v_w\,
 X_{s_m,t_m}\cdots X_{s_1,t_1} X_{0,u}\operatorname{tr}(X_{1,y})=0.$$

Take a complete stabilizer basis of the output containing the target and include spectator coordinates. The coefficient vector is a stabilizer ket up to scale. A proof circuit prepares uniform labels controlling the two cat phases, uniform t bits controlling inserted Pauli signs, and performs the fixed Pauli projections for the reports and refined measurements. Signed exchanges and corrections are Clifford in a Jordan–Wigner frame. Projection onto the specified bra leaves precisely those amplitudes with a common factor. Thus a nonzero coefficient vector normalizes to Gaussian units on an affine support. These coherent controls are only a calculation.

[kernel.cpp](kernel.cpp) computes a necessary kernel over the prime field 65521. After normalization real and imaginary parts satisfy the integer coefficient equations separately. A Gaussian unit has a surviving component, so a zero column of this kernel certifies a true zero. Rank equality with the complex kernel is unnecessary.

The generator appends the two initial label bits at the high end of the word, with y highest. At y use the **sum of the two diagonal entries**, with no memory path transition. Read the first row sum of the matrix product starting from the latest slot. Specialize $X_{0,0}$ to diagonal. These relaxations cannot discard a true identity. Group by the number of ones and the number in sector one, counting y once. A singleton group contributes no kernel since its polynomial is nonzero. For the other groups sum identical monomials by sorting paths. The 16 exponents fit in four bits each and the product uses at most nine factors counting the trace. Sparse elimination tracks each relation back to word coordinates. All products plus an added residue fit unsigned 32 bits.

### Causal search

Start the fictitious experiment with the four labels $(y,u)$ uniformly sampled. Their visible mixture is a product of mixtures of the paired occupations $0^4$ and $1^4$. At each node A is the nonempty affine sampled set and B is an affine superset of all surviving words when even forced positions are allowed both phases. Initially both are the four labels. Use the [phase simulation](../phase-lift/PROOF.md) with these additional input labels. The fixed-phase kets have one unsigned tableau, affine signs and equal nonzero norms. The sampled mixture remains paired. In particular after an open report, averaging over the new bit is the fine occupation measurement with the fine answer forgotten. The reachability conditions below are necessary even for transcripts that cancel on actual devices.

* A forced report has one child. Append zero to A and both values to B. Try either report.
* A report fair at every sampled phase requires both children, with both bit values appended to A and B.
* A deterministic split on A is an affine functional on all surviving phases by the common tableau. Extend it to the ambient binary space. Intersect both A and B with each half. A free split requires both children without adding a bit. A raw split requires both children with both new phases appended. Try both assignments to raw reports.
* Free operations with no sampled split keep these obligations on at least one positive child. Ignoring their additional restrictions on B enlarges the relaxation. Equal cut masks on B are duplicates.

The following pruning applies at **every** node. For each remaining report suffix allow all extensions of B and restrict its final kernel to vectors zero outside these extensions. Mark a prefix point if any restricted row has a nonzero entry on an extension of that point for any such report. Let R be the union. Necessarily

$$2|A\cap R|\ge |A|.$$

Indeed, for any unmarked prefix all forbidden coordinates vanish separately for every future phase and every record. The simulation starting at that point must then succeed with certainty under the future controller. From a uniform point of A its overall cat probability is at most one half by pairing. This proves the inequality even before the end, with no need to predict which later split will occur. At the last cut include all remaining free processing in the bra argument. The sharp-pair overlap proof uses one matching edge incident to a cat endpoint, which anticommutes with some stabilizer of the target. It applies with arbitrary spectators.

[game.cpp](game.cpp) computes R by taking unions of the two report children and projecting away the last bit. At terminals it reduces a row basis and separates independent connected components of its column supports. Within each component it eliminates every forbidden coordinate, leaving the exact restricted row space. Full masks for each report prefix give a cheaper superset test. Memoization compares entire bitsets, including the report index in the table selection. An escape requires one legal move with all required children escaping. The recursion terminates by remaining depth and then size of A. The root has **no escape** for both six and seven contacts. Shorter continuations can be padded with sharp blanks acting only on private memory.

| Further calls | Report words | Total kernel rows | Terminal visits after pruning | Root escape |
|---:|---:|---:|---:|---|
|6|64|740|17,794|No|
|7|128|3,848|598,728|No|

The two sweeps are finite exact calculations. The algorithm is exponential in the label count for individual linear systems. In dimension n there are at most $2^{O(n^2)}$ affine sets and pairs, so the full memoized search has that general scale before word and arithmetic costs. For longer words use adequate exponent widths and modular arithmetic. Classical discovery cost, the number of physical calls and the probability of the heralded branch are different quantities. There is no hardware run or external priority claim.
