# What one seventeenth buys

The [nested partition](../tower/README.md) organizes the 255 nonidentity Pauli labels of four qubits into 17 commuting classes of 15, each containing five triples. It answers two distinct questions. How reliably can two separated stations compare classical inputs later? How much coherence must one reader retain to answer an exact question about an arbitrary quantum state?

## Independent audit of the strength floor

Use the [minimum-strength experiment](Strength.md). Each station keeps at most 16 quantum dimensions, the initial source is separable and independent of the inputs, and no information crosses the delay outside the registers. Only the product of the local binary answers is used. Require its conditional mean to be $\beta_t\chi_t(x+y)$ for every input pair and every nonzero binary parity $t$.

**The largest possible minimum strength is exactly $1/17$.** This is $9/17$ probability of answering each parity correctly. It concerns one row.

For the upper bound condition on a product decomposition of the source and on the fresh common reading coins. The stations' answers then factor. At the first station let $\rho_x$ be the stored state and $A_t$ the Hermitian readout contraction. Write $\widehat\rho_t=256^{-1}\sum_x\chi_t(x)\rho_x$ and $a_t=\operatorname{tr}(A_t\widehat\rho_t)$. Hilbert–Schmidt Cauchy–Schwarz and character orthogonality give

$$
 \sum_{t\ne0} a_t^2
 \le 16\sum_{t\ne0}\operatorname{tr}(\widehat\rho_t^2)
 =16\left(\frac1{256}\sum_x\operatorname{tr}(\rho_x^2)
              -\operatorname{tr}(\widehat\rho_0^2)\right)
 \le15 .
$$

The last step uses purity at most one and mean-state purity at least $1/16$. Write $b_t$ for the corresponding second-station coefficient. Extracting the Fourier coefficient of the calibrated product gives $\beta_t=\mathbb E[a_t b_t]$. Consequently $\sum_{t\ne0}\beta_t\le15$ and the weakest answer has strength at most $15/255$. Uniform averaging over inputs here is a proof device. Calibration on every pair permits it for any data law.

To attain the bound choose one of the 17 classes uniformly at preparation. Supply two copies of one fixed joint eigenstate of that class, one to each station. This mixture of product states requires no surviving label. Each writer applies the input Pauli displacement producing sign $\chi_t(x)$ or $\chi_t(y)$ by conjugation. In adjacent-bit coordinates swap each pair of input bits to implement the ordinary dot-product characters. Each reader measures the Pauli named by $t$. Within the chosen class the equal initial eigenvalue signs cancel in the product. Outside it, some class member anticommutes with the requested Pauli, so its initial mean is zero. Every mask belongs to exactly one class. This verifies the [working construction](../inputs/strength/Spread.md#fixed-quantum-measurements) with fixed readers.

## Basis overlap determines the coherent block size

Switch to the exact single-system task in [What kind of memory does a charge require?](WhatChargeRemembers.md). Let $L,M$ denote two full commuting classes with zero adjoined. Put $k=\dim(L\cap M)$ and allow any Pauli from either class to be requested after encoding. Because $L=L^\perp$ and $M=M^\perp$, the span $U=L+M$ has dimension $8-k$ and radical $U^\perp=L\cap M$. Thus $z=k$ and $r=4-k$ in the delayed-memory theorem. The exact criterion for $m$ classical flags and $d$ coherent dimensions per flag is

$$
  m\left\lfloor\frac{d}{2^{4-k}}\right\rfloor\ge2^k.
$$

This is directly visible in the two eigenbases. Expand a rank-one joint projector as $16^{-1}$ times the sum of its 16 Pauli operators with their measured signs. In the trace of the product of two projectors only shared labels survive. If their signs disagree anywhere on that intersection, the vectors are orthogonal. Otherwise all $2^k$ surviving contributions agree. The squared overlap is $2^{k-4}$. **The reciprocal of every nonzero squared overlap equals the minimum coherent block size.**

| Future choices | Squared overlap when nonzero | Minimum memory in separate blocks |
|---|---:|---|
| One class | 1 | 16 ordinary labels |
| Two eligible classes sharing one triple | 1/4 | Four labels with two qubits each |
| Two distinct classes of the chosen 17 | 1/16 | One four-qubit block |

The middle row uses the broader family of 85 eligible classes. No two classes in the chosen partition meet in a triple. Two of its classes already force the same exact memory as all seventeen, even if only their eight independent basis generators are offered.

The refinement gives a smaller test. Take one triple from each of two distinct classes in the partition. Exactly one of the five choices in the second class commutes with the first triple. Indeed the annihilator in the second class of the first binary plane has dimension two by the perfect pairing between the classes. It is stable under the common $\mathbb F_4$ multiplication because $B(\omega x,y)=B(x,\omega y)$. It is therefore a whole triple with zero adjoined. That choice gives four commuting generators and 16 classical labels. Each other choice pairs the planes nondegenerately and needs just one four-dimensional coherent block. Fewer total levels can require stronger coherence.

The [independent checker](bridge_check.py) uses integer Pauli phases and the supplied [groups](../tower/groups.json). It verifies the 255 strength coefficients, all 65,280 input-character signs and 913,920 eigenprojector overlaps for distinct eligible classes. Among all 3,570 triple pairs, 850 commute and 2,720 pair nondegenerately. See [the output](bridge_check.log). Run **python3 -B bridge_check.py** beside this note.
