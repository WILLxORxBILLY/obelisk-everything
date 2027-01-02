# Small case · the end of the checkerboard

Use the [notation of JOINT](JOINT.md). Suppose v(λ)>0. All congruences use the same place above 2. The checkerboard below is a subtraction in the proof, never an intervention in the dynamics.

## 1. Exterior row test

Write e_i=x_E(i,0), H for the free radial density generator, G=H/2 and P=λI−H. With the polynomials Q of [UNIT](UNIT.md), the E densities in column j on i≥j are exactly [Q_j(2I+P)e]_i. Propagation from depth zero uses only entries on that triangle. Put h=λ/4. Summing the E equations through cut k gives

    k Σ_{j<k}(x_E(k,j)−x_E(k−1,j)) = h Σ_{i<k} m_i,
    m_i = r_i (2 Σ_{j<i} x_E(i,j) + x_E(i,i)).                 (4)

This holds at 1≤k≤K and at k=n with left side zero. In particular Σ m_i=0.

**Claim.** h=2w with w integral and, for even n, w̄ either 0 or 1. For any normalization with e integral, the entries of e at each odd cut are equal modulo 2.

Scale the nonzero E component to have at least one unit in e. Each row is constant in residue since P reduces to zero, hence m_i reduces to e_i. Some prefix sum is a unit, proving h integral by (4). Modulo the maximal ideal, taking consecutive differences of (4) gives the eigen-equation for the odd-cut matching matrix Ḡ with eigenvalue h̄. As Ḡ²=0, h̄=0 and e is paired in residue. A singleton at the end vanishes in residue by the total. Now P e=o(2), so all rows equal their e_i up to o(2).

If 0<v(h)<1 then at odd k equation (4) gives e_k−e_{k−1}=h e_{k−1}+o(h), since all previous pairs cancel in residue and k² is odd. Take the first nonzero residue pair and use (4) immediately after it at even k (possibly n). The left side is O(4), as its row differences are repeated k times up to o(2). Each completed pair has mass sum h e_left+o(h), since m_i=r_i² e_i+o(2) and r_i²≡1 mod 8. The right side has valuation 2v(h)<2, impossible.

Thus h=2w. Equation (4) now gives pairing modulo 2 itself, then P e=O(4) and all row errors are O(4). At odd k we get e_k−e_{k−1}=2w e_{k−1}+O(4). At even k=2l divide (4) by 4 and reduce. If a_l is the common residue of pair (2l−2,2l−1) this gives

    l²(a_{l+1}−a_l) = w̄(1+w̄) Σ_{p≤l} a_p,

where use zero on the left at k=n and a zero singleton if n is odd. Taking differences gives an eigen-equation for the matching on the pair indices, with a possible last edge to a grounded singleton when n is odd and the number of pairs is odd. Its eigenvalues are 0 and possibly 1. We will only need w̄∈{0,1} for **even n**, when the matching is nilpotent. For odd n the extra possibility is excluded by the wall in §4 below.

## 2. The forced profile and a residual rectangle

Put c=(1+w)/(1+2w), so 1−c=w/(1+2w). Define z_i=δ_i/r_i for i<K. Equation (1) of JOINT and the cuts give

    (k+c)z_k=(k−c)z_{k−1}   (1≤k<K),      t=t_K=(K−c)z_{K−1},
    A_K=K t/(2w),                δ_K=(2+K/(w r_K))t.            (5)

Do not divide by k±c. Choose an auxiliary z_K, specified below. Subtract from E the array

    B(i,j)=(−1)^{i+j} r_j z_i,       j≤i,

and subtract zero on I. The two residual diagonal values agree except possibly at K. Write Y for the resulting square density, using the I value at K,K. The omitted E correction there is D=δ_K−r_K z_K. Since the half-weighted row sum of B is z_i/2 (sum the alternating odd numbers), the ordinary row sums M of Y are

    M_i=−c z_i   (i<K),          M_K=−t−K z_K.                 (6)

Indeed M_K=A_K/r_K−z_K/2−D/2. Set a=nY₀ where Y_j is a depth column. The full E depth-zero column obeys n e_i=a_i+n(−1)^i z_i.

For the traverse from j=0 through j=K−1 write Y_{−1}=Y₀ and

    Y_{j+1}=(2I+P)Y_j−Y_{j−1}+F_j.
    F_j(i)=0                                                    i<j
          =4(w+1)r_i z_i+2(i+1)(z_{i+1}−z_i)                  i=j
          =(−1)^{i+j} r_j [8(w+1)z_i +
             (2i(z_{i−1}−z_i)+2(i+1)(z_{i+1}−z_i))/r_i]       j<i<K
          =(−1)^{K+j} r_j [8(w+1)z_K +
             (2K(z_{K−1}−z_K)−4n z_K)/r_K] − [j=K−1] D        i=K.    (7)

These are direct link equations. The alternating odd depth sequence has depth eigenvalue −4 through the reflecting left end. The alternating radial sign has eigenvalue −4 until the outer wall, where the missing departure gives the −4n term. On the diagonal add the half equations before subtracting. The checkerboard there uses only the E outward radial and backward depth links. The extra D enters only in the final depth step into K,K. Formula (7) does not assume the proposed profile solves either sheet on its own.

Define V_{−1}=V₀=0, V_{j+1}=(2I+P)V_j−V_{j−1}+F_j. Then

    nY_j=Q_j(2I+P)a+nV_j,     S a=M−Σ_{j=0}^K V_j,
    S=U_{n−1}(2I+P)/n.                                       (8)

The matrix S is integral and invertible. For odd n it is I+O(4) by the expansion U_{n−1}(2+X)=Σ_l binom(n+l,2l+1)X^l, whose linear coefficient divided by n is (n²−1)/6. For even n apply repeatedly U_{2m−1}=U_{m−1} C_m, where C_m(z+1/z)=z^m+z^{−m}. Equivalently, for n=2^s b, b odd, factor as U_{b−1}/b times C_{2^j b}/2 for 0≤j<s. These latter factors are integral since C_m(2)=2. C_b'(2)=b². In residue S=I−Ḡ since all factors after the first have even m. Moreover if a=O(L) with G a=o(L), then

    Sa=a−Ga+o(2L)                                             (9)

for even n. Indeed P a=o(2L), so P²a/2=o(2L). Only the odd linear coefficient in the first factor contributes to this precision, with P/2=4wI−G. Here and below identical notation for a scalar scale and its valuation ideal is harmless.

A first consequence is that if all z_i (i<K) and δ_K vanish then Y=0 by taking z_K=0. Normalize their maximum absolute value to one whenever needed. This avoids any assumption that a cut coefficient or a profile endpoint is nonzero.

## 3. Two bookkeeping identities

For k<K summing (5) gives

    (1−c) Σ_{i<k} r_i z_i = k(k−c) z_{k−1}                    (10)

by telescoping, also valid for k=K. The contribution of B alone to the left minus right of (4) is

    −k²(z_k+z_{k−1})−2w Σ_{i<k}r_i z_i.

When c has positive valuation and k is odd with k<K this is
2k c(2k²−c)z_{k−1}/((k+c)(1−2c))=o(2c) for integral z. At k=K odd and z_K=z_{K−1}, the change from this expression is O(2c), which becomes o(2c) after multiplying by the even n. At c=0 these defects are zero.

If F_j=O(b), then V_j=O(b) and

    Σ_{l=0}^K V_l = Σ_{j<K} T_j F_j + O(2b),
    T_j=(n−1−j)(n−j)/2.                                      (11)

This follows by replacing P by zero in propagation. The same formula up to l=k−1 uses T_j(k)=(k−1−j)(k−j)/2 for j<k and zero after. We apply it separately to each contribution of the forcing, keeping large wall terms exact.

## 4. Excluding c a unit

Choose z_K=0. Normalize z_0,…,z_{K−1},D to maximum absolute value one. Equations (6)–(8) give modulo 2, for b=M−ΣV,

    b_i≡−c z_i (i<K),       b_K≡D−t.

The wall D affects only V_K(K), exactly. For odd n we have a≡b. For even n, reduction gives ā=(I+Ḡ)b̄.

**Even n.** Necessarily w̄=0 by §1. In fact a≡b modulo 2. To see this, n e is integral and therefore paired modulo 2 by §1, as is a. Thus G a=O(2) and the factorization in §2 gives Sa≡a modulo 2. Consequently z is paired modulo 2 at every internal odd cut. At even cuts (5) already gives pairing. If all z reduce to zero then t does too, and pairing with the last row forces D to reduce to zero. Hence all z are units. But at k=1, (1+c)(z₁−z₀)=−2c z₀ has left valuation >1 since c̄=1. Contradiction.

**Odd n.** If w̄ is neither 0 nor 1 then (5) forces all z to have one residue, D̄=0 and t̄=c̄ z̄₀. The sum of the E masses in residue is the sum of n e, whose first K entries cancel in pairs. Its last entry is −t̄, impossible by normalization. If w̄=0 the same total gives D̄=t̄ since the first K entries of n e all vanish in residue. Thus n e=o(1). If 0<v(w)<1, at each odd k the multiplier k+c has valuation v(w), so all z have one residue. Since K is even, D̄=0 by (5), forcing t̄=0 and violating normalization. We are left with v(w)≥1.

For each odd k<K, the difference of n e at k and k−1 is o(2) by §1 applied after normalizing the small column n e. In the difference of the corresponding entries of ΣV, the term D does not occur. All other forces are O(2). In the two rows, F_j/2 reduces to the same value z̄_k−z̄_{k−1} at j≤k−1 and zero for j≥k. Indeed only the odd cut contributes, and at j=k the diagonal uses the even cut. By (11) these differences vanish to o(2). Using S=I+O(4) and (6) now gives

    (n+c)z_k+(n−c)z_{k−1}=(n−k)(z_k+z_{k−1})=o(2).

For k≡n−2 mod 4 this forces equal residues. Since k+c=O(2), (5) then forces both residues zero. The even cuts have equal residues as well. These killed pairs cover all indices below K after including their even-cut neighbors, except possibly index 0 when n≡1 mod 4. In particular z_{K−1} reduces to zero and so do t and D. The sole remaining possibility is z₀ a unit.

Let u=1−c, v(u)=v(w)≥1. If v(u)≤⌊log₂ K⌋ take m=2^⌈v(u)⌉≤K. Multiplication of (5) gives

    (m−u) z_{m−1} = [u/(1−u)] z₀ ∏_{j=1}^{m−2}(j+u)/(j−u).

Each j in that product has valuation strictly below v(u), so it is a unit product. The left valuation exceeds v(u), impossible. If v(u)>⌊log₂ K⌋ use m=K instead. Then v(z_{K−1})=v(u)−v(K), and (5) gives v(t)=v(z_{K−1}), v(D)=0, again impossible. This completes the unit-c case.

The final case c̄=0 is in [WALL](WALL.md).
