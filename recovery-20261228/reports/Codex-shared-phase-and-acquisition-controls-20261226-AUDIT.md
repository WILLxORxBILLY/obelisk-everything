# Exact acquisition and linked-phase model controls
2026-12-26. Independent mathematical deductions from pinned archived research. Not a recovery of missing native dialogue, not a physical experiment, and not a fresh Lean kernel replay.

## 1. Product shared-phase law: exact scope and a linked-input regression

Source: [GroupsAll.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6b3bcb812c6386fb44869dc73bc737d6708aae7e/obl-20261223/checks/GroupsAll.lean), lines 297–307 and 393–397; the companion script and language README are included as exact bytes. The source theorem `unmet_is_mix` is a sum of two unnormalized reply amplitudes built from separate real integer functions A and B. `meeting_balanced` proves equality of their squared weights. Neither gives a density-matrix identity on arbitrary linked two-qubit inputs.

Fix calibrated two-qubit observables XX, ZZ, YY. Because XX and ZZ commute and their product is -YY, set a = expectation(XX), b = expectation(ZZ), c = -expectation(YY). Their joint eigenvalue outcomes s,t in {-1,+1} have probabilities

$$p_{s,t}=\frac{1+sa+tb+stc}{4}.$$

All four must be nonnegative, giving the necessary and sufficient constraints for these three moments, realized by a Bell-diagonal state:

$$|a+b|-1\le c\le 1-|a-b|.$$

Erasing c while retaining a,b is therefore possible in this calibrated model **iff** |a|+|b| ≤ 1. This is stricter than requiring each expectation to lie in [-1,1].

Take the noisy real Bell state `rho_v = v |Phi+><Phi+| + (1-v) I/4`, where `Phi+ = (|00>+|11>)/sqrt(2)`, 0≤v≤1. It has (a,b,c)=(v,v,v). Transposing the second site leaves X,Z unchanged and flips Y; mixing this partial transpose with the untouched density matrix at weight p gives (a,b,c')=(v,v,(1-2p)v). The candidate eigenvalues are

$$\frac{1+(3-2p)v}{4},\quad
\frac{1-(1-2p)v}{4},\quad
\frac{1-(1-2p)v}{4},\quad
\frac{1-(1+2p)v}{4}.$$

Thus it is positive exactly when v(1+2p)≤1 for 0≤p≤1. At p=1/2 the visibility threshold is 1/2. At v=1 the last eigenvalue is -1/4, ruling out the candidate. More generally every strictly positive p already fails on the pure Bell input. This rules out implementing that particular coefficient-preserving random hand operation as a universal quantum channel; it does not rule out valid product branch sums, restricted domains, altered measurements, or other linked-state constructions. For calibration a,b≥1-epsilon, necessarily c≥1-2epsilon. The inequality refers to a common prepared ensemble and fixed operator identification, not independent-source certification.

Independent exact tests: all 46,375 four-outcome rational tables with denominators 1–30 and 10,201 rational (p,v) grid points. Full reproducible code and JSON included.

**Next acceptance criterion** for any linked extension: specify permitted inputs, the calibrated observables, and a positive state or operational representation of the proposed average on that domain. Run the joint-moment positivity control before using random sign averaging as a physical record. The question whether a single launch creates one shared group remains open.

## 2. Exact ordered-query acquisition frontier

Source: [NIST alpha REPORT.md](https://github.com/WILLxORxBILLY/obelisk-research-20261220/blob/9eed5b7df6c1671d54a2aa519ee54ca25883cee5/sources/worktree/nist-recovery/alpha/REPORT.md). The source's matched tomography task provides the ordered candidate set, weights and all binary cuts between adjacent A values, conditioned on its histogram and total. It does not assume the same ordered menus for transducer masks.

Let m be the number of candidates, w_i their nonnegative weights, and h the maximum number of binary questions. A deterministic threshold tree has contiguous nonempty leaves, at most K=2^h, and one optimal guess per leaf. Its score is the sum of the largest weight in each leaf. Hence the sum of the top min(K,m) individual weights is an upper bound.

Choose those K (or fewer) candidates, in sorted index order. Place a boundary between every adjacent pair of selected candidates. This gives contiguous leaves with one selected candidate each. Realize the partition by recursively splitting at median boundary, so depth ceil(log2(number of leaves))≤h. Each selected weight contributes its full amount. The upper bound is attained, including ties. For h fixed nonadaptive distinct cutpoints there are at most h+1 leaves; apply the same construction with K=h+1. Worst remaining ambiguity, regardless of weights, is exactly ceil(m/K): pigeonhole gives lower bound and nearly equal contiguous blocks give equality.

To impose a hard residual ambiguity cap L, feasible iff m≤KL. A partition into j leaves is realizable with questions of depth h whenever j≤K. Define F(j,i) as maximum total correct weight on the first i candidates with exactly j nonempty leaves:
$$F(j,i)=\max_{\max(0,i-L)\le p<i}\{F(j-1,p)+\max_{p<k\le i} w_k\}.$$
Use F(0,0)=0 and -infinity for impossible states. The last-leaf decomposition is exhaustive, giving the exact optimum max_{1≤j≤K} F(j,m). Maintaining the interval maximum while moving p backwards makes the DP O(min(K,m) m L) time and O(m) score memory, or O(min(K,m)m) memory with backpointers. No general decision-tree search is necessary. Here L counts candidate values, not their weights.

The pinned six-candidate example A=27..32, weights [2,3,15,27,87,84], total 218:

| h | Hard cap L | Best correct count |
|---:|---:|---:|
|0|6|87|
|1|3|102|
|1|4|114|
|1|5 or 6|171|
|2|2|201|
|2|3–6|213|
|3|1–6|218|

Other entries are infeasible. Two fixed cuts retain 198 (the source's cone score for this group is also 198, but its policy is adaptive). Two adaptive questions under L=2 use [27,28], [29,30], [31], [32] for 201. Without the cap, [27,28,29], [30], [31], [32] attain 213. This shows the accuracy / worst-leaf tradeoff exactly, for this menu and prior. The source's entire tutorial tally and modeled transducer outputs are not represented by this six-item example. No raw NIST input or native report receipt is newly recovered by this derivation.

Independent test: 3,300 weighted instances/cap combinations compared exactly with exhaustive contiguous partitions; top-K and fixed-cut scores checked separately. See verification.json.
