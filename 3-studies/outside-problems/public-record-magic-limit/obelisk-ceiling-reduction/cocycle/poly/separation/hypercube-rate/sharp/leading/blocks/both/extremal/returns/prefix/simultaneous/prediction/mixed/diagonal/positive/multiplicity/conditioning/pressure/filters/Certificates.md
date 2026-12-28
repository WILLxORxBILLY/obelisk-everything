# Full-space signed return certificates at five directions

The signing is flat throughout. The operator is the raw integer $K$ from [the barrier proof](Barrier.md). No assertion of optimality among signings is needed.

## 1. All ordered returns through length 80

[returns5.py](returns5.py) uses the [inherited orbit representatives](../../../Certificates.md) on all 65,536 basis strings. The affine cube symmetry has 151 orbits, and $K$ commutes with the action. For each representative $x$ compute $K^j e_x$ exactly and multiply its diagonal entry by the orbit size. This is a full trace. Restricting to orbit-constant functions instead would lose most multiplicities.

The sparse matrix has absolute row sums at most 80. The vectors are stored in balanced radix $2^{55}$ with a signed top limb. Each sparse product, carry addition, half-radix adjustment and subtraction is within int64 range because $(80+2)2^{55}<2^{63}$. All final limb sums are Python integers. Each even trace also lies within the [inherited fixed-point bounds](../Certificates.md), using the rational norm upper bound 28 in the crude error allowance. Odd traces vanish by parity. [Integer traces](exact5.json) · [Receipt](returns5.txt)

[losses.py](losses.py) counts the unsigned words by summing the sign-polynomial moments from §4 of the barrier proof. For each of $2^{16}$ site strings take the 16 signed star sums, group by the sorted absolute values and convolve both signs of each entry. The resulting histogram has total $2^{32}$. Comparing with the exact trace measures Pauli ordering alone. At length 80 the ratio is $4.8444863\cdot10^{32}$.

For raw cutoff $27.055$, the extremal global step majorant of degree 30 is a kernel square. Write it as $f(x)=\sum c_jx^j$. Its three evaluations, rounded here, are
$$
 \sum |c_j|U_j=2.4205618\cdot10^{14},\qquad
 \sum |c_j|\operatorname{Tr}K^j=2.2871514\cdot10^7,\qquad
 \operatorname{Tr}f(K)=2.9735920402 .
$$
The checker uses exact fractions for all three. The optimal degree-28 trace is $3.10073748\ldots$. Odd degree cannot improve the global-majorant problem. Thus 30 is the exact first degree that proves at most two levels at this cutoff by a single such trace and integer rounding.

## 2. Numerical proposals, integer decisions

[quadrature.py](quadrature.py) builds the orthogonal polynomials over the rationals and verifies orthogonality and positive squared norms. See [the interpolation proof](Quadrature.md). Float eigenvalues and high-precision Newton steps only propose brackets. After clearing denominators, signs at $(n\pm2)/2^{300}$ are tested by integer Horner evaluation. Exactly $d+1$ disjoint sign changes exhaust the roots. The designated node is located by exact comparison to the supplied rational cutoff. To enclose $F'$ and $p_d$ at a node, use the integer center value and bound the variation by radius times the absolute-coefficient derivative at the largest absolute endpoint. The product interval is positive. Each quadrature weight is enclosed on a $10^{-24}$ grid. Both integer decisions use the outward sides. The JSON data are display values. [Results for 13 cutoffs](quadrature.txt)

For example, at raw cutoff 26.8 the degree-48 upper trace is above four, the degree-50 trace is below four, and the lower trace first exceeds two at degree 76. At 26.65 the corresponding first upper degree is 40 and the two-sided certificate first succeeds at degree 72. The threshold position relative to individual nodes matters.

## 3. Sector-resolved moments

Let $G=V\rtimes S_5$ with $V$ the 16 even translations of the five-cube. The group acts by permuting sites and hence basis strings. The [character calculation](representation.py) checks every incidence map. Translation characters are indexed by subsets $W$ of the five coordinates modulo complementation, with unique representative of size $0,1,2$. On the $W$ character space the stabilizer $S_W\times S_{W^c}$ acts and commutes with $K$. Other members of that orbit yield equivalent restrictions.

For each choice of size $s$ and irreducible stabilizer character $\chi$, put
$$
 b(t,p)=\sum_{|W|=s,\ pW=W}(-1)^{W\cdot t}\chi(p|_W,p|_{W^c}).
$$
The trace on a **single multiplicity space** is
$$
 T_j^{(s,\chi)}=\frac1{1920}\sum_{(t,p)\in G} b(t,p)\operatorname{Tr}(U_{t,p}K^j).
$$
Indeed translation averaging projects onto the character. For a fixed $W$, averaging the stabilizer with its character computes the multiplicity trace by character orthogonality. The orbit size cancels the stabilizer index. Each copy must be restored with factor $\binom5s\chi(1)$. Equivalently, on each eigenspace decompose under translations, and count intertwiners from the stabilizer representation by taking the trace of the averaging projector on the Hom space. This proves integrality and positivity of the spectral weights.

For clarity, the characters in the code come from the trivial, sign, standard (permutation minus trivial), sign twists, the exterior square of standard, and the symmetric square after removing trivial and standard. The last two traces are $(l^2\mp l_2)/2$ with $l,l_2$ the standard character at $p,p^2$. The code uses the appropriate distinct list in each size. The virtual characters from subtraction are integral combinations of irreducibles. Norm one and positive dimension force a genuine irreducible. The exact character Gram matrix is $1920I$ after summing the products of the orbit characters, equivalently the stabilizer inner products by translation orthogonality. The squared dimensions sum to 1920, so the list is complete.

The weighted group sum is central. Its product with $K^j$ has diagonal constant on each of the 151 string orbits. [sectors.py](sectors.py) therefore only needs the same representative columns. The 1920-term character sums use 28-bit subdigits and character magnitudes at most 20, with subsequent shifts and orbit weights in Python integers. The full moments are recovered exactly after restoring multiplicities. The trivial block agrees with the independent 151-dimensional quotient trace. [All 18 sequences](decomp.json)

## 4. Counting the first two clusters beyond the quotient

For the 16 sectors other than the trivial one and sector 7, the squared kernel at raw 25 gives a count strictly below one. The checker verifies $p_j(25)>0$ for each degree used. These signs imply all leading principal minors of $25I-J$ are positive for the corresponding zero-diagonal Jacobi truncation. Thus the roots of all these monic polynomials lie below 25. Each is positive and increasing to its right, and the normalized kernel square majorizes the whole step. The largest of the sixteen upper bounds is below 0.000707.

Sector 7 corresponds to a singleton translation character and trivial stabilizer character. It has dimension 349 before restoring the factor five. The optimal two-sided count from its first 80 moments is as follows.

| Raw cutoff | Lower trace | Upper trace | Integer count before replication |
|---:|---:|---:|---:|
| 25 | 1.997146 | 2.000922 | 2 |
| 25.142 | 1.019776 | 2.000323 | 2 |
| 25.143 | 0.996973 | 1.999769 | 1 |
| 25.212 | 0.0000003387 | 1.006309 | 1 |
| 25.21225 | 0 | 0.996813 | 0 |

The inherited quotient has exactly five levels above raw 25. The table and integer exclusions prove that exactly 15 full-space levels are there. Since the lower filters vanish at the cutoff, positive lower traces also count levels strictly above it. Using the inherited norm bracket gives
$$
 .93185560<\lambda_6(H)=\cdots=\lambda_{10}(H)<.93186485,\qquad
 .92926835<\lambda_{11}(H)=\cdots=\lambda_{15}(H)<.92930532 .
$$
[Checker](isolate_sector.py) · [Integer decisions](isolate_sector.txt)

These are finite results using the symmetry of flat signs. Sector 7 is indexed from zero. Its existence and multiplicity do not imply the same pattern for arbitrary signs.
