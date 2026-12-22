# One remote temperature reading and the minimum heat budget

Heat one registered footprint at a known rate. Read only the temperature rise on the other footprint relative to its calibrated baseline. In an insulated passive heat network, a connected body cannot keep that thermometer cold indefinitely. The following bound specifies a sufficient read time using total capacity and one path calibration, even when hundreds of unobserved temperatures are out of equilibrium.

## The quarter-resistance bound

Let M be the positive diagonal heat capacities and L the symmetric conductance Laplacian. The component containing both footprints has total capacity C. The nonnegative input weights p and read weights q each sum to one. They may have different sizes, cover finite areas and use different weights. Initially the body is at uniform temperature. Write its temperature rise as T. Deposit constant power P with M T′+LT=Pp, and read y=qᵀT at time t while the heater is still on. Define d=p−q and R=dᵀL†d. This is the minimum dissipation of a unit current distributed from p to q. A calibrated feasible current path gives an upper bound on R.

    y(t) ≥ P max(0, t/C − R/4).

If no connected component meets both footprints, y(t)=0 exactly. These conclusions need neither an isothermal pad nor a temperature reading where the power is deposited.

**Proof.** Put A=M⁻¹ᐟ² L M⁻¹ᐟ² and h=M¹ᐟ²1/√C. Integration of the heat equation separates the conserved uniform mode from the decaying modes,

    y(t)/P = t/C + bᵀ Hₜ a,
    a = M⁻¹ᐟ²p,  b = M⁻¹ᐟ²q,
    Hₜ = ∫₀ᵗ [exp(−sA) − hhᵀ] ds.

Each positive eigenvalue λ contributes (1−exp(−λt))/λ to Hₜ. Its zero eigenvalue contributes zero. Thus 0 ≤ Hₜ ≤ A† as quadratic forms. Polarization gives

    4 bᵀ Hₜ a = (a+b)ᵀ Hₜ (a+b) − (a−b)ᵀ Hₜ (a−b) ≥ −R.

Indeed d sums to zero, so A A† M⁻¹ᐟ²d=M⁻¹ᐟ²d. The vector M⁻¹ᐟ² A† M⁻¹ᐟ²d solves Lφ=d, hence (a−b)ᵀA†(a−b)=dᵀφ=R regardless of the voltage gauge. Positivity of heat evolution supplies the zero floor. Componentwise independence supplies the sealed zero.

**The coefficient 1/4 is sharp.** Take two equal capacities C/2 joined by conductance 1/R, heating one and reading the other. The exact response is P[t/C−(R/4)(1−exp(−4t/(CR)))]. At large t the deficit from Pt/C approaches PR/4. Any smaller universal coefficient fails already on these two lumps. This proves sharpness of the additive allowance over all times. It does not assert pointwise optimality at each finite time. The underlying resistance and dissipation principles are classical. [Doyle and Snell](https://math.dartmouth.edu/~doyle/docs/walks/walks.pdf)

## How cheap can one read be?

Suppose a connected rival has C≤C₊ and R≤R₊. Against a sealed zero, with absolute uncertainty ε on the final baseline-corrected read under either hypothesis, the sufficient design rule is

    P(t/C₊ − R₊/4) > 2ε.

A midpoint threshold separates the two error intervals. A measured upper bound b on spurious heating of the sealed reference increases the required gap to b+2ε. Metered power, heat losses, baseline subtraction, spatial registration, footprint weights and thermometer gain and lag all enter the physical error budget. With power uncertain, apply its calibrated lower bound to a positive predicted signal. For a given time, a constant step at the allowed maximum power maximizes the remote temperature over all nonnegative waveforms with that peak constraint: the kernel mapping deposited heat to a temperature is nonnegative at every lag.

**Sharp energy infimum in the insulated model.** With unlimited time, calibrated input and output, ε>0 and zero sealed response, the infimum deposited heat for one robust cold read is **2C₊ε joules** over this rival class. For any E>2C₊ε use a sufficiently low constant P and read at t=E/P. The guaranteed rise E/C₊−PR₊/4 exceeds 2ε. For necessity, include a connected pair of equal capacities totaling C₊ in the rival class. Its remote impulse response per joule is [1−exp(−4t/(C₊R))]/C₊, at most 1/C₊. Every nonnegative waveform of total energy E then yields at most E/C₊ at every time. With E≤2C₊ε, its error interval overlaps the sealed interval. This is a lower bound even for a freely chosen waveform and read time. Energy spent on calibration and prolonged compensation for environmental losses is outside the ideal budget. Time-dependent drift can prohibit the long, low-power limit on a bench.

For example, in the frozen normalized class C₊=1/2, R₊=12, and at ε=1/4, the infimum is 1/4 energy unit. A finite design with P=1/32 and t=10 deposits 5/16, guarantees a rise of at least 17/32, and clears the required 1/2 gap. This is a calculated design, separate from the frozen scored trial.

## Holdout and strongest rival

The design and read threshold were committed at 47fb755 after the two-pad experiment and before scoring either new mesh. Both footprints were left unshorted. A single power unit was distributed uniformly per site over one square. At t=2 one thermometer averaged the transposed square. The exact unit-current routing has energy ≤12 independent of resolution. With C=1/2, the pre-score connected floor was 1 and the sealed prediction zero. The frozen threshold was 1/2 with absolute error strictly below 1/2. This bounds observation error applied to the model predictions; the runs contain no sampled measurement noise. [Frozen protocol](cold-forecast.md)

| Cold read at t=2 | 24 bins | 48 bins |
| --- | ---: | ---: |
| Open matched cylinder | 4.00095641 | 4.00173848 |
| Equal-half cone and same-cut cylinder | 0 | 0 |
| Integrated-area cone and same-cut cylinder | 0 | 0 |
| Flat sealed sheets and no-transport host | 0 | 0 |
| Ordered table / half-diagonal table / folded weighted table | 4.11614 / 4.27418 / 4.36677 | 4.18203 / 4.26274 / 4.35378 |

On the three tables the two addresses identify the same footprint, so the thermometer sees direct heating. On the other hosts the squares are physically distinct in the model. The open cylinder’s distributed resistances were 1.68810042 and 1.62884343, below the exact routing bounds of approximately 7.03120 and 6.91807. The replay checks the divergence, routing energy, temperature budget and grounded network solve. Run `python3 arena/fold_memory/one_pulse/cold_replay.py` with NumPy and SciPy. [Replay](cold_replay.py)

The matched diagonal cut preserves the entire heat problem, including both registered footprints, and predicts the same cold zero as the cone. A positive physical signal above calibrated parasitic heating would falsify both sealed heat models. Favoring a new two-field law on that basis requires the law to predict the remote signal in advance. No such physical trial was performed.

An independent reviewer reconstructed the open grids directly from coordinates, solved for the stationary offset and integrated the residual transient separately. The cold reads were 4.000956410104418 and 4.001738481700758. Tightening the ODE tolerances changed either by less than 1.4 × 10⁻¹³. The edge-energy and potential-drop calculations agreed on R to within 10⁻¹⁵. The reviewer also checked the supplied centered-operator proof of the quarter-resistance inequality and its two-mass sharpness example. Numerical convergence and the structural proof provide distinct checks.
