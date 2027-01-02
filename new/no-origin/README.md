# Can a comparison identify a first act?

**The original static words still admit a frozen expansion. The local turn law also admits a beginningless active chain.** Removing origin, starting charge and resident identities separates three experimentally different questions. These prices concern raw pair reads on the specified cube and neighbour answer branch.

| Question | Result |
|---|---|
| Can both views describe one table up to renaming? | [15 reads](FROZEN.md) are necessary and sufficient to rule it out. Allow passive expressions and even 56 fail. |
| Can zero or one hot hit explain the views? | [27 reads](PRICE.md) pin down the anonymous cube departure if at most one hit is possible. |
| Was that departure the first hit? | [Exactly one possible predecessor shape](ONSET.md). Native turn permits that predecessor. A ban on one local triple suffices and adds information. |
| Can a finite local law force every maximal episode to begin? | [Exactly when acyclic with no isolated context](BOUNDARY.md). Maximality itself is additional. |

[Offline interactive laboratory](Lab.html) · [Reproducible archive](Obelisk-No-Origin.zip) · [Source and research handoff](HANDOFF.md) · [Clean run](Replay.txt) · [Lean](Boundary.lean)

![The fifteen-reading bipartite and triangle test with the anonymous past replay](Preview.png)

## Remove the starting data

There is no designated starting table, starting charge, resident correspondence between observations, or performed token. We study the static algebra first. For the dynamical tests we then grant the candidate F18 single hot turn as a possible update, keep only anonymous comparison tables and permit arbitrary renaming at every cut. Even this possible-update interpretation is extra relative to static comparison. The number of positions is fixed within one test. Their labels exist only inside a local calculation. Time order is specified only for the histories under comparison.

[law.py](law.py) implements the algorithm's formulation, collision and synthesis steps. X consists of all eight local patterns on a third slot Z, recipient X and actor A. S reads the old X–Z edge, the A–Z edge and A–X contact. T reads the new comparison against Z after turn. The native [Learn.obl](data/Learn.obl) embeds these patterns in a six-port alternating form using other. For paired coordinates 01,23,45 take Z=p0, X=p2+old·p1 and A=p4+cross·p1+contact·p3. The original Rust engine computes turn and derive, refutes covers after each input deletion and confirms the contacts by force. The reversed judgements must all fail. Evaluating the returned formula gives 01010110 in binary index order, or old XOR (cross AND contact). No quadratic refinement is used.

[census.cpp](census.cpp) takes the learned truth table as input. A hot step chooses an ordered positive pair, uses the rule on every third edge and forgets all names. The acted edge is preserved by self-silence. The same hit twice undoes the step before quotienting. After quotienting, every edge still exists in both directions. Every finite anonymous path lifts by transporting the next pair to any matching representative. This requires no observed identity across steps.

## Complete finite universe

The [census](data/census.gz) is gzip text. Each row contains n, representative bit mask, orbit size, then zero-based destinations in lexicographic order of hot ordered pairs. Edge j,i with j<i occupies bit i(i−1)/2+j. Representatives are least masks under permutation. The [decoder](shape.py) checks orbit mass and symmetric support. We include the zero table as a negative control even though it fails witnessed positivity. This enlarged ambient search includes degenerate forms. It makes no claim that every table satisfies every stronger Obelisk admission.

At eight ports all 268,435,456 masks give 12,346 shapes, 345,688 ordered hits on representatives and 57 components. The original cube is located by its graph structure among all of them. Removing loops and merging parallel edges gives 215,648 directed changes. The cube lies in a component of size 1,242. It has 24 possible directed hits, **one** anonymous neighbouring shape and no self-hit. The neighbour has twelve distinct visible neighbours. Deleting the cube leaves minimum degree at least two in this component. [All sizes through eight](data/counts.json).

The representative assignment uses two bytes per mask, 512 MiB at eight, and tries every permutation of each new representative. With m=n(n−1)/2 and K shapes, a conservative time bound is O(2^m + K n! n² + K n³). The method is exponential. Its cost buys an exhaustive finite statement. A physical implementation, preparation and evidence of occurrence are outside this computation.

## Reproduce

Extract the archive with its sibling directories intact, then run the commands below from no-origin. The inner checksum file covers the engine, shared runner, Core and study. [SHA256SUMS](SHA256SUMS) additionally checks the ZIP in the repository.

```sh
sha256sum --quiet -c CONTENTS.sha256
bash replay.sh
python3 lab.py
```

See [the clean run](Replay.txt) for versions. Use Python 3.12, Lean 4.15, g++ with C++20 support, Swift 6 and Cargo with the locked dependencies available. SWIFTC may point at a configured Swift compiler. Allow memory above the 1 GiB transform array and space for an isolated build. The script builds in a fresh temporary directory and compares every evidence file and the Lean axiom log. Compression and witness order are byte-tested on this Linux toolchain.

Lab.html is self-contained. For the optional desktop and mobile check use Python Playwright with Chromium and run python3 ui_test.py on a copy because it writes Preview.png. To rebuild the unchanged archive run python3 bundle.py using the original files and Python/zlib environment. Historical links outside the bundle resolve in the repository.
