# Eleven contacts are necessary for the stationary hidden qubit

**Computer-assisted theorem.** In the discrete paired model of [Correspondences 27](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b/new/correspondences/27/Theorem.md), every uniform deterministic exact coherent comparator has worst-case raw cost **at least 11**. The existing upper bound gives

$$11\le N_*\le42.$$

The lower bound holds already for preparing one known four-mode cat from paired blanks. It permits arbitrary interleaving, classical feedforward, workspace and finite decision trees. It uses no packet grammar or promise about the controller's information beyond the physical interface. Moreover every such ten-call approximation has **worst-case cat infidelity at least** $2^{-62}$, even averaged over controller coins. This is a conservative uniform floor, not an estimate of the optimum error.

[Evidence and replay](HANDOFF.md) · [Quantitative proof](ERROR.md) · [Ledger](LEDGER.md)

## Why remembering one split matters

The [previous ten-call identity](../oriented-contact/README.md) defeats the earlier marked-slot extraction game. It annihilates one forbidden sign component. Success requires the entirety of the orthogonal output space to vanish along one causal tree. We track a distribution of fictitious phase choices within a public transcript. When a measurement rules out some phases, their amplitudes stay zero for **every future extension**, even extensions never sampled by this distribution. The rational relation table transfers those zeros to surviving phases. A strict majority suffices.

![A discarded prefix forces a second surviving character to vanish](transfer.png)

For example, take report $0010000100$ (132 in decimal). After three calls take surviving phases $000,001,100,101$. Suppose report zero on the fourth call removes $000,001$. Every continuation of $000$ is now dead. Further restrictions can leave $A=\{640,672\}$ at ten. Evaluation at 640 vanishes on the entire rational relation basis. Evaluation at 672 is nonzero there but identical to evaluation at 13, whose three-bit prefix is $000$. This certifies both points. The equality holds even before the support screen. [Native replay](Transfer.obl) checks its twenty row cancellations. This illustrates one abstract path, without claiming a physical controller realizes it.

## 1. Interface and exactness

A contact reports $r$ classically, leaves the occupations $(h,h\oplus r)$ intact and acts on the hidden qubit by $M_{r,h}$. The four unknown unitaries are arbitrary, stationary and independent parameters. There is no additional fine record. The free tools are paired preparations, signed Majorana exchanges, even endpoint products, sharp pair measurements, discards and classical control in a known frame. No charged catalyst, advice identifying the matrices, arbitrary continuous rotations or private inverse is supplied.

Apply a putative comparison to one member of each of two paired Bell states. The promised coherent parity instrument followed by the known paired corrections gives $G=(|0000\rangle+|1111\rangle)/\sqrt 2$ on every nonzero outcome. This one input suffices for a lower bound on the full referenced instrument. Pad shorter branches to ten on isolated sharp blanks, preserving the delivered output. Refine discards by occupation measurements, retaining ignored results for the proof. Complete undefined impossible branches arbitrarily within the cap. Fix controller coins for now.

At one complete transcript, choose a forbidden output bra from a stabilizer basis containing $G$ and an occupation bra on spectators. Expanding each contact by the two fine alternatives gives the unnormalized memory matrix

$$P_b(M)=\sum_{h\in\{0,1\}^{10}} b_h M_{r_{10},h_{10}}\cdots M_{r_1,h_1}.$$

Exact success makes this polynomial zero for every unitary tuple, including records impossible on the entire family. Probabilities of forbidden refined outcomes are nonnegative and add. Identity on unitaries implies polynomial identity on complex matrices. For example the maximum of the absolute value of a polynomial on a product of matrix contraction balls is reached on unitaries by singular value decomposition and the scalar maximum principle on the diagonal variables. The contraction balls have interior. The quantitative argument below also handles randomized controllers directly.

Each nonzero coefficient vector $b$ is a scalar times fourth roots on an affine binary support and zero elsewhere. Indeed, compute the expansion as a proof circuit. Record each first occupation coherently into a distinct zero qubit and project on the reported XOR. Under a Jordan–Wigner representation the free tools on a fixed transcript are Clifford operations and Pauli projections. The auxiliary copy is Clifford. Projecting the output and spectators leaves the coefficient ket on the records. For a pure stabilizer ket the diagonal stabilizers impose affine equations. If their rank is $k$, the translation parts of all stabilizers have rank $10-k$ and fill the entire direction allowed by these equations. Pauli transport gives the relative fourth roots. No copy operation is granted to the controller.

## 2. Arithmetic test for a whole phase class

[relations.py](relations.py) computes a rational space $K_r$ whose complex span contains every such $b$ satisfying the identity. We first use the coefficient elimination of [26](https://github.com/WILLxORxBILLY/obelisk-everything/blob/813ebe5b179ab4e027eb8b3bf1a471dea8849e90/new/correspondences/26/nine.py).

* Split the histories by both the number of ones and the number of ones on report-one slots. Different groups have distinct multidegrees.
* Specialize $M_{0,0}$ to diagonal form. Read a single input column and sum the two output rows. Reversing the product order is legitimate by transposing the matrices and result. A path of internal indices gives a monomial with sixteen entry exponents, each at most ten. Four bits per exponent suffice. Sparse exact column elimination, carrying the same operations on history coordinates, gives a kernel basis. Specialization can enlarge the kernel.
* On an integral basis with a private unit coordinate per row, a normalized $b$ has Gaussian integer coordinates in the basis. Reduce modulo $1+i$. Its support indicator is now in the binary row space. Equal binary columns must have equal membership. If the affine hull of an equal-column class contains a zero column, the class is absent from every possible support. Impose its vanishing over the rationals and repeat. Check the private coordinates on each use. Skip this screen above 55 initial rows or on encountering nonintegral entries. These choices only weaken the test. The screen changes 50 report spaces and reduces the nonempty count from 219 to 188.

Define $L_t(b)=\sum_h(-1)^{t\cdot h}b_h$. Compute all evaluations on all remaining rows by Walsh butterflies. Identify two phase strings exactly when their evaluation vectors agree up to a **single common sign**. The zero class is labelled 0 since $L_0$ vanishes on every row. Successive interning of the positive and negative tuples uses exact equality. There is no probabilistic fingerprint. The script writes the report, initial and final dimensions and 1024 class indices per line. Exchanging the two sector names covers first reports equal to one.

If $L_y(b)=0$ is known from an earlier measurement, then $L_t(b)=0$ for every $t$ in its class whenever $P_b$ is identically zero. This implication only uses the arithmetic theorem on actual stabilizer coefficients. In particular, no assertion that every vector in the enlarged kernel is physically realizable is needed.

## 3. A paired simulation with a uniform affine posterior

Ignore the hidden matrices in a mathematical replay. At slot $j$ project onto the report and insert the phase $(-1)^{t_j h_j}$. For a fixed controller transcript this has final forbidden amplitude $L_t(b)$. The controller never sees $t$. At each branch maintain the following two statements.

1. The conditional state averaged over the fictitious bits is a mixture of paired states.
2. The possible bit strings are uniform on a nonempty affine set $A$. At fixed $t$ the visible pure states have the same unsigned stabilizer tableau and signs affine in $t$.

Initially both hold. A free Clifford preserves the second statement. For a Pauli measurement, anticommutation with a stabilizer makes the outcome fair for every $t$. The tableau update multiplies generators and inserts the fixed outcome, retaining affine signs. Otherwise the outcome is deterministic for each $t$, either constant or an affine split into equal halves. This proves uniformity on each surviving set. Free tools preserve paired mixtures on each outcome. These facts also cover preparations and refined discards.

For a raw report apply the same Pauli measurement rule to the XOR.

* **Forced on the mixture.** Append phase zero. The certain projector changes nothing.
* **Open on the mixture.** Both reports have probability one half. Either each is fair for every $t$ or they split $A$ into parallel halves. Condition on the chosen report and append an independent fair phase bit. Averaging the bit dephases the first occupation. Together with the report projection this is exactly the sum of the two individual occupation read branches with that XOR. Each fine branch preserves pairing. The inserted sign is Pauli, so the tableau rule still holds.

Thus the averaged state stays paired even when the fixed-phase components are highly entangled. In a split, the selected outcome annihilates the entire ket on every removed prefix $u$. Every longer string starting with $u$ is therefore zero on this transcript by linearity. For a raw split this happens **before** appending the fresh bit. Save the union $D$ of the removed prefix cylinders on the **first** split only. Later splits can be forgotten. Forced zero bits outside the sampled set are never declared dead merely because they were unsampled.

## 4. Terminal contradiction and the finite game

After ten calls call a surviving phase good if its class is zero or meets $D$. Under exact success all later free refinements have zero forbidden amplitude for this phase by section 2. The trace-preserving free suffix therefore gives the cat with certainty on every good phase. A paired mixture has cat probability at most $1/2$. Indeed choose a sharp Majorana pair incident on a cat endpoint in each pure paired component. Its Hermitian involution $Q$ sends the target subspace $G\otimes\mathcal H_{\rm rest}$ to an orthogonal one. A pair internal to the cat has zero expectation, and a crossing pair changes cat parity. The two subspaces have equal weight on a $Q$ eigenstate. The same bound survives averaging. Thus **strictly more than half good is impossible**, even with adaptive final free reads.

Write $W(r,A,D)$ for the existence of the sufficient contradiction strategy. At depth ten use that strict majority. Define $F(A)=A\times\{0\}$ and $O(A)=A\times\{0,1\}$. For a half $U$ of $A$, let $D_U$ save the cylinders of $A\setminus U$ if $D$ is empty, otherwise retain $D$. At smaller depth require all the following.

1. Both $W(rb,F(A),D)$ for $b=0,1$.
2. At least one $W(rb,O(A),D)$.
3. For every complementary affine pair $U,V$, either $W(r,U,D_U)$ or $W(r,V,D_V)$.
4. For every **ordered** such pair, either $W(r0,O(U),D_U)$ or $W(r1,O(V),D_V)$.

These cover forced calls, open fair calls, free splits and raw splits. Free steps without a split preserve the game state. Use induction along the finite controller, choosing a winning positive-probability child whenever needed. The game recursion terminates since a same-depth transition strictly decreases the phase count. The initial empty state has no split. By sector symmetry it suffices to win both $r=0,A=\{0\}$ and $r=0,A=\{0,1\}$ with $D$ empty.

[check.cpp](check.cpp) and [second.cpp](second.cpp) return **true for both**. The first enumerates cuts by parity on sorted indices. Sorting an affine set numerically gives an affine parametrization by its index bits, since projecting onto the leading pivot positions of a reduced direction basis is bijective and order preserving. The second selects independent ambient coordinates by elimination and enumerates their nonempty XORs. It saves prefix intervals explicitly. Both use a safe acceleration. For mask $m$ containing the bitwise union of $A$, a terminal mask passes when **all** submasks have zero class. Recurse with both forced children and either open child. This implies success for every subset and every $D$ by induction, including split moves. It can also discharge all raw splits if a single open child passes on the full mask. The two programs check the terminal submask condition by different algorithms.

Forgetting the first split makes the first checker return true for the forced opening and false for the open opening. This is a negative control on that strategy. The earlier triple identity and restricted 42 optimum remain intact. The result changes the unrestricted interval by excluding ten. It establishes neither attainability of eleven nor optimality of 42.

[The quantitative extension](ERROR.md) proves a positive gap without assuming exactness in advance.
