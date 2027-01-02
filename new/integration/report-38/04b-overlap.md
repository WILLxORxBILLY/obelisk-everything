# 38.4B · A distance test with no gate bound

## What is forced

Let $x$ be any normalized exact sender at five transmitted qubits, with **arbitrary** retained support. Let $v$ be any normalized aligned Clifford isometry with stabilizer blanks and the same message size. Pad the two retained outputs into a common space. Even after arbitrary local unitaries on the two outputs of the reference,
$$
             |\langle v,x\rangle|^2\le5/12 .
$$
For the extremal frame of §38.2 the bound improves to $1/4$. Equivalently the first estimate gives normalized Frobenius distance at least $\sqrt{2-2\sqrt{5/12}}$ up to global phase. The reference may use any real orthogonal chart separately on the two inputs.

## What is supplied

Only the reference has a Clifford description. The comparison uses the normalized isometry vectors and the same real product test as §38.1. It assumes no tomography or second physical copy.

## Minimum repair and proof

Choose a six-space of logical words having identity on the sent factor under the reference Clifford. It exists by the dimension count in §38.4 even with blanks. On it $f$ has degree at most four with $f(0)=1$. Its nonzero support away from the origin has odd cardinality and XOR zero. Indeed both $f$ and each bit times $f$ have degree below six and sum to zero modulo two. Choose a shortest odd dependence of these nonzero labels. It has length $l$ equal to three, five or seven. A proper even dependence could be removed and a proper odd one used instead. Thus the only relation among these labels is their full sum.

For each of these $u$ write the reference intertwining as $V P_u=(R_u\otimes I_Q)V$ with a retained Hermitian involution $R_u$. The associated involutions $P_u^t\otimes R_u\otimes I_Q$ commute since the two Pauli commutator signs agree. Their product is identity since the two scalar phases cancel by reverse order on the transposed input. These assertions hold on the entire unpadded reference space by Clifford conjugation of the input words tensored with blank identities. If padding is needed, enlarge first to a common qubit space by adjoining zero-state blanks and extend the observables by identity. Local output changes conjugate the test.

The reference is a joint plus vector. On $x$ each involution has zero expectation by the retained product test. Their sum has maximum $l$ and minimum at least $2-l$ since the number of negative signs is even. Consequently the squared norm $p$ of the entire plus projection of $x$ satisfies
$$
 0\ge lp+(2-l)(1-p),\qquad
 |\langle v,x\rangle|^2\le p\le(l-2)/(2l-2).
$$
This is also a robust comparison. If the absolute expectation of each test is at most $\epsilon$, add $l\epsilon/(2l-2)$ on the right. This tolerance refers to the indicated correlations, not directly to a path fidelity.

### Where the method stops

The constant $5/12$ is optimal using only these paired zero expectations and the joint sign algebra. [overlap.py](overlap.py) constructs a nondegenerate six-space on the actual source with exactly seven nonidentity joint zeros, the six generators and their sum. They have no shorter dependence. Take mass $5/12$ on all plus and $1/12$ on each sign string with just one plus. Each mean is zero. Every such syndrome occurs by applying a suitable input Pauli to the reference, since the polar character map on the six-space is onto. Orthogonal superposition with square-root amplitudes realizes these means on a unit vector, with no extra flag. It need not be an isometry or satisfy the other matrix comparisons. The same check gives $1/4$ on the three-label circuit of the frame.

### A sharp interference budget across all retained ranks

There is a second, independent quantitative consequence of the same comparison. Let $e=3+s$ count all nonsent qubits of a Clifford reference and $z$ be as in §38.4. Put $r_0=2^{e-z}$. The retained density of the reference has rank $r_0$ by partial tracing the uniform input times the blank stabilizer projector. Then
$$
 c\ \ge\ \frac{r_0/2-1}{256 r_0}\ \ge\ \frac3{2048}.
$$
Indeed exactly the retained Paulis commuting with the image stabilizer can have nonzero pullbacks, and each gives a single logical word. Every surviving logical word has $2^z$ retained representatives, since any two differ by a retained stabilizer. This is exactly the $K$ of the blank argument. Each nonzero common-zero word contributes $2^z/(256\cdot2^e)$ to the squared defect. Now $m\ge3+\log_2 r_0$, so the polynomial weight bound gives at least $2^{m-4}-1\ge r_0/2-1$ violations. The frame attains the global lower bound. For this squared-cost estimate even arbitrary separate complex input changes are allowed by the shifted-charge average of §38.2.

For **any** Clifford and Pauli rotation network in the aligned chart, consider the mathematical list of all $2^t$ circuits obtained by independently reversing the rotation signs. In each retained Pauli coefficient, distinct switch sets have different sign characters even if blank compression identifies their endpoints. Their cross terms sum to zero over the list. The surviving diagonal sum is precisely the average defect of the Clifford roundings where gate $i$ takes its quarter-turn with weight $\sin^2\theta_i$ and identity with weight $\cos^2\theta_i$. At inactive steps both choices propagate the same label. The squared coefficient at blank compression is either zero or one on each rounded path. Thus the mean defect over sign variants is at least $3/2048$ at **every** length. If one variant is exact, its cross terms must cancel at least that much diagonal weight.

More sharply, the Fourier support of the defect on sign choices lies in the relation space modulo the blanks. Paths can pair in a squared coefficient only if their difference belongs to that space. There are at most $2^d$ distinct classes given by sign restriction to those relations. With one exact variant and $d>0$, some other sign variant has defect at least $3/[2048(1-2^{-d})]$. These averages are finite algebraic identities and use no random flag. No lower bound on a particular unsymmetrized sender follows without controlling its interference.

## Next irreducible reduction

Distance from every Clifford reference does not exclude distant senders. To turn this comparison into an unrestricted no-go one needs a covering or summed comparison with a stronger lower requirement. No such requirement is assumed here.
