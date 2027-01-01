# 25 · One bit at the optimum

## 25.0 · What is forced

**The infimum in [Report 24](../24/REPORT-24.md) is attained.** Two classical states, or one qubit, are necessary and sufficient. At the empty word read with probability $5/8$. After **any** positive number of waits use the same probability $0.550717743441678\ldots$. Reopening restores the first forecast. The worst single-read error is exactly $5.0717743441678\ldots$ percentage points.

![The private bit sits behind the open gate. The closed gate remembers the new site.](atlas/01.png)

The key is an all-length theorem. Only the empty input lies above the limiting signal envelope. Its proof uses both ends of each word. Every nonempty error of this device is strictly below the bound, yet no smaller bound works.

There is a second sharp result. Require the waits to be injective on the running states and AB to be distinguishable from BA. The optimal error still holds. The minimum changes to **three classical states or a qubit**. True forecast restoration under a repeated wait instead raises the best possible error to 6.25 points.

<!-- page -->

## 25.1 · What is supplied

**F12, in [Algorithm §4.1](../23/source/Protocol.md) order.** $X$ consists of all issued histories from the named open sites of the 52-site ring. $S$ contains the gate, site, commands and actual reports. $T$ asks for the probability of shift one on the next legal move after any open wait word. $\mathcal A$ supplies the renewal experiment of 24.1, including the computable real parameters, stationary stochastic or quantum updates and a possible fresh draw. $C$ as a cost field counts classical states or complex Hilbert dimension behind one open site. In the formulas below the scalar $C$ denotes the signal envelope instead.

* Either legal wait gives a certain blank. A move issues shift one or two, advances the site and closes. Repair there reopens with the fresh law. Other requests refuse and idle. No control is granted for choosing a read outcome. The error is the supremum of absolute probability differences over all wait words, empty included. For binary answers it equals total variation per read.
* F14 equality for the gate, reports of legality, site rule and reset remains exact. For the read we minimize the stated error. All hidden persistent sectors count. Fixed fresh ancillas and real channel entries are allowed. The sharp read margins of the exhibited devices are bounded below by $3/8$ for each answer.
* Omitting the empty word makes one constant state optimal. Requiring exact target answers makes every finite device fail. Requiring exact return, imposing arithmetic constraints or remembering exact chronology changes the resource. No external clock or private-history lookup is given.

The [ledger](LEDGER.md) separates native ground, adjacent mathematics and supplied channels. This is an existence and memory statement on a controlled interface. It adds no physical or foundational operation.

<!-- page -->

## 25.2 · Minimum repair and composition

One distinction repairs the optimal constant tail. **Has there been a legal blank since the most recent opening?** The distinction is acquired from issued commands and the gate. It needs no hidden read. Two legal orders can still share that bit. The [native latch control](native/Latch.obl) tests readiness, its loss after one blank and the joint count collision between AB and BA. The [endpoint control](native/Edge.obl) tests the tie that defeats a stronger but false proof.

| Obligation at an open site | Classical | Quantum |
|---|---:|---:|
| Best constant forecast | 1 | 1 |
| Attain the smaller error $E$ | 2 | 2 |
| Attain $E$, distinguish AB and BA | 2 | 2 |
| Also keep both wait updates injective | 3 | 2 |
| Exact original law | No finite size | No finite size |

The second and third lines differ in behavior even when dimension agrees. If the 52 sites and two gate values have to live inside the carrier as perfectly readable orthogonal classical labels, add the block sizes. For the basic optimum this gives $52(2+1)=156$ slots. For injective order-sensitive waits it gives $52(3+1)=208$ classical slots or 156 Hilbert dimensions. Each closed block needs just one point. These totals assume all sites can be named as entrances and simultaneous sharp frame access is required.

A count of physical alternatives is not a record of the word. The two-state latch loses that record on the first wait. Even when a conditioned state determines every past wait, one draw from it need not tell the observer which state it was.

<!-- page -->

## 25.3 · Next irreducible reduction

**Solved here.** The previous upper construction used an arbitrarily large prefix tree to approach $E$. Sections 25.4–8 replace it with an exact two-state device. Sections 25.9–11 determine how much order can survive in two classical states. Sections 25.12–17 give the exact three-state and qubit thresholds for a family that keeps the whole word in its predictive row.

**Open arithmetic question.** Can any stationary finite classical device with entirely rational entries attain $E$ when all dimensions are allowed? Does the answer change for finite quantum instruments whose real and imaginary entries are rational in a declared basis? Section 25.11 excludes two rational classical states. The elementary one-bit answer uses a computable irrational calibration. Increasing precision in its constant tail approaches the optimum without hitting it.

For larger devices the long-word tests can probe a sequence of different limiting projections. Rational data for each finite word do not require their limits to be rational. Any general impossibility proof must deal with this distinction. The geometric thresholds in 25.17 concern exact realization of a specified simulator response. They do not resolve the arithmetic question for arbitrary optimum forecasts.

**Physical boundary.** The [updated Algorithm §1.22](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6b8257634992669a75e47aee8c1e4f0249b151d/algorithm-20261223/ALGORITHM.md) audits the native turn and literal contacts separately from supplied coherent control. Here even the classical occurrence weights are supplied. A dimension comparison for abstract channels establishes no native quantum speedup. The Bloch disk in the atlas is exactly the chosen channel model. It makes no assertion about a spatial embedding of the Obelisk stock.
