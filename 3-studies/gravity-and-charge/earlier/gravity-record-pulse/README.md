# Can a pulse of records gravitate?

[Read the seven-page derivation](output/pdf/gravity.pdf). This research package is a standalone extension to Obelisk v6, prepared outside the repository. The verified comparator is [a1c9250](https://github.com/WILLxORxBILLY/obelisk-v6/tree/a1c9250173d3c2802179d8e2067b66eeb194b351).

## Status

- The entropy identity on page 2 is a finite mathematical result for smooth perturbations of a maximally mixed marginal. It makes the joint-record obstruction quantitative. A two-pair example violates area additivity at second order.
- The identification on page 3 between initial fractional beam focusing and normalized entropy loss is a proposed dynamical assumption. For a spherical ingoing signal, with asymptotic flatness, it forces the Vaidya mass law and the final Schwarzschild exterior. The derivation presupposes smooth spacetime and a common geodesic law. It does not derive these from the cells.
- The current two-port loops fail the order test for a direct common-frame limit to the full exterior connection. A modified shear breaks that restriction. The finite capacity to synthesize matrices leaves the actual physical choice of link parameters open.
- The symbolic and Lean checks have different scopes. The conditional gravitational argument is a paper derivation. Neither the area postulate nor the identification with material energy is verified physics.

## Reproduction

From this directory, with Python 3 and SymPy 1.14.0, run

```sh
python3 -B joint.py
python3 -B verify.py
```

Compare with [joint.log](joint.log) and [verify.log](verify.log). The all-size identity is established analytically. The finite examples test the formula and its controls.

With a built checkout of Obelisk v6 and its pinned toolchain, set OBELISK to the checkout root and run

```sh
HERE=$(pwd)
(cd "$OBELISK" && lake env lean "$HERE/GravityPorts.lean")
(cd "$OBELISK" && lake env lean "$HERE/PulseEntropy.lean")
```

The [port file](GravityPorts.lean) imports the actual two-port theorem and uses it in even_commute. It gives an explicit alternative link in the same bracket algebra. The [entropy file](PulseEntropy.lean) proves the two derivatives for the real pair interaction using Mathlib. See the corresponding [port](GravityPorts.log) and [entropy](PulseEntropy.log) axiom logs. Run python3 build.py with Tectonic, pypdf and reportlab to typeset [gravity.tex](gravity.tex).

## Test before fitting

Calibrate the advanced clock and areal radius independently. Measure the whole one-side Bloch slope on fresh cuts. Compare total entropy loss against the sum of patch losses, including one perturbation detectable only in a joint measurement. At fixed advanced time, compare r² times the squared local slope at two different radii. A discrepancy excludes the proposed spherical law under its assumptions. If it agrees, integrate the common value divided by twice the natural logarithm of two. Fix the initial geometric mass separately. Predict the final orbital, lensing and loop records with the **same** mass.

To turn the result into a microscopic derivation, the link parameters and the relationship of readout slopes to measured energy must follow from an independently specified update law. Fitting those data from the target geometry would only reconstruct the input.
