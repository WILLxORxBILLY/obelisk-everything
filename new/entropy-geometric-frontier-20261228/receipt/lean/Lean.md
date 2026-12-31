# Finite transcript theorems in Lean

[Report 29](../README.md) · [Source](Budget.lean) · [Replay](replay.sh) · [Checked transcript](lean.log)

## The operational obstruction

Suppose $S$ refines $R$. On a finite attained support with target $Y$, **every positive probability law** gives zero extra squared loss when $S$ is replaced by $R$ exactly when
$$
R(i)=R(j),\quad S(i)\ne S(j)\quad\Longrightarrow\quad Y(i)=Y(j).
$$
This is `all_probabilities`. Equivalently each genuinely merged cell is pure for the target. To see necessity, double one positive atom from unit weights and normalize. Its fine sibling cell keeps its prediction. If both predictions must always agree with their common coarse prediction, the coarse prediction cannot move. Hence the doubled atom already has the coarse mean. Exchange the two atoms to finish. The proof uses `bump`, `all_weights` and `normalize`. At a *fixed* law, `universal` proves the complementary statement. Losslessness for every binary target forces the two records to give identical partitions.

These statements concern specified record maps on a common support. For an experiment with constrained randomization, independently perturbing individual complete paths may violate the contract. The universal criterion applies when the tested family ranges over all positive laws on that support. The fixed-law theorems below require no such freedom.

## Two budgets

`predict` is the weighted fibre average, `same` means constant on attained fibres and `finer R S` says that $S$ determines $R$. For a fixed positive law and a fixed target, `projection` proves the full weighted Pythagorean identity. `refine_one` and `no_gain` identify the decrease in residual variance and its exact zero set. With $J=(R,S)$, `stage` gives
$$
 U_R+G(S,J)=U_S+G(R,J),\qquad G(R,J)=E[(m_J-m_R)^2].
$$
`adaptive` sums this equality over an arbitrary finite sequence of retained records. `adaptive_full` gives the nested case.

For $Y^2=1$, `chain`, `info_stage` and `info_adaptive` give the matching identities with conditional binary entropy and expected posterior-to-prior binary KL divergence in nats. Divide both sides by $\log 2$ for bits. `upper` and `supported` justify support at deterministic boundary cells, including Mathlib's total logarithm convention. `tangent` proves strict positivity away from agreement. `info_nonneg` and `chain_zero` show that the two gains vanish together for each refinement. With forgetting, opposite gains may cancel.

## Geometry and scope

`compressed` computes $PT(I-P)TP$ directly on every retained coefficient for signed multiplication $T$ and fibre averaging $P$. The multiplier is $1-m^2$. With normalized weights, `defect` averages it and `radius` proves $r^2+E[(m-EY)^2]=1$ for $r^2=(EY)^2+U$. The entropy maxima in the closure separate exactly. `g_max` gives axial balance, `apex` gives spectral balance with complete recovery and `circle` gives the conditional maximum precisely at $EY=0$, $r^2=1$.

All record maps may depend on the whole attained world, including earlier private randomness. Finite sequences use a common finite code type, available by tagging outputs and padding stopped paths. Applying these identities to a causal protocol requires the specified observations and their joint law. The formalization supplies no admissibility, scheduler, independence, packet enumeration or physical access theorem.

## Replay

Use Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` with built dependencies and Lean 4.36.0. From this directory run

```bash
set -o pipefail
MATHLIB=/path/to/mathlib4 ./replay.sh | diff -u lean.log -
```

The script compiles in a temporary directory with implicit variables disabled and warnings fatal. The transcript includes the source hash and axiom dependencies for all 40 theorems.
