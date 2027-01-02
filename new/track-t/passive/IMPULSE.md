# Sharp recovery time on every odd prime power

**Theorem.** On the original g=0 odd-ring model the first order of full rank is exactly **n+2** whenever n is an odd prime power, or n=3p^a with p≥5 prime and a≥1. The same holds at every odd n≥9 for which η₁=0 and one of the support exclusions in §4 applies. On arbitrary odd grids with r≥5 and η_r=0, full rank holds by n+1+r. In particular this saves one order on the general odd composite bound of REPAIR.

The first assertion settles the final recovery order even on the persistent towers in LAYERS. It leaves a specific distinction at n+1. More than one direction could arrive together at n+2. A proof of the line would exclude this possibility.

## 1. The remaining slow direction

Use the matrices L,B,D,P,Q_j,v,W of [RESIDUAL](RESIDUAL.md). All slow and fast coordinates are applied to the same passive record. For n odd, n≥9, put K=n−1, a=v₂(K), b=max(1,a−1). Then Dv is divisible by 2^b and the vector w=P Dv/2^b in residue has precisely the following support.

| n modulo 8 | bins with value one |
|---|---|
| 1 | 0,1,6,7 |
| 3 | 0,1,6,7,K−2,K |
| 5 or 7 | K−4,K−3 |

Since Pv=0, Q₂v=P Dv. Every Q_j v for j≥2 is divisible by 2^b by telescoping. Consequently W/2^b is the single high impulse w followed by zeros in residue.

Here is a useful precision rule. Suppose v₀ is primitive and P v₀ vanishes modulo 2^(b+2). It can be corrected to an exact kernel vector v by adding 2^b times an integral vector y since the nonzero Smith pivots divide four. Now Py vanishes modulo four, so Dy vanishes in residue by RESIDUAL §2. Thus Dv₀ and Dv agree modulo 2^(b+1). Any primitive kernel vector gives the same final bit.

## 2. The unbounded division at n≡1 modulo eight

When a≥3 we use v₀=e₀+(K/4)x with x given in §3. We first prove, over the integers at two,

    D e₀/(K/2) ≡ −e₀+e₁                  mod 4,
    P e₀/(K/2) ≡ −e₀−e₁+2e_K             mod 4.                            (1)

For the interior use the formal continuation S(t),P(t) of [MIRROR](MIRROR.md). Here P(t) denotes the quarter generator in that paper, distinct from P without argument. In particular 2D=P(n). The first column of both S(1) and P(1) is zero. To verify this, start the contracting iteration at zero. Whenever P(1)e₀=0 in an iterate, the profile coefficients on e₀ are (−H_rad)^l e₀, supported on i≤l. At cut k≥1 the sum uses b_l(k−2)=0 for l≥k−1. Thus the current column vanishes. In the sensor, b_l(i−1)=0 for i≤l and c_l(j−1)=0 for j<i≤l. These identities follow from the binomial definitions, including the empty sum. This proves both statements at the limit.

The divided differences between t=1 and t=1+K give

    P(n)e₀/K ≡ −e₀+e₁ mod 4,      S(n)e₀/K ≡ e₀ mod 2.

For explicit finite verification use [impulse.py](impulse.py), function continued. The cost proof of MIRROR §3 applies to the translated binomials. A term of cost u in the divided difference retains u−floor(log₂(2u+1)) bits of divisibility, so costs u≥5 vanish modulo four. At u=4 the only possible loss of three digits uses a binomial of degree eight or nine. This requires the profile A₄ with no other cost. Its cost-four term is H_rad⁴, divisible by 32 since H_rad/2 reduces to the disjoint pair sum whose square vanishes. Terms involving 4P already cost at least five in A₄. Thus only costs ≤3 matter modulo four. For clarity, the differentiated factor of degree d≤2u+1 in the telescoping product uses coefficients binom(K+h−1,h−1)/h for 1≤h≤d up to sign. Replacing K by 8 changes the numerator by a multiple of 2^(3−floor(log₂(h−1))) for h≥2, by Vandermonde. Adding u−v₂(h) leaves at least two bits for u=1,2,3. The h=1 coefficient is constant. For other undivided factors the cost after paying for the differentiated factor is nonnegative. If an undivided binomial can have degree ≥5, its own cost is at least two, in addition to that payment. Hence their replacements are also valid. No shift of radial indices is needed. The input is at zero and only four steps and their cut data enter, so size nine suffices, including the sensor which has only a leftward tail. This proves the finite reduction for arbitrarily large a.

The full-depth term V in MIRROR (1) applied to e₀ equals the ones vector modulo 2K because P(n)e₀ is divisible by K. We get B e₀≡1+K e₀ modulo 2K. Also B e₁≡3·1_{i≥2} modulo four by §3.

For the exterior, write E for the ordinary endpoint read. We claim L1/K ≡ F_K modulo two, using the prefix notation of RESIDUAL. In the PERIOD iteration the last column of its quarter generator is divisible by 2K. Indeed all positive profile coefficients on e_K are divisible by 2K, using H_rad e_K divisible by 2K. The constant profile in the cut current contributes a factor K² at the last cut. This proves the claim on the generator by induction. After division by 2K the current in residue can use only odd cuts, since K²/(2K) is even. Its two adjacent entries coincide, and the doubled mass matrix is the identity in residue. Thus the exterior quarter-generator column divided by 2K is a sum of matched pairs, killed in residue by E. It follows that L E e_K vanishes modulo 2K. But E e_K≡(2K+1)(1+K e_K) modulo 2K. This proves the claim on L1 since L e_K≡F_K by RESIDUAL §2. Finally L e₀ reduces to F₂ by the odd-cut slope rule of RECOVERY. Substituting these identities into P=BD−LB gives (1).

## 3. Fixed local witnesses

For n≥41 the strings in impulse.py give endpoint vectors x on I and z on E in the normalized PRIMES basis, as initial and final digits with zeros between. Put A,T for the normalized exterior panel and divided slope so T=L A. The following are the exact finite checks modulo eight.

* Bx=Az. For a<3, BDx=Tz and x is primitive. Use v₀=x, b=1.
* For a≥3, BDx−Tz=2e₀+2e₁+4e_K. With (1) this proves P v₀=0 modulo 2^(b+2) for v₀=e₀+(K/4)x.
* In the first case set d=Dx. In the second set d=Dx−2e₀+2e₁. In both cases d is even and Dv₀/2^b reduces to J=d/2 modulo two, by (1) and oddness of K/2^a. The check gives P J=w using the prefix formula of RESIDUAL.

Here are the locality details ensuring these checks prove all sizes. The nonzero inputs lie in the first or last twelve positions. The panels through modulus eight have radius four around each input, apart from polynomial tails of degree at most six by PRIMES §4 and PERIOD. D through modulus four uses just the interior quarter generator modulo eight and has radius at most three. Thus J is supported within the first and last fifteen positions. On J, BD and LB modulo two can be evaluated using just the explicit pair formulas in RESIDUAL. Their cut differences have support in the first or last sixteen bins and their tails are constant. Increasing n by 32 preserves the endpoint data and their local contributions by the same Vandermonde argument as PRIMES, applied separately to the two ends. For output positions between the two sixteen-bin strips the residual tails are polynomial of degree at most six in binomial coordinates. The old middle interval contains at least nine positions. Seven consecutive zeros imply zero throughout its extension by seventh differences. The coefficients of the extensions from the right wall agree since translating a binomial of degree at most six by 32 preserves it modulo eight. This proves propagation, including B e₁ modulo four. The verifier checks n odd from 41 to 105. For 9 through 39 it instead calculates a primitive kernel vector directly by Smith division at b+5 bits, with the two-bit loss covered by §1.

## 4. Why the impulse cannot come from the fast columns

Work on the normalized fast columns through order K+r, starting the window at actual order two. A shift acts invertibly on the complete row lattice. In the forced description of REPAIR, assume the observed vector is w at time zero and zero subsequently. Then the corrected radial sums are c_j+w_i [j=0] for 0≤j<K+r. This follows from the same pooled recursion since the next reading always vanishes. Equation (3) of REPAIR therefore acquires w_i at shift zero, as H_i(0)=1. Similarly equation (4) becomes

    z_i^j = w_i [j=0] + Σ_λ Q_i(λ) α_{π(i),λ} λ^(j−2),      0≤j<r.          (2)

Here π is again the matching of REPAIR, fixing K. Reflection forces z_i=z_{K−i}. Thus a contrast w_i≠w_{K−i} needs at least one active mate, with the specified scalar impulse represented by the union of both sets of nodes. At r=1 these are immediate exclusions, stated for n≥15.

* Class 1 needs 3|n at i=0 and 5|n at i=1.
* Class 3 needs 5|n at i=1 and either 13|n or 17|n at i=7. At n=19 or larger the indicated i=7 has a contrast except if its reflection is another marked bin. Equality would require K−7 in {0,1,6,7,K−2,K}, impossible for K≥18.
* Classes 5 and 7 need 3|n or 5|n at i=3 and 7|n or 11|n at i=4.

These follow by substituting the mate indices into gcd(2i+1,n). They exclude every odd prime power. For n=3p^a the only case surviving the displayed divisor exclusions is p=7 in the last two classes, since 3·11^a is 1 or 3 modulo eight. Here only class 5 occurs. At i=3 the mate of row 3 is inactive and the mate of K−3 is K−4 of gcd three. Therefore that single amplitude is one. Its reflection, row 4, has zero amplitude by the comparison at 5 (the opposite mate has label 13 up to sign). All other amplitudes at node 1 cancel in reflected pairs. To see this, the center has zero amplitude by comparing its mate with the opposite mate of label ±4, since the two w entries there vanish. Any row active at 1 with inactive neighbors and unmarked on both sides of reflection has equal amplitudes at 1 by REPAIR (3) and simple-node interpolation. A row active at 1 with a neighbor divisible by seven has gcd exactly three. The other labels at distance four from its label are then prime to both 3 and 7. Comparison at the two mates gives zero on each side, unless either mate is marked up to reflection. The only rows active at 1 whose mates are so marked are 4 or K−4, or their reflections, as seen from the mate labels at 3 and 4. This contradicts the zero sum at 1. These indices also work at n=21.

With η₁=0 from REPAIR or TRIPLE the fast part is already injective on this window in residue. Excluding the remaining impulse makes the full rank N at order n+2 by RESIDUAL §3. The lower bound is conservation. Smaller cases use PRIMES and the nine-ring certificate.

## 5. General odd grids

For n≥15 in class 1 or 3, r≥3 suffices by i=1. Only the two nodes from order five are possible, and the zero shifts 1 and 2 force their coefficients to vanish. For the other classes r≥5 suffices, or r≥4 if 9∤n. Here is why. In REPAIR (5) the recurrence is unchanged. The center sequence there vanishes because (2) still sums to zero, using the zero sum of w. Both z₀ and z₁ vanish on the entire window from their inactive sides. Thus z₂ vanishes in the first r−2 positions. On its reflected side the only possible label is −3, unmarked, so z₂ vanishes everywhere. Then z₃ vanishes on the first r−2 positions. On its unmarked side the label is 5 with at most two nodes. Hence z₃ vanishes everywhere. Its reflected side has a nonzero impulse and at most four nodes from label −9, or at most one when 9∤n. The zero shifts 1,…,r−1 force all node coefficients to vanish by Vandermonde, a contradiction.

For a mixed odd grid take r from REPAIR. If r=3, its coprime divisor maximum is one, so n=3p^a, already handled. If r=4 and 9|n, the required extra divisor 7 or 11 in the last two classes would force r≥5 by the same maximum. Thus on every mixed odd grid the REPAIR window itself gives full rank. The argument in this section does not otherwise require η_r=0. When the impulse is excluded, the bound becomes η_r instead of 1+η_r on the terminal kernel.
