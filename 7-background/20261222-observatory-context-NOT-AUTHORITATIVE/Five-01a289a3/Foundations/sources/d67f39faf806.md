# What feedback saves under irreversible observation

17 December 2026 · [Three-control calculation](README.md) · [Sequential checker](scaling.py) · [Interleaved checker](interleave.py)

The [future encounter study](../future-encounter/README.md) separates pairwise distinguishability from a common decoder. The [transport study](../transport-cost/README.md) concerns records that can answer future experiments. Here the observer must actually learn such a record, paying for each identical preparation consumed. The [v7 audit](../../obelisk-v7/research/v7/convergence/audit/README.md) supplies the three-dimensional example conditional on the chosen class. The [restored-field countermodel](../../obelisk-v7/research/v7/topological-twist/README.md) explains why the readout assumption matters.

## Experiment

An unknown binary subspace W of V = F₂ᵈ is the same on each preparation. All starts are possible. The only controls are the d basis vectors. After installing the subset S, read the exact bit

    f_W(S) = [W + span(S) = V].

A run permits only additions, including a possible initial read before any addition. A fixed design preselects the chains of subsets. An adaptive observer may use all previous answers. Cost counts fresh preparations, with free classical computation and answer storage. The goal is exact identification in the worst case. We do not posit cloning a quantum state. Extension to d beyond three is a mathematical model, without an assumed physical anomaly in each dimension.

## Fixed designs require exactly the middle binomial coefficient

Every proper subset S is indispensable. Put T equal to its nonempty complement. Write D = W perpendicular under the coordinate dot product. The answer is no precisely when D contains a nonzero vector supported in the uninstalled coordinates. Compare D₀ = span(S) and D₁ = span(S) plus the sum of the vectors in T. If the uninstalled set meets S, both answer no. If disjoint from S, only the entire T can separate them. Thus the unique separating test installs exactly S. Orthogonal complementation makes both candidates legitimate starts.

Consequently all 2ᵈ−1 proper subsets are required. They suffice by the reconstruction below. An increasing run visits at most one subset at each size. The middle layer gives the lower bound C(d, floor(d/2)). To attain it, partition subsets into symmetric chains. From an old chain A_k through A_{n−k}, append A_{n−k} with the new element, then form a second chain from A_k through A_{n−k−1} each with the new element, dropping empty chains. Starting with the empty set, this partitions every dimension, with each chain crossing the middle exactly once. Omit the constant full-set test. Assume d ≥ 1.

The chain construction is classical. See the [symmetric chain literature](https://www.sciencedirect.com/science/article/pii/S0097316501931978). The distinctive step here is proving every proper query essential for this family of readouts.

## Feedback reduces the upper bound to quadratic

In V/W the question is whether the selected columns span. Start with all columns and try deleting each once. Keep the deletion whenever the answer remains yes. This uses at most d tests on separate fresh starts and leaves a basis B of size r. A previously necessary column cannot become redundant as more columns disappear.

For each column x outside B and b in B, ask whether replacing b by x still spans. This gives precisely the b coefficient of x because the field is binary. Thus the observer knows x plus its basis expansion as an element of W. These d−r relations are independent by their distinct outside coordinates, and so recover W. This is ordinary binary basis exchange. It needs at most d + r(d−r) preparations, hence at most d + floor(d²/4). Deletion describes the observer's calculation between runs. No installed control is physically removed.

For a lower bound take all graphs of linear maps from a floor(d/2)-space into a complementary space. These give 2^floor(d²/4) different starts. One preparation can report only the first rank at which it completes, including rank zero. Even with interleaving, recording this rank per preparation reconstructs the transcript by replaying the deterministic policy. Fill unqueried ranks along a chosen refinement of any jumps and extend unused runs to full rank. Each query is yes exactly when its rank reaches that run's threshold. Thus m preparations yield at most (d+1)^m transcripts. Together with the [zero-versus-line argument](README.md),

    max(d, ceil(floor(d²/4) / log₂(d+1))) ≤ m ≤ d + floor(d²/4).

The asymptotic gap is logarithmic. These are bounds on runs, not claims about the cost of storing the answer.

## The first strict separation

| d | Starts | Fixed runs | Optimal adaptive runs |
|---|---:|---:|---:|
| 1 | 2 | 1 | 1 |
| 2 | 5 | 2 | 2 |
| 3 | 16 | 3 | 3 |
| 4 | 67 | 6 | 5 |
| 5 | 374 | 10 | open here |

Run python3 scaling.py and python3 interleave.py. The first generates every subspace by adding each possible vector, checks reconstruction and indispensable queries through d = 5, then minimizes sequential runs through d = 4. Any sequential run may be refined to a full permutation because extra answers can be ignored and the only branch before success is no. Every permutation partitions candidates by first success. A strategy succeeds if some partition has all children solvable with one fewer run.

The second checker permits arbitrary pauses. The state consists of the candidate mask and the multiset of installed subsets on unfinished preparations. Pick any preparation and any superset of its current controls. A yes ends that preparation since all later answers there are yes. A no updates only that subset. Both branches must be solvable. Constant queries can be skipped since later queries may jump directly to any superset. Every retained split reduces the candidate count. This gives an exhaustive finite decision procedure. At d = 4 it rules out four preparations even with pauses. Five already suffice sequentially.

These are written arguments with finite Python checks. Literature priority, a Lean proof, an internal source of fresh preparations, and physical access to the bit remain open. A zero twist with only the nontriviality readout would return a constant answer. No number of resets would recover W in that model.
