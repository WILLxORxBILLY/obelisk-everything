# Can a table remember gravity?

**Obelisk v6 · 11 December 2026 · Conditional recovery experiment**

[Explore the tide at two radii](experiment.html) · [Read the combined Lean theorem](Join.lean) · [Inspect the saved readings](readings.json)

A pulse has passed. No new signal is arriving. Send two fresh light rays through the region, one across a sphere of radius four and the other across a sphere of radius eight. How much weaker is the directional tide at the larger radius?

The proposed table update gave **8.00098 times weaker** on the finest grid. The continuum Schwarzschild prediction is **eight**. The radial controls were exactly zero. These are simulation results with a known target.

## What changed since the first calculation?

The [earlier study](../gravity-recovery/README.md) imposed a focusing law on radial geodesics. In this experiment, the update receives a table of labels, four initial matrices and incoming pulses. It computes how a probe can propagate. The update never receives the Schwarzschild function, an Einstein tensor, a radial focusing equation or a tidal target. A separate program reads the saved matrices and computes the curvature of the geometry they define under a spherical interpretation.

The strongest result is a **conditional uniqueness theorem**. It starts with an unspecified linear response at every ordered pair of labels. Inserting labels must leave old local responses unchanged. Each event must preserve the positive cone. Two identical writes must add exactly. The mean response to a single event must fade on larger tables. Finally every row shares its updated sum equally. Assume a nonzero response somewhere and a uniform start.

[Lean verifies](Join.lean) that these conditions force the following behavior for every table size and event count.

1. Only coincident labels can respond. Those are precisely the lateral boundary positions.
2. There is a single selected lightlike direction in the common frame. The change in the quadratic form is a positive multiple of one squared component.
3. With $n$ nonapex labels and $k$ incoming events, every address acquires a response coefficient $u=\beta k/n$. The gain $\beta$ is positive. Neither the inverse power nor the direction had to be specified in the abstract theorem.

The mechanism is visible on eight labels. Of 64 ordered positions, eight are fixed by reversal. Each row has one of them. An event changes that position and the row shares the increment. At unit gain, each event leaves one eighth of a unit at every address. The record remains available to the next probe.

## Where the physics enters

Give each ordered position the same area, identifying the radius of a round sphere as $r=hn$. Assign energy $\varepsilon_h$ to each incoming packet and use a common radial orientation of the selected direction. Interpret the updated matrices as the coefficients of a wave equation. With these choices the radial metric factor is
$$
f=1-\frac{\beta k}{n}=1-\frac{2G_* E}{r},\qquad
E=k\varepsilon_h,\qquad G_*=\frac{\beta h}{2\varepsilon_h}.
$$
With conserved arrivals and a smooth limit this yields the [ingoing Vaidya geometry](https://arxiv.org/pdf/gr-qc/0308013#page=3) and a Schwarzschild exterior after the pulse. The [field calculation](field.md) checks all 16 Einstein components. The four-dimensional case also passes a [dimension test](dimensions.md). Under equal area per ordered pair, it is the only round spacetime dimension in this family with a nonzero response and vanishing angular Ricci curvature. Changing the counting assumptions changes that conclusion.

## What the finite test found

| Grid spacing | Error at radius 4 | Error at radius 8 |
|---|---:|---:|
| 1 | 4.44444% | 1.05820% |
| 1/2 | 1.05820% | 0.26144% |
| 1/4 | 0.26144% | 0.06517% |
| 1/8 | 0.06517% | 0.01628% |
| 1/16 | 0.01628% | 0.00407% |

All finite criteria in the [test plan](protocol.md) passed. Switching to an average of separately measured cones leaves the field flat. Erasing the record on quiet ticks removes the exterior field. Without row sharing, the mean survives but individual probes disagree. The [signed memory experiment](signed.md) reproduces the charge-squared correction to the exterior and also supplies a counterexample to positive incoming energy.

## The unresolved physical question

These calculations show how a proposed extension of the actual setpoint and port algebra can generate the correct spherical gravitational response. **The original predicates do not force the extension.** They supply no physical time evolution, shared kinetic term, row communication network or area and energy calibration. The gain can differ across probe species. Two distinct incoming directions generally give different answers when their order is reversed.

The next test is whether the cells can supply a common causal dynamics for more than one direction and more than one kind of matter. A successful result must account for conservation, the independent degrees of freedom of gravitational waves, and the same coupling for all neutral probes. Recovering this spherical sector leaves those tests open. A theory of everything would also have to derive the other interactions and quantum dynamics and survive comparison with measurements.

[Review the evidence and replay instructions](audit.md)

