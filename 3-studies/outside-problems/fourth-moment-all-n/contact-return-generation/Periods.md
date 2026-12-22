# When one changed reply suffices

[Overview](README.md) · [Construction](Proof.md) · [Exact catalogue](profiles.json) · [Checker](orbit.py)

## Hypotheses and the arithmetic

Let $p=2n+1\ge3$ be an odd period of $A_j=T^j A T^{-j}$. Require $A_{j+p}=A_j$ as operators. Suppose each pair either commutes or anticommutes with a **scalar sign**, the same over the entire space. Write

$$A_i A_j=(-1)^{b_{j-i}}A_j A_i,\qquad b_0=0,\quad b_{-j}=b_j,\qquad C_{ij}=b_{j-i}.$$

Arithmetic on the mask and its circulant matrix is binary. There are $2^n$ profiles of allowed lags. Let $r=\operatorname{rank} C$. The unital algebra generated **by the translated readings** has exactly $r/2$ modes in the capacity sense of [the theorem](Proof.md). The switch algebra could be larger.

For a subset mask $v$ the ordered product $W(v)$, rephased by $i$ when its square is $-I$, is a Hermitian involution. The commutation exponent of two words is $v^TCw$. Split off paired vectors of pairing one by subtracting their pairings from the remaining vectors until the radical is reached. Each pair supplies anticommuting signs and commutes with every other pair. Their tensor algebra is $M_{2^{r/2}}$, by the matrix-unit argument. The remaining radical signs are central. Diagonalize them simultaneously. On every nonzero joint sector the image of the simple matrix algebra is faithful, with no further generators there. This proves exactness even with representation multiplicities.

**Period selection.** If $p$ is prime and the powers of two together with negation cover all the nonzero residues, *every nonzero profile* has $r=p-1$. To see this, diagonalize cyclic shift over a splitting field of $x^p-1$ in characteristic two. The roots are distinct since $p$ is odd. The eigenvalue at a root $z$ is $\sum b_j z^j$. A zero at a nonidentity root persists under squaring and inversion, hence at all nonidentity roots. The identity is already a zero by symmetry. A polynomial of degree below $p$ then vanishes identically. Thus a single observed anticommutation certifies the full capacity under these hypotheses. The exact finite checker uses independent binary row elimination.

* At 11, doubling reaches representatives $1,2,4,3,5$ up to sign. All **31** nonzero profiles give rank 10.
* At 19, the representatives are $1,2,4,8,3,6,7,5,9$. All **511** give rank 18.
* At 17, **30** nonzero profiles give rank 8 and **225** give rank 16. The lags $1,2,3,5$ give rank 8. The odd-period hypothesis alone does not suffice.

The positive observation certifies existence. Locating a nonzero lag in the worst case takes $n$ individual comparisons, even adaptively, since the all-zero transcript must rule out every singleton. The same lower bound holds for accepting one prescribed profile against all one-bit changes. These are literal query counts with the signed promise. A read of $A$, application of $A_k$, and reread of $A$ reveals the bit deterministically. Checking the promise from untrusted devices is a separate problem, addressed for the delayed target by [trace tests](Noise.md).

## Compiling one new measured sign

There is a translation-preserving way to recover the delayed sign pattern from **any** full-rank odd profile. Identify masks with polynomials modulo $x^p-1$. Let $D=x^n+x^{-n}$. A symmetric mask $f$ supported off zero gives the profile of its translated words as

$$b f(x)f(x^{-1})=b f(x)^2.$$

On the $n$-dimensional space of symmetric masks with zero central entry, squaring is the permutation of positions $j\mapsto2j$. Multiplication by $b$ maps this space into itself because the zero entry cancels in pairs. It has no kernel here at full rank, since the only nonzero kernel vector of $C$ is the all-ones mask. Consequently **there is a unique symmetric, zero-centred mask solving $b f^2=D$**. Conversely a solution requires full rank, because $D$ has rank $p-1$ (its kernel is constant along step $2n$ modulo $p$). This proof works even for composite odd periods.

Set $C_0=W(f)$ with the Hermitian phase convention above, $C_j=T^j C_0 T^{-j}$. These signs meet the construction of [section 4](Proof.md), so multiplication and phases give the grading and Clifford words. Measuring $C_0$ once as an available *type of instrument*, reusable under transport, supplies all the binary tests for the $n$-outcome-bit feedback reset. The Hermitian phase is a factor $i$ only for a word with an odd number of crossing pairs in its product. Multiplying an observable by $i$ to make it Hermitian specifies a real ±1 measurement after that choice. A log of measurements of the individual letters cannot in general implement its Lüders instrument.

## What is genuinely needed for preparation?

Fix the raw menu to the Lüders measurements of the charged signs $A_j$, conjugations by those signs and the two switches that permute them up to sign, arbitrary classical feedback, and no irreversibly refreshed ancillary system. The output required is a pure state in the irreducible $2^n$-dimensional representation, or a fixed sector of relative rank $2^{-n}$ in the full-rank representation. Use the maximally mixed input for lower bounds.

**Criterion at the information limit.** At a full-rank prime period, the $n$-read lower bound is attained with the raw menu exactly for a single nonzero lag up to sign. Indeed, after measurements of independent commuting signs a branch is the normalized projection onto their chosen joint eigenspace. A new measurement anticommuting with one of them cannot lower rank. Its compression there is $I/2$ for either outcome, so each outcome acts injectively on that branch. A dependent sign also cannot help. To reach the required rank in $n$ steps every step must halve rank. More explicitly, along a depth-$n$ successful binary protocol all $2^n$ leaf maps must have rank $d/2^n$ by completeness, and every subtree root must have rank equal to the sum of the leaf ranks below it, since any strict rank loss in this sum would propagate to the root. Hence a commuting set of $n$ raw signs is necessary after transporting the earlier choices through the word unitaries. No proper nonempty subset of the $p$ signs is dependent modulo scalars by full rank.

Take any forbidden difference $a$. It forms a single $p$-cycle since $p$ is prime. An independent set of $n$ positions has cyclic gaps at least two, summing to $2n+1$. All but one gap are two and one is three. Its nonzero differences therefore exhaust every residue except $\pm a$ (use the run of $n-1$ consecutive two-gaps in both directions). Any second forbidden lag makes the set impossible. Conversely reindex with a step sending $n$ to $a$ modulo $p$. The delayed construction applies, using powers of the original step.

**Sharp worst-case repair.** For the complete anticommutation graph every pair of distinct raw signs anticommutes. Starting from the uniform state the conditional state after any nonempty history is proportional to a single outcome projector. This follows from the half sandwich at each change of test, and is preserved by the allowed unitaries. No adaptive length or postselection reaches the target for $n>1$. One additional measured word type always suffices by the polynomial construction, and here zero fails. In the two cases of interest the extra word can be chosen as $i A_3 A_8$ at period 11 and $i A_5 A_{14}$ at period 19. The worst-case count is **one new instrument type**, not one total measurement. This count would change if coherent controlled words, fresh ancillary bits or switch measurements were granted separately.

## Inhabitants and collisions

Every profile is realizable on a common finite space. Take the signed word algebra with basis indexed by the $2^p$ masks, identifying a word with the product of its letters in increasing order. Multiplication adds masks by XOR and contributes the crossing sign from out-of-order pairs. Associativity follows from bilinearity. The left regular action gives Hermitian signed permutation involutions. The signed reversals $A_j\mapsto -A_{c-j}$ for $c=0,1$ preserve the relations. On the word basis they are signed permutations and involutions. Viewed as unitaries they conjugate left multiplication as prescribed. Their product steps the orbit. Thus even the all-zero and single-lag profiles are realized with identical carrier dimension and isolated contact charts. For the all-zero case one can also use $A_j=I$ tensored with a common nontrivial balanced sign on a separate binary factor, and identical switches. In the complete and single-lag examples the ordered volume is scalar in an irreducible block. For the complete graph at $p=11,19$, reversal has the requisite sign because $\binom p2$ is odd, so the switches act within such a block.

**Dropping the scalar-sign assumption.** On one qubit use the Bloch vector
$v_j=(\sqrt{1-h^2}\cos(2\pi j/p),\sqrt{1-h^2}\sin(2\pi j/p),h)$
with $h^2=-\cos(2\pi n/p)/(1-\cos(2\pi n/p))$. Put $A_j=v_j\cdot\sigma$. The dot product at lag $n$ vanishes, so that single test passes. A half-turn about the horizontal axis of angle $\pi c/p+\pi/2$ takes $v_j$ to $-v_{c-j}$. The corresponding Pauli signs are two legitimate switches, with charges at indices $0,n+1$. They generate period $p$ by their product. For $n\ge2$ lag one has dot product strictly between zero and one. This model has only a two-dimensional carrier. Tensoring spectators to equalize dimensions leaves its generated operator algebra unchanged. Thus the last comparison and isolated contact tables by themselves cannot certify the factor.
