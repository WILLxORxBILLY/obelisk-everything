# Two lights that agree five ways

Consider the white of sea foam in Lucretius. A contemporary experimenter can improve on the eye. Collect the light, count photons, and measure the energy too. Does that uniquely specify what reached the instrument?

**No, even for six possible spectral lines.** The following calculation uses published colour-matching data. Its equality is exact in the stated discrete model. It is a proposed source design, with no claim that the two lights have been built.

## The instrument

Use the [CIE 1931 two-degree standard observer, CIE 018:2019 Table 6](https://cie.co.at/datatable/cie-1931-colour-matching-functions-2-degree-observer), at six tabulated wavelengths. View the sources directly under identical geometric conditions. Model each as ideal narrow lines with nonnegative radiant energies $p_i$ over a fixed collection interval. Take the nominal nanometre labels as vacuum wavelengths for the photon calculation. This convention ignores dispersion in air. Let the instrument report five linear sums. The column for line $i$ is

$$
v_i=(1,\lambda_i,\bar x_i,\bar y_i,\bar z_i)^T.
$$

Row one gives total energy. Row two, after multiplication by $10^{-9}/(h_{\rm P}c)$ for joules and nanometres, gives mean photon number because one photon costs $h_{\rm P}c/\lambda$. The last three rows give the standard tristimulus values up to common scaling. These readings describe averages. They do not describe fluctuations, timing, phase, polarization or every human observer.

| Nominal wavelength | Source A, % of energy | Source B, % of energy |
|---|---:|---:|
| 420 nm | 0 | 28.48151 |
| 460 nm | 1.25377 | 0 |
| 500 nm | 63.20037 | 0 |
| 540 nm | 0 | 46.94850 |
| 580 nm | 35.54586 | 0 |
| 630 nm | 0 | 24.56999 |

The two sources have **disjoint spectral support**. The first two raw sums are 1 and 527.93518123 for both. The final three are $(0.33244951,0.51413845,0.19341945)$. Displayed values are rounded. A narrow additional channel admitting 500 nm but none of the other five lines passes 63.20% of A and none of B. A single extra channel resolves this pair. In fact the first five rows have rank five, and this new row makes the six-line measurement invertible.

## Proof and replay

Form the $5\times6$ matrix $V$ from the columns. The signed minors $d_i=(-1)^i\det V_{\widehat i}$ satisfy $Vd=0$ by expansion of a determinant with a repeated row. Here all six minors are nonzero, as checked with rational arithmetic. The first row forces the positive and negative parts to have the same sum. Normalize each part to unit energy. These are A and B. Since $d$ spans the kernel and its 500 nm coordinate is nonzero, the extra channel eliminates the kernel. The general construction still works with revised calibration rows if there is a nonzero null vector and a row of strictly positive weights. The particular numbers will change.

Even the Shannon entropy of the **energy fraction across these line bins** differs, 1.02802 versus 1.52574 bits. This is a property of a chosen histogram. Computing thermodynamic entropy would require a specified state of the optical modes. If instead one sends a fair binary message by choosing A or B, the five noiseless mean readings convey zero bits about that choice and the extra channel conveys one. The entropy of a source histogram and the information obtained about a message answer different questions.

[Exact arithmetic and six input rows](checks/spectra.py) · [Fractions and output](checks/spectra.json). The source CSV was checked against the CIE-published MD5 `17cca777db64b17170f06f67ce9d3ab7`. The script accepts the [official CSV](https://files.cie.co.at/Publications-datasets/CIE_xyz_1931_2deg.csv) for independent verification. Cite [CIE 2019, DOI 10.25039/CIE.DS.xvudnb9b](https://doi.org/10.25039/CIE.DS.xvudnb9b).

## Why colour matters to Obelisk

The standard observer above is an empirical matching convention. A second connection comes from a mathematical model of perceived colour. [Michel Berthier, §5.2 and Eq. 80](https://link.springer.com/article/10.1186/s13408-020-00092-x) treats colours as effects of a real two-level system, or rebit. He separates a magnitude from a normalized chromatic state and associates its entropy with saturation, with maximal entropy at the achromatic centre. [Berthier and Provenzi, §4.2](https://arxiv.org/pdf/2504.12304#page=12) relate an idealized measurement update to a Lorentz boost. This is explicit mathematical prior art, also credited in [Obelisk's account of its real slice](../chatgpt-intake/THEORY.md#L193). It does not establish quantum coherence in a retina.

Here is the exact translation. With $X,Z$ the two real Pauli matrices, write the [Obelisk remainder](../chatgpt-intake/core/ObeliskV6/Bridges/FormBoundary.lean) over the reals as

$$
D=\tfrac12[(1-h)I+xX+zZ],\quad r=\sqrt{x^2+z^2},\quad 0\le h\le1.
$$

Its eigenvalues are $(1-h\pm r)/2$. In the closed cone $r\le1-h$ both lie in $[0,1]$. This identifies exactly the **trace-at-most-one half** of the real effect space. Conversely any such effect gives $h=1-\operatorname{Tr}D$ and the indicated Pauli coefficients. The real extension matters because the project's rational chart also requires rational $r$. For $h<1$, the normalized chromatic coordinates are $(x,z)/(1-h)$ up to a choice of axes. Their radius $u=r/(1-h)$ reaches one on the lateral interface. At the apex $D=0$ there is no normalized colour. A strictly exterior remainder has a negative eigenvalue and cannot be an effect.

At fixed $h,u$, all directions have the same entropy
$S(D/\operatorname{Tr}D)=h_2((1+u)/2)$, where $h_2$ is binary entropy in nats. For $u>0$ the two normalized matrices $(I\pm u Z)/2$ nevertheless give probabilities $(1\pm u)/2$ for the same positive-$Z$ port. At $u=1$ they are perfectly distinguishable. **The entropy retains the radius and loses the direction.** A useful stronger relation follows by differentiation for $0<u<1$,

$$
-2\,dS/du=\ln\frac{1+u}{1-u}.
$$

This is the log-odds distance used in [Obelisk C44](../chatgpt-intake/ObeliskV6/Analysis/Information/BoostTemperature.lean), applied to the **normalized remainder**, whose radius generally differs from the original state's $r$. For a Gibbs state aligned with a physical gap $\Delta>0$, that distance is $\Delta/(k_BT)$. Scaling both $\Delta$ and $T$ equally preserves the state and its entire static readout. A transition frequency tied to the gap, a known energy gap or an independent thermometer supplies physical calibration.

The most concrete research question here concerns composition. Calibrate the observer's response to single changes of illuminant, fix the chromatic coordinate map and predict the order dependence of two successive changes on held-out matches. Compete against a separately fitted adaptation model with the same calibration budget. A fit to one disk or the existence of a Lorentz form alone cannot decide this. That experiment has yet to be run.
