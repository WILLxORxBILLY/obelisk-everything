# Plates 229–233

Open [Population.html](Population.html) offline. Select a chapter and use the slider and reset control. Drag the contact diagram or use arrow keys for rotations.

* [229](229.png) plots W and D in an auxiliary projection. Contacts are determined before projection using the five coordinates in [data.json](data.json).
* [230](230.png) uses the displayed thresholds from [197](../../../recovery29/dual/Cone.md), [202](../../floor/README.md) and [198](../../stationary/README.md), in increasing order. With d = (R−1)/(R+1), x = p/(R+1), y = n/(R−1), α = y/x, solving 1+4α+(1+x²)α² = T(1+d²α²) for the nonnegative α gives each contour. This panel omits diagonal adjustments.
* [231](231.png) shows the [199](../../counter/README.md) payment with the [201](../README.md) angular debit, in moment coordinates. The shaded area is sufficient. It is not a realizability characterization.
* [232](232.png) compares [200](../../operator/README.md) with floating root samples and the relaxed price of that same law. The analytic bound and relaxation are displayed rounded. The true prices here are numerical illustrations only.
* [233](233.png) gives the exact balanced occupation formula of [201](../README.md) for the full range of the bit slider. The supplied encoder has a native control at five bits.

Run `./verify.sh` with Python, NumPy, Playwright and system Chromium. This replays every slider setting at two widths, keyboard rotation, page errors, network isolation and pixel hashes in the generation environment. Different browser, font or numerical library versions can affect byte replay. The shell derives from [the previous atlas](../../../recovery29/atlas/). Proof checks run separately in the reports. The unrestricted crossing remains open.
