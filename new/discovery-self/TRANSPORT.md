# Remove the supplied sign rule

[Generator](transport.py) · [Outputs](generated/transport.json) · [Separate verification](verify_transport.py) · [Orientation and quotient table](orient/orientation.json) · [First reconstruction](RETURNS.md)

The first reconstruction selected the least rank with a varying chord statistic. This second generator never evaluates that statistic. It asks when the original turns, acting on the same two-element state, can exchange the two points while returning the unordered state unchanged. The final binary readout reports which of the two possible permutations actually occurred.

## Why the two points are intrinsic here

Under the independent, fully exchangeable roles of [the first reconstruction](RETURNS.md), the grade orbit consists of two-element subsets of d+1 points. At d=4 each pair of distinct states compares positively precisely if their edges intersect in the complete graph on five vertices. Each four-clique is a star. Indeed three intersecting edges without a common endpoint form a triangle, and no fourth distinct edge meets all three. Thus the five points are reconstructible as the five four-cliques. Each state belongs to exactly two. The [verifier](compare.py) checks this on the ten actual grades. Turns act on these cliques as the corresponding centre-leaf swaps, so carrying their identities requires no chosen geometric coordinates.

For two roles the active swaps move occupied points through a three-vertex path. They cannot pass each other. For four roles a spare leaf allows the two occupied leaves to exchange by six active moves, with the unordered state restored. The generator searches the ordered states directly. The first even dimension with this ambiguity is four. This chooses a threshold by **loss of identity under a closed trajectory**, without asking for both signs in a word table. The threshold question itself remains a declared goal.

The silent middle marker is treated as a pause for point transport. The marker fixes the occupied grade then. It need not extend to a permutation of the five-point geometry, and preserving its point identities is an explicit convention. The live motion test works before inserting it.

## Theorem for arbitrary closed active walks

Order the centre first and the leaves in any order. At a step swapping the centre and leaf i, exactly one is occupied. The orientation of the two transported points relative to sorted order flips precisely if the stationary point is on an earlier leaf. Thus the flip bit is the XOR of current occupancies of leaves j earlier than i.

Each moving step toggles its own leaf. Expand the flip sum over the walk using initial occupancy plus the parity of earlier visits. For a closed walk every leaf count is even. All initial occupancies cancel. What remains is the parity of pairs of positions with earlier letter smaller than later letter. The total number of unequal-letter pairs is even, so this is also inversion parity. For two occurrences per letter it is exactly crossing parity. The terminal answer is independent of the auxiliary ordering, even though intermediate orientation bits can change with that ordering.

This proves the agreement with the terminal phase of the [original compiler][source] for closed active walks with a passive marker. It makes no claim about physical phase on a host. The theorem is mathematical. The executable audit additionally compares 2,782 shortest walks across dimensions 2, 4 and 6 for one start each, plus all six starts in dimension four.

## What the bit actually costs

On the 231 live histories, the ordered pair occupies 20 values above 10 grades. The 60-class legal forward record already determines the unordered pair. Adding relative orientation gives **exactly** the 85-class signed forward record, checked against every archived signed class. Just 25 legal classes split in two. Swift minimum repair reports one bit. Since a split exists no zero-bit repair can suffice. The 85-state result agrees with the older phase computation. The new result identifies that repair with the transport of the two incidence points, without any terminal sign table in generation.

A direction-specific update toggles the stored bit by a linear reading of the grade. It costs zero further products if the command dispatch is free. A single uniform update taking the command as input poses a different pricing problem.

## Replay

Use [the pinned exports](REUSE.md#native-replay). The first stage imports the local generator module with bytecode disabled. It calls only its comparison, domain and shortest-path operations. No controller inputs enter it.

```bash
tmp=$(mktemp -d)
python3 -B transport.py > "$tmp/transport.json"
cmp generated/transport.json "$tmp/transport.json"
OUT="$tmp/check" python3 -B verify_transport.py "$tmp/transport.json"
diff -r orient "$tmp/check"
```

CPython 3.12.14 and the pinned Swift core, exit 0. This was a post hoc design after inspection of the original experiment. The law selects neither a real-world actor nor an instruction to remember identities.

[source]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a8f616930531aa8a045c90148ec1ff682c5fbce/new/blueprint-derive/compiler/closure.py#L19-L30
