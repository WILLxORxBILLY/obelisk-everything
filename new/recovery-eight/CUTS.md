# What every exact twelve-contact controller must retain

This argument uses the [eleven-call error theorem](../haar-gap/README.md), independently of the two-label calculation. Work on the Bell-input cat preparation induced by a putative deterministic exact comparison, including final corrections. Unroll the finite classical tree and refine all discarded flags by free measurements. Define
$$\delta=1/7421703487488.$$

## A simultaneous condition on complete paths

For each raw node v define $w(v)$ as the **unconditional contribution** to mean infidelity from its subtree when just that call is replaced by two free sharp occupation measurements. Keep the occupations, feed their XOR to the old continuation, ignore the fine result and do nothing to memory at that call. Use the Haar and initial memory conventions of the eleven-call theorem. Complete the tree on previously impossible outcomes within the deadline. If a node is absent on all physical devices its weight is zero. In general $w(v)$ is at most the original probability of reaching v.

**Theorem.** There is a submeasure of the original Haar-averaged path law, of mass at least $\delta$, supported on full twelve-call paths, whose mass through every raw node v is at most $w(v)$. In particular a positive measure of runs reaches twelve, encountering a positive deletion defect at **every** call. The witnesses of a defect may continue differently from the selected path.

To prove it, select any antichain of raw nodes meeting every full-length path once. On each run reaching a selected node replace that contact as above. This is causal because the node is identified before measurement. Branches first made possible by the replacement still fit the budget. Every run now costs at most eleven. Exactness of the original on untouched paths and disjointness give
$$\sum_{v\ \mathrm{selected}}w(v)\ge\delta.$$
In particular a different policy for selecting the omitted call can be used after every free history.

Compute the least cost to cover the full-length paths below a node. At a twelfth raw node the cost is its weight. At an earlier raw node take the minimum of its weight and the sum over child costs. At a free vertex sum the child costs, and at an early termination take zero. The recursion enumerates precisely those covers, so the root admits at least $\delta$. Push that amount downward, dividing among children up to their costs. Every twelfth-node allocation fits inside its genuine prefix probability. Extend proportionally by the original conditional law. This proves domination on the full tree. The same proof works for any permitted local zero-contact replacement chosen separately at each node, and even with the infimum of these weights by finite approximation.

## A polynomial obstruction for each of those nodes

Write b for the fine amplitude array of any forbidden refined output coordinate of a fixed report r. Let
$$D_{j,h}(b)=\sum_{a:a_j=h} b_a\ M_{r_{12},a_{12}}\cdots\widehat{M_{r_j,h}}\cdots M_{r_1,a_1}.$$
The hat removes one matrix. The deletion weight at v is exactly the sum over its descendant forbidden coordinates and h of the Haar averages of $\|D_{j,h}(b)\|_F^2/2$, with j the depth in raw calls. The free fine measurement makes h a genuine orthogonal flag. Thus at each node carrying positive flow **some** descendant has a nonzero deletion polynomial.

On the same descendant, for every sector s and h,
$$\sum_{i:r_i=s}D_{i,h}(b)=0.$$
Indeed the original polynomial vanishes identically, so substitute $M_{s,h}+zI$ and extract degree one. More generally the sum over all subsets of a fixed positive size of occurrences of that letter, deleting those factors, vanishes. Consequently a nonzero witness needs at least one other occurrence in that sector compensating it on the same refined coordinate. For a sector occurring twice the contributions are exact negatives. Summing squared norms yields a positive semidefinite Gram matrix of the deletions for each sector with the all-ones vector in its kernel. This rules out using a lone occurrence on every continuation to support a positive node. It does not force all twelve witnesses onto one terminal transcript.

## Applying the prefix exclusion without matching a schedule

For any reached refined prefix expand its actual visible and memory amplitude in a fixed visible basis. A common right factor generically invertible on memory can always be removed in testing suffix identities. If the resulting input is the [trace family](README.md) up to the stated free equivalences, it needs nine further calls. More generally let $F_i$ be its memory coordinates in that basis and $G_i$ those of the desired trace family in the same visible space. A sufficient transfer condition for a remaining cap k is, separately for each suffix report s,
$$\ker_{\mathbb C}\big[ X_{s_k,t_k}\cdots X_{s_1,t_1} F_i\big]_{i,t}
\ \subseteq\
\ker_{\mathbb C}\big[ X_{s_k,t_k}\cdots X_{s_1,t_1} G_i\big]_{i,t}.$$
Columns are formal matrix polynomials. This is ordinary row inclusion after coefficient expansion with the order reversed on row spaces. Any suffix forbidden coordinate gives the same scalar vector for the two inputs. Hence exactness transfers to G. For $k\le8$ this is impossible. The test includes arbitrary presentations of the input, regardless of what operations, hidden correlations or classical records produced it. A parallel transfer to a fixed freely preparable paired state is already impossible at $k\le11$ by phase lift.

The flow condition and the transfer obstruction hold on unrestricted controllers. Neither proves that all controllers satisfy the *premise* of the transfer at some cut. A test for one report integer, one decoder grammar or one sign budget cannot supply that quantifier.

## Where the two 1948 identities can pay

[deletion.py](deletion.py) expands all monomials of both [signed cosets](../phase-orbits/README.md#3-why-report-1948-survives), using all matrix entries. It independently deletes each slot and groups by the deleted phase letter. The transformation from the two fine deletions in a sector to the two phase deletions is invertible, since the variables undergo an invertible change and the missing-slot coefficients transform by the two-by-two Hadamard matrix up to scale. Thus vanishing of the pair is invariant.

Number the calls chronologically from 1. For each coset the only nonzero individual deletions are **2, 3, 4, 8, 9, 10**. In each group the derivative sum vanishes. In particular neither identity, nor their span, can supply the last-contact deletion required by a positive-flow node. Any tree using only those forbidden identities and zeros would fail even if its sign decoding and branch weights were changed. This test concerns the entire forbidden-coordinate span. Additional sibling identities can supply other witnesses.

[Flow.lean](Flow.lean) verifies the routing recursion on binary refinements in integer units. For finite rational capacities clear denominators. The argument by splitting up to child costs also works directly for real weights. The Lean proof does not include the physical deletion argument.
