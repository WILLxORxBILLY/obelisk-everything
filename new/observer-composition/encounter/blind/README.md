# Can the comparison graph choose the whole continuation?

[Checker](verify.py) · [Exact signatures and exhaustive exclusions](checks.log) · [Receipt theorem](../../REPORT-49.md) · [Return theorem](../../REPORT-50.md)

**An isolated exchange cannot even choose its second and third directions autonomously.** Nevertheless a single anonymous admission rule on the eight can carry a six-hit exchange through to a newly legal encounter, with two arbitrary opening choices and a uniquely determined suffix. The sharp total lengths through the exchange are ten hits in E and nine in U for the terminating service below. The principal pair recovers both grades. Existing spectators change. The record is produced during the exchange.

## An obstruction before completion

Use the current comparison graph only. An anonymous rule commutes with all permutations of residents. If it specifies a unique ordered contact, both ends must be fixed by every automorphism of the graph. At either opening no such directed hit exists. Choosing the first actual hit is therefore an independent occurrence.

For a hitting pair x,y the first two alternating hits give respectively $(x,x+y)$ and $(y,x+y)$. Every opening edge in the two banks can be reversed by an opening automorphism. Apply it to the other six positions, leaving the two positions fixed. This identifies the first and second graphs, since the reversal interchanges x and y and preserves their sum. A memoryless equivariant rule would prescribe the same direction on that pair at both cuts. The exchange requires opposite directions. The checker verifies the relevant isomorphisms for every ordered opening hit. More generally the argument applies at any reversible edge of any opening. It blocks unique direction choice, even granting that a new step will occur. At the third hit the two opening values have merely swapped, giving the very same anonymous opening.

## A stateless permission law using ordinary incidences

Allow a serial positive hit only when its actor i and recipient j pass a fixed test on the present roster. Write $d_i$ for current degree, $s_i$ for the sum of the degrees of the neighbors of i, and $c_{ij}$ for the number of common neighbors. Admit a hit exactly when

$$ (d_i,d_j,s_i,s_j,c_{ij}) $$

belongs to the 21-element set in [checks.log](checks.log), using the five rightmost numbers. An equivalent definition of the set is to collect the current signatures just before every call in these two traces, from the actual E and U openings. The displayed names are used to construct the constants only. Each ordered pair uses the same predicate for the whole run. There is no runtime trace index or stored slot designation.

| Opening | Through the sixth hit of the principal pair | Next and last |
|---|---|---|
| E | 01 12 37 10 01 07 10 01 25 10 | 12 |
| U | 01 12 10 01 06 10 01 17 10 | 12 |

At opening all 24 E hits and 32 of 40 U hits are admitted. Exactly the exceptional twin edges of [49](../../REPORT-49.md) are excluded in U. After **any** first hit exactly the two outward handoffs newly enabled by that hit are admitted. Either can occur. From then on every reached cut has a unique admitted hit through the final response, and the next set is empty. Infinite waiting remains allowed. For each bank the checker proves this by enumerating the 48 or 128 opening automorphisms, verifying that their images exhaust all 48 or 64 allowed launch triples, and replaying every image with a fresh computation of all 56 directed predicates per cut. Relabeling the whole graph carries every calculation along with it.

The projection onto the two first participants is precisely 01 10 01 10 01 10. No other call writes either participant. At their return the first handoff pair 12 can actually hit again, although their opening incidence was zero. In the displayed binary coordinates the recipient has grade 7 on E and 8 on U before that response. On each trace, removing all side contacts or removing all principal contacts while offering the others in order leaves 12 silent. This is joint causal dependence under those interventions. The last principal contact alone writes slot 0 and cannot change the raw 12 incidence. The graph rule selects 12 on the restored cut.

## Why the lengths are sharp

Fix the first two opportunities as above. Require that after these choices the current unlabeled graph alone determine a unique next directed hit at every step until quiescence. Require exactly six alternating principal hits, no other write to either principal, and the same handoff 12 immediately following the sixth hit, then quiescence. Other directed positive calls are unrestricted. This intentionally grants arbitrary current-graph tests for the lower bound.

A graph isomorphic to an earlier cut cannot recur. At either opening choice the permission set has size greater than one, incompatible with a deterministic suffix. Within the suffix an isomorphic repetition forces continued repetition by equivariance, contradicting termination. Each next directed hit must have both ends fixed by the current automorphism group. The checker starts at the actual two-hit handoff and branches over every such positive directed edge, allowing only the correct principal direction when writing a principal. It rejects repeated isomorphism types and prunes when fewer opportunities remain than required principal hits. Every candidate through length nine on E and eight on U fails, even before testing quiescence after the final response. The displayed rule attains the next lengths. Run:

~~~sh
python3 -B verify.py | cmp - checks.log
~~~

## Sharp boundary of the claim

The graph filter is an additional permission law. A centralized computation could read the 28 unordered incidences and use integer counts and the fixed signature list. No cost-free physical access to those values is implied. A receiver limited to the one present pair bit sees only one on every positive edge and cannot perform this selection. Serialization and enforcement matter. The construction assumes neither a named route nor a sign-sensitive receiver, but it does require that only enabled moves occur. It makes no move compulsory.

For an adversarial control, ignore the filter and replay the displayed prefixes as offers, deleting arbitrary subsets. In E delete attempts 5 and 10, in U attempts 4 and 9, counting from one. All eight ordered terminal grades agree with the corresponding full prefix. The remaining four pair contacts cancel by backtracking. The checker tests every deletion subset, finding precisely this one nonempty deletion per trace with complete ordered agreement. Even the same next permission and its actual successful execution cannot certify the historical reversal if competing routes are allowed. This exposes exactly where the physical premise would enter.
