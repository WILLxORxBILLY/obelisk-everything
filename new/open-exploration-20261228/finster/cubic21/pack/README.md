# 134 · A robust Clifford obstruction replaces the sparse ball

[Positive grouped rule, 133](../cells/README.md) · [Common Gram lift, 07](../../structure/planes/README.md) · [Inverse selection, 131](../cone/README.md) · [Signed elimination, 132](../stop/README.md) · [Compact price, 72](../../consistency/charge/README.md)

**The new alternative.** On the support of any nonmodel minimizer one of two things happens. Either the entire support partitions into at most sixteen sets of diameter at most $1/2$, or **two supported points** are quantitatively incompatible with the model geometry. Both give finite tests on at most 26 principal shapes at the first level. The first case uses positive weights of arbitrary sizes. The second preserves both probe rows exactly. These tests still stop at a finite level if and only if the sign and two-orbit rigidity conjecture holds. We have not proved that a level passes.

## 1. Why change the sparse test

In [133 (1)](../cells/README.md) take the actual D support with $q_y=1/17$ and probability $16/255$ at each other site. From $K=(40/49)(I-J/16)$ one gets
$$
 c=K(y,q)=-5/1666,\quad I(q)=1/84966,\quad
 \sigma(q)=32512/42483,\quad (I(q)-c)/\sigma(q)=1/254 .
$$
Thus (1) has a false survivor for **every level from 26 through 258**, stopping at 258 for these weights. This is a different artifact from the 270 in 132. Both occur on actual matrix supports, at strictly positive excess. The new rule removes every false candidate confined to the points of a single W or D, including its unpriced witnesses.

## 2. A two-point test that forces small groups

For each compact shape write $z=tI+\sqrt{1-t^2}\,U$ as in [129](../iid/README.md). In particular $t^2\le1/2$. Work with $\tau=\operatorname{tr}/4$ and $\|M\|^2=\tau(M^*M)$. For any pair set
$$
 m=\tau(UV),\qquad A(U,V)=(UV+VU)/2-mI .
$$
Call a pair at distance at least $1/4$ compatible if it passes **all** these strict tests.

* Both squared traces $t^2$ are within $1/100$ of the same label, $1/3$ for W or $2/7$ for D. The intervals are disjoint.
* The cosine m is within $1/2000$ of a member of $\{-1,0\}$ for W or $\{-3/5,1/5\}$ for D.
* The three norms of $A(U,U),A(V,V),A(U,V)$ are each below $3/100000$.

The true distinct model pairs pass by the Clifford relation. The set of incompatible separated pairs is closed. This is a geometric diagnostic on supplied Hermitian matrices. A binary comparison alone is not assumed to measure these numbers.

**Packing theorem.** There are at most sixteen mutually separated, pairwise compatible shapes. Sixteen is attained by D.

Assume seventeen. All labels agree. Write $H=\sum_i U_i\otimes U_i/17$ for the angular second moment operator on the real traceless space, with trace one. For the D label use $f(m)=(m-1/5)(m+3/5)$, with $f(1)=32/25$. Its linear coefficient is positive and its off-diagonal values have magnitude at most $(12/5)/2000$. Thus
$$
 \operatorname{tr}H^2\le 3/25+32/(25\cdot17)+12/(5\cdot2000)
 <.1965 .
$$
For W use $m(m+1)$ giving the smaller upper bound $2/17+3/2000$. In each case the linear term averages to a nonnegative squared mean.

Write the fifteen eigenvalues in descending order. Then $\lambda_5>1/100$ and $\lambda_6>1/1250$. Otherwise apply trace Cauchy to the first four or five, respectively. The tail has at most eleven or ten terms and each is at most the postulated cutoff. The resulting lower bounds $.89^2/4$ and $.992^2/5$ both exceed the displayed upper bound.

Let $V_i$ be unit orthogonal eigenvectors for the first six. Their expansions in the original $U_j$ have coefficient 1-norms at most $1/\sqrt{\lambda_i}$, by Cauchy on the coefficients $\langle V_i,U_j\rangle/(17\lambda_i)$. Bilinearity gives
$$
 \|V_i^2-I\|\le d=.038,\qquad \|(V_iV_j+V_jV_i)/2\|\le e=.011\quad (i\ne j).
$$
Indeed for a distinct pair at most one eigenvalue can be below $.01$. Each $V_i$ has operator norm at most $M=\sqrt{1+2d}$ since the operator norm is at most twice the normalized Hilbert–Schmidt norm.

Here is an explicit stability argument for the Clifford dimension obstruction. Take the 22 words consisting of the identity, six generators and fifteen ordered products $V_iV_j$ with $i<j$. Their complex Gram matrix in normalized trace has rank at most 16. Each diagonal lies between $1-d^2$ and $1+d^2$ by expanding $\tau(V_i^2 V_j^2)$ and using the zero traces of the two errors. Each off-diagonal is $\tau(X)$ for a product of $r\le4$ letters with nonempty odd-multiplicity set. Choose a generator $V_k$ in that set if r is even, outside it if r is odd. In commuting $V_k$ through X, an identical letter incurs no error and every different one contributes a minus sign and an error of norm at most $2e$. The total sign is minus. Therefore
$$
 2|\tau(XV_k^2)|=|\tau((V_k X+X V_k)V_k)|\le 2re M^r,
 \qquad |\tau(X)|\le(d+4e)M^4=:b.
$$
The first bound follows by telescoping, using operator norms on all letters other than the error. The second uses trace Cauchy on $X(I-V_k^2)$. But
$$
 [22(1-d^2)]^2>16[22(1+d^2)^2+22\cdot21 b^2],
$$
contradicting the trace rank bound. This proves the packing claim for arbitrary spectral splits. Only its **cardinality** is claimed sharp. The tolerances are sufficient.

## 3. A replacement positive stopping theorem

For $N\ge26$ keep the compact conditions, c, and the PSD union of [133](../cells/README.md). Use **only** these branches.

1. List two incompatible separated support marks y,z and at most $N-2$ priced sites. Require
$$
 K(y,q)=K(z,q)=c,\qquad 0\le I(q)-c\le \sigma(q)/(N-5).
$$
2. Use [133 (2)](../cells/README.md) with the **same** $k_l(N)$ and arbitrary positive group masses, removing the lower bound $1/17$. Continue to exclude the two uniform model orbits.

**Necessity.** If the original offending support has the indicated pair, apply 127 to its probability preserving mass and both rows. With $n=N-2,d=3$, the observed variance proof of 133 gives the divisor $N-5$. Otherwise a maximal quarter-separated set has at most sixteen elements by §2. Its nearest-center groups have diameter at most $1/2$ and positive masses because the centers are supported and their open eighth-balls lie in their own groups. Apply the conditional construction of 133.

We check the sole quota issue at $N=26,l=16$ without any mass floor. If all $u_j=(80/11)p_j\le1$, Jensen works exactly as before. If one is larger than one, that term costs at most $5-2\sqrt6<.102$ above $1+u_j$ by the AM–GM bound at $m\ge2$. All others cost less than $.175$ extra. Thus the sum is below $16+80/11+.102+15\cdot.175<26$. The uniform sharp example is unchanged.

**Sufficiency and finite stopping.** If the conjecture holds, in either branch along a sequence of survivors with N growing, every listed point approaches the same model support by [133 §3](../cells/README.md). In branch 1 take limits of the two marks. They are still separated, hence are distinct model points and pass all compatibility tests strictly, a contradiction. In branch 2 the proof using 133 (4) is unchanged even for groups of arbitrarily small mass. The constants there are relative to the individual masses. Conversely a failure would supply a survivor at every level by necessity. In either branch one can use the linear cubic penalties in 133 §4, with the same qualifications. Branch 1 forbids the false tests of §1 and 132 on their supports. In branch 2 each group supported on one model is a singleton after merging coincidences, so the permitted scatter vanishes and the only possible nonpositive-price law is the excluded uniform model.

At the initial level **24 priced sites plus two marks**, or **26 priced sites in at most sixteen groups**, suffice for this relaxation. The costs include all cross terms and self terms. At 29 the measured-scatter factor in both branches is at most one tenth. The new test is a finite criterion. It gives neither a bound on the first passing level nor a proof that such a level exists.

[Actual model products](check.py) · [Independent rank and sign calculation](replay.py) · [Tolerance table](margin.csv) · [Scalar formal checks](Clifford.lean) · [Dependencies](lean.log). No binary execution, sampling rule or identification of source follows from this conditional geometry.

[Report 135](../rotate/README.md) gives a new rotated support passing the first branch through level 99,988, and a stronger joint packing test.
