# 02 · Why the ten words, and where the conclusion stops

[Interactive atlas](atlas/Structure.html) · [Verification log](verification.log) · [Replay](Replay.md) · [Previous global theorem](../residual/README.md) · [December 21 Beal theorem](../../beal/Proof.md)

**The new structural result** is that the symmetric-square Gram constraint in dimension four is a six-vertex incidence condition in disguise. It fixes a second moment. Requiring pair contact in addition to that moment and centering selects a single signed star. There is also a new competing phase. The 16 vertices of a demicube defeat the words at the earlier proposed lower multiplier endpoint.

![Incidence and equality](atlas/01-words.png)

## Scope

Use exactly the [admissibility and action of the prior theorem](../residual/README.md#statement). W denotes the ten words, D the new demicube, P the signed Clifford projections, H all signed Pauli projections. A multiplier means minimization of $S+\kappa T$. A budget means $T\le B$. Prices in this index are physical. The proofs explicitly indicate rescalings.

The primitive binary algebra supplies at most five mutually comparing profiles and realizes five in six possible ways. Their Pauli lifts anticommute. The [repaired proof at 801e1d9](https://github.com/WILLxORxBILLY/obelisk-everything/tree/801e1d9b895eecebf33db5cee5fd781fbf7804db/new/open-exploration-20261228/finster/residual) first forces the word spectrum at equality for the supplied problem. The following theorem explains the remaining angular selection without assuming a discrete support or a preferred basis.

1. Identify each reflection with an oriented two-plane in six real dimensions. In the binary coordinate system the fifteen unsigned axes are edges. F18 actors are endpoint transpositions. They preserve the incidence comparison.
2. The centered symmetric-square Gram defect is exactly sixteen times a squared distance from a linear space of second moments. After diagonalizing the six-dimensional contraction, the moments in that space have edge masses $a_i+a_j$. They form a polytope with twelve extreme points, six stars and six complements.
3. Independent planes with zero mean squared exterior product select exactly the six stars among these moments. The contact inequality prices this exterior product explicitly. The remaining sign and inner-product contacts force the uniform antipodal basis. This recovers W up to common unitary conjugation.
4. In arbitrary binary rank the same Gram matrix is the scaled negative-eigenvalue projector of the comparison graph. **Exact Beal selection fixes this entire matrix average.** The other eigenspace can change the measured action while retaining exact attainment. In dimension four the initial star has zero component in the first space. The resulting equality geometry and the selector's execution remain distinct.

These are representation and variational results. The Hilbert-space lift, signature, normalization, objective, budget and execution experiment are supplied. Nothing here derives a law of physics or adds a foundational execution rule.

## Verified inequalities and a counterexample

| Law | Physical S | Physical T | What is attained |
|---|---:|---:|---|
| W | $1/80$ | $9/80$ | Unique global bounded optimum at this budget |
| D | $5/512$ | $23/128$ | Unique optimum on the entire radius-squared $5/2$ shell through $\kappa=1/6$ |
| P | $3/160$ | $3/40$ | Global budget endpoint and a global multiplier phase |
| H | $7/240$ | $1/15$ | Global minimum size and large-multiplier optimum |

On W, $S+T/8=17/640$. [Report 13](bridge/README.md) sharpens the global certificate without changing the original verifier or a single ledger cell. With $I_W$ the unrestricted multipliers at which W is optimal,
$$
 \boxed{[1/8-2^{-39},1/8+2^{-39}]\subseteq I_W\subseteq[7/172,1/6].}
$$
W is unique up to conjugation throughout the inner interval. The proof also gives a linear penalty for the weighted spectral mass outside the contact neighborhood. The earlier stronger [contact](../interval/README.md) and [small-split](../band/README.md) results remain available under their respective hypotheses.

D has vectors $(\pm1,\ldots,\pm1)/\sqrt2$ with even sign parity in the same five generators. At $\kappa=1/36$ its objective is $17/1152$ against W's $1/64$. Thus W loses strictly, by $1/1152$. At $7/172$ both give $47/2752$. D lies outside the original budget. The global theorem at $9/80$ is unchanged.

![Costs and status](atlas/03-global.png)

| Domain | Guaranteed optimum | Limits of the conclusion |
|---|---|---|
| All admissible measures | Global W interval as above. P from $\kappa_1$ through $5/4$, H from $5/4$ | Both exact W endpoints unresolved |
| Arbitrary radii on 26 rays W and D | D from $5/124$ to $7/172$, W to $1/6$, then centered isotropic projections | Only D and W tie at their switch. W and projection laws tie at $1/6$ |
| All orientations, one common radius | W from some value strictly below $1/16$ to $1/6$ | A two-point positive-kernel proof cannot reach below $1/16$ |
| [52 fixed atoms](../residual/results/Neighbors.md) | W exactly on $[1/36,1/6]$ | The unrestricted lower endpoint is different |
| [60 signed Pauli atoms](../residual/results/Six.md) | W from zero through $1/6$ | Then P and eventually H as above |

Here $\kappa_1$ is the positive root of $44144k^2+10072k-3841$. [The lower-budget theorem](../range/README.md) gives no feasible law below $1/15$ and exact minimum $9/80-5B/4$ up to $3/40$. W wins under the inequality budget exactly at $9/80$. Green and purple markers in the budget plot indicate established global results. The feasible curves and lower bounds do not fill the open parts of that frontier.

## Reports

| Report | Content | Evidence |
|---|---|---|
| [07](planes/README.md) | Plane incidence, full moment classification and directional stability | Written proof, native comparisons, complex matrices and Lean scalars |
| [08](higher/README.md) | Exact first-variation range for all balanced probes in power-of-two dimensions, strict counterexamples in every other even dimension | Clifford decomposition, exact finite checks and Lean scalars |
| [09](transport/README.md) | Arbitrary frame couplings, two F18 modes, occupation and held signs | General proof, 60 exact primal and dual certificates, native incidence and Lean |
| [10](probes/README.md) | Demicube, 26 unbounded rays, neighboring phase | Two rational kernel certificates, 6,823 rectangles, independent replay and Lean scalars |
| [11](shell/README.md) | Second angular optimizer, obstruction to all continuous positive-semidefinite pair certificates | Harmonic argument, rational polynomials and Lean controls |
| [12](shell/Compact.md) | Strict gap between the proof threshold and actual common-shell optima | Compactness, first variation and infinitesimal Clifford rigidity, written proof |
| [13](bridge/README.md) | Which Gram observable Beal fixes, 64-fold global interval improvement, necessary split for an upper-endpoint failure | Algebraic transfer, archived stream checks and Lean controls |

## What does and does not generalize?

At maximum frame size $K=2\nu_2(d)+1$ the symmetric-square target is attainable by such a frame only for $d=2,4$. At $d=6$ a signed swap axis strictly lowers both costs at the same spectra. For irreducible $d=2^m$, the choice to hold $\kappa$ or $d\kappa$ fixed matters. At fixed $\kappa=1/8$, projection frames tie at $d=16$ and beat the word frame from $d=32$ on. The unrestricted optimum in dimension eight is unresolved. No universal optimality claim follows from maximal anticommutation.

For two pairs let h be the probability of different frames on two observations with fresh signed atoms. Relative to a common transport, the exact changes in $(S,T)$ are $h(11/400,1/20)$ at word radius and $h(1/80,-1/100)$ at projection radius. Only independent pointwise draws compute the usual action of the averaged measure. Under the original independent experiment and exact J target, $h=(5/6)(1-F_+^2)$ and the minimum excess at $\kappa=1/8$ is $1377/54080$. At higher ranks two modes suffice for the specified F18 streams. At $m=8$ the selector minimizing free bias first differs from the selector maximizing expected requests under the cap. [The general sharp support question](../../beal/Memory.md) is preserved.

![Clock comparison](atlas/05-transport.png)

Sampling at stationary attempts instead of fresh starts changes the frame distribution under the extra match-inclusive waiting protocol. If misses also preserve the sign, a second lag statistic enters. These claims require the explicit clock, sign and fresh-axis hypotheses of [Report 09](transport/README.md#4-attempt-time-occupation-and-retained-signs). They do not identify the hidden record with the enacted actor sequence.

**Open problem.** Determine whether W wins on the full space up to $1/6$ and down to $7/172$. At the upper endpoint the new moment inequality excludes all failures except a quantified region with sufficiently split spectra. At the lower crossing the harmonic obstruction rules out even unlimited degree within the specified positive pair-kernel method. The next test must use additional information about the joint support of actual measures.
