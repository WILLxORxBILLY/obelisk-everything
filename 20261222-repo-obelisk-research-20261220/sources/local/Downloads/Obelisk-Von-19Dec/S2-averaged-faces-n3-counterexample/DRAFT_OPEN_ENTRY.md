# DRAFT for OPEN.md (not applied — obelisk-v7 is read-only until Will authorizes)

Format follows CANON.md "assumption stripping and collision loop". Evidence classes use OPEN.md's vocabulary; the last step
(exact vanishing at the algebraic point) is NOT done, so the class is "exact elimination over Q; rank deficiency numerical to 300 digits".

## 11. The averaged-faces lemma is false at n = 3 (supersedes the "do not retry" of route 10)
**Forced.** Single-sheet PBH for all n; SheetsDisjoint n proved at n = 2..10 (v7) and 11, 12 (scratch, standard axioms);
at n = 2 with rings (1, a) and averaged faces, Res_λ(f_E, f_I) = −4a³(a−1)⁴(a+1)², so no real a > 1 gives a shared eigenvalue
(S2 holds on the whole n = 2 family; exact over Q).
**Supplied.** Strict ring increase and face averaging are NOT enough at n = 3. Collision: rings (1, a, b),
a ≈ 4.368125066122962672410741923268800161945, b ≈ 24.21758396152214904552342887008266695888; shared real simple eigenvalue
λ ≈ −3.5154324244408738682; a nonzero pair (u, v), both parts nonzero, with triP(u) = −triP(v) exactly, i.e. identical sensor record
to the zero state. The stacked 15×12 system has σ_min = 1.2·10⁻²⁹⁹ (next 1.54, largest 167) at 300 digits.
**Elimination (exact over Q).** D = Res_λ(f_E, f_I) factor (32,19) and T = main factor of Res_λ(f_E, J) of degrees (48,37)
reproduced; Res_b(D,T) computed exactly by integer evaluation + finite differences (degree 1548, 15 s, no primes; held-out
checks pass); factors of degree 951, 64, 18, 10, 5, 2, and linear ones; 109 real roots a > 1; 28 real common (a,b) with 1<a<b;
27 have σ_min/σ_max ≥ 1.7·10⁻⁵; the one with σ ≈ 10⁻³⁰² lies over a root of the degree-64 factor.
The factor (4,4) of Res_λ(f_E,J) (homogeneous: a⁴+3a³b−13a²b²−15ab³+4b⁴) gives 4 candidate points, all full rank.
**Minimum repair.** Open.
**Next irreducible reduction.** ∀n, the grid rings (1,3,…,2n−1) are not in the failure set F_n of the averaged-faces family.
Obstruction: F_3 is non-empty, so no argument valid on the whole family proves it; it must use the grid values.
Not done: exact algebraic certificate of the blind point; classification of degenerate adjugate cases; n ≥ 4 families.
Witnesses: engine-style scripts and logs in this folder (n3sys.py … scrutiny.py), figures fig1–fig4.
