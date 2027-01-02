# 207 · The minimum size of a local price certificate

[Earlier diagonal capacity 55](../../hinge/capacity/README.md) · [Support reduction 19](../../support/rank/README.md) · [Matrix obstruction 200](../operator/README.md) · [Four entries 206](../contacts/README.md) · [Algebra](check.py)

A one-sided test at the actual crossing should pay both W and D at equality. The pure-action method of 203–205 cannot do this. Here is a different fractional test with that property. It gives a precise answer to how large the local sets must be for **exactness**, a quantitative error estimate when they are too small, and a different sharp minimum order for the **sign** on Report 200. It is a finite-support theorem and an unrestricted criterion. It does not prove a uniform order on all admissible supports.

## 1. A dual in the other direction

Take any finite list of trace-four shapes at $\beta=7/50$ and its actual symmetric price matrix C. Write $g_i=\sqrt{\det X_i}$. Choose $0\le\gamma\le\beta$, $r=\sqrt\gamma g$, $F=C-rr^\top$. Thus F is entrywise nonnegative and strictly positive on the diagonal. Let $c=\min_{p\ge0,\sum p_i=1}p^\top Cp>0$. Choose a fractional cover by sets B of at most k sites with exact membership weights $\sum_{B\ni i}a_B=1$, $a_B\ge0$. For a common scalar t define
$$
 b_B(t)=\max_{y\ge0}\{2({\bf1}-t r_B)^\top y-y^\top F_{BB} y\},\quad
 U_k=\min_{t\ge0,a}\left(t^2+\sum_B a_B b_B(t)\right).
$$
All maxima exist by diagonal coercivity on the positive orthant. Each function is continuous by uniform boundedness of maximizers on bounded t intervals and is a supremum of affine functions. The t minimization is coercive. One may enumerate the finitely many cover-polytope vertices and solve one scalar convex problem per vertex. The full joint objective need not be convex in both variables together.

**Theorem.** $1/U_k\le c$ and these lower bounds are nondecreasing. In contrast, 55 obtains upper bounds on c from diagonal majorants. For our direction use
$$
 \frac1c=\max_{x\ge0}\{2{\bf1}^\top x-x^\top Cx\}
$$
by optimizing the scale on each probability ray. Complete the square in $r^\top x$ and use entrywise nonnegativity of F to discard the uncovered part of each interaction. The exact accounting, with $x=p/c$ for any minimizer p and $A_{ij}=\sum_{B\ni i,j}a_B$, is
$$
\begin{aligned}
 t^2+\sum_B a_B b_B(t)-1/c
 &= (t-r^\top x)^2+\sum_{ij}(1-A_{ij})F_{ij}x_i x_j\\
 &\quad+\sum_B a_B\{b_B(t)-2({\bf1}-t r_B)^\top x_B+x_B^\top F_{BB}x_B\}.
\end{aligned}\tag{1}
$$
All three terms are nonnegative. Each local maximization uses the **same vector in both slots**, with no coupling relaxation. For a singleton its cost is $(1-t r_i)_+^2/F_{ii}$. For W and D at $\gamma=\beta$ the matrices F are diagonal, respectively $8I$ and $10I$. Thus $U_1=50/47$ in both cases.

## 2. Exact minimum order and a quantitative converse

Suppose a minimizing p is strictly positive, hence $Cx={\bf1}$. Join i to j precisely when $F_{ij}>0$. Then
$$
 \boxed{\quad 1/U_k=c\iff F\succeq0\ \text{ and every connected component has at most k sites}.\quad}
$$
Indeed equality in (1) forces a common t and full coverage on every edge. If $A_{ij}=1$, every positive-weight set containing either endpoint contains both. Thus all used sets are unions of components. Since $x_B$ is strictly positive and maximizes its own quadratic, the Hessian condition gives $F_{BB}\succeq0$. This proves necessity, including the possibility of no exact order at a fixed floor. Conversely use the components themselves at $t=r^\top x$. The stationary equations hold on each and positive semidefiniteness proves maximality.

For a positive definite C the largest admissible floor that preserves this PSD condition is
$$ \gamma_*=\min\{\beta,1/(g^\top C^{-1}g)\} $$
with reciprocal infinity at zero. This follows from one rank-one subtraction after conjugation by $C^{-1/2}$. If it is necessary to reduce the floor, **all** pairs with $g_i g_j>0$ then join. Thus on a nonsingular fully active list reducing the floor strictly can cost the entire support size for exactness.

More quantitatively let $D_a=\sum_{ij}(1-A_{ij})F_{ij}x_i x_j$. If F is positive definite then
$$
 \min_a D_a\le U_k-1/c\le
 \min_a\left[D_a+\sum_B a_B h_B^\top F_{BB}^{-1}h_B\right],
 \qquad h_B=F_{B,B^c}x_{B^c}.
$$
For the upper bound use $t=r^\top x$ in (1) and allow unconstrained changes from $x_B$. Completing the square gives the displayed correction exactly for that relaxation. The lower bound requires only entrywise positivity. These are explicit losses at an actual minimizer, useful for auditing a proposed certificate. Evaluating the one-sided bound itself does not need that minimizer.

By 19 any strict saving has a finite witness with full positive minimizing weights and positive definite C. Consequently it suffices to certify $U_k\le50/47$ on every such list with an order and floor allowed to depend on the list. Conversely if the global sign holds, the displayed exact order at $\gamma_*$ works on each such list. To make this useful a uniform structural estimate or a finite stopping argument is still needed. The sign on inactive lists is covered by their active sublists.

## 3. Four sites decide the sign, twenty are required for the exact value

Apply the full floor $\gamma=\beta$ to the 20-site obstruction of 200 with $0<\epsilon\le.01$, $l=\epsilon^2$. That report proves strict positive definiteness and constant rows of C. The floor is a constant rank-one matrix, so F remains positive definite (its constant eigenvalue is strictly positive by the diagonal). All cross-axis entries of F are strictly positive. Hence **exact price needs order twenty**.

For order at most three, every set B has
$$ \sum_{i,j\in B}F_{ij}\le |B|(16+12l). $$
The diagonal is $8+12l$, twin entry 8 and other entries less than one by 200. On a triple there is at most one twin pair, hence off-diagonal sum at most $2(8+2)<3\cdot8$. Summing with the cover weights and using a constant trial vector of total mass $1/B_0$ where $B_0=.94-.24l+.14l^2$, the completion in (1) gives $U_k\ge1/B_0$ (equivalently use the same derivation with that trial vector). Twin sets attain this relaxed price at order two by their identical row sums. Thus even the best order-three test fails.

At order four partition the ten signed labels into five pairs from distinct axes, keeping both twins in each label. For instance match $i+$ to $(i+1)-$ cyclically. Use only $d=1.8\epsilon$ for each of the four cross entries of F inside each set. This **decreases** F there and increases its local maximum. The four-site lower matrix has constant row sum $16+12l+2d$ and is positive definite, with two odd eigenvalues $12l$ and the remaining eigenvalue $16+12l-2d$. Therefore the local maximum uses a constant vector by symmetry and strict concavity. Optimizing t gives
$$
 1/U_4\ge .14(1-6l+l^2)+(16+12l+2d)/20
 = B_0+.18\epsilon>.94.
$$
This proves order four minimal for the sign in this hierarchy. It is distinct from the four **entries** in 206. Here more entries buy a linear margin and a certificate obtained by fractional local optimization.

## 4. Scope and cost

With fixed k there are $O(n^k)$ sets. For given t and PSD local matrices one uses nonnegative quadratic programs and a fractional cover LP. Equivalently test faces by solving the active linear equations and checking nonnegativity, at most $2^k$ subsets per block. With indefinite local matrices the latter enumeration still suffices for the value by retaining stationary feasible solutions on every face including the zero face, solving singular affine feasibility when needed. The outer t can be fixed for a one-sided certificate. Exact global optimization by the vertex method can cost exponentially many vertices. Entries are supplied spectral data. None of these complexities bounds acquisition precision or implies an efficient unrestricted decision procedure.
