# One actual refusal fixes the reader

[Source computation](orbit.py) · [All certificates and intervals](orbit.json) · [Installed reader](../capture/Rig.md)

## 1. A test on the actual return, independent of a trace budget

Stay at one active address. Work on the real span of the **matched phase pairs**, $n=512$, with $\Omega=\mathbf1/\sqrt n$. The advance $U$ simultaneously shifts both phase labels. This is a specified lift of the installed cyclic advance. Suppose a calibrated blind positive reader certainly accepts $\Omega$, so on this span its acceptance matrix is $E=\Pi_\Omega+K$ with $0\le K\le I-\Pi_\Omega$. Indeed the positive complement kills $\Omega$. Suppose the reader gives the same answer after advancing both copies on **every** input, equivalently $U^TEU=E$ by polarization. Invariance of the old ray alone would say nothing.

**Theorem.** The entire ideal return question is uniquely specified by just one more yes/no requirement. Reject the old preparation with phases marked by the actual four-slide sign $F$. Equivalently, distinguish the old state perfectly from this one marked preparation. This last requirement has no return fraction, entropy or pair-count law in its statement. The calibrated reader and access to this signed input matter.

Write $z=T_F\Omega$. Positivity implies that refusal kills $z$, and invariance kills all $U^jz$. Thus uniqueness is equivalent to the shifts spanning the whole orthogonal complement. If a direction is missing add the projector onto the missing invariant subspace to $\Pi_\Omega$. For several balanced marks take the joint span. With no invariance one must instead test an actual spanning family. In this example any 511 consecutive shifts suffice and fewer independent null vectors cannot certify a general positive effect. On the matched span all 511 shifts then follow from **one** test with invariance. Nothing is asserted on unmatched or unused directions.

Here is a related operational equivalence. If $A$ is a linear success output with $A^TA=E$, the single refusal means the signed sum of that output over positive phases equals the sum over negative phases. The theorem forces **all** success columns to be identical. Even a hidden phase label in that output would spoil the comparison. If the apparatus retains a phase in a rejected branch, the success statement is unchanged.

## 2. The decisive rank calculation

For a balanced binary trace $b_i$ use signs $1-2b_i$. The rank of the shifts is the degree of $X^n-1$ minus the degree of its gcd with the sign polynomial, by the multiplication map on polynomials modulo $X^n-1$. At nontrivial roots the sign polynomial equals $-2\sum b_i X^i$. For a power of two the nontrivial rational factors are $X^m+1$, $m=1,2,4,\ldots,n/2$. They are irreducible by Eisenstein at 2 after translation by one. The squared coefficient norm of the indicator remainder is
$$
 c_m=\sum_{a=0}^{m-1}
 \left(\sum_{i\equiv a\ (2m)} b_i-\sum_{i\equiv a+m\ (2m)} b_i\right)^2 .
$$
Consequently the exact rank is $\sum_{c_m>0}m$. This uses real signed rows. Their rank need not be the binary rank of the orbit.

Regenerate the actual sign bit as $s_i+s_{i+4}+s_{i+6}+s_{i+10}$ modulo two. Its certificate in increasing order of $m$ is
$$
           (400,200,136,8,56,136,120,144,128).
$$
For the $55/64$ site the list is $(256,128,128,32,96,152,136,128,128)$. All nine entries are positive for **each of the 129 installed sites**, including zero correlation. An independent polynomial division modulo 65537 verifies all 129 ranks. Balance supplies the upper bound. The alternating control has rank one. At period four, $++--$ spans two dimensions and misses the alternating direction. This is the first power of two on which a balanced sign can fail.

The result also works before a numerical law for any torsion-free additive success output on signed rows. After all translated signed sums vanish, clear rational denominators to annihilate an integer multiple of every difference of unit inputs. Torsion-freeness cancels the multiple. In contrast, reducing rows modulo two makes all the signs identical. Even the identity map into binary coordinate records followed by quotienting out the all-ones vector kills all the marked rows while distinguishing the individual letters. It kills the old row too. A native XOR test cannot establish the signed conclusion.

## 3. The sharp price of approximate refusal

Let $W_j$ be the real Fourier planes of frequencies $1\le j<n/2$, plus the alternating line at $n/2$. For a cyclically invariant symmetric effect, $K$ acts by a scalar $k_j$ on each. Indeed the complex shift eigenvalues are simple and conjugate eigenvectors have equal real eigenvalues. With $w_j=\|\Pi_{W_j}z\|^2$ and measured false acceptance $\epsilon$,
$$
 \epsilon=\sum_j k_j w_j,\qquad
 \|E-\Pi_\Omega\|\le\min(1,\epsilon/\min_j w_j).
$$
This is optimal for an error allowance. Fill the lightest plane first. For **exact** error above the lightest weight leave that plane full and fill the others proportionately. For any normalized pooled input the return excess is bounded by this operator norm times the ideal rejection fraction. The bound is attained on a worst direction and by mixing it with the old input. This is a sharp real-effect theorem. Restricting to realizable gates may reduce the attainable excess.

For $F$ the lightest plane is 61. Its weight lies between $1754628162169$ and $1754628162170$ in units of $10^{-18}$. Thus false acceptance below two millionths can already allow a whole unseen plane. For the site $G$ the minimum moves to 62 and the inverse weight falls from about 569,921 to 70,473. The [interval proof](orbit.py) starts at $\cos(\pi/2)=0$, uses seven outward-rounded half angles, the cosine recurrence, exact signed autocorrelations and reflection. All comparisons of extrema use disjoint rational endpoints. Plots alone use approximate numbers.

Finally, a clean capture of any balanced sign gives the two rows $(\Omega\pm z)/2$ after separating the tags. The candidate return is **exactly** $(1+\epsilon)/2$. Thus the refusal is also precisely what is tested by saturation on this one captured question. Deriving it by assuming that very ceiling would be circular. A direct discrimination between two signed preparations is an independent experiment. The reversible profile machine may lack signed preparation, a reader blind to the joint advance, or the requirement to separate those inputs. Its lawful constant acceptor already separates certainty from refusal.

**Joint consequence.** In Appendix E's measured model one can request only perfect discrimination between the old input and all unknown translates of its single four-slide mark. One need not demand a projector or prescribe the answer on any other state. The same null-space proof forces the full effect. Even a complex positive effect must kill the complex span of these real rows. Consequently that binary discrimination task alone costs **exactly 255 bits** of schedule entropy on the old input. Perfect discrimination of just one positioned mark without invariance is a different task. For instance, a rank-one projector on the Fourier plane orthogonal to the component of that one mark can be added to the ideal effect while giving both required replies.
