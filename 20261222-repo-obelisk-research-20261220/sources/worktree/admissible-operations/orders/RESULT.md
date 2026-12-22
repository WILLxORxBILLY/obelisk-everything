# Which collection can eight participants realize?

Only the original of the two [candidate collections](../Adjacency.md) can run from the specified eight charges. It returns them to their original positions after 72 exchanges. Every ordering of the alternative fails, including with the two roles left free at every step.

## Record and operations

The eight simultaneous charges are the independent basis masks 1, 2, 4, 8, 16, 32, 64, 128, in that order. The alternating comparison has row masks 102, 121, 193, 130, 34, 211, 167, 108. The inventory of 72 distinct charge values describes a whole proposed cycle. Only eight are present at each step.

Each candidate lists 72 distinct triples. To use a triple choose two of its members x and y currently present with B(x,y)=1. Keep x and replace y by x XOR y. Each triple is used exactly once for a complete run. No other actions or outside charges are allowed. A run may choose any available unused triple. It has no prescribed first exchange or continuation. The most permissive test drops every actor mark. It does not even require a return to count a completion.

## A proof covering all orders

Start with the initial eight and indefinitely retain every charge produced. Allow any two members of an alternative triple to add the third. Permit arbitrary repeats and ignore the comparison test. This overestimates physical availability. Each actual run stays inside the resulting set by induction, since each newly produced value comes from two already present.

The successive sizes are 8, 15, 20, 24, 30, 35, 40, 43 and 46. Of the alternative triples, 38 lie inside that final set, 24 have just one member inside, and 10 have none. No triple can introduce a first value from outside. In particular, the triple {15,64,79} requires two members but can supply only 64. This rules out every ordering, even with unrestricted repetition of the supplied triples. Simultaneous groups that require all inputs present before each group obey the same bound.

[Probe.lean](Probe.lean) proves closure of the explicit set and the impossible necessary condition in noOrder, using an inductive derivation with all three choices of output. The original theorem checks the actual actor and target positions, the positive comparison, the complete triple sequence and the final ordered eight charges. These are kernel checks under Lean 4.36.0. The sizes, histograms, exhaustive path counts and broader forward search below are computational results.

## Exhaustive order search

| Actor and target choices | Distinct states | Maximal paths | Longest path | Complete paths |
|---|---:|---:|---:|---:|
| Both fixed by the proposed triple orientation | 3 | 1 | 2 | 0 |
| Actor fixed, either target | 2,894 | 183,183 | 32 | 0 |
| Any ordered pair in a triple | 797,620 | 5,615,400,773 | 32 | 0 |

The [search](../order_search.py) stores a set of eight present charges and a mask of unused triples. XOR replacement is an invertible elementary operation on an independent basis, so all eight values remain distinct. The two input values identify their carriers uniquely. Position names do not affect the allowed moves or completion test. Every legal step consumes one mask bit. Recursing on all such steps and adding suffix counts therefore counts all paths exactly, including prefixes leading to the same state. The counts include different assignments of roles. Each terminal path stops when no unused triple can fire.

[Oriented](oriented.json), [fixed actor](fixed.json) and [free roles](free.json) contain the histograms and one longest witness each, as ordered input charge pairs. [Fixtures](fixtures.json) preserves both candidates, the closure and the positive control.

## How far uniqueness extends

A separate search supplies no collection, no 72-value inventory and no starting contact. It does supply the forward handoff rule. After a acts on b, b must act next on a newly opened link. Generate from all 30 directed positive contacts of the preparation. There are 566 distinct states consisting of the comparison graph and proposed directed contact. Removing states with no remaining successor stabilizes after 13 rounds with 24 states. Only 0→1 survives among the starting contacts. Each survivor has exactly one surviving successor. This forces the original cycle for indefinite forward runs, with the full charge return checked separately. The projection is sufficient because the comparison update and fresh-contact condition depend only on that state. Without this handoff rule the exhaustive exclusion still holds for the alternative. The two-candidate test does not classify every conceivable collection under bare availability.

On the two abstract proposals before requiring execution, the same initial reading leaves their identity ambiguous. Directly by Obelisk.recovery_iff_constant_on_fibres, an extra observation recovers the proposal exactly when it separates the two. Whether 15 is derivable in the relaxed closure is an attaining bit. Choose the original when true and the alternative when false. This is a test of a supplied proposal. Restricting the domain to realizable proposals among these two already leaves a singleton. The separate use of ObeliskSearch.memory_iff concerns arbitrary probe additions to singleton charge tests.

## Reproduction

From the parent study folder run `bash orders/check.sh` and `PYTHONDONTWRITEBYTECODE=1 python3 orders/replay.py`. The [replay](replay.py) verifies the 68 common triples, the earlier failed third step, both compatibility equations and the eight-carrier execution. It runs the checked [native comparison request](comparison-request.json) and compares all 72 profiles against the eight basis probes. The [receipt](comparison-receipt.json) covers these comparisons. The order search uses independent Python code. No frozen checkout is built.

The earlier four-cut search reproduced cuts 2,21,38,57 and permutation 2,3,0,1. The original actor-free fixture returned 395,680,300 nodes and two reverse solutions. Its saved verification script ends with a recursive self-call, so replay only the preceding lines with `sed '$d' verify-roles.sh | bash` from the study folder. The frozen input is unchanged.
