# E-studies-038

## What this pack is

- One file: `3-studies/outside-problems/em-p12-p13-css-kms/p12-css-permutation-groups/source/main.tex`, part 1 of 2.
- It is a quantum error-correction paper, "Achieving the limits of automorphism gates", by Jin Ming Koh, Shayan Majidy and others.
- The archive gives no date. The text cites 2026 work.
- Speaker label on every claim is `unclear`. The paper has named human authors and says AI models drafted some candidate proofs (029). The label bears on nothing.

## The algorithm

This half of the paper says nothing about Obelisk, otherness, charge, force logic, the cone, the 32 words, memory or the language. It states no Obelisk procedure. It adds, changes and corrects nothing about the algorithm. It sits in an "outside-problems" folder. Nothing I read says how it is meant to bear on Obelisk, and I have not made up a link.

## The study

**Question.** How much logical computation can be done with cheap "automorphism" gates (single-qubit Clifford gates plus moving qubits around)? How many physical qubits does that cost? (001)

**Result.**
- For three or more logical qubits, the largest group is all addressable S and CX gates, and codes reach it (002). It is far smaller than the full Clifford group, but one suitable extra non-Clifford gate gives universality (003).
- Small cases differ: at most 6 at one logical qubit, 72 at two (006).
- For CSS codes that are not self-dual the maxima split cleanly: S and CZ from single-qubit gates, CX from permutations, both together (007). Dropping CSS does not raise the ceiling (008).
- Reaching the maximum costs exponentially many physical qubits (004, 017). Diagonal gates cost only polynomially many (019). So the cost divide is diagonal against CX-type, not Clifford against non-Clifford (005).
- No-go results: no addressed Hadamard-type gates on indecomposable CSS codes (011), and no self-dual phantom codes at three or more logical qubits (015). The first fails for decomposable codes or non-CSS bases (012). Workspace codeblocks can get around it on some codes (013).

**Status.**
- Proved, on the paper's own account: the maxima, the qubit lower bounds and the no-gos. I did not recheck any proof.
- Computed: the four-logical-qubit case of the exponential bound, by exhaustive computer check (018).
- Open: whether self-dual permutation bounds are reached for six to eight logical qubits (016); costs of smaller gate sets at a chosen distance (022); general non-diagonal non-Clifford gates (023); a proof without finite-group classification (024).
- Refuted: nothing of the paper's is retracted in this half.

**What had to be supplied.**
- Restrictions: many classifications need indecomposable codes (009). The level-three-and-up cost bound needs diagonal physical gates (020).
- Outside theorems: a recent classification of large maximal subgroups (025). The text also leans on Albert's classification of bilinear forms, Zsigmondy's theorem, group tables, earlier phantom codes, and an earlier bound covering distance above one.
- Methods: the all-or-nothing rule (010), turning some gate groups into pure permutations (026), and induction on the number of logical qubits (027).

## Contradictions and corrections

- I found no contradiction in the main results.
- One qualification to read with "tight": the lower bounds are matched exactly only at Z-distance one (021).
- Two slips I noticed: "transversal gate" where "permutation gate" is meant (030), and a cross-reference to the wrong theorem (031). Neither appears to change a result.
- The authors note a parallel work they learned of late (028).

## Not read or not settled

- I read all 6513 lines of the pack. The pack itself skips repeated paragraphs, so line numbers have gaps.
- Part 2 of 2 is not in my pack. It should hold the rest of the automorphism proof, universality, cost proofs and code constructions.
- Beside the source folder are `CSSPermGroups.lean`, `CSSPermGroups_base.lean` and `Probe.lean`. They are not in my pack and I did not open them. So I cannot say whether any result here was machine-checked.
- The figures are referenced but not in the pack.
