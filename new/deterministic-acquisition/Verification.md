# A single global verification panel with bounded excess

[Results](README.md) · [Rational-line checks](bounded.py) · [Counts](data/bounded.json)

### What is being certified

Suppose the installed response has a fixed tied decomposition into at most $r+k$ terms with columns $w_j$, each used on all three legs. The columns are binary. We have diagonal calibration $C(x,x,z)=x^tz$, hence $WW^t=I$. In the simple odd contributor model they are also distinct, nonzero, and odd. The proof below needs only the tied width and calibration. Work in a proposed orthonormal chart so its product is ordinary coordinatewise multiplication. One scalar answer is observed per call. The test demands equality of the **whole product** to the proposal. It asks no questions of W.

**Theorem 2.** For fixed excess k the deterministic price of verifying a proposed frame against this class with T global substitutions is $\Theta_k(r^2+T)$ for $r\ge4$. A single panel of $O_k(r^2)$ probes has distance $\Omega_k(r^2)$ to every false case. The constant grows rapidly with k. The lower bound follows by including the genuine frames and the [paired verification obstruction](Paired.md), with finitely many small ranks covered by two alternatives. This extends the one-power argument of [Integration 19 `2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3a4cf7c2f9646b407a463aa9e2afb63e1b8ac16f/new/integration/report-19/02-certificate.md) and complements [OBL's clean recursive width test](../noisy-acquisition/source/obl/STRUCTURE.md). Its use of k is a supplied structural restriction.

### A short relation lemma

Use functions $f_i$ over a field of characteristic two, regular except possibly at one place, with distinct nonnegative pole orders there, indexed by the r coordinates. Write $f=(f_i)$ and $f^{[j]}=(f_i^{2^j})$. Define
$$
 M_w=ww^t+\operatorname{diag}(w),\qquad
 R(w)=(f^t M_w f^{[j]})_{j=1}^{k+1}.
$$
These are function-valued signatures over the binary field. We claim that **every binary relation on at most $k+1$ signatures is a relation on the matrices**.

Let $s$ be the sum of the selected columns and $M$ the sum of their matrices. Form H with rows $(f^{[i]})^t$ for $i=0,\ldots,k+1$. A relation gives $HMH^t=0$. The diagonal follows from alternation, all other entries by taking powers of the measured functions. Hence
$$
 H\operatorname{diag}(s)H^t=\sum (Hw)(Hw)^t
$$
has rank at most $k+1$. If s has at least $k+2$ positions the left determinant is nonzero. Cauchy–Binet expands it as the sum of the squares of the maximal minors on those positions. In any such minor the unique term with largest pole order pairs the increasing orders with increasing powers of two, by strict rearrangement. Across subsets the largest comes uniquely from the $k+2$ highest orders. Thus $|s|\le k+1$ and $\operatorname{rank}M\le2(k+1)$.

For completeness, if M has positive rank h, factor it as $A J A^t$ with A a full-column binary basis for its image and J nonsingular alternating. A binary left inverse on A gives the factorization by projecting on both sides. The matrix HA has rank $\min(k+2,h)$ over the function field. Its columns are successive Frobenius powers of binary independent functions. Any singular square leading Moore minor of size a would give a nonzero polynomial $\sum_{i<a}c_i X^{2^i}$ vanishing on the whole binary span of a independent functions, more roots than its degree. But the rows of HA are totally isotropic under J, of dimension at most $h/2$ by nondegeneracy. This is impossible for $0<h\le2(k+1)$. So $M=0$, proving the claim.

### From short relations to product equality

If all measured vector discrepancies vanish as functions, then
$$
 \sum_j w_j\otimes R(w_j)=0.
$$
The subtracted diagonal part is precisely the proposed product by $WW^t=I$. Expand the finitely many functions in any binary basis of their span. Each resulting column of signature coefficients belongs to $\ker W$ of dimension at most k. The signatures therefore span at most k binary dimensions. Pick a basis among them. Each remaining signature is a sum of at most k basis signatures. By the short relation lemma the same dependence holds on the matrices. There is consequently a common binary linear map sending each $R(w_j)$ to $M_{w_j}$. Applying it gives $\sum_j w_j\otimes M_{w_j}=0$, exactly the entire cubic equality. This is the step preventing cancellations in the excess channels. For k zero the proof uses just the cubic powers.

### From functions to priced scalar calls

Here are sufficient design constants. We use the same published tower and basis-computation inputs as [Integration 19](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3a4cf7c2f9646b407a463aa9e2afb63e1b8ac16f/new/integration/report-19/02-certificate.md), specifically [Guruswami and Xing `4.4](https://doi.org/10.1145/3506668) and [Shum et al.](https://ieeexplore.ieee.org/document/945244). These external construction results are inputs to the asymptotic proof. The replay uses only the rational line.

Put $a=2^{k+1}+1$, take a fixed power of two $q>6a+1$, and let $Q=q^e$ be least with $e\ge1,\ Q\ge r$. The Garcia–Stichtenoth tower over the field of $q^2$ elements supplies $(q-1)Q$ evaluation points, a separate rational infinity and genus $g<Q$. Use consecutive orders $2g,\ldots,2g+r-1$ by one-point Riemann–Roch dimension increases, computing an evaluation basis and extracting a new vector at each order. Order zero uses 1 at genus zero. All orders are below $3Q$. A nonzero coordinate function violated at one power is nonzero on more than half the points since its pole degree is below $3aQ$.

At each point and each of the $k+1$ powers expand the two field argument vectors into $b=\log_2(q^2)$ binary component masks. Ask all $b^2$ binary pairs against every row of the public reader code of length $N_r\le32r$, distance at least $N_r/16$. If a vector equality fails over the field then at least one binary pair has a nonzero vector discrepancy, by distributivity. Thus panel length and a safe distance are
$$
 L=(q-1)Q(k+1)b^2 N_r,\qquad D=\lceil(q-1)Q N_r/32\rceil.
$$
Repeat the list $\lceil(2T+1)/D\rceil$ times and accept at most T total disagreements. This is a single deterministic count, with all requests issued separately, including dependent masks. The public evaluation tables, tower bases, binary expansion, code tables, chart change and predicted answers cost polynomial preprocessing for fixed k. No extension-field oracle is used.

At rank six with $k=2$ the rational-line replay takes $f_i=t^i$ over 64 elements, uses all 64 points and the six ordinary readers. The largest pole order of an expression is 45. The run enumerates the full **positive odd menu from the earlier fixture** by its calibrated closure and all simple lists of size at most eight satisfying $WW^t=I$. There are ten such lists, two of them frames. All 20 comparisons against those proposals are checked against the full binary multiplication table. Of 41,472 positions the least nonzero disagreement count is 9,056. Multiplicity compression is an offline counting calculation. It would still cost 41,472 scalar calls to issue the panel. The separate short-relation check ranges over all 32 odd profiles, not just the menu.

### Acquisition, refusal and populations

* For a promised frame, Theorem 1 or an exact finite tree already recovers the object. An independent terminal verification can use the two grids or this panel with $k=0$. It is optional and must be added if requested.
* For the calibrated bounded class, enforce a hard deadline on Theorem 1 at its proved genuine cap and reject a timeout, syntax failure or a nonbasis. Then **always** run Theorem 2 on a candidate before acceptance. One may use $2^{32}(1+\lceil\log_2 r\rceil)(r^2+T+1)$ as a conservative common cap for the default schedule, or use the sharper bounds in the proof with the actual depth and g (at most $2^{32}(1+\mathrm{depth})(r^2+T+1)$ in the low regime and $2^{32}(1+g)(r^2+T+1)$ in the high regime). All real frames finish, and a false product cannot pass. Both stages may each plan against the entire same T. This preserves the acquisition order without asking that the off-promise path behave well.
* For **unrestricted** calibrated symmetric trilinear forms with the unit, subtract the chart product. The defect is alternating on the quotient by u, of dimension $D'=\binom{r-1}3$ in coefficients. A clean path returning a specific basis with refusal of every nonframe must have full linear rank on that space. Any leftover perturbation gives the same path with a different required output. More strongly, on the length-$D'-1$ clean prefix of a genuine frame choose a second calibrated tensor consistent so far. Alternating answers at subsequent disagreements leaves both possible for $2T$ more calls. The lower bound is $D'+2T$ for $D'>0$. Reading a basis attains $D'$ when clean. A single coded three-axis table gives deterministic $O(r^3+T)$ followed by checking a candidate against every entry. One may run the bounded clean splitter on the decoded table with syntax checks and a depth cap, then compare. The paired promise and bounded width differ essentially from this ambient dimension.
* [Papers 07, Moments](https://github.com/WILLxORxBILLY/obelisk-everything/blob/db0d13cc71836c320bbcb49ae11a5304748e7156/new/correspondences/07/Moments.md) gives the sharp excess six for a simple rival to a genuine frame cubic. Thus below six an accepted simple list actually equals the frame. At and above six no universal implication to the roster remains. If duplicates are admitted two equal extra contributions disappear, even with all pooled orders. Positive identification of an unordered product never by itself proves a particular event, physical endpoint, or count. For those distinctions see [the native contract](Native.md).
