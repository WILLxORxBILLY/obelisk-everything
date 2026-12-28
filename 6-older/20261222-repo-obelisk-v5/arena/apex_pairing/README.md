# Sealed pairing return with one fixed pad

**Conditional on decision 1.** This candidate uses two sealed Neumann sheets and a calibrated passive link on each occupied cell's two pads, separately on each sheet. The instrument drives and reads a fixed collocated flux dipole. The preparations have identical radial and vertical totals and differ in which pads are linked. The pad depths are λ, 3λ, 9λ and a fixed mid-depth. Both preparations stay admissible as λ → 0; this is proved in Lean ([`one_anchor_pairings_admissible`](../../Obelisk/Pairs.lean#L105)). A fixture that holds a whole cell fixed would instead hit the cutoff λ ≥ x/v ([`crossed_cells_iff`](../../Obelisk/Pairs.lean#L88)). [Frozen forecast](forecast.md)

The simulation evaluates the limit of the four-read contrast divided by $t^2$ as the load $t$ tends to zero. The exact identity is

$$
D=2\bigl(L_A^\top Gs\bigr)\bigl(L_B^\top Gs\bigr)\bigl(L_A^\top G L_B\bigr),
$$

where $s$ is the fixed probe and $L_A,L_B$ are the two link dipoles. The two terms at second order in the inverse stiffness give the factor 2. This is the limit of the mixed response divided by $t^2$ as $t$ tends to zero at each fixed pad separation. The order of limits matters because point self responses enter at finite load. [Exact rational check of the finite-load formula](check.py) · [Four-pad model](../generated_setpoint/four-pad-rival.md)

In each preparation one link has both ends approaching A, so its response to the distant probe loses the constant term and starts at λ to the power of the first sourced exponent ν. The second link spans from a near point to the fixed pad and retains a constant term. The two near-near Green terms are homogeneous of degree −1 in the rotational three-dimensional model. Their flat-wedge logarithmic terms cancel each other. This gives the conditional leading powers ν−1 in 3D and ν on the flat wedges, provided the coefficients survive the subtraction. On the 45° exterior sheet the first nonconstant term comes from sector one, ν=0.721788. The 45° interior also starts in sector one, with ν=2. The axisymmetric and second sectors have higher powers on both sheets. All angular orders can still contribute to the near-near prefactor.

The sector sum is performed on $Gs$ and $G$ before multiplying the factors. A sum of the two independent sheet readings is performed after those products. Both diagonal-volume conventions are used. The forecast's source and return are nominal depths 3/4 and 1, and the anchor is nominal depth 1/2. Their actual bin centers differ by at most half a bin.

## Results

**Conditional on decision 1.** The weak-load $I-II$ coefficient was positive at every sampled scale on both 45° sheets and both area conventions, and it was also nonzero on the rivals. The readout resolves a difference between associations with identical endpoint totals. On the exterior, the 2,048-bin order-10 reconstruction gives $I-II=0.17348$ at the closest pads and $0.11404$ at the farthest. The interior gives $0.006741$ and $0.03772$ at the same placements. These are arena response units.

**Frozen verdict.** The 4→5 angular increment in $I-II$ at 2,048 bins reached 9.21% outside and 6.79% inside at 45°. Every rotational rival also exceeded the predeclared 2% limit at this mesh. The frozen comparison therefore does not resolve the point-pad exponents. The corresponding 45° two-power fits were −0.34804 outside and +0.99789 inside.

**Post-hoc angular extension.** Orders 6–10 were added at 1,024 and 2,048 bins, using the same fitting window. The last angular increment was below 0.7% on all reported rotational rows. The table gives the fitted $I-II$ powers at 2,048 bins with equal halves. The bracketed value is the forecast leading power. The alternate diagonal volumes change the displayed fits by less than 0.001.

| Host | Exterior or sole sheet | Interior | Sum of sealed sheets |
|---|---:|---:|---:|
| 40° cone | −0.32738 [−0.25051] | 1.27595 [1.27540] | −0.41190 |
| 45° cone | −0.36460 [−0.27821] | 0.99643 [1] | −0.45009 |
| 50° cone | −0.40658 [−0.30196] | 0.77296 [0.78338] | −0.49124 |
| Open cylinder | −0.01351 [0] | — | — |
| Flat wedges | 3.99961 [4] | 3.99960 [4] | — |

At 45° the exterior fits to I and II individually were −0.34860 and −0.29238, and the interior fits were +0.95336 and +0.94985. For separate sheets and their sum, the 45° conditioned fit differs from every registered rival by more than the combined last mesh shift and last angular shift on both area conventions. Those fits use each host's own continuum pair. They describe known hosts over a fixed physical window. They do not identify an unknown half-angle. As a post-hoc check, fitting the *same* 45° order-10 record to all three registered power pairs gives the lowest residual for 40° outside and 50° inside. The closest two exterior scales give local slopes −0.251, −0.273 and −0.294 at 40°, 45° and 50°. The full-window two-power fits retain appreciable exterior bias even after angular refinement.

Both fields carry a contrast. The exterior contributes approximately 96% of the combined reading at the closest pads and 75% at the farthest pads in the 45° run. Removing sector one from the distant probe while retaining every computed order in the cross-link Green function leaves less than 1% of the nearest exterior contrast. This locates the dominant angular contribution in the exterior probe response. A separate post-hoc angular eigenfunction sum on the infinite cone gives nonzero leading cross-factor differences for all six cone sheets. The sum uses the distinct-pad radial kernel $r_<^\gamma / ((2\gamma+1)r_>^{\gamma+1})$ weighted by the squared normalized angular mode at the wall. This supports the forecast mechanism and leaves the exact leading coefficient outside the scope of the numerical result.

The flat leading exponent can also be checked directly. On a Neumann wedge with opening π/4 the boundary Green singularity is proportional to $-\log|r_i^4-r_j^4|$. The two cross differences at radii 1, 3 and 9 are proportional to $\log 81$ and $\log 82$. Combined with the leading probe differences, the $I-II$ prefactor is proportional to $-6560\log 81+6480\log 82$, which is nonzero by prime factorization if the remote probe factors are nonzero.

[Held-out angle follow-up](heldout/README.md) uses the order-10 extension to calibrate the same target-independent fit on three angles. The new exterior forecasts pass at 42.5° and 47.5°. The joint fit rectangle fails because the interior falls outside its registered band. The frozen verdict above remains part of the experiment.

## Replay

The rational check in the standard gate exercises all eight arena host graphs at eight bins with a unit shunt to include the disconnected null host. Its scope is the mixed-return identity. The apex runs use the unshifted static stiffness. The following replay uses NumPy and SciPy, with an optional Accelerate backend on macOS. The large matrices are built serially by default.

```sh
mkdir -p /tmp/obelisk-pairing-run
# Optional on macOS
clang -O3 -dynamiclib -framework Accelerate arena/apex_pairing/accelerate.c -o /tmp/obelisk-apex-accelerate.dylib
export OBELISK_ACCELERATE=/tmp/obelisk-apex-accelerate.dylib
export OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
python3 arena/apex_pairing/replay.py --output /tmp/obelisk-pairing-run/frozen.jsonl
python3 arena/apex_pairing/score.py /tmp/obelisk-pairing-run
python3 arena/apex_pairing/score.py /tmp/obelisk-pairing-run --comparisons
```

Use a fresh output directory because the replay appends per completed case. The higher-order check adds orders 6 through 10 at 1,024 and 2,048 bins for each rotational host (use `--task KIND ANGLE SIDE --size 1024 --size 2048 --min-order 6 --max-order 10`). Score it separately with `--cut 10 --size 1024 --size 2048`. The flat wedge rows have no angular cutoff.
