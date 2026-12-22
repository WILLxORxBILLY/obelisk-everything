# C-038 The envelope as a field of nested loops: pulsation, regime shifts, asymmetry

```text
id: C-038
status: open
aliases: [pulsating-envelope, supersupercycle, asymmetric-equilibrium]
claim-map: []
lean: []
assumptions: [C-036; C-037; TC-016 state; TC-018 transition-law scope; S46 moments in order; S50 state space from configuration, drawing rule open]
```

Filed by Hermes, #obelisk-theory, session 20261016_075811_556571f8, 2026-10-19.

## Will's words

Will, 1561946005375553637: "now we're getting somewhere. another thought i had: let's get realistic here actually. if the model were to be fully hydrated with data on literally everything, what we would see is a steady state of many cells themselves looping through mini cycles and super cycles and even super cycles of mini cycles and minicycles of supercycles. you'd see basically a pulsating envelope that is in some sort of equillibrium until it's very evidently not and then disorder happens and the statespace gets rearranged and then the new supersupercycle begins. it's loops all the way down. what we're really talking about here is the envelope itself being something resembling idk fourier or navier stokes. and of course there would be certain systems in an equillibrium state of pretty radical asymmetry about the cone but those are still equillibriums just ~unstable ones that are more vulnerable than symmetric ones to succumbing to disorder."

## Statement

1. (Definition, application form.) The departure field d(θ, h, t) over the cone is a field on a surface in time. It has a spectral description: Fourier modes m in angle (m = 0 symmetric about the axis, m ≥ 1 asymmetric), modes in height, and frequencies in time. Asymmetry index: share of departure-field power in m ≥ 1.
2. (Conjecture, nested loops.) In a fully observed system the temporal spectrum of the gap has several peaks (mini and super cycles), coupled across scales: the phase of a slow cycle modulates the amplitude of a fast one and conversely (cross-frequency coupling, Canolty and Knight 2010, doi 10.1016/j.tics.2010.09.001).
3. (Consequence for readings.) In a steady regime the change in L3 between successive comparable windows is near zero (C-036 as corrected); L3 itself need not be zero, and over windows shorter than the cycles it oscillates. The reading depends on the window relative to the cycle periods, so windows are declared against the spectrum.
4. (Conjecture, regime shift.) The pulsating equilibrium ends in a disordered interval in which contents appear and cease and the configuration is rearranged; L3 is large and signed across it, and changes little between comparable windows within the new cycle. Before it, the gap shows the generic early-warning signs of critical transitions, rising variance and lag-1 autocorrelation (Scheffer et al. 2009, doi 10.1038/nature08227).
5. (Application choice of field equation.) The candidate field equation is of complex Ginzburg-Landau type, the standard amplitude equation for spatially extended oscillating media, which has pulsating states and transitions to disorder (Aranson and Kramer 2002, doi 10.1103/RevModPhys.74.99). Navier-Stokes is not proposed: it needs a transported, conserved momentum, which nothing in the theory supplies.
6. (Conjecture, Will's, held open with a negative first test.) Asymmetric equilibria about the cone are more vulnerable to disorder than symmetric ones. Geometry alone does not give this; it needs a mechanism that links position to dynamics. In bifurcation theory the symmetric state is often the one that loses stability first, so the claim cannot hold generally.

predicts: (a) in a fully observed system the gap's temporal spectrum has multiple peaks with measurable cross-scale coupling; (b) before each rearrangement, gap variance and lag-1 autocorrelation rise; (c) across systems, the asymmetry index predicts time to disorder only where coupling weakens with departure, and not otherwise.

## First synthetic test of part 6 (exploratory, not a lab result)

Script: `~/.hermes/profiles/obelisk-theory/workspace/loops-clusters-charge/asymmetry.py` and `asym_sweep.py`; output `asymmetry_results.json`. Declared mechanism: neighbouring cells couple with K·exp(−|p_i − p_j|/0.25), p the cell's place in the 3D space, so outward departure weakens coupling. Phase noise D stands in for disturbance. Symmetric (departure 0.30 everywhere) versus asymmetric (0.30 + 0.25 cos θ), same mean departure; 5 seeds.

- K = 4: global coherence symmetric/asymmetric 0.903/0.894 (D = 0), 0.781/0.762 (D = 0.1), 0.650/0.617 (D = 0.2), 0.277/0.356 (D = 0.4).
- K = 8: 0.975/0.973, 0.923/0.919, 0.869/0.863, 0.746/0.682.
- Seed standard deviations 0.02–0.13. The asymmetric case is slightly less coherent in most cells of the sweep, but every difference is within noise and one reverses near breakdown. The far-out sector is not the first to lose lock.

Result: under this mechanism the vulnerability of asymmetric equilibria is not shown. Part 6 stays a conjecture pending a mechanism under which it would follow (for example, restoring strength that decays with departure).

## Limits

Spectral description, field equation, coupling law and windows are application choices; none is adopted. Cell identity is by label at the level of the theory since 2026-10-22 ([TC-020](../changes/TC-020-cells-are-the-fundamental-units.md), W-026: "same cell"); the application's identification method stays its choice. "Expression" and "content" above read "cell" (TC-020). Trace and latent factors act only through the transition law (TC-018). A is fixed by Will; asymmetry is about the axis and never moves A. The lab registers any hypothesis.
