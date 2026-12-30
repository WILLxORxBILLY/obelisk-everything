# Obelisk audit of the hidden origin

The [algorithm §4](../../../algorithm-20261223/ALGORITHM.md) separates the native finite judgment from the adjacent mathematics of entropy and unitary cost. The starting point is [the withdrawn argument](../attempts/Conditional-chain.md) at 51b2feffa85564ec44034646aaf38b5bb12ad358. The result concerns the edge-dependent extension. In [Weighted](Weighted.md) the noisy menu attached solely to a destination already needs no origin label.

## What is forced

[Hidden](Hidden.md) gives two matching proofs of achievability at 1.5 bits per step and a quantum converse. [Transport](Transport.md) gives the exact classical-output rate including an equality criterion. [HiddenQuantum](HiddenQuantum.md) treats arbitrary terminal state menus with a readable current vertex on a finite strongly connected control graph. The latter two proofs share a rank construction. The explicit binary permutation is independent of the general construction.

For the [native judgment](Hidden.obl), the cases $X$ in order are $(z_0,z_1,i,k)$ lexicographically, bits first and $k=0,1,2,3$. Hold time, seed bit $s=0$ and destination fixed. The record $S$ is the two output bits and the two bits of the upper slot address. It is equivalent to the full output slot on this domain. The target is the old vertex $i$. Test its sufficiency by coverage and use the zero-slot indicator for the joint Force question. Allowed repairs add a subset of the two supplied tuple coordinates, at cost one per coordinate. This is a finite sufficiency test. The operational cost in the theorem is the asymptotic log dimension of the closed machine.

The two legal cases $(0,1,0,0)$ and $(1,0,1,0)$ have output slot zero and opposite origins. Each uses a different command. Given both tuple bits the full slot determines the origin, old upper rank and branch. At fixed seed this recovers the entire previous rank. With the common destination, time and seed held fixed, identical post-update slots have identical continuations under every common legal word. The hidden distinction is unnecessary for those futures. It is indispensable to an extra origin request.

## What was supplied

The command is available to the update and to a mathematical inverse conditioned on that command. A stop receives no such command. The known vertex at the previous stop justifies orthogonality within one letter by reversal. It does not give a common inverse for a mixture of letters. Conversely the vertex remains a required read. Removing it as well defines another task. The independent uniform law witnesses the lower bound in the binary example. It puts no distributional constraint on the code.

The code uses a horizon-specific clock, seed and a fixed permutation per letter. All are included in the memory count. A pure initial state is possible by coherently superposing the plan labels and ignoring the label at the terminal channel. The exact rate claims here are for vanishing simulation error. No zero-error asymptotic statement follows from truncation.

## Minimum repair and composition

Either raw coordinate alone fails on the native table. For $z_0$ fixed at zero, $(0,1,0,2)$ and $(0,0,1,1)$ both reach slot four. For $z_1$ fixed at zero, $(0,0,0,1)$ and $(1,0,1,0)$ both reach slot zero. Thus both supplied bits are required under that repair measure. An unrestricted extra reading could simply give the origin, costing one bit on this table. Neither repair is included in the hidden task.

[Hidden.lean](Hidden.lean) proves same-letter injectivity for arbitrary natural ranks, low-slot recovery, retention of the commanded coordinate, the growth inequality, the branch and schedule recurrences, the explicit collision and the integer comparison for a strict quantum gap. Injectivity composes along every fixed legal word. The seed calculation, Chebyshev bound, entropy arguments and variational laws are written proofs.

Run **bash capacity/hidden.sh** from new/integration with Lean 4.36.0, Python 3.12 and B pointing to the pinned obelisk-lang executable built as in [replay.sh](../replay.sh). [Receipt](../logs/hidden.txt) includes source digests, axiom reports, native controls and [independent checks](hidden_check.py). All ten judgments passed, each individual reversal gave exactly one rejection and exit 2. The depth-six test uses all 299,592 nonempty words and all eight plan seeds in the ideal integer construction. It checks the output law by exact counts. Finite completion is justified analytically. Rational checks cover 18 coherent marginals in nine isometries. The log values at four crossover probabilities are floating diagnostics. No new native primitive was added.

## Related developments and remaining limits

[Remote observation 32](../pins/32.tsv) with [inventory](../pins/inventory-32.txt) includes the shared-boundary update [dc90e2a, GAPS.md](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dc90e2aefe2a94e9c931097f614b935ec4c744e2/new/blueprint-dec21/GAPS.md) on keeping stops distinct when later wiring reuses them. The collision here passes the opposite control. Once the new vertex and memory slot agree, no future legal test reopens the old branch. The result uses the declared continuation menu.

A targeted literature search located the serial encoding precedent in [Ambainis, Nayak, Ta-Shma and Vazirani](https://people.eecs.berkeley.edu/~vazirani/pubs/qc.pdf), [work on reversible transducers](https://arxiv.org/abs/1702.07157) and [Chen on symmetry and behavioral memory](https://arxiv.org/abs/2609.01451). [Douglas on closed repeated channel use](https://arxiv.org/abs/2609.18267) and [Douglas and Mghirbi on causal memory](https://finite.works/papers/memory-beyond-entropy/memory-beyond-entropy-v1.1.2.pdf) consider outputs released before later inputs. That distinction matters because the sign averaging in the quantum construction is justified only by one terminal read. I found no matching hidden-predecessor rate statement in the material checked. This is a scope comparison, with no priority claim.

The quantum optimization has no dimension bound proved here. An intrinsic equality test for noncommuting menus, comparable to the conditional independence test for classical samples, would be useful. The more general positive-kernel problem with hidden current control states remains separate.
