# The Parity Gap Theorem

Suppose X, Z and Y each have N recorded bits, with x, z and y yes answers. Allow arbitrary permutations of the three columns independently. An effective profile can answer all three questions together exactly when the row is one of 000, 011, 101, 110 in that order of coordinates. This is the model assumption, including availability of the neutral profile. Each even row therefore needs one profile. Each odd row needs at least two, and two suffice when switching is allowed. Use the unique profile giving the first two answers, then any profile giving the last answer.

Let S = x + z + y, M = max(x,z,y) and

    L(x,z,y) = max(S mod 2, 2M − S, S − 2N).

The possible counts b of rows that require different profiles are **all integers of parity S** from L(x,z,y) through N − L(x,z,N−y), inclusive. The sharp lower fraction for N > 0 is L(x,z,y)/N. For N = 0 the only count is zero. For example, x = z = y = 1 with N = 3 forces at least one odd row by parity alone. One alignment gives 111, 000, 000 and another gives 100, 010, 001.

This quantity is invariant under separate permutations of the records. It measures an obstruction to a common-profile explanation of every row in any alignment. These data alone do not establish persistent individuals, physical transitions, or a common generating distribution. The parity term concerns integer records and can vanish when all counts are doubled.

## Why the integer witnesses suffice

`Pair N x z p` records an intersection size t. For any two yes sets of sizes x and z, their intersection satisfies 0 ≤ t ≤ min(x,z) and x + z ≤ N + t. Their symmetric difference has size p = x + z − 2t. Conversely, allocate four disjoint blocks of sizes t, x−t, z−t, N−x−z+t using ordinary integer arithmetic. Assign the first block both bits, the next two only the respective bit, and the last neither. These are nonnegative sizes summing to N.

Now let P be the symmetric difference of those two sets. The second witness in `Coupling N x z y b` specifies an intersection j of P with the Y yes set. Choose j positions inside P and y−j outside it. The second pair's inequalities guarantee enough positions in both places for **any** P of size p. The symmetric difference of P and Y has size b and consists exactly of the odd rows. This proves equivalence in both directions between the integer model and anonymous alignments.

## What Lean checks

`Anonymous.lean` proves the integer model's full range, attainment of both endpoints, and minimality. The set construction and profile interpretation above are mathematical arguments outside Lean. The proof of sufficiency uses p = max(|x−z|, |y−b|) and verifies that both intersection counts exist. Complementing the Y column explains the upper endpoint.

From this directory run

    lean --version
    shasum -a 256 Anonymous.lean
    lean -j2 -DwarningAsError=true Anonymous.lean

`Anonymous.log` records the version, checksum and axiom reports.
