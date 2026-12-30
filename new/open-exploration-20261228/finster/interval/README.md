# A two-sided family of supporting inequalities

> **Subsequent result.** The global comparison assumed or left open below has been [certified and replayed](../residual/README.md). This report preserves the argument at its original stage.

**Theorem within the spectral neighborhood.** Assume mean trace one, and for almost every positive-trace point $|w-1/\sqrt2|\le .01$ and $\xi\le .01$. Allow arbitrary orientations, weights and support. Then for every $|\kappa-1/8|\le10^{-6}$ the ten words uniquely minimize $S+\kappa T$ up to a unitary. More quantitatively,
$$
 S+T/8-17/640\ \ge 10^{-6}|T-9/80|+
 \frac{10^{-6}}{256}\left(\int_{t>0}t^2N^2 Q\right)^2,
 \qquad Q=(w-1/\sqrt2)^2+4\xi^2+d^2 .
$$
Here t is the trace of each physical operator, and N is the normalization in [Geometry](../geometry/README.md). This is a certified sufficient interval. Its endpoints are not claimed sharp.

## Deform the certificate

Work with normalized point products as in [the contact proof](../cells/README.md). Let $s$ be their spectral weight. In the kernel write $h_3,s_{21},e_3,h_2,e_2$ for the five Schur polynomials of a product. For each let a bar denote its scalar part in [the angular expansion](../geometry/README.md), and put $f^\circ=f-\bar f$. Use the following explicit perturbation
$$
 H=\frac95 w^2w'^2-\frac13 h_3^\circ-\frac43 s_{21}^\circ
       +\frac{25}3 e_3^\circ+2h_2^\circ+2ww'e_2^\circ.
$$
Replace $K$ by $K+\epsilon H$, $L$ by $L+\epsilon s^2$. This changes the trace-four target to $34/5+(144/5)\epsilon$. The first term adjusts the normalized scalar baseline exactly. Subtracting scalar parts leaves its residual unchanged. The coefficient of the 20-dimensional piece also stays unchanged as $-(4/3)(3/2)ww'+2ww'=0$.

One way to derive H is to keep the coefficient of the linear trace fixed, use constants for the cubic and complete quadratic terms, cancel level 20 with the exterior quadratic coefficient and then subtract the scalar parts. Require the target $s^2$ and its w derivative at the three continued contacts. The resulting linear equations admit the displayed solution. In particular the new values in trace-four units are $50+144\epsilon$ and $2+16\epsilon$ twice. The other first-order terms vanish as well.

[perturb.py](perturb.py) generates both coefficient tables directly from this formula and the pinned certificate. The exact contact and characteristic-polynomial checks pass at $\epsilon=\pm10^{-6}$ including the same scalar reserve. The [directed cell tests](../cells/README.md) apply separately at the two endpoints. Only the polynomial coefficients change, together with the term $\epsilon s^2$, which contributes $2\epsilon s$ in the slopes and $16\epsilon r^2$ at $s=4r$. The proof on the central spectral strip adds $\epsilon$ to its quadratic coefficient. [Output](replay.log) records both full tests. Run `sh replay.sh /absolute/path/to/eleven/kernel_all.json` here.

Interpolation proves the whole interval. Truncation and the scalar reserve give each inequality with its own baseline multiplied by $(\int t_+^2)^2\ge1$ plus the stated squared penalty. Drop the factor and take the stronger endpoint for the absolute deviation bound. The same rigidity proof works at both endpoints since the scalar reserve is present at each and the [word orbit theorem](../kernel/README.md) holds there. [Stability.lean](Stability.lean) checks the last scalar implication and the following transfer estimate with Mathlib v4.36.0. [Axiom output](lean.log).

## What a rigorous outer comparison would entail

If the unperturbed pair gap is at least $m>0$ for all admissible normalized pairs with either point outside this neighborhood, the **unrestricted** conclusion follows for $|\epsilon|\le\min(10^{-6},m/1024)$. Indeed $|s^2-H|\le1024$ on the entire normalized domain. To check the generous constant, $s\le2$, so the degree-two complete and exterior traces have absolute value at most 4, the analogous degree-three traces at most 8 and $|s_{21}|=|e_1h_2-h_3|\le16$. Each scalar part has magnitude at most one from the explicit scalar polynomials with $0\le w\le1$, $|\operatorname{tr}X^3|\le1$. Substitute in H. Thus a rigorous **single** strict outer estimate would already yield a nondegenerate global interval and a quantitative size bound. The same reasoning works with a positive lower bound on the compact exterior including its boundary. No such certified m is used here.
