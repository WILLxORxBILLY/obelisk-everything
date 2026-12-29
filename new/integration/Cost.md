# How short can the hidden difference be?

Count one per scheduled seed turn including holds. Use exactly the eight-name menu in [Listening](Listening.md). All products below are chronological.

Given any two words with the same one-probe answers and different total responses, append the reverse of the second to the first. This realizes the nonzero wedge. Indeed applying the reverse cancels the second response, and the difference propagates unchanged since DK=0.

Label every site by its starting token. The resulting permutation is identity since the response fixes every site pair (tree lifts span the even subsets and the wedge kills old columns). Every token has participated in F an odd number of times, by evaluating the bit in Listening for its singleton. Thus every token crosses the central edge 13 at least twice since it returns to its original side. Each central command exchanges two tokens, so at least eight occurrences of E or F are needed in total.

## The four arms

Each original token outside 13 must leave its own arm and return. Each of the two single-edge arms A and B therefore costs at least two.

On the arm 1–5–6 let G denote the inner edge and C the outer. There are at least two Cs for token 6. At least three Gs are needed. At the first G an outside token comes in. At the last G an outside token must leave. With only two Gs there is no way for both original arm tokens to leave.

Suppose five commands suffice, hence two Cs and three Gs. Both Cs must have some G before them. Indeed if the first C precedes all Gs, token 5 waits at 6 until the second C. Between Cs token 6 must exit and return for final placement, requiring two Gs. After the second C token 5 must exit and return too. By reversal there must likewise be some G after both Cs. But token 6 starts moving only at the first C and freezes at the second. Between the two Cs it needs at least two Gs. This requires four Gs in total, impossible. Thus this arm costs at least six, as does 3–7–8. [An independent finite search](cost.py) even lets each exiting token return from anywhere outside the arm.

Together this gives 8+4+12=24, so at least one of the original words costs 12. WU versus UW attains both bounds.

## Equal old actions of the two blocks

For XY against YX the relative word contains each command an even number of times. G and H therefore each cost at least four. If X,Y have equal old profile actions, they give the same permutation. Indeed on pairs different profiles could only arise from differences outside the radical, and two distinct pairs on eight sites cannot be complements. Pair actions determine site permutations.

For each leaf edge A,B,C,D, a single occurrence across X and Y would move the leaf in one permutation and fix it in the other. Each must occur, so each costs at least four in the relative word. The total is at least 8+8+16=32. Thus each order costs at least 16, attained by X=W and Y=WU. [Replay](logs/cost.txt).

These bounds concern a fixed seed alphabet. A prepared composite offered as a single command or a cost charging only positive acts on a particular target changes the problem.
