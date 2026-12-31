# One apparatus for the actual questions

Use the [protected reference experiment](../10/Receipt.md) and [Entropy 34 §1–3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dbbd42c44e1473a5ab73ccc9fa09463382444841/new/entropy-geometric-frontier-20261228/reuse/Law.md#L5-L61). One matched cell has labels i with probabilities $p_i>0$. The reference is inaccessible. Only the live label interacts isometrically with a clean apparatus. Keep all registers, and test the original live-reference row $\sum_i\sqrt{p_i}|i,i\rangle$. Let F be survival probability, so leakage is $1-F$. Use a fixed preparation and allow no more source calls. Accuracy is required on every input label and every requested question at error at most e. For the numerical certificates use $e=1/5$ and uniform labels. These are supplied priors and instrument assumptions.

The two question families come from actual products in this checkpoint. First take the six perfect matchings of the complete bipartite three-by-three graph and ask the nine edge bits. Second take the six rank-five frames and ask the three chart-extension verdicts in [Glue](Glue.md). In the latter task a legal answer describes one candidate frame, including the charts it fails. A frame extending every chart does not exist.

| Maximum F | Nine edge questions | Three chart questions |
|---|---:|---:|
| One question chosen after preparation | 0.759283123602 | 0.766664406011 |
| One unrestricted simultaneous bit string | 0.725992211626 | 0.762625705724 |
| One simultaneous legal history | 0.664234472308 | 0.758413872948 |
| All bits in order with prefix-conditional accuracy | 0.458848000000 | 0.732000000000 |

The first three rows have [rational enclosures](bounds.json) of width $10^{-13}$, shown here rounded to twelve places. The last uses the formula below with arbitrary transcripts. Simultaneous histories need per-question correctness, not correctness of the entire history with probability $1-e$. An even stronger whole-name criterion would give $(\sqrt{1-e}+\sqrt{5e})^2/6$ on both families. Different optima never get multiplied.

## A finite law for any query protocol

Let $G$ be a real positive semidefinite matrix indexed by histories, with diagonal one. Maximize $p^t G p$. For every available first question q demand positive semidefinite matrices $G_{q,y}$ on its possible outcomes summing to **this same G**. Bound the sum of erroneous diagonal entries for label i by e. This gives the exact delayed optimum. For joint output use a single decomposition over the allowed strings and impose all corresponding diagonal bounds. For adaptive sequential questions, split each history-prefix matrix anew for each possible next request. For conditional accuracy bound the sum on the error children by e times the parent diagonal entry. Zero-mass prefixes need no special treatment. This gives a finite semidefinite program for any bounded decision tree, including a pair of requests chosen online.

**Converse in both directions.** Keep the correct-return component for each label in one common summand. Move each wrong live component to a private orthogonal summand indexed by input and returned label, and repeat the original measurement strategy on each summand. The new unit reply vectors have the same statistics and at least the old survival by orthogonality. They can be appended while keeping the live label unchanged. Taking Gram matrices before and after each instrument yields the constraints, taking real parts if necessary. Conversely factor each matrix into vectors. For a given request the map from parent vectors to the direct sum of their child vectors preserves the Gram matrix. It therefore extends to an isometry after adding workspace. Register the sector and continue in it. No common measurement across alternative requests is required unless explicitly imposed. This realizes the optimum without rereading the source. The rank of G is the dimension of the span needed for that pure preparation. The result leaves the price of workspace and reset outside the objective.

In particular any family of measurements obtained by classical postprocessing of one parent measurement would give a simultaneous string. Draw every requested answer conditional on the parent outcome. The strict delayed advantage over **arbitrary strings** therefore certifies incompatibility at the optimum even allowing invalid simultaneous words.

## The sequential check

If each bit is asked exactly once, with error at most e given every reached prefix and true history, two histories i,j have transcript affinity at most $\alpha^{d(i,j)}$, where $\alpha=2\sqrt{e(1-e)}$ and d is Hamming distance. At a disagreement Cauchy in the two sectors costs at most $\alpha$ by the binary angle inequality. At an agreement it costs at most one. Sum backwards on the tree. For an adaptive permutation of all questions the number of remaining disagreements is still fixed after each request on a common prefix. Hence
$$
                         F\le\sum_{ij}p_i p_j\alpha^{d(i,j)} .
$$
Appending coherent square roots of independent binary symmetric channels on the **actual answer words** attains this by a single isometry. The upper bound is a sum over pairs of histories. In contrast to the full five-bit cube of [Entropy 34, Soft §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dbbd42c44e1473a5ab73ccc9fa09463382444841/new/entropy-geometric-frontier-20261228/reuse/wedge/Soft.md#L18-L33), histories here are correlated. Each edge word has three neighbors at distance four and two at six. Each chart word has two at one, two at two and one at three. This gives the two last-row values directly.

## Sharp simultaneous bounds

For uniform histories let $p_{iy}$ now denote the channel to a legal or arbitrary word y. By sector Cauchy, using the [peer equality construction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dbbd42c44e1473a5ab73ccc9fa09463382444841/new/entropy-geometric-frontier-20261228/reuse/Law.md#L7-L18), the exact attainable survival at that channel is
$$
                 \tfrac1{36}\sum_y\left(\sum_i\sqrt{p_{iy}}\right)^2 .
$$
Within each label there are two types of questions. For edges use true and false edges. For charts each word has a unique minority bit. Use that bit and the other two. Let $c_{iy},d_{iy}$ be error fractions on those types. Both types are transitive on label-question pairs under the symmetries below. For $a,b\ge0$ choose positive weights $w_{iy}=z+a c_{iy}+b d_{iy}$. If every allowed y satisfies $\sum_i 1/w_{iy}\le6$, weighted Cauchy gives $F\le z+e(a+b)$. [Lean](Law.lean) independently checks an outward-rounded version across all 512 edge words.

For a lower bound choose a word orbit and put its squared conditional amplitudes over i proportional to $w_{iy}^{-2}$. More precisely draw y uniformly within that orbit, take the displayed normalized squares as the posterior on i and invert by Bayes. Symmetry makes i uniform and all errors within one type equal. For each orbit the survival is $(\sum_i 1/w_{iy})^2/(6\sum_i 1/w_{iy}^2)$. Mix orbits by their total probabilities. Use an orthogonal perfectly revealing branch if rounding would overspend either budget. The analogous coherent direct sum adds survivals with the branch weights.

For edges, permute even and odd matchings separately and swap the sides. Each edge names one of each. The lower construction uses a single truth word and the union of one even and one odd word, with orbit masses $7/10,3/10$. For legal answers use only the first. For charts the symmetries are permutations and global complement. Mix truth words with the two constant words. The first mass is about 0.955259, or one when legal. In [bound.py](bound.py) all constants are exact decimal rationals. The script checks every edge word and the two chart types, including the weights, mixture and slack. [fit.py](fit.py) reproduces the numerical search for useful certificates. Only the inequalities enter the proof.
