# E · Exact designs and adversarial checks

The asymptotic constants in A are not finite design prescriptions. For small instances one can certify a basis attaining the optimum **over every time** and the shortest deadline for doing so. All entries below are in physical probability units, with the original installed cuts. Initial margins are known. A design is common to all margins.

| Q | Bins | Differences | Early gap | Best gap | Earliest deadline |
|---:|---:|---:|---:|---:|---:|
| 3 | 4 | 7 | 1/48 | 1/24 | 2 |
| 3 | 5 | 35 | 1/64 | 1/64 | 3 |
| 3 | 6 | 133 | 1/192 | 1/128 | 4 |
| 3 | 7 | 406 | 5/1536 | 63/16384 | 7 |
| 3 | 8 | 1,050 | 5/4096 | 5/3072 | 6 |
| 3 | 9 | 2,394 | 35/49152 | 27/32768 | 9 |
| 3 | 10 | 4,950 | 7/24576 | 105/262144 | 10 |
| 3 | 11 | 9,471 | 7/49152 | 5929/25165824 | 12 |
| 4 | 4 | 22 | 1/64 | 1/32 | 2 |
| 4 | 5 | 176 | 1/256 | 1/256 | 3 |
| 4 | 6 | 1,048 | 1/1024 | 1/256 | 4 |
| 4 | 7 | 4,754 | 1/1024 | 5/4096 | 6 |
| 4 | 8 | 17,322 | 3/8192 | 5/4096 | 6 |

## Certificates

[Search](finite.py) enumerates multisets including repeated atoms and groups them by the two sorted endpoint lists. Each distinct signed difference up to sign is stored in [07 square coordinates](../07-walk/Acquisition.md). For every direction find whether the installed rows attain a proposed threshold, with a common integer denominator across the search. A current upper bound permits early exit once a direction reaches it. Retain a minimizing pair. Evolve its prefix directly until even the largest absolute entry anywhere in the square is no larger than the best observed diagonal entry. The substochastic update certifies the infinite tail. This one pair bounds every schedule from above.

Next find the first time each direction reaches the certified threshold. The maximum of these times and $n-2$ is a lower bound on the deadline. Select a covering subset up to that tick, check independence and extend by exact pivoting from the early basis. Verify the bound for the resulting basis. All thirteen rows of the table passed. No claim of minimum cardinality for the covering subset is needed. The [machine-readable certificates](finite.json) give every basis, cover, worst pair, last pair and tail cutoff.

At eight bins and $Q=3$ take $(t,i)=(5,2),(6,3),(5,3)$. These three taps alone reach the optimal gap. The full design has 21 independent rows. On the fibre pairing rows 0,1,2 with columns 5,6,7, none of those individual readings identifies the matching. Their joint record does. [Native trial](Cycles.obl) tests exactly that statement in all six states. Its integer input divides back by $3\cdot4^t$. [Generator](native.py) obtains it from the positive walk. This finite test supplements the all-size proofs.

## What changes at larger sizes?

At four through seven bins the worst pair returned for $Q=3$ is a corner swap with common padding. At eight through eleven it is the opposite-wall three-cycle. This observation does not prove that a particular cycle is the exact finite maximizer for every larger size. The theorem identifies its asymptotic order.

[Signal computation](signals.py) uses two separate positive integer walks in the lift. It subtracts counts before converting to floating point. For squared Hellinger distance it rationalizes the square-root differences to avoid subtracting near-equal floats. [Data](signals.json) record peak values and a subsample of adjacent tick pairs through $\lfloor n^2/2\rfloor$. The reported statistical maxima are numerical within this window.

For example at 48 bins the opposite-wall cycle has its largest cumulative gap in the window at tick 249 and cut 16, about $3.323\cdot10^{-8}$. The largest squared Hellinger distance occurs at tick 161 and cut 11, about $2.861\cdot10^{-13}$. An instrument minimizing absolute quantization error and a sampler minimizing binary testing cost need not select the same observation.

The alternating control uses rows of wall distances 3,4,5 and missing columns 1,3,4 respectively. Its smooth moment $M_{22}$ vanishes while $M_{11}=-512$. An analysis retaining only the positive spectral edge would price this pair at sixth order. The actual fourth-order signal is visible in both parity histories.

[General construction](design.py) implements D separately. On eight bins at $Q=3$ and deadline ten its simple finite grid attains $5/4096$. For these sizes the exact search improves it. Use the certified basis in the table when numerical constants matter.
