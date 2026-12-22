# The initial smooth fold with continuous-trace contacts

**Proved on paper, conditional on decision 1.** On the classical smooth symmetric lifts defined below, either nonzero constant-strength δ or nonzero scale-free δ leaves only the zero drive with zero initial hidden motion. This holds at 45° and on every other positive slope. At 45° the open cylinder without an interface contact keeps the infinite-dimensional radial class. Flat sheets supplied with the same nonzero continuous-trace contact keep an infinite-dimensional zero-trace class. [Forecast](delta-forecast.md)

## Domain and observable

Use x for physical depth below A and y for physical radius divided by the slope k = tan β, so the interface is x=y, the exterior is 0<x<y<1 and the reflected interior lives on the same triangle. Write both sheets' preparation as one shared F, extended symmetrically to the square as a C³ function. On x=0 and y=1 impose the outer conditions in the smooth [sealed analysis](continuum.md), including regularity at the physical axis. The clock is isotropic unit-diffusivity heat. These are classical smooth lifts, and a scale-free attractive contact is considered only on this common domain. An evolution on a larger singular domain would need its own operator and stability conditions.

Let the jump law be continuity and the sum of outward physical normal derivatives equal to q times the common trace. Use q=σ or q=c/ρ on the open interface, where ρ=√(1+k²)x along Γ. On the diagonal the outward fluxes from the exterior and the reflected interior sum to

    [(k + 1/k)/√(1+k²)] (F_x − F_y).

Both derivatives of F agree there by symmetry. Consequently every nonzero q of either kind forces F|Γ=0. Differentiating that trace gives F_x+F_y=0 on Γ, so both derivatives vanish and each individual normal flux vanishes. The strength and its sign are immaterial to this domain restriction. For these smooth data the distributional surface contribution cancels by the jump law and the initial derivative in the volume space is the ordinary bulk differential expression on each side. Outer Neumann and axis conditions are unchanged.

Writing τ=k⁻², the difference of the reflected heat rows is

    D = (1−τ)(F_xx − F_yy) + τ(F_y/y − F_x/x).

With positive masses in the open triangle, the volume-norm hidden derivative vanishes exactly when D=0 there.

## Solving the zero-motion condition

At k=1 the bulk equation gives F=φ(x²+y²), by integrating along the circles in the open triangle. The diagonal trace samples every squared radius in (0,2). Its vanishing forces φ=0. At zero strength the trace condition drops out and the outer wall lets φ vary on (0,1), with φ constant on [1,2]. This includes the open cylinder. Nonzero contact turns the shared radial class into the zero space.

For k≠1 use s=x+y and t=y−x. On the open triangle D=0 has the form F_st=a(s,t)F_s+b(s,t)F_t, with smooth coefficients away from the axes. Fix an arbitrary target (s₀,t₀) with s₀>t₀ and s₀+t₀<2. Work on the closed region 0≤t≤t₀, s₀≤s≤2−t, where coefficients are bounded. Since F(s,0)=0, set H=F_s and G=F_t, integrate H_t=aH+bG from t=0, and obtain

    |H(s,t)| ≤ C ∫₀ᵗ sup_{s₀≤v≤2−u}|G(v,u)| du.

The wall y=1 gives G(2−t,t)=−H(2−t,t). Integrate G_s=aH+bG back from that wall. The bounded coefficients and the preceding estimate give M(t)≤C′∫₀ᵗM(u)du for M(t)=sup_{s₀≤s≤2−t}|G(s,t)|. Grönwall gives M=0 and hence F(s₀,t₀)=0. The target was arbitrary. This proof includes 40° and 50° with no numerics. It also recovers the sealed off-angle constants: when k≠1, two separate zero normal derivatives and F_x=F_y force constant diagonal trace, which can be subtracted before applying the same argument. The trace restriction is what closes this argument. The welded case permits other drives.

For the matched uniform flat sheets there is no cylindrical drift and the paired isotropic Laplacians agree throughout the triangle. Any smooth symmetric lift supported away from the interface and outer boundary is admissible and has zero initial hidden motion. This supplies the same-contact flat rival. The open cylinder has no contact surface. Its restriction to the two mirror regions at k=1 gives the radial welded control above.


## Zero contact at other slopes

**Proved on paper.** Welding permits nonconstant smooth fold-safe drives at every positive slope. At k≠1 put a=τ/(1−τ) and ν=(a+1)/2. The bulk difference is (1−τ)(T_x−T_y), where Tf=f″−af′/x. Choose a positive zero ω of J_(1−ν) and set f(x)=x^ν J_(-ν)(ωx). The Bessel equation gives Tf=−ω²f and the derivative identity gives f′(1)=0. The power series for x^ν J_(-ν)(ωx) has only even powers at zero, including when the first coefficients vanish for positive integral ν. Thus f′(0)=0 and the lift is axis-regular. The separable symmetric drive F(x,y)=f(x)f(y) satisfies D=0, the outer conditions and the welded flux sum. Distinct positive roots give distinct eigenvalues and infinitely many independent drives. This construction applies to the open cylinder with the matching normalized meridian. At k=1 the earlier radial characterization applies. [Bessel series](https://dlmf.nist.gov/10.2.E2) · [Derivative identity](https://dlmf.nist.gov/10.6.E6) · [Positive zeros](https://dlmf.nist.gov/10.21.i)

## Archimedes half-ball

At 45° the [Archimedes chart](../../Obelisk/Bridges/ArchimedesChart.lean) uses axial coordinate z=x and half-ball radius R=y, with cylindrical radius r_B=√(R²−z²). Transport the two bulk operators, the volume weights and the interface pairing and flux law together under this change of variables. The exterior volume y dx dy dθ becomes the Euclidean half-ball volume in these coordinates, while the folded interior weight is x dx dy dθ. The diagonal maps to the axis r_B=0, and its transported measure from the conical surface is √2 z dz dθ with the angular parameter retained in the axis limit. On the half-ball the transported exterior operator is ∂zz+∂RR+R⁻¹∂R at fixed z and R in those derivatives. It carries the original boundary flux on z=R. The safe class under this pushed-forward law is exactly the one above, including the zero class for either nonzero contact.

Using instead the Euclidean half-ball heat operator changes the experiment. The chart preserves the stated exterior volume, while the Euclidean metric includes d(√(R²−z²))² and the ordinary half-ball volume assigns zero surface measure to its axis. The same conical surface law then requires a separately defined line interaction, including a domain and reference measure. This result concerns the transported contact and the initial derivative. [Positive-time sealed result](positive-time.md)
