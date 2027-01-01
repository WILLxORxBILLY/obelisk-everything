## 25.18 · The tie and its repair

![Upper-left gain versus the two other entries in the row and column.](atlas/02.png)

The endpoint control uses AABB, ABAB, ABBA, BAAB, BABA, BBAA. In the unscaled products the gains are $1,2,3,3,5,5$, and the off-diagonal sums are $4,6,6,6,6,4$. Cases 4 and 5 give the least collision. At gain 5 the inequality is Both. At gain 1 it is true. Gain 4 is infeasible. The balanced flag splits the ambiguous fibre at a cost of one extra bit on this bank. The running device need never compute it.

Python selects shortest violating factors and uses the earliest disjoint pair in enumeration order. It records 29,907 strict improvements and 1,371 earlier ties. The [previous scan](../24/sharp.py) preferred the latest preceding witness for a stored count. Both schedules cover the same 31,278 unbalanced words. The split into improving and tied first moves depends on witness selection. Lexicographic descent on ties prevents cycles in either schedule. The selected maximizers in all 119 nonempty classes pass the endpoint test.

<!-- page -->

## 25.19 · What survives an order measurement

![The attainable AB versus BA contrast and a matching control.](atlas/03.png)

In the two-state optimal family, $d=0$ removes the contrast and $d=C$ gives the maximum. The contrast can match the target even though the BA answer is then about 4.36 percentage points too small. The AB answer has the same signed error. This control separates level accuracy from the response to an order change.

A calibration of $m$ itself is necessary for a globally monotone optimum. For example a constant tail rounded to 0.55 misses the optimal guarantee by $0.071774344\ldots$ percentage points. A positive perturbation fails near zero signal. A negative perturbation fails near $C$. Both failures can occur after a long sequence of perfectly legal and visibly identical blanks.

In [Latch.obl](native/Latch.obl) the ordered cases are empty, A, B, AA, AB, BA, BB. The readiness column cannot be recovered from the frame alone. Once a blank is applied, the resulting readiness is fixed but its predecessor is free. Length and count miss the gain at cases 4 and 5. The last-letter bit repairs this finite collision. It does not solve the full prediction problem.

<!-- page -->

## 25.20 · Independent threshold checks

![The two-parameter contraction region and the common-retention section.](atlas/04.png)

The [integer grid](data/region.csv) uses $s,t=1/100,\ldots,1$ independently. The geometry tests extend beyond the target rectangle. Of 10,000 points, 4,950 pass both tests, 1,431 pass only the qubit test and 3,619 pass neither. The formulas are certified by 25.13–17. These counts are controls. Only positive gains in the stated target rectangle receive the minimax comparison.

For example, $s=7/10,t=2/5$ fails a qubit test in the raw basis. Using $h=7/10$ repairs it. The same change cannot repair $s=7/10,t=53/100$. [Five exact matrix pairs](data/choi.json) and their principal minors test feasibility independently, including a negative control for confusing a failed basis with a failed metric search. At $s=t=1/2$ there is a common realization for both devices. At $s=3/5,t=1/2$ the classical three-state condition fails while the qubit succeeds.

<!-- page -->

## 25.21 · The forward state and the output

![The same ordered law in an absorbing simplex and a qubit disk.](atlas/05.png)

For the shared half-scale example take $h=1$ in both representations. The two coordinates at any cut are the first two entries of a classical distribution or X and Z components of a Bloch vector. Each affine forecast reads the first coordinate. These are different operational descriptions agreeing on the declared queries. Their coordinates are not interchangeable as individual measured outcomes.

[The Rust audit](checks/audit.rs) evolves all three integer masses with denominator $2^n$, independently postmultiplies the shear product and checks the first two entries for all nonempty words through length 14. It also verifies the rational error bracket using 34 nested slope maps. The [Python run](attain.py) imports the previous 144-letter enclosures and certifies the gain thresholds by outward interval arithmetic and bisection.

The two transformed wait maps are nonsingular. Running their formal inverses on exact coordinates would identify the issuing word. The inverse of the shrinking physical channel does not map arbitrary states into the state space. No reverse instruction or privileged observation of the private coordinates was supplied.

<!-- page -->

## 25.22 · Backward inference at an actual move

![A forward estimate, a conditioned estimate, and the effect of reopening.](atlas/06.png)

Let $H$ denote the high private state and $h_i$ its forward probability. For the order device at $d=C$, A sets $h$ to $C/(C+z_0)$ and B multiplies it by $b$. The issued move has probabilities $5/8$ and $m-C/8$ of shift one conditional on the high and low states. If shift one is observed at the final cut, initialize the backward likelihood with these two entries. For shift two use their complements. Propagate each likelihood by the transpose of the corresponding column-stochastic transition.

At any earlier cut the smoothed high probability is $h_i L_H/(h_i L_H+(1-h_i)L_L)$. Thus a report can inform the state after A but cannot reveal the erased predecessor. Reopening actually puts the device in the high state with probability one. This is a command-dependent change of law and readiness, not a conclusion from conditioning.

[Replay and environment](README.md) · [Claim ledger](LEDGER.md) · [Core results](checks/core.log). The all-length endpoint induction is Lean-checked. The real limit, quantum and realization arguments are written proofs, with the finite controls described separately.
