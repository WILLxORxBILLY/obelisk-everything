# Finite-amplitude four-mode challenge at diameter three

Compare against the [certified three-mode upper bound](../../theory/acquisition/eta3-three-mode-certificate.md), not the endpoint value 10 or a rounded three-mode optimizer. The search optimizes complex orthonormal signed ports and the levels directly. `search.py` uses constrained SLSQP with analytic derivatives; `split.py` uses a Gram–Schmidt chart started from split and perturbed ports. These are multistart heuristics, not upper bounds. The supplied three-mode seed is only a starting point.

`verify_four.py` (Python + SymPy) checks three representative saved configurations using exact rational arithmetic, independent of the search. Each JSON file specifies energies in units of `10⁻¹¹` and three Gaussian-integer vectors. The second signed port is projected off the first before normalization. The third vector gives a Rayleigh lower bound. For an upper bound on the **actual** readout of each instance, check positive definiteness of `q[(Tr X²)²+(Tr PX)²]I−4X²` by the characteristic polynomial. Thus these comparisons do not infer failure from a lower bound below the target.

| Sample | Constraints verified on the rational instance | Certified interval for this instance |
|---|---|---|
| `active.json` | all four energies separated by at least `0.15`; every `Pii≥0.001` | `(10.001128761141,10.001128761142)` |
| `strong.json` | minimum spacing `0.30`; every `Pii≥0.01` | `(9.976038119985,9.976038119986)` |
| `floating.json` | no positive lower spacing or mass constraint; rounded levels `0,0,1.50000017728,3` | see exact checker; below comparison threshold |

The last case has a repeated energy. This fact alone does **not** imply an exact three-dimensional reduction: both signed ports can use a degenerate eigenspace. It is not a candidate with four distinct occupied energies. No claim is made about an unsearched four-mode maximum.

The final logs contain 232 starts: 92 with no activity or spacing floor, 92 active, and 48 strong (78, 60, and 33 solver-reported successes respectively). The best unconstrained floating score, `10.001174053854040`, apparently exceeds the three-mode upper endpoint by about `2e−14`. The rationalized candidate's actual score was certified strictly below that endpoint. The apparent floating excess is not a certified counterexample.
