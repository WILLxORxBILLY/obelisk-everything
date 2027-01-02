# The exact price of preserving a local charge comparison

Use the 28 labels and 28 bases of [Orbit](Orbit.md). Each label occurs three times. There are 84 incidences. The receiver gets a label and may also get a message depending **only on the basis**, common to all three outputs. Require the three returned unit vectors to be orthogonal and to sum to a single shared t independent of the basis. This preserves exactly the local Gram data, with no requirements on pairs that never co-occur. Equivalently, the within-frame charge map extends linearly to an isometry in each frame agreeing on the total. This is a relaxed local compiler. It need not implement gln gates or other flag pairings.

**Theorem.** The smallest fixed-length message is one bit. Against a baseline of one vector per label, at least three bases must contain corrections and at least **four individual incidences** must change. One deterministic table attains all three minima simultaneously. The lower bounds on bases and entries hold even for an unrestricted context message and unlimited Hilbert dimension.

### Lower bounds

Zero bits are excluded by the Coxeter incidence inverse. Write v for the baseline and S for the rows with changes. Put $d_j=(Mv)_j-t$, zero outside S. From the inverse,
$$v_i=t/3+\tfrac12\sum_{j\in S} A_{ij}d_j-\tfrac16\sum_{j\in S}d_j.$$
Equal binary patterns on S thus force equal baseline vectors. In any untouched row the three patterns partition S since $MA=J+2I$ (also follows from the inverse and M's row sums). For zero or one changed row two patterns are empty. For two rows a label has both pattern bits set, since every two A columns intersect. This last finite fact has a short independent check in [repair.py](repair.py), testing the stronger collision statement on all 407 choices of up to two rows. To see the intersection directly, the parity tests for two bases are $f(s_j)=1$ and $g_j(x)=1$, where $s_j,g_j$ are the sums of the vectors and duals. Each pair of equations leaves at least two solutions. The x solutions span a space of dimension at least two, as do the f solutions. They cannot annihilate one another in dimension three. Choose a pair with $f(x)=1$. The resulting label lies in three rows, at least one untouched. Its two neighbors there have empty patterns, impossible. Three changed bases are necessary.

Suppose just three entries change. Each changed row now contains a single correction. We first check whether every baseline vector is also an actual output. If all three changes are at the same label, choose the baseline there to equal any one of the outputs. This leaves at most two changed rows, already excluded. Otherwise every baseline occurs unchanged somewhere. Thus both old and new vectors at a change are unit vectors pairing to one with t, at distance at most $2\sqrt{2/3}$ by subtracting $t/3$. This bounds each $\|d_j\|$.

In an untouched row two patterns at Hamming distance at most one would give vectors at distance at most $\sqrt{2/3}$, whereas orthogonal units have distance $\sqrt2$. Three parts partitioning three bits must therefore all be singletons (an empty part would force both others to have size at least two). Consequently there are three possible untouched vectors $u_1,u_2,u_3$, one for each singleton, forming one orthonormal triple. They satisfy
$$d_i-d_j=2(u_i-u_j),\qquad \sum_{i<j}\|d_i-d_j\|^2=24.$$
But the sum equals $3\sum_i\|d_i\|^2-\|\sum_i d_i\|^2\le24$. Equality forces each squared norm to be $8/3$.

Now in a changed row, all three patterns include its own bit, and each other bit appears once. Some label must have more than one bit. Every such label occurs only in changed rows, hence in all three. There can be at most one such label, since two labeled columns of a basis determine the third (intersect the two kernels to get the last line and use duality). Hence the other two patterns in that row are identical singletons. The one changed entry must separate these equal vectors. Its replacement must be orthogonal to the old vector, which is still present at the other entry. This gives $\|d_j\|^2=2$, a contradiction.

### Attaining all bounds

Use zero-based lexicographic order in [incidence.py](incidence.py). Digits 0,1,2 name three standard unit vectors. Take t to be their sum. The initial table is

~~~text
0 2 2 0 1 2 1 0 1 1 1 1 0 1 1 0 1 2 2 1 2 2 2 2 0 0 0 0
~~~

Send tag 1 on bases 0,1,17,25, zero otherwise. The following overrides fire only on the indicated tag.

| Label | Tag | From | To | Actual basis |
|---:|---:|---:|---:|---:|
|12|1|0|2|0|
|2|1|2|0|1|
|4|0|1|0|16|
|13|0|1|2|16|

The remaining 80 entries agree with the baseline. [repair.py](repair.py) enumerates the triples and verifies every result. Four tag-one bases and three corrected bases are different counts. No claim is made about minimizing the frequency of ones. The number of labels needing context is also at least four for binary tags, since each takes at most two values on three occurrences and a majority baseline would otherwise need at most three corrections.

### Executable and physical bill

A direct packed ROM can store a 28-bit encoder and 28 × 2 × 2 = 112 decoder bits. The decoder uses one five-bit label and the tag for each lookup. One basis costs one tag transmission and three lookups yielding three two-bit indices, in addition to providing the label indices. This is one sufficient table budget, excluding addressing circuitry, the three unit directions and preparation. The 28-bit encoder presumes an available basis index. If the tag has to be acquired, its value is not supplied by a label in isolation. The three frames containing label 4 are a witness. Without any basis contact the one-bit protocol is unavailable. Sending the tag also relaxes strict equality of shared vectors across frames. If that equality is mandatory, no repair is possible.

[Repair.obl](Repair.obl) checks the finite table in the native reader, using change for conjunction and other for exclusive-or to choose the correction with the appropriate polarity. For each output bit, covers fails on the label alone and succeeds with the tag. Force checks zero residual over all 84 inputs. The label lookup columns are supplied by the generator. This realizes the December 21 continuation test on the specified records. It neither senses a basis nor authenticates a physical source. The search that found the table is unnecessary for replay.
