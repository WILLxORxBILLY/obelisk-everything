# 10A · Exact joint capacity and construction

[Report 10](REPORT-10.md) · [Lean scope](lean/README.md) · [Implementation](src/codec.rs) · [Source receipts](peers/manifest.tsv)

## 1. Two experiments on the same calls

Fix even rank $d>0$, $q=2^d$, and the full separated nonzero binary profile bank. Pair adjacent coordinates from bit zero. On a hit $B(y,a)=1$, the action is $y\gets y+a$. All nonzero actor values are offered. A spelling is effective if at least one nonzero initial profile survives every letter. Keep the entire ordered binary parse, with identifiable leaves, and require a proper join to return a single reusable value. Split takes that value alone under the specified contract. It must restore the actual **ordered pair of operand values**, recursively. The physical identities of two equal instances are outside this value contract.

* **Spelling or unpointed mode** retains the word and tree. Two nonempty chunks join exactly when the concatenation is effective and fits the horizon. This composes their partial maps on the nonempty domain of the composition. The two operands need not share an arbitrary representative used to code their words.
* **Pointed mode** retains the actual initial profile too. Two nonempty chunks join exactly when the left endpoint equals the right start and the length fits. An actual starting value enters with each loaded operand. No starting value enters split. The entire intermediate trajectory is then determined.

An empty load may be read but is never an operand of a join. Count one in spelling mode and $q-1$ in pointed mode. Unit joins with recursive restoration and unbounded zero-size insertions would force unboundedly many distinct trees already at length one. Order is fixed by left and right sockets. Anonymous means that the inverse gets no names, operand copies, lengths, cuts or event identifiers.

**All** positive ordered binary shapes occur over each legal spelling. Choose a successful path once for this proof. Every contiguous subpath succeeds from the profile where it begins. Every ordered subtree covers a contiguous segment. Its children therefore meet in pointed mode, and the corresponding composition is nonempty in spelling mode. Induction on the tree proves attainability. This argument concerns guarded calls. It does not convert a generated profile into a named line endpoint.

## 2. Sharp population counts

Let $C_0=1$ and $C_k=\sum_{i=0}^{k-1}C_i C_{k-1-i}$. Thus there are $C_{n-1}$ ordered shapes on $n$ positive leaves. For each spelling and initial datum, two shapes that differ have different ordered decompositions somewhere. If their parent codes coincide, the split function returns the same pair, then the same descendants, until either a leaf must split or two different leaves coincide. Both violate the contract. This also distinguishes different spellings and, when required, different actual starts. Conversely one code per such tree suffices by structural decoding. These are the anonymous specializations of [Observer 24](peers/B24) and [Origin 21](peers/O21).

For spelling mode let $F(k,r)$ count exact-length continuations from a prefix of actor span rank $r$. As proved in [09A](../blueprint-joint/PROOF.md), the possible current targets are given by the values of a functional on this span. At positive rank the last actor is a hit, so exactly half the span hits. Every outside actor extends the functional consistently. At the root there are no inside choices. Hence

$$
F(0,r)=1,\qquad
F(k+1,r)=\lfloor 2^r/2\rfloor F(k,r)+(q-2^r)F(k,r+1),
$$

with the outside term omitted at full rank. In pointed mode every nonzero target permits exactly $q/2$ actors and every hit has a nonzero successor. The two simultaneous minima through horizon $H$ are

$$
U=1+\sum_{n=1}^H F(n,0)C_{n-1},\qquad
P=(q-1)\left(1+\sum_{n=1}^H(q/2)^n C_{n-1}\right).
$$

For the exact state upper bound, concatenate length blocks and within each take the spelling ordinal times the shape count plus the shape ordinal. In pointed mode take the mixed radix ordinal of the start and hit choices. In spelling mode rank each successive actor in the moving basis of 09A with strides $F(k,r)$ and $F(k,r+1)$ at $k$ remaining letters. The first class has unchanged rank and the second increases rank. Subtract the first class's count if appropriate and divide by the chosen stride to invert. Decode the two operands, perform the lawful join and re-encode. Reverse by decoding the shape, partitioning the word and re-encoding the two children. This dense version is a mathematical algorithm. The emitted native version uses a sparse address with the **same minimum fixed bit width here** and exactly one valid address per attainable state.

| Rank and horizon | Spelling and shape $U$ | With actual start $P$ | Bits for $U,P$ |
|---|---:|---:|---:|
| 4 through 8 | 109,127,971,201 | 112,286,101,575 | 37, 37 |
| 6 through 3 | 496,315 | 4,195,359 | 19, 23 |
| 6 through 7 | 225,975,987,912,592 | 288,606,634,640,415 | 48, 49 |
| 6 through 10 | 337,591,329,071,490,261,685 | 348,069,662,054,218,204,191 | **69, 69** |

The ten-leaf layers alone have 334,581,392,706,120,117,558 and 344,869,896,865,336,786,944 elements. Each already exceeds $2^{68}$. Including all smaller lengths still leaves each below $2^{69}$. At fixed word and shape the number of possible starts is $2^{d-r}$ for a nonempty word of rank $r$. These counts concern distinguishable values, independent of weighting, parity aggregation or a choice rule.

The input `mode` is one public bit selecting a contract. Neither contract needs history of it when fixed. A store whose records must **individually** disclose which of the two types they have needs distinguishable states for the disjoint union. Its size $U+P=685{,}660{,}991{,}125{,}708{,}465{,}876$ exceeds $2^{69}$, so the tagged union needs exactly 70 bits. A public batch contract and a per-record type are different resources.

## 3. The native 69 wires

The low six bits encode a profile. The next 50 hold ten successive five-bit hit digits, with unused slots zero. The high thirteen are the tree tag. In pointed mode the profile is the stipulated start. In spelling mode it is a **computed** canonical seed. The six internal bits are charged in either mode. At the empty load the spelling seed is zero and the pointed start is nonzero. Zero as a load command's actor field is merely the empty constructor encoding. There is no call by a zero actor.

### 3.1 A shape includes its length

Let $D_0=D_1=1$, $D_n=C_{n-1}$ for $n\ge2$ and $b_n=\sum_{i<n}D_i$. Shape $n$ has tags from $b_n$ through $b_{n+1}-1$. Thus zero is the empty load, one is the leaf and the largest valid tag is 6,918. For children of sizes $i,j>0$, $n=i+j\le10$, tags $s,t$, the new tag is

$$
b_n+\sum_{k=1}^{i-1} D_kD_{n-k}+(s-b_i)D_j+(t-b_j).
$$

These sizes partition the positive forks at each $n$. After subtracting the first two terms, Euclidean division by $D_j$ recovers the two local ranks, then adding their bases recovers the tags. The [shape circuit](src/shape.rs) specializes 45 **size pairs**, with no directory of individual trees, incoming operands, words or effects. Thresholds depend only on public sizes. A 13-step binary divider suffices. At each step the trial remainder is bounded by the processed dividend prefix. All successful partial products in the forward sum are bounded by the parent tag.

### 3.2 A five-bit digit is a live actor

If $y$ is nonzero, permute adjacent bits to form $y^*$. Drop the lowest coordinate where $y^*$ is one from the actor. The other five bits determine the omitted bit by the hit equation $y^*\cdot a=1$. In either direction the next target is $y+a$, necessarily nonzero. Induction gives a bijection at fixed nonzero start between legal actor paths of length $n$ and $32^n$ digit strings. Different starts give different digit charts, including for the same word.

### 3.3 The solver supplies no historical starting witness

The [codec](src/codec.rs) maintains a center $y$ and six free columns, initially zero and the identity columns respectively. The current possible targets are $y+\operatorname{span}(F)$. At a live letter $a$ choose the lowest free slot $v$ with $B(v,a)=1$, if present.

* If the center misses and there is no pivot, refuse. With no pivot and a hit the entire affine set hits.
* With a pivot, add it to the center if necessary to obtain a hit. Replace each column $f$ by $f+B(f,a)v$. This sends the pivot column to zero and spans precisely the kernel of the comparison within the old free space. The projection kills the pivot direction and fixes every vector already in the kernel.
* Translate the accepted center by $a$. Accumulate the displacement $d$ by XOR. The omitted zero slots do nothing.

This is exact affine intersection and translation, including infeasibility. The first hit excludes the zero start. At the end $y+d$ is a surviving start, recomputed from the word alone. In fact it is the least unsigned survivor. In the preimage coordinate $y+d$, all still-free indices remain zero. Each live free column at index $j$ is the unit at $j$ plus lower eliminated coordinates. This holds initially, and the lowest pivot can update only columns above itself. No nonempty sum of the remaining columns can lower the representative, since its largest selected index switches from zero to one. Determinism and feasibility alone suffice for invertibility.

On input the decoder rejects an unoccupied shape, unused high digits, impossible start and, in spelling mode, any seed other than the canonical one. Thus the sparse layout has no accepted aliases. The [literal-start tests](tests/records.rs) independently enumerate survivors rather than using this recurrence.

### 3.4 Join and anonymous split

Join validates the two packets, requires nonempty children, checks the sum of their lengths, reconstructs both words and shifts the second by the first length. In spelling mode the solver checks the concatenation. In pointed mode the circuit checks the actual intermediate value as well. It ranks the new tree and encodes all digits from the proper seed. Comparing spelling seeds at the junction would incorrectly reject legal words.

Split validates the sole packet, requires a fork, obtains the two original shapes by division, and partitions the decoded word using their internally recovered lengths. In pointed mode the right start is the left start plus the left displacement. In spelling mode **each child is solved afresh**. For example, the canonical start of actor 1 alone is 2. Two consecutive such calls have intermediate value 3. Reusing 3 as the second spelling seed would produce the wrong packet. It is exactly the correct pointed seed when the original initial value was 2.

The shape inverse restores the same shapes and the digit inverse restores the same actors. The start computation above restores the same start fields, so the two bit strings agree in full. Conversely every accepted fork splits to two compatible values which rejoin to the original fork. A leaf or empty rejects split. Invalid data taps are ignored after a refusal.

### 3.5 Growth and uniformity

The sparse construction extends to $d,H$ with $d+(d-1)H+O(H)$ persistent bits. The shape tag width is $O(H)$ since $C_k\le4^k$. The count sequence and size offsets require $O(H^2)$ operations on $O(H)$-bit numbers, polynomial even with schoolbook multiplication. Comparing and selecting all shape coefficients costs $O(H^3)$ gates, with quadratic bit multiplication and division. The full decoder and encoder each take $O(Hd)$ gates for digit pivots and translations. The affine scan takes $O(Hd^2)$ gates and the variable-length splice $O(H^2d)$. Thus $O(H^3+Hd^2+H^2d)$ Boolean gates suffice. This counts the actual horizon, with no expansion in $2^d$ or the number of trees. The straight-line Rust generator instantiates six and ten.

For general parameters the sparse width may exceed the exact bit optimum. The dense construction in §2 also has polynomial size. There are $O(Hd)$ suffix counts and all joint counts have $O(Hd+d+H)$ bits. A fixed pass over all candidate lengths and ranks can multiplex the right counts. Each of $H$ positions uses the polynomial moving-frame circuit of 09A and integer division, shifts and addition. The tree and spelling ordinal pair can be packed and unpacked with ordinary bounded multiplication and division. This gives the exact bit optimum for the family at a higher construction cost. Only the concrete 69-bit layout was emitted here.
