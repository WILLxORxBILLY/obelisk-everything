# 21 · Cubic moments, inverse columns and a sixteen-site packing theorem

[Atlas, 134 offline views](atlas/Cubic.html) · [Replay](Replay.md) · [Starting checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/tree/a6b90b8ccd88a65dbddfc581d110c80fc9ab1f21/new/open-exploration-20261228/finster/closure20) · [Earlier results](../README.md)

**The unrestricted crossing remains open.** W and D attain $S+(7/172)T=47/2752$, or $L=47/50$. We have no cheaper iid population and no proof that all other laws cost more. The main new results are a geometric packing theorem, a positive finite stopping test and a separate inverse test that charges angular and spectral constraints to the same population. [Report 134](pack/README.md) is the shortest route to the new stopping rule.

## What any global counterexample would have to do

Start with the [compact reduction](../consistency/charge/README.md) of the problem on probability measures of Hermitian four-by-four matrices with average trace one and at most two eigenvalues of either strict sign at each point. Let $\tau=\operatorname{tr}/4$, $\tau(z^2)=1$, $t=\tau z\ge0$ and $r_j=|\lambda_j(zw)|$, with multiplicity. The exact compact excess is
$$
 K(z,w)=.215\sum_j r_j^2-.045\left(\sum_j r_j\right)^2-.94\,t_z^2t_w^2,
 \qquad I(q)=\iint K(z,w)\,dq(z)dq(w).
$$
Negative I transfers to an actual physical saving by weighting by $t^2$, normalizing and using $z/(4t)$ at positive trace. All independent prices include the diagonal. In this normalization the uniform W and D use signed orthogonal axes or even five-sign vectors divided by $\sqrt5$ in a common Clifford star, with squared trace coordinates $1/3$ and $2/7$, respectively.

Any nonpositive compact law must spread beyond every real three-dimensional space of centered directions. Specifically the mean squared distance outside it, weighted by $1-t^2$ and renormalized, must exceed **1/110**. This is a uniform bound across spectra and correlations. It uses the independently verified 833-cell certificate in [129](iid/README.md). The trace estimate alone cannot reach dimension four by the indicated sphere methods.

For a global nonmodel minimizer, there is a further choice forced by the support. Among seventeen points separated by at least $1/4$, some two must measurably disagree with both reference geometries. Otherwise the angular second moment forces six nearly anticommuting matrices. Twenty-two short matrix products would then have Gram rank at least 19 in complex dimension 16. The sharp count is sixteen.

At the initial search level the conclusion of [134](pack/README.md) is therefore one of the following.

* **Two incompatible marks** with exact rows at the same putative minimum, and at most 24 priced sites. The permitted excess above that minimum is at most the measured Gram variance divided by 21.
* **At most sixteen groups** of diameter at most $1/2$ and at most 26 priced sites total. Only variation inside those groups pays for the excess. The factor is at most $11/80$, sharp for the abstract rounding problem. At 29 sites it falls below one tenth.

All weights in both tests are nonnegative. Increasing the allowance gives an equivalence for sign **and equality** by local coercivity. Passing any one level proves the conjecture. [135](rotate/README.md) gives an exact survivor through level 99,988. It also gives a stronger test on the full packing, with nine priced sites and seventeen common marks at level 26. The combined tests remain open.

## What the inverse adds

On a first strictly defeating list the matrix $-K^{-1}$ is entrywise nonnegative. For each of its columns [131](cone/README.md) uses the sharp cubic as linear probes over every nonpositive-price perturbation of a marked block. Eliminating this ellipsoid gives a simultaneous tail requirement with squared gain $ab+a^2/r^2$, still positive at zero self mass. [132](stop/README.md) then removes sixteen marked weights by a Schur complement. The resulting quadratic can be indefinite but is positive semidefinite on changes preserving one weighted sum. Sampling ten remaining sites gives variance factor at most $1/10$ on 26 principal sites. This version uses signed fitted coordinates and joint mean constraints. The 44-site version retains its exact per-packet equations. Neither a signed fit nor a chosen inverse coupling is a cheaper iid law.

Two numerical traps are resolved exactly. The earlier pivot rule accepts altered demicube weights through level 270. An intermediate sparse-ball rule accepts different altered weights through level 258. Both excesses are positive. The newest two-branch test rejects every such candidate confined to one reference support. A separate **seven-pair** obstruction passes all conditional cubics in the specified angular relaxation. A sharp quartic with constant $11/240$ detects it. These contrasts concern realizability of measured data, without a claim about how events occur.

| Report | Result | Static plate |
|---|---|---|
| [127](round/README.md) | Sharp covariance control in all directions for one random sparse law | [138](atlas/138-round.png) |
| [128](moment/README.md) | Split-aware cubic and exact fifteen-slot extension of the earlier angle witness | [139](atlas/139-split.png) |
| [129](iid/README.md) | Uniform three-space exclusion, four-versus-five angular obstruction | [140](atlas/140-rank.png) |
| [130](dual/README.md) | Seven cuts, a sharp quartic and the first singular contact window | [141](atlas/141-quartic.png) |
| [131](cone/README.md) | Cubic tests on all marked perturbations of the inverse | [142](atlas/142-cone.png) |
| [132](stop/README.md) | Signed Schur reduction and a last-row correction | [143](atlas/143-stop.png) |
| [133](cells/README.md) | Sharp measured variation bound for positive samples | [144](atlas/144-groups.png) |
| [134](pack/README.md) | Robust Clifford packing and the positive stopping rule | [145](atlas/145-pack.png) |
| [135](rotate/README.md) | A rotated demicube passes the two rows at positive price. Retaining all seventeen marks excludes this support | [146](atlas/146-turn.png) |

The [earlier upper interval and budget results](../closure20/README.md) are unchanged. The comparison algebra supplies the Clifford geometry. The Hermitian representation, price, independent sampling law and constraints remain explicit inputs. The [native records](../closure20/Ledger.md) do not implement a real-valued anticommutator measurement or supply a physical sampler.
