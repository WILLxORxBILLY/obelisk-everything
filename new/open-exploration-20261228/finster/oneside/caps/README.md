# 111 · Even a two-sided band around D defeats the symmetrized cap method

[Cap theorem 47 §2](../../cross/wide/README.md) · [Earlier affine obstruction 36b](../../boundary/lift/Barrier.md) · [Seventh harmonic 36c](../../boundary/lift/Seventh.md) · [Hinge estimate 53](../../hinge/wide/README.md) · [Signed tests](contacts.csv)

The nonlinear cap in 47 avoids the earlier obstruction to an affine triple comparison across **both** contacts. Here a different obstruction already holds around the demicube alone. Even if we allow arbitrary continuous mark weights on the stationary price and a full positive semidefinite correction of every angular degree, this symmetrized cap cannot certify the price pointwise. Two radii converging to the demicube from opposite sides suffice. No differentiability of the coefficient kernels is required.

## 1. Which dual fails

Restrict to balanced trace-four representatives $I+\sqrt a\,\Gamma(X)$ with $X\in S^4$ in a single Clifford star. For $i=1-2/a$ near $d=1/5$ put $t_i=\sqrt{(1-i)/2}$, $q_i=\sqrt{(1+i)/2}$. Use a second mark j, cosine m, and
$$
 l=q_iq_j-t_it_j,\quad b=q_iq_j+t_it_j,\quad p=(m-l)_+,\quad
 G=.2+.2ij-.27(i+j).
$$
The angular cost g can be either $(m+b)p$ or the full clipped cost $[(m+b)(m-l)]_+$. They coincide on all our tests. Under the standard tilt $d\nu=a\,d\mu/E_\mu a$ the normalized excess above $.94$ is $(E_\mu a)^2 E_{\nu^2}(g-G)$ for the full price. Define the cap
$$
 L_{ij}=\left[\frac{(-m+\beta_i t_j)_+^2}{1+\beta_i^2}-q_j^2\right]_+ .
$$
Let k,r be nonnegative continuous functions of i, $k_d>0$, and allow continuous real $\beta$. Consider on any open interval containing d the proposed pointwise inequality
$$
 \frac{k_i+k_j}{2}(g-G)+r_i r_j(\sqrt{L_{ij}L_{ji}}-p)
 \ \ge\ \sum_{n\ge0} B_n(i,j)P_n(m). \tag{1}
$$
Here $P_n$ are the normalized zonal harmonics on $S^4$, scaled for degrees 1,2,3 to $m,m^2-1/5,m^3-3m/7$. All $B_n$ are continuous PSD kernels on marks, with convergent diagonal sum at cosine one. This includes the rotational average of any continuous PSD kernel on the product space by [36c](../../boundary/lift/Seventh.md). The cap term has nonpositive integral by 47. The weighted price is legitimate at a putative negative minimizer of the tilted excess on a closed subinterval because its row excess is constant on support by first variation. Thus (1) would exclude strict improvements. We prove it impossible. We do not exclude keeping the **directed** row denominators of 47 before taking the geometric mean, using further constraints on a common support, or comparing only after integration.

## 2. The contact forces the scale

Take both marks d. At the three cosines $1,1/5,-3/5$ the multiplicities are $1,10,5$. The total price excess over this row vanishes. The cap at either positive cosine vanishes since $t_d^2<q_d^2$. At the last cosine the cap is at most $9/25+t_d^2-q_d^2=4/25$ by Cauchy, attained only at $\beta_d=5t_d/3$. This maximum makes the cap sum equal the p sum. The right side has nonnegative row sum and only degrees $1,2,3,7$ can have a nonzero coefficient at d by [36b §2](../../boundary/lift/Barrier.md). Thus every tested inequality is tight, and the cap maximizes if $r_d>0$.

For the moment write $U=5r_d^2$. Freeze all coefficients at d, differentiate the three-row sum along equal marks $i=j$ while moving just the middle angle to $m=i$, and require zero derivative. This works for continuous coefficients. Drop degrees with positive row sum in a neighborhood using the uniform tail estimate below. Each retained harmonic row, price row and cap row vanishes at d. In the cap row one may first replace both directed factors by their individual maxima over $\beta$, using $m^2+t_j^2-q_j^2$ on the far contact and zero elsewhere. This smooth upper relaxation has the same first derivative there as the maximizer frozen at d. At both signs of the mark increment the relaxed slack is nonnegative. Also the angular derivative at $m=-3/5$ vanishes by smooth contact at fixed marks.

These equations give, for $h=B_7(d,d)$ and $(C,H,Z)=(B_1,B_2,B_3)(d,d)$,
$$
 k_d=25U/9-1144h/75,\quad C=1187U/1050-150124h/21875,\quad
 H=317U/144-190333h/15000,\quad Z=281U/144-36047h/3000 .
$$
They follow by linear elimination using $64P_7=715m^7-1001m^5+385m^3-35m$ and the three equalities above. The homogeneous system has rank four in $k_d,C,H,Z$. Hence $U>0$. Divide (1) by U, rescaling r by its square root. From here on $U=1$ and the letters denote the rescaled coefficients.

## 3. A signed two-radius test

For each row choose signs $A,B\in\{\pm1\}$ with probabilities
$$
 (1+\rho AB+\mu\epsilon(A+B))/4,
 \qquad i=d+\epsilon A,\quad j=d+\epsilon B .
$$
These are nonnegative for small $\epsilon>0$, with $EA=EB=\mu\epsilon$, $EAB=\rho$. The following weights test separate instances of (1).

| Cosine | Mass | $\rho$ | $\mu$ |
|---|---:|---:|---:|
| $1$ | 1 | 1 | $-71/50$ |
| $l$ | 10 | $-1/50$ | $-4/5$ |
| $-3/5+(43/100)\epsilon(A+B)$ | 5 | $-4/25$ | $7/10$ |

Write $\Sigma$ for the sum with these masses and conditional probabilities. This is a dual test of pointwise inequalities. It makes no iid claim. Indeed $\Sigma AB=0$ but $\Sigma A=-148\epsilon/25\ne0$, contradicting independence of identical margins after normalizing.

Set $M_n=\Sigma P_n(m), N_n=\Sigma A P_n(m), D_n=\Sigma AB P_n(m)$. Write the two feature vectors for $B_n$ as $u_n\pm v_n$ via their mean and half difference. The contribution to the right side equals
$$
 M_n\|u_n\|^2+2N_n\langle u_n,v_n\rangle+D_n\|v_n\|^2.
$$
At positive degrees outside $1,2,3,7$ this is nonnegative for all sufficiently small $\epsilon$, uniformly in n. Indeed at zero the first coefficient is strictly positive, the second zero, and the last is $1-.2P_n(1/5)-.8P_n(-3/5)>0$. For $n\ge10$ the absolute bound $|P_n(m)|\le E(m^2+(1-m^2)z^2)^5$ of 36b for a uniform first coordinate z on $S^3$ gives total absolute contribution at the two interior angles at most $1744763/1953125<1$ at zero. By continuity of this bound the margin persists. The mixed coefficient tends uniformly to zero there by the uniform interior first derivative bound in 36b §3, applied on a compact subinterval of $(-1,1)$ containing both angles. The same tail argument justifies §2. At degree zero, $D_0=0$, $M_0=16$, $N_0=O(\epsilon)$, and $v_0=o(1)$ by continuity. Completing in $u_0$ bounds the contribution below by $-o(\epsilon^2)$.

For the four remaining degrees define
$$
 (a_n,b_n,c_n)=\lim_{\epsilon\to0}
 (D_n/2,N_n/\epsilon,M_n/(2\epsilon^2)).
$$
Direct substitution gives

| n | $a_n$ | $b_n$ | $c_n$ |
|---|---:|---:|---:|
| 1 | $18/25$ | $793/500$ | $-239/64$ |
| 2 | $44/125$ | $621/1250$ | $173283/100000$ |
| 3 | $1212/4375$ | $-16679/43750$ | $4285671/3500000$ |
| 7 | $41697/78125$ | $-5713409/3125000$ | $2353988273/250000000$ |

Complete the square in $v_n$. Since $\|u_n\|^2\to B_n(d,d)$ the full right side after summation and division by $2\epsilon^2$ is bounded below by
$$
 \sum_{n=1,2,3,7} B_n(d,d)\left(c_n-\frac{b_n^2}{4a_n}\right)+o(1). \tag{2}
$$

## 4. A strictly negative second variation for every choice

Write the actual two values at the signed marks as
$$
 \sqrt5 r_i=R+\epsilon s A,\qquad \beta_i/t_i=5/3+\epsilon(v+t A).
$$
Here $R\to1$, and s,v,t may diverge, with $\epsilon(|s|+|v|+|t|)\to0$. The weighted price depends only on the mean of the k values to this order since $\Sigma A(g-G)=O(\epsilon^2)$, with its value and first derivative exactly zero by the chosen drifts. The ordinary sum $\Sigma(g-G)$ is also $O(\epsilon^2)$ by sign symmetry and contact.

Summing the left side of (1) and dividing by $2\epsilon^2$ gives
$$
 \frac{73k_d}{1250}-\frac{58s^2}{625}-\frac{982s}{3125}
 -\frac{81(t^2+v^2)}{2375}+\frac{35829t}{237500}
 -\frac{6700039}{4750000}+o(1+s^2+t^2+v^2). \tag{3}
$$
For clarity, expand the cap sum at fixed R in the four variables $\epsilon,\epsilon s,\epsilon t,\epsilon v$. The positive contacts have identically zero cap and the negative contacts use a smooth positive branch. The constant term is zero for every R. The linear terms vanish by sign averaging and optimality of $\beta_d$. Terms mixing the last variable with the other three vanish by sign reversal. The quadratic coefficients depend continuously on R, so replacing R by one has the indicated error. This justifies the expansion without assuming bounded difference quotients. For either table or (3) one may use $l=d+(x+y)/2+5(x-y)^2/192+O((|x|+|y|)^3)$ for $x=\epsilon A,y=\epsilon B$, and the displayed sign averages.

Subtract (2) from (3) and insert §2. The resulting upper bound for the scaled slack is
$$
 -\frac{64390169139383}{55094490000000}
 -\frac{109130408545301}{14622906250000}h
 -\frac{58}{625}(s+491/290)^2
 -\frac{81}{2375}\left((t-1327/600)^2+v^2\right)
 +o(1+s^2+t^2+v^2).
$$
Since $h\ge0$, the polynomial is bounded above by a strictly negative multiple of $1+s^2+t^2+v^2$. This contradicts (1) and proves the obstruction.

[Symbolic differentiation](check.py) · [Log](check.log) · [Independent rational replay](replay.py) · [Log](replay.log). The second reader expands every signed test in the ring of rational polynomials modulo $\epsilon^3$ using the harmonic recurrence, with the two square roots normalized at d. The resulting expression is affine in h and of degree at most two in each of s,t,v, so 54 exact interpolation checks suffice. The analytic argument and limiting steps are written proofs.
