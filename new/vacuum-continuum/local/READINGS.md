# 51 necessary readings, 38 retained bits

Fix even $m\ge2$ and all $m$-hit returns to the alternating subset $O$ on an even path of $n\ge8$ sites. The terminal and start are given. Put $T=m-1$. Select **exactly $T$ independent time rows** on the internal cuts over the binary field. At each row permit any fixed menu of scalar F8 comparisons on its resulting grade. Menus can differ between rows. Known endpoint contributions can be subtracted.

The exact minimum total number of scalar answers to identify all returns in this design is

$$T\lceil\log_2(n-1)\rceil.$$

The time matrix may be any invertible one. At J8 with 18 hits the first 17 nonconstant passes of $I+L$ on the same single tape give such a matrix. **Three actual one-turn probes attain 51 answers.** This optimization does not cover adaptive sensing, extra dependent time rows with distributed measurements, or arbitrary nonlinear questions.

### Converse by legal trajectories

Write the time matrix as $U$. Target any row $s$. Set $a=U^{-1}e_s$ and extend this scalar tape with zeros at 0 and $m$. For **any** distinct edges $i,j$, choose a spare edge $k$ disjoint from both. This is always possible since at most six edges meet one of the two selected edges.

Start two paths at $O$. Whenever $a$ toggles, the first path hits $i$ and the other hits $j$. Whenever it stays the same both hit $k$. Each path uses only two disjoint alternating pairs, so these are legal hits even if $i$ and $j$ share an endpoint. There are an even number of toggles and an even number of stays. Both paths return to $O$. Their difference at cut $t$ is $a_t(H_i+H_j)$. Thus all rows except $s$ coincide and the difference at $s$ is exactly $H_i+H_j$.

Consequently the probes assigned to **each row separately** must give mutually different binary labels to all $n-1$ edges. Two bits at even one row fail at J8 irrespective of the number used elsewhere. The construction works for every row and edge pair. It converts a nullspace calculation into legal dynamics.

### Matching construction

The path displacements $H_i$ are linearly independent by stripping the first vertex successively. Assign distinct codes of length $\lceil\log_2(n-1)\rceil$ to them, extend each coordinate linearly to all grades and represent it by $B(v,-)$ using nondegeneracy. Use the same probes on each row. Invert $U$ separately in each bit channel. Consecutive XORs of the resulting labels including the given endpoint labels identify every hit. A zero edge code is legal because a hit is guaranteed. Allowing copies or refusals changes the problem.

At J8 a single comparator $B(e_1,-)$ suffices with a selectable native pre-turn. The following masks are decimal. The interpreter uses bank coordinates and the proof uses the positive frame.

| Actor in bank | Turned probe in bank | Probe in positive frame |
|---:|---:|---:|
| 5 | 4 | 5 |
| 63 | 62 | 17 |
| 197 | 196 | 118 |

Indeed $B(e_1,\tau_a x)=B(\tau_a e_1,x)$. The three bits, least significant first, label edges 1 through 7 by **7, 1, 5, 6, 2, 0, 4**. The [native program](data/Edges.obl) uses actual productions, turns and comparisons and proves recovery of the edge index. [Audit](audit.py) finds 576 separating unordered triples among the 56 turned probes with both actor and target of charge one. It tests all 357 row–edge-pair attacks and emits [one pair per answer](report.json) for which that one bit is the sole difference. It reconstructs every path of those pairs using binary Pascal inversion. The visual atlas animates the pairs.

### Matched accounts

The [time theorem](TIME.md) counts 207,251,920,759 distinguishable returns. This costs 38 fixed bits by indexing with the endpoints and length given. The 51 readings are a separate restricted sensing cost. The 17 last grades are obtained in one series of in-place passes if intermediate readings are collected. For $m=18$ the direct schedule on a supplied tape of 18 profiles uses 17 passes of 17 grade XORs, or 289 grade XORs (2,312 scalar XORs), 578 profile reads and 289 writes with slot 1 left untouched. It uses 51 direct comparisons with three prepared probes. Alternatively it needs 51 pre-turns and 51 comparisons with the original probe, preserving the unturned operand. Three prepared probes require three initial turns after actor production. A 144-bit tape, result channels, probe storage, 18 hit preparations, generation of the frame and actors, indexing, control, access, output and decoding must be accounted for separately. For instance direct dense inversion on 17 nonempty rows takes at most $3\cdot17\cdot16$ scalar XORs plus endpoint correction, then 18 three-bit differences and code lookup. The storage optimum alone does not implement that schedule. No throughput or energy advantage is inferred.

### One reusable history of words

There is also a direct composition with the [word theorem](THEOREM.md). Take the resulting group records $W_t$ at each cut and iterate $W'_t=W_{t-1}W_t$ with an identity boundary. If the **whole last record** can be distinguished after each pass, the nonlinear variant in [Time](TIME.md) recovers every record, because multiplication by a known right operand is injective. Conversely if the only readout is grade, this same rule projects to $I+L$ under the grade homomorphism. All signs remain invisible through every pass. Thus retaining the record through time and having access to its central sign are independent observational requirements. The 51-reading result concerns grade paths alone.
