# What execution forces into memory

[Interactive replay](index.html) · [Compiled machine](machine.json) · [Specific witnesses](Pair95.obl) and [rival](Pair351.obl) · [Native 64-case feedback](Sweep.obl) · [Proofs](Probe.lean) · [Lean log](Lean.log) · [Core receipt](Core.out.json)

## Start with an executable rule, no requested output

This follows the [previous hidden-direction result](../boundary-29078/Read.md), [earlier permission work](../substrate-29078/Reader.html) including 01a29078 lines 11199, 11697 and 11933, [Formation](../formation-3e80/Report.md), [recurrent handoff](../fourth-moment-all-n/recurrent-handoff/Theorem.md), [maximal selection](../maximal-29199/Read.md), [future permissions](../exponential-29199/Read.md) and [silent junction](../silent-seed-01a2915b/Study.md). The [32 words](../substrate-29078/Words.md) and [costs](../substrate-29078/Complexity.md) distinguish execution, recovery, reuse and force. The initial assumptions are explicit.

Take an ordered list of n profiles with alternating binary comparison b. At position i the allowed operation on adjacent profiles (x,y) is the [F19 crossing](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) if b(x,y)=1. A zero refuses that request. This positive guard is an additional model choice. Unconditional F19 would swap even silent factors. No named terminal read, route, preferred outcome, supplied witness port, or list of distinctions to retain enters the machine. Requests name positions. Number them 1 to n−1 in the text and display, zero-based in the data.

Let f(x,a) be a partial deterministic operation. An exact implementation with state r(x) must accept exactly the same actions and return r(f(x,a)) on acceptance. Otherwise a refused operation would be executed or a legal one would disappear. Write L(x) for the set of executable finite words, including the empty word. Induction on the request word shows every such implementation determines L(x). Conversely L(x) can execute a when the one-letter word belongs to L(x), and its successor is exactly {w : aw belongs to L(x)}. This is the entire coarsest exact state, up to naming. [Lean exactRun, required, compiled](Probe.lean). This is the standard residual-language construction applied to the domain of execution itself. In [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) the earlier view was a parameter. Here partiality supplies the separation.

There is a genuine limit. If there is no refusal and no other output, every state permits every word. A one-state implementation suffices. Even with our guard, forgetting position names and asking only whether some sequence of each length exists distinguishes just dead from active states. An active crossing stays active and can repeat forever. Thus distinguishable operations and exact execution matter. A single policy is a different computational problem.

## What changes through a crossing

At a positive pair (x,y) the two successive results are (x+y,x) and (y,x+y), then the pair returns. Each step stays positive. The two comparisons (u,v) of an outside profile with these slots become (u XOR v,u). All other pairings are unchanged. This proves the table alone implements every request. No coordinates or independent receiver are required. Any alternating binary table is realizable by taking its coordinate space modulo its radical, with the original generators as ordered slots. Changing preparations in this family varies the table.

For three slots write the comparisons as b₁₂=1, b₂₃=0 and b₁₃=h. The only first crossing has result (x₁+x₂,x₁,x₃). The second position is now enabled exactly when h=1. Two preparations with identical current permission 10 thus disagree on the word 12. Nothing asked to remember h. This also shows where the earlier closure theorem applies. The difference was invisible to current adjacent admission, but was already present in the full comparison table. A vector orthogonal to the entire span remains invisible.

### Exact linear description of the forced record

For a fixed accepted prefix the columns of the slot transformation are formal binary combinations of starting slots. Each next guard is a linear functional on the initial upper triangular comparison bits. For a preparation s, take the span W(s) of those functionals over every accepted prefix and every possible next request, including refusals. Another table has the same executable language iff its difference from s lies in the annihilator of W(s). Necessity follows by testing the guard after the common prefix. Sufficiency follows by induction since on a shared successful word the transformation of the slots is identical. Each equivalence class is therefore an affine binary space, with dimension n(n−1)/2 minus rank W(s). The spaces can vary between classes. This is a way to specify the surviving distinctions with no separate query list.

## Opening a chain from one permitted position

Use the opening policy only on the following constructed family. Operate at the last open position of a solid prefix. If that motion opens a new position on the right but closes the one immediately to its left, repeat the same crossing once. The correction is recognizable from the pattern of permissions, a gap immediately before the last two open positions. Stop this opening procedure once all positions are open. [Policy](policy.py). The order and direction are choices. The rule does not select a unique next action in the whole machine.

One local formula realizes this feedback. Let l be the left neighbor with b(l,x)=1, and let t=b(l,y). The left comparison after one crossing is 1 XOR t. If t is one use two crossings. Compute

    z  = turn(x,y)
    gy = other(turn(y,l),l)
    gx = other(turn(x,gy),gy)
    left output  = other(z,gx)
    right output = other(x,gy)

Indeed gy=t y and gx=t x. This gives the first or second result as required. [Lean feedback](Probe.lean) checks the identity. The first position has no l and uses one crossing. The raw .obl programs unroll the profile calculation, positive tests and the actual shortest distinguishing trace. [Sweep.obl](Sweep.obl) independently computes the table update with other and change across all 64 inputs. Python supplies the cases and unrolls the stages. A stage is not a new dictionary word.

**Family size.** Put b₁₂=1 and bᵢ,ᵢ₊₁=0 for i≥2. Choose arbitrarily every nonadjacent comparison among slots 2 through n, giving k=(n−2)(n−3)/2 free bits. For j=3 to n, choose b₁ⱼ so the carrier at position j−1 after processing position j−2 compares positively with untouched xⱼ. The carrier always contains x₁ with coefficient one. One crossing passes the current carrier on, a double adds the fresh right argument. The correction flag depends only on earlier slots. Thus exactly one choice of b₁ⱼ works. It cannot change an earlier stage. The first and second versions of this carrier have identical comparison with xⱼ because the two virgin neighbors compared to zero.

The trace is identical on the entire family. After a single crossing the left result is the previous carrier plus the fresh profile. Its comparison with the next virgin profile is one because the carrier opened that position and the fresh pair was silent. After a double crossing the left result is just the fresh profile, so that comparison is zero. Hence stages alternate single and double, starting single. On six slots the word is 1,2,2,3,4,4. Even observing every intermediate permission in this run gives no information about the k free bits.

## Why every free bit must nevertheless survive

First consider any all-open arrangement. Starting from row i, move its profile rightward. Suppose current carrier c can cross y and y compares positively with the next untouched z. After one crossing the right profile is c. If b(c,z)=0, a second crossing gives c+y, which compares positively with z. Thus the carrier always reaches the next test, and contains the original xᵢ plus a known subset of the intervening profiles.

Decode rows from the bottom up. Immediately before the next advance, the successful guard gives

    b(xᵢ,z) = 1 XOR sum of b(y,z) over added profiles y.

All terms on the right are known from lower rows. At the end of each excursion restore the initial arrangement by reversing the word and replacing each crossing by two. This is possible because each crossed position remains active for its inverse. Repeat for the preceding row. This decodes the entire table using only permissions and admitted moves. Finally undo the opening word, both on the reconstructed table and on the actual slots. [Working decoder](recover.py). Distinct initial tables cannot merge in the shared opening word because each move has an inverse.

Consequently all 2^k seeds have different executable languages. Any exact online record must separate them. k bits suffice as a seed index at initialization, and n(n−1)/2 bits suffice for the evolving table. The two bounds imply Θ(n²) bits for uniform full execution on this family. They do not say k bits always suffice for all intermediate states.

A row excursion takes at most two forward crossings per newly read entry and two more per inverse crossing. Summed across the rows this is at most 6 times (n−1)(n−2)/2 crossings, plus at most 6(n−2) for opening and restoration. Lower bound for an adaptive decoder seeing only permission lights, starting from the common initial lights, follows because each move changes at most two of those lights. A depth-d decision tree has at most 4^d leaves. Exact recovery requires d ≥ ceil(k/2). Thus Θ(n²) crossings are necessary and sufficient. This is a count of executed crossings. The direct row decoding does O(n³) elementary binary additions with indexed storage. The Python simulator also manipulates large integer masks. This is not a quadratic CPU-time claim.

## Full deterministic compilation

[compile.py](compile.py) partitions tables first into one class, then by the tuple of next class IDs with −1 for refusal. After d refinements these are exactly the words through length d. A stable partition settles all lengths. [machine.json](machine.json) is the resulting six-position transition table and initial lookup. [execute.py](execute.py) uses only the class after initialization. [Census](compile.log) and [decoder runs](recover.log).

| Six slots | Initial tables | Executable languages | Seed index bits |
|---|---:|---:|---:|
| Constructed opening family | 64 | 64 | 6 |
| Only first position open | 1024 | 341 | 9 |
| All positions open | 1024 | 1024 | 10 |
| All tables | 32768 | 26282 | 15 |

On the two table IDs 95 and 351 the only changed input edge is (2,6). The shortest separating word is 1,2,2,1,1,3,2,3,4,5. All shorter words agree by the partition calculation. The .obl runs accept the first nine requests in both, then only 95 permits position 5. [Native receipts](native.log). The HTML verifies all 2,016 distinct pairs of seeds and all 64 restorations in JavaScript. Displays and CLI use one-based requests. Table IDs use pair (1,2) as the least significant bit followed by (1,3), etc. Seed indices passed to recover.py instead encode only the k freely chosen bits in increasing column order.

Core verified a minimum six of ten available nonadjacent probes on the 64 seeds with four optimal subsets. The full 1,024 cases exceeded the frozen finite operator input size. For that second test I extracted ten pairs of actual rows, each differing in exactly one nonadjacent bit and belonging to different future classes. Core verified the ten-probe minimum on this certificate. The lower bound carries to the larger domain. All ten bits with the fixed adjacency recover the full table, proving sufficiency. The 341 count comes from explicit refinement. Nine unrestricted encoding bits and ten raw probes answer distinct cost questions.

In fact every nonadjacent entry i,j is necessary as a raw probe on the family with only the first position active at any n. Start with precisely the edges from 1 to 2 through j−1 and vary only i,j. Move x₁ to the right with single crossings. When i>1 cross twice at i−1 so that x₁+xᵢ travels instead. It passes every intermediate slot. The guard against xⱼ now reads exactly the chosen bit. For i=1 the single-crossing version suffices.

A second candidate compression merges consecutive blocks when some original comparison across them is positive. It keeps only comparisons internal to the final blocks. Adjacent final blocks are mutually silent, so their boundary cannot fire, and the record is sufficient. Exhaustive testing gave the same partition as exact refinement up to six slots. I have not proved its minimality beyond that range. The compiler works independently of this shortcut.

### Reproduce

From this folder use python3 -B compile.py, native.py, policy.py, recover.py and render.py in sequence, giving each file its own invocation. Use source ../witness-29078/env.sh then lean -j1 -DwarningAsError=true Probe.lean. Use bash verify.sh to check the visualization. The eight Lean checks cover the local algebra and the two directions of the residual-language argument. The growing-family and decoder bounds above are written proofs with finite tests. Explicit enumeration over all comparison tables grows exponentially in n². The decoder and direct execution do not require that enumeration.
