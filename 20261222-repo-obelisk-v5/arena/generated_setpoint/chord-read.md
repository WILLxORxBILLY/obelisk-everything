# Recovering a chord from grounded-sphere measurements

With one grounded sphere in a homogeneous free three-dimensional medium, a pair of self returns and one cross return give the ambient chord between two point stations. The sphere's location and radius cancel. Compare two congruent transverse station pairs inside the original pads. Their chords differ on the cone and tie on a plane or a circular cylinder at any fixed rolling angle.

## The chord identity

For stations $X,Y$ outside the sphere of center $Z$ and radius $b$, let $H(X,Y)$ be the reference-minus-loaded monopole potential at $X$ from a unit source at $Y$. Write $w_{XY}=1/(4\pi g H(X,Y))$ for a common positive gain $g$. The Kelvin image gives, with $F(X)=|X-Z|^2-b^2$,

$$4\pi H(X,Y)=\frac{b}{\sqrt{F(X)F(Y)+b^2|X-Y|^2}}.$$

On the diagonal $F$ is positive and $w_{XX}=F(X)/(gb)$. Thus

$$K(X,Y)=w_{XY}^2-w_{XX}w_{YY}=\frac{|X-Y|^2}{g^2}.$$

The gain must be common across the two self measurements, the cross measurement and the two station pairs. The ordering of the $K$ values and their ratio require only that common calibration. The reference subtraction cancels the singular self term before the point limit. The identity uses the single grounded sphere and the transparent homogeneous background.

## A grounded plane gives the same chord read

Replace the sphere with one grounded plane in the same otherwise free homogeneous medium. Let $Y^*$ be the reflection of $Y$ across the plane, and let $h_X,h_Y$ be the distances of the stations to it on the same side. The negative image has unit strength, so $4\pi H(X,Y)=1/|X-Y^*|$ and $w_{XX}=2h_X/g$. Reflection preserves tangential displacement and changes the squared normal displacement from $(h_X-h_Y)^2$ to $(h_X+h_Y)^2$. Hence

$$K(X,Y)=\frac{|X-Y^*|^2-4h_Xh_Y}{g^2}=\frac{|X-Y|^2}{g^2}.$$

The plane reproduces the chord statistic exactly on the same host. The statistic alone cannot identify the grounding object's shape or position. A flat or cylindrical host still gives the tie below with either grounding object.

## Two equal developed displacements

Use developed Cartesian coordinates $(U,V)$, with the original pad centers at $(\sqrt2p,0)$ and $(\sqrt2q,0)$ for $p=3/8$ and $q=1/2$. At each center take the two stations $(U,\pm v)$ with $v=a/2$ and $a=1/1024$. Each pair has the same developed displacement $(0,2v)$ and lies inside its existing square pad.

On a plane the squared chord is $4v^2$ at both pairs. A circular cylinder of radius $R$ in any fixed rolling direction resolves a developed displacement into axial and circumferential components $(\Delta_\parallel,\Delta_\circ)$. Its squared chord is $\Delta_\parallel^2+4R^2\sin^2(\Delta_\circ/(2R))$, which depends only on the displacement. This gives an exact tie regardless of cylinder radius, rolling angle or the sphere fitted in that fixture.

On the cone the two stations have the same cylindrical radius $\sqrt{U^2+v^2}/\sqrt2$ and azimuths $\pm\sqrt2\arctan(v/U)$. The ambient chord at depth coordinate $U$ is

$$d(U)=\sqrt2\sqrt{U^2+v^2}\sin\bigl(\sqrt2\arctan(v/U)\bigr)=\sqrt2v\frac{\sin(\sqrt2t)}{\sin t},\qquad t=\arctan(v/U).$$

The function $x\cot x$ strictly decreases for $0<x<\pi$, since its derivative is $(\sin x\cos x-x)/\sin^2x<0$. Thus the logarithmic derivative $\sqrt2\cot(\sqrt2t)-\cot t$ is negative for $0<t<\pi/2$. As $U$ increases, $t$ decreases and $d(U)$ strictly increases. Consequently $K$ at the deeper pad strictly exceeds $K$ at the shallower pad for every permitted sphere. At fixed $p,q$ the unscaled squared-chord gap is

$$d(\sqrt2q)^2-d(\sqrt2p)^2=\frac{56}{27}v^4+O(v^6),$$

At the original aperture the rational replay puts the squared-chord gap between $1.17897\times10^{-13}$ and $1.17898\times10^{-13}$, and the fractional difference of the squared chords between $1.235\times10^{-7}$ and $1.238\times10^{-7}$. Strict separation follows from monotonicity independently of the expansion.

## The same two chord readings determine the opening angle

Keep the independently measured slant distances $U_p,U_q$ from the apex and the offset $v$ fixed. Allow the cone's half-angle $\beta$ to vary. Let $k=1/\sin\beta$, $R_i=\sqrt{U_i^2+v^2}$ and $t_i=\arctan(v/U_i)$. Rolling the development onto a right circular cone puts the two stations at cylindrical radius $R_i/k$ and azimuths $\pm k t_i$. Thus $d_i=2R_i\sin(k t_i)/k$. The two measured values of $K$ give their ratio without knowing the gain or the sphere,

$$\sqrt{K_q/K_p}=\frac{R_q}{R_p}\frac{\sin(k t_q)}{\sin(k t_p)}.$$

Here $t_q<t_p$. The derivative of the logarithm of the right side is $t_q\cot(k t_q)-t_p\cot(k t_p)>0$ since $x\cot x$ strictly decreases on $(0,\pi)$. The measured ratio therefore selects exactly one half-angle in the registered range $1\le k<\pi/t_p$, provided the data fall in its image and the two pads belong to unambiguously registered patches on a single nappe. For the entire squares it suffices that $k\arctan(a/(U_p-a))<\pi$. A flat sheet is the endpoint $k=1$. Any fixed circular cylinder gives the same chord at both sites by translation. The ratio at $45^\circ$ identifies that opening among the admissible right cones. The shape family, the slant coordinates relative to the apex, and the common physical response are inputs. A general surface can agree at these stations. Small changes of angle can have arbitrarily small effects, so finite precision gives an angle interval.

This cylindrical comparison concerns a homogeneous medium with stations on an actual rolled sheet. Splitting a solid cylinder's meridian along the conical interface and imposing the same boundary law there can reproduce the conical fixture itself. That different use of “cylinder” supplies no comparison of these embeddings.


The rational replay encloses the 45° squared-chord gap and separates 30°, 45° and 60° at the registered aperture. The gap at gain one is about $1.179\times10^{-13}$, or $1.236\times10^{-7}$ relative to the smaller squared chord. Finite subpads average before reciprocal conversion, so the point identity requires a point-equivalent error budget. This is ambient ranging in a registered geometry. [Exact replay](chord_read.py)
