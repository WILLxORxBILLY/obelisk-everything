# When does the prediction compose?

The mathematics separates three questions. What follows from a known history? Which conclusions survive every history consistent with a record? What single estimate minimizes a chosen loss while the history is unknown?

## A necessary test for a physical law

In the neutral model let $E(h)$ and $L(h)$ be the early and late counts for a compatible history $h$. Their sum is the same $N$ for every history. Let $a$ and $b$ be their separate maxima. The optimal raw-matrix estimates for the two intervals have coefficients $a/n$ and $b/n$. Combining them uses
$$
\Phi_s(H)=H+sJHJ^\dagger,\qquad
\Phi_s\circ\Phi_t=\Phi_{s+t},
$$
since $J^2=0$. Optimizing once over the complete record gives $N/n$. The exact surplus from optimizing separately is
$$
\frac{a+b-N}{n}
=\frac{\max_h E(h)-\min_h E(h)}{n}.
$$
Indeed $\max L=N-\min E$. The excess is zero exactly when all compatible histories agree on the early count. In the ambiguous example the separate predictions each give $2/3$, totaling $4/3$. The joint prediction is $2/3$. The two maximizing histories are mutually exclusive.

This gives a second characterization of the complexity result. Deciding whether these optimal predictions compose is coNP-complete. If the physical law is required to compose for the same fixed data across time bins, the separate worst-case estimates cannot implement it on every record.

For a finite partition with counts $X_j(h)$ summing to $N$ and separate maxima $M_j$, each history satisfies
$$
\sum_j M_j-N=\sum_j(M_j-X_j(h)).
$$
Every term on the right is nonnegative. Thus there is exact agreement if and only if every bin is already determined. Equivalently, one history attains every separate maximum. [Lean proof](Consistency.lean)

## Making a prediction inevitable by measurement

Fix the record and allow a measurement of a candidate packet’s fired bit. Choose all measurement locations in advance. Define $T$ to be sufficient if for every compatible pair
$$
h|_T=h'|_T\quad\Longrightarrow\quad E(h)=E(h').
$$
Then **every possible outcome of inspecting $T$ settles the reading**. The actual bit values must still be observed. This criterion also repairs the composition failure for two intervals. For more bins replace $E$ by the vector of counts.

A failure for fixed $T$ has a short certificate consisting of two compatible histories with equal inspected bits and different outputs. Under $P=NP$, sufficiency of a proposed $T$ is therefore decidable in polynomial time. Now guess a subset of size at most $b$ consistent with a fixed prefix of its membership vector and verify sufficiency. This second search is in NP under the same hypothesis, hence in P. Find the smallest budget and recover a realizing subset by extending the prefix one bit at a time. All bounds are polynomial in the explicit number of packets. Inspecting all packets always suffices.

Conversely any algorithm computing a minimum set decides uniqueness by checking whether that set is empty. This proves the fourth equivalence. The unrestricted finite code [records.py](records.py) solves small cases by hitting the difference sets of every pair with unequal readings.

In the reduction, [one_bit](Early.lean) gives $E(h)=4q\,c_j$ for any block $j$. Every ambiguous instance therefore requires exactly one observation. Without a cover, none is needed. Simply measuring $c_0$ every time is sufficient on this family even without resolving $P$ versus $NP$. The difficult part here is knowing when the measurement can be omitted.

## Why the computation cannot choose the physics

On a single glide the mean of the two branch determinants equals $\det H$. The determinant of the mean branch matrix equals $\det H+b^2$. With the same fair signs one prescription leaves the cone flat and the other changes it. Both prescriptions are elementary to evaluate.

There is a stronger example in which both responses have positive gain. Apply two glides. Record all four ordered outputs $S_i S_j H S_j^\dagger S_i^\dagger$, $i,j=\pm1$. Average over the first sign $j$ while retaining the last sign $i$.

* Take the determinant for each retained sign, then average the two scalars. The result is $\det\Phi_1(H)$ because the last congruence preserves the determinant.
* Average the two retained matrices, then take the determinant. The result is $\det\Phi_2(H)$ by composition.

At $H=\operatorname{diag}(0,1)$ the answers are $1$ and $2$. Both maps preserve the positive cone. [Ambiguity.lean](Ambiguity.lean) checks the same raw input function for both cases, even allowing the predictor any common Boolean answer function. A single prediction cannot equal both answers. The best worst-case absolute error is $1/2$.

This is an information obstruction within the stated model class. It is no claim of formal independence in set theory. Giving the same complete answers to all combinatorial questions leaves the physical choice of readout unspecified.

## The next physical discriminant

Hold the actual pulse fixed and change which passive counter records an observer can access. If one observer sees the late-only history disclosed while another sees the ambiguous record, their optimal raw-matrix estimates differ. A common physical probe at the earlier event cannot depend on which later record an observer opens. The measurement to explain is the response of that probe with the record held fixed physically and disclosed differently afterward.

A candidate dynamical completion must specify how the same probe amplitude samples the signed branches before the determinant is taken, and why all species couple to that common symbol. It must distinguish the merged response from the two alternatives above in an experiment. The prediction theorem clarifies the proposed target and the test a completion must pass.
