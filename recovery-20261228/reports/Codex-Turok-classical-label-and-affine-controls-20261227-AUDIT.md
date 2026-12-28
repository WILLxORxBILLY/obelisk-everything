# Turok two-readout disk: exact classical controls

## Outcome

The integer count-cap frontier already proved in the separate Turok archive is unchanged. The following concerns a different resource: the cardinality of the classical transmitted symbol, not the number of integer columns or a physical quantum carrier.

| Information interface | Exact full disk? | Sharp worst-case Euclidean probability error where established |
|---|---|---|
| Preparation label available; 3 symbols; independent common seed with 4 values | Yes | 0 |
| Preparation label available; 2 symbols; arbitrary independent common seed | No | (1−1/√2)/2 ≈ 0.1464466094 |
| Preparation label available; no common seed; 4 fixed symbols | Yes | 0 |
| Preparation label available; no common seed; 3 fixed symbols | No | Not optimized here |
| Unknown physical preparation, mixtures respected; arbitrary classical alphabet and independent common seed | No | (1−1/√2)/2 ≈ 0.1464466094 |

Here a receiver chooses just one of two binary readouts after encoding. The target set in doubled centered coordinates is the closed unit disk, and each fixed output response vector lies in the square [-1,1]^2. The Euclidean probability metric is half the doubled-coordinate metric. The shared seed is assumed independent of the preparation and later choice, accessible at both ends, and is not charged against the transmitted symbol alphabet. These are single-readout marginal controls, not multi-round dynamical controls.

## Exact three-symbol construction with label access

Let the four corners be C={(-1,-1),(-1,1),(1,-1),(1,1)}, and let the common seed select uniformly which corner is omitted. The decoder maps the three symbols to the three remaining corners, and returns the component for the requested readout. An encoder that knows the preparation label can choose arbitrary probabilities among the three symbols for each seed.

The reachable averaged set is the Minkowski sum, divided by four, of the four remaining-corner triangles. Convex combinations distribute through finite Minkowski sums. Therefore this reachable set is the convex hull of the 81 sums of one permitted corner per seed, divided by four.

Each sum (X,Y) satisfies |X|≤4, |Y|≤4 and |X|+|Y|≤6, since for any signed diagonal one of the four triangles lacks its maximizing corner. The 81 sums have 21 distinct values, including every signed permutation of (4,2). These eight points are the vertices of the bounding octagon. Hence the reachable set is exactly

\[
\mathcal O=\{(x,y): |x|\le1, \ |y|\le1, \ |x|+|y|\le3/2\}.
\]

The disk lies inside because |x|+|y|≤√2 for disk inputs. For an explicit encoder, express the target as a convex combination of the eight octagon vertices. Sample a vertex privately according to its combination weights and send the corresponding one of three corners at the actual seed. The exact corner assignments are in certificate.json. The verifier independently implements rational barycentric decomposition using triangles from the origin to consecutive vertices and checks 5,025 rational disk targets exactly. The geometry proves the continuum; the grid verifies the implementation, not the theorem by sampling.

With only fixed, unshared decoder responses, the reachable set is the convex hull of at most K square points. The square itself (K=4) contains the disk. A triangle cannot contain the disk while lying in the square: the four disk points at the side midpoints require four distinct supporting faces, each on its square side. A vertex at any of these points would have two incident supporting edges and hence two different normals, impossible for a set containing the disk tangent there. Thus at least four edges are required. This proof applies also to stochastic decoder responses in the square.

## Exact two-symbol optimum, including arbitrary shared seeds

For each seed the decoder's two response vectors form a segment with midpoint c and half-difference d. Both endpoints lie in the square, so max(|d_x|,|d_y|)≤1. For a unit vector u, its support value is c·u+|d·u|. Use the four unit diagonal directions ±u,±v where u=(1,1)/√2, v=(1,-1)/√2. The average of the four support values is

\[
\frac{|u\cdot d|+|v\cdot d|}{2}
=\frac{\max(|d_x|,|d_y|)}{\sqrt2}\le\frac1{\sqrt2}.
\]

Averaging over any independent seed preserves this bound, also for continuous seed distributions, because for every preparation its support in each direction cannot exceed the expected seed-wise support. At least one of the four diagonal boundary targets must have doubled-coordinate error ≥1−1/√2. Thus even those four targets suffice for this lower bound.

For attainment, choose either opposite-corner diagonal segment with probability 1/2. The averaged segments yield the diamond |x|+|y|≤1. Its inscribed disk has radius 1/√2. For every target r in the unit disk, output r/√2; with r'=(x',y') choose segment parameters x'+y' and x'−y', each in [-1,1]. This attains the bound uniformly; two binary symbol encoders are enough. The probability-space error is exactly half the doubled-space error.

## Unknown physical input: affine encoding is a different interface

Suppose the classical encoding of one unknown input state is required to respect physical mixtures. This means the law of the full classical record (including the shared seed, if accessible at decoding) is affine in the disk coordinates; the physical realization must actually enforce this requirement and exclude a hidden preparation-label channel. For each classical record and prior shared seed, the decoder's two binary marginals can be represented as a joint distribution over (s,t) in {−1,+1}² (e.g. independent conditional bits). Coarse-graining records and averaging seeds gives four nonnegative affine functions

\[
g_{st}(x,y)=a_{st}+b_{st}x+c_{st}y,
\qquad \sum_{s,t}g_{st}=1.
\]

Nonnegativity everywhere in the disk forces √(b²+c²)≤a termwise. The trace of the output's doubled-response linear map L is

\[
\mathrm{tr}(L)=\sum_{s,t}(sb_{st}+tc_{st})
\le\sqrt2\sum_{s,t}a_{st}=\sqrt2.
\]

If the doubled-coordinate error is ≤δ at each of the four axial inputs ±e_x,±e_y, subtracting opposite input responses removes the intercept and gives L_xx≥1−δ and L_yy≥1−δ. Thus δ≥1−1/√2. This bound uses only these four axial targets and holds with any size classical alphabet under the affine physical-input assumption.

Attainment is the four-outcome law

\[
g_{st}(x,y)=\frac{1+(sx+ty)/\sqrt2}{4}.
\]

It is nonnegative by Cauchy-Schwarz on the disk, sums to one, and its doubled response is (x,y)/√2. This is the sharp single-copy affine classical control. A supplied-label model is not constrained to be affine in the hidden record even if its displayed two marginals are affine, as the exact three-symbol construction demonstrates.

## Consequence and limitations

To use these results as a discriminator, specify label visibility, seed independence, seed accounting, whether a single unknown physical preparation is supplied, and the exact permitted readouts. Four diagonal tests can bound a two-symbol label-aware receiver with shared randomness. Four axial tests can bound an affine one-copy classical receiver of any alphabet size. A genuine experimental claim also requires a justified preparation and error model, uncertainty bounds and leakage controls. No experiment is performed here. No repeated, adaptive or joint readout is inferred from two separate marginal distributions.

This is a mathematical comparison to the pinned Turok cone law, not a correction to the count-cap frontier, a new Lean build, native transcript recovery, or physical device evidence. The prior request to distinguish shared randomness and preparation constraints is preserved as the exact available historical message in context.json. Its other research claims are not validated by this control.

## References / provenance

- Obelisk pinned source: https://github.com/WILLxORxBILLY/obelisk-everything/blob/2ef0cf8fa3f2f8cf16c3a5572bffc9db1a71c34d/framework-20261223/checks/turok/SizeInput.lean ; Git blob 4e51329e79b5d25efd98d0a0e031829a3d0ab423. Included unchanged.
- Will's Dec 11, 20:41 UTC relayed research review: https://chatgpt.com/c/6b1c0f7d-4b48-83ea-a44d-88ef3be9f8b4?messageId=fb136d04-a361-4148-854c-aca823cd0f7a
- Established related context (not a novelty or priority claim): Yu et al., [Joint measurement of two unsharp observables of a qubit](https://arxiv.org/abs/0805.1538); de Vicente, [Shared randomness and device-independent dimension witnessing](https://arxiv.org/abs/1611.01105). Abstracts verified; the proofs above are independent.

Reproduce: run python verify.py and compare its stdout with certificate.json.
