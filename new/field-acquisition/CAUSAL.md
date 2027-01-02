# The exact price of learning the next question

[Offline experiment](order.html) · [Calendar compiler and adversary](causal.py) · [Fixed-order theorem](ORDER.md) · [Checks](ORDER-SOURCES.md)

**Disclosure theorem.** The controller has n prepared axes, n dual axes and one sensor b. Require m questions in a fixed order. Promise that b and their m masks are linearly independent, so m≤n−1. Slot i's mask is disclosed just before slot rᵢ, where 1≤rᵢ≤i. The release calendar is public at the start. Let B be the maximum number of pairwise disjoint **closed** intervals [rᵢ,i]. Then the exact deterministic worst-case price, including return, is

    2(m+B) F18 turns, m observations, zero additional axes.

For no requests take B=0. With all requests known in advance the answer is 2(m+1) for m>0. With one-at-a-time disclosure it is 4m. With a window of w≥1 questions including the present one, rᵢ=max(1,i−w+1), the price is 2(m+ceil(m/w)). The controller can reuse its work after each announcement. The adversary accounts for arbitrary advance preparation and arbitrary intermediate invertible frames.

![Three disclosure schedules and matching turn guarantees](order.svg)

## Contract and interpretation

Use the [ordered clean read contract](ORDER.md). State starts at (0,s), with every s admitted. Require b·y at each scheduled clean boundary to equal the requested aᵢ·s for **all** s. Restore (0,s) pointwise. Rows may be revealed out of order. The controller knows the full calendar and all masks disclosed so far. Its word depends only on public information, including the masks. No access to s or feedback from its values is needed or allowed. The lower bound permits unconstrained deterministic computation, arbitrary named actors, extra work between observations and any clean prepared frames. The price counts turns. Formation, storage, ordinary arithmetic and processing the masks are separate. This is causality of question disclosure in a discrete model. No spacetime, geometry, probability or physical principle is inferred.

The quantifiers matter. This is the minimum over controllers of the maximum over legal independent input sequences. The lower bound may select a different sequence for each controller. For the *same fully specified sequence* an omniscient compiler always attains 2(m+1) here. An individual run can beat the worst case.

## Achievability by disclosed groups

Start at the first unserved index i. Include it and the longest consecutive run following it with rⱼ≤i. All these rows are now available. Repeat at the next unserved index. The selected start slots hit all intervals. The intervals of the selected requests are pairwise disjoint because the next start has release strictly after the previous start. Hence their number is B, even for a nonmonotone calendar.

For a group of size t, solve b·p=1 and aⱼ·p=1 on all t rows. Independence guarantees solvability. Start from b, walk through the rows in order and return to b. For each consecutive pair a,c take d=a+c and turn first by (d,0), then by (d,p). Since d·p=0 the dual changes cancel and y becomes y+p(d·y). Earlier changes in the same group are multiples of p, so the sum telescopes. At a request a the prepared state is s+p((a+b)·s), and the sensor returns a·s. It resets on the final b with no extra observation. Price is 2(t+1). The next group's first answer can be produced after its release. The return trip to b is a choice of the upper-bound policy, never a constraint on competitors.

## Why the adversary can charge for disclosure

Write Mᵢ for the invertible prepared map at the i-th observation, with endpoints M₀=Mₘ₊₁=I. Factor every difference Δᵢ=Mᵢ−Mᵢ₋₁ as a minimal sum of rank-one matrices. Collect all image columns in V and all input rows in D, with c total summands. By [the frame metric](ORDER.md), the turn count is at least 2c. Pointwise return gives VD=0. Thus

    c ≥ rank D + rank V.

The rows of D span each aᵢ+b by summing preceding updates and applying b on the left. These m rows are independent. We show how to force **rank V≥B**. Only endpoint differences up to the last completed read enter the running column space U. This prevents any extra invisible work from invalidating the argument.

Take the B disjoint intervals above. At each selected request's **release**, choose its row outside the span A of b and all already disclosed masks, but annihilating U. Stop requiring annihilation once dim U≥B. For other announcements choose any row outside A. Process simultaneous releases in public index order. The choices can be made by elimination.

Here is the dimension argument ensuring the difficult choice always exists. Suppose j selected intervals have ended and f requests are already disclosed. All earlier selected intervals have ended before this selected release. For each of those j requests, say a, at its deadline the realized frame F satisfies bᵀF=aᵀ. If a annihilates every accumulated image column at that deadline, aᵀF=aᵀ also. Invertibility would imply a=b. Consequently some newly accumulated column pairs to one with a. Later selected rows annihilate that column. This gives a triangular j-by-j evaluation matrix with diagonal ones on disclosed rows and accumulated columns. Therefore

    dim(A ∩ U⊥) ≤ 1+f−j ≤ 1+m−B ≤ n−B.

The middle inequality holds because the B−j remaining selected requests, including the current one, have yet to be disclosed. Whenever dim U<B, its annihilator has dimension greater than n−B. A legal choice exists. At the last selected deadline either B was reached earlier or the triangular matrix has size B. This proves the lower bound. Although the proof is sequential, a deterministic controller can be simulated in advance, yielding a fixed worst-case request list for it. No hidden state or hostile physical fault is used.

## Prices and boundaries

For fixed labels, scanning the calendar takes O(m) index operations. The policy can maintain the current group as a binary elimination system. From scratch, conservative bit cost O(B n³+mn) and O(n²+mn) bits of memory suffice, apart from writing out the actor list and calendar indices. Use O(n) Boolean operations per turn and O(log(n+1)) fan-in-two depth per turn. A straightforward simulation on an ordinary machine answers each disclosed parity directly in O(n) operations independently of B. The extra price is specific to the one-sensor reversible interface.

On the historical bank take rational b=2 (partner 313) and the five other singletons. [calendar.json](calendar.json) shows 12, 16, 20 and 16 turns for four calendars. [order-native](order-native) replays these witnesses over all 64 states. The same integer sensor works in all four runs. The mathematical minimax statement ranges over all legal independent sequences, not just these singletons.

This result separates two questions about a proposed substrate. Which distinctions are necessary is a property of the demand. When they become known imposes a separate cost even if none is redundant. The next unresolved case is a controller informed only of the dependency pattern of upcoming masks. There the row-rank term can shrink while the independence argument for forcing new image directions can fail. Neither B alone nor the unordered nullity result decides that game here.
