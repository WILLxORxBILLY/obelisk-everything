# Seven sites are necessary and sufficient for the positive transition catalogue

[Standalone checker](catalogue.py) · [Certificate](checks.log) · [Report 52 group count](../../interlock/Group.md)

Fix an ordered eight-grade installation with the F18 update. A **positive transition** is a possible actual write $i\to j$ between grades that compare positively. A catalogue gives for every directed label and every choice of k positions the possible ordered before and after grades on those positions. It pools over all reachable cuts. There is no row identifier tying different projections to the same cut. The positions and label are given to the analyst, even when the law under study uses no physical names.

**Theorem.** Seven positions suffice to recover the entire set of positive transitions. Six fail even with exact multiplicities and explicit refusal outcomes, with a stationary reversible graph rule and the same connected set of reachable rosters. Multiplicities count one row per directed proposal per reachable ordered roster. No sampling assumption is needed.

For seven, omit the actor i. In a positive write the exclusive difference of the old and new values of j equals the missing actor grade. The actor stays unchanged. The whole row follows, and every changed row so reconstructed is genuine. The operand set in any longer path must still be authorized for common continuation. This result does not recover silent service, history-dependent permissions or actual occurrence from a row of possibilities.

## Two proper restrictions witnessing the lower bound

Use the original E and U charged bases. The following are competing mathematical models of possibility. Neither is postulated as the physical rule. At a positive proposal $i\to j$ call the six other slots spectators. Mark the proposal precisely when

- the actor hits all seven other slots, and
- in the comparison graph on the six spectators, the counts at each vertex of incident triangles **with an odd number of edges**, sorted, are $6,6,9,9,9,9$.

Here a triangle means a three-element subset. Both models grant every unmarked positive proposal. On marked proposals one grants exactly when the recipient hits an even number of spectators. The other grants exactly when it hits an odd number. Treat all misses identically. These are anonymous, invariant under grade isometry and stationary. A hit leaves the actor row unchanged and complements the six recipient incidences when marked. Thus both restrictions respect immediate reversal.

Both models agree at launch. In E after 01 12 40 57 they disagree on 71. In U after 01 06 they disagree on 20. Both restrictions admit all positive proposals on every one of the 39 Report 51 shapes, including proposals that Report 51 itself refuses.

**Reachability.** In the marked spectator graph there is a spectator r hitting s but missing a different spectator. Otherwise the graph is empty or complete and the triangle counts fail. The blocked hit $ij$ can be replaced by $rs,ij,rs$. Both outer hits are unmarked by the missing incidence. The first turns off the actor's incidence with s so the middle hit is unmarked too. The pair of outer hits cancels, being disjoint from the intended hit. Thus both models reach the whole algebraic orbit. We use the unrestricted orbit as a counting domain justified by these replacements. No unrestricted ability to present a contact is a premise about the actual eight.

## Why every six-site count agrees

The only rows to compare are marked. Fix the proposal and the six observed positions. A row includes the grant or refusal flag. A refusal leaves all positions unchanged.

**One omitted slot is a spectator s.** Pair the source roster with its image by the algebraic turn $i\to s$. Incidences from s to its five fellow spectators are complemented. Every affected triangle changes two entries, preserving oddness. The hit with j toggles, so parity reverses. This involution preserves the observed positions and commutes with $i\to j$. It therefore matches every projected grant and every projected refusal between the two models, including the flag. Both rosters are reachable by the preceding argument.

**Only i and j are omitted.** Let L be the six-by-six binary spectator matrix, h the column of their incidences with j. Set

$$N_{st}=L_{st}+h_s+h_t.$$

The full comparison matrix is nonsingular since each positive change is an elementary basis change. Eliminating the nonsingular actor and recipient block gives precisely N. It has the same odd triangles as L.

Take a spectator pair s,t with $N_{st}=0$ whose N rows have opposite weight parity. Replace the recipient grade y by $y+r_s+r_t$, where $r_s,r_t$ denote the actual spectator grades. This roster belongs to the orbit. If necessary first add the actor grade to y to make s hit. Then add s, then t. The second hit works because $N_{st}=0$. The actor now hits the recipient again, so undo any initial addition of the actor. The six observed grades have stayed fixed.

The parity of h reverses, since its change is the sum of the two L rows, equal to the sum of the corresponding N rows up to adding a constant to all six entries. Writing $v=N_s+N_t$, the new normalized matrix is $N'_{ab}=N_{ab}+v_a+v_b$. Since $v_s=v_t=0$, this leaves the s,t nonedge and interchanges the two selected rows. The same pair reverses this replacement.

The [finite check](catalogue.py) runs over all $2^{15}$ simple six-vertex graphs. Exactly 480 have the required triangle counts, 240 of these are nonsingular, and **each of the 240 has exactly four eligible spectator pairs**. Thus for fixed observed grades the replacements form a finite four-regular bipartite graph between even and odd sources. Counting its edges from both sides proves equality of cardinalities. The six observed grades do not change on a grant or a refusal, so each flagged row has the same multiplicity in either model. Projecting further proves equality for every smaller aperture.

## Size and replay

For each directed label every one of the 240 possible N matrices is reached. Starting at either witness, the checker closes under the pair changes above and all spectator permutations. Any permutation of grades is attainable by three-hit swaps along edges of the connected comparison graph, as in Report 52. Once N is fixed, all 64 choices of h are possible by turning the actor onto individual spectators. Such a turn changes just that entry of h while leaving N fixed. Replacements for blocked hits justify these reachability arguments in either model.

The two rules disagree on exactly 15,360 ordered comparison tables per label. Using the independently stated Report 52 frame count of 348,364,800 per table gives **299,649,466,368,000 different labelled decisions** across the whole orbit. This last numerical multiplication alone uses the earlier frame theorem. The sharp projection threshold is independent of that count.

Run `python3 -B catalogue.py | cmp - checks.log` with Python 3.10 or later. Use `python3 -B catalogue.py --history` for the additional Report 51 shape check in a checkout containing the earlier edge data.
