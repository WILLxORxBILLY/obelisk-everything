# Gravity after the light is gone

**Obelisk v6 · Research note · 11 December 2026**

Measure the light at a fixed radius before an incoming pulse and again after it has passed. Both readings are zero. Now compare the paths of two nearby rays traveling across that sphere. Before the pulse their separation has no tidal acceleration. Afterward one transverse direction stretches and the other contracts. What remembered the energy?

[Try the spherical pulse](tidal.html). Select **Before**, then **After**. Double the radius. The remaining tidal contrast falls by a factor of eight.

The proposed answer in spherical symmetry is **one accumulated quantity**, the incoming energy $E(v)$. The current luminosity $L(v)$ fixes how rapidly that quantity changes. With flat initial geometry, the conditional result in units $c=1$ is
$$
E(v)=\int_{v_0}^v L(w)\,dw,\qquad
f(v,r)=1-\frac{2G_* E(v)}{r},\qquad G_*=\frac{\gamma^2}{4\pi\lambda}.
$$
Here $r$ measures radius by sphere area, $v$ labels incoming wavefronts, $\lambda$ normalizes field energy and $\gamma$ controls the probe coupling. After the pulse the exterior has the Schwarzschild form. A unit-frequency ray crossing tangentially has tidal contrast $-6G_*E/r^3$. In empty space a radial ray has zero contrast in this geometry. The two directions give a test of the same stored energy.

## What was recovered

The [spherical calculation](spherical.md) recovers the known ingoing Vaidya solution from a radial focusing rule and common spherical geometry. The [plane calculation](geometry.md) gives an exact Einstein–Maxwell wave with the same effective coupling. A [controlled quantum loop](loop.md) produces the required isotropic relative acceleration of probe centers from the transverse light field. Its commutator gives the square of the field amplitude. Its free propagation carries the change of velocity forward.

**The main open step is why the probe measures spacetime.** The loop uses an added continuous transverse coordinate, imposed controls and a selected spin branch. Identifying that response with the separation of radial null geodesics supplies the radial gravitational equation. Neither the Obelisk null energy forms nor the [categorical overlap results](../categorical-overlap-14b1973.zip) force this identification. A second assumption extends the radiation response to a spherical stream of massless particles. These results establish conditional consistency in two sectors. They do not establish universal gravity, predict Newton’s constant in physical units, or unify matter and the other interactions.

### Two distinct memories

* In a [plane pulse](pulse.html), the beam remembers its **velocity**. Starting from rest with unit width, use frequency $1$ for duration $T=\arccos(4/5)$ or frequency $1/2$ for $2T$. At exit both widths are $4/5$, with slopes $-3/5$ and $-3/10$. A unit of free drift gives areas $1/25$ and $1/4$. Freezing the exit area gives $16/25$ for both. Here curvature vanishes after the pulse. The moving rays retain the effect.
* In [spherical collapse](tidal.html), the **exterior geometry** still has curvature. Even fresh probes sent afterward see the tide. Its magnitude follows from the mass already inside. Reproducing the first effect alone would miss this one.

### Why a scalar conformal field stops short

The existing [nonlinear equilibrium argument](../chatgpt-intake/ObeliskV6/Analysis/NonlinearEquilibrium.lean) takes a conformally flat metric and a pointwise entropy balance as inputs. The [vacuum proof](conformal.md) shows a sharper restriction. Under refinement and continuity, the nine null difference equations already force a six-parameter quadratic conformal factor even without a quadratic ansatz. The resulting vacuum has constant curvature. It cannot describe a Schwarzschild tide.

The [screen calculation](screens.md) shows how to see the missing information with scalar areas. Start identical beams with opposite, known shape changes. The difference in their areas at third order isolates a directional tide. Nine traces plus ten such calibrated contrasts determine 19 of 20 independent curvature components. One timelike volume measurement completes the reconstruction. This assumes all those beams see one geometry.

## The next test for Obelisk

1. Fix the clock, crossing density, field normalization, loop order and coupling independently of the target metric. The [Bell-pair version](loop.md) gives an independent entropy-rate comparison. Reversing the loop changes the sign of the force while leaving that entropy experiment unchanged.
2. Use only the incoming flux and flat initial data to evolve the cells. Withhold the exterior metric and tidal tensor. Ask the cells for the shear contrast of new tangential probes before and after the pulse, at $r$ and $2r$. The required final values are $-6G_* E/r^3$ and one eighth of that, with zero radial contrast. This would test whether the dynamics generate the correct tide without receiving it as input.
3. Test the same response with different neutral probe constructions and with a source other than radiation. A dependence on probe spin, preparation or composition would defeat the proposed universal identification. Away from spherical symmetry, free gravitational waves also require independent initial data and a propagation law.

The decisive problem is to generate the shared geometry and its transport from the cells. If that succeeds, a unification claim would still require quantum dynamics, matter and gauge sectors, and quantitative tests with independently fixed parameters.

## Evidence and replay

This standalone study lives outside the main repository. The local source links refer to Obelisk v6 worktrees and the neighboring [record-pulse study](../gravity-record-pulse/README.md). The reader and both interactive examples work offline when the folder stays together. The neighboring sources require the original workspace.

| Evidence | What it covers |
|---|---|
| [Loop.lean](Loop.lean) and [log](loop-checks.txt) | Pauli commutator, four formal factors through degree two, actual null forms |
| [Source.lean](Source.lean), [Screen.lean](Screen.lean) and [log](lean-checks.txt) | Two-sample rule, cosine area, determinant derivatives, conformal reference pencil |
| [Radial.lean](Radial.lean) and [log](radial-checks.txt) | Conditional radial rate, integration at fixed radius, angular coefficient |
| [check.py](check.py), [output](replay/stdout.txt) and [manifest](replay/manifest.json) | Exact symbolic tensor calculations, Bell marginals, rank calculation and controls |

The four Lean files check 28 named results. The continuum limit, reconstruction arguments and geometric identifications have the scope stated in the text. They have not been formalized end to end. The experiments are mathematical checks, with no measured gravitational data.

Run from this directory. The Lean run used the built intake checkout at `bcc0082ba77e69a513a7da940a16c0c6ee299566` and Lean 4.36.0. The symbolic run used Python 3.9.6 with SymPy 1.14.0. Specify `OBELISK` if using another compatible checkout.

~~~sh
python3 -W error check.py
HERE="$PWD"
OBELISK="${OBELISK:-../chatgpt-intake}"
(
  cd "$OBELISK" || exit 1
  for name in Loop Source Screen Radial
  do
    lake env lean -DwarningAsError=true "$HERE/$name.lean" || exit 1
  done
)
~~~

To rebuild [Gravity.html](Gravity.html) from the six Markdown files run `python3 build.py` with Markdown 3.9 and latex2mathml 3.78.1.

