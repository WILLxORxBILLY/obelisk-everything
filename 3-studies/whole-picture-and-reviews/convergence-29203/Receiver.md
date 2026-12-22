# What the receiver has to see

The original study found a pair of indistinguishable outputs. The active Fusion Boundary session and this pass also reached the same four-preparation calculation. **Count the four-preparation result once.** The additional check here changes the instrument while holding every program fixed.

[Earlier compiler and witness](../whole-board-01a290db/Derivation.md) · [Concurrent derivation, §§6–7](../composition-01a2915b/Join.md) · [Reconstruction](check.py) · [Exact receipts](core/index.json)

## One pair before the whole population

Read words left to right. On the sixteen binary labels write Q(x) = x₁x₃ + x₂x₄ over the two-element field. Let B(x,y) = Q(x+y) + Q(x) + Q(y). A demand Aᵣ intersects the current possibilities with Hᵣ = {x | B(x,r) = 1} for one of the nine nonzero r with Q(r)=0. A turn Tᵤ sends x to x + B(x,u)u for one of the six u with Q(u)=1.

An author starts with all sixteen labels. Both A1000 and T0101 A1000 end at {2,3,6,7,10,11,14,15}. Any further computation given just that set starts in the same state.

The receiver puts A0100 before the offered word and A1100 after it. In the first program the equations x₄ = x₃ = x₃+x₄ = 1 conflict. In the other, the turn exchanges coordinates two and four. The final output can be 0110 or 1110. The two replies are ∅ and {6,14}. Exactly eight of the 81 ordered pairs of single demands distinguish these two programs by nonemptiness. One particular question has been answered. Identifying an arbitrary program is a different demand.

## Fix the operations. Change only what comes back.

Every compiled program acts as S ↦ R ∩ gS where R is the answer from the full preparation and g one of 36 permutations. The program is determined by the partial map from surviving output y to g⁻¹y. Different g can induce the same partial map. Closing the nine demands under intersection gives 113 sets. Closing the six turns under composition and restricting to the surviving outputs gives 2,197 distinct partial maps.

|What the receiver keeps, including the blank answer R|Classes among 2,197|
|---|---:|
|R only|113|
|Also the nine yes/no answers for a single preliminary demand|701|
|Instead, all 81 yes/no answers for one preliminary and one final demand|2,162|
|Full output sets for four spanning preliminary demands|2,197|

These are exhaustive counts for this menu. Each trial uses the same reusable operation on a fresh preparation. A full returned set can contain many bits. A preparation count is not a bit count.

**Where did the 35 distinctions go?** The 81 yes/no comparisons leave exactly 2,161 singleton classes and one class containing all 36 unrestricted permutations. This follows by grouping the complete finite arrays in [the meter table](core/menus.json). There is also a direct reason for the remaining collision. Every turn preserves B, so gHᵣ = H_{gr}. For two nonzero labels, the two linear conditions with right side one are either the same or independent. In four dimensions their common solution set has eight or four members. Both replies say yes. The identity and every pure turn pass every one of those tests. No adaptive reordering of just these fresh yes/no experiments separates them.

**Exactly two full outputs repair this remaining class.** Each single demand can return only nine possible hyperplanes on this class. One is inadequate. A1000 and A0100 together distinguish all 36. Of the 36 unordered pairs of distinct labels, exactly the 18 pairs satisfying B(r,s)=0 work. This is an exhaustive statement on the six generated turns and their products. [36-way collision](core/yesBoth.json) · [Two-preparation repair](core/restore36.json)

## Why the whole family takes four

For every y still present in R, its membership in the output on Hᵣ is the bit B(g⁻¹y,r). Four independent r recover the preimage by nondegeneracy. Conversely one fixed singleton answer R={0001} occurs with nine different preimages. Three binary answers cannot distinguish nine possibilities. Every nonzero vector occurs as the difference of two of those nine preimages. A nonspanning menu has an invisible nonzero difference, hence a collision. This proves the exact spanning criterion. The program checks every one of the 512 subsets of demands and finds 81 minimum panels.

The earlier [nine positions](../whole-board-01a290db/access.py) in row order are 1000, 0100, 1100 / 0001, 0010, 0011 / 1001, 0110, 1111. Their rows and columns sum to zero. The four-dimensional space of possible membership boards has even row and column sums. The missing positions must contain no cycle in the bipartite row–column graph. A cycle can be flipped undetectably. In a forest, a leaf forces its missing entry and removal finishes the reconstruction. With four positions read, the remaining five form a spanning tree of K₃,₃.

There are three different 81s. The 81 spanning panels of four here, the 81 ordered yes/no pairs, and the 81 minimum panels of eight in the aligned three-frame word experiment. In the last experiment each of four rows lets one omit one of three entries, giving 3⁴. The witnesses and available moves distinguish them.

## What Core checked

The frozen binary accepts up to 512 records in one finite request. The first 2,197-row call was rejected. I partitioned by entire blank-answer fibres into five disjoint banks of 508, 501, 498, 510 and 180. Every one of the 26,658 conflicting pairs lies inside one bank. There are 43 distinct sets of probes separating those pairs. Fifteen are inclusion-minimal. Keeping both endpoints of one pair for each of these fifteen leaves nine actual programs. A menu hits all separations if and only if it hits these minimal ones. The verifier compares every menu on the nine rows with the same menu on all 2,197 programs, in addition to the five Core calls.

The guarded second evaluation requires Core’s original receipt. Python independently computes every conflicting pair and all minimum supplements in the supplied menus. The classification of the entire yes/no table is Python enumeration. Core checks the unresolved 36-way class and its repair. The result assumes that the receiver can obtain the stated observations. It supplies no physical mechanism for preparing them.

[Bank membership and global optima](core/banks.json) · [Nine indispensable rows](core/receiver.json) · [Run output](check.log)
