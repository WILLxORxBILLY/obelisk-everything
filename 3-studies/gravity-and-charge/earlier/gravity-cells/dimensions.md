# Which round screens fit a square table?

**Conditional dimension test.** Let a round screen have dimension $m\ge1$ and spacetime dimension $D=m+2$. Give each address of an ordered square table the same fixed screen area. Average a fixed write on its diagonal over the whole table. In the spherical metric below, a nonzero response of this kind has vanishing angular Ricci tensor **if and only if $m=2$**, hence $D=4$. The dimension follows from the compatibility of the table, the area assignment and the vacuum condition. Each is an input.

## From the port to a power of radius

The [selector](Selection.lean) applies in any real inner-product space. Take $m+1$ spatial coordinates and a radial unit vector $s$. For $x=\rho s+y$ with $y\perp s$, set $a=\tau+\rho$ and $b=\tau-\rho$. The Lorentz quadratic form is $ab-\|y\|^2$. The selected increment is $d\,b(1,s)$ with $d>0$, so it adds $2d\,b$ to $a$ and leaves $b,y$ unchanged. This calculation uses no higher-dimensional Pauli representation.

Assume the same incident history and radial alignment on each layer at fixed advanced time $v$. On a square of $n^2$ addresses, one event writing at all $n$ equal pairs contributes gain $2d/n$. For $k(v)$ identical additive events the cumulative gain is $u=2d\,k(v)/n$. The [selection argument](selection.md) specifies the averaging and support assumptions.

Let $\sigma$ be the unit round metric, $\Omega_m$ its total area and $r>0$ the area radius. Assign area $\Omega_m h^m$ to each address at fixed resolution $h$. Then
$$
\Omega_m r^m=\Omega_m h^m n^2,\qquad
r=h n^{2/m},\qquad
u(v,r)=C(v)r^{-m/2},\qquad C(v)=2d\,k(v)h^{m/2}.
$$
The finite identity holds at layer radii. For the continuum test assume this smooth power law, or a limit on dense layers with this coefficient and a smooth metric. Derivatives require control beyond a finite sample. If packet energy is $\varepsilon_h$ and $k(v)\varepsilon_h$ tends to a fixed energy, a finite nonzero response requires $d_h h^{m/2}/\varepsilon_h$ to tend to a finite nonzero constant. The [four-dimensional protocol](protocol.md) uses $2d=1$ and $\varepsilon_h=h$. Extending $r=hn$ to all $m$ would change the area assignment.

Use the same cotangent identification as in the [port calculation](Port.lean). Put $\tau=V,\ \rho=V+R$ and $\|y\|^2=r^{-2}\sigma^{AB}P_AP_B$. Then $-(a+ub)b+\|y\|^2=2VR+(1-u)R^2+\|y\|^2$. Reading this as the inverse metric fixes the line element
$$
g=-f\,dv^2+2\,dv\,dr+r^2\sigma,\qquad f=1-u(v,r).
$$
The angular ruler and the normalization of the mixed term are part of the model.

## Compute the connection and curvature

Use upper-case letters for angular coordinates. In the $(v,r)$ block the inverse has entries $g^{vv}=0$, $g^{vr}=1$, $g^{rr}=f$. Inserting these and $g^{AB}=r^{-2}\sigma^{AB}$ into the Levi-Civita formula gives, up to lower-index symmetry,
$$
\Gamma^v_{vv}=f_r/2,\quad
\Gamma^r_{vv}=(ff_r-f_v)/2,\quad
\Gamma^r_{vr}=-f_r/2,
$$
$$
\Gamma^v_{AB}=-r\sigma_{AB},\quad
\Gamma^r_{AB}=-rf\sigma_{AB},\quad
\Gamma^A_{rB}=\delta^A_B/r,\quad
\Gamma^A_{BC}=\widehat\Gamma^A_{BC}(\sigma).
$$
All omitted components vanish. For example, the first two angular terms come from $-g^{ir}\partial_r g_{AB}/2$ for $i=v,r$.

In
$$
R_{AB}=\partial_i\Gamma^i_{AB}-\partial_B\Gamma^i_{Ai}
+\Gamma^i_{ij}\Gamma^j_{AB}-\Gamma^i_{Bj}\Gamma^j_{Ai}
$$
the purely angular terms give $(m-1)\sigma_{AB}$ by unit sectional curvature. The first derivative contributes an additional $-(f+rf_r)\sigma_{AB}$ and the second adds zero. The base connection has zero trace in its base indices, and $\Gamma^i_{ir}=m/r$ including angles. Thus the third term adds $-mf\sigma_{AB}$. The two mixed contractions in the last term add $2f\sigma_{AB}$. Summing gives
$$
R_{AB}=\big[(m-1)u+ru_r\big]\sigma_{AB}
=\left(\frac m2-1\right)u\,\sigma_{AB}
$$
for the square-table power. This proves the claim wherever $u\ne0$. A flat control with $u=0$ passes in every dimension.

For general $u$, vanishing angular Ricci means $\partial_r(r^{m-1}u)=0$, hence $u=\mu(v)r^{1-m}$ on each connected radial interval. The base connection above gives base Ricci entries $-f_{rr}/2$ in $vr$, $ff_{rr}/2$ in $vv$, and zero in $rr$. In the full metric the angular trace adds $m\Gamma^r_{ij}/r$ to these base entries, with $\partial_r(m/r)$ cancelled by the squared angular connection in $rr$. Therefore
$$
R_{vr}=(u_{rr}+m u_r/r)/2,\quad
R_{vv}=-f R_{vr}+m u_v/(2r),\quad R_{rr}=0.
$$
The mixed angular components vanish by round symmetry, including reflection. Substitution leaves only $R_{vv}=m\mu'(v)/(2r^m)$. The scalar curvature vanishes. A constant $\mu$ thus gives vacuum, and a varying $\mu$ permits pure ingoing null stress. This condition tests angular **Ricci**, as required in vacuum without a cosmological constant or for trace-free null dust. Zero angular stress for general matter alone would be weaker.

The static higher-dimensional comparator is the Schwarzschild–Tangherlini metric in [Emparan and Reall, §3.2, equations 28–29](https://arxiv.org/pdf/0801.3471#page=11). Its exponent $D-3=m-1$ agrees, after $dt=dv-dr/f$ where $f\ne0$. For $m=1$ the matched response is independent of radius. No decaying mass term follows there.

## Dependence on the microscopic choice

If $n^p$ addresses carry equal area and $n^q$ respond with equal gain, then the attenuation is $n^{q-p}$ and the radial power is $r^{-m(1-q/p)}$. Angular vacuum demands $q/p=1/m$. A table with $p=m$ and $q=1$ passes this test in any chosen dimension, with no attenuation for $m=1$. Even on a square, a layer-dependent gain $d(n)\propto n^\delta$ changes the compatibility equation to $m(1-\delta)/2=m-1$. Changing the area per address with layer can likewise alter the exponent. These alternatives show why the result depends on the same gain across layers, the selected coincidence support and the area calibration. The local cone theorem by itself allows every $m$.

[dimensions.py](dimensions.py) differentiates the coordinate metric in a stereographic chart for $m=1,\ldots,5$ and checks every Ricci component at its angular origin for arbitrary $v,r,u(v,r)$. It then tests both response powers. The [exact output](dimensions.log) is a finite cross-check of the paper derivation above. Run with SymPy 1.14.0 using `/usr/bin/python3 -B -W error dimensions.py`.
