# Six qubits and five ways to store a parity

## The Five Graphs Theorem

For the public schedule with eight generators, fix any two-dimensional menu space. Three qubits per station and an entangled source give strength one on its three nonzero masks and $1/5$ on all 252 others. For the conditional question cap $\lambda_2=1/3+1/1378$ or any looser cap, the minimum unrestricted quantum storage bill is exactly $6\cdot175927$ qubit uses whenever
$$
\frac{\sqrt{945}}{255}<f\le\frac15.
$$

### Five choices of what to encode

Write the mask space as $H\oplus W$, with the menu $H=\mathbf F_2^2$ and the six-bit complement $W=\mathbf F_4^3$. Five planes over $\mathbf F_4$ pass through the first coordinate axis. They are
$$
\{(x,y,iy):x,y\in\mathbf F_4\}\quad(i\in\mathbf F_4),\qquad
\{(x,0,y):x,y\in\mathbf F_4\}.
$$
Their union covers $W$. Each plane has four binary coordinates. Draw one plane uniformly at writing, independently of the inputs. For each possible outside coordinate $v\ne0$, designate one fixed plane containing it, breaking ties arbitrarily on the common axis. We need a reader whose answer receives a contribution from precisely the designated plane, even when $v$ belongs to all five.

### Five disjoint graphs of Pauli labels

Index the Hermitian Pauli products on two qubits by four binary bits in adjacent pairs. Write $P_q$ for the product at label $q$, with $P_0=I$. Its commutation sign with $P_p$ is $(-1)^{q^{\mathsf T}Jp}$, where $J$ swaps the two bits in every pair. These labels can be identified symplectically with $\mathbf F_{16}$ under
$$
[x,y]=\operatorname{Tr}_{\mathbf F_4/\mathbf F_2}(xy^4+x^4y).
$$
This form is bilinear and alternating. For $x\ne0$, take $y=xt$. Then $xy^4+x^4y=x^5(t^4+t)$ ranges over all of $\mathbf F_4$ since the linear map $t\mapsto t^4+t$ has kernel $\mathbf F_4$ and image in that field. The trace $u\mapsto u+u^2$ takes both binary values. Hence the form is nondegenerate. In $\mathbf F_2[T]/(T^4+T+1)$ a symplectic basis is $(1,8,3,5)$ in binary coefficient notation.

Multiplication by any element $c$ with $c^5=1$ preserves this form. The five such elements are $1,8,10,12,15$ in these coordinates. Assign the resulting five binary symplectic maps $S_i$ bijectively to the planes. Their graphs of pairs
$$
(q,S_i q),\qquad q\ne0,
$$
are disjoint because $cq=c'q$ implies $c=c'$ for nonzero field elements $q$. [Graph.py](Graph.py) checks the form, all five symplectic maps, all 75 graph pairs and the plane cover.

### How the two stations use their qubits

The source supplies three Bell pairs. Use one pair for the two menu bits and two for the four binary coordinates in the hidden plane. Identify the chosen plane with the four-bit labels by any binary linear bijection $q\mapsto v_i(q)$. Let $d_i(x)$ be the four input evaluations such that $q\cdot d_i(x)=v_i(q)(x)$.

On the last two pairs, for local data $d_i(x)$ and $d_i(y)$ apply the conjugate Pauli $\overline{P_{Jd_i(x)}}$ on the left and $P_{Jd_i(y)}$ on the right. The right writer then applies a unitary $U_i$ implementing $S_i$ on labels, so $U_iP_q U_i^\dagger=s_{i,q}P_{S_i q}$ with a known sign $s_{i,q}$. Such a unitary exists directly. Choose the Pauli images of the two standard $Z$ and two standard $X$ generators. They obey the same commutation relations by symplecticity. The two images of $Z$ have a common positive eigenvector since the joint projection has trace one by Pauli orthogonality. Acting on that vector with the two commuting images of $X$ gives an orthonormal basis with the required bit flips and diagonal signs. Its basis change implements the images, with possible signs on products. The plane choice is erased before reading.

For a question $(h,v)$ with $v\ne0$, let $i$ be its designated plane and take $q$ with $v_i(q)=v$. Measure $\overline{P_q}$ and $s_{i,q}P_{S_i q}$ on the two sides. The Bell identity
$$
\langle\Phi_4|\overline{P_a}\otimes P_b|\Phi_4\rangle
=\operatorname{Tr}(P_aP_b)/4=[a=b]
$$
forces the actual writing plane $k$ to satisfy $S_k q=S_i q$. Only $k=i$ survives. In that branch the local Pauli conjugations supply precisely $(-1)^{q\cdot(d_i(x)+d_i(y))}$. The first Bell pair applies the same binary encoding to the menu with identity label map, supplying the factor from $h$ perfectly in every branch. Each station multiplies its local outcomes. For $v=0$ simply omit the last two pairs from the measurement. Thus all claimed strengths follow.

### Optimal storage

The [balanced schedule](Ladder.md) can ask only the menu masks and attain the clean trial count. Its confidence slack also allows the uniform perturbation of probability $10^{-13}$ if all masks must be asked with positive probability. Conversely, for total width at most five, the product of the two local squared-amplitude budgets is at most $945$ by the [Two Budgets Theorem](Schedule.md). At width five the splits $2+3$ and $1+4$ give $15\cdot63=945$ and $3\cdot255=765$. Smaller splits cannot increase either budget. Hence $255f\le\sum_t\beta_t\le\sqrt{945}$ by Cauchy–Schwarz. The stated interval excludes every such width regardless of the trial count. The [clean trial lower bound](Clock.md) proves optimality. $\square$


## The Seven Perfect Parities Theorem

The same six-qubit optimum holds for the stricter cap $\lambda_3=1/7+1/1378$ and any looser cap, throughout $\sqrt{945}/255<f\le1/5$. Any prescribed three-dimensional menu has all seven nonzero questions perfect. A further eight masks have strength $3/5$, and the remaining 240 have strength $1/5$.

### Allowing only controlled overlaps

Keep the first Bell pair for two menu coordinates. For the other two pairs let the local Pauli label be $q=(z,d,p)$ with $z,d\in\mathbf F_2$ and $p\in\mathbf F_2^2$. The corresponding four binary bits refer to adjacent $Z,X$ coordinates on each qubit. In particular $z$ alone gives the generator $ZI$, the third menu coordinate. For two-bit labels write $[u,r]=u_0r_1+u_1r_0$ over the binary field. For each of the five branches define a map
$$
S_i(z,d,p)=\big(z+[A_i p,r_i]+k_i d,\ d,\ A_i p+d r_i\big).
$$
Each $A_i$ is a two-bit invertible linear map, specified by its two columns as binary integers with low bit first.

| Branch $i$ | Columns of $A_i$ | $r_i$ | $k_i$ | Slope |
|---:|---|---:|---:|---|
| 0 | 1,2 | 0 | 0 | 0 |
| 1 | 1,2 | 1 | 1 | 1 |
| 2 | 1,3 | 0 | 1 | 6 |
| 3 | 2,3 | 1 | 0 | 7 |
| 4 | 2,3 | 2 | 0 | $\infty$ |

The slope field is the copy $\{0,1,6,7\}$ of $\mathbf F_4$ inside $\mathbf F_{16}$ above. Each $S_i$ is symplectic. Indeed $A_i$ preserves the binary alternating form in dimension two, and the terms involving $r_i$ cancel the extra terms in the first coordinate when the pairing is expanded. All five maps fix $ZI$. In the first three branches they also fix $IZ$. Choose the implementing unitary signs on these fixed generators positive, as permitted by the basis construction above. In those first three branches the product $ZZ$ is therefore fixed with positive sign too.

The remaining six mask coordinates, excluding the first Bell pair, form the space $\mathbf F_2\oplus\mathbf F_2\oplus\mathbf F_4^2$. Write $p=p_0+2p_1$ in integer notation. In branches $0,1,2$ set $(a,b)=(p_0,p_1)$, and in branches $3,4$ set $(a,b)=(p_1,p_0)$. Write $u=d+6b$ in the slope field. The input parity associated with $q$ on branch $i$ now has label
$$
v_i(q)=(z,a,u,\text{slope}_i\,u)
$$
for finite slope, with final two coordinates $(0,u)$ for infinite slope. Each map is a binary linear injection and together they cover all six-bit labels. Use the Bell encoding above with these new $v_i$ and $S_i$. For each label designate the first branch containing it.

The graph overlaps can be verified by substituting the five rows. At fixed $q$, the only coincidences $S_i q=S_k q$ for $i\ne k$ are as follows, with $z$ arbitrary.

| Condition | Coincident branches |
|---|---|
| $d=0,\ p=0$ | All five |
| $d=0,\ p=1$ | First three |
| $d=0,\ p=2$ | Last two |

In every coincidence the participating input labels $v_i(q)$ agree. When $u\ne0$ there is a unique slope and only one graph contributes. When $u=0$ and $a=1$, the first designated branch uses $p=1$ and the first three graphs contribute with positive fixed signs. The alternative pair of coincident graphs is unused in that readout. When $u=a=0$ every graph contributes perfectly. The [finite check](Graph.py) verifies all 80 incidences and the [resulting counts](Graph.log).

Including the first Bell pair gives seven perfect nonconstant masks, eight with three contributing branches, and $15\cdot 2\cdot 2\cdot4=240$ with one. The same storage exclusion and the balanced schedule for seven questions finish the proof. $\square$

