# Direct continuation of cccd56c7 • Review Codex Sessions

The cycle in Six.obl was 001011212202, with 0,1,2 denoting the three nonzero charges. Keep its infinite readings, demand a reusable output for every pair under the same pointwise turn, pay for every distinct future. One closure step gives 27 sequences. Their first three letters are free. For every subsequent fourth letter use

    w = x − y + z − 1   (colors modulo three).

Every shifted original and every pointwise turn obeys this affine recurrence, since the turn is −u−v and −2 = 1. Distinct triples suffice and are necessary. The least closed extension thus has 15 additional futures and three orbits. No splitting into hidden states can restore single-orbit transitivity.

Four actual residents storing the next four letters suffice by the six writes 01 10 12 21 23 32 (actor first). Three would use every assignment, including fixed monochrome banks. There is no constant trajectory. A fixed all-positive word needs **ten** residents. The attached witness is a one-round address program with 100 hits on each of 27 actual encodings.

For the lower bound take the set of all admitted banks and all their forward iterates. Its finite forward map is a permutation, since each specified turn is reversible. Regard each slot as a function on this set into the binary charge plane. Every positive write adds functions by XOR. Their binary span U is invariant under advance S. It contains the span V of all shifted visible readings. Across the 27 futures, V has dimension eight, with exactly twelve nowhere-zero vectors, in four disjoint additive triangles. Those small claims can be checked by 256 subsets in core.py. Pullback to additional hidden states changes none of them. On V the map S^4 rotates the three colors and S^4−I is invertible.

If dim U ≤ 9 there is at most one extra dimension. If present choose its representative h fixed by S^4, since the quotient action is trivial and S^4−I invertible on V. A function h+v, v in V, is nowhere zero only when h and v have disjoint supports covering every case. Wherever both are nonzero they must coincide somewhere along four-step iterates. At a case supporting h, all outside functions thus agree. Two outside functions cannot add to a nowhere-zero one. Nor can an inside and outside function legally add, since the result would be outside and would have to agree with its outside summand there. Consequently the visible slot stays in its triangle under every positive write. Its required successor lies in a different one.

Run python3 core.py and python3 compiler.py with assertions enabled. witness.json stores binary charges in consecutive low pairs of bits ordered by L. The address word was found by search. Only the role count is claimed optimal for the positive implementation. No physical occurrence, unrestricted native program lower bound or novelty priority is asserted.
