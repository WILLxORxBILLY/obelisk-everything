# Otherness and geodesic deviation

[Four-page derivation](../../output/pdf/Obelisk-Otherness-and-Deviation.pdf) · [Lean algebra](Counts.lean) · [Symbolic checks](verify.py)

The target has two readings. Can we build a Lorentzian space and calculate the deviations of a family of curves from a mismatch table? Yes. Is the resulting assignment to physical intervals and free trajectories identifiable from the table? No, if the allowed realizations include both implementations on page 4.

## The shortest route to the signature

Start with [the four name-free Boolean rules](../../otherness/Rules.lean) on a comparison attaining both values. Write D for their 0/1 inequality table. Its entries are fixed before any metric is considered. An ordered pair of unequal rules contributes one hit. Enumerating all pairs of tokens in two lists with multiplicity vectors p and q yields pᵀDq. Concatenation and formal subtraction give a unique biadditive extension. The group of differences is ℤ⁴. Extending scalars to ℝ is an ambient mathematical construction.

For any m labels, Dv = (sum v)1 − v. It acts by m−1 on the constant vector and −1 on the zero-sum space. The exceptional direction is change in total. If records are restricted to probability vectors of mass one, their differences lie in the zero-sum space and the entire exceptional direction disappears. This deletion test matters for the physical interpretation. Four count variables, including variable overall scale, were used.

For an explicit ambiguity in the choice of observable, a one-token probe of each type returns the vector Dv of signed count changes. Its squared response has matrix DᵀD with eigenvalues 9 and 1,1,1. Compare v = (1,0,0,0). The original pair count gives 0 and the squared response gives 3. The two constructions agree on every elementary comparison. Calling a designated quadratic statistic the physical interval requires evidence.

## How much of the normalization is forced?

Suppose a score uses the unmodified signed disagreement count Q(p−q) divided by a positive function H(t,s) of the two totals. Repeating both lists k times preserves that score exactly when H scales by k² on nonzero tests. Positive totals admit bag contents giving a nonzero test. With continuous extension from rational counts the diagonal therefore obeys H(t,t)=H(1,1)t². Every such denominator produces the same local metric up to one overall unit, because Q(p−q) already starts at order two. No particular formula away from the diagonal follows from this argument. The cross-pair count ts supplies the exact finite profile reversal used in the paper. This argument assumes the class of statistics and common replication invariance. Neither is part of Boolean inequality.

The metric obtained in this way is a patch of de Sitter space. For the sign convention of the previous compass note its curvature is precisely the scalar mode invisible to angle accelerations. It gives a relative volume acceleration of 3 for unit initial volume and initially parallel timelike probes in these units. It cannot reproduce the Schwarzschild shear on page 4 of that note.

## Where motion enters

The sign flip in the paper is computed on any test profile f by keeping f(Q)K(Q,·) and negating the remainder. For a fixed centre Q, write a=B(P,Q), b=B(L,Q), c=B(P,L). The score between the two flipped profiles is 4ab−2ab−2ba+c=c. The unit quadric is preserved. Positivity of the recovered four bins holds on a neighborhood of the centre by continuity. The statement is local. Global continuation can leave the chart.

The analytic interpolation on page 3 gives a curve for each initial position and velocity. The power series identities C' = −σS, S' = C and C² + σS² = 1 imply P(s+h)+P(s−h) = 2C(h)P(s). Conversely, if an interpolating twice differentiable curve obeys the reflection identity at arbitrarily small equal steps, divide the second difference by h². The limit is B(P,P'')P = −B(P',P')P. Thus imposing that identity as a universal free-motion axiom here would amount to assuming the affine geodesic law. We do not use it that way. We construct the orbit and show that an independent choice of evolution is possible.

A second way to see this boundary uses the local map fixing P and negating all tangent vectors. For any second-order deterministic law whose only local inputs are position and velocity, covariance under this flip makes tangent acceleration odd in the velocity. Reversing the curve parameter makes it even if the law is time-reversal invariant. These two extra requirements force zero tangent acceleration. This is a conditional characterization, not an independent physical derivation. A reversible trajectory map preserving comparisons need not be covariant under every centre flip.

The alternative motion on page 4 has a second-order extension to arbitrary initial velocities. In the chart y=(t,X), prescribe y''=(t'/t)y'. It is even in velocity, is reversible, agrees with the replication family on its stated initial data and differs from the geodesic law away from the central ray. Two such implementations need only agree on the retained static comparisons and initial data. Measurements of the later trajectories would distinguish them. Under the [double-complement criterion](../perp/Perp.lean), the bit asking whether the initial relative acceleration equals one is outside the closure of those retained questions.

## Reproduce

From this directory run

```sh
bash check.sh /absolute/path/to/obelisk-v6
python3 verify.py
```

The first command uses a built v6 checkout and its Lake dependencies, external to the archive. See [the Lean log](check.log) for the checkout revision and toolchain. It rebuilds Otherness, Rules, Cohen, Perp and Counts in temporary storage. Counts verifies the finite sum, change of coordinates, score factorization, algebra of reflection and variation, and the general obstruction on indistinguishable inputs. The smooth interpolation, projection, connection and physical non-identifiability arguments are written proofs.

[The symbolic log](verify.log) records the separate SymPy run. It computes the pullback and all 256 curvature components, checks the sign reversal, differentiates a family with exactly matched initial velocities, and compares it to common replication. The code uses the unscaled contrast coordinates (x,y,z) = √3 X. Its transverse vector has constant length 1/√3, so the ratio of lengths in the two prescriptions is unchanged.
