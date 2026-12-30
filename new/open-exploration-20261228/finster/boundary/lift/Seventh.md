# 36c · Even the seventh harmonic fails

[Report 36b](Barrier.md) proves a necessary condition for a particular extension of the [balanced band certificate](README.md). This note rules out the only remaining degree. **No comparison of the form (1) of Report 36b can hold on two-sided neighborhoods of both contact marks, even with arbitrary continuous positive semidefinite harmonic corrections of all degrees.** This obstruction applies already on a single star. It concerns the rooted affine estimate, leaving open different rooted estimates, unexpanded triple constraints and the variational question outside the band.

Use Report 36b's notation, including $s^3=U_D$, $U_W=1$, $w=k_W$. Allow both degree-seven diagonal coefficients
$$
 d=B^{(7)}_{DD}\ge0,\qquad e=B^{(7)}_{WW}\ge0.
$$
The harmonic recurrence gives
$$
 p_7(x)=(715x^7-1001x^5+385x^3-35x)/64 .
$$
In particular $1-p'_7(0)=99/64$. The W contact calculation in Report 36b already included this degree. Since the other odd terms contribute nonnegatively to $r-p$, it strengthens to
$$
 H_W=w,\qquad Z_W+99e/64\le (23w-4)/40.
$$
For D the only additional term in each slack is $-d p_7(m)$. Its weighted row vanishes exactly. In the summed derivative this contributes $-10d p'_7(1/5)$, since the two other tested cosines are held fixed. For the individual angular derivative at $-3/5$ include $-d p'_7(-3/5)$. The linear system has the same coefficient matrix on $C,H,Z,k$ as in 36b, with a changed right side. Solving gives
$$
 C_D=1187s^3/1050-150124d/21875,\qquad k_D=25s^3/9-Kd,
$$
$$
 H_D=317s^3/144-hd,\qquad Z_D=281s^3/144-zd,\qquad
 (K,h,z)=(1144/75,190333/15000,36047/3000).
$$
The [symbolic solver](seventh.py) checks all five equations and the [independent calculation](seventh_replay.py) substitutes both columns with exact seven-degree interpolation.

Reuse the two mixed tests of 36b with $v=19/25$ and $l=\sqrt{3/10}-\sqrt{1/5}$. Their averaged slack has one extra contribution bounded above by $\theta\sqrt{ed}$, where
$$
 \theta=\frac{|v p_7(l)-l p_7(v)|}{v+l}<.032.
$$
The cancellation between these two signed terms matters. The primary proof bounds the polynomial with $.10050<l<.10051$. The replay expands at $.10050$ and bounds $|p'_7|\le8$ on $[0,.11]$ by differentiating the null-power integral of 36b. There the base has modulus at most one and its derivative has modulus at most $1/\sqrt{1-.11^2}<8/7$.

Use Young's inequality with $a=27/500$, $b_*=19/575$, $c_*=99b_*/64$. The three W charges are at most
$$
 aw+b_*Z_W+c_*e\le 73w/1000-b_*/10.
$$
Substitute the new D coefficients in the other charges. The same strictly negative upper bound of 36b remains, plus d times
$$
 \frac{73K}{1000}-\frac{h(1/5-lv)^2}{4a}
 -\frac{z[l v(v-l)]^2}{4b_*}+\frac{\theta^2}{4c_*} < -.009.
$$
Both [primary](seventh.log) and [independent](seventh_replay.log) checks prove the last inequality by rational enclosures. The contradiction follows for every $d\ge0$.

The conclusion includes continuous positive semidefinite corrections initially given without spherical symmetry on the star. Indeed average simultaneously over the orthogonal group on the five-dimensional star space. The left side of (1) stays fixed. To see the harmonic form directly, realize the averaged kernel as an inner product of feature vectors in a Hilbert space. Expand the feature at each mark in spherical harmonics in the vector argument, with probability surface measure. For each degree take the Gram of the corresponding projections in the Hilbert space of square-integrable functions of the sphere. This is a continuous positive semidefinite mark kernel. Its diagonal values sum to the original diagonal by Parseval, since that diagonal is constant over unit vectors at fixed mark. The average of a degree-j harmonic over points with inner product m against a pole is its value at that pole times $p_j(m)$ by stabilizer averaging. Thus the original averaged kernel is exactly the harmonic sum with these coefficient kernels, by orthogonality and Cauchy–Schwarz on the two uniform marginals. The rescalings for degrees two and three in 36b are positive. This also covers arbitrary continuous positive semidefinite corrections on planes restricted to one star.

Run **python3 -B seventh.py** with SymPy and **python3 -B seventh_replay.py** with the standard library.
