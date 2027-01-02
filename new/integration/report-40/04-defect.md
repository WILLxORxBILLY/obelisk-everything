# 40.4 · Exact recovery of the missing Gram loss

## What is forced

**Theorem 3.** Keep the constant retained test and the separate isometry tests at each real partner. Allow the full Gram $G=V^*V$ to fail. Let $Y$ be total double-skew response, $\delta=\|G-I\|_F^2$ and $\sigma$ the squared Frobenius norm of $(C+C^{\Gamma_E})/2$. Then
$$
 \boxed{\delta=2(128 k-h-128-Y)+512\sigma.}
$$
Thus the lower bound obtained by omitting $\sigma$ is sharp even at a strictly positive Gram loss. It recovers all **192** missing units in the optimal octonion join. Any five-qubit candidate with $h=32$ and $Y<864$ loses at least $2(864-Y)$ units. Without fixing $h$, the universal bound is $\delta\ge(8/5)(864-Y)$.

## What is supplied

Use §40.1 and its normalization. The separate tests mean a complex isometry on one whole input for every real unit vector of the other, in both orders. These assumptions are granted here for an obstruction to attempted constructions. They are weaker than the full Gram, as the explicit controls show.

## Minimum repair and proof

For the error $K=G-I$, polarization gives $K^{\Gamma_A}=K^{\Gamma_B}=-K$. Hence it is a real symmetric matrix in the double-skew sector. The supplied one-slot tests also imply $\operatorname{Tr}G=D$. Thus $\|C\|_F^2=\operatorname{Tr}(G\bar G)/D=1+\delta/D$. The exchange identity gives $t=2\sigma-1-\delta/D$. All trace identities before imposing the bounds on $h,k,t$ in §40.3 remain exact because their contractions and the product equality still hold. In particular $Y=128(k+t)-h$, giving the formula. The inequality $h\le32(1+\delta/256)$ follows by Hilbert-Schmidt contraction of $VV^*$ under partial trace with squared norm at most 32. We still have $k\ge8$ by normalization. Substitute and collect the two loss terms.

**A measured equality case.** [direct.py](direct.py) reconstructs [39.3B](../report-39/03b-joint.md), using $n$ phases $i$ and $8-n$ phases one in each order-eight join. It computes all 65,536 retained responses with Gaussian integer matrices and obtains the message table by the actual F8 transform. It checks selected complementary entries independently by direct partial traces. The two marginal weights are $h=32,k=8$ throughout. The following are [direct evaluations](data/direct.json).

| $n$ or $8-n$ | $\delta$ | $Y$ | $t$ | $512\sigma$ |
|---:|---:|---:|---:|---:|
|0|448|896|$-3/4$|512|
|1|336|840|$-19/16$|288|
|2|256|800|$-3/2$|128|
|3|208|776|$-27/16$|32|
|4|192|768|$-7/4$|0|

The most economical join has $C$ entirely in the alternating sector. The sign bound $t\ge-1$ rejects it. The all-real join passes this sign bound and both energy floors while violating the full Gram even more. Dropping the remaining reading can reverse the ranking of candidate senders. An independent tensor product of two quaternionic slots at 64 levels has Gram defect zero, $h=64,k=4,Y=576,t=1$. This controls the normalization and the change in price when the budget changes.

**A stronger local test.** The scalar optimum $120c=36$ of §40.3 violates the full four-copy comparisons. Every exact sender must satisfy
$$
 120c>36.005\qquad\text{and at rank eight}\qquad 120c>36.019 .
$$
The improvement in the number is small. It separates a complete nonnegative Fourier table from a realizable response even at the actual budget. Use $x=\operatorname{vec}V/16$ and its marginals $\rho$. The comparison is
$$
 120c=4096(\operatorname{Tr}\rho_{AE}^2+\operatorname{Tr}\rho_{BE}^2)/2
             -256\operatorname{Tr}\rho_E^2 .
$$
Expanding in the local trace-orthogonal basis gives this identity because the singular responses vanish except at zero. The input exchange average is taken only for this linear comparison.

Apply the exact diagram register of [36.2](../report-36/02-register.md) and extraction of [37.2](../report-37/02-cuts.md), with this new objective. For clarity, pair eight ends on each real input and match ket to bra by permutations on both outputs. Relabel copies, take real parts and average slot orders. Marking a message pair gives the Gram equation when its retained pair is straight and the real-product equation otherwise. In the second case average the four independent end swaps on the inputs. Close marked ends and join former partners, paying $1/16$ for every changed input leg. At rank eight the onto and flat marginal equations also apply. This yields the 3,794-entry table $z=Bv$ with its unit fixed. [four.py](four.py) performs these eliminations.

In each orientation (zero, one or two copies conjugated), the local diagram matrices form families with $F_{ij}^*=F_{ji}$ and $F_{ij}F_{kl}=G_{jk}F_{il}$ for positive $G$. [algebra.py](algebra.py) verifies this by integral stacking, counting each loop by the local dimension, and positive minors. Thus $F_{ij}=F_{1i}^*F_{1j}/G_{11}$ and each listed vector tested against the tensor product families contributes a nonnegative square. The [square bank](certificates/cut-32-8.json) has 789 terms and the [general bank](certificates/cut-32-28.json) 1,148. The latter allows 28 retained rows by zero padding, safely covering all 25. These are formal proof copies.

[exclude.py](exclude.py) reconstructs the sum row $u$ by transposing the four transforms and collecting addresses. Each integer matrix pass between modular reductions is bounded below $2^{53}$ in absolute accumulation. Signed CRT reconstruction waits until the modulus exceeds twice the absolute mass bound. In free coordinates subtract $\lambda$ times the objective and split off the unit coefficient. Every remaining free address has magnitude at most one by Frobenius contraction. Hence
$$
 0\le u z\le \lambda(120c)+\mathrm{cost}+\mathrm{tail}.
$$
The verifier uses exact rational signs and checks $\lambda>0$. The [square](data/proof-32-8.json) and [general](data/proof-32-28.json) files store the entire rows. [adjoint.py](adjoint.py) tests a forward contraction modulo 1,000,003.

## Next irreducible reduction

The identity trades the missing Gram test for a signed sum and one exchange norm. It makes no claim that a physical measurement of $\sigma$ is available during service. Proving a strict gap for all proposed encoders requires a constraint on their **joint** values. The scalar extremizers and the octonion controls show two distinct ways of losing that requirement.
