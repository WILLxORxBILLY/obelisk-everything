# 171 · A uniform split-spectrum transfer without approximating a product root

[42 directions](README.md) · [Any-spectrum row test](../cross/README.md) · [Independent price](../../support/mixed/README.md)

## 1. What is forced

Here is a necessary condition on **every** cheaper law at $7/172$. It uses the defect of a quadratic matrix identity, so remains valid through multiple roots, at singular matrices and on either side of the hinge. For a product $Z=XY$ of actual trace-four shapes write
$$
 H=\operatorname{tr}(Z)/4,\quad D=\sqrt{\det X\det Y},\quad
 e=\rho(Z^2-2HZ+DI)
$$
with spectral radius $\rho$. The trace H is real. An upper bound such as the operator or Frobenius norm can be substituted throughout the lower bound. Then
$$
 \boxed{ C(X,Y)\ge .14D+[H^2-D-\tfrac65 e]_+.} \tag{1}
$$
For any balanced pair in one Clifford star the residual vanishes, giving the exact price. Indeed $XY+D(XY)^{-1}=2HI$ in the invertible case by the Clifford identity, then extend polynomially by continuity. This explains why the comparison can survive large radius changes. There is no assertion that the factor $6/5$ is optimal.

**Proof.** Write $h=|H|$. The determinant floor suffices unless $h>0$ and $6e<5h^2$. Multiply the product by the sign of H so its eigenvalues have mean h. For each eigenvalue $z=x+i y$, put $r=|z|$. We have $|z^2-2hz+D|\le e$ without any assumption of diagonalizability. Two consequences are
$$
 r^2+D\ge 2hr-e,\qquad h(r-x)\le e.
$$
The first is the triangle inequality. For the second, the imaginary part gives $2|y||x-h|\le e$. Also $y^2\le e$ since the distance of $(z-h)^2$ to the nonnegative real axis is at least $y^2$ (split according to the sign of its real part). For $x\ge h/2$ use $r-x=y^2/(r+x)$. For $0\le x<h/2$ use $r-x\le|y|$. For $x=-u<0$ and $y^2\le u^2+2hu$, adding D cannot decrease $|z(z-2h)|\ge 2hr$. Otherwise $|y|>\sqrt{2hu}$ and $h(r-x)\le h(|y|+2u)\le 2(h+u)|y|$, since $2hu/|y|\le\sqrt{2hu}\le h+2u$.

Let m and s be the first two raw moments of r. With $\delta=m-h\ge0$ we have $h\delta\le e$ and $\delta\le 5h/6$. Therefore
$$
 C=.86s-.72m^2\ge h^2-.86D-.86e+.28h\delta-.72\delta^2
 \ge h^2-.86D-1.18e .
$$
Taking the weaker 1.2 coefficient and the determinant floor proves (1). [Lean](Bridge.lean) checks the last reduction. The complex scalar estimates above are written mathematics.

## 2. What is supplied

Take a common probability on any trace-normalized shapes as in 168. For each shape choose a possibly randomized label from the 42, using any common conditional rule. Each draw generates its own label independently of the other draw. Project to the **same determinant** by using $x=\sqrt{h_i/(1+\sqrt{\det X})}$, with $h_i=2$ or $5/2$ as in 170. This defines the comparison shape $X_0$. Write $H_0=\operatorname{tr}(X_0Y_0)/4$. Neither label nor metric need be physically measured for the bound. We are free to try every such conditional rule.

## 3. The repair that would be required

Define $M_0=[H_0^2-D]_+$ and the nonnegative loss charge
$$
 P=\min\{M_0,\ [H_0^2-H^2+6e/5]_+\}.
$$
Every strict defeat must satisfy, **for every assignment**,
$$
 \boxed{ E P>\mathcal N+E[E_{xy}/(1000x^2y^2)] .} \tag{2}
$$
Indeed (1) gives $C\ge .14D+M_0-P$. Integrate the 170 certificate on the projected law. A loss on a nominally closed hinge costs zero in this test. A splitting is charged against the **same** pair's angular gain before taking the positive part. The original unnormalized problem reduces to this one by the trace-square argument. This condition is independent of the cut obstruction in 168 in the sense that both tests must hold, without an assumption that their costs can be added.

One explicit sufficient tube uses no eigenvalues of the product. Set $b_X=\max(\|X\|_{\rm op},\|X_0\|_{\rm op})$ and $\eta_X=\|X-X_0\|_{\rm op}/b_X$. With $B=b_X b_Y$, the product perturbation is at most $B(\eta_X+\eta_Y)$. Both traces in normalized units are bounded by B, so the squared trace difference costs at most $2B^2(\eta_X+\eta_Y)$. Subtracting the vanishing reference quadratic bounds e by $6B^2(\eta_X+\eta_Y)$, by telescoping the square and the trace multiple. Thus a law with
$$
 \tfrac{92}{5} (E b_X^2)(E b_X^2\eta_X)
 \le \mathcal N+E[E_{xy}/(1000x^2y^2)]
$$
cannot be cheaper. This permits arbitrary splitting and orientations including non-atomic clouds and dependence. Its width shrinks at equality.

## 4. Sharp boundary of the conclusion

The remaining issue is whether some assignment or stronger remainder suffices on every surviving population. For example, arbitrary trace-four spectra can have large quadratic defect even with exact determinant assignment. Take a point with eigenvalues $(4,0,0,0)$. Its self product has $h=4,D=0,e=128$, so (1) pays zero for a true price $.17\cdot256$. The inequality is a lower bound, not an exact reformulation on arbitrary matrices. No product root was enclosed by an empirical margin. For n explicitly given shapes and deterministic labels the Frobenius version requires quadratic many constant-size matrix operations.
