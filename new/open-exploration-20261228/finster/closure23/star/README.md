# 143 · Every active neighborhood must span the star

[Actual pair formula, 16](../../support/codes/README.md) · [Minimizing supports, 19](../../support/rank/README.md) · [Finite rank, 26](../../joint/cutoff/README.md) · [Rooted cap inequality, 42](../../triple/caps/README.md) · [Earlier support control, 141](../../contact22/force/README.md)

**Theorem.** For balanced matrices in one Clifford star at $\kappa=7/172$, allow arbitrary dependence of radius and direction, arbitrary weights and the trace normalization of Report 15. At any finite global minimizer the partners with open or exactly contacting discriminant at **each** site, including the site itself, span all five angular directions. Each site needs at least **five other** such partners. When all sites are nonsingular and all distinct products are at the determinant floor, the signed contact normals at every site must positively span its entire four-dimensional tangent space. These conclusions are necessary also for any unrestricted minimizer of this form. They apply to a minimizer in the star if a strict defeat exists in the star, by §1 below.

A quantitative obstruction holds for mixed open and closed contacts. Every tangent escape from the proper walls with zero smooth first variation requires more than $1/500$ of directional second moment in the smooth partners. The proof uses the actual common population, including its row prices, and allows both signs of the contact. Testing just a first derivative at a clipped contact would miss the constraint.

## 1. Hypotheses and notation

Write $\Gamma$ for a common Clifford realization with five Hermitian generators and $\{\Gamma(u),\Gamma(v)\}=2(u\cdot v)I$. Use trace-one points $(I+\Gamma(u_i))/4$ with $a_i=|u_i|^2\ge1$. Put $g_i=a_i-1$, $\beta=7/50$, $G=\sum p_jg_j$ and $t_{ij}=u_i\cdot u_j$. In units $L=64(S+\kappa T)/(1+4\kappa)$ the pair table is
$$
 C_{ij}=\beta g_i g_j+[D_{ij}]_+,\qquad D_{ij}=(1+t_{ij})^2-g_i g_j.
$$
Thus $D_{ii}=4a_i$. Use strictly positive masses p, merging coincident points. All costs include independent resampling of both slots with replacement.

It suffices that the finite law has common rows $\sum_j p_j C_{ij}=c\le47/50$ and that each $u_i$ locally minimizes the single inserted point's price against p over $|u|^2\ge1$. A global minimizer has these properties by first variation. W supplies the price ceiling. Minimization on a fixed star is legitimate by the compact support argument of 19. Its support has PSD price by second variation. The local positive-index bound of [26](../../joint/cutoff/README.md) gives finite rank there, since a bounded set of radii admits a finite cap cover with bounded rank in each piece. Equivalently each point has a neighborhood where all pair discriminants are strictly positive by continuity at self contact, so the table there is polynomial of bounded separable rank. A finite subcover bounds the dimension of the span of the Gram vectors. Carathéodory gives a finite minimizing probability. If a particular supported point is required, its potential against that compressed law is still c by the common Gram mean. Here the graph statement counts neighbors of the **finite law's own sites**. It does not require that a preassigned point be retained.

## 2. A uniform strictly positive stress

Fix i. Suppress i in $a=a_i$, $u=u_i$, $t_j=t_{ij}$. Use slopes $\lambda_j=1$ on openings $D_{ij}>0$, zero on $D_{ij}<0$, and in $[0,1]$ on contacts. Put
$$
 m=\sum p_j\lambda_j,\quad h=\sum p_j\lambda_j g_j,\quad
 d=h-\beta G,\quad s=\sum p_j\lambda_j t_j^2 .
$$
Any solution of the first-order system
$$
 \sum p_j\lambda_j(1+t_j)u_j=r u,\quad
 r=d+\rho,\qquad \rho\ge0,\quad \rho(a-1)=0 \tag{1}
$$
satisfies **$r>1/500$**. Such solutions exist by first variation. Indeed the directional derivative divided by two is the maximum of the linear forms with vectors $\sum p_j\lambda_j(1+t_j)u_j-du$. If their compact convex set missed the outward ray $\{\rho u:\rho\ge0\}$ at $a=1$, or zero at $a>1$, strict separation would give a feasible descending direction. The tangent case at the inner sphere is feasible on a straight line. For simultaneous motions at a global finite minimum, the same separation in the product of the tangent cones gives one **symmetric choice** $\lambda_{ij}=\lambda_{ji}$. Each undirected edge enters the global derivative once with the two endpoint variations added before taking the maximum. Divide each vector equation by its positive common factor $4p_i$.

To prove the quantitative bound, use the nonnegative common table C. For every list of coefficients $0\le f_j\le1$ write $m_f=\sum p_j f_j,\ h_f=\sum p_j f_j g_j$. Its independence and constant rows give
$$
 c m_f\ge\sum_{jk}p_jp_k f_j f_k C_{jk}
 \ge m_f^2+(m_f+h_f)^2/5-(43/50) h_f^2 . \tag{2}
$$
Indeed remove the clipping, retain the nonnegative squared first moment and use trace Cauchy on $\sum p_j f_j u_j u_j^\top$. In particular $c\ge\beta G^2$ and $c\ge1+(1+G)^2/5-(43/50)G^2$. The last bound is concave in G. Checking the endpoints on $[0,1]$ and $[0,7/5]$, then using the determinant floor for $G\ge7/5$, gives $G\ge1$ and $c\ge27/100$. The individual row floor gives $a\le1+c/(\beta G)<8$.

Dot (1) with u, then expand its row price. Clipped values are unchanged by any slope choice at zero, so
$$
 c=m+(a+1)r-s.
$$
If $r\le1/500$ we get
$$
 m\ge c-9/500,\qquad h\le\beta G+1/500\le .73c+1/500\le .8m,
$$
where $.73^2(27/100)>\beta$. For $f=\lambda$, (2) now gives $cm\ge1.09m^2$ by testing $h/m=0,.8$ in a concave quadratic. But $1.09(c-9/500)>c$ on this range. This contradiction pays for a strictly positive stress.

## 3. A second-order separation at every root

Let $O=\{j:D_{ij}>0\}$ and let $Z$ contain the singular contacts $D_{ij}=0,\ 1+t_j=0$. Let H be the other contacts. For each unit tangent vector v with
$$
 u\cdot v=0,\qquad (1+t_j)(u_j\cdot v)\le0\quad(j\in H),
$$
and zero opening derivative
$$
 \sum_{j\in O}p_j(1+t_j)(u_j\cdot v)=0 , \tag{3}
$$
we claim
$$
 \boxed{\quad\sum_{j\in O\cup Z}p_j(u_j\cdot v)^2>1/500.\quad} \tag{4}
$$
Use the motion $u+\epsilon v+\epsilon^2 w$ for arbitrary w. At $a=1$ first take $1+2u\cdot w>0$, then pass to the closed half-space by continuity of the coefficient. At $a>1$ all w are feasible. Every proper contact has nonpositive linear increment, and every singular one has zero. The first derivative is therefore zero by (3). Slopes on strictly decreasing contacts must be zero in the second-order calculation. Keep all neutral slopes free. The coefficient of $\epsilon^2$ in the potential is the maximum over this reduced slope box of
$$
 B_\lambda+2w\cdot A_\lambda,\qquad
 B_\lambda=\sum p_j\lambda_j(u_j\cdot v)^2-d,\quad
 A_\lambda=\sum p_j\lambda_j(1+t_j)u_j-du .
$$
This follows by direct expansion of each quadratic and the one-sided clipping rule. Since the linear coefficient vanishes, that maximum is nonnegative for every allowed w.

There must be a single slope choice with $A_\lambda=\rho u$ and $B_\lambda\ge\rho$, where $\rho$ obeys (1). To prove it, the compact convex image $(A_\lambda,B_\lambda)$ must intersect the closed cone $(\rho u,b)$ with $b\ge\rho$ and allowed $\rho$. Otherwise strict separation gives $(x,t)$ strictly negative on the image and nonnegative on the cone. Thus $t\ge0$ and at $a=1$, $x\cdot u+t\ge0$. If t is zero, increase it slightly, keeping strict negativity by compactness. Then $w=x/(2t)$ is allowed and makes the maximum strictly negative. This contradiction proves intersection. Consequently
$$
 \sum p_j\lambda_j(u_j\cdot v)^2\ge d+\rho=r>1/500 .
$$
Proper neutral contacts contribute zero, strict decreasing contacts were discarded, and the other slopes are at most one. This proves (4).

Project the vectors $(1+t_j)u_j$, $j\in H$, onto the orthogonal complement of the span of the opening and singular-contact vectors. They must **positively span** that entire complement. Otherwise a unit vector v in it belongs to the polar cone and satisfies all the preceding premises, including (3) since $i\in O$, yet the left side of (4) is zero. In particular the whole active set spans five dimensions and, in an all-floor nonsingular off-diagonal table, the proper contacts positively span the four tangent dimensions.

If the span of openings and singular contacts has dimension $b<5$, positive spanning requires at least $6-b$ proper contacts. If $b=5$ and there are only five active sites including i, these five are linearly independent. At $a>1$ equation (1) then forces $r=p_i(1+a)$ and $\lambda_j(1+t_j)=0$ for every other active site. Any nonzero such slope has $g_j=0$, hence $r=p_i(a-1)-\beta G$, impossible. At $a=1$ every partner is active. In fact $c\ge \beta G^2+4\sum p_i^2\ge .14+4/n$ gives $n\ge5$, and equality with $n=5$ requires $G=1$, equal masses and all $a_i=1$, incompatible. This proves the degree bound in all cases.

## 4. Controls and scope

[Direct check](check.py) · [All rows](degree.csv) · [Hamming and price replay](replay.py) · [Scalar Lean checks](Star.lean) · [Axiom output](lean.log)

In W and D all open interactions are self interactions. On their positive-sign proper contacts use common slopes $17/40$ and $67/150$ respectively, with zero on W's negative antipodal wall. Equation (1) then has stresses $3/10$ and $121/400$. In each row the positive-sign tangent normals span four dimensions and have zero sum. Thus neither geometry is discarded.

A regular simplex on six sites at $a=5/3$ has exactly five proper wall neighbors, pair product $t=-1/3$ off the diagonal and no singularity. Its common slope $16/25$ is strictly inside the clipping interval. It is a strict **local** minimum of each insertion potential. Indeed the five wall gradient vectors are proportional to $u_j-u_i$, $j\ne i$, a basis. The interval of slopes around that common value gives a full neighborhood of zero among the active subgradients, hence a strict positive linear increase in every unit direction, uniform by compactness. Its price is $88/75$, above the threshold. This shows the positive-spanning count is tight for the local geometry. It does not prove a minimum degree of exactly five among possible lower-price contenders.

For the [17-site carrier of 141](../../contact22/force/README.md) the sixteen ordinary rows have active rank one or two. None can be part of a closed star minimizer **on that list**, for any weights. The separate result of 141 excludes all minimizing extensions of that carrier even beyond the star. The present necessary condition applies site by site on other arbitrary balanced stars as well. An ambient direction in a general two-plane family can change the wedge term of the price, so the same argument has no automatic implication for split or arbitrary-plane populations.
