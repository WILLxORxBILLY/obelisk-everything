# The cost of handing the reader forward

## Contract and result

Use the [historical instrument](../discovery-internal/STREAM.md), original eight fixed actors, and an infinite sequence of independent fresh uniform states from the signed bank. Each state stays fixed until identified. Only one is accessible at once. Every turn belongs to a trial, including preparation between objects. Require exact identification, at most six turns on the cold trial and at most five on every subsequent trial. No reset, actuator replacement or outside repositioning. The clock and budgets refer to physical operations. Computation is priced separately.

**The least long-run mean turns is g = 3.0330812883001275…**. The [exact fraction and relative frame prices](evidence/prices) are in integer form. The lower bound allows arbitrary readings, memory, use of signs and adaptive randomization with pathwise correctness. One policy meets it while attaining both reading minima, 11.5 in mean and 19 worst. It retains the simultaneous worst guarantee of 24N + 1 for every prefix. In particular no additional readings buy a lower mean movement under these turn caps.

## Price a possible exit before choosing a move

[Rebuild](prepare.sh) the 270 supports and 16 sign extensions per support, and recompute the [greatest sustainable set](../discovery-internal/STREAM.md). At every warm boundary, even a controller with arbitrary history must lie in K, the 1,632 surviving charts. Otherwise some finite horizon of the descending elimination defeats it. The eight-actor graph has 48 basis symmetries, determined afresh from comparison. K consists of 35 orbits. The [signed lift](../discovery-internal/SIGN.md) makes the orbit reduction valid. It is sufficient for a lower certificate to exhibit any price b constant on each orbit. No symmetry assumption on the competitor follows or is needed.

For a candidate b give the controller every reading in each visited chart for free. It can simulate a selective observer and ignore any extras. Price a history by the minimum expected remaining turns plus b of its exit, multiplied by the number of surviving supports. The variables are the survivors S, known hit span H, chart f and remaining turns d. Each surviving support has the same number of compatible sign extensions. An independent hit halves that number on every matching support. The two signs yield identical future decision problems up to known answers. A dependent grade is determined by ordered multiplication. This [character argument](../discovery-recursion/STATE.md) survives sign-dependent steering.

* At rank four the identity is known. Take the least of stopping in K at price b and paying one to transfer recursively if budget remains. A move after identification can be optimal.
* For a visible grade x outside H with nonempty hit set P in S, add the values on S minus P and on P with H extended by x. Empty branches cost zero. The chosen order is immaterial since all readings are revealed. The two hit signs have equal conditional values so their half-weights combine.
* Otherwise pay |S| and minimize over the eight successor charts with one fewer turn. An unavailable exit, failed necessary span test or exhausted inconclusive history is assigned infinity. A stationary sorted move can be omitted as signed order is known.

Call the result from the entire bank divided by 270 F(b). The [exact solver](price.cpp) starts at zero bias and extracts an optimal local strategy per orbit. For rows with total turns c and exit counts M solve

    270(g + b_i) = c_i + sum_j M_ij b_j,    b_0 = 0

where index zero here means the first warm orbit. Improve rows only on strict decrease. The solver checks nonsingularity each iteration and uses exact GMP rationals and scaled integers. The final test is **F(b) = g + b at all 35 starts**. Correctness requires this equality, independent of how the candidate was found. The cold price is F_cold(b) − g with six available turns. The numerical infinity sentinel exceeds any feasible total in magnitude since checked absolute biases are below 10 and at most 270 terms each pay at most six turns. [Search log](evidence/price.log).

## Telescoping proof

For any history just before a trial, write X for its entry chart, Y for its exit and T for its total turns. The free-reading comparison gives

    E[T + b(Y) | history] ≥ g + b(X).

Sum over N trials. The intermediate prices cancel exactly. Expected total is at least Ng + b(cold) − E[b(last)]. All prices are bounded. Dividing by N proves the liminf bound. For the witness every conditional inequality is equality. This also holds almost surely in the long-run sense, since the differences from conditional expectations are bounded martingale differences, whose averages vanish by Azuma and Borel–Cantelli. No stationarity or mixing hypothesis on opponents is needed.

## Return to real, paid observations

[Attainment](attain.cpp) searches for legal independent readings whose every miss still has a [live distinguishing neighbor](../discovery-feedback/MEAN.md), and moves preserving the free optimum. It demands both branches succeed. Success is checked individually at all warm orbit representatives and the cold chart. [Witness](evidence/opt.txt) uses the previous signed compiler's tree format. [Separate replay](audit.py) expands to all 1,633 starts, checks 7,054,560 signed cases and all endpoints, and sums each observed histogram and transfer row against the exact price. Each row has 270 supports, each support 16 signed states. The average is thus pinned on both sides. The geometric adversary supplies the worst lower bound independently of the uniform hypothesis.

This theorem concerns an indefinitely sustainable instrument. Removing the per-trial turn caps, permitting a cold restart, requiring final parking or imposing a total-only budget changes the feasible policies.
