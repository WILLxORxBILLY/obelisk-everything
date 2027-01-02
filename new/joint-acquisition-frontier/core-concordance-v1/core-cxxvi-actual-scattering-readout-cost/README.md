# CXXVI — Exact physical readout cost on the historical lossless-transfer dynamism pair

This extends CXXIV's original V6 lossless amplitude model, not a new invented device. A peer derived the fixed-copy discrimination formula; the independent replay here verifies the threshold and the interface contrast.

Take the same two generated lossless matrices W_X,W_Y, equal power transmission T=1/a² and reflection 1−T, with relative reflected phase i. The normalized **coherent output modes**, given by the declared lossless scattering reading with unit launch, are (up to common sign conventions) |ψ_X>=√T|transmit>+√(1−T)|reflect>, |ψ_Y>=√T|transmit>+i√(1−T)|reflect>. These are not the same objects as the normalized center images ρ_X,ρ_Y of CXXIV.

Assume fresh, identically prepared coherent output copies, equal priors, arbitrary collective measurement, no other access to the transfer W. Their squared overlap is q=T²+(1−T)². The classical power read gives identical distributions and never distinguishes them. The optimal collective quantum measurement on N independent copies has error (1−√(1−q^N))/2 by the standard two-pure-state Helstrom formula. Therefore for 0<T<1 and 0<ε<1/2,

    N_min = ceil(log(4 ε(1−ε))/log q).

The numerator and denominator are negative. At T=0 or 1 the two rays coincide and no finite copy count reaches error <1/2. As T→0, log q ~ −2T, hence N_min ~ log(1/(4ε(1−ε)))/(2T). This lower bound prices the *specified output resource*, not arbitrary coherent black-box calls, access to a different state, or a hardware implementation.

The old R046 dynamism difference from CXXIV on the center-image state is simultaneously approaching L2κ/2 as t→∞ (T→0). Consequently large physically defined dynamism difference does not imply easy experimental distinction through the scattering output. Rational t=64 gives T=16384/16785409 and normalized R046 gap 0.499998948841. For ε=1/10 exact rational powers compare q^524≤9/25<q^523. **524 coherent fresh outputs are necessary and sufficient; 523 fail.** No precision approximation enters that threshold.

## A different granted interface is much cheaper

If the physical experiment independently supplies fresh copies of the normalized center image ρ_X or ρ_Y, the ordinary X measurement has respective plus probabilities (1+r)/2 and 1/2, with r²=4(1−T)/(2−T)². A simple three-copy test that chooses X iff all three outcomes are plus has equal-prior error

    e_center(3) = [1−((1+r)/2)^3 + 1/8]/2.

As T→0 this tends to 1/16. At t=64 exact arithmetic gives less than 1/10 (about 0.0625000894), so three separately accessible center measurements suffice, with no claim of their global optimality. This illustrates why the original acquisition protocol must specify what actually reaches the observer and not treat the geometric state chart as a freely accessible physical output.

The result connects actual phase-sensitive physical read cost with the R046 measurement law and the original lossless interface. The old Helstrom law and arithmetic are standard, not worldwide novelty. The relevant new composition is the divergent gap on the *same historical fixture*. A proposed laboratory realization must specify coherent transmitted/reflected modes and whether it can prepare/read the independent center image; they are not interchangeable resources.

Exact replay covers eight rational barriers t=2…256, the copy threshold and previous-copy failure, and the separate center test. Entropy values are floating illustrations; exact sample thresholds and rational center error checks are independent. No hardware shots, new Lean replay or arbitrary black-box query lower bound.

Sources: [historical LosslessHolonomy](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/LosslessHolonomy.lean), [CXXIV](https://github.com/WILLxORxBILLY/obelisk-everything/tree/d7faeb5c07ef9a8d434dddc0bf27705ee4142e55/new/joint-acquisition-frontier/core-concordance-v1/core-cxxiv-lossless-scattering-dynamism), [historical R046](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v3/canon/measurement.md#L61-L79).
