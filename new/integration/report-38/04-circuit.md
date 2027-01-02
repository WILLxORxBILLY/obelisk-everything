# 38.4 · Eight non-Clifford rotations still cannot send five qubits

## What is forced

**Theorem.** In the real chart of §38.1, a five-qubit solution implemented by Cliffords, any pure stabilizer blanks and individual Pauli rotations needs **at least nine non-Clifford rotations**. All real angles are allowed. This covers every retained rank, including senders with an enlarged environment and unused levels. For nonsquare support the lower bound is **ten**. The previous uniform lower bound was seven. The step through seven below is analytic. The exclusion of eight uses an exhaustive finite proof.

This is a cost theorem for actual implementations. It does not follow from the negative spectral trials. It gives no upper bound on the number of rotations that an unrestricted sender might need.

## What is supplied

Count rotations of the form $\exp(i\theta P/2)$ for a Hermitian Pauli word $P$ in the aligned coordinates. Each Clifford is free in this count, but the five sent qubits are the **entire** message. All other outputs are retained, including any environment. A change from the given experiment to these coordinates is the mathematical reduction of Report 34. We grant no implementation an uncharged non-Clifford basis change in this circuit model.

We use [§34.3](../report-34/03-price.md). At this message size two independent readable labels are impossible. Also, on **any** retained Pauli pullback the coefficient at a nonzero logical label $v$ must vanish if
$$
 f(v)=(1+q_A(v))(1+q_B(v))=1
$$
in binary arithmetic. This is the real product condition. A label is an address in the sixteen-bit input Pauli space. It is never supplied to a sender.

## Minimum repair and proof

### Blanks cannot help at these lengths

Suppose a shortest solution has $t\le8$. Move all Cliffords to the output by conjugation. Put $s$ blank qubits in standard stabilizer form with stabilizer label space $Z$ of dimension $s$. For the Clifford alone take all logical labels tensored with arbitrary members of $Z$ whose output labels have zero sent component. This space has dimension at least $16+s-10$. If precisely $z$ independent blank stabilizers have zero sent component, the projected logical space $K$ has dimension $m\ge6+s-z$. Choose a linear section back to these lifts.

Let $R$ be the rank of all axes modulo $Z$, and $d=t-R$. The [two direction counts of §33.3](../report-33/03-horizons.md) apply also to this section. Commutation with the axes has rank at most $R$ since every lift commutes with $Z$. All commuting lifts yield readable labels. Thus $R\ge m-1$. Back-propagate the retained observable of each lift through the rotations. The direct branch survives with nonzero coefficient unless canceled, since Clifford angles were removed. A returning switch set must be a relation modulo $Z$. In echelon order the first switch belongs to one of $d$ possible pivot positions. Restrict the initial lift to commute with those $d$ axes. On this space only the direct path can contribute to the original label. Hence $f$ isolates zero there. The degree of $f$ is at most four, so $d\ge m-4$.

Consequently $t\ge2m-5$, which forces $m=6$ and $z=s$. This argument works for **every** rounding of each rotation to either identity or its Clifford quarter-turn. Indeed factor out the chosen rounding, subtract its angle and move the Clifford to the output. The residual still has $t$ non-Clifford rotations. Thus every rounded circuit sends the whole blank stabilizer into the remainder.

If an axis anticommutes with a blank stabilizer, compare two roundings changing only that axis, leaving all earlier gates in forward order at identity. The two final blank labels differ by the axis propagated by the later rounded gates and the final Clifford. Hence that propagated axis is retained-only for every later rounding. Its propagation through the actual later rotations is a linear combination of just such Pauli labels. At an anticommuting step one can stay or switch, and both choices occur as roundings. We can push this gate to the output as a retained-only unitary and delete it, preserving the test. This contradicts minimality.

All rotations therefore preserve the blank code. Restrict them to the logical space, deleting scalar gates. The final Clifford identifies this code with a full five-qubit message and a three-qubit remainder after a local retained Clifford standardizes its $s$ stabilizers. On the code the identification is Clifford by its action on the logical Pauli basis. In particular a nonsquare support has already been excluded at these lengths. Work henceforth on the eight logical qubits. The Clifford-only retained space $K$ is a nondegenerate six-space.

### Nonsquare supports need ten

The blank argument gives a stronger conclusion on its own. At any length take a shortest implementation of a given nonsquare solution up to local output isometries. Here nonsquare means actual retained rank greater than eight. If every rounding preserved every blank on the retained side, the same deletion and restriction would yield a square support, impossible since the deletion was a local retained unitary. Thus some rounding has $z<s$ and $m\ge7$. Use the decomposition relative to this rounding. Now [§34.3](../report-34/03-price.md) forbids even **one** readable logical Pauli since that would force a square sender at this price. Hence $R\ge m$ and $d\ge m-4$. It follows that
$$
 t\ge 2m-4\ge10.
$$
More generally a rounding with $s-z=b>0$ in such a reduced implementation forces $t\ge8+2b$. The argument does not charge a new basis flag for choosing a rounding. It is a proof about different factorizations of one fixed circuit.

### One more dimension from signs

Number axes in **backward** order. For a label $u\in K$ and a switch vector $b$, its path ends at $u+\sum b_i a_i$. It can switch only at an anticommuting step. In every activated step the magnitudes are cosine for stay and sine for switch. Initially reduce all angles to $0<|\theta|\le\pi/4$ by absorbing Clifford rotations, and absorb signs into the axes. With left multiplication by $G_i=\pm iP_{a_i}$ on a switch, the word is $G(b)=G_t^{b_t}\cdots G_1^{b_1}$ times the initial observable. Write $D_0$ for the space of relations among the axes. For $c\in D_0$, $G(c)$ is a scalar. Its square sign is linear on $D_0$, since word multiplication differs from binary addition by a real sign. The relations with real scalar form a subspace $D_+$ of dimension $d_+$. Two valid paths to the same address differ by a member of $D_+$ since each path gives a Hermitian word.

**Pivot lemma.** If $d_+>0$, a linear graph of uncanceled addresses exists over a subspace of dimension at least $m-d_++1$. In echelon order forbid activation of the first $d_+-1$ pivot axes on the initial label, imposing just those linear commutator equations. Compare the direct path and the path switching only at the last pivot when activated. The only possible competing difference for either is the unique relation $c$ with that last pivot first. Indeed an earlier first difference cannot switch. If $G(c)=+1$, keep the direct path. If $G(c)=-1$, select the single switch whenever active. The competitor then **agrees** in sign. Deleting the first factor applied in $G(c)$ leaves the scalar times its inverse, and $G_i^{-1}=-G_i$. If inactive there is no competitor. The selected endpoint map is identity or a fixed F18-form polar transvection, hence linear and injective. When $d_+=0$ the direct graph works everywhere.

On that graph $f$ must isolate zero. So $d_+\ge3$ for $m=6$. This excludes seven, and leaves only
$$
 t=8,\qquad R=5,\qquad d=d_+=3 .
$$

### The last eight-gate test

Commutation on $K$ with the five-space of axes must have rank five by the two-label theorem. Parametrize $u\in K$ by all characters $y$ of that space and one kernel bit $t_0$. Write $Hh$ for the logical label with axis coordinates $h$. No disjointness of the axis space and $K$ is assumed. Define
$$
 g(y,h)= f(u(y,0)+Hh)+f(u(y,1)+Hh).
$$
This has degree at most three by differencing. Its value at $(0,0)$ is one since the nonzero kernel label is readable. For $y\ne0$, a surviving coefficient at displacement $h$ forces $g(y,h)=0$. Indeed the same paths and relative phases work on both lifts. Neither endpoint is identity since Pauli transvections preserve nonzero labels. This is the critical joint comparison. A cubic has only 176 monomials on ten bits. If the evaluation row at zero is in the binary span of required zero rows, the case is impossible.

Take the first five independent axes in order of appearance as basis. Enumerate every ordered list of eight nonzero five-bit columns of rank five in this convention, and every alternating polar matrix $\Omega$ on that basis. Degenerate forms are included. Repeated axes with only commuting intervening axes merge. All other tests use the following exact rules.

1. Put $M_{ij}=B(a_i,a_j)$ for $j<i$ and zero otherwise. The active mask of a path is $w_i=y(a_i)+(Mb)_i$. Validity is $\operatorname{supp} b\subseteq\operatorname{supp}w$. For a relation $c$ write $m(c)=c+Mc$. Interchanging Pauli factors and using $G_i^2=-I$ gives
$$
 G(b)G(c)=(-1)^{b\cdot m(c)}G(b+c).
$$
The upper and lower triangular sums agree here because $c$ is a relation. If $c\cdot m(c)=1$ the pivot lemma applies. Otherwise specify the signs of $G$ on a basis of the three relations in all eight ways, extending by this multiplication rule. There is no independent choice of a phase per path.
2. A valid path with no opposite-sign competitor certifies a zero of $g$ at nonzero $y$. For speed first look for such paths along a linear graph over four character coordinates, taking no switch or one specified switch if active. A cubic cannot isolate zero on four bits. Otherwise do binary elimination on the certified rows.
3. In the initial angle convention a further comparison is available. For reference path $b$ and competitor $b+c$, only use the bound when $b$ and $c$ are disjoint. A new switch instead of an active stay costs a ratio at most one. A new switch instead of inactivity costs at most $1/\sqrt2$. An active stay lost to inactivity can gain at most $\sqrt2$. Thus the ratio is at most $2^{-j/2}$ for
$$
 j=|\operatorname{supp} c\setminus\operatorname{supp} w|
   -|\operatorname{supp} w\cap\operatorname{supp}m(c)\setminus\operatorname{supp} c|.
$$
If every opposing path fits this test and the upper bounds sum to less than one, certify survival. The replay rounds **up** in ten-thousandths.
4. Whenever a row is forced to value one by the zero rows and origin, its coefficient must vanish. If just two paths remain they have equal magnitudes and opposite signs. Their ratio is a monomial in the eight sines and cosines, with an integral exponent difference vector. Cancel opposite pairs of this same ratio or its reciprocal in every other row. Remaining nonempty one-sign rows survive. Repeat until contradiction or no progress. The procedure only deletes exact zero sums.

### Why a different ordering closes the test

The [census](data/circuit.json) starts with 79,387,648 list and polar pairs. After merging and the pivot test, 11,301,524 pairs require sign tests. At the first inconclusive sign, retain the **whole** pair. Of 90,411,136 sign cases actually inspected, 6,357,570 reached the general cubic test. Only 80,200 needed further comparisons. The magnitude test excluded 73,510 and paired cancellation excluded 5,226. Exactly 1,464 pairs remained.

* In 960, an axis independent of the other seven can commute to an end. Delete it. At the first backward step a fixed initial label gives a common nonzero stay factor. At the last step a fixed endpoint gives a common nonzero stay factor. No switched amplitude can reach a stay endpoint by independence. Every coefficient surviving after deletion therefore survived before, contradicting minimality.
* In each remaining list two equal axes can be brought next to a single intervening anticommuting axis, giving $A,B,A$. Replace this triple by three rotations on any ordered orthogonal Euler axes of the same Pauli qubit, allowing the third axis to repeat the first or be the third distinct direction. These are $A,B,A+B$ in label notation. To see coverage on the rotation group, move the third axis to its desired image by the middle and first rotations. The middle rotation adjusts the dot product with the first axis through the whole interval, then the first sets the azimuth. The residual fixes the third axis. The double cover changes at most a global phase. A Clifford angle anywhere would shorten the circuit. Otherwise shift by multiples of $\pi$ to make cosines positive, absorbing any Pauli factors into signs and the final Clifford without changing labels.
* For each of the 504 lists, **at least one** of the twelve alternative lists fails for every phase, using no small-angle inequality on the replacement. Of 6,048 tests, 3,024 alternatives are inconclusive. Picking a single conventional Euler order would be unsafe. [paths.py](paths.py) independently multiplies five-qubit Pauli words and checks all eight phases on every distinct chosen replacement. In fact the one-sign cubic test suffices on these replacements.

This exhausts the assumed shortest circuit. The [enumerator](circuit.cpp) and [second pass](sieve.py) require no angle grid or tolerance. The sole search over real parameters was eliminated by the sign comparisons, norm bounds and Euler coverage.

## Next irreducible reduction

Longer lists can have more than three independent returning directions. A cubic passing the comparisons need not factor as a derivative of the two F8 charge tests. Even such a factorization would still need a common set of amplitudes. The rotation bound cannot be applied to a general tensor by declaring its synthesis cheap.
