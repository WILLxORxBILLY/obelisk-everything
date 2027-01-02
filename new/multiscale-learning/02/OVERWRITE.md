# II · When can two relationships overwrite a third?

**Finding.** With an exactly dark receiving pair, the archived coupling γ=0.2 cannot overwrite an arbitrary old sign at any drive strength. With adjustable γ there is an exact threshold, including an interval where the minimum peak drive is known even against signed adaptive controls. A separate calculation certifies a reusable gate for the actual two-stage step on a specified six-port matrix model. The latter tolerates leakage into the receiving pair.

## Continuous contract and sharp boundary

Use v3's uncentered constitutive force with memory amplitude one. Consider the ideal control problem where coactivities at the three pairs are prescribed as (0,u,v). The first pair is dark for the entire write. With T=tanh and g=γ≥0,

    a′ = a−a³ + sech²(a) g T(b) T(c)
    b′ = b−b³ + sech²(b) (u + g T(a) T(c))
    c′ = c−c³ + sech²(c) (v + g T(a) T(b)).

A bounded measurable control has |u|+|v|≤2Q at each time. Success means that from every finite stale state one can place all three coordinates strictly in the desired orthant (xy,x,y), x,y signs, and release the drive. Arbitrary feedback and early stopping are allowed. Multiplication by these three signs conjugates the problem to (+++). Once positive, each coordinate stays positive in quiet and is bounded below by the solution of w′=w−w³ starting there. A blank state with g>0 and equal positive drives can write immediately in this sense. The initially dark coordinate grows as g Q² t³/3 + O(t⁴). This blank-state test misses the obstruction.

Put

    F(s)=(s−s³) cosh²(s),     M=max_[0,1] F = 0.5627071537…
    h(s)=s/2+sinh(2s)/4,      h′=cosh²(s).

**Theorem.** Some finite drive suffices iff g>M. For M<g≤0.8 define

    B(s)=atanh sqrt(F(s)/g),
    Q*(g)=max_[0,1] [−F(B(s)) + g T(s) T(B(s))].

Then success holds iff Q>Q*(g). Equal constant drives u=v=Q suffice. The same boundary holds for separate caps |u|,|v|≤Q. Below it even an arbitrary split of the total budget cannot guarantee a positive answer. In this interval Q*(g) diverges as

    g / [8(g−M)] · log³(4g/(g−M))     as g ↓ M.

No optimal finite-Q formula outside the stated interval is assumed.

**Infinite-drive obstruction.** In the h coordinate the drift is F plus the coupling and drive. At a=−s₀ for a maximizer of F, the transformed velocity is at most −M+g. Thus a≤−s₀ is invariant if g≤M. The maximum is unique. The derivative F′/cosh² is d(s)=1−3s²+2T(s)(s−s³), strictly decreasing for s>0 by differentiation (d′≤−2s). bounds.py brackets s₀ and M by bisection with real balls.

**Finite ceiling against all waveforms.** In the specified interval Q* exceeds M+g. Indeed F(.69)>.562 and T(1.2)²<.696 imply B(.69)>1.2 and −F(1.2)>1.7. Thus at a maximizing s we have B=B(s)>1. Put λ=g T(s). The following region is forward invariant for Q≤Q*.

    a ≤ −s,     |h(b)+h(c)| ≤ 2 h(B).

On the first face opposite signs cannot help. For like signs use concavity of T composed with the inverse of h on the positive axis and the arithmetic-geometric mean inequality. Then T(b)T(c)≤T(B)² and the face points inward.

On the positive sum face T(b)+T(c)≥0. The derivative of h(b)+h(c) is bounded by 2Q+J(b)+J(c), where J(t)=F(t)−λ T(t). One needs a midpoint bound that still works for **opposite signs**. In h coordinates the slope of J is the even function

    D(t)=d(t)−λ sech⁴(t).

For y≥1 and 0≤x≤y, D(x)≥D(y). On [1,∞), d′≤−6t while the correction derivative is ≤4λt. For x≤1, d(x)−d(1)≥3(1−x²), while sech⁴(x)−sech⁴(1)≤2(1−x²). This suffices since λ≤.8. Spread the two h coordinates symmetrically from h(B). The larger original coordinate y stays ≥B and dominates the absolute value of the other. The slope test makes their sum of J nonincreasing. Hence the face derivative is at most 2Q+2J(B)≤0. Negate both driven coordinates for the opposite face. These inequalities give invariance by the rectangular tangent condition in the transformed variables (locally Lipschitz vector field uniformly over controls). The region includes a=−1,b=c=0 and even opposing stored inputs b=−c. No feedback, pulse sequence or waiting crosses it.

**Sufficiency.** For fixed drives the flow is negative gradient of

    Σ (z²−1)²/4 − g T(a)T(b)T(c) − Q(T(b)+T(c)).

It is coercive. Every limit point is stationary by energy decrease and compactness (the squared gradient is integrable and uniformly continuous). For Q>M+g both b and c must be >1 at stationarity. If a≤0 then a=−s with 0<s<1. Subtracting the driven equations gives

    F(b)−F(c) + g T(s) (T(b)−T(c)) = 0.

The function F+g T(s)T is strictly decreasing above 1 for g≤.8. Hence b=c=B(s), forcing Q≤Q*. This proves sufficiency. For arbitrary g>M, choose b₀>1 with g T(b₀)²>M and Q>M+g+|F(b₀)|. Then both driven stationary coordinates exceed b₀, again precluding a≤0. A finite entry time exists, uniform on compact initial sets by continuous dependence and forward invariance of the positive orthant under these drives.

Finally the maximum of −F(B(s)) is attained at s₀ near threshold and the other term is bounded by g. At s₀, cosh² B=g/(g−M) and B equals half the logarithm above plus o(1). This gives the stated asymptotic. The plotted one-dimensional maxima are numerical illustrations. The proof uses the maximum itself.

## A bounded-time implementation with interval checks

Here the contract changes to the **discrete** predictor–corrector in constitutive_memory.py. One calibration uses cp._cells(), native port columns U, six places, three pairs, apex −2, window 12, k₀=k⊥=6, amplitude one, g=2, capacity 256, and the installed H=L/L_scale. No process noise or background. The reference is zero mean and zero classical covariance. The certified system uses the literal binary64 matrices and probe from matrices.json as exact reals, with full support I. Its generator is

    A(z) = −6I − iH + Σ T(z_j) S_j,
    S_j = e_j f_jᵀ + f_j e_jᵀ

for the two columns of pair j. Independent archived-engine replay retains its floating support projection and regenerates the matrices. It checks agreement to a stated tolerance. Arb certifies the frozen mathematical device. This is not a rounding-error proof for arbitrary machine executions or other discretizations.

**Write protocol.** Start anywhere in [−2,2]³. Before each of 830 steps of h=.005 displace the whole mean to U(UᵀU)⁻¹ √8 (0,0,1,x,1,y)ᵀ. This is an added full-field control with knowledge of the present mean. A port-only correction leaves an uncontrolled interior residue. At each step the engine predicts z by Euler, evolves the field exponentially using the midpoint of original and predicted z, then averages the two endpoint forces in Heun's rule. Return the mean by displacement. Wait ten quiet steps of .03. Probe as below and return again. There is no z reset on the operating arm.

**Uniform bounds.** The Gram row-sum test gives ‖U‖²<1.8, so the variable part of A has norm ≤1.8 by factoring through three weighted swaps. All propagators are contractions. For any such fixed step generator, the difference from the empty generator exponential acting on v is bounded by 1.8 h ‖v‖ by Duhamel. A port has norm below 1.000001. bounds.py uses Arb matrix exponentials of the empty generator and these perturbations. For all four targets it checks ‖v‖<12.4 and, at the far endpoint, receiving amplitudes below .22 and sign-adjusted input coactivities between 5 and 10. At entry the values are exactly 0,8,8 in signed coordinates. Hence every stage fits the wider bounds |q₀|≤.1 and 4≤q₁,q₂≤10. This covers an adversarial error at either stage within these intervals. The first pair can acquire leakage while evolving.

In signed coordinates Euler for coordinate w takes the form

    E(w,d,h)=w+h(w−w³+d sech²(w)).

For |d|≤12, h=.005 it is increasing in w on [−2,2] since the derivative is ≥1−h(11+24). It maps the interval into itself by checking both endpoints with the extreme d. If (a,b,b) are simultaneous lower bounds, the next Euler lower bounds are

    a′ = E(a, 2P(b)−.1, h),   b′=E(b,2,h),
    P(b)=−1 for b≤0, and tanh² b otherwise.

This uses only the global lower bound −2 on the coupling of each driven coordinate. Apply twice then average with the initial bounds for Heun. Starting at −2 the Arb-verified, downward-rounded recursion exceeds .8 in every coordinate after 829 steps. Each downward conversion is checked by strict ball comparison. The box [.8,2]³ is invariant under continued signed writes. For quiet and probe steps take h=.03, |q_j|≤.5. Then |d|≤2.5 and the same monotonicity test works. At the lower face d≥2 tanh²(.8)−.5>0. At the upper face the drift points inward. Thus any number of these reads and quiet steps preserves the sign margins.

**Actual read.** Use the declared dual probe v of pair zero with ε=1, one unfrozen step of duration τ=.03, then the passive mean at its other port f with retained fraction zero. The probe has norm <1.64. The empty propagation and a per-port radius .089 enclose all end coactivities in [−.5,.5] as checked in bounds.py. The entry values also satisfy this bound. Set A₀=−6I−iH and let D_j be fᵀ times the upper-right block of

    exp τ [[A₀,S_j],[0,A₀]]

applied to v. Measure at phase arg D₀, divide the predicted quadrature by √2 and subtract the same empty-apparatus baseline. Let r be this scalar. Expanding the propagator once, its linear part is the phase-projected sum of D_j tanh(z_mid,j). A second Duhamel integral has absolute value ≤1.000001·1.64·(1.8τ)²/2 by contraction. The midpoint lies in the signed box. With |D₀|>.0143 and |D₁|+|D₂|<.00006, the tighter ball comparison gives

    xy · r > .007.

This is a guarantee for a finite **mean response**. The engine's predicted variance is .5 on this run. A single noisy tap at this small separation is nearly a coin toss. The deterministic interface needs an actual read service with total normalized error below .007, including reference, transport and calibration errors. If independent Gaussian shots with fresh vacuum, known baseline and the same margin are additionally granted, the normalized standard deviation is .5. A union bound over J decisions gives failure ≤ J exp(−2m·.007²) for m samples per decision. Reapply and return the probe each time. This stochastic example does not supply a deterministic physical meter.


## Composition with I

Encode bit j as (−1)^j. The sign of the measured output is the product, so the gate performs XOR and regenerates a fixed margin irrespective of the prior coordinates. A threshold with calibrated reference and a fan-out or stored read supplies the next two signed inputs. These are paid extra interfaces. By induction every finite binary tree, every stage of linear decoding, every merge, and every reduced turn or its inverse is correct at the sign boundary under the same local bounds. There is no depth factor in the required deterministic per-decision read precision. There is a depth cost in time and a gate-count cost in stochastic reliability. A block constant can be copied via XOR with zero. This circuit needs no new analog multiplication to acquire the quadratic lift. The native turns supply nonlinear experiments, and the decoder uses only sums of measured answers.

An n-leaf joint tap can therefore be built internally from n individual comparisons, the public parity offset and n−1 such gates, with intermediate signs kept private. It is additional access inside the instrument. The external learner in I receives only p. Exposing intermediate answers or signal-dependent drive costs changes that quotient. An alternative boundary supplies the joint replies directly and charges their own acquisition. The lift's linear updates cannot by themselves produce arbitrary products of unseen independent inputs.

cascade.py takes actual Rust expression results from Lift.obl for the initial and first three D-ending prefixes of DADBDDBDAD. On 011,110 | 101,001 it evaluates seven four-way joint reads using three gates each, six decoding gates (L=p₁+p₂, R=p₁+p₃, Z=p₀+p₁ in each block), three merge gates and three gates each for common D and D inverse. Here p₁,p₂,p₃ denote successive D replies, with the other block at its baseline. The two independently restored ten-letter excursions cost twenty public commands and forty local attempts. Private comparison outputs come from the individual histories in the fixture, reused for unchanged sites. Each of the 36 consecutive operations uses the same live device. A separate digital store retains operands and thresholded taps (the example logs all 36), not a copy of the continuous state. The full trace lists input indices with 0 and 1 literal, gate outputs numbered from 2. Logical reversal returns the predictive code. It does not restore dissipated fields, apparatus work, or past analog coordinates.

At tagged field return L2=η/256=0, L3 is unavailable and D=0. All four signed cases agree there and can give opposite next predicted responses. The binary latch label is necessary and sufficient at this cut for the restricted commands read-sign, quiet and overwrite with supplied inputs. Under a larger contract retaining the continuous predicted values or L2/L3 during actuation, keep the continuous state and its attached ports as in part I of the research series. The box guarantee alone cannot identify those quantities. In particular a latent-state posterior is a description of uncertainty. Here changing z changes the generator even when the expressed field is identically zero.

For moving frames, express all matrices, probe and ports in the same transported units. Exact conjugacy including the connection preserves every step when the propagators, clamps and readings are transported as maps. For an approximate frame with isometric code W, unitary H evolution in the code and contractive physical propagator generated by A, the norm error for an input v is bounded by its initial mismatch plus ‖v‖ times the integral of ‖AW+iWH−W′‖. This follows by differentiating the embedded solution and integrating the residual. For a dissipative code replace −iH by its actual generator. Include the discrepancy in each port amplitude, bounding a product error by |x|δy+|y|δx+δxδy. Thus the wider write intervals and .007 read budget are actionable tolerances. Quiet spectral degeneracy still obstructs automatic control of L3. See the first report §§5–6 for the typed covariance, spatial metric and spectral hypotheses.

## Cost and failed controls

One invocation uses an 18-mode coherent state, three real relationship coordinates, a zero 36×36 classical covariance in this realization, fixed H, six columns, a precomputable Gram solve and calibrated probe phase and baseline. It makes 830 full mean preparations, one return, ten quiet steps, one probe displacement, one passive tap and one final return. This is 841 propagations, 833 displacements and one mean decision. It needs the current mean or an equivalent preparation service. One also pays for three diagnostic lens evaluations in replay. For a whole call the displacement norm sum is bounded by 1660·12.4+2·1.64 by contraction, and the sum of squared norms by 2·12.4²+829·24.8²+2·1.64². These are accounting quantities, not a hardware power model. gate.json records actual impulse, sum of squared displacements and signed excitation changes separately. The four inputs use unequal work even though they have identical clocks and a common budget.

The arms use identical target schedules, probe, clocks, carrier, capacity and instrumentation. The independent arm can drift under between-clamp leakage. The weak arm remembers the initial positive answer through the first requested sign flip. The reset arm additionally erases z just before each probe and yields only numerical baseline. No new dataset, fitting or blind test is involved. The mathematical mechanism does not establish a computational speedup over the digital XORs in I.
