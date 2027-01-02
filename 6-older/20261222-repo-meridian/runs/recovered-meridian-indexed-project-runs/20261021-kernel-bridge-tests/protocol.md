# Kernel bridge probes: a small, discriminating first batch

This study asks what information a compact kernel representation must preserve to predict one declared response. It does not select Obelisk's activation-to-shape relation, a physical realization of A, or an L2 formula.

## Why this is the next step

The completed kernel study separated extent, mass density, stored energy, throughput and internal modes. The current independent activation-reading exploration concerns weighting and aggregation; reuse it rather than repeat it. This branch is different: test whether energy, its centroid and its spread suffice for a physically defined response under a declared coupling. The activation–shape relation stays unspecified: infer neither an effect nor independence.

## One controlled mechanism, with diagnostic alternatives

Hold A and geometric H=1 fixed. A local one-dimensional slice represents departure from an A-conditioned reference surface; it is not physical elevation or a force from A. Each kernel contains five fixed material compartments at x=c+R*u, u in {-1,-1/2,0,1/2,1}. Their masses and positions stay fixed during each trial. Each has equal constant heat capacity. Its nonnegative excess energy e_j=C(T_j-T_b) is measured relative to a fixed bath. No internal mass motion, radius change during a trajectory or quantum dynamics is included.

Chosen observable: outward power into the bath P=sum(g(x_j)*e_j), and subsequent retained excess energy E(t). This observable is NOT named L2, expression, compatibility or a reading.

For the transport witness, identical conduction channels have length L=L0+ell_A*x and equal conductivity/area. OpenStax §1.6 gives power k*S*(T-T_b)/L; with e=C(T-T_b), g=k*S/(C*L). Normalize L0=ell_A=k*S/C=1, so g(x)=1/(1+x). This is an explicit candidate physical correspondence, not an inference from the cone. A and H do not supply these constants.

For the source-off trajectory, e_j(t)=e_j(0)*exp(-g_j*t); the environment receives E(0)-E(t). This is a passive, conservation-consistent linear reservoir family. Initial-state preparation is outside the trial; varying R compares separately prepared fixed geometries, not an unaccounted mechanical expansion process.

Diagnostic fields: constant g=1; affine g=3-x; quadratic g=1+x^2; inverse-distance conduction g=1/(1+x); and a deliberately discontinuous contact field g=1 for x<1, g=10 for x>=1. Every sampled rate is positive. The last four alternatives are not claimed to be the same constitution if A is later specified to fix a unique coupling law. Nulls and equal-law matched pairs are evaluated within each field.

## Rival compact descriptions

- Matter/geometry only: mass, extent and center. A same-input/different-response pair refutes universal sufficiency without needing to fit a predictor.
- Energy at the geometric center: P0=E*g(c).
- Energy at the excitation centroid mu: Pc=E*g(mu).
- Energy, centroid and variance s^2: P2=E*[g(mu)+g''(mu)*s^2/2], for smooth fields.
- Full compartment state: P=sum(g_j*e_j), the declared observable.

These are analytic candidate summaries, not learned predictors. Their rank is not an ontology decision.

## Predeclared hypotheses and checks

1. Constant coupling is a null: location, centroid and spread do not affect instantaneous power at fixed E. This prevents attributing effects to location by construction.
2. Energy plus centroid is exact for affine coupling but not generally for curved coupling. Compare equal E and centroid with energy at the center versus symmetric ends.
3. Energy, centroid and variance are exact for quadratic coupling, but not for arbitrary fields. A second matched pair has equal E, centroid and variance but different fourth moment.
4. Exact instantaneous readout is not dynamic closure: with affine coupling, matched E/centroid states have equal initial power but different later E(t).
5. Under smooth inverse-distance coupling, test the centroid error bound |P-Pc|<=E*s^2/(1+x_min)^3 and the second-order bound |P-P2|<=E*mean(|x-mu|^3)/(1+x_min)^4. Small-kernel accuracy is controlled by local coupling variation, not H alone.
6. At a discontinuous contact, shrinking R/H around the contact need not improve the centroid approximation. This is the negative control against universal scale claims.
7. Differential loss can move the excitation centroid without moving any mass: mu_dot=-Cov_e(x,g). It is zero for constant g and nonnegative for decreasing g. This is not a physical force or a motion of the mass centroid.

Expected results are the conditional equalities, failures and bounds above. They may be rejected by verification; do not tune field families or patterns after seeing results. The point is to expose conditions under which a simple representation works or fails, not to discover that an implemented law generates its own output.

## Fixed test domain and stop rule

Use centers {0.5,1,2}, radii/H {0.025,0.05,0.1,0.2,0.4}, total excess energy 2, eight predeclared compartment patterns, five fields, and source-off times {0,0.5,1,2,4}. Use separate exact matched examples at center 1, R=0.5. No stochastic seeds, fitting, training, parameter search, significance tests or empirical claims. Stop after this batch, an independent mathematical/measurement review, and a reproducibility check. Any additions must be labelled as follow-ups rather than folded into the original batch.

## Deliverable and limits

Deliver a short synthesis answering how to specify a connection, what these tests already rule out, what is approximately sufficient, and the next discriminating step. Retain executable checks, inputs, outputs, exact pairs and review. No new infrastructure or interactive application is needed. The physical meaning of A, actual kernel constitution, chosen response of interest and final measurement bridge remain human/theoretical choices; a synthetic test cannot establish them by assigning them labels.

Source opened during this work: https://openstax.org/books/university-physics-volume-2/pages/1-6-mechanisms-of-heat-transfer, Eq. 1.9 and its stated slab/channel assumptions. Existing evidence: ../20261021-kernel-excitation-study/README.md and ../20261021-activation-reading-exploration/brief.md.
