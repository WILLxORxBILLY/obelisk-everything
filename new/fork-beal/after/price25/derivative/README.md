# Rigidity of an optimal three-site computation

[Source masks](../../bank24/defect.json) · [Previous integer test](../../bank24/FOUR.md) · [Independent arithmetic](verify.py) · [Replay](verify.log)

## 1. What is forced

Take three independently varying sites with the four-turn menu of Report 24. Supply the entire local contrast space V at each site, constants and XOR. Write Q for the XOR of their three original signs. **Every three-product program computing Q has all of the following properties.**

* Each of the three products has direct coefficient one in the output, up to free corrections.
* No earlier product occurs with nonzero coefficient in a later operand, after collecting XORs.
* The six operand directions, restricted to the test alphabet below and taken modulo constants, are jointly independent.

The premises are a straight-line product program and access initially to constants and sums of *local* contrasts. In particular the initial bank must not offer arbitrary cross-site products. The result also holds for any free correction to Q, since it can be undone.

## 2. The modulation test

At each site use the eight-entry multiset $(0,0,0,5,13,12,14,10)$ of actual cell indices. V vanishes at zero and projects onto the even-weight subspace $E$ of the last five entries. The original sign bit q also vanishes at zero and has odd weight on those five. The [check](verify.py) derives both properties directly from the Report 24 basis and sign masks. E has dimension four. We may absorb the constant part of every free expression into one global bit. For a local $w\in E$, the signed sum is $8-2|w|$, divisible by four. Its quotient by four modulo two is

$$\lambda(w)=|w|/2\pmod2.$$

This is a quadratic form with polar $w\cdot w'$ by the weight-of-XOR identity. The polar is nonsingular since the all-ones vector of length five is odd. The signed sum for $q+w$ is twice an odd integer for every w.

Let $g_j$ be the products, indexed in order from 1 to 3. Let $p\in\mathbb F_2^3$ be their direct output coefficients. Write the two operands per gate as free forms plus linear combinations of earlier products. Let C have six columns, one per operand, each in $\mathbb F_2^3$ listing its earlier product coefficients. Let $F:\mathbb F_2^6\to E^3$ have as columns the corresponding free directions, collected on the three sites. Constants can change a sign but never its parity.

Modulate the output by adding any free $v\in E^3$ before taking its signed sum T over the product multiset. The product factorization makes $T/8$ odd for every v. Expand backwards using

$$
2(-1)^{a+bc}=\sum_{u,w\in\mathbb F_2}(-1)^{uw+a+ub+wc}.
$$

An inactive product contributes a factor of two on doubling without branching. After visiting all three gates, the total is $8T$, congruent to 64 modulo 128. Every resulting signed free sum is divisible by $4^3=64$, so any branch with even one inactive gate vanishes modulo 128. Along branches where every gate is active the six choices $t$ satisfy exactly $p+Ct=\mathbf1$, by triangularity. After dividing by 64 modulo two, all signs disappear, leaving

$$
\bigoplus_{t:p+Ct=\mathbf1}\ \prod_{i=1}^3 \lambda(v_i+(Ft)_i)=1
\quad\text{for every }v\in E^3.
$$

Any affine output correction is absorbed into v. In particular the solution set is nonempty. F is injective on $U=\ker C$ since otherwise equal terms would pair. Translate by any solution and absorb its image into v. Set $d=\dim U=6-\operatorname{rank}C$, so $4\le d\le6$. Write $P_i:U\to E$ for the three projections of F on U.

## 3. Eliminate dimensions and ranks without search

The test is the odd sum of the triple product on U. Replacing a nonempty subset of factors by constants or linear forms in $P_i t$ gives even sum. Indeed, difference of two translates gives a linear form plus constant, and second differences give a nonzero constant by nonsingularity. Linear combinations of first and second differences therefore yield every such affine form. This works independently at each position. The original odd identity survives adding any of these forms to their respective quadratic factors.

A pullback polar of rank zero is impossible. Its factor would be affine on $P_i(U)$ and could be cancelled. A rank-two factor can be replaced by $l_1 l_2$ for two independent linear forms of $P_i t$ by choosing a symplectic pair. The two quadratic functions have the same polar, so their difference is an allowed affine form. Fixing $l_1=l_2=1$ now yields the same odd identity for the remaining factors on a space of dimension $d-2$. Translation of the chosen affine section merely shifts the remaining modulations.

Two factors on dimension at most three cannot pass. A polar there is zero or rank two. The latter would leave one factor on dimension at most one, where the polar vanishes. Thus for the original three factors with $d\le5$, **all three polars have rank four**. With $d=4$ this too is impossible. Replace the last two factors by linear forms on U which are the coordinates complementary to a nonzero quadratic coefficient of the first. Those two forms are available since both projections have full rank. The product now has top coefficient one, hence odd sum, contradicting the replacement rule. Only $d=5$ remains to exclude if C is nonzero.

## 4. What eliminates dimension five

Every $P_i$ is surjective with a line kernel. The three lines cannot all coincide because the joint map is injective. Thus the alternating map

$$\Lambda^3 U\longrightarrow E\otimes E\otimes E,
\qquad u_1\wedge u_2\wedge u_3\longmapsto
\sum_{\sigma\in S_3}P_1u_{\sigma(1)}\otimes P_2u_{\sigma(2)}\otimes P_3u_{\sigma(3)}
$$

is injective. To see this, the dual images are the hyperplanes annihilating those lines. If the distinct lines admit independent generators, extend the generators to a basis. For any three distinct dual basis vectors assign one to each hyperplane avoiding its single forbidden vector. A matching exists since each slot has at least two choices and their union is all three. If instead the three lines are distinct and dependent, take generators $e_1,e_2,e_1+e_2$. Give an outside dual basis vector to the third hyperplane and distribute the other two to avoid their respective forbidden vectors. In either case these wedges span the third exterior power of the dual.

Now C has rank one. Its nonzero columns are a single nonzero vector h, so a gate using an earlier product sees only $G=\sum h_j g_j$. Let $\alpha_j,\beta_j$ indicate which of the two operands uses G. By triangularity every gate contributing to G is earlier than all gates using it. Those contributing gates have free operands. Also $p=\mathbf1+\delta h$ for a bit $\delta$, so every gate using G has direct coefficient one.

Let $e_j,f_j$ be the two standard basis vectors of the six branch choices at j. On expanding the output, the only possible contribution involving all three distinct sites comes from G multiplied by the free form represented by

$$ D=\sum_j (\alpha_j f_j+\beta_j e_j). $$

The $G^2$ terms equal G. Constants and products of two free forms cannot involve all three sites. Now $D\in U$ because $CD=0$. It is nonzero and disjoint in support from all $e_j,f_j$ with $h_j=1$, each of which is also in U. Consequently

$$
\left(\sum_{j:h_j=1} e_j\wedge f_j\right)\wedge D\ne 0.
$$

The image under the injective map above is exactly the three-distinct-site component of the output. This is a tensor of functions on the six distinct local labels, each factor normalized to vanish at zero. Equivalently this component is extracted by differencing in all three sites against zero. Cartesian support ensures that a nonzero tensor gives a nonzero function. Yet Q is additive and has no such component. This contradiction eliminates dimension five. Therefore $C=0$, $p=\mathbf1$, and the injectivity of F on U says all six directions are independent.

## 5. Independent computation and reversal

Run from this directory.

```bash
python3 -IB verify.py | diff -u verify.log -
```

The enumeration tests a necessary condition with explicit bit vectors. It uses one alternating matrix per pullback polar, reducing the first by simultaneous change of coordinates to standard rank two or four and exploiting interchange of the other two. Symplectic elimination constructs a quadratic from products of row forms. Its difference from the actual pullback is affine in the projection because both vanish on the projection kernel and have the same polar. Substitutions of polar rows and unit are always allowed. Substitutions of total degree below d automatically sum to zero. No matrix of rank zero can pass. Both the $d=4$ cases and the $d=5$ rank-two case give zero survivors. With $d=5$ and first rank four, 240 normalized triples pass the polar-row checks. These counts are for the enumeration with the first form fixed and the remaining two sorted, with no division by stabilizers.

**The modulation condition alone cannot rule out dimension five.** For bits $a,b,c,d,e$, put $P(x,y,z,w)=3x\oplus6y\oplus24z\oplus15w$ using five-bit masks. The triple

$$
(P(a,b,c,d),P(a,e,c,d),P(a,b+e,c,d))
$$

passes the original identity for all 4,096 translations, as checked directly. This is a reversal for the arithmetic obstruction alone. The distinct-site argument in section 4 is needed. The proof here is mathematical and the replay is exact integer computation. Neither is an end-to-end Lean formalization.
