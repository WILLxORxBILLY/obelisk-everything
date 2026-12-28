# Exact mod-16 Walsh digits and feedback controls for S₄

Let S₄ be the satisfiability indicator of the complete four-variable sign template. Coordinates are ordered as in `../s4-top-four/target.json`: four lexicographic triples of variables, with eight signed clauses per triple. Define W(t)=Σ_A (−1)^(S₄(A)+t·A). Since S₄ has odd truth-table weight, W(t)/2 is an odd integer for every t.

## Exact formula at every frequency

For each assignment x∈F₂⁴, let Cₓ be the four activation coordinates corresponding to the clauses violated by x. For a nonempty subset X of the sixteen assignments write U_X=∪_{x∈X} Cₓ and D_X=[32]\U_X. Inclusion-exclusion of the sixteen survival events and the Fourier sum over the free activation bits give

    W(t)/2 ≡ Σ_{∅≠X⊆F₂⁴, t∩D_X=∅} (−1)^|X| 2^|D_X|  (mod 16).

The additional contribution 2³¹·[t=0] vanishes modulo 16. Terms with |D_X|≥4 vanish as well. `walsh.py` enumerates the 65,535 nonempty X, groups by their exact D_X, expands the condition t∩D=∅ as ∏_{i∈D}(1−tᵢ), and reduces integer coefficients modulo 16. It returns the following identity for **all** t∈{0,1}³²:

    W(t)/2 ≡ 7 + 10 Σᵢ tᵢ + 4 Σ_{{i,j}∈E} tᵢtⱼ
                    + 8 Σ_{{i,j,k}∈T} tᵢtⱼtₖ     (mod 16).

All sums here are integer sums, and tᵢ∈{0,1}. The exact 64 pairs E and 288 triples T are given by the masks in `walsh.json`. Every coordinate has four neighbors in E and occurs in 27 triples in T. The 32×32 alternating adjacency matrix of E has F₂-rank 16. Reducing modulo 4 yields W(t)/2 ≡ 3+2 parity(t) (mod 4). Thus the normalized quotient is odd everywhere and its mod-4 sign phase is affine. More specifically, put δ(t)=1+parity(t) mod 2 and define δ₂ by W(t)/2 ≡ (−1)^δ(t)+4δ₂(t) mod 8. Expanding the sign as −∏ᵢ(1−2tᵢ) shows δ₂ is the quadratic form with the 432 pairs outside E. The exact comparison in `walsh.py` identifies those pairs with the target H₃₀ omission matrix. Its polar rank is 32 and its square is I. This links the signed mod-8 digit directly to the degree-30 ANF layer in the given coordinates.

The finite computation checks the expanded identity on 1,002 frequencies and separately checks the untruncated inclusion-exclusion sum at five frequencies. The equation for all frequencies follows from the inclusion-exclusion and polynomial expansion, not from those sampled checks. `walsh.json` includes every nonzero signed missing-set count and every polynomial coefficient so the integer computation can be reproduced.

## Feedback controls

`feedback.py` reads the five explicit 6-input, 5-AND shared-wire DAGs found in the previous study. For each it computes all 64 Walsh values, the top omission-pair matrix, and the triple-incidence parities from the full truth table. All five have odd W/2 at every frequency, a top coefficient of one, a zero next layer and full-rank pair matrices. All five fail the extra conjunction that the pair matrix squares to I and that all pair-incidence parities of the cubic omission layer vanish. Their six-bit incidence vectors are 010001, 101011, 011001, 110010 and 000001. These are exact controls, not a census of feedback circuits.

For a supplied two-object incidence-record example, core finite, local recovery and local orthogonal_panel identify the collision and its one-bit repair; `native.json` includes the core replay digest. This finite record uses the six-coordinate feedback control and the explicitly supplied all-ones incidence pattern. It does not establish a relation between that six-bit function and S₄.

## Proof boundary

The mod-16 identity and the five feedback checks do not constrain every unrestricted 31-AND DAG computing S₄. In particular, no contradiction with its shared-wire Walsh expansion is established. No 31-AND DAG matching the four actual S₄ layers is constructed, and no general exclusion is proved. This run did not complete the full native Obelisk workflow or kernel-check the new Walsh identity. Earlier files and receipt manifests are left intact. No Lake build was run.

To reproduce, run `TMPDIR="$PWD" PYTHONDONTWRITEBYTECODE=1 python3.12 -B walsh.py`, `feedback.py` and `native.py` from this directory.
