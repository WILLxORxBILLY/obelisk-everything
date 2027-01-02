# When a future forces the past

## 1. What is forced

Freeze the compiled path, a known starting list, and a length-indexed stream of accepted hits. A move changes the subset by swapping neighboring unequal occupancy bits. The sorted ranks of moving participants are fixed, so a subset determines the list at that time. Use one optional identity transition if the clock allows a stay. No distinct names for misses here. Write $B=A+sI$, $s=0,1$. All paths in this graph must be feasible. The graph is simple with at most one loop per vertex.

**Local cancellation criterion.** At each depth a deterministic retained record $R$ determines the current subset. Count all surviving logs and outputs as parts of $R$. The following are equivalent on reachable records at every depth.

1. Different *predecessor records* cannot coalesce in one more step even when their last commands differ.
2. There is a single-valued map on realized next records that gives the previous record without being supplied the command.
3. Equal records imply equal subset histories.

For 1 to imply 2 take the unique predecessor on the image. Iterating 2 gives 3. For the converse the same subset history has the same edge sequence by simplicity. The initial record is fixed and updates deterministic, so the predecessor records agree. For parallel edges replace 1 by joint recovery of predecessor and consumed edge, and 3 by equality of labeled histories. The equivalence concerns distinguishability, independent of the actual work to compute the inverse.

Thus **one local cancellation requirement** forces every deferred comparison as a consequence. It does not specify an observation at an old cut, an audit menu, or a privileged wire. If a system must retain every such comparison, it has this cancellation property after restricting to deterministic simple histories. It suffices to use any successor-separating menu by [IV](../closure/PRICE.md).

For fixed initial $X$ and visible final $Y$ the exact minimum number of additional labels at depth $t$ is $(B^t)_{XY}$. An online construction orders incoming edges at each $Y$. An arriving predecessor's rank is translated by the sum of the sizes of earlier incoming blocks. Inversion locates that block and subtracts its offset. This achieves the entire family of minima at once. For a fixed horizon $m$ and a common supplementary register used through all depths take the maximum over $t\le m,Y$ of the counts before rounding. Tables of block sizes, comparisons, arithmetic, the current depth and setup are additional. This argument is a counting and realizability theorem for the labels.

### Less readout than a rewind

Even a weaker *use* of old cases suffices. Suppose a future can retreat to any previous cut without seeing the old commands, run any word of the addressed forward swaps there, and read just **one fixed Boolean function $f$**. This service may be destructive. It need not restore an old record or return a subset. Fix a nontrivial particle-number sector $k$. The exact condition for the full route price at all endpoints and lengths is:

* $f$ must be nonconstant on that sector whenever a fork exists.
* The only further exclusion for even $n\ge4$ is $n=4,k=2$ with a complement-invariant $f$.

Indeed every addressed path swap has the effect of its coordinate permutation even on equal bits. They generate every permutation. For distinct $k$-subsets $S,T$, if every transported reading agrees, $f$ agrees along every pair at distance $r=|S\setminus T|$ by relabeling. Unless $n=2k$ and $r=k$, these pairs connect the sector. For adjacent $k$-sets with common core of size $k-1$, find a set distance $r$ from both. Take $k-r$ core elements and $r$ elements outside the union when $n-k-1\ge r$. Otherwise $n-k=r$ and $k>r$. Take both different elements, $k-r-1$ from the core and $r-1$ outside. Thus even nearest neighbors are linked through a common witness. In the exceptional case the pairs are precisely complements.

At a fork any two successors differ on at most four coordinates. For $n>4$ they cannot be complements. Hence any single nonconstant reading per sector suffices by examining the first differing cut. For $n=4$ the alternating set has two complementary successors by using the two end edges. They give indistinguishable two-step returns under complement-blind tests. A constant reading also misses every fork. This proves necessity for this service and supplies paired countermodels. The single-site reading $x_1$ works in every nontrivial sector, including at four. A suitable probe word for this reading takes at most $n-1$ commands by bringing a differing coordinate to the first site. The test includes the possibility of trying different continuations in F21, with the usual universal quantifier. It requires no random choice or simultaneous observations.

## 2. What is supplied

F18's involution is an inverse **given the actor**. F20–22 do not require that a consumed action leave an invertible change of the entire record. The local criterion states exactly what is missing for lossless storage. The retreat service is an alternative operational formulation. A cost for accessing old cuts cannot be dropped just because their answers are mathematically determined.

## 3. Countermodels and repairs

* Supply the actor on inversion from a separate tape. Reapplying it inverts the current membership at zero supplementary width. Two different first hits and their respective returns already collide without that tape. Charging the tape changes the accounting.
* Even recovering the immediately previous subset at every depth is weaker. Keep just the last two subsets. Distinct two-step returns followed by the same hit coalesce. The missing phrase is recovery of the **previous record**.
* A blind inverse that can be used only a bounded number $r$ of times permits forgetting everything before a sliding window of $r+1$ subsets. Distinct returns followed by a common suffix of length greater than $r$ collide.
* If all admitted next actions are selected in advance by a deterministic policy on the known root, there is one route. Count only feasible alternatives.
* With no external outputs, no finite register implements cancellation for arbitrarily long branching walks. At one fork the two distinct two-step returns can be concatenated to force at least $2^m$ records at length $2m$.

## 4. Next irreducible reduction

[Response](RESPONSE.md) asks what happens if finite internal state must be reused while a priced stream leaves the device. The stream cannot serve as an uncharged input to the one-bit monitor.
