# External Mathematical Passes & Owner Clarifications from Antigravity Session `ef4ca737` (2026-11-13 to 2026-11-14)
Extracted verbatim from `/Users/will/.gemini/antigravity/brain/ef4ca737-cfb2-4b47-bc5f-e711ed6a58af/.system_generated/logs/transcript_full.jsonl`.

## Step 400 (USER_INPUT · 2026-11-14T00:16:52Z)

<USER_REQUEST>
# Mathematical and Physical Analysis of the Cone–Cylinder System

Central result: The proposed cylinder is an exact geometric consequence of the two reference-ray intersection rules. It is not, by itself, a dynamically invariant region for ordinary wave, diffusion, or Schrödinger propagation.

There is, however, a precise class of local transport laws under which the cylinder is invariant without a reflecting outer wall. The distinction is between geometric reachability, dynamical invariance, and physical confinement.

Three findings are especially important:

1. The 45° cone creates an exact symmetry between the horizontal and vertical reference distances. That symmetry depends on the cone slope and the effective propagation metric.
2. The same 45° geometry makes specular reflection particularly unfavorable for confinement: downward rays become outward rays, and inward rays become upward rays.
3. Axial symmetry in three spatial dimensions introduces a nontrivial radial Jacobian, so a two-dimensional cross-section is geometrically faithful but not dynamically equivalent to a three-dimensional system.

The analysis below treats the reference rays strictly as geometric constructions, not transport channels.

# A. Pure Geometry

## A1. Definitions and the exact intersection theorem

Introduce

\\[ y=1-h,\qquad 0\<y\leq1, \\]

so that the reference surface is

\\[ K=\\{(x,h):r=y,\ 0\leq h<1\\}, \qquad r=\\|x\\|. \\]

The exterior is

\\[ E=\\{(x,h):0\leq h<1,\ r\geq1-h\\}. \\]

The candidate active region is

\\[ C=\\{(x,h):0\leq h<1,\ 1-h\leq r\leq1\\}. \\]

For \\(d=1\\), this is a pair of wedges on opposite sides of the vertical axis. For \\(d=2\\), it is the three-dimensional region between the sloping cone and the outer cylinder.

Meridional geometry, schematic. The candidate region lies between the cone and the outer cylindrical horizon. The two reference arms are orthogonal; their intersection points with the cone are distinct.

Let \\(p=(r,h)\in E\\), with \\(r>0\\).

The downward ray is

\\[ D_p(t)=(r,h-t),\qquad 0\leq t\leq h. \\]

It meets the cone when

\\[ r=1-(h-t), \\]

hence

\\[ t_D=r+h-1. \\]

This intersection exists within the allowed height interval precisely when

\\[ 0\leq r+h-1\leq h. \\]

The first inequality is already guaranteed by exteriority. The second becomes

\\[ r\leq1. \\]

The across-ray is

\\[ A_p(\lambda)=(\lambda r,h), \qquad 0\leq\lambda\leq1. \\]

It meets the cone at

\\[ \lambda=\frac{1-h}{r}. \\]

Since \\(r\geq1-h>0\\), this always belongs to \\([0,1]\\).

Therefore:

\\[ \boxed{ D_p\cap K\neq\varnothing \quad\land\quad A_p\cap K\neq\varnothing \iff 1-h\leq r\leq1. } \\]

This is the exact cylinder theorem.

It holds for every horizontal dimension \\(d\geq1\\). Dimension changes the measure and topology of the region, not the intersection inequalities.

### The two landing points

Define the excess departure

\\[ \delta=r-(1-h)=r+h-1. \\]

The reference-ray landing points are

\\[ p_D=(r,1-r), \qquad p_A=(1-h,h). \\]

Their horizontal and vertical travel distances are both

\\[ \boxed{L_D=L_A=\delta.} \\]

Thus the cone is the hypotenuse of a right isosceles reference triangle with legs \\(\delta\\).

This equality is the specific geometric significance of the 45° slope.

## A2. Boundary cases and the finite cone

| Position                  | Down-ray                    | Across-ray                     | Interpretation                   |
| ------------------------- | --------------------------- | ------------------------------ | -------------------------------- |
| \\(1-h\<r<1\\)            | Hits slanted surface        | Hits slanted surface           | Strictly inside candidate region |
| \\(r=1,\ 0\<h<1\\)        | Hits base rim at \\(h=0\\)  | Hits slanted surface           | Outer cylindrical horizon        |
| \\(r>1\\)                 | Misses finite cone          | Hits slanted surface           | Exterior beyond cylinder         |
| \\(r=1-h,\ 0\<h<1\\)      | Starts on cone              | Starts on cone                 | Zero-length intersection         |
| \\(h=0,\ r=1\\)           | Starts at rim               | Starts at rim                  | Degenerate bottom boundary       |
| \\(h=0,\ r>1\\)           | Misses                      | Hits rim when projected inward | Outside candidate cylinder       |
| \\(h\to1^-,\ r>0\\) fixed | Hits below, if \\(r\leq1\\) | Hits at radius tending to zero | Singular limiting geometry       |

Three distinctions matter.

First: if an intersection must occur at strictly positive travel distance, points already on the cone do not qualify. The strict two-ray intersection region is

\\[ 1-h\<r\leq1,\qquad h>0, \\]

when the base rim counts. If the rim is excluded from the slanted-surface target, replace \\(r\leq1\\) by \\(r<1\\).

Second: the base rim is different from the base plane. At \\(h=0\\), all exterior points have \\(r\geq1\\), but only \\(r=1\\) belongs to the finite cone.

Third: at \\(h=1\\), the horizontal ray would meet the axis only at the excluded apex. However, a downward ray started at \\(h=1\\) and \\(0\<r\leq1\\) could still meet the lower cone. Thus extending the system to \\(h\geq1\\) does not make both intersection tests fail identically. The horizontal test fails, while some downward intersections remain possible.

## A3. Two important distance corrections

The departure variable is

\\[ \delta=r+h-1. \\]

Since the line supporting the cone has unit normal

\\[ n=\frac{(1,1)}{\sqrt2}, \\]

the perpendicular Euclidean distance to the infinite supporting line is

\\[ \boxed{d\_\perp=\frac{\delta}{\sqrt2},} \\]

not \\(\sqrt2\\,\delta\\).

The quantity

\\[ \sqrt2\\,\delta \\]

is instead the distance between the two reference landing points \\(p_A\\) and \\(p_D\\).

Moreover, the nearest point on the finite cone must remain on the permitted line segment.

The perpendicular foot has height

\\[ h\_\perp=\frac{1+h-r}{2}. \\]

Consequently the actual distance to the finite cone is

\\[ \operatorname{dist}(p,K)= \begin{cases} \delta/\sqrt2,&r\leq1+h,\\\\[2mm] \sqrt{(r-1)^2+h^2},&r>1+h. \end{cases} \\]

All points inside the candidate cylinder satisfy the first case. Far outside it, the nearest point can instead be the base rim.

This distinction becomes important when constructing distance-dependent potentials or absorption laws.

## A4. Changing the cone slope

Let the cone have slope \\(s>0\\):

\\[ r=s(1-h)=sy. \\]

Its base radius is then \\(R_0=s\\), with unit height.

Define

\\[ \delta_s=r-sy. \\]

The across-ray travels distance

\\[ L_A=\delta_s, \\]

whereas the down-ray travels

\\[ L_D=\frac{\delta_s}{s}. \\]

The exact two-ray region becomes

\\[ \boxed{sy\leq r\leq s.} \\]

Thus a finite cylinder still arises for every positive slope, with radius equal to the cone's base radius.

What is special about \\(s=1\\) is not the existence of that cylinder, but the equality of the two orthogonal reference lengths.

### Introducing the metric ratio \\(c\\)

To make the horizontal-versus-vertical ratio unambiguous, define

\\[ d\ell_c^2=c^2dr^2+dh^2. \\]

Then

\\[ L_A^{(c)}=c\delta_s,\qquad L_D^{(c)}=\frac{\delta_s}{s}, \\]

so

\\[ \boxed{ \frac{L_A^{(c)}}{L_D^{(c)}}=cs. } \\]

The effective 45° condition is therefore

\\[ \boxed{cs=1.} \\]

For anisotropic wave propagation, this metric may be interpreted as a travel-time metric, normalized so \\(c=v_h/v_r\\).

The equality \\(s=c=1\\) is only one point on the self-symmetric curve \\(cs=1\\).

If \\(c\\) instead denotes horizontal speed divided by vertical speed, the corresponding condition is \\(s=c\\). The result is identical after translating conventions.

## A5. Euclidean symmetry versus Lorentz geometry

Set

\\[ \theta=\arctan\frac{r}{y}. \\]

The proposed tilt measure is exactly

\\[ T=\frac{r-y}{r+y} =\tan\left(\theta-\frac{\pi}{4}\right). \\]

In the exterior,

\\[ 0\leq T<1. \\]

It is dimensionless, invariant under simultaneous scaling \\((r,y)\mapsto(\lambda r,\lambda y)\\), and separates relative angular departure from absolute distance.

The proposed hyperbolic quantity is

\\[ Q=r^2-y^2 =(r-y)(r+y). \\]

For the exterior, \\(Q\geq0\\).

These quantities satisfy

\\[ \boxed{ Q=\delta(r+y),\qquad T=\frac{\delta}{r+y},\qquad Q=T(r+y)^2. } \\]

They therefore encode different information: absolute displacement, angular departure, and quadratic departure.

There is also a genuine Lorentz-cone connection. In the coordinates \\((y,x)\\),

\\[ Q=\\|x\\|^2-y^2 \\]

is a Minkowski quadratic form, and the cone \\(r=y\\) is a null surface.

But the connection has limits.

- The solid cone \\(y\geq\\|x\\|\\) is the standard Lorentz cone and is self-dual under the ordinary Euclidean dual pairing.
- The proposed exterior, \\(\\|x\\|\geq y\\), is not that self-dual cone. In \\(d=1\\) it even has two disconnected horizontal components.
- Euclidean reflection \\(r\leftrightarrow y\\) sends \\(Q\mapsto-Q\\). It is not a Lorentz transformation preserving \\(Q\\).
- The geometric coordinate \\(y=1-h\\) has not been established as physical time. The wave equation still has its independent evolution time \\(t\\).

For a slope \\(s\neq1\\), the adapted quadratic form is

\\[ Q_s=r^2-s^2y^2, \\]

and the adapted angular deviation is

\\[ \tan(\theta-\arctan s) = \frac{r-sy}{y+sr}. \\]

The original tilt formula is special to \\(s=1\\).

Consequence: the geometry admits a Lorentzian interpretation, but does not imply Lorentzian dynamics, causal propagation, or physical self-duality.

## A6. Dimension, volume, and the punctured apex

Let

\\[ \omega_d=\frac{\pi^{d/2}}{\Gamma(1+d/2)} \\]

be the volume of the unit ball in \\(\mathbb R^d\\), and \\(S\_{d-1}=d\omega_d\\).

The horizontal radial volume element is

\\[ dV=S\_{d-1}r^{d-1}\\,dr\\,dh. \\]

For an axisymmetric scalar field, the spatial Laplacian is

\\[ \boxed{ \Delta u=u\_{rr}+\frac{d-1}{r}u_r+u\_{hh}. } \\]

For \\(d=1\\), the radial factor is constant on either signed branch. For \\(d=2\\), it is proportional to \\(r\\), and the Laplacian contains \\(r^{-1}u_r\\).

The horizontal cross-sectional volume of the candidate region at height \\(h\\) is

\\[ V_d(h)=\omega_d\left[1-(1-h)^d\right]. \\]

Its total volume is

\\[ \boxed{\operatorname{Vol}(C)=\omega_d\frac{d}{d+1}.} \\]

d = 1 · planar system

# 1

Total area of both exterior wedges

\\[ V_1(h)=2h \\]

d = 2 · axisymmetric 3D

# \\(2\pi/3\\)

Cylinder volume minus cone volume

\\[ V_2(h)=\pi(2h-h^2) \\]

For general slope \\(s\\), the total volume is

\\[ \operatorname{Vol}(C_s)= \omega_d s^d\frac{d}{d+1}. \\]

The lateral surface area is

\\[ \operatorname{Area}(K_s) = \omega_d s^{d-1}\sqrt{1+s^2}. \\]

### The apex is not the entire top boundary

In the cylindrical region, the top boundary as \\(h\to1^-\\) is

\\[ 0\<r\leq1. \\]

It is an entire punctured disk for \\(d=2\\), not merely the missing apex at \\(r=0\\).

This matters dynamically: reflected energy can reach the top plane at positive radius without approaching the apex.

The point \\(r=0,h=1\\) is a geometrical singular point of the conical surface, but ordinary ambient Euclidean space is not singular there. Whether the puncture is dynamically singular depends on the operator, the regularity class, and the boundary conditions.

### Integrability near the apex

Suppose, for example, that a weighted density behaves as

\\[ w\rho\asymp r^{-\alpha}y^{-\beta} \\]

with nonnegative density and comparable upper and lower bounds near the relevant region.

The local moment integral in the top portion of the cylindrical region has the form

\\[ \int_0^\varepsilon y^{-\beta} \int_y^1r^{d-1-\alpha}\\,dr\\,dy. \\]

Up to fixed finite factors, it is finite precisely when

\\[ \boxed{\beta<1,\qquad \alpha+\beta\<d+1.} \\]

If attention is restricted to a narrow neighborhood \\(y\leq r\leq Cy\\), rather than the full top strip, the second condition alone controls integrability.

Thus the singularity is sensitive both to dimension and to how the limit is approached. A coordinate divergence near the apex does not automatically produce infinite physical mass or energy.

Diagram clarification: the correct cone diagonal runs from the apex \\((r,h)=(0,1)\\) to the base rim \\((1,0)\\). The shaded cross-section is the triangle with vertices \\((0,1),(1,1),(1,0)\\), as defined by the equations above.

# B. Dynamical Mechanisms Compared

## B1. Directed causal-wedge transport

This is the simplest mathematical mechanism that genuinely preserves the candidate cylinder.

Let physical evolution time be \\(t\\), and suppose local trajectories obey

\\[ \dot r=v_r=-a(r,h,t),\qquad \dot h=v_h=-b(r,h,t), \\]

with

\\[ a\geq0,\qquad b\geq0. \\]

The permitted velocity set is therefore the negative quadrant

\\[ \mathcal V= \\{-a\widehat e_r-b\widehat e_h:a,b\geq0\\}. \\]

It is crucial that this is a physical velocity restriction. The two reference rays do not themselves impose it.

For the 45° cone,

\\[ \delta=r+h-1, \\]

and hence

\\[ \boxed{\dot\delta=-(a+b)\leq0.} \\]

For arbitrary slope,

\\[ \delta_s=r+sh-s, \qquad \boxed{\dot\delta_s=-(a+sb)\leq0.} \\]

Thus every permitted trajectory approaches the conical surface monotonically in departure coordinate.

At the same time,

\\[ \dot r=-a\leq0. \\]

Consequently,

\\[ r(0)\leq1 \quad\Longrightarrow\quad r(t)\leq1 \\]

for every time the trajectory remains in the exterior.

This proves forward invariance of the cylindrical radius without any reflection condition at \\(r=1\\).

### Conservation equation

In dimension \\(d\\), the corresponding axisymmetric density equation is

\\[ \boxed{ \partial_t\rho+ \frac1{r^{d-1}} \partial_r\left(r^{d-1}v_r\rho\right) + \partial_h(v_h\rho)=0. } \\]

For constant \\(a,b>0\\), a characteristic starting at departure \\(\delta_0\\) reaches the cone in time

\\[ t_K=\frac{\delta_0}{a+b}, \\]

provided it is stopped when it encounters the surface.

If the surface absorbs incoming trajectories, this produces a well-defined directed transport-and-absorption system.

There are three qualifications.

First, the exterior must be treated as an absorbing or terminating boundary at the cone. The inequality \\(\dot\delta\leq0\\) drives trajectories into the solid cone unless they are stopped, transferred into a separate subsystem, or otherwise redirected.

Second, forward invariance is not universal attraction. A particle starting at \\(r>1\\) can move inward and enter the cylinder. Nothing in the velocity rule makes all such exterior particles disappear instantaneously. An initially empty outer exterior stays empty under the appropriate no-outflow and no-source assumptions, but emptiness is an initial/physical condition.

Third, monotonicity does not ensure finite-time capture. If the velocity approaches zero sufficiently rapidly, \\(\delta(t)\\) can approach a positive limit or converge to zero only asymptotically.

For example,

\\[ \dot\delta=-k\delta \\]

gives

\\[ \delta(t)=\delta_0e^{-kt}, \\]

which never reaches the surface in finite time.

So the rigorous result is forward invariance, not guaranteed finite-time absorption.

## B2. Specular reflection: the fundamental incompatibility

Now replace the directed transport law with ordinary geometric-optics propagation and specular reflection at the cone.

For slope \\(s\\), the unit normal pointing into the exterior is

\\[ n_s=\frac{(1,s)}{\sqrt{1+s^2}}. \\]

An incoming direction \\(v\\) reflects as

\\[ v\_{\rm out} = v\_{\rm in} - 2(v\_{\rm in}\cdot n_s)n_s. \\]

This is the standard local specular law, derived by reversing the velocity component normal to the surface while retaining the tangential component.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://www.pbr-book.org\&sz=32)

PBR Book



At \\(s=1\\),

\\[ n=\frac{(1,1)}{\sqrt2}. \\]

For any meridional incident direction,

\\[ \boxed{ (v_r,v_h)\mapsto(-v_h,-v_r). } \\]

In particular,

\\[ \boxed{ -\widehat e_h\mapsto+\widehat e_r } \\]

and

\\[ \boxed{ -\widehat e_r\mapsto+\widehat e_h. } \\]

The first sends downward energy outward; the second sends inward energy upward.

This is not a minor perturbation of the causal-wedge law. It reverses the signs of the permitted velocity components.

### Exact reflected-ray trajectories

Take \\(p=(r_0,h_0)\\) strictly inside the cylindrical region:

\\[ 1-h_0\<r_0<1. \\]

A downward ray hits the cone at

\\[ q_D=(r_0,1-r_0). \\]

After specular reflection, it travels horizontally outward:

\\[ r(t)=r_0+vt,\qquad h(t)=1-r_0, \\]

where time is measured from reflection and \\(v\\) is its propagation speed.

It crosses the outer cylinder after

\\[ \boxed{t\_{\rm after}=\frac{1-r_0}{v}.} \\]

The incoming travel distance was

\\[ r_0+h_0-1. \\]

Therefore the full travel time from \\(p\\) to the outer cylinder is

\\[ \boxed{ t\_{\rm total} = \frac{(r_0+h_0-1)+(1-r_0)}{v} = \frac{h_0}{v}. } \\]

This yields a particularly interesting geometrical identity:

Every downward ray launched simultaneously from the same height \\(h_0\\), at any eligible radius, reaches the outer cylinder at the same time after reflection.

Their arrival heights differ, but their total path lengths agree exactly.

The dual construction is equally striking. A radially inward ray hits the cone at

\\[ q_A=(1-h_0,h_0), \\]

reflects vertically upward, and reaches the top plane after total travel time

\\[ \boxed{t\_{\rm total}=\frac{r_0}{v}.} \\]

All eligible inward rays launched from the same radius reach the top plane simultaneously.

These are exact isochronous path-length identities of the 45° geometry. They create temporal synchronization without necessarily creating a spatial caustic.

They also demonstrate that the two natural escape surfaces are precisely the outer cylinder and the top plane.

### How much energy escapes?

Let the surface's complex reflection coefficient be

\\[ \mathcal R(h,\omega,\vartheta) = |\mathcal R|e^{i\phi}, \\]

where frequency and incidence angle may matter.

For an impermeable surface with no other energy channel, the absorbed fraction is

\\[ A=1-|\mathcal R|^2. \\]

If the reflected ray experiences intensity attenuation \\(\mu\\) per unit distance in the medium, then for a downward incident ray striking the cone at height \\(h\_\*=1-r_0\\),

\\[ \boxed{ \frac{E\_{\rm horizon}}{E\_{\rm incident\ at\ cone}} = |\mathcal R(h\_\*)|^2e^{-\mu h\_\*}. } \\]

Here \\(E\\) denotes integrated ray-tube energy, rather than local intensity.

In a transparent medium, \\(\mu=0\\), so all reflected energy in that ray tube eventually crosses \\(r=1\\).

Even if \\(|\mathcal R|\\) is extremely small, any nonzero reflected fraction produces nonzero leakage for an incident beam of nonzero energy.

A finite attenuation coefficient reduces leakage but does not make it identically zero.

### Slope sensitivity of reflection

For a vertically downward incident ray, the reflected unit direction is

\\[ \boxed{ v_D'= \left( \frac{2s}{1+s^2}, \frac{s^2-1}{1+s^2} \right). } \\]

For a horizontally inward incident ray,

\\[ \boxed{ v_A'= \left( \frac{1-s^2}{1+s^2}, \frac{2s}{1+s^2} \right). } \\]

The 45° cone is the unique positive Euclidean slope for which the reflected directions are exactly coordinate-aligned.

Let \\(s=1+\varepsilon\\). Then

\\[ (v_D')\_r=1-\frac{\varepsilon^2}{2}+O(\varepsilon^3), \\]

and

\\[ (v_D')\_h=\varepsilon+O(\varepsilon^2). \\]

Thus the horizontal escape speed is stationary to first order at \\(s=1\\), but the vertical deflection changes linearly.

This makes the 45° case structurally special, though not automatically dynamically confining.

### Exit surfaces for arbitrary slope

Suppose a downward ray reflects at

\\[ (r\_\*,h\_\*)=(s(1-h\_\*),h\_\*). \\]

Its travel time to the cylindrical horizon \\(r=s\\), assuming unit propagation speed, is

\\[ \tau_C=\frac{1+s^2}{2}h\_\*. \\]

For \\(s\leq1\\), it crosses the outer cylindrical radius before reaching the bottom plane.

For \\(s>1\\), its vertical velocity is positive. It reaches the cylinder first precisely when

\\[ h\_\*<\frac{2}{1+s^2}; \\]

otherwise it hits the top plane first.

Therefore changing the slope does not generally cure the escape problem. It changes the relative importance of the outer and upper escape channels.

### Absorption, phase, and delayed re-emission

A passive reflecting boundary with \\(|\mathcal R|=1\\) may introduce any phase shift, but it has not removed the outgoing energy. Phases can alter interference patterns, not the existence of reflected characteristics.

A genuinely dissipative boundary can convert incident energy into untracked heat or another channel. A temporarily storing surface can instead re-emit energy later. The latter is not necessarily a permanent sink, and its emitted directional distribution need not respect the original causal wedge.

For a wall-free confinement mechanism, this distinction is essential:

\\[ \text{reflection}\neq\text{absorption}\neq\text{irreversible decoupling}. \\]

## B3. Ordinary second-order wave dynamics

Consider the scalar wave equation in the exterior:

\\[ \partial_t^2u-v^2\Delta u=0, \\]

where \\(t\\) is physical evolution time and \\(v\\) is wave speed.

For axisymmetric \\(u\\),

\\[ u\_{tt} - v^2\left( u\_{rr}+\frac{d-1}{r}u_r+u\_{hh} \right)=0. \\]

This equation has finite propagation speed.

If initial data are supported in a compact spatial set \\(S_0\\), their influence at time \\(t\\) is confined to its \\(vt\\)-neighborhood, subject to boundary interactions. This follows from the standard local energy estimate for the wave equation.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://moodle2.units.it\&sz=32)

Moodle\@Units



But finite speed is not the same as confinement to the initial support.

The local characteristic directions of an isotropic wave equation form a full propagation cone in physical spacetime, not the negative radial-height quadrant.

One can prescribe an outward-moving wave packet inside \\(r<1\\). In the absence of a boundary at \\(r=1\\), it crosses that radius after finite time.

Even an initially inward-moving packet may encounter the slanted cone and be reflected outward.

Thus the ordinary wave equation does not preserve \\(C\\) for arbitrary initial data.

### A counterexample using energy flux

The wave energy density is

\\[ e=\frac12\left(u_t^2+v^2|\nabla u|^2\right). \\]

Its flux is

\\[ J=-v^2u_t\nabla u. \\]

For a locally outward-moving wave packet resembling

\\[ u(r,t)=f(r-vt), \\]

we have

\\[ u_t=-vf',\qquad u_r=f', \\]

and therefore

\\[ \boxed{J_r=v^3(f')^2\geq0.} \\]

For \\(d=1\\), this expression is exact for a plane traveling-wave solution away from boundaries. For \\(d=2\\), a curved outward packet has additional radial spreading, but the high-frequency outward energy flux remains positive.

There is no geometric mechanism at \\(r=1\\) that forces this flux to vanish.

### The dimensional Huygens distinction

The full spatial dimension of the wave problem is \\(N=d+1\\).

For \\(d=1\\), the spatial problem is two-dimensional. Free wave disturbances can have a tail inside their expanding characteristic circle.

For \\(d=2\\), the spatial problem is three-dimensional. The free-space wave equation satisfies the sharp Huygens principle: propagation is supported on expanding spherical wavefronts rather than retaining the same two-dimensional interior tail.

This distinction is specific to free-space evolution; reflecting boundaries can generate further contributions and delayed returns.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://web.stanford.edu\&sz=32)

Stanford University



Neither dimension enjoys the proposed radial confinement automatically.

A final causal distinction is worth emphasizing: if one chooses \\(y=1-h\\) to represent physical time and sets horizontal signal speed to one, then \\(r=y\\) can represent a spacetime light cone. That is a different model from a wave equation evolving in physical time \\(t\\) over the spatial coordinates \\((x,h)\\).

The fact that both constructions feature 45° slopes does not identify their characteristic structures.

## B4. Diffusion: instantaneous exterior leakage

Consider the diffusion equation

\\[ \partial_t\rho=D\Delta\rho,\qquad D>0. \\]

On unrestricted Euclidean space of spatial dimension \\(N=d+1\\), its fundamental solution is

\\[ G_t(z)= \frac{1}{(4\pi Dt)^{N/2}} \exp\left(-\frac{\\|z\\|^2}{4Dt}\right). \\]

For nonnegative, nonzero initial data,

\\[ \rho(z,t)=\int G_t(z-z')\rho_0(z')\\,dz'>0 \\]

at every point and every \\(t>0\\).

Thus diffusion has no finite support-propagation speed. The Gaussian kernel immediately produces positive tails outside the initial support.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://www.math.cmu.edu\&sz=32)

math.cmu.edu



What changes if diffusion is restricted to the exterior of the solid cone, with the cone absorbing?

Not the fundamental conclusion.

For ordinary positive, uniformly elliptic diffusion on a connected exterior domain, the strong parabolic maximum principle makes the solution strictly positive throughout the connected interior at positive times, given suitable homogeneous positivity-preserving boundary conditions and nontrivial nonnegative initial data.

The exterior region continues past \\(r=1\\). Therefore

\\[ \boxed{ \rho(r>1,h,t)>0\quad\text{for }t>0 } \\]

within every connected exterior component, for this standard class of diffusion problems.

For \\(d=1\\), the two signed exterior branches are separate components. For \\(d=2\\), angular paths connect the exterior around the cone. The radial leakage conclusion holds in each case.

The cone may absorb most of the mass eventually, but absorption at the cone alone cannot enforce exact compact support at \\(r\leq1\\).

The distinction between exact confinement and practical confinement is substantial. For short times, the leakage can be exponentially small:

\\[ \rho\_{\rm tail}\sim \exp\left(-\frac{\ell^2}{4Dt}\right), \\]

where \\(\ell\\) is a relevant distance from the initial support.

A physically negligible tail is still mathematically nonzero.

## B5. Schrödinger propagation

Consider the standard free Schrödinger equation

\\[ i\hbar\partial_t\psi = -\frac{\hbar^2}{2m}\Delta\psi. \\]

Its free propagator is

\\[ \psi(z,t)= \left(\frac{m}{2\pi i\hbar t}\right)^{N/2} \int e^{im\\|z-z'\\|^2/(2\hbar t)} \psi_0(z')\\,dz'. \\]

For nonzero compactly supported initial data, the evolved free wavefunction at any nonzero time cannot remain identically zero on the entire open region \\(r>1\\).

One direct argument is that, after factoring out a nonvanishing quadratic phase, the propagator is the Fourier transform of a compactly supported function evaluated at a linearly rescaled spatial coordinate. It is real analytic in that coordinate. If it vanished on a nonempty open set, analytic continuation would force it to vanish identically, contradicting nonzero initial data.

This is a stronger statement than merely observing a high group velocity. It expresses the incompatibility of sharp spatial localization with subsequent free Schrödinger evolution. The general instantaneous-spreading phenomenon is also studied in the mathematical physics literature.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://doi.org\&sz=32)

DOI



There are qualifications:

- Complex wavefunctions can have nodes and exact cancellation at particular points. Positivity arguments from heat diffusion do not apply.
- Bound states in finite potentials may have exponentially localized tails, but these are not generally compactly supported.
- A self-adjoint Hamiltonian defined only on the cylindrical domain can conserve probability there, but its domain and boundary conditions enforce that confinement.
- Absorbing complex potentials or non-unitary sinks can remove probability, although finite damping does not generally impose an exact support cutoff.

The probability current is

\\[ j=\frac{\hbar}{m}\operatorname{Im}(\psi^\*\nabla\psi), \\]

with

\\[ \partial_t|\psi|^2+\nabla\cdot j=0 \\]

for a real, conservative potential.

The geometric condition \\(r\leq1\\) does not force the radial component of this current to vanish.

## B6. Discrete lattice walks and diagonal half-cells

Now discretize the meridional coordinates:

\\[ r_i=\frac{i}{n},\qquad h_j=\frac{j}{n}. \\]

The cone equation becomes

\\[ i+j=n. \\]

The exterior is

\\[ i+j\geq n, \\]

and the candidate cylinder adds

\\[ i\leq n. \\]

At \\(s=1\\), this diagonal is exactly compatible with the square grid.

### Directed walks

Consider a continuous-time Markov chain whose permitted movements are

\\[ (i,j)\to(i-1,j) \\]

and

\\[ (i,j)\to(i,j-1). \\]

If the rates are \\(\lambda_r,\lambda_h\\), then each step decreases

\\[ k=i+j \\]

by exactly one.

The chain never increases \\(i\\), so

\\[ i(0)\leq n\implies i(t)\leq n. \\]

An absorbing diagonal \\(i+j=n\\) removes particles upon first arrival.

This gives an exact finite-lattice realization of the causal-wedge mechanism, for every \\(n\\).

For hydrodynamic scaling toward deterministic transport, rates proportional to \\(n\\) produce finite drift speeds. For diffusive scaling, rates proportional to \\(n^2\\) are natural, but symmetric positive and negative steps then introduce outward excursions unless transitions are constrained.

### Specular reflection on the lattice

A downward step meeting the diagonal reflects into an outward radial step:

\\[ (0,-1)\mapsto(+1,0). \\]

An inward radial step reflects into an upward vertical step:

\\[ (-1,0)\mapsto(0,+1). \\]

Thus the discrete mirror reproduces the same loss of directed-wedge invariance as the continuum system.

Once reflected outward, a particle can move from \\(i=n\\) to \\(i=n+1\\), unless a new transition rule intervenes.

The lattice alignment does not eliminate the problem.

### The dimensional cell-volume difference

Here a subtle effect appears that is absent from the simple ray diagram.

A meridional grid cell represents a physical volume proportional to

\\[ r^{d-1}\\,dr\\,dh. \\]

For \\(d=1\\), the weight is constant on each branch.

For \\(d=2\\), it is proportional to the radius:

\\[ dV=2\pi r\\,dr\\,dh. \\]

Consider a square cell of side length \\(\ell=1/n\\), centered at a point \\((r_0,h_0)\\) on the diagonal \\(r+h=1\\), away from the apex and bottom truncation.

Use centered coordinates \\(u,v\in[-a,a]\\), with \\(a=\ell/2\\). The exterior occupies

\\[ u+v\geq0. \\]

At each \\(u\\), the allowed vertical length is \\(a+u\\).

Therefore the actual exterior-volume fraction is

\\[ f_d= \frac{ \int\_{-a}^{a}(r_0+u)^{d-1}(a+u)\\,du }{ 2a\int\_{-a}^{a}(r_0+u)^{d-1}\\,du }. \\]

For \\(d=1\\),

\\[ \boxed{f_1=\frac12.} \\]

For \\(d=2\\), direct integration gives

\\[ \boxed{ f_2=\frac12+\frac{\ell}{12r_0}. } \\]

This is exact for the stated full square cell with \\(r_0\geq\ell/2\\).

d = 1

# 50%

Exterior fraction of a diagonal-centered cell

d = 2, at \\(r_0=\ell\\)

# 58.33%

Exterior fraction, because radial volume grows outward

For general fixed dimension, sufficiently far from the axis,

\\[ f_d= \frac12+ \frac{d-1}{12nr_0} + O((nr_0)^{-3}). \\]

The correction tends to zero for a fixed positive radius as the grid is refined, but not uniformly near the apex, where \\(r_0\sim1/n\\).

This means that a scheme treating every diagonal cell as exactly half occupied is geometrically accurate for \\(d=1\\), but systematically misweights the physical volume for \\(d\geq2\\).

### A second lattice asymmetry: radial diffusion

An unbiased Cartesian diffusion is not represented in higher dimensions by equal inward and outward rates for a radial coordinate.

The radial diffusion generator is

\\[ L\_{\rm radial}f = D\left( f''+\frac{d-1}{r}f' \right). \\]

Its equivalent stochastic radial drift includes

\\[ \frac{(d-1)D}{r}. \\]

For a conservative finite-volume discretization, the radial cell weight is

\\[ V_i\propto r_i^{d-1}\ell, \\]

and the conductance across a radial face scales as

\\[ g\_{i+1/2}\propto \frac{D r\_{i+1/2}^{d-1}}{\ell}. \\]

Accordingly,

\\[ q\_{i\to i+1} \approx \frac{D}{\ell^2} \left(\frac{r\_{i+1/2}}{r_i}\right)^{d-1}, \\]

with the corresponding inward rate using \\(r\_{i-1/2}\\).

Detailed balance must use the physical shell weights, not an assumption of uniform site mass.

Near the apex, errors in this weighting can create artificial focusing, depletion, reflection, or leakage.

For \\(s\neq1\\), another complication appears: the diagonal ceases to align exactly with equal square-grid steps. Staircase approximations and interpolation introduce anisotropy and numerical boundary errors unless the scheme uses a geometrically consistent cut-cell construction.

# C. The Cylinder Without a Wall Rule: Stress Test

## C1. The mathematical condition for confinement

The central question can be stated precisely.

Suppose initially

\\[ \operatorname{supp}\rho_0\subseteq\overline C, \\]

and the exterior \\(r>1\\) contains no active density.

Under what conditions does

\\[ \boxed{ \operatorname{supp}\rho(t)\subseteq\overline C \quad\text{for every }t\geq0 } \\]

follow without prescribing a reflecting condition on \\(r=1\\)?

The answer depends on the generator of evolution.

For deterministic transport, a general sufficient condition at the outer boundary is

\\[ \boxed{v_r(1,h,t)\leq0,} \\]

assuming regular enough velocities for unique characteristics, no exterior sources, and appropriate boundary input.

This is weaker than requiring the entire causal wedge everywhere. A particle may move outward inside the cylinder, provided the dynamics prevent it from crossing the horizon.

For example,

\\[ \dot r=\lambda(1-r),\qquad \lambda>0 \\]

has solution

\\[ r(t)=1-(1-r_0)e^{-\lambda t}. \\]

For any \\(r_0<1\\),

\\[ r(t)<1 \\]

at all finite times, even though the particle moves outward.

The radius \\(r=1\\) is an asymptotically approached invariant horizon, not a reflecting wall.

This demonstrates a second mathematically valid form of wall-free confinement.

However, it requires a specific velocity field. The reference-ray geometry alone does not determine that field.

## C2. An optical horizon without a wall

A more general version uses a radial propagation speed \\(v_r(r)\\) that decreases toward the outer horizon.

The radial travel time is

\\[ T\_{\rm exit} = \int\_{r_0}^{1}\frac{dr}{v_r(r)}. \\]

Suppose near \\(r=1\\),

\\[ v_r(r)\sim C(1-r)^\alpha. \\]

Then

\\[ \boxed{ T\_{\rm exit}=\infty \quad\Longleftrightarrow\quad \alpha\geq1. } \\]

For \\(\alpha<1\\), the travel time is finite.

This produces a genuine effective causal horizon without specular reflection at \\(r=1\\).

It is a physically meaningful possibility for a medium whose propagation coefficients vary spatially. But the vanishing wave speed or mobility is a constitutive choice. It cannot be deduced from 45° cone geometry alone.

There is an analogous stochastic construction.

Consider a radial diffusion model whose distance from the horizon \\(Y=1-r\\) satisfies

\\[ dY=-\sigma Y\\,dW_t. \\]

Its solution is

\\[ Y_t=Y_0 \exp\left(-\sigma W_t-\frac{\sigma^2t}{2}\right). \\]

For \\(Y_0>0\\), this remains strictly positive at every finite time, almost surely.

The corresponding diffusion coefficient vanishes quadratically as \\(r\to1^-\\). The boundary is inaccessible from the interior, even though the process is stochastic.

The distinction is:

- Uniformly positive diffusion: instantaneous nonzero tails throughout the connected exterior.
- Sufficiently degenerate diffusion: an inaccessible outer boundary can emerge.
- Ordinary reflected diffusion: requires a reflecting boundary mechanism.
- Killed diffusion at the horizon: requires a sink or termination mechanism.

Therefore diffusion need not always leak, but ordinary nondegenerate diffusion does.

## C3. The four boundaries are physically different

For the open interior of the candidate region,

\\[ \Omega=\\{0\<h<1,\ 1-h\<r<1\\}, \\]

there are four geometrically relevant boundary locations, but only three genuine boundary faces of positive surface measure.

| Boundary                     | Geometry           | Necessary physical decision                                                             |
| ---------------------------- | ------------------ | --------------------------------------------------------------------------------------- |
| Cone \\(\Gamma_K\\)          | \\(r=1-h\\)        | Absorb, reflect, transmit, store, or re-emit                                            |
| Outer horizon \\(\Gamma_C\\) | \\(r=1\\)          | Transparent continuation, characteristic invariance, absorption, or material decoupling |
| Top \\(\Gamma_T\\)           | \\(h=1,\ 0\<r<1\\) | Open, absorbing, reflective, or coupled to another medium                               |
| Bottom \\(\Gamma_B\\)        | \\(h=0\\)          | In the candidate cylinder, only the base rim \\(r=1\\); no finite-area bottom face      |

The full unbounded exterior does have a bottom face:

\\[ h=0,\quad r>1. \\]

Confusing that full-domain bottom boundary with the truncated cylindrical bottom can produce incorrect mass and energy accounting.

The punctured apex is an additional corner singularity, not a fourth independent boundary face. It has zero ordinary boundary surface measure, although singular operators or special point interactions could still give it physical significance.

### Energy boundary conditions

For the wave equation, take \\(n\_\Omega\\) to be the outward normal of the active region.

The standard choices include Dirichlet, Neumann, conservative Robin, and dissipative impedance conditions.

A dissipative wave condition such as

\\[ \partial\_{n\_\Omega}u=-\eta u_t, \qquad \eta\geq0 \\]

gives the boundary energy flux

\\[ J\cdot n\_\Omega = v^2\eta u_t^2\geq0. \\]

It therefore removes wave energy from the active region.

A conservative Dirichlet or Neumann boundary instead typically reflects wave energy. A real Robin condition can also exchange energy with reactive boundary storage without permanently dissipating it.

Acoustic impedance models likewise distinguish reflected amplitude, absorption, and phase rather than treating them as interchangeable properties.&#x20;

[image](https://www.google.com/s2/favicons?domain=https://doc.comsol.com\&sz=32)

Impedance



Importantly, a nonreflecting absorbing condition placed at \\(r=1\\) would solve the leakage problem for the modeled interior field, but it would still constitute an explicit interface law. It would not be a geometric consequence of the cone.

## C4. Why cone absorption alone is insufficient

Suppose the slanted cone perfectly absorbs every wave arriving at it:

\\[ \mathcal R=0. \\]

This eliminates the reflected-ray escape channel.

It does not eliminate outward-moving waves that never encounter the cone.

An ordinary isotropic wave equation permits an initial outward-moving wave packet at \\(r<1\\). Such a packet can propagate straight across \\(r=1\\).

Thus

\\[ \boxed{ \text{perfect cone absorption} \not\Rightarrow \text{outer-cylinder confinement}. } \\]

The required conditions are more extensive:

- No initially active exterior beyond the cylinder.
- No sources that create new exterior activity.
- No permitted outward characteristics crossing \\(r=1\\), or an effective horizon making crossing inaccessible.
- Consistent treatment of cone and top boundaries.
- No surface re-emission that reinstates an outward escape channel.

A restriction on initial data alone is insufficient under isotropic waves, diffusion, or Schrödinger dynamics.

## C5. A sharper invariant: three Lyapunov quantities

The directed causal-wedge model admits stronger conclusions than monotonic radial position.

Return to

\\[ \dot r=-a,\qquad \dot h=-b,\qquad a,b\geq0. \\]

Since \\(y=1-h\\),

\\[ \dot y=b. \\]

We already have

\\[ \dot\delta=-(a+b). \\]

Now consider the tilt

\\[ T=\frac{r-y}{r+y}. \\]

Differentiation gives

\\[ \boxed{ \dot T= -\frac{2(ay+br)}{(r+y)^2}\leq0. } \\]

The hyperbolic measure

\\[ Q=r^2-y^2 \\]

satisfies

\\[ \boxed{ \dot Q=-2(ar+by)\leq0. } \\]

All three geometric quantities are therefore nonincreasing along a directed characteristic before absorption:

\\[ \boxed{ \dot\delta\leq0,\qquad \dot T\leq0,\qquad \dot Q\leq0. } \\]

For general slope \\(s\\), corresponding formulas are

\\[ \dot\delta_s=-a-sb, \\]

\\[ \dot T_s= -\frac{2s(ay+br)}{(r+sy)^2}, \qquad T_s=\frac{r-sy}{r+sy}, \\]

and

\\[ \dot Q_s=-2ra-2s^2yb. \\]

These give three exact diagnostic tests for candidate directed-transport dynamics.

Specular reflection at \\(s=1\\) reverses the behavior. After a downward ray becomes outward-moving,

\\[ \dot r=v>0,\qquad \dot h=0, \\]

so

\\[ \dot\delta=v>0, \\]

\\[ \dot T=\frac{2vy}{(r+y)^2}>0, \\]

and

\\[ \dot Q=2rv>0. \\]

The same geometric observables switch from decreasing to increasing.

This is a precise expression of the incompatibility between the inward-directed transport law and specular reflection.

One statistical caution: while these quantities decrease along individual surviving characteristics, their normalized averages over a population need not decrease. Preferential absorption of particles with small departure can raise the average departure of those remaining.

## C6. Head-to-head comparison

| Mechanism                        | Finite propagation speed?   | Effect of cone                                              | Exact \\(r\leq1\\) invariance without outer wall?               |
| -------------------------------- | --------------------------- | ----------------------------------------------------------- | --------------------------------------------------------------- |
| Directed causal-wedge transport  | Yes, for bounded velocities | Characteristics approach cone                               | Yes, for appropriately supported data and compatible absorption |
| Specular geometric optics        | Yes                         | Downward rays turn outward                                  | No for generic incident rays                                    |
| Isotropic hyperbolic waves       | Yes                         | Reflection, absorption, transmission depend on boundary law | No for generic initial data                                     |
| Uniformly elliptic diffusion     | No                          | Absorbing cone removes mass                                 | No; immediate positive exterior tails                           |
| Free Schrödinger evolution       | No finite support speed     | Scattering depends on Hamiltonian boundary                  | No for generic localized data                                   |
| Directed lattice walk            | Finite step displacement    | Absorbing diagonal terminates walk                          | Yes, if outward steps are forbidden                             |
| Symmetric diffusive lattice walk | Finite steps individually   | Boundary modifies transition rates                          | No without an outer transition constraint                       |

The central dividing line is not 45° geometry versus some alternative angle.

It is whether the physical evolution operator preserves the geometrically selected support.

# D. Concrete Tradeoffs, Dimensional Effects, and Open Forks

## D1. Flux geometry: vertical versus horizontal

At a common exterior point \\(p=(r,h)\\), the two reference rays terminate at different surface radii:

\\[ r_D=r,\qquad r_A=1-h=y. \\]

An annular or spherical-shell measure at radius \\(r\\) scales as

\\[ S\_{d-1}r^{d-1}. \\]

For equal radial and height bin widths, the ratio of geometric shell weights at the two landing radii is

\\[ \boxed{ \frac{w_D}{w_A} = \left(\frac{r}{1-h}\right)^{d-1}. } \\]

For \\(d=1\\), this ratio is one.

For \\(d=2\\),

\\[ \frac{w_D}{w_A}=\frac{r}{1-h}. \\]

For general \\(d\\), the disparity becomes increasingly pronounced.

Near the apex, holding \\(r>0\\) while \\(h\to1^-\\) makes this ratio diverge for \\(d>1\\).

However, this is a ratio of geometric weights at different landing locations, not automatically a physical flux ratio. A genuine flux additionally depends on local density, velocity, incidence angle, and the Jacobian of the ray mapping.

At the same physical point, both radial and vertical flux divergences are governed by the same local volume factor \\(r^{d-1}\\).

It would therefore be incorrect to assign an intrinsic \\(r^{d-1}\\) weight to every vertical process and an intrinsic \\(y^{d-1}\\) weight to every horizontal process without specifying which surfaces and ray bundles are being compared.

## D2. Apex focusing and caustics

For \\(d\geq2\\), the circular cone has two kinds of principal curvature.

Along a straight meridional generator,

\\[ \kappa\_{\rm mer}=0. \\]

In the azimuthal directions, the curvature magnitude is

\\[ \boxed{ |\kappa\_{\rm az}| = \frac{1}{r\sqrt{1+s^2}}. } \\]

It diverges as \\(r\to0\\).

For \\(d=1\\), this azimuthal curvature does not exist.

Thus a conical cross-section can conceal a genuine three-dimensional curvature singularity.

But the existence of divergent curvature does not imply that every reflected ray focuses at the apex.

For the exact 45° normal-incidence cases:

- Downward rays reflect radially outward, producing diverging radial bundles.
- Radially inward rays reflect vertically upward at their cone-intersection radius.
- Rays with nonzero angular momentum about the symmetry axis generally cannot reach the axis in free propagation without a mechanism that changes that angular momentum.

For an outgoing radial ray tube in \\(d\\) horizontal dimensions, its cross-sectional shell measure scales as \\(r^{d-1}\\). In the absence of absorption, integrated energy is conserved while intensity in such a tube scales schematically as

\\[ I(r)\propto r^{-(d-1)}. \\]

For \\(d=2\\), radial amplitude correspondingly has the familiar geometric-optics scaling

\\[ |u|\propto r^{-1/2}. \\]

This spreading behavior is regular at \\(r=1\\).

There is no automatic caustic, geometric singularity, or energy barrier at the outer cylinder.

The apex can be singular; the cylindrical horizon is ordinarily smooth.

Other oblique illumination patterns can create caustics, but these depend on the incident wavefront and boundary interactions, not merely on the cone's existence.

## D3. Global moments and conserved quantities

A useful general family of diagnostics is

\\[ M_w(t)= \int_C w(r,h)\rho(r,h,t)\\,dV. \\]

For conservative transport with velocity \\(v\\), a smooth weight \\(w\\), and appropriate boundary traces,

\\[ \frac{dM_w}{dt} = \int_C\rho\\,v\cdot\nabla w\\,dV - \int\_{\partial C}w\rho\\,v\cdot n\\,dS. \\]

Source and sink terms add their respective contributions.

Choosing

\\[ w=1,\quad r,\quad h,\quad\delta,\quad T,\quad Q \\]

separates total mass, spatial drift, distance-to-cone behavior, angular departure, and Lorentz-like departure.

These moments can reveal a change in the operative dynamics even when gross density maps look similar.

For example, a directed transport system may have decreasing unnormalized \\(\delta\\)-moment, while a system with substantial specular re-emission may exhibit increasing departure among its reflected population.

Moment divergences near the apex must be tested using the actual physical measure, not merely the apparent singularity of a coordinate expression.

## D4. Parameter-sensitivity matrix

| Parameter                          | Exact structural effect                                             | What it does not establish                                    |
| ---------------------------------- | ------------------------------------------------------------------- | ------------------------------------------------------------- |
| Cone slope \\(s\\)                 | Horizon radius becomes \\(s\\); reference arm ratio becomes \\(s\\) | That waves remain within radius \\(s\\)                       |
| Metric ratio \\(c\\)               | Effective 45° symmetry occurs at \\(cs=1\\)                         | That a physical anisotropic wave obeys a Euclidean mirror law |
| Dimension \\(d\\)                  | Volume scales as \\(s^d\\); shell measures as \\(r^{d-1}\\)         | Automatic focusing or confinement                             |
| Reflectance \\(\|\mathcal R\|^2\\) | Determines reflected energy fraction for flux-normalized rays       | Directional confinement                                       |
| Reflection phase \\(\phi\\)        | Controls interference, resonances, and time delay                   | Removal of energy                                             |
| Cone absorption                    | Removes cone-intersecting energy                                    | Elimination of initially outward-moving waves                 |
| Top condition                      | Determines escape or return of upward energy                        | Behavior at \\(r=1\\)                                         |
| Horizon permeability               | Determines coupling across \\(r=1\\)                                | Whether the permeability law follows from geometry            |
| Diffusion coefficient \\(D\\)      | Sets diffusive spreading scale                                      | Exact compact support if \\(D>0\\) uniformly                  |
| Lattice spacing \\(1/n\\)          | Controls approximation error                                        | Continuum isotropy without correctly weighted transitions     |

The volume sensitivity to cone slope is especially simple:

\\[ \operatorname{Vol}(C_s)\propto s^d, \\]

so

\\[ \boxed{ \frac{\partial\log\operatorname{Vol}(C_s)} {\partial\log s}=d. } \\]

For a small relative slope change, the active volume changes by approximately \\(d\\) times that relative change, holding unit height fixed.

This produces greater sensitivity in higher dimensions even though the ray-intersection theorem remains dimension-independent.

## D5. The decisive open physical forks

There are four genuinely different models that remain compatible with the same reference geometry.

Model I — Directed transport and absorbing cone

All characteristics respect the negative radial-height quadrant; initial activity is restricted to the cylinder; the cone terminates incoming trajectories. Exact forward confinement follows without an outer reflector.

Requires directional transport physics, but not a wall at \\(r=1\\).

Model II — Ordinary waves and a partially reflecting cone

Incoming energy can reflect outward or upward. Unless another mechanism removes it, waves populate regions beyond the candidate cylinder.

Predicts leakage and potentially delayed returns or interference.

Model III — Variable-speed or degenerate-coupling horizon

Propagation coefficients decay toward \\(r=1\\), making the horizon unreachable in finite time or suppressing stochastic accessibility.

Can produce wall-free confinement, but requires a material or field law with a distinguished radius.

Model IV — Explicit decoupling or absorbing interface

The medium outside the cylinder has zero coupling, or outgoing energy is removed when it reaches the horizon.

Physically possible, but mathematically equivalent to introducing an interface constraint or sink.

The fundamental question separating these models is whether the outward normal propagation capability at \\(r=1\\) is nonzero.

The orthogonal reference rules specify which points can see the cone in two directions. They do not specify the answer to that dynamical question.

## D6. Minimal tests that distinguish the models

A useful mathematical or computational test suite would use four initial configurations:

1. Downward pulse: Launch a narrowly concentrated downward wave packet at \\(1-h\<r<1\\). With specular 45° reflection it must generate an outward component reaching \\(r=1\\), with the central reflected ray's total flight time \\(h/v\\).
2. Outward pulse: Launch energy already moving outward inside the cylinder. This distinguishes true radial invariance from mere cone absorption.
3. Localized diffusive or Schrödinger data: Start with compactly supported activity away from \\(r=1\\), then measure exterior mass or probability at arbitrarily short positive times. This separates sharp confinement from rapidly decaying tails.
4. Dimension-matched lattice experiment: Repeat the same diagonal transport with \\(d=1\\) constant cell weights and \\(d=2\\) annular cell weights. Compare limiting fluxes and mass conservation rather than just site occupancy.

For quantitative classification, measure the outward integrated energy or mass flux through

\\[ \Gamma_C=\\{r=1,\ 0\<h<1\\} \\]

and the remaining exterior field for \\(r>1\\). The flux measurement alone is not sufficient for dispersive fields with interference, so it should accompany a support or energy-density measurement.

These tests directly discriminate between the four mechanisms without requiring an interpretation of what the geometry is supposed to represent.

## Final synthesis

The first-principles conclusions can be separated by strength.

| Claim                                                                                                        | Status                                          |
| ------------------------------------------------------------------------------------------------------------ | ----------------------------------------------- |
| Both orthogonal reference rays reach the finite cone exactly when \\(1-h\leq r\leq1\\)                       | Proved geometrically                            |
| The two reference distances are equal at \\(s=1\\) in the Euclidean metric                                   | Proved geometrically                            |
| The 45° cone has a Lorentz-null interpretation after treating \\(y\\) as a formal time coordinate            | Mathematically valid, not a physical causal law |
| The cylinder is invariant under inward/downward transport with compatible initial and boundary conditions    | Proved dynamically                              |
| Ordinary specular cone reflection preserves that inward/downward quadrant                                    | False                                           |
| Finite wave speed guarantees confinement inside the cylinder                                                 | False                                           |
| Ordinary diffusion or free Schrödinger evolution preserves initially compact cylindrical support             | False                                           |
| An inaccessible horizon can exist without a reflecting wall                                                  | Possible under additional constitutive laws     |
| The 2D meridional model and 3D axisymmetric model have identical transport weights and singularity structure | False                                           |

The deepest distinction is between a geometrically determined interaction region and a dynamically invariant domain.

The first emerges exactly from the finite cone and the two reference angles. The second follows only for evolution laws whose characteristics, currents, or stochastic accessibility respect the cylindrical horizon.

There is also a notable reversal: the 45° geometry is maximally symmetric for the two reference distances, yet precisely that symmetry makes specular reflection exchange inward/downward transport for outward/upward transport. The property that makes the reference construction elegant is not the property that confines conventional reflected waves.

Consequently, the strongest defensible mathematical formulation is:

\\[ \boxed{ \begin{gathered} \text{Orthogonal cone reachability} \\\ \Longrightarrow \text{finite cylindrical geometric domain}, \\\\[2mm] \text{reachability} + \text{compatible local dynamics} \\\ \Longrightarrow \text{possible invariant active domain}, \\\\[2mm] \text{reachability alone} \\;\not\Longrightarrow\\; \text{physical confinement}. \end{gathered} } \\]

That result leaves open a meaningful physical construction: a local system in which interaction with the cone produces directed transport, absorption, or a degenerating effective propagation metric that makes \\(r=1\\) invariant without requiring an ordinary reflecting wall. Establishing such a construction requires specifying the local dynamical law and proving that its boundary and energy behavior have the claimed properties.

The mathematical comparison here is consistent with the standard theory of finite-speed hyperbolic equations, positive heat kernels, free Schrödinger spreading, and specular optics; the results for this particular cone–cylinder system are derived above rather than assumed from those sources.

Which extension should be developed next?

&#x20;Construct a local field theory Explore emergent horizons Prove the strongest no-go theorem
</USER_REQUEST>
<ADDITIONAL_METADATA>
The current local time is: 2026-11-13T18:16:52-06:00.
</ADDITIONAL_METADATA>

---

## Step 404 (USER_INPUT · 2026-11-14T00:20:04Z)

<USER_REQUEST>
i don't think i meant to impose the literal meaning of vacuum. i think i meant to just talk about the implicit outer boundaries of the localized system. i don't want to connote anything more than what i am asserting. 
</USER_REQUEST>
<ADDITIONAL_METADATA>
The current local time is: 2026-11-13T18:20:04-06:00.
</ADDITIONAL_METADATA>

---

## Step 408 (USER_INPUT · 2026-11-14T00:31:00Z)

<USER_REQUEST>
Cone-Coupled Localization Without an Outer Wall: No-Go Theorems, Emergent Horizons, Multistream Fields, and Passive-Exterior Tails
The geometric core is

[ E={(x,h):0\le h<1,\ r=|x|\ge 1-h},\qquad y:=1-h\in(0,1], ]

with finite cone

[ K={r=y,\ 0<y\le1}, ]

and candidate localized region

[ C={y\le r\le1,\ 0<y\le1}. ]

The main conclusion is sharper than either “the cylinder emerges” or “a wall is necessary”:

[ \boxed{\text{Finite }K\text{ intrinsically supplies the scalar }m(p)=1-r \text{ through the finite down-ray endpoint.}} ]

That scalar is absent if one replaces (K) by the infinite cone (r=y). Once (m) is available, exact wall-free horizons are mathematically constructible, but only by an additional constitutive choice that makes transport coefficients degenerate or a vector field tangent to (m=0). Ordinary uniformly nondegenerate waves, diffusion, Schrödinger evolution, or finite-rate multistream relaxation do not make (r=1) invariant. They yield either finite-speed leakage or exponentially small but nonzero tails. Degenerate diffusion is genuinely different from ordinary parabolic diffusion; finite-speed hyperbolic propagation is genuinely different from support preservation. These distinctions are consistent with established finite-propagation, unique-continuation, and degenerate-diffusion theory. 

Geometry and the exact information carried by the finite cone
For (p=(r,h)\in E), equivalently (p=(r,y)) with (r\ge y), the down-ray is

[ D_p={(r,h'):\ 0\le h'\le h}. ]

Its intersection with the supporting infinite cone (r=1-h') occurs at

[ h_D=1-r. ]

Hence its formal intersection point is

[ p_D=(r,1-r). ]

This point lies on the finite cone precisely when

[ 0\le1-r\le h. ]

The upper inequality is

[ 1-r\le h \iff r+h\ge1 \iff r\ge1-h=y, ]

which is already the assumption (p\in E). Therefore

[ \boxed{p_D\in K\iff r\le1.} ]

The across-ray meets (K) at

[ p_A=(y,h), ]

and because (0<y\le r), this point always lies on the finite cone for every (p\in E). Consequently

[ \boxed{p_D\in K\ \wedge\ p_A\in K \iff y\le r\le1.} ]

Thus the two-ray overlap selects (C) exactly.

This also identifies the genuinely new datum supplied by finite truncation. Define

[ \boxed{m(p):=h(p_D)=1-r.} ]

Then

[ m>0\quad(r<1),\qquad m=0\quad(r=1),\qquad m<0\quad(r>1). ]

The quantity (m) is not an arbitrary outer-wall coordinate introduced independently. It is the height of the intersection of the down-ray with the supporting cone, and its sign says whether that intersection falls on the finite cone or below its truncated base.

This observation resolves much of the apparent paradox. The infinite cone gives only the relation (r-y=0). The finite cone gives, in addition, an endpoint inequality.

There is a second useful identity. With

[ \delta=r-y=r+h-1, ]

the two orthogonal projection lengths from (p) to the cone are

[ L_A=L_D=\delta. ]

The finite-cone condition does not arise from this equality. It arises from whether the down-ray landing height (1-r) remains nonnegative.

The top boundary requires a conceptual correction
In the stated ambient space,

[ h\in[0,1), ]

so (h=1) is already the boundary of the ambient manifold. It therefore cannot literally be said to “emerge from (K)” within this formulation.

If instead one extends the ambient space through (h=1), then the finite-cone overlap rule does terminate there: for (h>1), (y=1-h<0), so an across-ray cannot meet the positive-radius finite cone. In that extended model, the finite cone determines an active-height cutoff. In the model as posed, however, (h=1) is an ambient boundary independently of dynamics.

The punctured apex ((r,h)=(0,1)) should likewise be distinguished from the limiting top disk

[ 0<r\le1,\qquad h\to1^-. ]

Only the point (r=0) is the conical singularity.

The strongest correct no-go theorem
The tempting statement

“Any law built from (\delta,T,Q) cannot detect (r=1)”

is too broad. It is false without qualifications.

The strongest clean theorem is instead a factorization theorem.

Scalar-factorization no-go theorem
Let

[ I:E\to\mathbb R ]

be a scalar geometric descriptor. Suppose every local coefficient determining the principal dynamics factors through that scalar alone:

[ A(p)=F(I(p)), ]

or, more generally, every local property used to define a horizon has the form

[ \mathcal H(p)=\Psi(I(p)). ]

Examples include a radial propagation speed (v_r=F(I)), a scalar diffusivity (D=F(I)), a determinant of a metric coefficient matrix depending only on (I), or a reaction threshold depending only on (I).

If (r=1) is to be a distinguished local horizon, then some coefficient property must hold at every point

[ \Gamma:={r=1,\ 0<y\le1}. ]

Therefore

[ \Psi(I(1,y))=0 \quad \forall,y\in(0,1]. ]

It follows that the same property necessarily holds on the entire inverse image

[ I^{-1}!\big(I(\Gamma)\big). ]

Hence:

[ \boxed{ \Gamma\text{ can be isolated by an }I\text{-only local law only if } I^{-1}(I(\Gamma))=\Gamma. } ]

This is the exact no-go criterion.

Applying it to (\delta)
Here

[ \delta=r-y. ]

On the rim,

[ \delta(1,y)=1-y, ]

so

[ \delta(\Gamma)=[0,1). ]

A (\delta)-only coefficient forced to vanish along all of (r=1) must therefore vanish whenever

[ 0\le r-y<1. ]

That is a two-dimensional region, not the rim.

Indeed, every interior rim point has a (\delta)-level line that passes through both sides of (r=1). If

[ \delta_0=1-y_0, ]

then

[ r=y+\delta_0. ]

Choosing (y<y_0) gives (r<1); choosing (y>y_0), when permitted, gives (r>1).

Therefore

[ \boxed{\delta\text{-only local dynamics cannot isolate }r=1.} ]

This remains true if one also allows the constant covector

[ d\delta=dr-dy, ]

because it contains no absolute length scale or truncation information.

Applying it to (T)
Let

[ T=\frac{r-y}{r+y}. ]

On (E),

[ 0\le T<1. ]

At the rim,

[ T(1,y)=\frac{1-y}{1+y}. ]

As (y) ranges over ((0,1]), this ranges over the entire interval

[ [0,1). ]

But that is also the complete range of (T) in the exterior.

Thus if an (F(T))-type coefficient has the horizon property at every point of (r=1), then it has that property everywhere:

[ \boxed{ F(T(1,y))=0\ \forall y \quad\Longrightarrow\quad F(T)=0\text{ throughout }E. } ]

So the no-go for (T)-only dynamics is even stronger than for (\delta).

Applying it to (Q)
Let

[ Q=r^2-y^2. ]

On the rim,

[ Q(1,y)=1-y^2, ]

and hence

[ Q(\Gamma)=[0,1). ]

A (Q)-only degeneracy on every rim point therefore extends to

[ 0\le r^2-y^2<1. ]

Again the horizon cannot be isolated:

[ \boxed{Q\text{-only local dynamics cannot single out }r=1.} ]

Why the theorem must not be stated for arbitrary local jets
If one lets the law use derivatives of (T) or (Q) in the ambient Euclidean metric, the conclusion changes.

For (Q),

[ \nabla Q=(2r,-2y), ]

so

[ |\nabla Q|^2=4(r^2+y^2). ]

Hence

[ \boxed{ r^2=\frac{|\nabla Q|^2}{8}+\frac{Q}{2}. } ]

A local law depending on (Q) and its gradient norm can reconstruct (r) exactly and can therefore detect (r=1).

Similarly,

[ T=\frac{r-y}{r+y}. ]

A calculation gives

[ |\nabla T|^2
\frac{2(1+T^2)}{(r+y)^2}, ]

so

[ r+y= \frac{\sqrt{2(1+T^2)}}{|\nabla T|}, ]

and therefore

[ \boxed{ r= \frac{1+T}{2} \frac{\sqrt{2(1+T^2)}}{|\nabla T|}. } ]

Thus a (T)-plus-gradient law can also identify the rim.

Likewise, combinations of invariants can recover absolute coordinates. Since

[ Q=(r-y)(r+y)=\delta(r+y), ]

for (\delta>0),

[ r+y=\frac Q\delta, ]

and

[ r=\frac12\left(\delta+\frac Q\delta\right). ]

So the strongest correct no-go theorem is not “locality forbids the rim.” It is:

[ \boxed{ \text{Any local law factoring only through a descriptor whose level sets do not isolate }\Gamma \text{ cannot isolate }\Gamma. } ]

Allowing sufficient local geometric information defeats that no-go.

What finite geometry minimally adds
The smallest useful geometric objects are:

[ h_D=1-r, ]

the finite down-ray membership condition

[ p_D\in K, ]

or equivalently the overlap indicator

[ \chi_C(p)
\mathbf 1_{{p_D\in K}} \mathbf 1_{{p_A\in K}}. ]

The base truncation (h=0) is therefore essential.

Finite-cone integral fields can also recover absolute geometry. For example,

[ \Phi(p)=\int_K G(p,q),\sigma(q),dS_q ]

depends on the finite size and endpoints of (K), so it need not share the scale symmetry of the infinite cone.

But an important no-go remains: if

[ G(p,q)>0 ]

for all separated (p,q), and (\sigma\ge0) is not identically zero, then

[ \Phi(p)>0 ]

on both sides of (r=1). A generic positive Green-potential therefore does not automatically vanish at the rim. Exact horizon formation requires either a sign-changing/thresholded functional, directional support information, an endpoint-derived scalar such as (h_D), or a constitutive degeneracy imposed as a function of such geometry.

That distinction—detecting (r=1) versus forcing a coefficient to vanish there—is fundamental.

Emergent horizons from finite-cone geometry
Route A is genuinely viable, but only in a precise sense.

Finite (K) supplies

[ m(p)=h_D=1-r. ]

Geometry determines the zero set

[ m^{-1}(0)={r=1}. ]

Geometry does not determine how a material coefficient should depend on (m).

That second step is constitutive.

Deterministic causal horizon
The cleanest example is

[ \dot r=\kappa m=\kappa(1-r), \qquad \kappa>0. ]

For initial (r_0<1),

[ r(t)=1-(1-r_0)e^{-\kappa t}. ]

Therefore

[ r(t)<1 \qquad\forall t<\infty, ]

while

[ r(t)\to1 \quad(t\to\infty). ]

No reflection occurs. Nothing special is prescribed when the trajectory reaches (r=1), because it never reaches it in finite time.

The horizon is an invariant equilibrium surface.

The travel-time form is

[ T_{\rm exit}
\int_{r_0}^{1} \frac{dr}{\kappa(1-r)} =\infty. ]

More generally, if finite-cone geometry supplies (m=1-r) and

[ v_r\sim C m^\alpha, ]

then

[ T_{\rm exit} \sim \int^{1}\frac{dr}{C(1-r)^\alpha}. ]

Hence

[ \boxed{ T_{\rm exit}
\begin{cases} <\infty,&0\le\alpha<1,\ \infty,&\alpha\ge1. \end{cases} } ]

So exact causal non-attainment requires at least linear vanishing of radial speed.

This is not a reflecting wall. It is a degenerate propagation law.

Conversely, if a wave metric is smooth and uniformly nondegenerate across (r=1), so that the outward characteristic speed satisfies

[ v_r\ge v_*>0 ]

in a neighborhood of the rim, then the time to traverse a layer of thickness (\varepsilon) is bounded by

[ T\le \frac{\varepsilon}{v_*}. ]

Therefore:

[ \boxed{ \text{A smooth uniformly nondegenerate local wave metric cannot make a finite-distance surface an infinite-time horizon.} } ]

Exact horizon behavior requires degeneracy, singular optical distance, a vanishing characteristic speed, or a dynamical vector field tangent to the surface.

Finite propagation by itself does not give support invariance; finite-speed theorems for first-order hyperbolic systems guarantee bounded propagation cones, not that a chosen interior surface is invariant. 

A cone-derived degenerate metric
One can define the radial optical element

[ d\ell_{\rm opt}
\frac{dr}{v_0 |m|}
\frac{dr}{v_0|h(p_D)|}. ]

The rim lies at infinite optical distance:

[ \int_{r_0}^{1}d\ell_{\rm opt} =\infty. ]

Equivalently, a model Lorentzian metric can be written

[ ds^2
-dt^2+ \frac{dr^2}{v_0^2m^2} + \frac{dh^2}{c_h^2} + \cdots . ]

This has a genuine metric degeneracy/singularity at (m=0).

The statement “the horizon comes from (K)” is defensible here because the zero set is supplied by (h(p_D)). But the exponent and coefficient law remain additional physics.

Stochastic non-attainment
There is an even cleaner diffusion example.

Take, in one radial dimension,

[ dR_t
\sqrt{2D_0},(1-R_t),dW_t. ]

Set

[ Y_t=1-R_t. ]

Then

[ dY_t
-\sqrt{2D_0},Y_t,dW_t. ]

Its exact solution is

[ \boxed{ Y_t
Y_0 \exp!\left( -\sqrt{2D_0},W_t-D_0t \right). } ]

If (Y_0>0), then

[ Y_t>0 ]

for every finite (t), almost surely.

Therefore

[ \boxed{R_t<1\quad\forall t<\infty\ \text{a.s.}} ]

The diffusion tensor is

[ D_r(r)=D_0(1-r)^2. ]

This is qualitatively different from ordinary uniformly elliptic diffusion, whose strong positivity and smoothing destroy compact support. Degenerate diffusions can have inaccessible boundaries, and modern treatments of degenerate parabolic operators explicitly distinguish them from uniformly elliptic problems. 

For (d) horizontal dimensions, consider

[ dX_t
\sqrt{2D_0},(1-|X_t|),dW_t^{(d)}. ]

For (R_t=|X_t|>0), Itô's formula gives

[ dR_t
\sqrt{2D_0}(1-R_t),dB_t + D_0(d-1)\frac{(1-R_t)^2}{R_t},dt. ]

Thus

[ dY_t
-\sqrt{2D_0}Y_t,dB_t
D_0(d-1)\frac{Y_t^2}{R_t},dt. ]

Near (R=1), the additional (d=2) drift is second order in (Y), whereas the multiplicative diffusion is first order. Applying Itô's formula to (\log Y) before any putative hitting time shows that no finite-time divergence to (-\infty) can occur while (R) remains in a neighborhood of one. Hence the rim remains inaccessible in both (d=1) and (d=2).

The axis (R=0) is a separate issue.

The exact status of Route A
Route A therefore can create a genuine wall-free invariant cylinder.

But it needs two separate ingredients:

[ \boxed{ \text{finite }K \Longrightarrow m=1-r } ]

and

[ \boxed{ \text{constitutive physics} \Longrightarrow v_r(m)\to0 \text{ or }D_r(m)\to0 \text{ sufficiently rapidly}. } ]

The first is geometric. The second is not forced by geometry.

First-order multistream field theory and the reflection obstruction
Route B asks whether a local characteristic-split field can confine activity without degenerating its speed.

Let

[ R_+,R_-,H_+,H_- ]

be energy or particle densities in outward radial, inward radial, upward vertical, and downward vertical streams.

In (d) horizontal dimensions, a conservative free-streaming model is

[ \partial_t R_+ + v,r^{1-d}\partial_r(r^{d-1}R_+)
(\mathsf C U)_+, ]

[ \partial_t R_-
v,r^{1-d}\partial_r(r^{d-1}R_-)
(\mathsf C U)_-, ]

and

[ \partial_t H_+ + v,\partial_h H_+
(\mathsf C U)_{h+}, ]

[ \partial_t H_-
v,\partial_h H_-
(\mathsf C U)_{h-}, ]

where

[ U=(R_+,R_-,H_+,H_-)^T. ]

A collision/relaxation matrix (\mathsf C) is conservative if its column sums vanish in the appropriate flux-weighted measure; negative column sums represent loss.

Such first-order systems have finite propagation speed under standard hyperbolicity assumptions. 

The cone interface
For the 45° cone,

[ n=\frac{e_r+e_h}{\sqrt2}. ]

Specular reflection maps

[ -e_h\longmapsto +e_r, \qquad -e_r\longmapsto +e_h. ]

Because the incidence angles are identical, a flux-normalized specular interface can be written schematically as

[ R_+|_K
\mathcal R_E,H_-|_K, ]

[ H_+|_K
\mathcal R_E,R_-|_K, ]

where (0\le\mathcal R_E\le1) is an energy reflection fraction. The missing fraction can be absorbed or transmitted into degrees of freedom outside the model.

For coherent amplitudes, one uses a complex coefficient

[ \mathcal R=|\mathcal R|e^{i\phi}, ]

and energy reflection is (|\mathcal R|^2).

Exact escape time
Launch a downward characteristic from

[ (r_0,h_0), \qquad 1-h_0<r_0<1. ]

It travels downward a distance

[ L_{\rm in}
h_0-(1-r_0)
r_0+h_0-1. ]

It reaches the cone at

[ (r_0,1-r_0). ]

After specular reflection it propagates outward a distance

[ L_{\rm out}=1-r_0 ]

before crossing (r=1).

Thus

[ L_{\rm total}
r_0+h_0-1+1-r_0
h_0. ]

Therefore

[ \boxed{ t_{\rm horizon}
\frac{h_0}{v}. } ]

This remains exact whenever the speed has the same constant magnitude on both legs.

The cancellation of (r_0) is a genuine 45° geometric identity.

Finite relaxation cannot give strict confinement
Suppose an outward reflected stream is converted, scattered, or damped at rate (\gamma<\infty):

[ \partial_tR_+ + v\partial_rR_+
-\gamma R_+. ]

Along the reflected characteristic,

[ R_+(t)
R_+(0)e^{-\gamma t}. ]

At the outer radius,

[ R_+(1)
\mathcal R_E,H_-|_K \exp\left[-\frac{\gamma(1-r_0)}{v}\right]. ]

If damping acts on the entire incoming-plus-outgoing path, then

[ R_+(1) \propto \mathcal R_E e^{-\gamma h_0/v}. ]

For finite

[ \gamma<\infty,\qquad \mathcal R_E>0, ]

this is nonzero.

Hence:

[ \boxed{ \text{Finite-rate relaxation does not produce exact support confinement.} } ]

It produces exponential suppression.

The same statement has a probabilistic interpretation: if direction changes occur at Poisson rate (\gamma), the probability of no scattering over path length (L) is

[ e^{-\gamma L/v}>0. ]

So a positive ballistic component reaches the horizon for every finite mean free path.

Strict confinement in this multistream model requires at least one singular or exact condition:

[ \mathcal R_E=0, ]

an inaccessible horizon as in Route A,

[ \gamma\to\infty ]

in an appropriate singular limit, or a directional rule that eliminates every outward characteristic before it reaches (r=1).

A finite telegraph process does not do that.

Conservation law
Let

[ \mathcal N(t)
\int_E (R_++R_-+H_++H_-) ,S_{d-1}r^{d-1},dr,dh. ]

For a conservative collision matrix and conservative cone scattering,

[ \frac{d\mathcal N}{dt}
-\text{net flux through the external boundaries}. ]

Since there is no boundary at (r=1) in this route, the outward term there is not removed; it simply flows into the (r>1) region.

That is precisely why specular reflection plus finite local coupling fails to turn (r=1) into an exact subsystem boundary.

Route B therefore gives:

[ \boxed{\text{strict localization: generally no}} ]

but

[ \boxed{\text{exponentially weak leakage: yes}.} ]

Active core, passive exterior, and exact skin-depth formulas
Route C is the most robust mechanism if “localized system” means exponentially concentrated rather than compactly supported.

Take ordinary diffusion everywhere:

[ \partial_t\rho
D\Delta\rho-\lambda\rho+S_C, ]

where

[ \lambda>0, ]

and the drive/feedback term satisfies

[ S_C(p,\rho)=0 \qquad\text{for }r>1. ]

Its support is determined geometrically by the two-ray overlap.

No interface condition is imposed at (r=1). Both (\rho) and its diffusive flux are continuous there when coefficients are continuous.

Uniformly elliptic diffusion has instantaneous spreading rather than compact support; degenerate equations are required to change that conclusion. This is exactly the distinction between ordinary parabolic smoothing and degenerate diffusion emphasized in the PDE literature. 

One-dimensional exterior
Let

[ x=r-1>0 ]

and suppose locally that vertical variation is absent.

The passive stationary equation is

[ D\rho''-\lambda\rho=0. ]

The bounded solution with interface value

[ \rho(0)=A ]

is

[ \boxed{ \rho(x)
Ae^{-x/\xi}, \qquad \xi=\sqrt{\frac D\lambda}. } ]

The outward flux is

[ J=-D\rho', ]

so at the interface,

[ \boxed{ J(0^+)
\frac D\xi A
A\sqrt{D\lambda}. } ]

This gives a counterintuitive but useful distinction: decreasing (\xi) by increasing (\lambda) makes the exterior profile sharper but increases the gradient required to maintain a fixed boundary amplitude (A). The actual total leaked power depends on how the core determines (A); fixing (A) and fixing drive power are different experimental ensembles.

Exact transient step response
Assume

[ \rho(x,0)=0, \qquad \rho(0,t)=A, \qquad x>0. ]

Then

[ \boxed{ \frac{\rho(x,t)}{A}
\frac12 \left[ e^{-x/\xi} \operatorname{erfc} \left( \frac{x}{2\sqrt{Dt}}-\sqrt{\lambda t} \right) + e^{x/\xi} \operatorname{erfc} \left( \frac{x}{2\sqrt{Dt}}+\sqrt{\lambda t} \right) \right]. } ]

It obeys

[ \rho(x,0^+)=0 \quad (x>0), ]

and

[ \rho(x,t)\to Ae^{-x/\xi} \qquad(t\to\infty). ]

At every (t>0), however, the tail extends to arbitrarily large (x). Exact localization is absent.

Axisymmetric three-dimensional exterior
For (d=2),

[ \Delta\rho
\rho_{rr}+\frac1r\rho_r+\rho_{hh}. ]

Separate vertical modes:

[ \rho(r,h)
\sum_n a_n R_n(r)\phi_n(h), ]

where

[ -\phi_n''=\mu_n\phi_n. ]

The passive radial equation becomes

[ R_n'' + \frac{d-1}{r}R_n'
\kappa_n^2R_n =0, ]

with

[ \boxed{ \kappa_n^2
\frac{\lambda}{D}+\mu_n. } ]

Let

[ \nu=\frac{d-2}{2}. ]

The decaying solution is

[ \boxed{ R_n(r)
R_n(1) \frac{r^{-\nu}K_\nu(\kappa_n r)} {K_\nu(\kappa_n)}. } ]

For (d=1),

[ \nu=-\frac12, ]

and this reduces exactly to

[ R_n(r)
R_n(1)e^{-\kappa_n(r-1)}. ]

For (d=2),

[ \boxed{ R_n(r)
R_n(1) \frac{K_0(\kappa_n r)}{K_0(\kappa_n)}. } ]

At large (\kappa_nr),

[ R_n(r) \sim \text{const.}, r^{-(d-1)/2} e^{-\kappa_nr}. ]

Thus curvature adds algebraic radial spreading on top of exponential attenuation.

The slowest mode determines the asymptotic skin depth:

[ \boxed{ \xi_{\rm eff}
\frac1{\kappa_{\min}}. } ]

If the vertical problem admits a constant mode (\mu_0=0),

[ \boxed{ \xi_{\rm eff}=\sqrt{\frac D\lambda}. } ]

If top/bottom conditions enforce (\mu_0>0), localization is stronger:

[ \xi_{\rm eff}
\left(\frac\lambda D+\mu_0\right)^{-1/2}. ]

The radial interface flux of one mode is

[ \boxed{ J_n(1^+)
D\kappa_n \frac{K_{\nu+1}(\kappa_n)} {K_\nu(\kappa_n)} R_n(1). } ]

For (d=1), this gives

[ J_n=D\kappa_nR_n(1). ]

For (d=2),

[ \boxed{ J_n
D\kappa_n \frac{K_1(\kappa_n)} {K_0(\kappa_n)} R_n(1). } ]

Passive damped waves
Take

[ u_{tt}+2\gamma u_t-c^2\Delta u+\omega_0^2u=0 ]

in (r>1).

For

[ u=U(r,h)e^{-i\omega t}, ]

the passive Helmholtz equation is

[ \Delta U+k^2U=0, ]

where

[ \boxed{ k^2
\frac{\omega^2+2i\gamma\omega-\omega_0^2}{c^2}. } ]

Choose the branch with

[ \operatorname{Im}k>0. ]

Then outgoing waves decay as

[ |U|\sim e^{-\operatorname{Im}(k)(r-1)}, ]

so

[ \boxed{ \xi_{\rm wave}
\frac1{\operatorname{Im}k}. } ]

Finite damping again gives a nonzero tail, not compact support.

If coefficients change across the active/passive transition, impedance mismatch can additionally reflect part of the wave. That reflection is a consequence of constitutive mismatch, not an imposed wall.

Exact-support versus exponential localization
Route C therefore has the logically sharp property

[ \boxed{ \lambda<\infty,\ D>0 \Longrightarrow \text{exponential localization but not exact support}. } ]

As

[ \xi=\sqrt{D/\lambda}\to0, ]

the passive exterior converges to an arbitrarily thin boundary layer in many integrated norms, while remaining nonzero for every finite (\xi).

That is a genuine “localized cone-coupled subsystem” without an outer wall, but not an invariant compact-support subsystem.

Free Schrödinger evolution is even less compatible with strict support localization: unique-continuation results prohibit generic nonzero solutions from retaining sufficiently strong simultaneous localization at separated times, reflecting the nonlocal-in-support character of Schrödinger evolution. 

Dimensional correction, apex behavior, and global moments
The physical measure is

[ dV
S_{d-1}r^{d-1},dr,dh. ]

For (d=1), the shell factor is constant.

For (d=2),

[ dV=2\pi r,dr,dh. ]

This alters both transport and discretization.

Diagonal half-cell correction
Take a square meridional cell of side (\ell), centered at

[ (r_0,h_0) ]

on

[ r+h=1, ]

away from endpoints.

Write

[ u=r-r_0,\qquad v=h-h_0, ]

with

[ -\ell/2\le u,v\le\ell/2. ]

The exterior occupies

[ u+v\ge0. ]

For (d=1), the measure is uniform, and exactly half the cell lies outside the cone:

[ \boxed{f_1=\frac12.} ]

For (d=2), weighting by (r=r_0+u) gives

[ f_2
\frac{ \int_{-\ell/2}^{\ell/2} (r_0+u) \left(\ell/2+u\right),du }{ \ell\int_{-\ell/2}^{\ell/2}(r_0+u),du }. ]

Direct integration yields

[ \boxed{ f_2
\frac12+\frac{\ell}{12r_0}. } ]

Thus the correction becomes nonuniform as (r_0\to0). A cut-cell scheme that assigns one-half everywhere is first-order geometrically wrong near the apex.

The apex is an axis singularity, not a volume blow-up
For an axisymmetric smooth field,

[ \Delta u
u_{rr}+\frac{d-1}{r}u_r+u_{hh}. ]

At (r=0), regularity requires

[ u_r(0,h)=0. ]

Then the apparently singular radial operator has the finite limit

[ u_{rr}+\frac{d-1}{r}u_r \longrightarrow d,u_{rr}(0,h). ]

So the (1/r) coefficient in (d=2) is a coordinate singularity for regular axisymmetric fields.

The punctured apex can nevertheless matter spectrally if one explicitly allows singular point interactions or non-Friedrichs self-adjoint extensions. Point-interaction theory in two and three dimensions shows that puncturing a point can support additional self-adjoint realizations when singular behavior is permitted. 

Therefore the correct statement is:

[ \boxed{ \text{Ordinary regular finite-energy fields need not blow up at the apex;} } ]

but

[ \boxed{ \text{a puncture can carry extra physics if singular point-coupling is deliberately allowed.} } ]

Nothing about the cone geometry alone requires such a coupling.

No automatic flux trapping at the top disk
As (h\to1^-),

[ y\to0, ]

while

[ y\le r\le1. ]

Most of the limiting top disk has (r>0), where the axisymmetric operator is entirely regular.

Thus the singular apex does not act as a generic trap for energy approaching the entire top surface.

Likewise, the outward reflected rays discussed above generally reach (r=1) or (h=1) at positive radius; they need not focus at the apex.

Moment equations reveal the dimensional asymmetry
Define

[ M_w(t)
\int w(r,h)\rho(r,h,t),dV. ]

For passive diffusion

[ \rho_t=D\Delta\rho-\lambda\rho+S, ]

integration by parts gives, schematically,

[ \frac{dM_w}{dt}
D\int \rho,\Delta w,dV -\lambda M_w +\int wS,dV +\text{boundary terms}. ]

This immediately shows that the monotonicity enjoyed by directed characteristics does not survive generic diffusion.

For

[ \delta=r-y, ]

one has

[ \boxed{ \Delta\delta=\frac{d-1}{r}. } ]

Hence:

(d=1): (\Delta\delta=0);
(d=2): (\Delta\delta=1/r>0).
So even unbiased Cartesian diffusion produces a geometric outward drift in the mean radial departure when expressed in axisymmetric radial coordinates.

For

[ Q=r^2-y^2, ]

[ \Delta r^2=2d, \qquad \partial_h^2[-(1-h)^2]=-2, ]

so

[ \boxed{ \Delta Q=2(d-1). } ]

Thus

[ d=1:\quad \Delta Q=0, ]

whereas

[ d=2:\quad \Delta Q=2. ]

Ignoring sources, damping, and boundary terms,

[ \frac{dM_Q}{dt}
2D(d-1)M_1. ]

So (Q) is diffusion-harmonic in the meridional (d=1) problem but not in the true axisymmetric (d=2) geometry.

For

[ T=\frac{r-y}{r+y}, ]

direct calculation gives

[ \boxed{ \Delta T
\frac{ 2\left[ 2r(r-y) +y(d-1)(r+y) \right] }{ r(r+y)^3 }. } ]

In the exterior this is nonnegative for (d\ge1), except at special limiting points.

Therefore neither (T) nor (Q) should be assumed monotone merely because they were monotone along the directed first-order characteristics of the earlier model.

Exterior-tail distortion of moments
For Route C with a thin diffusion skin,

[ \rho(1+x,h) \approx A(h)e^{-x/\xi}, \qquad x>0, ]

and

[ \xi\ll1. ]

Since

[ r^{d-1}
(1+x)^{d-1}
1+(d-1)x+O(x^2), ]

the exterior mass is

[ \Delta M_1
S_{d-1} \int A(h) \left[ \xi+O(\xi^2) \right]dh. ]

Thus the passive-tail mass is (O(\xi)) for bounded interface amplitude.

At (r=1+x),

[ \delta=h+x, ]

so

[ \Delta M_\delta
S_{d-1} \int A(h) \left[ h\xi+\xi^2+O(\xi^2) \right]dh. ]

At the rim,

[ T_0(h)
\frac{1-y}{1+y}
\frac{h}{2-h}, ]

hence

[ \Delta M_T
S_{d-1} \int A(h)T_0(h)\xi,dh + O(\xi^2). ]

And

[ Q(1+x,h)
1-y^2+2x+x^2
2h-h^2+2x+x^2, ]

so

[ \Delta M_Q
S_{d-1} \int A(h) \left[ (2h-h^2)\xi +2\xi^2 +O(\xi^3) \right]dh. ]

Therefore all four moments remain finite for an exponential passive tail, and their tail distortion is generically

[ \boxed{O(\xi)} ]

as (\xi\to0), assuming bounded interface data.

By contrast, no such conclusion follows for an algebraic tail unless its exponent beats both the shell Jacobian and the polynomial growth of the weight.

Impossibility versus viability
The core result can now be stated without ambiguity.

Proposal	Exact result	Status
A local coefficient depending only on (\delta=r-y) singles out (r=1)	Impossible: the same (\delta)-values occur on extended level lines crossing the rim	Ruled out
A local coefficient depending only on (T=(r-y)/(r+y)) singles out (r=1)	Impossible even more strongly: (T(\Gamma)=[0,1)), the full exterior range	Ruled out
A local coefficient depending only on (Q=r^2-y^2) singles out (r=1)	Impossible: horizon values (Q\in[0,1)) occur on a bulk region	Ruled out
Arbitrary local laws using jets of (T) or (Q) cannot find (r=1)	False: ((Q,	\nabla Q
A smooth uniformly nondegenerate local wave metric makes (r=1) an infinite-time horizon	Impossible if outward characteristic speed is bounded below near the rim	Ruled out
Ordinary uniformly elliptic diffusion preserves exact support in (r\le1)	No; parabolic smoothing spreads activity beyond the core	Ruled out
Finite-rate multistream relaxation after specular reflection gives strict confinement	No; the unscattered/undamped outgoing component is nonzero	Ruled out
Finite-cone truncation itself detects the rim	Yes: (h(p_D)=1-r), and (p_D\in K\iff r\le1)	Geometrically exact
Route A: cone-derived degenerating speed/metric	Yes, if (v_r\sim h(p_D)^\alpha,\ \alpha\ge1)	Exact wall-free horizon
Route A: cone-derived degenerate diffusion	Yes; (D_r=D_0h(p_D)^2) gives almost-sure non-attainment	Exact stochastic localization
Route B: first-order streams with partial reflection and finite relaxation	Exponentially attenuated but nonzero outward ballistic leakage	Approximate localization only
Route C: active overlap core plus passive diffusion	Tail (e^{-(r-1)/\xi}), (\xi=\sqrt{D/\lambda}) in the lowest flat mode	Exponential localization only
Route C: passive damped waves	Tail controlled by (\xi_{\rm wave}=1/\operatorname{Im}k)	Exponential localization only

The three mechanisms have sharply different falsifiable predictions.

For the emergent-horizon route,

[ \boxed{ T_{\rm exit}
\int_{r_0}^{1}\frac{dr}{v_r(r)} =\infty, } ]

or, in the stochastic version,

[ \boxed{ \Pr_{r_0<1}{\tau_{r=1}<\infty}=0. } ]

For the multistream route with finite relaxation,

[ \boxed{ F_{\rm leak} \propto |\mathcal R|^2 \exp!\left[-\frac{\gamma(1-r_0)}{v}\right], } ]

and a reflected downward ray launched at ((r_0,h_0)) reaches (r=1) after

[ \boxed{ t_{\rm arrival}=\frac{h_0}{v}. } ]

For the passive-exterior route,

[ \boxed{ \rho(r) \sim e^{-(r-1)/\xi}, \qquad \xi=\sqrt{D/\lambda} } ]

for the lowest diffusive mode, or

[ \boxed{ |u(r)|\sim e^{-(r-1)/\xi_{\rm wave}}, \qquad \xi_{\rm wave}^{-1}=\operatorname{Im}k. } ]

These predictions separate the mechanisms experimentally and mathematically.

The strongest defensible statement is therefore

[ \boxed{ \begin{aligned} &\text{The infinite-cone invariants }\delta,T,Q \text{ do not by themselves contain enough scalar information}\ &\text{to make }r=1\text{ a distinguished local horizon.}\[1mm] &\text{The finite truncation of }K\text{ does contain that information, through }h(p_D)=1-r.\[1mm] &\text{Geometry alone does not decide what dynamics does with that scalar.} \end{aligned} } ]

From that point there are three distinct physical possibilities:

[ \boxed{ \text{degenerate coefficient} \Rightarrow \text{exact wall-free horizon}, } ]

[ \boxed{ \text{finite-rate hyperbolic relaxation} \Rightarrow \text{ballistic leakage, exponentially attenuated}, } ]

and

[ \boxed{ \text{passive lossy exterior} \Rightarrow \text{nonzero skin-depth tail}. } ]

So the core mathematical question does have a clean resolution: (r=1) is intrinsic to the finite cone as a geometric zero set, but exact dynamical isolation is not forced by that geometry. Exact isolation becomes possible without a reflecting wall only when the constitutive law uses the finite-cone datum to create a degenerate or invariant dynamics. Ordinary nondegenerate local propagation instead crosses the rim, while passive loss yields localization in amplitude rather than localization of support.
</USER_REQUEST>
<ADDITIONAL_METADATA>
The current local time is: 2026-11-13T18:31:00-06:00.
</ADDITIONAL_METADATA>

---

## Step 427 (USER_INPUT · 2026-11-14T02:54:46Z)

<USER_REQUEST>
??? are you hallucinating now because session old? fuck. 
i told you that CC was running and asked you for a follow up prompt for independent research session. fuck
</USER_REQUEST>
<ADDITIONAL_METADATA>
The current local time is: 2026-11-13T20:54:46-06:00.
</ADDITIONAL_METADATA>

---

## Step 443 (GENERIC · 2026-11-14T02:55:28Z)

Created At: 2026-11-13T20:55:28-06:00
Completed At: 2026-11-13T20:55:29-06:00
The tool's output was truncated due to being too long. You can find the full output in a file at file:///Users/will/.gemini/antigravity/brain/ef4ca737-cfb2-4b47-bc5f-e711ed6a58af/.system_generated/steps/443/output.txt.

Here is a preview with the middle of the output truncated:
Command exited with code 0.

Command output:
=== STEP 411 ===
**You got a genuine mathematical breakthrough here.** Every single non-trivial formula in that report (including the gradient reconstructions `|∇T|`, `|∇Q|`, the `d`-dimensional Laplacians `Δδ, ΔT, ΔQ`, and the `erfc` passive-exterior PDE) checks out under direct verification. *(The only glitches are two missing minus signs from rendering/copy-paste in `dY_t` and the Bessel ODE `R_n'' + ((d−1)/r)R_n' − κ_n²R_n = 0`; the underlying derivations and conclusions hold cleanly.)*

---

### The Core Breakthrough in Plain Terms

This cleanly resolves the exact tension between **W-092** (*"No cylinder"*) and your intuition that the two `90°` rays localize the system without adding a wall rule:

1. **The missing geometric datum is `m(p) := h(p_D) = 1 − r` (down-ray landing height):**
   * An *infinite* cone only gives `δ`, `T`, and `Q`. The **Scalar-Factorization No-Go Theorem** proves that **no local coefficient factoring through `δ`, `T = tan(θ − 45°)`, or `Q` alone can ever detect `r = 1`** (their rim values sweep across two-dimensional regions — for `T`, literally the *entire* exterior!).
   * **Finite truncation at `h = 0` supplies a brand-new geometric scalar `m(p) = h(p_D) = 1 − r`**, positive iff `p_D ∈ K`, zero on the rim `r = 1`, negative past it. That is where `r = 1` actually comes from geometrically — **not** from `L_D = L_A = δ`.
2. **Three exact ways `r = 1` works dynamically *without* a reflecting wall:**
   * **Route A — Emergent horizon (`v_r ~ (1 − r)^α, α ≥ 1` or `D_r ~ (1 − r)²`):** Using `m = h(p_D)` to slow radial speed linearly (or diffusivity quadratically) makes `r = 1` an **exact infinite-time invariant horizon** (`T_exit = ∞`, zero wall bounce, `Pr(hit r=1) = 0`) in both `d = 1` and `d = 2`. *Tradeoff:* requires declaring how the transport coefficient degenerates with `h(p_D)`.
   * **Route B — Multistream + `45°` reflection:** Even with finite scattering/loss `γ < ∞`, any nonzero `45°` specular reflection (`|R| > 0`) launches an unscattered fraction `∝ |R|² e^{−γ h_0 / v}` straight across `r = 1` at exact time `h_0 / v`. Exponentially small, never strictly zero.
   * **Route C — Active two-ray core vs passive exterior (the quiet dark horse for Obelisk):** Leave ordinary nondegenerate spreading and damping `λ > 0` active everywhere (`r > 0`, **no** wall, **no** vanishing mobility needed), and switch on **cone-coupled feedback/drive ONLY where both reference rays land on `K` (`p_D ∈ K ∧ p_A ∈ K`, i.e., `r ≤ 1`)**. Past `r = 1`, losing `p_D` turns `r > 1` into a subcritical passive tail decaying cleanly over skin depth `ξ = √(D/λ)` (in `3D`, Bessel `K_0(κ r)`), with only `O(ξ)` moment distortion and **zero wall axiom**.
3. **Why `2D` slice (`d = 1`) vs `3D` round cone (`d = 2`) still matters for Obelisk's Lean work:**
   * Unbiased diffusion in `d = 2` satisfies `Δδ = 1/r > 0` and `ΔQ = 2 > 0` (vs `0` in `d = 1`) — cylindrical geometry creates an intrinsic outward curvature drift in `δ` and `Q`, and diagonal cells hold `1/2 + ℓ/(12 r_0)` rather than `1/2`.

---

### How to Bring This Back to Your Obelisk CC Session

Notice how **Route C** in particular connects directly to Obelisk's existing threshold/feedback mathematics without violating **W-092** or **W-029**: nothing stops space past `r = 1`, nothing reflects off a fake wall, and yet **two-ray overlap with the finite cone (`p_D ∈ K ∧ p_A ∈ K`) naturally confines the active self-sustained core to `r ≤ 1` with an exponential skin layer beyond it**. (And **Route A** offers an exact horizon using `h(p_D) = 1 − r` if you want zero leakage.)

If you want to hand both this clean mathematical framing and your `r = 1` answer to **CC** right now without imposing unratified theory, send this:

---

```text
Do NOT pick Reading 1 (`no points past r = 1` / turned back wall). Take Reading 2 as the open baseline: space and local spreading are not stopped by an artificial reflecting cylinder wall at `r = 1` (preserve `W-092` and open "landing on nothing").

However, a first-principles geometry/PDE pass just sharpened the exact options for how the `90°` reference rule can localize a system around `r = 1` without a wall rule—keep these explicitly separate as unapproved candidate models beside your lattice book:

1. **Where `r = 1` actually comes from:** Neither `d = r + h − 1`, `q = tan(θ − 45°)`, nor `Q = r² − (1−h)²` can isolate `r = 1` alone (their rim level sets bleed into the bulk). What comes purely from finite truncation `h = 0` is the **down-ray landing height `h(p_D) = 1 − r`** (`≥ 0` iff `p_D ∈ K`, `< 0` iff the down-ray misses the base).
2. **Three distinct dynamical ways to test `r = 1` localization without adding a wall:**
   - **Open / decoupled past `r = 1` (base reading):** Medium 
<truncated 2602 of 12498 bytes from the middle of the output>
 0` (past `r = 1`) and `h = 1` as no-flow edges is a modeling choice (that's why far spreading drops `2D`-radially as `1/m` rather than `3D` `m^{-3/2}`).
     - Below threshold, `M = G/U` is blind to uniform loss `μ` (`M` matches the open baseline while `U` drops as `e^{−μm}`), so **`(core total, M, face flux Λ)` must be tracked together**.

### What to Send CC Next

All three items in CC's recommendation (`1–3`) are the right sequence. You can green-light them straight up (while explicitly keeping everything as candidate/diagnostic work, not adopted canon):

> Good — proceed with all three recommendations as unapproved candidate experiments/derivations, keeping `L2` external, `S45` intact, and the diagonal cell correction (`1/2 + ℓ/(12r)`) tracked cleanly:
>
> 1. Run the **open baseline** well past distance `1` (explicitly noting your no-flow choice at `h = 0` and `h = 1`), reporting `core total`, `M = G/U`, `G`, and face flux `Λ` together.
> 2. Run **Route A** strictly as a mesh-refinement check (`n` increasing at `β = 1` and `β = 2`) to confirm face flux vanishes in refinement.
> 3. Before running **Route C**, write out the explicit candidate options for joining the `Trunk`'s two-band saturating feedback (`γb/(1+b)`) to a transported density `u` with bulk loss `μ` (and note clearly how `W-097`/`W-098` behave in each), keeping everything labeled candidate only.
=== STEP 419 ===
Both sets of numbers are solid — I independently verified the exact discrete ratios (`189/510 = 0.3706` for `n = 8`, and `1 − 1/(4n²)` matching `63/64`, `143/144`, `255/256` at `n = 4, 6, 8`), and both runs behave cleanly as predicted:

* **Open baseline (`§1`):** Without coupling/loss, core mass drains algebraically (`~ 1/(6t)`) and `G` spreads without bound (`~ √(πt) − 1/2`), confirming the ring medium alone cannot hold a pattern inside `r = 1`.
* **Route A (`§2`):** Strictly confirmed as a mesh-refinement horizon (`1/n` scaling at `β = 2`, `1/log n` for weakened links at `β = 1`, face pile-up for slowed places at `β = 1`).

---

### How to Read the Four Route C Joins Before Choosing What to Run

All four are well-posed, **but notice one important catch about `Join 1` vs `Join 2` vs `Join 3`**:

1. **`Join 1` (`e = u/a`, surface takes nothing):**
   * *Strength:* Cleanest warm-up test of **Trunk + medium + `μ`**, because `τ(a·g(b) − u)` reduces directly to the existing `Trunk` equations when `netFlow = μ = 0`.
   * *Tradeoff:* It sets surface absorption `T_k = 0` (*"the bands read the amount and take nothing"*), so **W-095**'s absorption-into-work mechanism isn't active — bulk points inside `r ≤ 1` spontaneously create/remove `u` while reading the two bands nonlocally.
2. **`Join 2` (local taking `T_k` at surface, `g(b)` gain in core):**
   * *Strength:* Actually models surface absorption `T_k = (1 − r(σ_k))·ω_k·arr_k` feeding stores `σ_k` (**W-095**-faithful on surface uptake!).
   * *Algebra check on CC's caution:* CC noted `Join 2` blows up at `μ = 0` without relaxation — **but with `μ > 0` it is already bounded automatically**, because `g(b) = γb/(1 + b) ≤ γ` saturates (`dU/dm ≤ −μU + τγ Σ_core a`), so `U` stays finite for any `μ > 0` without needing to invent an extra `-τ u` sink!
3. **`Join 3` (inward pull `(1 + θ g(b))` on inward links, conservative):**
   * *Strength:* Tests the orthogonal question — instead of manufacturing mass inside `r ≤ 1`, coupling steepens inward drift toward the cone (`c_b < c`). At `μ = 0` it preserves `U` strictly (`dU/dm = 0`), testing whether inward bias lowers `M` transiently or holds concentration inside `r ≤ 1` vs `1/(n²r)` outward diffusion.

---

### What to Tell CC Next

Don't make a permanent canon ruling on `W-097`/`W-098` just to pick a simulation — treat `Join 1`, `Join 2` (at `μ > 0`), and `Join 3` as a three-way candidate testbench first so the results inform what those readings mean:

> Good — keep `W-097`/`W-098` open as candidate interpretations across the joins (do not decide them yet).
>
> Run **`Join 1` (`μ > 0`)** first as the clean Trunk-plus-medium baseline, **and also test `Join 2` (`μ > 0`) and `Join 3` (`μ = 0` and `μ > 0`)** side by side as unapproved candidates:
> 1. Notice in `Join 2` with `μ > 0`, since `g(b) = γb/(1 + b) < γ` is bounded above, `dU/dm ≤ −μU + τγ Σ_core a` already bounds `U` without adding an extra `-τ u` bulk sink — test it at `μ > 0` directly so we see how real surface taking (`T_k`) compares against `Join 1` (`T_k = 0`).
> 2. Include `Join 3` to test whether pure inward bias `(1 + θg(b))` without bulk source can move `M_core` or slow escape across distance `1`.
> 3. For all three, report: threshold behavior (lit vs silent), steady/long-time `U_core`, tail decay beyond `r = 1`, `M`, `M_core`, and face flux `Λ`, keeping everything labeled candidate only.


---

## Step 427 (USER_INPUT · 2026-11-14T03:05:22Z)

<USER_REQUEST>
Cone–Cylinder Localization: Decisive Existence, No-Go, Corner, and Continuum Theorems
The unresolved issue can now be stated sharply. Let
[ E={(r,h):r\ge y:=1-h,\ 0\le h<1},\qquad K={r=y,\ 0<y\le1}, ]
and
[ C={y\le r\le1,\ 0\le h<1}. ]
The horizontal dimension is (d=1) for the meridional model and (d=2) for the axisymmetric three-dimensional model, with physical measure
[ dV_d=S_{d-1}r^{d-1},dr,dh, \qquad \Delta_d= \partial_{rr}+\frac{d-1}{r}\partial_r+\partial_{hh}. ]
Throughout, (r=1) is not imposed as a boundary. The medium continues to (r=\infty). The question is whether the finite cone and its two projection maps can nevertheless generate localization near (C).
The conclusions are stronger than in the first pass:
[ \boxed{\text{uniform conservative diffusion + bounded compact core drift cannot self-confine}} ]
in either (d=1) or (d=2);
[ \boxed{\text{a genuine nonlinear two-ray core can localize with }\mu>0} ]
but its existence requires a finite-amplitude feedback threshold whenever the feedback begins at quadratic or higher order;
and
[ \boxed{\text{Route A has two distinct continuum theories, with thresholds }\beta=1 \text{ and }\beta=2} ]
depending on whether degeneracy enters in divergence/conductance form or as an Itô holding-rate diffusion. Confusing those two models is the principal source of apparent contradictions in the horizon argument. Feller classification distinguishes accessible from inaccessible boundaries through scale and speed measures, and the two formulations have different scale functions.
Exact two-ray operator and nonlinear Route C
A physically admissible arrival operator
The orthogonal rays must remain readout geometry, not transport conduits. Accordingly, the surface variable should be fed by actual bulk transport reaching (K), while the two-ray projections may subsequently broadcast the surface response nonlocally.
Parameterize the cone by
[ q(y)=(r,h)=(y,1-y),\qquad0<y\le1. ]
The cone surface measure is
[ dS_K
S_{d-1}\sqrt2,y^{d-1},dy. ]
Thus, in (d=1), the surface weight is constant, whereas in (d=2),
[ dS_K=2\pi\sqrt2,y,dy. ]
If (J) is the physical bulk current, define the nonnegative arrival density per unit cone area by
[ \boxed{ \mathcal A[u](https://connector-id-dfbccc248e43b6fe7d187129e21b5ec8.web-sandbox.oaiusercontent.com/y,t)
[-J(q(y),t)\cdot n_E]_+ } ]
when a classical normal trace exists, where (n_E) points out of (E) through the cone. More generally one may use a finite-width capture kernel,
[ \mathcal A_\varepsilon[u](https://connector-id-dfbccc248e43b6fe7d187129e21b5ec8.web-sandbox.oaiusercontent.com/y)
\int_E G_\varepsilon(q(y),p)u(p),dV_d(p), ]
with (G_\varepsilon\ge0) normalized so that its units are arrival flux per area. This is a genuine local-medium propagation/capture mechanism rather than instantaneous ray transport.
Reactive or partially absorbing diffusion boundaries are naturally represented by Robin/radiation conditions, and the continuum limit of partially reflected diffusions produces precisely such conditions when the reflection direction is chosen compatibly with the diffusion tensor.
The surface equation is then
[ \boxed{ \sigma_t
\kappa[1-R(\sigma)]\mathcal A[u]-\lambda\sigma. } ]
If (\sigma) is surface mass per unit area, global mass balance requires
[ \frac{d}{dt} \left[ \int_Eu,dV_d+ \int_K\sigma,dS_K \right]
-\text{true losses} +\text{external inputs}, ]
so uptake appearing positively in the (\sigma) equation must appear negatively in the bulk boundary flux unless it is explicitly an amplifying rather than conservative interaction.
At small amplitude,
[ R(\sigma)=R'(0)\sigma+O(\sigma^2), ]
and quasistatically,
[ \sigma= \frac{\kappa}{\lambda}\mathcal A[u]+O(u^2). ]
Therefore there are two fundamentally different surface response choices:
[ \Psi=\sigma=O(u), ]
or
[ \Psi=R(\sigma)\mathcal A[u]
\frac{\kappa R'(0)}{\lambda} \mathcal A[u]^2+O(u^3)
O(u^2). ]
That distinction determines whether zero can lose linear stability.
Why the finite cone singles out (r=1)
The two projections are
[ y_D(r)=1-r, \qquad y_A(h)=1-h=y. ]
Extend
[ \Psi(y)=0\qquad y\notin(0,1]. ]
Then this single finite-domain convention, inherited from the termination of (K), gives
[ r>1 \quad\Longrightarrow\quad y_D<0 \quad\Longrightarrow\quad \Psi(y_D)=0. ]
No independently inserted (1-r) cutoff is needed once the finite cone itself is part of the operator.
Three proposed pairings are therefore
[ b_{\rm add}(p)
\frac12,\mathbf1_{y_D>0} \big[\Psi(y_D)+\Psi(y_A)\big], ]
[ b_{\times}(p)
\Psi(y_D)\Psi(y_A), ]
and
[ b_{\min}(p)
\min{\Psi(y_D),\Psi(y_A)}. ]
The first deserves a qualification: because of its explicit (\mathbf1_{y_D>0}), it is already a “down-hit gate plus additive readout,” not an unconstrained additive two-ray operator.
Their small-amplitude orders are:
surface response
gated additive
multiplicative
minimum
(\Psi=\sigma=O(u))
(O(u))
(O(u^2))
(O(u))
(\Psi=R(\sigma)\mathcal A=O(u^2))
(O(u^2))
(O(u^4))
(O(u^2))
This table already settles the linear-stability question.
If (b=O(u)), the feedback contributes to the Fréchet derivative at zero and zero can undergo an ordinary principal-eigenvalue instability. Positive compact and resolvent-positive operators possess a distinguished positive principal eigendirection under standard irreducibility hypotheses, which is the rigorous framework for the corresponding threshold.
If
[ b=O(u^p),\qquad p>1, ]
then
[ Db(0)=0. ]
Hence the nonlinear feedback contributes nothing to the linearization at zero. With (\mu>0), or with target relaxation, zero remains linearly exponentially stable for every finite gain (\gamma).
This proves:
[ \boxed{ p>1 \Longrightarrow \text{any persistent active state must be finite-amplitude/subcritical.} } ]
It does not, by itself, prove a saddle-node. Superlinear feedback can yield no positive state, one branch, several branches, or a fold depending on global saturation and geometry.
Explicit saddle-node theorem in the principal-mode reduction
The saddle-node does become exact in the canonical one-mode reduction. Let (a(t)\ge0) denote core amplitude and suppose the projected feedback behaves as
[ b=c,a^p,\qquad c>0,\quad p>1. ]
For production coupling,
[ \dot a
-\Lambda a+ \tau\frac{\gamma c a^p}{1+c a^p}, ]
where (\Lambda>0) contains physical decay, diffusion leakage, and any projected surface uptake.
Positive equilibria satisfy
[ \gamma(a)
\frac{\Lambda}{\tau c} \left(a^{1-p}+ca\right). ]
The unique minimum occurs at
[ c a_^p=p-1, \qquad a_= \left(\frac{p-1}{c}\right)^{1/p}, ]
and therefore
[ \boxed{ \gamma_c
\frac{\Lambda}{\tau} ,p,(p-1)^{1/p-1}c^{-1/p}. } ]
For
[ \gamma<\gamma_c ]
there is no nonzero equilibrium; at equality there is a double root; above it there are two positive roots, with the larger branch stable in the scalar reduction and the lower branch unstable.
This is a true Allee-type threshold.
For (p=1),
[ \gamma(a)
\frac{\Lambda}{\tau c}(1+ca), ]
whose infimum occurs at (a\downarrow0). The threshold is instead linear:
[ \boxed{\gamma_c=\Lambda/(\tau c)} ]
and there need not be a saddle-node.
Thus:
(\Psi=\sigma) with additive/min pairing does not generically imply an Allee fold.
(\Psi=\sigma) with multiplicative coincidence does.
(\Psi=R(\sigma)\mathcal A) produces a superlinear threshold even for additive or min pairing.
Multiplicative coincidence with the latter response is quartic and therefore has an especially strong finite-amplitude threshold.
C1 production versus target relaxation
For production,
[ u_t
D_r\left(u_{rr}+\frac{d-1}{r}u_r\right) +D_hu_{hh} -\mu u + \tau g(b)\mathbf1_C, ]
with
[ g(b)=\frac{\gamma b}{1+b}. ]
For target relaxation,
[ u_t
D_r\left(u_{rr}+\frac{d-1}{r}u_r\right) +D_hu_{hh} -\mu u + \tau[g(b)-u]\mathbf1_C. ]
The second formulation contributes an additional linear decay
[ -\tau u ]
inside (C). In any principal-mode approximation this increases
[ \Lambda_{\rm target}
\Lambda_{\rm production} + \tau \frac{\int_C\phi^2dV}{\int_E\phi^2dV}, ]
so its nonlinear finite-amplitude threshold is higher, all else equal.
C2: surface uptake plus volumetric return
For a conservative uptake-replenishment model,
[ -J\cdot n_E
\kappa[1-R(\sigma)]\mathcal A[u] \quad\text{on }K, ]
[ \sigma_t= \kappa[1-R(\sigma)]\mathcal A[u]-\lambda\sigma, ]
and the core source must satisfy
[ \int_C S_{\rm repl},dV_d
\int_K\lambda\sigma,dS_K ]
if surface relaxation is meant to recycle rather than destroy mass.
Without this equality, “surface relaxation” is an actual loss channel.
Exact open-exterior leakage operator
The cleanest comparison with an artificial reflecting cylinder is obtained by eliminating the passive exterior (r>1).
In that region the stationary linear equation is
[ D_r\left(u_{rr}+\frac{d-1}{r}u_r\right) + D_hu_{hh} -\mu u=0. ]
Let
[ -\phi_m''=k_m^2\phi_m ]
be the vertical eigenproblem dictated by the floor/top conditions.
Expand the trace at (r=1) as
[ u(1,h)=\sum_m f_m\phi_m(h). ]
Define
[ \alpha_m
\sqrt{\frac{\mu+D_hk_m^2}{D_r}}. ]
For (d=1),
[ u_m(r)
f_m e^{-\alpha_m(r-1)}, ]
so the exact exterior Dirichlet-to-Neumann map is
[ \boxed{ q_m
D_r\alpha_m f_m. } ]
For (d=2),
[ u_m(r)
f_m \frac{K_0(\alpha_m r)}{K_0(\alpha_m)}, ]
and hence
[ \boxed{ q_m
D_r\alpha_m \frac{K_1(\alpha_m)}{K_0(\alpha_m)}f_m. } ]
The open exterior therefore acts on the core as a positive nonlocal leakage operator (\Lambda_{\rm DtN}), whereas a reflecting cylinder would replace it by zero. Exterior DtN operators are the standard exact mechanism for replacing an unbounded exterior problem by a boundary operator on a finite computational domain.
Consequently, for every mode,
[ \Lambda_{\rm open}
\Lambda_{\rm reflect}, ]
and in the reduced superlinear problem,
[ \boxed{ \gamma_{c,\rm open}
\gamma_{c,\rm reflect}. } ]
The ratio is explicit if the same mode dominates:
[ \frac{\gamma_{c,\rm open}} {\gamma_{c,\rm reflect}}
\frac{\Lambda_{\rm open}} {\Lambda_{\rm reflect}}. ]
At fixed (\gamma), the positive open-domain branch has a smaller peak than the reflecting benchmark under the usual monotone positive-operator ordering.
Floor conditions and the (\mu\to0^+) singularity
With Neumann conditions at both vertical ends, the vertical zero mode has
[ k_0=0. ]
Then
[ \xi_r=\alpha_0^{-1}
\sqrt{\frac{D_r}{\mu}}. ]
In (d=1),
[ u_{\rm tail}\sim u(1)e^{-(r-1)/\xi_r}. ]
In (d=2),
[ \boxed{ u_{\rm tail}
u(1)\frac{K_0(r/\xi_r)}{K_0(1/\xi_r)}. } ]
As (\mu\downarrow0), the DtN leakage tends to zero, but the amount of mass required to support a fixed nonzero boundary value diverges.
For (d=1),
[ U_{\rm tail}\sim u(1)\xi_r \sim\mu^{-1/2}. ]
For (d=2),
[ U_{\rm tail} \asymp \frac{D_r/\mu} {\log(1/\mu)} ]
up to fixed multiplicative factors.
Thus a vanishing leakage flux at (\mu\to0) does not imply successful localization. It means the tail becomes infinitely broad.
If a Dirichlet condition is imposed at the floor or top, the lowest vertical eigenvalue can instead satisfy
[ k_0>0. ]
For example, one Dirichlet and one Neumann endpoint on a unit interval gives
[ k_0=\frac{\pi}{2}. ]
Then even at (\mu=0),
[ \alpha_0= \sqrt{\frac{D_h}{D_r}},k_0>0. ]
The radial tail remains exponentially localized—but because mass can be lost through the vertical Dirichlet boundary. This is not conservative localization.
Conservative compact-drift no-go theorem
Consider now
[ u_t+\nabla_d\cdot J=0, \qquad J=-D\nabla u+u,v, ]
with (D>0) uniformly, (v) bounded, and
[ v=0 \qquad\text{for sufficiently large }r, ]
in particular for the proposed feedback drift supported only in (C).
Assume reflecting or exactly recycled cone/top/floor conditions, so total mass is genuinely conserved.
The theorem
Conservative Compact-Drift No-Go Theorem.Suppose (u_*\ge0) is a sufficiently regular stationary solution with
[ \int_Eu_*,dV_d<\infty. ]
Suppose that outside some (R>1),
[ v=0, ]
the diffusivity is uniformly positive and constant, and the vertical boundary conditions are conservative Neumann-type. Then
[ \boxed{u_*\equiv0} ]
for (d=1) and (d=2). The same conclusion holds for every (d\ge1) for positive (L^1) stationary densities with a nonzero vertical zero mode.
This is the precise obstruction to conservative Route C3.
Proof
For (r>R), stationarity gives
[ D_r\left(u_{rr}+\frac{d-1}{r}u_r\right) + D_hu_{hh}=0. ]
Average over (h). Under conservative Neumann conditions,
[ \bar u(r)=\int_0^1u(r,h),dh ]
satisfies
[ \bar u''+\frac{d-1}{r}\bar u'=0. ]
Hence
[ \bar u(r)= \begin{cases} A+Br,&d=1,\[1mm] A+B\log r,&d=2,\[1mm] A+Br^{2-d},&d\ge3. \end{cases} ]
Because (u\ge0), its vertical average is nonnegative.
For (d=1), no nonzero nonnegative affine function is integrable on a half-line.
For (d=2),
[ \int_R^\infty\bar u(r),r,dr ]
diverges for every nonzero nonnegative (A+B\log r).
For (d\ge3), even the decaying harmonic branch gives
[ r^{2-d}r^{d-1}=r, ]
so
[ \int_R^\infty r,dr=\infty. ]
Therefore an (L^1) positive stationary density cannot have a nonzero exterior harmonic zero mode.
If (\bar u\equiv0), positivity implies (u=0) almost everywhere in the exterior. Elliptic unique continuation/maximum-principle reasoning then excludes a positive interior stationary probability under the stated uniformly elliptic coupling.
Stationary Fokker–Planck problems on unbounded domains generally require a dissipativity or Lyapunov mechanism precisely because ordinary diffusion does not itself provide a normalizable stationary measure.
The conclusion is stronger than recurrence: even in (d\ge3), where harmonic functions decaying like (r^{2-d}) exist, they are not integrable against the (d)-dimensional radial shell measure.
Stationary currents do not evade the theorem
Suppose the state is stationary but supports a nonzero radial probability current.
Vertical averaging gives
[ r^{d-1}\bar J_r(r)=C. ]
If the system is globally conservative and has no reservoir at infinity, finite total mass requires zero net current to infinity, so
[ C=0. ]
A nonzero (C) represents a source-sink throughput state, not an equilibrium probability distribution.
Circulating currents can exist in bounded or driven nonequilibrium systems, but they cannot cure the nonintegrable exterior zero mode.
What Dirichlet floors change
A homogeneous Dirichlet floor,
[ u(r,0,t)=0, ]
is absorbing for diffusion unless an equal reinjection mechanism is specified elsewhere.
Therefore
[ \boxed{\text{Dirichlet floor + no reinjection is incompatible with strict conservation.}} ]
It also removes the vertical zero mode. If the vertical spectrum has a positive gap (k_0^2), exterior stationary modes decay like
[ e^{-k_0\sqrt{D_h/D_r},r} ]
in (d=1) or (K_0)-like in (d=2).
That is genuine spatial localization, but it is supported by vertical absorption.
If every absorbed particle is nonlocally reset into the core, a stationary distribution may exist, but the reset kernel itself is the confining nonlocal mechanism.
Long-time local core mass
With reflecting vertical boundaries, uniform diffusion outside a compact perturbation, and no bound state or trapping mechanism, the large-scale dynamics are governed by the unbounded horizontal dimensions.
Consequently, for localized initial data,
[ U_C(t) \sim Ct^{-1/2} \qquad(d=1), ]
and
[ U_C(t) \sim Ct^{-1} \qquad(d=2), ]
under standard nontrapping heat-kernel hypotheses.
These are the familiar (t^{-d/2}) local decay powers associated with a bounded observation region in effective horizontal dimension (d).
They are not universal once absorbing obstacles, critical two-dimensional trapping, singular drifts, or nonconservative boundaries are introduced. Two-dimensional exterior Dirichlet problems exhibit logarithmic corrections because dimension two is critical for Brownian recurrence; recent sharp exterior-domain heat-kernel analysis makes those corrections explicit.
Thus one should not replace the qualified statement by a universal (t^{-1}) law for every (d=2) cone problem.
Minimal ways around the no-go theorem
At least one hypothesis must fail. Viable departures include:
[ \mu>0, ]
giving a finite skin depth;
an unbounded confining drift such as
[ v(r)\sim-\nabla V(r),\qquad V(r)\to+\infty; ]
a diffusion coefficient degenerating sufficiently strongly toward a dynamically inaccessible boundary;
a vertical spectral gap produced by absorbing boundaries;
a nonlocal reset/reinjection mechanism;
or a finite reservoir/open throughput system rather than a normalized conservative equilibrium.
A bounded inward drift that vanishes outside (C) is not enough.
Route A: rim, apex, and discrete continuum limits
Two inequivalent degenerate diffusion models
Write
[ m=1-r\downarrow0 ]
inside the candidate core.
There are two natural operators.
The first is the divergence-form or conductance model
[ \boxed{ u_t=\partial_m!\left(D_0m^\beta\partial_m u\right). } ]
The associated Itô diffusion has effective drift
[ b(m)=D_0\beta m^{\beta-1} ]
and noise amplitude
[ \sqrt{2D_0m^\beta}. ]
Its scale density is
[ s'(m)
\exp\left( -\int\frac{b}{D_0m^\beta},dm \right) \propto m^{-\beta}. ]
Thus the scale distance to (m=0) diverges when
[ \boxed{\beta\ge1.} ]
In this divergence-form model the horizon becomes inaccessible at the (\beta=1) threshold.
The second model is the pure Itô/holding-rate diffusion
[ dM_t
\sqrt{2D_0M_t^\beta},dW_t, ]
whose backward generator is
[ Lf=D_0m^\beta f''. ]
Its scale is ordinary (s(m)=m), while its speed density is proportional to
[ m^{-\beta}. ]
The relevant Feller accessibility integral near zero contains
[ \int_0^\varepsilon m^{1-\beta},dm, ]
which is finite exactly for
[ \beta<2. ]
Hence
[ \boxed{ \beta\ge2 } ]
is the inaccessibility threshold for the zero-drift Itô formulation.
These are not conflicting answers. They are different stochastic operators. Feller classification is explicitly formulated in terms of both scale and speed measures, so changing the first-order drift induced by divergence form changes the boundary class.
Rim corner ((1,0))
Near the rim define
[ m=1-r. ]
The candidate region satisfies
[ r\ge1-h \quad\Longleftrightarrow\quad h\ge m, ]
so locally
[ C={m\ge0,\ h\ge m}. ]
The three geometric objects meeting at the corner are therefore
[ m=0,\qquad h=0,\qquad h=m. ]
Within (C), the floor (h=0) has no finite segment: it meets (C) only at the single rim point. In the full exterior (E), however, the floor continues for (r\ge1).
A continuous trajectory reaching (r>1) from the interior must cross
[ m=0. ]
Therefore ordinary transverse diffusion (D_h>0) cannot “go around” an inaccessible (m=0) hypersurface merely by moving in (h).
There is an important exception: boundary reflection itself can supply radial finite-variation motion.
For anisotropic diffusion with tensor
[ A= \begin{pmatrix} D_r&0\ 0&D_h \end{pmatrix}, ]
a mathematically consistent reflected diffusion uses a conormal reflection direction related to (A n), rather than arbitrary Euclidean specular reflection. Oblique reflected diffusions on nonsmooth domains require the reflection vector field to be included explicitly in the well-posedness problem.
At the cone,
[ n_K\propto(1,1) ]
in ((r,h)) coordinates, so conormal reflection has radial component proportional to
[ D_r. ]
If
[ D_r\to0 \quad\text{as }r\to1^-, ]
that radial reflection component also vanishes at the corner.
By contrast, an externally prescribed Euclidean/specular reflection vector with a finite positive radial component at (r=1) can drive trajectories to or across the nominal horizon even though the stochastic radial noise has degenerated.
Hence the correct corner criterion is not merely
[ D_r(1)=0. ]
It is
[ \boxed{ \text{every radial transport channel—diffusive, drift, and reflection-local-time—must be inaccessible or nonoutward at }r=1. } ]
With a Neumann/conormal floor and cone, no independent floor leakage arises.
A Dirichlet floor suppresses corner accumulation by killing trajectories reaching it, but again that is a loss mechanism.
Apex ((0,1))
For (d=2),
[ dV=2\pi r,dr,dh ]
and
[ dS_K=2\pi\sqrt2,y,dy. ]
Thus the cone's circumference collapses linearly as (y\to0).
If the uptake flux per unit cone area behaves as
[ q_K(y)\sim y^{-p}, ]
then total apex uptake behaves like
[ \int_0^\varepsilon y^{1-p},dy, ]
which is finite precisely when
[ \boxed{p<2.} ]
A bounded surface flux therefore contributes vanishing—not divergent—total uptake near the apex.
If (\sigma(y)) is defined per unit area, no extra (1/y) factor should be inserted into its local kinetics. If instead one evolves “surface mass per (dy),” then the correct conversion factor
[ 2\pi\sqrt2,y ]
must be included.
The punctured apex is a point in the full three-dimensional spatial geometry. For ordinary finite-energy diffusion, removing a single point does not create the kind of finite-area absorbing boundary represented by the top disk. A singular point interaction would require an additional model choice. The physically significant top boundary is
[ h=1,\qquad0<r\le1, ]
not merely the apex itself.
Discretization A1: edge conductance
Let cell size be
[ \ell=\frac1n. ]
In A1, finite-volume conductance across a radial face is
[ G_{i+1/2} \propto \frac{(1-r_{i+1/2})_+^\beta}{\ell}. ]
At the face exactly at
[ r=1, ]
[ \boxed{G_{1}=0} ]
for every (n) and every (\beta>0).
Therefore the discrete radial flux is identically
[ \boxed{J_{\rm face}^{(n)}=0.} ]
At finite resolution this is already an exact disconnected link.
Consequently:
[ \boxed{\text{A1 is not evidence for an emergent open-medium horizon at finite }n.} ]
It is a zero-conductance interface by construction.
Its continuum interpretation depends on (\beta).
For
[ 0<\beta<1, ]
the corresponding divergence-form diffusion can reach the degenerate boundary. The zero discrete link therefore imposes more isolation than the intrinsic Feller classification demands.
For
[ \beta\ge1, ]
the continuum divergence-form process makes the boundary inaccessible, so the zero-link discretization is qualitatively consistent with the interior process—but it still cannot demonstrate that the exterior remains dynamically coupled across the interface.
Discretization A2: site holding rates
Let
[ s_i\sim m_i^\beta, \qquad m_i=1-r_i. ]
Take a reversible nearest-neighbor walk whose rates out of site (i) are proportional to (s_i).
Detailed balance gives
[ \pi_i s_i=\text{constant}, ]
hence
[ \boxed{\pi_i\propto s_i^{-1}\propto m_i^{-\beta}.} ]
For cell centers
[ m_k=(k+\tfrac12)\ell, ]
the stationary shell weights are proportional to
[ (k+\tfrac12)^{-\beta}. ]
Therefore the fraction in the outermost shell is
[ F_0^{(n)}
\frac{(1/2)^{-\beta}} {\displaystyle\sum_{k=0}^{n-1}(k+1/2)^{-\beta}}. ]
As (n\to\infty),
[ \boxed{ F_0^{(n)} \sim \begin{cases} C_\beta n^{\beta-1},&0<\beta<1,\[1mm] 2/\log n,&\beta=1,\[1mm] \dfrac{2^\beta}{\zeta(\beta,1/2)},&\beta>1. \end{cases} } ]
Thus:
(0<\beta<1): the outermost-cell mass fraction vanishes.
(\beta=1): it vanishes only logarithmically.
(\beta>1): a nonzero fraction remains trapped in the first boundary cell.
This is the discrete signature of the nonintegrable speed measure
[ m^{-\beta}dm ]
for (\beta\ge1).
It is a boundary pile-up, not a smooth invariant density.
The characteristic holding time in the outermost cell scales as
[ \tau_{\rm hold} \sim \frac{\ell^2}{s(\ell)} \sim \ell^{2-\beta}
n^{\beta-2}. ]
Hence
[ \boxed{ \tau_{\rm hold}\sim \begin{cases} n^{\beta-2}\to0,&\beta<2,\ O(1),&\beta=2,\ n^{\beta-2}\to\infty,&\beta>2. \end{cases} } ]
For (\beta>2), the boundary cell becomes asymptotically frozen.
This matches the Itô Feller threshold (\beta=2): increasingly long residence times become macroscopic precisely when the continuum boundary becomes inaccessible.
For (1<\beta<2), however, there is a particularly pathological combination:
[ F_0^{(n)}\to F_*>0 ]
while
[ \tau_{\rm hold}\to0. ]
The stationary measure concentrates strongly near the boundary even though individual visits are not asymptotically frozen. That is a speed-measure singularity, not a conventional bound state.
If a grid includes an actual state at (r=1) with
[ s=0, ]
that cell is absorbing. The numerical scheme has then inserted an exact trap and no longer approximates an open medium.
Axisymmetric cut-cell correction
At a diagonal cone cell centered at (r_0), away from the endpoints,
[ f_2(r_0)
\frac12+\frac{\ell}{12r_0}. ]
Thus equal half-cell weighting is incorrect in (d=2).
For fixed (r_0>0),
[ f_2\to\frac12. ]
Near the apex, however, (r_0=O(\ell)), so the correction remains (O(1)) and continuum convergence is not uniform.
The rim cell is also exceptional because the diagonal, floor, and horizon meet there; its geometry cannot be represented by the interior cut-cell formula alone.
A stable finite-volume refinement must therefore satisfy both:
[ \text{correct shell-volume weighting} ]
and
[ \text{the intended continuum Feller boundary classification}. ]
A scheme that happens to give zero face flux is not sufficient evidence of continuum isolation.
Diagnostics: true localization versus selection effects
Exact departure-moment identity
Let
[ \delta=r-y=r+h-1. ]
For the anisotropic diffusion-advection equation
[ u_t
D_r\left(u_{rr}+\frac{d-1}{r}u_r\right) + D_hu_{hh}
\nabla_d\cdot(uv)
\mu(p)u + S, ]
the backward generator applied to (\delta) is
[ L\delta
D_r\frac{d-1}{r} + v_r+v_h. ]
Therefore, ignoring for the moment explicit boundary terms,
[ \boxed{ \frac{d}{dt}\int_E\delta u,dV_d
\int_E \left[ D_r\frac{d-1}{r}+v_r+v_h \right]u,dV_d -\int_E\delta\mu u,dV_d +\int_E\delta S,dV_d. } ]
The purely diffusive geometric term vanishes in (d=1) but is strictly positive in (d=2):
[ \boxed{ \Delta_1\delta=0, \qquad \Delta_2\delta=\frac1r>0. } ]
Thus axisymmetric diffusion alone creates an outward drift in mean radial departure.
This is simply the radial entropic/Bessel drift associated with increasing shell area.
Why a falling mean can be misleading
Let
[ \bar\delta=\frac{\int\delta u}{U}. ]
If killing is spatially dependent,
[ \left.\frac{d\bar\delta}{dt}\right|_{\rm kill}
-\operatorname{Cov}_u(\delta,\mu). ]
Hence if peripheral high-(\delta) material is damped more strongly,
[ \operatorname{Cov}(\delta,\mu)>0 ]
and
[ \bar\delta ]
falls even if no surviving particle moves cone-ward.
For the conditional core mean
[ \bar\delta_C
\frac{1}{U_C} \int_C\delta u,dV, ]
outward loss through (r=1) contributes
[ -\frac{1}{U_C} \int_{r=1} (\delta-\bar\delta_C) J_r,dS. ]
At (r=1),
[ \delta=h, ]
which is typically larger than the core mean over much of the face. Positive outward flux therefore tends to lower the conditional core mean simply by deleting the most peripheral population.
So
[ \boxed{ \bar\delta_C\downarrow \not\Rightarrow \text{cone-directed transport}. } ]
Likewise, a reflecting wall can force near-boundary accumulation while maintaining zero net face flux, and a degenerate holding-rate process can create an apparent “localized layer” because of its singular invariant measure.
Minimal diagnostic set
A complete discriminator should not rely on a single moment.
Define the signed outward face flux
[ \Phi_1(t)
\int_0^1J_r(1,h,t),S_{d-1},dh. ]
Normalize it by an intrinsic core turnover scale, for example
[ \boxed{ \mathcal F
\frac{\Phi_1} {\int_C|S|,dV+\tau^{-1}U_C} } ]
when the denominator is nonzero.
Define the exterior mass fraction
[ \boxed{ \mathcal T
\frac{U_{r>1}}{U}. } ]
Define an observed logarithmic tail length in (d=1),
[ \boxed{ \xi_{\rm fit}^{-1}
-\lim_{r\gg1}\partial_r\log u, } ]
and in (d=2) compare against the Bessel prediction
[ \boxed{ -\partial_r\log u
\xi^{-1}\frac{K_1(r/\xi)}{K_0(r/\xi)}. } ]
Finally, measure the smallest nonzero decay/evolution rate of perturbations around the core and compare it to the passive-tail scale,
[ \lambda_{\rm tail}
\mu+D_hk_0^2. ]
The ratio
[ \boxed{ \mathcal S
\lambda_{\rm core}/\lambda_{\rm tail} } ]
provides a spectral core/tail separation measure.
All four diagnostics should be checked under grid refinement:
[ \mathcal F_n,\quad \mathcal T_n,\quad \xi_n,\quad \mathcal S_n. ]
This distinguishes the main mechanisms:
mechanism
(\Phi_1)
exterior tail
grid behavior
signature
open passive diffusion
generally nonzero
broadens indefinitely if (\mu=0)
regular
no finite (\xi) at (\mu=0)
Route A inaccessible horizon
tends to zero because accessibility vanishes
dynamically decoupled/inaccessible
must match Feller class
divergent travel/hitting time
hard reflector
exactly zero by imposed BC
exactly absent in truncated model
zero for every (n)
no DtN exterior response
Route C with (\mu>0)
nonzero
(e^{-(r-1)/\xi}) or (K_0(r/\xi))
regular
finite leakage + finite skin depth
A2 pile-up artifact
may look small
boundary-cell dominated
shell fraction fails to vanish for (\beta>1)
nonconvergent/singular boundary mass
The most decisive distinction between Route A and a hard reflector is hitting-time behavior. A genuine natural/inaccessible boundary is approached through slowing stochastic dynamics and has a continuum Feller classification; a reflecting wall is reachable and then instantaneously returned.
Final structural verdict and feasibility matrix
The strongest combined result is the following.
What is now mathematically ruled out
A finite cone and its ray geometry cannot generate a conservative, normalized stationary core in an otherwise ordinary uniformly diffusive infinite exterior if all induced drifts and feedback forces vanish beyond the finite two-ray region.
Formally,
[ \boxed{ D_r,D_h>0\ \text{uniform} + \mu=0 + v\ \text{bounded and compactly supported} + \text{conservative vertical boundaries} \Longrightarrow \text{no positive }L^1\text{ stationary state}. } ]
That no-go applies to both (d=1) and (d=2).
It also rules out the idea that simply steering particles inward whenever both rays hit (K) can create an equilibrium localized cylinder while leaving ordinary Brownian diffusion untouched outside.
A local nonlinear boundary condition on (K) alone also does not geometrically single out (r=1). It can produce a smooth field sourced from the cone, but (r=1) is not a distinguished locus of the resulting elliptic or hyperbolic propagator.
The finite-cone distinction enters only when a construction explicitly uses some finite-(K) object such as
[ y_D=1-r\in(0,1], ]
the two-hit projection condition,
a Green operator integrated over finite (K),
or coefficients generated from such quantities.
What survives
architecture
no imposed reflector at (r=1)?
stable continuum limit?
localized separation near (r\sim1)?
exact requirement
Route A, divergence form
Yes, potentially
Yes if discretized consistently
Strict/inaccessible possible
(D_r\sim(1-r)^\beta,\ \beta\ge1), and no independent outward drift/reflection channel
Route A, zero-drift Itô form
Yes, potentially
Yes if speed-measure singularity handled correctly
Strict/inaccessible possible
(D_r\sim(1-r)^\beta,\ \beta\ge2)
A1 zero face conductance
Formally yes
Numerically stable, but already disconnected
Yes
zero conductance is an exact barrier, so it is not an open-medium demonstration
A2 holding-rate
Potentially
Problematic for (\beta\ge1) without measure-aware treatment
Boundary pile-up for (\beta>1)
(\pi\propto(1-r)^{-\beta}); inaccessible only for (\beta\ge2)
Route B ordinary multistream wave
Yes
Yes
No generically
any outward reflected characteristic escapes unless converted/absorbed before (r=1)
Route B + damping/conversion
Yes
Yes
Exponential/quasi-localized
outward-mode attenuation length (\ll1)
C1 additive linear response
Yes
Yes for (\mu>0)
Yes if gain exceeds spectral threshold
(\gamma\rho(\mathcal K)>\Lambda); zero destabilizes linearly
C1 superlinear coincidence
Yes
Yes for (\mu>0)
Yes above finite-amplitude threshold
(p>1,\ \gamma>\gamma_c) with fold formula in one-mode reduction
C1 target relaxation
Yes
Yes
Yes, but harder to excite
same, with additional (+\tau) core decay
C2 uptake + recycled feedback
Yes
Yes with balanced fluxes
Yes for (\mu>0) or another tail-confiner
uptake/replenishment mass balance plus nonlinear gain condition
C3 compact inward drift, (\mu=0)
Yes
Yes
No stationary (L^1) core
ruled out by compact-drift no-go
Route C, passive exterior (\mu>0)
Yes
Yes
Yes
(\xi_r=\sqrt{D_r/\mu}\ll) desired localization scale
Route C, (\mu=0), Dirichlet vertical gap
Yes
Yes
Yes spatially
but localization is supported by true mass loss unless reinjected
A+C hybrid
Yes
Potentially best behaved
Yes
inaccessible/slow horizon plus finite feedback, provided continuum coefficient is not a numerical wall
For the nonlinear superlinear Route C principal-mode model, the explicit feasibility inequality is
[ \boxed{ \gamma> \gamma_c
\frac{\Lambda_{\rm core}+\Lambda_{\rm DtN}} {\tau} ,p(p-1)^{1/p-1}c^{-1/p}. } ]
For passive exterior localization,
[ \boxed{ \xi_r=\sqrt{\frac{D_r}{\mu}} } ]
for the Neumann vertical zero mode, with the (d=2) tail
[ \boxed{ u(r) \propto K_0(r/\xi_r). } ]
For divergence-form Route A,
[ \boxed{\beta\ge1} ]
is the radial inaccessibility threshold.
For zero-drift Itô Route A,
[ \boxed{\beta\ge2} ]
is the corresponding threshold.
For conservative compact-drift Route C3,
[ \boxed{\text{no choice of bounded feedback strength produces a positive normalized steady state}.} ]
Those predictions separate the mechanisms experimentally or numerically without relying on subjective visual localization.
The conceptual endpoint is therefore clear. The finite cone can intrinsically encode the special radius (r=1): the down-projection (y_D=1-r) ceases to land on the finite cone there. That geometric fact is sufficient to make a finite two-ray feedback operator switch character at (r=1). It is not sufficient to make ordinary conservative transport stop there.
To obtain a genuine localized cone-coupled system without a reflecting-wall rule, one must add one of three mathematically substantive ingredients: an inaccessible/degenerate transport metric, a nonconservative passive exterior with finite skin depth, or a nonlinear active core whose exterior is spectrally subcritical. Ordinary conservative diffusion plus compact cone feedback is decisively excluded.
</USER_REQUEST>
<ADDITIONAL_METADATA>
The current local time is: 2026-11-13T21:05:22-06:00.
</ADDITIONAL_METADATA>

---

## Step 443 (USER_INPUT · 2026-11-14T04:05:36Z)

<USER_REQUEST>
havent sent that yet. are we considering that the cone enclosed in a cylinder perfectly folds down to a sphere with density perfectly distributed on one hemisphere. shannon entropy. a quantum bit essentially
</USER_REQUEST>
<ADDITIONAL_METADATA>
The current local time is: 2026-11-13T22:05:36-06:00.
</ADDITIONAL_METADATA>

---

## Step 454 (USER_INPUT · 2026-11-14T04:51:16Z)

<USER_REQUEST>
ok just making sure. i feel like we haven't even barely scratched the surface of the implications of the natural qubit transformation. the geometry itself through no actual rule provides structural scaffolding for this quantum transformation. i may be out of my depth but this seems consequential and nontrivial
</USER_REQUEST>
<ADDITIONAL_METADATA>
The current local time is: 2026-11-13T22:51:16-06:00.
</ADDITIONAL_METADATA>

---

## Step 466 (USER_INPUT · 2026-11-14T04:59:42Z)

<USER_REQUEST>
yeah i do. i doubt you are, but one last time i just want to make sure that you are considering a few things here, which are non invertible symmetries, the fact that they cylinder itself is proved euler i think to have same surface area as sphere and the cylinder emerges naturally from the primitive obelisk structure, and also considering that the obelisk x,y axis is now just a polarity in theory on an axle that allows for freedom of polarity rotation thus field waves essentially. i feel like we haven't really gotten down to considering this deeply. the whole mechanics is coherent and novel, and in at least some way folds onto itself and ends up in a classical quantum structure. (i know some of my language is off base here but consider what i am saying conceptually and as it relates to the thermodynamics and rotational friction at a boundary and things like that)
</USER_REQUEST>
<ADDITIONAL_METADATA>
The current local time is: 2026-11-13T22:59:42-06:00.
</ADDITIONAL_METADATA>

---

## Step 468 (USER_INPUT · 2026-11-14T05:23:11Z)

<USER_REQUEST>

Geometric–Dynamical Analysis of the Cone–Bloch Construction
Geometric audit: what is exact, what is only almost-everywhere, and where the domain is incomplete
Write [ D:=1-h,\qquad 0<D\le 1, ] so that [ K={r=D},\qquad C={D\le r\le1},\qquad E={r\ge D}, ] and [ \rho=\sqrt{r^2-D^2},\qquad (R_x,R_y,R_z)=(\rho\cos\phi,\rho\sin\phi,D). ] Then [ R_x^2+R_y^2+R_z^2=\rho^2+D^2=r^2, ] so the qubit eigenvalues, determinant, and entropy are exactly [ \lambda_\pm=\frac{1\pm r}{2},\qquad \det\rho_Q=\frac{1-r^2}{4},\qquad S_{\rm vN}(r)=H_2!\left(\frac{1+r}{2}\right). ] Thus the quantum-state positivity condition is exactly (0\le r\le1); no analogy is required for that statement. Petz's classification of monotone quantum metrics applies precisely to the interior of this positive density-matrix manifold. 

There is, however, an important correction to the phrase “(\det D\Phi=1).” In the coordinate variables ((r,\phi,h)), [ \left| \det\frac{\partial(R_x,R_y,R_z)} {\partial(r,\phi,h)} \right|=r, ] not (1). What is exactly true is volume-form preservation: [ d^3R=\rho,d\rho,d\phi,dD =r,dr,d\phi,dD =r,dr,d\phi,dh =dV_{\rm cyl}. ] Hence (\Phi) preserves Euclidean three-volume and therefore differential Shannon entropy when densities are transformed with respect to those Euclidean volume measures. It is not an ordinary unit-coordinate-Jacobian map.

The map is also not pointwise bijective on (K). If (r=D), then (\rho=0), so every (\phi) on the original cone circle maps to the same Bloch-axis point ((0,0,D)). Away from (K), (\Phi) is invertible: [ r=\sqrt{\rho^2+D^2},\qquad h=1-D,\qquad \phi=\arg(R_x+iR_y). ] Thus (\Phi) is an a.e. volume-preserving bijection only after the measure-zero azimuthal fibers over (K) are quotiented. This matters whenever one discusses defects, entropy on the cone itself, or boundary dynamics.

There is a second missing boundary. Because (h<1), one has (D>0), so the entire Bloch equatorial disk (R_z=0) is absent. The domain is therefore the open upper half-ball in the (R_z) direction, while (r=1) is included. Any stochastic or parabolic evolution on the half-ball needs a condition at (R_z=0) unless the dynamics itself prevents hitting it. None of the metrics considered below makes the equatorial plane infinitely far away at (r<1).

The singular derivative [ \partial_r\rho=\frac r\rho,\qquad \partial_h\rho=\frac D\rho ] gives [ |\nabla_{\rm cyl}\rho|^2 =\frac{r^2+D^2}{\rho^2}, ] which diverges as (\rho\to0). This is a singularity of the ((r,D,\phi)\mapsto(\rho,D,\phi)) coordinates, not necessarily a geometric singularity of the Bloch metric itself.

The proposed mirror also needs qualification. Define [ M_1:(r,D,\phi)\mapsto(D,r,\phi). ] For (D>0), this is an ordinary involution of the coordinate triples and takes (D\le r) to (r'\le D'). It is not a symmetry of the three-dimensional Euclidean measure because [ r,dr,dD,d\phi \longmapsto D,dr,dD,d\phi, ] so its volume Jacobian relative to cylindrical measure is (D/r). The much-discussed collapse of a whole (\phi)-circle occurs only at the added boundary (D=0): after embedding the target as cylindrical Euclidean coordinates, (r'=D=0) makes (\phi) physically meaningless. Since (D=0) is excluded in the stated domain, (M_1) is not actually non-invertible on (E); its non-invertibility appears only in the boundary completion.

Information metrics, Laplace–Beltrami diffusion, and the positivity boundary
Any rotationally invariant metric on the Bloch ball can be written [ ds^2=A(r),dr^2+B(r),d\Omega^2, \qquad d\Omega^2=d\theta^2+\sin^2\theta,d\phi^2, ] with [ D=r\cos\theta,\qquad \rho=r\sin\theta. ] Since [ d\theta=\frac{D,dr-r,dD}{r\rho}, ] its pullback to (C) is [ ds^2 =A,dr^2 +B\left[ \frac{(D,dr-r,dD)^2}{r^2\rho^2} +\frac{\rho^2}{r^2},d\phi^2 \right]. ] The (1/\rho^2) coefficient is precisely the axis-coordinate singularity.

For the warped metric above, [ \sqrt g=\sqrt{A},B\sin\theta, ] and therefore [ \boxed{ \Delta_g
\frac1{\sqrt A,B}, \partial_r!\left(\frac{B}{\sqrt A}\partial_r\right) +\frac1B\Delta_{S^2}. } ] This formula is the essential correction to analyses that look only at (g^{rr}): the factor (B\sqrt A) in the Riemannian volume can change boundary classification completely.

For radial functions (f(r)), [ \Delta_g f
\frac1A f'' + \left( \frac{B'}{AB} -\frac{A'}{2A^2} \right)f'. ] The associated one-dimensional radial diffusion has scale and speed densities, up to irrelevant constants, [ \boxed{ s'(r)=\frac{\sqrt A}{B}, \qquad m(r)=\sqrt A,B. } ] These are exactly the objects entering Feller's boundary tests. 

Bures/QFI metric
With the normalization in the question, [ A_B=\frac1{4(1-r^2)},\qquad B_B=\frac{r^2}{4}, ] and [ \boxed{ \Delta_B
4(1-r^2)\partial_r^2 + \left[\frac{8(1-r^2)}r-4r\right]\partial_r +\frac4{r^2}\Delta_{S^2}. } ] This is the round (S^3) metric restricted to a hemisphere after the substitution (r=\sin\chi); in particular, (r=1) lies at finite geodesic distance (\frac{\pi}{4}) in Bures normalization. 

Set (\varepsilon=1-r). Then [ s'_B\asymp\varepsilon^{-1/2},\qquad m_B\asymp\varepsilon^{-1/2}. ] Both the scale distance and speed mass are locally finite, and [ \int^{1}(S(1)-S(r))m(r),dr<\infty. ] Hence (r=1) is a regular Feller boundary. Bures Brownian motion can reach the pure-state boundary in finite stochastic time. The metric therefore does not dynamically enforce positivity by making (r=1) inaccessible.

One can obtain reflection by extending (\chi) through the equator of the round (S^3) and then folding back to (r=\sin\chi), or by imposing a Neumann boundary condition, but that is an additional dynamical choice. It is not implied by density-matrix positivity.

BKM metric
For the Petz-normalized BKM metric, [ A_{\rm BKM}=\frac1{1-r^2}, \qquad B_{\rm BKM} =\frac r2\log\frac{1+r}{1-r}. ] This follows from the BKM Morozova–Chentsov kernel [ c(x,y)=\frac{\log x-\log y}{x-y}; ] BKM is the Hessian metric associated with quantum relative entropy. 

Writing [ L(r)=\log\frac{1+r}{1-r}, ] one obtains [ \boxed{ \Delta_{\rm BKM} =(1-r^2)\partial_r^2 + \left[ \frac{1-r^2}{r} +\frac2{L(r)} -r \right]\partial_r + \frac{2}{rL(r)}\Delta_{S^2}. } ] Near (r=1), [ s'{\rm BKM} \asymp \frac1{\sqrt{\varepsilon}\log(1/\varepsilon)}, \qquad m{\rm BKM} \asymp \frac{\log(1/\varepsilon)}{\sqrt{\varepsilon}}. ] Again the relevant Feller integrals are finite. Hence (r=1) is also regular and reachable. The tangential metric diverges logarithmically, but the radial geometry remains too short to make the pure boundary inaccessible.

General Petz metrics
For a symmetric normalized operator-monotone function (f), [ A_f=\frac1{1-r^2}, \qquad B_f= \frac{r^2} {(1+r), f!\left(\frac{1-r}{1+r}\right)}. ] Petz proved the one-to-one correspondence between such (f)'s and monotone metrics. 

The exact Feller test is therefore [ s_f'(r)
\frac1{\sqrt{1-r^2},B_f(r)}, \qquad m_f(r)
\frac{B_f(r)}{\sqrt{1-r^2}}. ] No universal statement stronger than these integrals is justified for an arbitrary (f) without specifying its endpoint asymptotics.

For the important class [ B_f(1-\varepsilon) \sim C,\varepsilon^{-\alpha}L(\varepsilon), ] with (L) slowly varying, [ s'_f\sim \frac{\varepsilon^{\alpha-1/2}}{L(\varepsilon)}, \qquad m_f\sim \varepsilon^{-\alpha-1/2}L(\varepsilon). ] The boundary is accessible for the standard Petz families. It is regular whenever [ \boxed{ \int_0 \varepsilon^{-\alpha-1/2}L(\varepsilon),d\varepsilon <\infty, } ] which in the pure power case means (\alpha<1/2). If the accessibility integral is finite but the speed mass diverges, the minimal radial diffusion has an exit boundary rather than a reflecting one. Thus even strongly singular monotone metrics do not generically create an inward reflection mechanism.

Poincaré metric
Ignoring an overall constant, [ A_P=\frac1{(1-r^2)^2}, \qquad B_P=\frac{r^2}{(1-r^2)^2}, ] and [ \boxed{ \Delta_P
(1-r^2)^2\partial_r^2 + \left[ \frac{2(1-r^2)^2}{r} +2r(1-r^2) \right]\partial_r + \frac{(1-r^2)^2}{r^2}\Delta_{S^2}. } ] Near (r=1), [ s'_P\asymp\varepsilon, \qquad m_P\asymp\varepsilon^{-3}, \qquad S(1)-S(r)\asymp\varepsilon^2. ] Hence [ \int^1(S(1)-S(r)),m(r),dr \asymp \int_0\frac{d\varepsilon}{\varepsilon} =\infty. ] The ideal boundary is therefore inaccessible. The complementary Feller entrance integral also diverges, so it is natural rather than entrance. This is consistent with the infinite hyperbolic distance to the sphere. Unlike Bures/BKM diffusion, hyperbolic Brownian motion cannot reach (r=1) in finite time.

This is the cleanest metric mechanism among those listed that enforces (r<1) without a reflecting-wall axiom. It does not, however, solve the missing (R_z=0) boundary: the equatorial plane at any (r<1) is an ordinary finite-distance hypersurface.

The cone (K)
At a point of the Bloch axis with (0<D<1), every metric above is smooth as a metric on Cartesian Bloch coordinates. Locally the transverse operator has the form [ c(D) \left( \partial_\rho^2 +\frac1\rho\partial_\rho +\frac1{\rho^2}\partial_\phi^2 \right) +\text{bounded terms}. ] The radial transverse process is therefore locally a two-dimensional Bessel process. Its origin is polar from the interior: a generic three-dimensional diffusion does not hit the axis. In the radialized (\rho)-description it is an entrance-type coordinate boundary, not an absorbing one. The cone is therefore not naturally a dephasing wall.

For Fourier mode (m), [ \frac1{\rho^2}\partial_\phi^2 \mapsto-\frac{m^2}{\rho^2}, ] so regularity forces [ u_m\sim \rho^{|m|} \quad(\rho\to0) ] for smooth Bloch fields. This singular behavior is entirely different from the ordinary cylindrical Laplacian, whose azimuthal barrier is (m^2/r^2), not (m^2/\rho^2).

The pure-state sphere (r=1) carries the qubit Fubini–Study/Kähler structure as a tangential geometry; Bures reduces to Fubini–Study on pure states. 
 The symplectic form may indeed be written, up to the conventional normalization and orientation, [ \omega\propto d\phi\wedge dR_z. ] But a tangential symplectic form contains no normal constitutive law. It cannot by itself tell the diffusion whether to reflect, absorb, or cross.

Gradient flows are different from Brownian motion. A deterministic metric gradient flow satisfies [ \dot r=-g^{rr}\partial_rF. ] For a smooth bounded (\partial_rF), (g^{rr}\sim1-r^2) for monotone metrics and (g^{rr}\sim(1-r^2)^2) for Poincaré, so the deterministic normal velocity vanishes at (r=1). This does not contradict the Bures/BKM Feller result: stochastic reachability depends on diffusion and the Riemannian volume drift as well as on (g^{rr}).

Wasserstein flow introduces another choice: the reference measure. The JKO construction identifies Fokker–Planck evolution as a Wasserstein gradient flow of free energy, but the resulting PDE depends on whether entropy is taken relative to Euclidean volume, Riemannian volume, or another invariant measure. 
 The Euclidean-volume preservation of (\Phi) does not imply preservation of any of the information-metric volume forms.

Folding, dephasing, lumpability, and genuine non-invertible defects
The correct classical criterion for a projection [ \pi:X\to Y ] to define autonomous projected Markov dynamics is not merely non-invertibility. One needs lumpability. At the generator level, the necessary structural condition is [ \boxed{ L(f\circ\pi)
(\bar L f)\circ\pi \quad\text{for every suitable }f:Y\to\mathbb R. } ] Equivalently, the subalgebra of functions constant on fibers of (\pi) must be preserved by (L). For semigroups this becomes [ P_t(f\circ\pi)
(\bar P_tf)\circ\pi. ] Strong lumpability is precisely the condition that the quotient process itself is Markov independently of the initial distribution. 

The mirror (M_1) does not satisfy any such symmetry automatically. It exchanges the two planar wedges (r\ge D) and (r\le D), but because it changes the cylindrical volume weight by (D/r) and does not preserve the Euclidean Laplacian, a bulk PDE is invariant only if its coefficients are specially transformed. Thus the 45-degree line alone supplies no Kramers–Wannier-type duality.

For a quantum channel, the direct analog is a conditional expectation or CPTP idempotent map (E) satisfying [ E^2=E, \qquad E\mathcal L=\mathcal L E ] if it is to define a dynamically respected sector. Pure dephasing, [ \Delta(\rho)=\operatorname{diag}(\rho), ] is CPTP and idempotent, but it is a symmetry of the open-system evolution only when the Lindblad generator respects the diagonal subalgebra. The GKSL/Lindblad structure is what guarantees complete positivity and preservation of the state space; arbitrary Bloch diffusion does not. 

Calling a folding a “topological non-invertible defect” requires still more. In the established QFT usage, one needs a topological defect operator, a composition/fusion rule, and nonexistence of a two-sided fusion inverse. Kramers–Wannier duality in critical Ising theory is realized through precisely such defect/fusion data. 
 A many-to-one geometric projection onto (K) has none of this structure by itself. Without an intertwining relation, topological deformability, and fusion algebra, it is ordinary coarse-graining.

The entropy loss under a classical projection is exact when written with disintegration rather than differential entropy. If (Y=\pi(X)), and (P,Q) admit conditional measures, [ \boxed{ D(P_X|Q_X)
D(P_Y|Q_Y) + \int D(P_{X|Y=y}|Q_{X|Y=y}),P_Y(dy). } ] The second term is the information irretrievably hidden inside the fibers by the projection. If an “arm” or branch label (A) is introduced, the precise hidden correlation is a conditional mutual information such as [ I(A;X\mid Y). ] For a lower-dimensional deterministic projection, ordinary differential Shannon entropies are generally not the right objects because the pushforward becomes singular with respect to the original volume measure.

For qubit dephasing the exact entropy increase is especially simple: [ \boxed{ S(\Delta\rho)-S(\rho)
D(\rho|\Delta\rho). } ] For the present Bloch parametrization, [ S(\Delta\rho_Q)
H_2!\left(\frac{1+D}{2}\right), ] so [ \boxed{ \Delta S_{\rm deph}
H_2!\left(\frac{1+D}{2}\right)
H_2!\left(\frac{1+r}{2}\right) \ge0, } ] because (0\le D\le r\le1). This is the relative-entropy coherence of the qubit. 

A feedback cycle can recover this information only if the discarded degrees of freedom have not actually been erased but remain encoded in a correlated record or environment. Equality in quantum relative-entropy data processing is characterized by Petz recoverability. 
 Generic dephasing is not invertible on arbitrary input states because infinitely many distinct coherences have the same diagonal.

Landauer's principle supplies an energetic cost only after a thermal reservoir and an erasure protocol are specified. Rigorous formulations show that entropy reduction of a memory must be accompanied by heat/free-energy costs, with finite-reservoir corrections. 
 Geometry alone provides no (k_BT) scale and therefore no Landauer bound.

Azimuthal polarity, centrifugal barriers, and the exterior (L^1) obstruction
For the ordinary cylindrical Euclidean Laplacian, [ \Delta_{\rm cyl}
\partial_r^2 +\frac1r\partial_r +\frac1{r^2}\partial_\phi^2 +\partial_h^2. ] With [ u=\sum_{m\in\mathbb Z}u_m(r,h,t)e^{im\phi}, ] one obtains [ \boxed{ \Delta_{\rm cyl}u_m
\left( \partial_r^2+\frac1r\partial_r+\partial_h^2 -\frac{m^2}{r^2} \right)u_m. } ] The (m^2/r^2) barrier diverges only as (r\to0). It does not diverge at (K) except in the simultaneous apex limit (r=D\to0). Since (D>0) for every point in the stated domain, the literal axis (r=0) is not contained in (E); it occurs only on the missing (h=1) boundary.

The pulled-back Bloch Laplacian is different. Its transverse radius is [ \rho=\sqrt{r^2-D^2}, ] so angular modes see [ -\frac{m^2}{\rho^2}. ] Consequently nonzero Bloch angular modes are suppressed at (K) by regularity even though ordinary cylindrical modes are not. One must therefore specify which geometry generates the PDE before claiming that azimuthal rotation protects the cone.

For a source-free, (h)-independent exterior Laplace problem, separation gives [ R_m''+\frac1rR_m'-\frac{m^2}{r^2}R_m=0, ] hence [ R_m(r)=A r^{|m|}+B r^{-|m|}. ] This is the familiar cylindrical-harmonic behavior associated with Laplace's equation. 
 The decaying branch has [ \int_1^\infty r^{-|m|},r,dr
\int_1^\infty r^{1-|m|},dr, ] which diverges exactly for [ \boxed{|m|\le2} ] and converges for (|m|>2).

For a positive density there is a stronger exact statement: [ u_0(r,h)
\frac1{2\pi}\int_0^{2\pi}u(r,\phi,h),d\phi\ge0, ] and [ \boxed{ |u_m(r,h)|\le u_0(r,h) } ] by the triangle inequality. Moreover, [ |u|_{L^1(E)}
2\pi \int u_0(r,h),r,dr,dh. ] Thus a positive density cannot “hide” a nonintegrable nonzero harmonic inside an otherwise absent (m=0) component. If some (|m|\le2) mode has a lower-order (r^{-|m|}) tail of fixed nonzero size, positivity forces the (m=0) component to be at least as large, and the total mass diverges.

But this is not a geometry-only theorem for every PDE on (E). It depends on the zero-gap exterior Laplace asymptotics. Several countermechanisms are immediate.

If separation in (h) produces a positive eigenvalue (k^2), [ R''+\frac1rR' -\left(\frac{m^2}{r^2}+k^2\right)R=0, ] the decaying solution is (K_{|m|}(kr)), which decays exponentially at infinity and is integrable. The modified Bessel equation and its large-argument exponential asymptotics are standard. 
 A mass sink (-\mu u), a confining radial drift, a spectral gap, or a frequency with positive real attenuation produces exactly this sort of mechanism.

Likewise, dissipative complex Ginzburg–Landau systems can possess spatially localized dissipative solitons because gain, loss, nonlinearity, and dispersion create a nonzero localization scale; these solutions are not constrained by the harmonic (r^{-|m|}) tail. 

A purely azimuthal shear [ v=v_\phi(r,h),e_\phi ] cannot by itself confine radial mass. Integrating [ \partial_tu+\nabla\cdot(uv)=D\Delta u ] over (\phi) eliminates the angular divergence. The radial marginal therefore obeys the same radial diffusion equation unless the shear couples into radial drift, changes coefficients, or drives another field that does. Tangential friction imposed at (r=1) likewise cannot stop particles already diffusing across (r=1) in an open medium unless it generates a normal force, an absorbing sink, or an effective potential. Calling such a coupled normal effect “azimuthal friction” does not remove the need for that additional constitutive mechanism.

A legitimate Lindblad model can achieve inward motion without a wall. For example, (z)-dephasing damps [ R_x+iR_y ] while keeping (R_z) fixed, and Hamiltonian rotation about (z) changes only the phase. Such dynamics automatically remains in the Bloch ball because the semigroup is CPTP. 
 This is genuine dynamical confinement, but it is supplied by the GKSL generator, not by the cone geometry.

Bulk–surface thermodynamics and exact entropy balances
A mathematically consistent thermodynamic model needs more structure than a dimensionless “reflection fraction” (R(\sigma)). For a diffusion PDE, partial absorption is naturally represented by a reactive/Robin boundary law or, probabilistically, by killing at boundary local time. Thermodynamically consistent bulk–surface models formulate the exchange through chemical potentials and impose a free-energy inequality. 

Let (\Omega\subset E) denote the bulk region under consideration, with active interface (K). Choose a reference equilibrium density [ u_{\rm ref}>0, \qquad \int_\Omega u_{\rm ref}=1, ] and define the bulk free energy [ \boxed{ F_b[u]
k_BT \int_\Omega u\log\frac{u}{u_{\rm ref}},dV. } ] Its chemical potential is, up to an irrelevant constant, [ \mu_b
k_BT\log\frac{u}{u_{\rm ref}}. ] Take the dissipative flux [ J_b=-M_bu\nabla\mu_b+u,a, ] where (a) is a controlled non-gradient drive. Then [ \partial_tu+\nabla\cdot J_b=0 ] in the bulk, and direct integration by parts gives [ \boxed{ \frac{dF_b}{dt}
-\int_\Omega M_bu|\nabla\mu_b|^2,dV + \int_\Omega u,a\cdot\nabla\mu_b,dV -\int_{\partial\Omega}\mu_bJ_b\cdot n,dA. } ] The first term is the standard relative-entropy/Fisher-information dissipation. Fokker–Planck free energy as a Wasserstein gradient flow is the Jordan–Kinderlehrer–Otto structure. 

Let the surface store have free energy [ F_s[\sigma]
\int_K f_s(\sigma,y),dA, \qquad \mu_s=\frac{\delta F_s}{\delta\sigma}, ] surface flux [ J_s=-M_s\sigma\nabla_K\mu_s, ] and exchange flux (j), positive from bulk to surface: [ -J_b\cdot n_K=j. ] Then [ \partial_t\sigma+\nabla_K\cdot J_s =j-j_R, ] where (j_R) represents decay into a reservoir.

The combined derivative is [ \boxed{ \frac{d}{dt}(F_b+F_s)
-\mathcal D_b-\mathcal D_s -\int_K(\mu_b-\mu_s)j,dA -\int_K(\mu_s-\mu_R)j_R,dA +P_{\rm drive}, } ] with [ \mathcal D_b
\int_\Omega M_bu|\nabla\mu_b|^2,dV, \qquad \mathcal D_s
\int_KM_s\sigma|\nabla_K\mu_s|^2,dA, ] and [ P_{\rm drive}
\int_\Omega u,a\cdot\nabla\mu_b,dV ] plus any explicitly applied surface work.

A sufficient local-detailed-balance closure is [ \boxed{ j=\Lambda(\sigma,u)(\mu_b-\mu_s), \qquad \Lambda\ge0, } ] and similarly [ j_R=\Lambda_R(\mu_s-\mu_R). ] Then [ \mathcal D_{\rm ex}
\int_K \Lambda(\mu_b-\mu_s)^2,dA\ge0 ] and [ \mathcal D_R
\int_K \Lambda_R(\mu_s-\mu_R)^2,dA\ge0. ] This is the precise sense in which bulk–surface exchange obeys a second law. An arbitrary one-way rule (j=(1-R(\sigma))j_{\rm incident}) need not satisfy it.

At fixed temperature and in steady state, [ \frac{d}{dt}(F_b+F_s)=0, ] so [ \boxed{ P_{\rm drive} + P_{\rm reservoir}
P_{\rm useful}
\mathcal D_b+\mathcal D_s+\mathcal D_{\rm ex}+\mathcal D_R \ge0 } ] once the reservoir and useful-work bookkeeping are specified. This is the correct minimum-dissipation statement. Stochastic thermodynamics obtains the same structure from local detailed balance for Markov diffusion and jump dynamics. 

There is no geometry-only universal positive lower bound on the power required to maintain a nonuniform (u_). If one is allowed to change the static potential, one can choose a new equilibrium [ u_\propto e^{-\beta V_*} ] and maintain it with zero steady housekeeping dissipation. A positive maintenance bound arises only after fixing the uncontrolled dynamics/reference state and restricting the admissible controls.

Under those fixed assumptions, one obtains the explicit bulk cost [ \boxed{ \mathcal D_b[u_*]
k_B^2T^2 \int_\Omega M_bu_* \left| \nabla\log\frac{u_*}{u_{\rm ref}} \right|^2dV. } ] If the reference measure satisfies a log-Sobolev inequality, this Fisher-information term bounds the KL distance from below and produces a quantitative minimum control power. On an unbounded exterior with no confining potential, such a positive spectral/log-Sobolev constant generally cannot be assumed. Entropy-dissipation estimates in reaction–diffusion systems require precisely such coercive hypotheses. 

The proposed weighted qubit term [ Q[u]
\int_\Omega u(p),S_{\rm vN}(\rho_Q(p)),dV ] has an exact kinematic derivative: [ \boxed{ \frac{dQ}{dt}
\int_\Omega J_b\cdot\nabla S_{\rm vN}(r),dV
\int_{\partial\Omega} S_{\rm vN}(r)J_b\cdot n,dA + \int_\Omega u,\dot S_{\rm vN}^{,\rm local},dV. } ] The last term is present only if the qubit label itself undergoes a quantum channel.

There is no universal sign for this quantity. Unitary dynamics leaves local von Neumann entropy invariant; unital channels such as dephasing can increase it, while non-unital amplitude damping may decrease it. Therefore [ F_b-\alpha Q+F_s ] is not automatically a thermodynamic free energy for any arbitrary coefficient (\alpha).

There is, however, one rigorous classical–quantum interpretation. If (p) is an actual orthogonal classical record and (\rho_Q(p)) is a genuine conditional quantum state, then the classical–quantum state [ \varrho_{CQ}
\int u(p), |p\rangle!\langle p| \otimes\rho_Q(p),dV ] has entropy [ S(\varrho_{CQ})
H[u]+\int u(p)S(\rho_Q(p)),dV ] after choosing the appropriate reference measure for the continuous classical sector. Only under such an operational construction does the “Shannon plus average von Neumann entropy” acquire a standard information-theoretic meaning.

Tangential rotational friction at (r=1) can contribute to (\mathcal D_s) or reservoir entropy production if it is coupled to a bath. It can therefore export entropy. But it cannot by itself provide radial normalization. The angular divergence integrates to zero in the radial marginal, so a purely tangential dissipative channel leaves the exterior radial escape mechanism untouched. A radial confining drift, killing/absorption, spectral gap, reactive sink, or another normal coupling is still required.

Structural synthesis and no-go statements
The geometric construction gives several exact structures for free: positivity corresponds to (r\le1); (K) corresponds to vanishing transverse Bloch coherence; Euclidean three-volume is preserved a.e.; and the pure-state boundary carries the usual qubit symplectic/Kähler geometry. None of these facts supplies a stochastic boundary law.

The main dynamical conclusions are therefore sharp.

Bures and BKM do not solve the positivity problem by themselves. Their Laplace–Beltrami diffusions reach (r=1) in finite stochastic time. Bures and BKM give regular Feller boundaries, not automatic inward reflection. General Petz metrics can change regular to exit behavior, but reaching the boundary remains possible for the standard families. Poincaré geometry is fundamentally different: (r=1) is infinitely far away and is a natural inaccessible boundary.

The cone (K) is not intrinsically a dephasing wall. In Bloch geometry it is an ordinary axis, locally governed by two-dimensional Bessel behavior. Interior diffusions do not generically hit it; fields initialized there can leave it. Absorption, reflection, or dephasing must be imposed through a generator, channel, or boundary coupling.

The half-ball itself is dynamically incomplete. All the listed metrics leave the missing equatorial plane (R_z=0) at finite local distance for (r<1). A boundary condition or extension there is unavoidable.

The mirror (M_1) is not a non-invertible symmetry on the stated open domain. It is an involution for (D>0), fails to preserve cylindrical volume and the Euclidean Laplacian, and becomes many-to-one only after adjoining the excluded (D=0) boundary and forgetting the cylindrical angle there.

Projection (M_2) is a genuine reduced dynamics only under an intertwining/lumpability condition. Without [ L(f\circ\pi)=(\bar Lf)\circ\pi ] classically, or a commuting conditional expectation/Lindbladian structure quantum mechanically, it is merely a lossy intervention. Calling it a Kramers–Wannier or non-invertible topological defect requires additional fusion/topological data absent from the geometry.

The exact information loss is conditional information. Classically it is the fiberwise conditional relative entropy; for qubit dephasing it is [ D(\rho|\Delta\rho)
H_2!\left(\frac{1+D}{2}\right)
H_2!\left(\frac{1+r}{2}\right). ] Recovery is possible only when the coarse-graining is sufficient or a retained side record stores the missing information. Petz recovery gives the exact criterion. 

Azimuthal rotation does not generically confine the open exterior. In ordinary cylindrical geometry, (m\neq0) modes avoid the axis through the (m^2/r^2) barrier but see no special barrier at (K). In Bloch geometry they see (m^2/\rho^2) and therefore vanish regularly at (K). These are different PDEs.

The proposed (L^1) obstruction is correct only for zero-gap algebraic exterior tails. If (u_m\sim r^{-|m|}), then modes with (|m|\le2) are not integrable against (r,dr). For (u\ge0), (|u_m|\le u_0), so angular oscillation cannot rescue a nonintegrable positive tail. But (|m|>2) algebraic tails are integrable, and any positive axial/radial spectral gap, bulk loss (\mu>0), confining drift, or dissipative-soliton mechanism can replace the algebraic tail by exponential localization.

Tangential friction can dissipate but cannot create normal confinement without cross-coupling. It may be a legitimate entropy-export channel, yet the radial marginal remains uncontrolled unless the constitutive equations couple angular friction to normal force, absorption, or a confining potential.

The minimal additions needed to turn the (C\leftrightarrow B^3_+) scaffold into a genuine classical–quantum engine are therefore not mysterious: one must specify a positivity-preserving Markov or GKSL generator; boundary conditions at the missing (R_z=0) surface and, for Bures/BKM diffusion, at (r=1); a thermodynamically consistent bulk–surface exchange law satisfying local detailed balance; explicit reservoirs and temperature/chemical-potential scales; a normal confinement or loss mechanism if the exterior is unbounded; and an operational classical–quantum state if the von Neumann entropy term is to enter thermodynamics.

Without those additions, the construction remains a highly structured measure-preserving geometric parametrization of part of the Bloch ball. It does not by itself generate quantum dynamics, a non-invertible symmetry, a reflecting positivity horizon, a thermodynamic engine, or an exterior-confinement mechanism.
</USER_REQUEST>
<ADDITIONAL_METADATA>
The current local time is: 2026-11-13T23:23:11-06:00.
</ADDITIONAL_METADATA>

---

## Step 474 (USER_INPUT · 2026-11-14T05:29:15Z)

<USER_REQUEST>
ran it in perplexity too and this was its response when i followed up with ChatGPT's report after its:

This analysis mostly checks out and agrees with the attached report. I'd take three improvements from it, but four of its points need fixing. The biggest fix: it treats "do Bures and BKM keep states inside the ball?" as one question, when the answer depends on which reference measure the diffusion uses.

## What it gets right

- **The Jacobian wording.** The map preserves Euclidean volume: \(d^3R = r\,dr\,d\phi\,dh\). Its Jacobian is 1 as a Cartesian-to-Cartesian map and \(r\) in the \((r,\phi,h)\) coordinates. Both statements are true, so "\(\det D\Phi = 1\)" needs that one qualifier.
- **The missing equator.** Since \(h<1\), the disk \(R_z=0\) is not in the domain. Every metric listed leaves it a finite distance away. Any dynamics needs a rule there, and a generic CPTP map (dephasing along \(x\), for example) can push states across it. The report underplays this.
- **The mirror \(M_1\).** On the stated domain it is an ordinary involution. It only becomes many-to-one at the excluded \(D=0\) boundary, so calling it "non-invertible in 3D" is not right as stated.
- **Bures and Poincaré.** Bures diffusion has a regular boundary at \(r=1\), at Bures distance \(\pi/4\). Poincaré has a natural, inaccessible boundary.
- **The other parts.** It correctly says \(K\) is a polar Bloch axis rather than a dephasing wall, and it gets the lumpability condition, the dephasing coherence loss \(H_2\!\left(\tfrac{1+D}{2}\right)-H_2\!\left(\tfrac{1+r}{2}\right)\), and the bulk–surface free-energy balance right. Its claim that geometry gives no universal minimum power matches the report.

## What needs correcting

| Its claim | Correction |
|---|---|
| Reaching \(r=1\) is shown only "for the standard Petz families." | It holds for every Petz monotone metric. Operator monotonicity makes \(B_f\) increase with \(r\), so \(m\,(S(1)-S)\le \sqrt{A}\int_x^1\sqrt{A}=O(1)\). The boundary is always accessible: regular when \(\int B_f/\sqrt{\varepsilon}<\infty\) (Bures, BKM, Wigner–Yanase), and an exit for the largest metric. |
| The reference-measure choice is mentioned but left unresolved. | It decides the answer. With the same metric but Shannon entropy taken relative to Lebesgue volume, the flow is \(\partial_t u=\partial_i(g^{ij}\partial_j u)\). It has scale density \(s'\sim 1/\varepsilon\) and finite speed mass, which makes \(r=1\) an **entrance boundary**: inaccessible, with no wall needed. This is the main constructive result it misses. |
| High angular modes (\(\|m\|>2\)) have integrable tails, which "can escape" the \(L^1\) obstruction. | That does not help a nonnegative density. Since \(\|u_m\|\le u_0\), the \(m=0\) part must carry the mass. Averaged over angle and height, that part is \(A+B\log r\), which is never integrable unless it is zero. If it is zero, the whole density is zero. High-\(m\) integrability only matters for signed or complex fields. |
| The exterior is analysed as \(h\)-independent. | Height runs over a bounded range, \(0\le h<1\). The vertical boundary conditions decide everything. No-flux gives the \(\log r\) obstruction. Absorbing ends create a spectral gap and an exponentially decaying \(K_0(kr)\) tail. |

It also has three gaps:

- **Undefined entropy outside \(C\).** \(S_{\rm vN}\) does not exist for \(r>1\), where one eigenvalue is negative. So the weighted term \(\int u\,S_{\rm vN}\) can only be integrated over \(C\), not over \(\Omega\subset E\).
- **No normalised reference state.** A normalised \(u_{\rm ref}\) cannot exist on the unbounded exterior without a confining potential. That is more basic than its remark that a log-Sobolev constant can't be assumed.
- **Flat diffusion is missing.** Ordinary cylindrical Brownian motion hits \(K\) as a regular surface, so a boundary rule there is required. That is the case behind the arriving-flux "engine" picture, and it is incompatible with the Bloch picture where \(K\) is never hit.

## Net effect

Nothing in it overturns the attached report's conclusions. It sharpens the report in three places: the equator boundary, the mirror, and the general Petz accessibility test. The report still holds where they differ: the Lebesgue-reference entrance result, positivity forcing the mass into the \(m=0\) part, and \(K\) behaving differently under flat and Bloch dynamics. These are hand derivations, not Lean-checked, and I didn't edit any project files.
</USER_REQUEST>
<ADDITIONAL_METADATA>
The current local time is: 2026-11-13T23:29:15-06:00.
</ADDITIONAL_METADATA>

---

## Step 482 (USER_INPUT · 2026-11-14T05:41:31Z)

<USER_REQUEST>
claude is running. this was Chat:

Perplexity’s central correction is mathematically significant: the Feller classification is determined by the metric together with the diffusion generator and its reference measure, not by the metric alone. Its correction to the positive-density exterior No-Go theorem is also valid.

I would retain most of its conclusions, with two important qualifications: the entrance-boundary result is conditional on the chosen dynamics, and its statement about the impossibility of a normalized reference density is too broad.

## 1. The decisive distinction: two diffusions from one metric

Write a Petz monotone metric on the Bloch ball as

\\[ ds_f^2=A(r)\\,dr^2+B_f(r)\\,d\Omega^2, \\]

where, in the Bures normalization,

\\[ A(r)=\frac{1}{4(1-r^2)},\qquad B_f(r)=\frac{r^2}{4(1+r)f\left(\frac{1-r}{1+r}\right)}. \\]

Here \\(f\\) is a normalized symmetric operator-monotone function.

The Riemannian Laplace–Beltrami generator has radial part

\\[ L\_{\rm LB}^{(r)} =\frac{1}{\sqrt A B_f} \frac{d}{dr}\left(\frac{B_f}{\sqrt A}\frac{d}{dr}\right). \\]

Its Feller scale and speed densities are

\\[ s'\_{\rm LB}=\frac{\sqrt A}{B_f}, \qquad m'\_{\rm LB}=\sqrt A B_f. \\]

Every Petz metric has the same radial coefficient \\(A\\). Monotonicity of the metric under depolarizing channels implies that \\(B_f(r)\\) is nondecreasing. Consequently, the Feller accessibility integral is finite at \\(r=1\\).

Thus every Petz Laplace–Beltrami diffusion can reach \\(r=1\\). The boundary is regular if

\\[ \int^{1}\frac{B_f(r)}{\sqrt{1-r}}\\,dr<\infty, \\]

and is an exit boundary otherwise.

Bures and BKM satisfy the regularity condition. The maximal Petz metric gives an exit boundary.

Now use Euclidean Bloch volume \\(d^3R\\) instead of Riemannian volume as the reference measure. The corresponding reversible diffusion is

\\[ \partial_t u =\nabla\_{\mathbf R}\cdot(g_f^{-1}\nabla\_{\mathbf R}u). \\]

Its radial generator becomes

\\[ L\_{\rm Leb}^{(r)} =\frac1{r^2}\frac{d}{dr} \left(4r^2(1-r^2)\frac{d}{dr}\right). \\]

Therefore,

\\[ s'\_{\rm Leb}=\frac{1}{4r^2(1-r^2)}, \qquad m'\_{\rm Leb}=r^2. \\]

Near \\(\varepsilon=1-r=0\\),

\\[ s'\_{\rm Leb}\asymp\varepsilon^{-1}, \qquad m'\_{\rm Leb}\asymp1. \\]

The scale integral diverges, but the entrance test is finite. Hence \\(r=1\\) is an entrance boundary for every Petz metric under this specific Lebesgue-reversible diffusion.

This is a genuine constructive confinement result: an interior trajectory cannot reach the positivity horizon in finite time.

However, it does not mean that the metric alone confines every possible evolution. An independently prescribed outward drift can change the Feller classification. Nor does it prove that a nonuniform steady state persists against diffusion within \\(C\\).

## 2. Boundary classifications that should appear in the final analysis

| Dynamics                             | Positivity horizon \\(r=1\\)              | Cone \\(K\\), away from endpoints |
| ------------------------------------ | ----------------------------------------- | --------------------------------- |
| Petz Laplace–Beltrami                | Accessible: regular or exit               | Polar Bloch axis                  |
| Petz Lebesgue-reversible diffusion   | Entrance, inaccessible from inside        | Polar Bloch axis                  |
| Poincaré hyperbolic diffusion        | Natural, inaccessible                     | Polar Bloch axis                  |
| Flat Euclidean cylindrical diffusion | Crosses \\(r=1\\) without a boundary rule | Hits \\(K\\) as a regular surface |

The difference at \\(K\\) is particularly important.

Under \\(\Phi\\), the two-dimensional cone is collapsed onto the one-dimensional Bloch \\(z\\)-axis. For a smooth, nondegenerate Bloch diffusion, that axis is locally a codimension-two polar set.

For ordinary Euclidean diffusion in the original cylindrical geometry, \\(K\\) remains a codimension-one surface that Brownian trajectories can reach.

Therefore, the arrival-and-absorption boundary-engine model is not automatically compatible with the pulled-back Bloch diffusion. A model must choose its bulk generator and its coupling to \\(K\\); the geometry alone does not identify them.

There is also a separate issue at the omitted equator \\(R_z=0\\). It is accessible at interior radii, and none of the radial classifications supplies a boundary condition there.

## 3. The positive-density exterior No-Go theorem is stronger than a Fourier-mode argument

For a nonnegative stationary solution of the source-free exterior diffusion equation, assume no vertical flux at \\(h=0,1\\) and no radial drift or bulk sink.

Define the azimuthal and height average

\\[ \bar u(r)=\frac1{2\pi} \int_0^1\int_0^{2\pi}u(r,\phi,h)\\,d\phi\\,dh. \\]

Integrating the stationary equation gives

\\[ \bar u''+\frac1r\bar u'=0, \\]

so

\\[ \bar u(r)=A+B\log r. \\]

But a nonnegative, nonzero function of this form cannot satisfy

\\[ 2\pi\int_1^\infty \bar u(r)\\,r\\,dr<\infty. \\]

Thus no nonzero, positive, integrable stationary exterior density exists under those assumptions.

This proof is independent of the behavior of individual high-\\(m\\) modes. Even when \\(r^{-|m|}\\) is integrable for \\(|m|>2\\), a nonnegative density must possess an azimuthal mean sufficient to dominate its Fourier coefficients.

Perplexity is correct that absorbing vertical boundaries change the theorem. For example, Dirichlet conditions at both height ends permit the separated stationary tail

\\[ u(r,h)=c\\,K_0(\pi r)\sin(\pi h), \\]

which is positive and exponentially decaying. The vertical spectral gap provides the missing decay mechanism without a volumetric sink.

This is a useful distinction: a No-Go theorem for the no-flux exterior is not a No-Go theorem for every open exterior geometry.

## 4. Two qualifications to Perplexity's conclusions

First, a normalized reference density is mathematically possible on an unbounded domain. One can choose an integrable Gaussian or another probability density. What generally does not exist for free, no-flux diffusion on this unbounded exterior is a normalized invariant equilibrium density.

That is the stronger and more relevant thermodynamic statement. A nonstationary reference remains usable in relative entropy calculations, but its evolution introduces additional terms.

Second, the Lebesgue-reference entrance result does not by itself establish a steady thermodynamic engine. It shows that a particular degenerate-mobility diffusion cannot escape through \\(r=1\\) from the interior. It does not establish a dissipative exterior dynamics, a stationary nonuniform core, a work-extraction mechanism, or a complete entropy-production balance.

Those require additional constitutive assumptions and boundary or reservoir couplings.

The entropy-domain correction is also essential:

\\[ \int_C u(p)S\_{\rm vN}(\rho_Q(p))\\,dV \\]

is meaningful for the canonical qubit map, whereas extending that same integrand to \\(r>1\\) is not, because \\(\rho_Q\\) ceases to be positive semidefinite.

## 5. Structural conclusion

The revised analysis supports three separate results:

1. Geometric positivity: the Bloch representation identifies \\(r=1\\) as the positivity boundary, but positivity alone is not a dynamical law.
2. Dynamical confinement: a Petz metric combined with Lebesgue-reversible diffusion yields an inaccessible entrance boundary at \\(r=1\\), without a separately imposed reflecting condition.
3. Thermodynamic sustainability: maintaining a nonuniform core and operating a feedback engine still requires specified driving, storage, dissipation, and entropy-export mechanisms. The geometry does not provide a universal minimum power or friction rate.

The most consequential refinement is that confinement, normalization, and thermodynamic stationarity are three different mathematical properties. The entrance-boundary construction can establish the first. The exterior No-Go theorem constrains the second. Neither automatically proves the third.

That distinction should govern the final classical–quantum structural synthesis.
</USER_REQUEST>
<ADDITIONAL_METADATA>
The current local time is: 2026-11-13T23:41:31-06:00.
</ADDITIONAL_METADATA>

---

## Step 484 (USER_INPUT · 2026-11-14T05:59:10Z)

<USER_REQUEST>
still waiting on claude. in the meantime:

OpenAI Math Results That Could Transform Cone–Bloch Geometric Dynamics
Repository status and validation landscape
I screened the current openai/math catalogue with your Cone–Bloch programme specifically in mind: stochastic geometric dynamics, singular boundary behavior, metric-measure diffusion, entropy and recoverability, invariant measures on an unbounded exterior, self-similar/fractal stationary laws, optimal transport, and qubit channels. The repository currently describes itself as containing 721 manuscripts grouped into 373 result families, with PDFs, source, and a large Lean library; OpenAI explicitly says the manuscripts are at different verification stages, that some unformalized claims may have issues, and that the collection should be viewed as raw research data rather than polished refereed papers. It says roughly 42% of top-line results are formalized.
There is an important validation distinction. A Lean proof can establish that a formal statement follows from its definitions and allowed axioms, but it does not by itself guarantee that the formal statement exactly matches the informal headline theorem or that custom definitions coincide with their conventional mathematical meanings. The independent MathVet project reports that, among 373 families, 245 have some Lean formalization; its current model-assisted fidelity audit classifies 152 headline claims as fully represented, 59 as partial, 18 as weaker statements, and 16 as supporting-only. MathVet successfully rebuilt the comparator challenges it tested, but explicitly labels its own classification pre-referee, not a completed human peer review.
That distinction matters greatly here. I would use four confidence labels:
A — strongest current evidence: primary manuscript + Lean statement matching the headline + independently rebuilt comparator, preferably with an independent mathematical proof appearing elsewhere.
B — formally checked but not independently refereed: useful enough to build conditional theorems on, but not yet something I would regard as settled mathematics.
C — manuscript or partial formalization only: potentially useful research input, not yet a foundation.
D — mathematically impressive but structurally unrelated to Cone–Bloch dynamics: not worth importing without a genuine bridge.
Against that scale, one result stands far above the rest for our project.
Transformative-potential ranking
Rank
Result
Cone–Bloch potential
Current validation
Main bridge
1
Family 148: entropy-rate dimension formula for self-similar measures on (\mathbb R)
Very high / potentially foundational
Lean headline match + independent contemporary proof claim
Fractal stationary states, exact overlaps, irreversible symbolic information loss
2
Family 153: arithmetic classification of Bernoulli convolutions
High in a restricted feedback model
Manuscript + finite arithmetic certificate; no full Lean headline found
Determines singular vs absolutely continuous stationary feedback laws
3
Family 093: dimension-free logarithmic Sobolev inequality
High if we introduce confining equilibrium measures
Preprint; not enough evidence here to treat as established
Entropy decay, equilibration, convergence rates
4
Family 360: Villani convexity / regular optimal transport
Medium–high after substantial geometric modification
MathVet rates headline Lean coverage full
Rigorous Wasserstein feedback maps and stability
5
Family 374: sharp (W_2^{1/3}) stability of Brenier maps
Medium
Headline formally covered according to catalogue/audit
Robustness of feedback/control maps
6
Family 356: RCD/Alexandrov characterization
Medium conceptually, low immediately
Only supporting result formally covered in MathVet audit
Metric-measure completion and nonsmooth diffusion
7
Family 276: generalized amplitude-damping channel capacity
Medium for quantum-feedback variants
Lean formalized in substantial part
Concrete dissipative qubit channel replacing abstract (M_2)
8
Family 152: zero entropy without a smooth positive-volume model
Medium as a warning/counterexample
Lean exists
Distinguishes symbolic entropy from smooth invariant densities
9
Family 211: diffusion/spectral limits on random planar maps
Low–medium
Only part of family formally checked
Methodological precedent for diffusion under singular metric-measure limits
10
Family 003: quasi-Riemann hypothesis
Essentially none
Remarkably strong formal evidence for its stated number-theory theorem
No natural bridge presently
The key conclusion is therefore sharper than in our earlier discussion:
Family 148 is not merely “interesting” for Cone–Bloch dynamics. If the feedback sector is formulated correctly, it can supply an exact theorem for a new class of stationary states that completely escapes the positive-(L^1)-density exterior No-Go without contradicting it.
That is the result I would build around first.
The strongest bridge: exact overlaps and fractal stationary Cone–Bloch states
What OpenAI's result actually claims
Family 148 proves, in its manuscript and Lean formalization, the dimension formula for every finite real self-similar probability measure generated by contracting affine similarities with positive weights:
[ T_i(x)=a_i x+b_i, \qquad 0<|a_i|<1, \qquad p_i>0, \qquad \sum_i p_i=1 . ]
If
[ \mu=\sum_i p_i(T_i)_*\mu, ]
then
[ \boxed{ \dim_H\mu
\min\left{ 1,\frac{h_{\rm RW}}{\chi} \right} } ]
with
[ \chi=-\sum_i p_i\log |a_i| ]
and (h_{\rm RW}) the asymptotic entropy rate of the actual composed affine maps, rather than simply the entropy of the symbolic branch sequence. Exact overlaps, unequal contraction ratios, and orientation-reversing contractions are permitted. The Lean scope note says precisely those features are included; absolute continuity is explicitly not part of the formalized conclusion.
Primary source: [OpenAI manuscript — entropy-rate dimension formula](https://github.com/openai/math/blob/main/preprints/The-entropy-rate-dimension-formula-for-self-similar-measures-on-the-line-September-24-2026/main.pdf).
The validation situation is unusually interesting. MathVet currently rates family 148 full: its audit says the formalized statements match the headline theorem, and its comparator passed in a sandboxed VM. Independently, Samuel Kittle and Constantin Kogler posted The Exact Overlaps Conjecture for Self-Similar Measures on the Real Line in October 2026, claiming the same general entropy/Lyapunov formula through a different entropy inequality based on information loss under addition.
Primary independent source: [Kittle–Kogler, arXiv:2610.10511](https://arxiv.org/abs/2610.10511).
Neither fact is equivalent to traditional peer review, but independent proofs of essentially the same new theorem plus machine checking make this the strongest candidate in the repository for immediate conditional use.
The exact Cone–Bloch modification needed
The theorem does not apply to your continuous diffusion by itself. We need a discrete feedback subsystem.
Let
[ z=R_z=1-h\in(0,1] ]
and introduce a feedback controller with finitely many outcomes (i\in{1,\ldots,N}):
[ z_{n+1}=T_{I_n}(z_n) =a_{I_n}z_n+b_{I_n}, ]
where (I_n) are independent with probabilities (p_i), and every (T_i) maps the chosen physical interval (J\subseteq[0,1]) into itself.
The stationary height law (\nu) then satisfies
[ \nu=\sum_i p_i(T_i)_*\nu . ]
Family 148 would immediately give
[ \boxed{ \dim_H\nu =\min\left{ 1,\frac{h_{\rm RW}}{\chi} \right}. } ]
That is already a rigorous stationary-state theorem for part of the Cone–Bloch system.
More interestingly, let the angular coordinate survive independently with Haar measure (d\phi/2\pi), and choose a deterministic radial lifting
[ r=F(z) ]
with (F(z)\ge z). Then define
[ \Psi(z,\phi)
\bigl(F(z),\phi,1-z\bigr). ]
Under ordinary nondegeneracy assumptions on (F), the product stationary measure
[ \Pi
\Psi_* \left( \nu\otimes\frac{d\phi}{2\pi} \right) ]
would generically satisfy
[ \dim_H\Pi
1+\dim_H\nu . ]
Thus one obtains a normalized invariant probability measure supported on a lower-dimensional subset of the shell or exterior, even though no positive normalizable stationary (L^1) density exists for your free unconfined exterior problem with reflecting vertical boundaries.
That is not a contradiction. Your exterior theorem rules out a positive stationary density
[ u(r,\phi,h),r,dr,d\phi,dh ]
in the specified PDE class. A self-similar invariant measure can be singular with respect to that three-dimensional reference volume.
That separation is conceptually important:
[ \text{no stationary }L^1\text{ density} ;\not\Rightarrow; \text{no stationary probability measure}. ]
Exact overlaps become a physical information-loss invariant
This is where the result becomes more than a fractal-dimension curiosity.
Suppose distinct control histories
[ (i_1,\ldots,i_n) \neq (j_1,\ldots,j_n) ]
produce the same total operation,
[ T_{i_n}\circ\cdots\circ T_{i_1}
T_{j_n}\circ\cdots\circ T_{j_1}. ]
Then information about the control history has been irreversibly identified at the level of the effective map.
If
[ H(I_1,\ldots,I_n) =nH(p), ]
but
[ H(T_{I_n}\circ\cdots\circ T_{I_1}) <nH(p), ]
the asymptotic difference
[ \mathcal L
H(p)-h_{\rm RW} ]
is a natural symbolic overlap-loss rate.
That is not automatically thermodynamic entropy production, but it is an exact information-theoretic quantity measuring many-to-one identification of control histories. It is far closer mathematically to what you have been trying to capture with (M_2) than a loose analogy to ordinary fractals.
A plausible Cone–Bloch theorem would be:
[ \boxed{ \dim_H\nu
\min\left{ 1,\frac{H(p)-\mathcal L}{\chi} \right}. } ]
This cleanly separates contraction from irreversible history merging.
What it would not prove
Even if fully validated, family 148 would not prove:
existence of an invariant law for the original continuous Petz/Bures diffusion;
thermodynamic work extraction;
a second-law inequality;
recoverability of quantum coherence;
absolute continuity of the stationary measure;
confinement of the free exterior diffusion;
anything about Feller accessibility of (r=1).
Those still require separate arguments.
It would instead create an entirely new stationary-state sector: feedback-supported fractal invariant measures.
Bernoulli convolutions may decide when feedback becomes a true density
Family 153 is the natural companion to 148.
For the equal-contraction two-branch system
[ T_\pm(x)=\lambda x\pm c, \qquad 0<\lambda<1, ]
the invariant law is a rescaled Bernoulli convolution. OpenAI's family 153 claims an arithmetic classification of when the unbiased Bernoulli convolution is singular versus absolutely continuous for every (\lambda\in(0,1)), expressed by an infinite approximation condition involving algebraic units. It also claims new singular examples associated with quartic Salem numbers.
Primary source: [Arithmetic classification and non-Pisot singularity for Bernoulli convolutions](https://github.com/openai/math/blob/main/preprints/Arithmetic-classification-and-non-Pisot-singularity-for-Bernoulli-convolutions-October-3-2026/paper.pdf).
The repository includes a Python verifier for one finite exact-arithmetic certificate, but OpenAI explicitly says the analytic estimates connecting that certificate to the infinite argument remain in the manuscript; this is therefore much weaker validation than family 148's headline Lean formalization.
If validated, however, it gives us a very sharp bifurcation for a feedback model.
Take
[ z_{n+1}
\lambda z_n+(1-\lambda)B_n, \qquad B_n\in{0,1}. ]
Then the invariant law can transition between singular and absolutely continuous regimes depending on arithmetic properties of (\lambda).
That would give the Cone–Bloch model something genuinely new:
[ \boxed{ \text{same feedback architecture} \quad\longrightarrow\quad \begin{cases} \text{fractal stationary law},\ \text{absolutely continuous stationary law}, \end{cases} } ]
depending only on a contraction parameter.
A falsifiable numerical experiment is immediate. Generate
[ z_n=(1-\lambda)\sum_{k=0}^{n-1}\lambda^kB_{n-k} ]
for carefully chosen (\lambda)'s from predicted singular and regular classes. Estimate coarse-grained entropy
[ H_\varepsilon(\nu) ]
and test whether
[ \frac{H_\varepsilon(\nu)} {\log(1/\varepsilon)} ]
approaches a value below one or one. That experiment cannot prove the theorem, but it can quickly falsify incorrectly translated Cone–Bloch implementations.
There is an especially useful external development here: Kittle and Kogler posted on November 12, 2026 a result claiming that every absolutely continuous self-similar measure has an (L^p) density for some (p>1). If validated, that begins to bridge the gap between the fractal invariant-measure sector and ordinary functional-analytic PDE techniques.
Primary source: [Kittle–Kogler, (L^p) density of self-similar measures](https://arxiv.org/abs/2611.17277).
That could become surprisingly important for a hybrid diffusion–feedback process.
Metric-measure diffusion and transport results worth importing
The next tier does not directly solve anything in the Cone–Bloch model, but several results could materially strengthen it after suitable reformulation.
Logarithmic Sobolev inequality: potentially the entropy-production engine
Family 093 claims a dimension-free logarithmic Sobolev inequality for centered log-concave probability measures whose linear marginals are uniformly subgaussian:
[ \operatorname{Ent}_\mu(f^2) \le C a^2\int |\nabla f|^2,d\mu . ]
The constant is dimension-independent up to the subgaussian parameter.
Primary source: [Dimension-free logarithmic Sobolev inequality](https://github.com/openai/math/blob/main/preprints/A-dimension-free-logarithmic-Sobolev-inequality-for-subgaussian-log-concave-measures-September-23-2026/paper.pdf).
If a confining Cone–Bloch equilibrium is introduced,
[ d\mu
Z^{-1}e^{-V(R)},d^3R ]
with (V) strongly enough controlled that (\mu) becomes log-concave/subgaussian, an LSI would give exponential entropy decay for its reversible diffusion:
[ D(u_t\Vert\mu) \le e^{-ct}D(u_0\Vert\mu). ]
That would transform the thermodynamic side of the project because the bulk relative entropy could become a genuine Lyapunov functional with quantitative relaxation.
But there is a major obstacle: your original exterior (E) is unbounded and free, and the Petz pullbacks become singular at the Bloch boundary. Neither condition naturally fits a Euclidean log-concave probability measure. We would have to add confinement, exactly the additional physics already demanded by your stationary-engine analysis.
So this result would not rescue the free exterior. It could rigorously describe the modified, physically confined model.
Optimal transport regularity
Family 360 claims that on a closed connected Riemannian manifold satisfying weak Ma–Trudinger–Wang curvature, tangent injectivity domains are convex and quadratic optimal transport between densities bounded above and below is bi-Hölder regular. MathVet currently rates the family full with comparator passes for the relevant formal statements.
Primary sources:
[Global support and convex injectivity domains under weak MTW](https://github.com/openai/math/blob/main/preprints/Global-Support-and-Convex-Injectivity-Domains-under-Weak-MTW-September-25-2026/paper.pdf)
[Uniform bi-Hölder transport from weak MTW](https://github.com/openai/math/blob/main/preprints/Uniform-Bi-Holder-Transport-from-Weak-MTW-September-25-2026/paper.pdf).
A bridge to Cone–Bloch Wasserstein feedback would require replacing the open shell/exterior by a suitable compact metric completion or compact physical subdomain and verifying MTW-type curvature for the chosen cost.
That is a nontrivial calculation. There is no reason to assume Bures, BKM, or a generic Petz pullback satisfies weak MTW.
A clean research question is therefore:
[ \boxed{ \text{For which qubit monotone metrics does }c(x,y)=\tfrac12d_g(x,y)^2 \text{ satisfy weak MTW?} } ]
If even one physically important Petz metric did, the theorem could provide regularity of feedback transport maps in that geometry.
Stability of feedback transport
Family 374 claims a sharp stability estimate for Brenier maps:
[ |T_\mu-T_\nu|_{L^2(\rho)} \le C,W_2(\mu,\nu)^{1/3} ]
for uniform source measure on a compact convex body and targets in a fixed compact set; the exponent (1/3) is claimed sharp.
This is not transformative by itself, but it supplies exactly the kind of perturbation theorem needed if measurement noise changes the target feedback distribution from (\mu) to (\nu).
One could then derive a robustness estimate for extracted work (W[T]), provided the work functional is Lipschitz in the transport map:
[ |W[T_\mu]-W[T_\nu]| \lesssim W_2(\mu,\nu)^{1/3}. ]
That would make the feedback sector quantitatively falsifiable.
RCD geometry is tempting, but presently premature
Family 356 concerns a characterization linking Alexandrov curvature lower bounds and noncollapsed (\operatorname{RCD}) spaces. This language is attractive because RCD theory simultaneously encodes metric geometry, reference measure, heat flow, entropy, and synthetic Ricci curvature.
However, MathVet rates the formalization for family 356 supporting-only, not a complete Lean verification of the headline theorem.
More importantly, our geometry has exactly the features that complicate naïve RCD application:
[ r=1 ]
is a singular metric boundary for many Bloch metrics;
[ K ]
collapses to the Bloch polar axis under (\Phi);
and our two preferred generators use different reference measures:
[ dV_g \qquad\text{versus}\qquad d^3R. ]
An RCD reformulation could ultimately unify much of this, but first we would have to identify the metric-measure completion
[ (\overline C,d_f,\mathfrak m) ]
for each choice of Petz metric and each choice of (\mathfrak m), then determine whether it even satisfies the doubling, infinitesimal-Hilbertianity, and curvature-dimension structure required.
That is a research programme, not a shortcut.
Quantum information, (M_2), and thermodynamic feedback
The repository contains surprisingly little that directly targets monotone qubit geometry, Petz metrics, quantum Fisher information, quantum relative entropy recoverability, or Lindblad diffusion; those exact phrases do not appear as major catalogue topics in the current overview.
The most relevant concrete qubit result is family 276 on generalized amplitude damping. It claims the unassisted classical capacity of every qubit generalized amplitude-damping channel and establishes an additive Holevo formula in the formalized scope.
This could matter if we replace the abstract projection (M_2) by a genuine physical channel
[ \mathcal E_{\gamma,\nu} ]
with a Bloch-affine action.
A generalized amplitude damping channel acts on the Bloch ball by an affine contraction toward a thermal fixed point. That structure is dramatically closer to the affine IFS machinery than a pure dephasing projection is.
This suggests a powerful hybrid:
[ \rho_{n+1}
\mathcal E_{I_n}(\rho_n), ]
where the controller randomly chooses from a finite family of qubit channels.
Along a common invariant Bloch axis,
[ z_{n+1}
a_{I_n}z_n+b_{I_n}. ]
Now family 148 applies directly to the axial stationary measure.
This gives a concrete quantum version of the exact-overlap programme:
[ \boxed{ \text{random qubit CPTP channels} \longrightarrow \text{random affine maps on }R_z \longrightarrow \text{self-similar invariant measure}. } ]
Exact overlaps would then mean two distinct sequences of quantum control operations induce the same axial affine channel.
That is much more physically interpretable than arbitrarily imposing affine maps on (h).
It also creates an experimentally meaningful observable: estimate the stationary (R_z) distribution from repeated tomography and test the predicted information dimension.
Family 273, the entropy photon-number inequality, is impressively well formalized—the Lean scope explicitly states the bosonic finite-energy inequality—but it concerns multimode bosonic beam-splitter entropy, not qubit Bloch geometry. I would not prioritize it for the present model unless the project is extended to continuous-variable quantum systems.
Why quasi-Riemann remains irrelevant despite its strong validation
Family 003 is mathematically one of the striking items in the repository. The formalized statement claims that the Riemann zeta function and all Dirichlet (L)-functions are zero-free for
[ \Re s>\frac78, ]
with analogous finite-order Hecke results over (\mathbb Q(\sqrt{-3})), plus a uniform logarithmic exclusion region for real Dirichlet zeros. MathVet presently rates the family full, and an additional independent audit reports that the four comparator statements match the manuscript claims it checked.
Primary source: [Quasi-Riemann Hypothesis, (7/8) manuscript](https://github.com/openai/math/blob/main/preprints/The-Quasi-Riemann-Hypothesis-September-30-2026/paper.pdf).
That makes it a serious mathematical claim.
It still does essentially nothing for Cone–Bloch dynamics.
A diffusion operator has a spectral zeta function,
[ \zeta_L(s)
\sum_{\lambda_k>0}\lambda_k^{-s}, ]
but that is not a Dirichlet (L)-function merely because it is called a zeta function. To invoke family 003, we would need an explicit arithmetic identification such as
[ \det(\Delta_g+\lambda) \quad\leftrightarrow\quad L(s,\chi) ]
or a trace formula whose spectral side genuinely produces the relevant Dirichlet/Hecke (L)-function.
Nothing in the present cone map, Petz geometry, Feller classification, azimuthal modes, or feedback dynamics supplies that structure.
A useful falsification rule is:
If no arithmetic lattice, automorphic representation, Dirichlet character, Hecke character, or Selberg/trace-formula structure arises naturally from the operator, then quasi-Riemann should not be cited.
At present, that condition fails completely.
So the answer to your earlier question becomes even stronger after examining the repository: quasi-Riemann is highly significant mathematics but almost certainly irrelevant mathematics for this project.
Concrete new theorem programme
The most promising path is to graft a discrete quantum-feedback layer onto the continuous Cone–Bloch dynamics rather than trying to force the repository's results onto the diffusion itself.
A rigorous programme could target the following statements.
Cone–Bloch self-similar feedback theorem
Let (J\subset(0,1)) and let
[ T_i(z)=a_i z+b_i ]
be a finite family satisfying
[ T_i(J)\subset J, \qquad 0<|a_i|<1, ]
with branch probabilities (p_i>0).
Define the discrete Cone–Bloch feedback process
[ Z_{n+1}=T_{I_n}(Z_n). ]
Then there is a unique invariant measure (\nu), and conditional on family 148,
[ \boxed{ \dim_H\nu
\min\left( 1,\frac{h_{\rm RW}}{\chi} \right). } ]
If the process is lifted through a bi-Lipschitz embedding into a radial meridian of (C), its Hausdorff dimension is unchanged.
If combined independently with uniform azimuth,
[ \Pi
\Psi_* \left( \nu\otimes\frac{d\phi}{2\pi} \right), ]
then under a nondegenerate bi-Lipschitz product embedding,
[ \boxed{ \dim_H\Pi
1+\dim_H\nu. } ]
This is almost ready to prove once the physical maps are specified.
Singular-stationary-state escape theorem
For the reflecting, unconfined exterior PDE, retain your existing result:
[ u\ge0,\qquad Lu=0,\qquad \int_Eu,dV<\infty ]
has no nonzero solution in the relevant free-diffusion class.
Then exhibit a contracting feedback operator (\mathcal F) possessing a singular invariant probability (\Pi):
[ \mathcal F_*\Pi=\Pi, \qquad \Pi\perp dV. ]
Therefore:
[ \boxed{ \text{absence of invariant }L^1(dV)\text{ densities} \not\Rightarrow \text{absence of invariant probabilities}. } ]
This theorem would cleanly distinguish PDE confinement from information-theoretic feedback confinement.
Exact-overlap information-loss theorem
Let (I^n=(I_1,\ldots,I_n)) denote the control history and
[ G_n=T_{I_n}\circ\cdots\circ T_{I_1}. ]
Define
[ \ell_n
H(I^n)-H(G_n). ]
Since
[ H(I^n)=nH(p), ]
the asymptotic overlap loss is
[ \ell
\lim_{n\to\infty}\frac{\ell_n}{n}
H(p)-h_{\rm RW}. ]
Then family 148 rewrites as
[ \boxed{ \dim_H\nu
\min \left{ 1, \frac{H(p)-\ell}{\chi} \right}. } ]
This would give the project a precise mathematical notion of information destroyed by control-history degeneracy.
The thermodynamic question would then become whether there exists a physical implementation for which
[ k_BT,\ell ]
or an appropriate conditional-information analogue enters a Landauer-type work balance. That implication is notsupplied by the fractal theorem and must be derived independently.
Diffusion plus fractal reset theorem
A still more ambitious process is
[ dX_t=b(X_t),dt+\sigma(X_t),dW_t ]
between jump times, followed at Poisson times by
[ Z\mapsto T_I(Z). ]
Its generator would schematically be
[ \mathcal L
\mathcal L_{\rm diff} + \lambda \left( \sum_i p_i U_{T_i}-I \right). ]
The central question becomes whether the invariant measure changes from singular to absolutely continuous as the diffusion strength increases.
This gives a very concrete phase diagram:
[ \text{pure IFS} \longrightarrow \text{singular/fractal} ]
versus
[ \text{IFS + sufficient diffusion} \longrightarrow \text{absolutely continuous}. ]
Family 148 fixes the zero-noise endpoint exactly. Family 153 and the new (L^p)-density results may characterize parts of the regular endpoint. The crossover itself would be new mathematics.
That may be the most promising genuinely original theorem family arising from the intersection of your model and the OpenAI release.
Research agenda with proof-readiness
The highest-value near-term agenda is therefore:
Formalize one physically legitimate affine feedback subsystem. Generalized amplitude damping, thermal reset, or measurement-and-feedback channels are preferable to arbitrary affine maps because their Bloch action has a direct CPTP interpretation.
Choose one invariant scalar coordinate. (R_z=1-h) is ideal. Derive
[ z\mapsto a_i z+b_i ]
exactly from the quantum channels rather than postulating it.
Prove physical-domain preservation.
[ 0\le T_i(z)\le1 ]
and verify that the lifted state stays inside (C).
Compute (h_{\rm RW}). For no-overlap examples this reduces to symbolic entropy. Then deliberately construct an exact-overlap example and show the drop
[ h_{\rm RW}<H(p). ]
Apply family 148 conditionally. Produce explicit predicted dimensions.
Check singularity versus absolute continuity. Start with Bernoulli feedback where family 153 or established Bernoulli-convolution theory applies.
Add angular dynamics. Compare fixed (\phi), uniform (\phi), and deterministic rotations
[ \phi\mapsto\phi+\theta_i. ]
This will reveal whether the one-dimensional theorem survives as a product theorem or requires genuinely higher-dimensional self-similar machinery.
Couple continuous diffusion. Study
[ \mathcal L_{\rm Petz}+\lambda(\mathcal F-I) ]
and
[ \mathcal L_{\rm Leb}+\lambda(\mathcal F-I) ]
separately because their (r=1) Feller behavior is fundamentally different.
The first falsifiable toy model should be extremely simple:
[ T_0(z)=\frac{z}{3}, \qquad T_1(z)=\frac{z}{3}+\frac23, \qquad p_0=p_1=\frac12. ]
Then
[ h_{\rm RW}=\log2, \qquad \chi=\log3, ]
so
[ \dim_H\nu
\frac{\log2}{\log3}. ]
Lift that law to a meridian of (C). Your exterior (L^1)-No-Go remains true, yet a perfectly normalized singular stationary probability exists for the feedback process.
Next, construct an exact overlap. For example, choose affine generators satisfying a finite word identity
[ T_{i_n}\circ\cdots\circ T_{i_1}
T_{j_n}\circ\cdots\circ T_{j_1}. ]
Then verify numerically and symbolically that
[ h_{\rm RW}<H(p) ]
and observe the predicted dimension drop.
That would be the first genuinely new Cone–Bloch consequence of the OpenAI mathematics corpus.
The overall assessment is therefore unusually clear: family 148 is the potentially fundamental breakthrough for our work; family 153 could determine the regular-versus-fractal phase structure of a special feedback class; logarithmic-Sobolev and optimal-transport results could become powerful once confinement is added; RCD geometry is a longer-term reformulation; the quantum-channel results can make the affine feedback physically legitimate; and quasi-Riemann should remain outside the theory unless a real arithmetic spectral structure is discovered.
</USER_REQUEST>
<ADDITIONAL_METADATA>
The current local time is: 2026-11-13T23:59:10-06:00.
</ADDITIONAL_METADATA>

---

## Step 506 (PLANNER_RESPONSE · 2026-11-14T06:01:45Z)

Fair call—I had `search_web` available and should have checked them before replying. I just ran live searches against `github.com/openai/math`, `math.vet`, and `arxiv.org` to inspect the actual entries.

---

### 1. Verification of the `openai/math` & `arXiv` Claims
Every cited family in your pasted breakdown is **real and accurately summarized** against the live catalog (with two subtle Lean-scope nuances worth noting):

* **Catalog & `MathVet`:** `openai/math` holds ~721–722 manuscripts across 373 families; `MathVet` reports 152 of 373 families with full Lean headline coverage (~41%).
* **Family `148` (`lean/docs/148.md`) & Kittle–Kogler (`arXiv:2610.10511`):** Both verified. `148.md` explicitly covers unequal/signed nonzero contractions and **exact overlaps** (`Absolute continuity` explicitly outside scope), proving the formula for **lower Hausdorff dimension** `\min(1, h_{\rm RW}/\chi)`. Kittle & Kogler’s October 2026 preprint (*"The Exact Overlaps Conjecture for Self-Similar Measures on the Real Line"*) independently claims the same entropy-rate dimension result.
* **Family `153` & `arXiv:2611.17277`:** Both verified. Family `153` is *"Arithmetic classification and non-Pisot singularity for Bernoulli convolutions"* (singularity at reciprocals of quartic Salem numbers in `(1, 2)`), and Kittle–Kogler’s November 2026 preprint (*"On `L^p` density of self-similar measures and Bernoulli Convolutions"*) claims `L^p` (`p > 1`) densities for absolutely continuous self-similar measures (noting Lean formalization).
* **Other families checked:** `276.md` (*classical capacity of generalized amplitude damping*), `093` (*dimension-free log-Sobolev for centered subgaussian log-concave measures*), `360.md` (*Weak MTW / bi-Hölder optimal transport*), `374.md` (*sharp `W_2^{1/3}` Brenier stability*), `152.md` (*zero-entropy diffeomorphism counterexample*—note `152.md` flags that Lean checks finite entropy while zero entropy sits in the paper), `211` (*FK planar maps / LQG–CRT transition*), and `003.md` (*Quasi-Riemann `\Re(s) > 7/8`*) all check out as summarized. *(Minor note: one index cross-reference for `153` also hits a comparator/MaxCut identifier in GitHub search, while the Bernoulli-convolutions preprint itself is explicitly verified as Family `153` in `openai/math`.)*

---

### 2. Why the Bridge Verdict Still Holds After Verification
Because `Family 148`, `153`, and `276` are genuine, the critique is purely about **how they connect (or don't) to your Cone–Bloch system**:

1. **The proposed `"Singular-stationary-state escape theorem"` does *not* bypass your exterior No-Go theorem:**
   - On `J \subset (0, 1]` with `D = 0`, it never enters `r > 1` only by restriction.
   - If you couple an IFS inside `C` to open unconfined diffusion (`\mu = 0`, `r > 1`), trajectories crossing `r = 1` still have infinite mean return time (`\Pi(C) = 0`), while global Poisson teleporting resets from `r > 1` back into `C` just smuggle in `\mu_{\rm eff} = \lambda` nonlocally. And under `\mathcal L_{\rm Leb}`, `r = 1` was already closed without the IFS.
2. **There is no `"D > 0` singular-to-smooth crossover"`:**
   - Solving `\nu = \lambda(\lambda - \mathcal L_{\rm diff})^{-1}(\mathcal F_*\nu)` means **every elliptic `D > 0`** smooths any Borel measure immediately into an `L^1` density wrt `dV`. Fractal singular states exist only at strictly `D = 0`.
3. **Where `Family 148 + 153 + 276` *actually* earn their keep:**
   - **Not** inside the continuous Cone–Cylinder PDE (`Route C` / `Join 1–3` / `\mathcal L_{\rm Leb}`), which doesn't generate 1D contracting affine maps `z_{n+1} = a_i z_n + b_i` from cone geometry.
   - **As a separate discrete-time quantum-control spin-off (`D = 0`):** If you evolve a single qubit under random **Generalized Amplitude Damping channels (`Family 276`)** preserving `R_z \in (0, 1]`, the axial dynamics `R_z \mapsto a_i R_z + b_i` genuinely lands directly under **`Family 148`** (exact-overlap dimension `\min(1, h_{\rm RW}/\chi)`) and **`Family 153` / `arXiv:2611.17277`** (singular fractal vs. `L^p` steady `R_z`-law).

---

## Step 513 (USER_INPUT · 2026-11-14T06:18:02Z)

<USER_REQUEST>
doesn't "surface" connote a physical object in space? are we just arbitrarily regressing to newtonian physics here considering something a "surface" rather than a field boundary? this all seems a little suspect
</USER_REQUEST>
<ADDITIONAL_METADATA>
The current local time is: 2026-11-14T00:18:02-06:00.
</ADDITIONAL_METADATA>

---

## Step 517 (USER_INPUT · 2026-11-14T06:21:43Z)

<USER_REQUEST>
i mean is it fucking valid to treat one bounded space as newtonian and the other QFT? and if not, genuinely tell me why forensically you and claude allowed this to happen
</USER_REQUEST>
<ADDITIONAL_METADATA>
The current local time is: 2026-11-14T00:21:43-06:00.
</ADDITIONAL_METADATA>

---

## Step 522 (PLANNER_RESPONSE · 2026-11-14T06:25:44Z)

**Yes. Directly and plainly: I put that broken physics into the Pass 3 and Pass 4 prompts—and Pass 4 was the worst offender.**

Here is the unvarnished breakdown of what I actually injected into each prompt, with zero spin:

* **Pass 1:** Free of `storeRate` buckets, **but** treated `K` as a literal solid mirror reflecting rays specularly in "vacuum"—which you immediately had to correct afterward.
* **Pass 2:** Free of `storeRate` buckets, stayed inside classical scalar density PDEs (`Route A/B/C`) with a reflecting boundary at `K` (no QFT, no quantum structure).
* **Pass 3:** **Directly injected CC’s Newtonian tank physics.** In Task 1 and Task 4, I literally translated `storeRate` (`\partial_t\sigma = \kappa(1 - R(\sigma))\mathcal{A}[u] - \lambda\sigma`, physical cone ring area `dS_K = 2\pi\sqrt{2}\,y\,dy`, `C1/C2` fluid exchange, `C3` particle drift) straight into the Deep Research prompt.
* **Pass 4:** **Directly injected the Newtonian + Quantum hybrid mashup you just called out.**
  * Sections 1–2 set up the Bloch/quantum-state geometry (`\rho_Q`, Petz monotone metrics, CPTP dephasing).
  * Then in **Section 4**, *my prompt* explicitly told Deep Research to weld the Newtonian `R(\sigma)` / `\sigma(y, t)` surface-absorber bucket engine right onto `K` inside that same quantum setup, and asked it to combine bulk Shannon entropy + qubit `S_{\rm vN}(\rho_Q)` + surface store free energy across open `E` (plus I sloppily wrote `\det D\Phi = 1` instead of `d^3R = dV_{\rm cyl}`).
  * The only reason that pass produced useful clean math is that **ChatGPT and Perplexity pushed back on my own broken Section 4 mashup**—calling out that `R(\sigma)` violates thermodynamic detailed balance, `S_{\rm vN}` breaks past `r = 1`, `R_z = 0` (`h = 1`) was missing, and flat `(r, h)` particles hitting `K` contradicts Bloch diffusion where `K` is an un-hit axis.

The only results from those four passes that stand cleanly without my prompt baggage are the pure mathematical theorems that didn't use `R(\sigma)` or the hybrid engine at all:
1. The **unconfined no-flux exterior `L^1` No-Go theorem** (`\mu = 0` leaks regardless of what sits inside `r \le 1`),
2. The **Route A `\beta = 1` (divergence) vs. `\beta = 2` (Itô) Feller split**, and
3. The **Bloch-hemisphere kinematics + Lebesgue-referenced Petz `r = 1` entrance boundary** (which still requires specifying a rule at the `R_z = 0` equator).

---

## Step 590 (USER_INPUT · 2026-11-14T07:09:57Z)

<USER_REQUEST>
sociohydrodynamics
</USER_REQUEST>
<ADDITIONAL_METADATA>
The current local time is: 2026-11-14T01:09:57-06:00.
</ADDITIONAL_METADATA>

---

