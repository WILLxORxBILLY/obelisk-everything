# One change with a silent marker

[Proof boundary being attacked](../discovery-self/DIRECT.md) · [Constructor and test](history.py) · [Native update](history/Carry.obl) · [Results](history/history.json)

The previous two-product lower bound assumes that at every grade the bit means the order of its occupied points up to a **grade-only** complement. The actual sign contract observes it at completed returns. Let the reference also depend on progress already required for legality.

## Derive the cut

Let R be the two roles available at the root. Let P meet R and its complement once each. Such a transversal exists without any role order. For a concrete representative count the distinct child history codes per incoming role in the [original atlas][atlas]. Select the smaller cardinality in each pair. The counts in archive notation are 30,22,41,28,17. The unique silent role is identified by unchanged grade. This gives R={A,C}, P={A,B}. The selection commutes with all 120 permutations of the five ports and arbitrary bijections of the history codes. The choice of smaller cardinality is a convention. The proof works for every transversal. Without the code asymmetry, root-preserving swaps move every transversal.

Set s=1 initially. The four leaf bits x indicate current occupation. Let u be the change of leaf bits, one-hot for a move and zero at the marker. Update by

    s' = s XOR (parity(P & x) AND parity(R & u)).

No marker predicate occurs. This assumes a completed transition delta. For undo use exactly the same expression and XOR the indicator that the undone letter belongs to P intersect R. Indeed the parent has occupation x+u and the two dot products on u multiply to that indicator. On denials both delta and correction are zero. The price of producing these inputs from requests is separate.

## Why this works

Each active role occurs twice. Ignore pauses. Its two occurrences have opposite position parity since the centre alternates occupancy and the leaf toggles only on its own moves. Thus each chord has an even number of intervening endpoints, hence an even number of crossings. For distinct i,j the parity of i before j is the crossing bit. For equal roles it is one.

Expand the accumulated product. Initial occupation cancels because each command count is even. Equal-role terms contribute one from the unique intersection. On distinct roles the coefficient is the binary determinant of their two membership labels in P and R. The four roles have the four distinct labels. This counts precisely the crossings among the three nonzero labels. All crossings incident to the remaining role sum to zero by even degree. Therefore the accumulated product is **one plus crossing parity**. Initializing to one gives exactly the terminal answer by the [transport theorem](../discovery-self/TRANSPORT.md). No sign table enters the formula. The spare constant comes from fixed role multiplicities. For arbitrary closed words this argument need not hold.

The same proof derives the labels. On the binary cycle space of crossing graphs equality with total edge parity requires odd coefficient sum around every triangle. Determinants of binary labels sum to one on a triangle iff its labels are all different. All four labels are required. The root pair is already one coordinate. The second must cut it and its complement. This sufficient cycle-space requirement makes no claim that all graphs are physically realized.

## Checks and limitations

Swift refinement of the actual live prefixes gives 60 forward legality classes. Adding this accumulator produces exactly the original 85 signed classes. In particular no extra forward classes are required. Pop still uses the full history record. Native force, covers and derive check 460 directed successful edges including 24 silent pushes and their inverses. Swift reports minimum four probes among the two factors, correction and prior bit. At least one product is needed for a fixed additive forward update on x and command. AACBEBDDC and ABCAEBDDC have identical aggregate grade and command parities but opposite signs, ruling out every affine increment with a fixed terminal offset.

With the [pinned tools](../discovery-self/README.md#reproduce) and CORE and OBL exported as in [the previous run](../discovery-self/REUSE.md#native-replay), run from here

```bash
tmp=$(mktemp -d)
OUT="$tmp" python3 -B history.py
diff -r history "$tmp"
```

CPython 3.12.14, exit 0. This first test takes the already executed edge as input. A full implementation must derive the selection, zero delta on denial, and pop correction, and account for predicate gating at nonterminals.

[atlas]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/evidence/atlas.json
