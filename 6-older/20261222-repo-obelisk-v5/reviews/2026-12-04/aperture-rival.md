# A homogeneous flat profile matches the calibrated mask reading

Allow the flat profiles' common angular shape to have a second slope. The medium stays homogeneous. The new shape matches the cone's rim-to-center ratio with a common receiver gain and preserves the earlier fitted two-mode dynamics. This closes the “sufficiently free profile shapes” case posed for this particular scalar in the [original mask experiment](aperture.md).

Let $R$ be the exact cone ratio of area averages. On the entire original pad $|v|\le a=1/1024$, choose the even angular shape $f(v)=1-m|v|$ with

$$m=(1-R)/(b-Rh/2).$$

The mean flat center and rim shapes are $1-mh/2$ and $1-mb$, respectively, so their ratio is exactly $R$. This is an existence argument that does not require rounding the cone quadrature. In the developed cone coordinates on the positive rim, $t=v/(R_0+l)>0$ and $\arctan t\ge t/(1+t^2)$ imply $|x|>v/2$. This gives a strict upper bound for the cone ratio below one. Combined with the previous lower bound it implies $0<m<35$ in the chosen length units.

At $a$ the shape has height $k=1-ma>0$. Extend linearly to zero across an additional width $w$, then set it to zero. This continuous trial profile has a square-integrable weak derivative. Its angular stiffness divided by squared norm is

$$E(w)=\frac{m^2a+k^2/w}{a-ma^2+m^2a^3/3+k^2w/3}.$$

The numerator decreases and the denominator increases for $w>0$. Uniform rational bounds in the checker give $E(1/1000)>393201$ and $E(1/32)<393157$ for every allowed $m$. Hence exactly one $w$ in that interval attains the deformed flat fixture's certified angular energy. Both ends fit inside the local chart. At illustrative energy 393170 the solution has $m\approx16.01093$ and $w\approx0.001650$. [Exact bounds and numerical illustration](aperture_rival.py)

**What is preserved.** Both flat modes use the same angular shape. Its squared norm divides out in every normalized Gram and meridional stiffness entry. Its derivative enters the angular stiffness only through $E(w)$. The new profile therefore preserves the Gram and full projected generator. Each original surface patch still sees its original row direction, multiplied by a positive factor. A fixed gain per original pad absorbs this for every two-mode pulse, delay and read. The two new masks use one relative calibration and match their ratio exactly. The rival fits that ratio even when the relative gain is known.

An absolute cross-calibration between the original whole pad and the central submask would add another constraint. This construction does not prove that that observable, all spatial masks, or a wider-band field can be matched. It also uses freedom to prepare a new homogeneous-medium profile. An independently imposed and verified preparation could remove that freedom. The original setpoint question now turns on **which profile the cell can prepare or calibrate independently of its readings**. Varying the waveform with the same two matched modes cannot resolve it.
