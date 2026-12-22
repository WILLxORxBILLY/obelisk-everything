# What remains when every question must be usable?

**Initial review at 20:49 Chicago, 12 December 2026.** In [the acquisition thread](codex://threads/01a2673d-bbc7-7640-b742-a53d189e8783), line 9743 requests a minimum usable strength. Lines 9855, 9995 and 10114 are progress reports. The [working study](../inputs/strength/Spread.md) requires the product of two separated readers’ signs to have mean $\beta_t\chi_t(x+y)$ on every input pair for every nonzero mask on every row. A floor $b$ guarantees single-question correctness $(1+b)/2$ or better. The 95% target concerns a decision over many rows.

* **No perfect masks required.** Four qubits per station and a separable source give total strength at most 15 across 255 masks. Thus $b\le 1/17$. Uniformly mixing 17 commuting Pauli classes of 15 nonidentity masks attains $1/17$. A conjugate product eigenstate gives unit response within the selected class and zero elsewhere. The fixed readers need no retained class label. See Spread.md 17–55.
* **Seven independent perfect masks.** The draft [Span.md](../inputs/strength/Span.md) 5–36 gives minimum source Schmidt number $8(1+\lceil b\rceil)$ at the same widths. Any positive outside floor raises eight to sixteen. The exact span already consumes 127 units, so cap eight leaves no room. The exclusion of caps nine through fifteen depends on the [Schmidt multiplicity argument](../inputs/strength/Block.md), which groups positive probabilities in multiples of eight. The entropy minimum approaches three bits continuously as $b$ decreases to zero. A rank jump need not be an entropy jump. For cap eight, $0<b\le1/3$, the draft brackets the optimal largest deficit on the seven by $b/7$ and $2b/7$. I checked the stated upper construction on all 255 masks at $b=1/3,1/7,1/11,1/257$.
* **Public schedule.** At $b=1/3$ and conditional question probability cap $1/63+1/1378$, [Schedule.md](../inputs/strength/Schedule.md) 3–54 reports minimum total bills $14R_0$ classical bit uses or separable qubit uses, and $8R_0$ unrestricted qubit uses, $R_0=175927$. I independently checked its rational two-budget exclusion at this floor for all 42 and 12 respective narrower splits. The source and public clock are free. The exclusion relies on the earlier random-exposure bound. More trials cannot reduce that bill under the stated model.

## The exact residual identity

In the separate [delayed readout proof](../input/Readout/Witness.lean) let $i=(j,a)$ index branches, $\sum_i E_i^\dagger E_i=I$, and $H_j$ be self-adjoint contractions. For a self-adjoint isometry $P$ set $T=\sum_i E_i^\dagger H_jE_i$ and $D_i=H_jE_i-E_iP$. Expanding squared norms gives

$$
\sum_i\left(\|D_iv\|^2+\|E_iv\|^2-\|H_jE_iv\|^2\right)
=2\operatorname{Re}\langle Pv,(P-T)v\rangle.
$$

If absolute mean error is at most $\epsilon$ on **every unit vector**, self-adjointness gives $\|T-P\|\le\epsilon$. Thus $\sum_i\|D_iv\|^2\le2\epsilon\|v\|^2$, the quantitative content of **DelayedProbe.residuals**. For two branches $i,k$ sharing the flag, $[P,E_i^\dagger E_k]=E_i^\dagger D_k-D_i^\dagger E_k$, so the commutator norm is at most $2\sqrt{2\epsilon}$. This last step is a written deduction.

For a classical input pair one can apply the same expansion on its purified stored state with scalar target $\chi_t(x+y)$, averaging over fresh coins. The squared residual is then at most $2(1-\beta_t)$. This controls the tested states. Extending it to arbitrary coherent inputs requires the stronger premise above. A branch of probability $\epsilon/2$ answering with $-P$ while the rest use $P$ meets the uniform error bound yet fails maximally when conditioned on that branch. Exact block packing therefore cannot simply be carried over to nonzero error.

## After the cutoff

At 20:49:59 the same thread's line 10215 added a progress report. Its [new check log](../inputs/strength/Check.log) reports enumeration of all 65,535 nonempty subsets of the 16-dimensional construction and all 255 masks at the tested imperfect-demand endpoints. The earlier Schedule.log covers 784 storage splits across 23 intervals. These finite checks support the constructions. The multiplicity and entropy arguments remain written proofs. Strength.lean appeared at 20:49:05, outside the freeze. No final answer had appeared by 20:50:09.

**Later artifact check.** At 20:56 Chicago the [complete source package](../inputs/strength/README.md) had a 94-file manifest. All entries passed the digest check. The [replay](../records/strength.log) includes the revised Check.py, and the [independent argument](Bridge.md) proves the 1/17 result in the stated model. The source now includes a [subfield construction](../inputs/strength/Tower.md). The [change of basis](../tower/README.md) compares it to this volume label by label. The original session counts below the 20:36 cutoff are unchanged.
