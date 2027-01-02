# The price of linear storage

## One formal task, two record classes

Fix the return problem at 85 with even length $m\ge2$, and a clock that separates the hit histories. Count retained information at this cut with the endpoint, mode, clock and length supplied to the decoder. The record must determine the future row of the specified terminal view. [Clock](CLOCK.md) shows these rows are distinct on all legal returns.

* With arbitrary encoding, exactly $N_m=(A^m)_{85,85}$ labels suffice by indexing. Here $A$ is the hit adjacency on four-subsets. The minimum fixed binary width is $\lceil\log_2 N_m\rceil$.
* If the retained bits are affine functions of the incoming three-bit hit labels, the minimum is exactly $3(m-1)$, even with an arbitrary nonlinear decoder. Any smaller linear map has a kernel on the even-total subspace, and the certified difference theorem gives a legal collision. Keeping the first $m-1$ labels suffices because the last is their XOR. The price is independent of which injective three-bit labeling is used consistently throughout the word.
* For $m=18$ the respective widths are **38 and 51 bits**. The measured attribute is the same. This does not compare processor time, total chip area or transient storage. It excludes silently supplying address side information or multiple codes per step.

## A uniform finite-size gap

Let $\lambda_i=2\cos(i\pi/9)$ for $1\le i\le8$ and $\rho=\sum_{i=1}^4\lambda_i$. Put $\eta=\rho-2\lambda_4$. Then for all positive even $m$,

$$\frac{\rho^m}{8}\le N_m\le \frac{\rho^m}{8}+\frac78\eta^m.$$

**Proof.** This is a real matrix calculation on already counted histories. The one-particle path has the orthonormal sine modes $\sqrt{2/9}\sin(ij\pi/9)$ by the elementary sine recurrence and finite sum. In the fourth exterior power, apply the adjacency to one factor at a time and sum. A hop onto an occupied site vanishes and a legal nearest-neighbor hop crosses no spectator, hence its sign is positive. The matrix in increasing subset order is precisely $A$. The eigenvalues are the four-mode sums. The largest is $\rho$, the smallest $-\rho$ and the remaining absolute values are at most $\eta$, by replacing the smallest occupied positive mode by the first negative one or reflecting the spectrum.

At the alternating root the top eigenvector has squared coordinate $1/16$. Indeed projecting the four positive one-particle modes to odd sites gives Gram matrix $I/2$, since alternating site signs take each positive mode to its orthogonal negative partner. Squaring the four-row minor gives its Gram determinant. The negative extremum contributes equally. The remaining squared coordinates sum to $7/8$ by orthonormality. Even powers give the claimed bounds.

In particular the logarithmic error in replacing $\log_2 N_m$ by $m\log_2\rho-3$ lies between zero and $\log_2(1+7(\eta/\rho)^m)$. The linear excess per hit converges to $3-\log_2\rho$, approximately **0.7494111254 bits per hit**. The total excess is between $m(3-\log_2\rho)-1-\log_2(1+7(\eta/\rho)^m)$ and $m(3-\log_2\rho)$ after rounding. This is a count-based rate without a probability law.

## Actual implementation accounts

An end-relative view need not entail rerunning the tape. For period $P$, maintain an array $Y_r$ for the parity contribution of the current prefix with phase shift $r$. For the next displacement $h$ from $x$ update simultaneously

$$Y'_r=Y_{r+1\bmod P}+D(x,h)+s_r\cdot C(h).$$

This follows by aging all previous events one tick. A circular offset implements rotation. Keep a global baseline parity and the three code bits as updates to just the exceptional cells. For the three-pulse construction, one direct implementation uses $P$ cell bits, one parity bit, $\lceil\log_2 P\rceil$ offset bits, current grade, input and control registers. It performs one rotation of the offset, one baseline XOR and three addressed cell XORs, plus calculation of the increment and code, address arithmetic, memory reads and writes. Output uses the selected cell and parity. The schedule is fixed. No old operand bank is queried. The construction is a witness of sufficiency, without a claim to minimize working space.

With both grade and displacement already represented in gate coordinates, computing $D$ directly takes four binary products and three XORs. The three joint code bits on a displacement can be computed with three products in the first basis (one shared) and two in the second, plus linear recoding and XORs. Precomputed tables trade that work for preparation and addressing, including the input decoding. The four-product lower bound is for **one static panel evaluation**. Re-evaluating old and intermediate products literally for the first-argument view uses two products per gate per event, plus operand formation, XOR reductions, scheduling and trace handling. The native terminal experiment supplies precomputed pin columns, counts all these evaluations and explicitly separates their preparation in [native.py](native.py). It has 210 columns, 18 steps, four gates and two evaluations per gate, or 30,240 scalar product evaluations before any sharing. Full end-to-end costs also include source generation, accepted hits, initial grade preparation, comparison, copying, clocks and any subsequent decoding. No empirical performance ratio is claimed.

## Dimensional and measure ledger

| Quantity | Unit and meaning | Further premise for physical use |
|---|---|---|
| Product count | Binary gates in an F9 DAG | Architecture, routing, switching and calibration |
| Phase parity | Element of the binary field, no magnitude | A visible attribution rule |
| Clock period | Integer in accepted updates | Mapping of ticks to elapsed time |
| $N_m$ and its logarithm | Cardinality and fixed-source storage scale in bits | A distribution for Shannon entropy, a state for von Neumann entropy |
| Linear excess | Bits per accepted hit in the stated coding class | A real device and its resource model |
| Signed algebra | Central two-element extension of the grade bank | A representation and a physical identification of its observables |

The sine diagonalization supplies no primitive spatial metric. The alternating root weight is an algebraic coefficient of a counting operator. Reusing it as a vacuum probability requires the separate assumptions of [III](../selection/VACUUM.md). The [continuum ledger](../LEDGERS.md) and [integer response analysis](../service/RESPONSE.md) retain their hypotheses. None of these bit counts is an area derivative, a temperature, a joule or a selected state.
