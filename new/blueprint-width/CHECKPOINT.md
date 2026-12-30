# What survives a complete reading?

There are two distinct savings. A shared pattern of overlapping origins can make a whole-word constraint cheap. Once any complete word has been established, the future needs only that word and the two totals for each possible last stop. Both use existing prefix XOR and conditioning. [Rust](src/checkpoint.rs) · [tests](tests/checkpoint.rs) · [results](evidence/checkpoint.txt).

## Remove overlaps before counting

Cancel duplicate origins within each draw by XOR. Suppose the nonempty current origin sets agree. Let a be their least origin, O the common set, and P[i] the parity of the number of contributing stops longer than i. Extend P by zero outside [0,L). After subtracting the known translation, the word is

    y[x] = XOR over l in O of P[x−l].

At x=a+i the term from a is P[i]. Each other term is already known because x−l<i. Thus each P[i] is uniquely determined in increasing i by XORing y[a+i] with the earlier terms. No matrix inversion or choice of a hidden stop is necessary. The recovered P gives exactly one required parity per threshold. Reconstruct the other requested sites to ensure consistency. A valid leading window does not guarantee a valid tail. A missing pivot window uses the ordinary sweep.

[Alignment.lean](lean/Alignment.lean) proves `prefix_requirements` and a concrete failed tail. [Axioms](evidence/alignment-lean.txt). This applies to **arbitrarily many overlapping origins**, even when they would create many partially evaluated rows in a direct scan. It adds polynomial work in the number of sites and origins. It cannot remove separate dependencies already retained from earlier readings. In one complete 1,283-site test with 257 overlapping origins and 18 independent draws the sweep peaked at 19 states.

## Discharge all prior observations at a complete word

Let C include all earlier restrictions and agreement with the supplied complete word y. For each last stop j, collect the count and mass of histories satisfying C and ending at j. In [checkpoint](src/checkpoint.rs), the held-out label contributes constants to each equality. As j increases, each threshold toggles its row exactly once. Evaluate the remaining sweep and multiply by the held-out bin's own count and mass. A fresh stop has bin (1,w[j]). A previously collapsed record can have arbitrary nonnegative bin pairs, including an unreachable (0,0) or a reachable (n,0).

Replace the old record by fixed y and those bins. Every future reuse of the last stop has the same effect within a bin. Every fresh draw supplies the same outgoing alternatives within it. No earlier label remains available by the existing interface. Addition distributes through the two update factors. [Checkpoint.lean](lean/Checkpoint.lean) uses the previous [continuation semantics](../blueprint-dec21/lean/Joint.lean) to prove `collapse` and `resume` for any finite future program on the remaining key. [Axioms](evidence/checkpoint-lean.txt).

**The converse is operational.** Suppose one permitted continuation reuses the last length at origin zero and exposes single-site count and mass. Write T[0] for the current total pair. Let T[i+1] be the pair for disagreement with the known word at site i. Disagreement is exactly j>i. Consequently

    bin[j] = T[j] − T[j+1]       for j=0,…,L, with T[L+1]=(0,0).

Thus every bin is observable by exact readings. The Lean results `probe_eq`, `read_bin` and `recover_from_sites` prove the identities with natural subtraction. In the unbounded-index statement all probes are available. For stops bounded by L the remaining tails are zero. This proves informational sufficiency and necessity for this observation family. It does not require this storage layout, or make a selection.

**Complexity.** Collapse performs L+1 conditional evaluations of the remaining instance and stores L+1 integer pairs plus the known word, with increasing bit precision. Charge L explicitly for this option. For a polynomial sweep bound between full readings, an arbitrary number of such checkpoints stays polynomial in the explicit program and data. One useful case allows any number of intermediate tests and wirings but at most a fixed number k of fresh stops between complete readings. There is at most one inherited stop. Even without exchangeability, at each cut every reachable residual state is represented by some assignment of those k+1 lengths. Hence at most (L+1)^(k+1) such states occur. The implementation can retain zero-weight or zero-count entries, all of which still arise from formal stop assignments. No bound on the number of sites read is used. Large exchangeable populations obey the different bound in the [main note](README.md).

The direct comparison retained the unabridged conditions on one branch and reloaded the collapsed record on another. All 31,104 continuation comparisons agreed. A separate test repeats the collapse 40 times, including instants when the visible word is completely restored and the hidden stop is still needed.
