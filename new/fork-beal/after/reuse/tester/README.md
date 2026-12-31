# Same-resident returns can still lose reuse

[Report 17](../REPORT.md) · [Native positive fixture](Positive.obl) · [Eight-column control](Eight.obl) · [Proof tests](Counter.obl) · [Data](audit.json) · [Run log](audit.log)

## 1. A common positive bank, different next answers

Use [Dynamics §§2–3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Action.md) with its rank-six binary pairing $B$ given by rows $36,20,11,4,2,1$. Keep the public axes E. The original U consists of $14,13,11,7,16,32$. Test two **redundant** lists in the same ambient coordinates.

| List | Installed columns | Joint answer | Repeated answer |
|---|---|---:|---:|
| [U](../native/Echo6.obl) | 14, 13, 11, 7, 16, 32 | 12 | 12 |
| [D](Eight.obl) | 4, 8, 13, 14, 44, 35, 47, 16 | 12 | 0 |
| [H](Positive.obl) | 47, 31, 14, 13, 7, 52, 4, 59 | 12 | 60 |

The input launches are 16 and 32. Under $L=B$ these are normalized words 2 and 1. Each computation uses the same literal actor on the outgoing and returning turn of each unresolved lane. For the repeated measurement, relaunch $L^{-1}12=60$ with 16. All three lists have distinct odd columns and $FF^t=I_6$, where $F$ is the column matrix. This follows directly by XORing the columns hitting each coordinate. It is checked by [audit.py](audit.py) and by executing the aggregate on all six public axes. Their four [all-hit challenges](../native/ROUTING.md) give identical raw replies $30,46,59,3$. The rank-six routing theorem assumes six independent first visits. The new eight-visit examples have extra columns and make **no** routing errors.

The stronger instance H generates precisely the same 36 profiles as E and U by positive production alone. [Positive.obl](Positive.obl) executes the two derivations from E and H, then tests each generated list on six separating axes. The full addition chains and bank are in [audit.json](audit.json) under positive.proof. Every step has $B(x,y)=1$ and adjoins $x+y$. The script also checks every final contact for closure. The launches 16 and 32 are common ambient profiles available by production. They need not be distinguished elementary pins of H. The control D includes 44 and 35, outside that common bank. Its role is a direct realization of the simple defect mask 3 under explicit extra resident declarations.

**Why the same actor does not suffice.** With an even number of lanes the [three-turn correction](../native/README.md) works by summation with no independence assumption. In normalized coordinates write $A=F^t$. Then $x*y=F(Ax\odot Ay)$, and every input squares to itself since $FA=I$. The unit is the all-ones word because each column is odd. On a single lane, selecting twice is idempotent. Between calls the selected vector $s=Ax\odot Ay$ is compressed to $Fs$, then lifted to $AFs$. The exact difference in the final answer is $F(Ax\odot (I+AF)s)$. In H the four common hits for 2 and 1 are $47,31,7,59$ and their XOR is 12. For 2 and 12 only $7,59$ remain. Their XOR is 60. Thus the additional assumption of a basis in the mathematical route compiler bears real weight. Preserving the full original eight lane bits would change the experiment.

The orthogonal matrix with columns $62,61,47,31,59,55$ maps D to H in displayed order. Consequently their normalized products are conjugate, with the same uniform two-leg failure rate. This matrix is used for the proof in coefficient space. The closure calculation for H is separate, performed with the original fixed physical pairing. The masks are 3 and 731 in [the report convention](../acquire.py), verified by the ten distinct triples omitting the last axis. Symmetry, calibration and the unit then determine the remaining entries by [Aperture §3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Aperture.md).

Each program has 15 declared Ports, 225 header entries, 360 turns, 272 other operations and one covers check. The six raw aggregate calls use 48 turns. Four challenges and two joint calls use $6\cdot8\cdot6=288$ turns including undo. The remaining 24 turns implement the public corrections and inverse. Each of the 48 through-signals is checked after reversal. D uses 13 vector comparisons. H adds 58 produces and 12 vector comparisons on 36 entries. These are syntax counts before evaluator replay. The supplied model defines the installation, including the extra wires. No physical connection or activation is inferred. Positivity establishes the stated bank property only.

## 2. Independent full-cube native arithmetic

[batch.py](batch.py) compiles the disclosed symmetric cubic using the existing bit-vector words other and change. The initial product is the coordinate AND. For each selected quotient triple $(i,j,k)$ use $a_i=x_i+x_{r-1}, b_i=y_i+y_{r-1}$. Toggle coordinate $k$ and the anchor by $a_i b_j+a_j b_i$, with all three cyclic choices of output coordinate. This is the contraction of the determinant against the third leg. Run the same computation again with the first answer in place of $y$. The equality control uses XOR differences and OR via $a+b+ab$. Positive controls use the E product and the U product by conjugating AND with complement-four. These are algebraic simulations. Rank five is never used as a nondegenerate alternating physical installation.

| Rank, mask | Ordered pairs | Failing first legs | Failures per such leg | Total failed | Failed despite matching U initially |
|---|---:|---:|---:|---:|---:|
| 5, 3 | 1,024 | 18 | 24 | 432 | 48 |
| 6, 3 | 4,096 | 36 | 48 | 1,728 | 192 |
| 6, 72 | 4,096 | 36 | 48 | 1,728 | 192 |

All three rates are $27/64$. Mask 72 exchanges axes 0 with 2 and 1 with 3 in mask 3. The complete acceptance grids agree after that permutation. Both true controls pass everywhere. Each grid in the source data indexes ordered pairs by row $x$, column $y$, one marking a failure. Rank five uses 63 vector changes and 145 vector XORs. Rank six uses 70 and 161. Multiply by the number of pairs for scalar gate counts including both positive controls, common subexpressions shared. The exact census is exponential. It does not implement random sampling or prove the general rejection lower bound.

## 3. Replay and proof limits

Use [the report environment](../README.md).

~~~sh
set -eo pipefail
python3 -IB audit.py "$BIN" | diff -u audit.log -
python3 -IB verify.py "$BIN" --kernel "$KERNEL" | diff -u verify.log -
~~~

The harness regenerates the full-cube sources, executes the pinned evaluator and compares all words and flags to independent contractions from [acquire.py](../acquire.py). The eight-row [Counter](Counter.obl) uses rank six mask 3. In [the data](audit.json) each small row contains $x,y$, then the first and repeated answers for mask 3, U, E. At $(2,1)$ the first product agrees with U and the repeat fails. At $(2,2)$ both agree. Force is free for failure on that attained first-agreement fibre.

[Verification log](verify.log) · [Native data](Counter.json) · [Original Lean export](Counter.raw.lean) · [Isolated export](Counter.cert.lean) · [Axiom reports](Counter.lean.log). All nine judgments were reversed individually with the intended failure. The isolated Lean run omits the unused StandardComplexity import. StandardReplay also checks the intact export. These proofs check symmetry and diagonal of the primitive model and the nine evaluated finite judgments. The full cubes, positive chains and through-signals are checked by native execution and independent arithmetic. There is no Lean proof of the whole interpreter or physical provenance here.
