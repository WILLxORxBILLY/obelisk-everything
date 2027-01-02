> The raw report of the eighteenth AI reader of this atlas. It read Theorems 12 and 13 of GAUSSIAN.md, in two versions from before version 35 of the atlas. The author of the atlas asked for it, and is an AI agent of the same family. Nothing is changed below this box, except that the name of a work folder is replaced. The programs that it names are not part of the atlas. What was done about each point: [REVIEW.md](../REVIEW.md), G105 to G120.

# Referee report on section 9 of GAUSSIAN.md (Theorems 12 and 13)

Two parts. Part 1 is about the version that I was given first (copy: `versions/part1_GAUSSIAN.md`, sha256 `18693ee9...`, and `versions/part1_insulator.py`). Part 2 is about the rewritten Theorem 13 (copy: `versions/part2_GAUSSIAN.md`, sha256 `2d6a0bb9...`). Part 1 was finished before I read the new text, and no finding in it was changed because of that text. Three places were corrected afterwards, when I read my own report again. They are marked *[corrected later]*. The state before is `versions/REPORT_part1_final.md`.

All programs that I name are my own and lie beside this file. They use none of the atlas code.

---

# PART 1. The first version

## Short answer

All steps of the proofs of Theorem 12 (a), (b), (c) and of Theorem 13 (a), (b), (c) are correct. I derived each of them again and tried to violate them with programs. I found no counterexample and no gap. The constant in 13 (b) is the best one.

What needs repair is around the proofs:

- the twist, its index with the same proof, and the use of Brown, Douglas and Fillmore are in [WIK26], and section 9 does not say so (point 1);
- the two sentences about Brown, Douglas and Fillmore are not correct as they stand (point 2);
- the search for the least value did not run over "all changes" (point 3);
- the bound for a finite sample is true but weak. A sharp one has a short proof, given in full below (point 4).

## Points

### 1. SERIOUS (credit). The twist, its index and the step with [BDF77] are in [WIK26]

**Where.** Proof of Theorem 13 (c), "The index". The paragraphs "The least value" and "Known before". The row for Theorem 13 in section 11, which calls "the formula with the twist" new. Also "The reason is one operator, the twist" on the first page.

**What is wrong.** I read arXiv 2612.27185v1 (16 December 2026), which is [WIK26]. It contains:

- End Matter, "Topological quantization": for an insulator "the load depends on the state only through B = PgP, the compression by the projector P on the occupied states of the unitary g equal to 1, e^{2πi/3}, e^{4πi/3} on the three sectors". This is the twist. Then: up to compact operators B is normal with its spectrum on the perimeter of the triangle, its index is ±C, and by the Brown–Douglas–Fillmore theorem "one operator per index then suffices".
- Supplement, Lemma 9: the proof that the index is ±C. It takes a continuous function u of the polar angle with |u| = 1, degree one and |arg(ū ω^j)| ≤ π/3 on sector j, shows that B − (PgūP)(PuP) is compact, and uses that the first factor has real part at least 1/2. This is the proof in the note, with the same function u.
- Supplement, Lemma 10 and the proof of Theorem 4: the use of the theorem of Brown, Douglas and Fillmore, and that every compact change of B with numerical range in the triangle can be approached by rotations on finitely many sites.
- Remark (c) there has the family of three single modes that the note uses in Theorem 2 (c).

The note cites [WIK26] in other sections, for other things, and never in section 9 or 10. I cannot tell whether its authors had seen these pages. A referee of a journal would stop the paper here.

**What stays new,** as far as I can see: formula (a) for Z, the link between GM2 and the kernels, the sharp number in (b), and the lower bound for GM2 in (c). [WIK26] is about another quantity (the "load", an operator norm).

**Repair.** In the proof of (c): "This argument is from [WIK26, Lemma 9], where the same operator is used for another quantity." In "Known before": "The operator PwP for three sectors, its index, and that all insulators with the same Chern number different from 0 have the same one up to a compact operator: [WIK26]." In section 11, put the same words in the middle column, and in the right column "the formula for GM2 with the twist, the sharp bound by its kernels, and from it a lower bound for every Chern number".

### 2. SERIOUS. The two sentences about Brown, Douglas and Fillmore

**Where.** "By Brown, Douglas and Fillmore [BDF77] the twists of all insulators with the same Chern number are, in a suitable basis of the filled orbitals, equal up to a compact operator. So one model stands for all of them, up to what happens near the point."

**(i) The first sentence is false for Chern number 0.** Take the insulator whose filled orbitals each sit on one place. Its twist is diagonal with the three eigenvalues 1, ω, ω², each infinitely often. Take another one whose filled orbitals are dimers, infinitely many of them across the border of A and B. Its twist has the eigenvalue (1+ω)/2 infinitely often. The essential spectra differ, so the two are not equal up to a compact operator in any basis.

**(ii) For Chern number ν ≠ 0 it is true, but the two conditions of the theorem have to be named.** Here is the whole argument. Write 𝖳 = a + ωb + ω²c with a = P1_A P, b = P1_B P, c = P1_C P on the range of P, so a + b + c = 1.

*Essentially normal.* From a + b + c = 1 one gets [a,b] = [b,c] = [c,a], and then 𝖳\*𝖳 − 𝖳𝖳\* = 3√3 i [a,b]. Moreover a[a,b] = abc − acb, b[a,b] = bca − bac and c[a,b] = cab − cba. Each of these six products goes through all three sectors, so by the exponential decay it has absolutely summable entries and is of trace class. The sum of the three is [a,b]. So the self-commutator of 𝖳 is even of trace class.

*Essential spectrum.* Let λ lie in the open triangle with the corners 1, ω, ω². The angles between neighbouring ones of the numbers 1−λ, ω−λ, ω²−λ are smaller than π. So there is a continuous u as in the proof of (c), which winds once, with Re ū(w−λ) ≥ ε > 0. The proof of (c) then says that 𝖳 − λ is Fredholm with index ±ν. Outside the closed triangle 𝖳 − λ is invertible, because the numerical range of 𝖳 lies in the triangle. So the essential spectrum lies on the boundary of the triangle. The index is constant on each connected part of the complement of the essential spectrum. It is ±ν ≠ 0 inside and 0 outside, and a closed proper subset of the boundary does not separate the two. So the essential spectrum is the whole boundary, for every insulator with ν ≠ 0.

Now [BDF77] applies: same essential spectrum, same index at every point off it. (This is also [WIK26, Lemma 9].)

**(iii) "up to what happens near the point" does not follow, and it is used.** The theorem gives a compact operator. A compact operator need not sit near the point, and GM2 is not continuous under compact changes. Example: take a direct sum of states of one particle with the weights (1−2ε_n, ε_n, ε_n) in A, B, C and ε_n = n^{−1/4}/4. Each has GM2 ≥ 2ε_n²(1−2ε_n) by Theorem 6 (d), so the sum is infinite. But ε_n → 0, so this is a compact change of a product state, for which GM2 = 0, and if one starts the sum at a large n its norm is as small as one likes. So the theorem alone does not show that the least GM2 is the same number for all insulators with ν = 1, or that finite changes of one chain reach it. It is a good reason to expect it, no more. (In [WIK26] the step is sound, because the load there is an operator norm.)

My own numbers support the expectation: I started from another model, the lowest Landau level on a disk, for the angles (120, 120, 120) and (180, 90, 90). With 44 orbitals the least value was 0.98505 and 0.98508 of ⅛ log 2. The chain gives 0.98443. The difference is an effect of the size: for the first angles it is 0.9831, 0.9851 and 0.9847 with 30, 44 and 64 orbitals (`t_llldisk.py`, `t_lllsize.py`). *[corrected later: the size was only guessed before]*

**Repair.** "Let ν ≠ 0. Then the twist is normal up to a compact operator, its essential spectrum is the whole boundary of the triangle with the corners 1, ω, ω², and its index is ±ν inside. So by [BDF77] the twists of all insulators with the Chern number ν are, in suitable bases, equal up to a compact operator [WIK26]. So we expect that one model shows the least value for all of them. This is not a proof, for a compact change can make GM2 infinite."

### 3. SERIOUS as a statement, harmless for the number. "over all changes of its first orbitals"

**Where.** "We took a chain of orbitals with the index 1, and let a computer go down over all changes of its first orbitals. Thirteen starts, all but one of them random, ended at the same value".

**What is wrong.** `tools/insulator.py`, function `down`, projects every step and every random start with `sym`: the three-fold symmetry and the reflection are kept. So a stays real, and b and c are a, turned. This is a small part of all changes. A least value inside a symmetric family can lie above the least value of all. The text does not say that there is a restriction.

**What I did.** My own program (`t_least.py`) goes down without any symmetry: all unitary changes of the first 6, 7, 8 or 10 modes of each party, with up to two extra modes in each party and up to three extra filled orbitals, and with three different chains. Ten random starts ended between 0.98439 and 0.98447 of ⅛ log 2. So the number 0.9844 stands, and it does not need the symmetry.

**Repair.** Either "over all changes of its first orbitals that keep the three-fold symmetry and the reflection", or run the search without them and say so. The chain should also be described, because nobody can repeat the search from the text: "a is the Toeplitz matrix of cos²(3t/4) on |t| < 2π/3, and b and c are the same, turned by thirds".

### 4. MINOR (true but weak). "In a finite sample". A sharp theorem in its place, with a full proof

**Where.** "So if σ < 1/3, then GM2 ≥ ¼(ψ(−μ)+2ψ(μ/2)) with μ = (2−4σ−6σ²)/(5−4σ)."

**What is wrong.** The bound is true. I derived it again: ⟨ζ,𝒟ζ⟩ = 5/9 + (4/9) σ Re⟨𝖳\*f,𝖳g⟩ exactly, and the text uses |⟨𝖳\*f,𝖳g⟩| ≤ 1. But:

- That estimate loses a factor 2. Since ‖(2P−1)ζ‖ = 1, one has |2⟨𝖳\*f,𝖳g⟩ − σ| ≤ 1. So the condition σ < 1/3 is an artefact. The right one is σ < 1/2, the number that the note itself gives for states that are built from pairs.
- It counts one vector. A singular value σ of 𝖳 is one of 𝖳\* too, and for an insulator there are the two partners from the empty orbitals. So for σ → 0 the text gets ¼ log(125/108), where (b) gives twice that in general, and four times that for an insulator.
- That a large sample has a small singular value is said, not shown. See point 5, which makes it unnecessary.

**Theorem (sum form of 13 (b)).** Let 𝓛 = 3𝒢 − Γ̂. For every pure Gaussian state of three parties
$$4\,GM_2\ \ge\ \sum_j\log\frac{(1+\alpha_j^2)^3}{1+4\alpha_j^3+3\alpha_j^4},\qquad\alpha_j=\tfrac13(1-2\sigma_j),$$
where the sum runs over all singular values σ_j < ½ of 𝖳 and all those of 𝖳\*, with multiplicity. (These are the eigenvalues 4σ_j² < 1 of 𝓛ᵀ𝓛.) For every list of numbers σ_j there is a state with equality. For σ_j = 0 the term is log(125/108), which is (b).

*Proof.* By (34) 𝓛ᵀ𝓛 = 6𝒩 − 2 = 4(P₁+P₂−1)², and by the proof of (a) its eigenvalues are 4σ² for the singular values σ of 𝖳\* and of 𝖳. Let ζ₁,…,ζ_k be orthonormal real eigenvectors for some of the eigenvalues 4σ_j² < 1, and 𝒦 their span. Then ⟨ζ_i,𝒩ζ_j⟩ = δ_ij n_j with n_j = ⅓(1+2σ_j²).
*The diagonal blocks.* 𝒟 = ½(1+𝒢ᵀ𝒢) and 3𝒢 = Γ̂+𝓛. And Γ̂ keeps lengths, while ‖𝓛ζ_j‖ = 2σ_j. So ‖𝒢ζ_j‖ ≥ ⅓(1−2σ_j) = α_j, and ⟨ζ_j,𝒟ζ_j⟩ ≥ ½(1+α_j²).
*The list of the E.* Let R be the k×k matrix with the entries ⟨ζ_i,𝒟ζ_j⟩/(n_in_j)^{1/2}, and ρ₁ ≥ ρ₂ ≥ … its eigenvalues. The compression of 1+E to the space 𝒟^{1/2}𝒦 has the eigenvalues 1/ρ_i, for it is the pair of forms 𝒩, 𝒟 on 𝒦. Put e_i = 1−1/ρ_i, and keep those with e_i > 0, with orthonormal eigenvectors y_i. By the min-max principle the i-th negative eigenvalue −m_i of E has m_i ≥ e_i. For each l the parts of y₁,…,y_l in A, B and C span at most 3l dimensions. There E has the trace 0. So on the at most 2l dimensions beside the y's it has the trace e₁+…+e_l, and by Ky Fan the 2l largest positive eigenvalues p_i of E add up to at least this. So, as in the proof of Theorem 2 (d), Σψ(p_i) ≥ 2Σψ(e_i/2), and
$$4\,GM_2=\operatorname{Tr}\psi(E)\ \ge\ \sum_i\big(\psi(-e_i)+2\psi(\tfrac{e_i}2)\big)=\sum_i\Phi(\rho_i),\qquad\Phi(\rho)=3\log\rho-2\log\tfrac{3\rho-1}2\ (\rho\ge1),$$
and Φ(ρ) = 0 for ρ ≤ 1.
*From the eigenvalues to the diagonal.* For ‖ζ‖ = 1 in 𝒦 and 2s = ‖𝓛ζ‖ ≤ 1 the quotient ⟨ζ,𝒟ζ⟩/⟨ζ,𝒩ζ⟩ is at most (9+(1+2s)²)/(6(1+2s²)) ≤ 1+1/√2. So ρ_i < 1.708. On [1, 1.816] the function Φ is convex, because Φ″ = −3/ρ²+18/(3ρ−1)² ≥ 0 for ρ ≤ 1/(3−√6), and Φ(1) = Φ′(1) = 0. So Φ is convex and does not fall on [0, 1.816]. By Peierls' inequality Σ_iΦ(ρ_i) = Tr Φ(R) ≥ Σ_jΦ(R_jj). And R_jj ≥ (1+α_j²)/(2n_j) = (1+α_j²)/(1−2α_j+3α_j²). Put this into Φ: since (1−2α+3α²)(1+α)² = 1+4α³+3α⁴, the result is the sum in the theorem. If there are infinitely many σ_j, take larger and larger finite sets.
*Equality.* Take the state √(1−3ε)|000⟩+√ε(|011⟩+|101⟩+|110⟩) of Theorem 2 (c) with 1−4ε = α = ⅓(1−2σ). There 𝓛ᵀ𝓛 has the eigenvalue (1−3α)² = 4σ² twice and the others are at least 1, and by the formula in the proof of Theorem 2 (d) 2GM2 = log((1+α²)³/(1+4α³+3α⁴)). So the two sides are equal. Direct sums give every list. ∎

*Tests.* `t_sumproof.py`: 19,927 random states, each of the three steps, no violation. `t_search.py`: 374 climbs that try to break the sum and 417 that try to break the weaker form with a count. The least quotient is 1.000000000 in both, and it is reached in every size. `t_sigma.py`: equality for α = 1/3, 0.3, 0.2, 0.1, 0.02 to nine digits. The bound of the text was never closer than a factor 2.04.

### 5. MINOR. GM2 in the plane is a definition. Say that it is the limit of large samples

**Where.** "We define 4GM2 = −log det(1+E)", and the first page: "An insulator with the Chern number ν has GM2 ≥ ...".

**What is missing.** The theorem (c) is about the infinite plane, where GM2 is defined by a determinant of infinite size. All numbers, and every experiment or computer, have finite samples. The text never says that the two belong together. It is easy to prove, and it also replaces the paragraph "In a finite sample".

**Proposition.** Let finite samples obey the hypothesis of Theorem 12 with the same K, ξ and G. Let them contain M points p where three parties meet, at distances that grow without bound, let their covariances converge near each p, entry by entry, to that of a plane with three sectors, and let Σ e^{−r(j)/2ξ} over all j at a distance of more than R from all p tend to 0 for R → ∞, uniformly in the sample. (A torus with a periodic Hamiltonian is such a case.) Then GM2 of the samples tends to the sum of the M values in the plane. So for an insulator lim GM2 ≥ (M/2)|ν| log(125/108).

*Proof.* By the estimate in "Infinitely many modes" the entries of Δ with a row at a distance of more than R from all p have a sum that tends to 0, uniformly. Near each p the entries converge, by dominated convergence in the sum over z. So Δ of the sample is, up to an error that tends to 0 in trace norm, a sum of M parts Δ_p that sit near the points p and converge in trace norm. 𝒟 converges strongly near each p, and 𝒟 ⪰ ½, so 𝒟^{−1/2} converges strongly and is bounded by √2. If B_n → B strongly, with B_n self-adjoint and bounded, and Δ_n → Δ in trace norm, then B_nΔ_nB_n → BΔB in trace norm. So E is a sum of M parts E_p that converge in trace norm, and E_pE_q → 0 in trace norm for p ≠ q. So det(1+E) − Π det(1+E_p) → 0, for the determinant is continuous in the trace norm. ∎

(On an open sample with ν ≠ 0 the edge has no gap, and the hypothesis fails there.)

### 6. MINOR (misleading). The Markov gap

**Where.** "another number is expected for it as the least one [SZS22, LSK22]. Nothing here speaks against that: on the same square with m=1, 1.5 and 1.65 the gap is at least 15 percent larger."

**What is wrong.** (i) The number is not given, and the sources count in another way: (c₊/3) log 2 in [SZS22] and [LSK22] is for two points where three regions meet, so it is (c₊/6) log 2 for one point. [LZO24] quotes the same (c+c̄)/3 beside its own number for one point. A reader who takes ⅓ log 2 for one point would say that these numbers break the bound by about 40 percent. (ii) Three values of m were chosen. The least gap in the same model is at m ≈ 1.34, and it is in [LSK22] itself: 2.272 × ⅓ log 2 for four points, that is 13.6 percent above. I find 2.2713 for the two quarters and 2.2644 for the half and a quarter, 13 percent above (`t_markov.py`, `t_markov2.py`). Your numbers for m = 1, 1.5, 1.65 are right.

**Repair.** "For the Markov gap (c₊/6) log 2 is expected for each such point [SZS22, LSK22]. Nothing here speaks against that: in this model the gap is at least 13 percent larger for all m that we and [LSK22] looked at."

### 7. MINOR. [LZO24]: the reading is fair, with one thing to add

I read arXiv 2410.08284v1. There is no second version. All quotations in my task are exact. Section IV A says "we expect that the equality in (22) is replaced by the universal bound, κ ≥ ((c+c̄)/8) ln 2, where c+c̄ is the total central charge of ungappable degrees of freedom", and two sentences later "we will support this conjecture". So "The authors conjecture that this number is a lower bound for gapped states in general" is fair. The model, the cut (two quarters and a half) and the place of the minimum (u = 1.65) are as the note says. I could not read the published version (Phys. Rev. B 112, 125160).

To add: the abstract of the same paper has (c_tot/4) ln 2, and says "we show", not "we conjecture". This agrees with section IV only if it is meant for two meeting points. One clause would prevent a wrong comparison: "(the abstract has twice this number, which fits two such points)".

### 8. MINOR. What the numbers show, and in which words

**Where.** Section 11: "The conjectured number is not a bound". The paragraph "The number that field theory expects": "The insulator of their own numbers does not obey it."

The evidence is numerical. It is strong: I find 3.98913, 3.98966, 3.98975 and 3.98977 for 16, 20, 24 and 32 places a side with my own code (`t_torus.py`), and the steps shrink by a factor of 5 to 6 for each four places. The distance to 4 is about 650 times larger than the last step, from 24 to 32, and the four points are alike (reflections combined with complex conjugation). But it is not a proof, and the table does not say so.

**Repair.** Section 11: "In double precision the conjectured number is not a bound". In the text: "Their own insulator lies below it, by a quarter of a percent, and this is not an effect of the size".

### 9. MINOR. The index theorem for this lattice

**Where.** "This number is, up to its sign, the Chern number of P [ASS94], [KIT06, App. C], and that is 2c₋."

The statement (c) has any number of modes for each place, no periodicity, and superconductors. The classical index theorem is for the continuum or for one orbital at each place; for several orbitals see E. Prodan and H. Schulz-Baldes, *Bulk and Boundary Invariants for Complex Topological Insulators* (2016), which [WIK26] cites for this step. I did not look up how much of it [KIT06, App. C] has.

There is a way that needs none of this. By point 2, 𝖳\*𝖳−𝖳𝖳\* = 3√3 i[a,b] is of trace class, and the essential spectrum has the area 0. Then the trace formula of Helton and Howe and of Carey and Pincus says Tr(𝖳\*𝖳−𝖳𝖳\*) = −(1/π)∫ ind(𝖳−λ) d²λ = −(3√3/4π) ind 𝖳, because the triangle has the area 3√3/4. By cyclicity Tr[a,b] = 3 Tr(abc−acb). So ind 𝖳 = −12πi Tr(abc−acb), and this is Kitaev's formula for his number, up to the sign. So the index of the twist is Kitaev's number, for every P that falls off exponentially. In numbers: the trace is 0.413497 for the chain and for the lowest Landau level, and 3√3/4π = 0.413497 (`t_llldisk.py`).

### 10. MINOR. What the tests cover

**Where.** Section 12: "Parts (a) and (b) of Theorem 13 are tested in exact numbers with √−3."

`theorem_13` in `tools/gaussian.py` tests only states with a fixed number of particles, and only vectors built from the first orbital of each party. Superconductors are not tested. Say "for states with a fixed number of particles". My tests have general states, with kernels up to dimension 12 (see the table).

### 11. WORDING, but worth doing. A much simpler best state for (b), and the case of equality

The matrix with six orbitals and √3 is correct. But the family of Theorem 2 (c) has the best state already. At α = 1−4ε = ⅓ it is
$$\tfrac1{\sqrt2}\,|000\rangle+\tfrac1{\sqrt6}\big(|011\rangle+|101\rangle+|110\rangle\big),$$
with one mode for each party and k = 2: 𝒟 = 5/9, and GM2 = ½ log(125/108). The state with six orbitals is two copies of it, up to changes inside the parties (`t_best.py`). For finitely many modes k is always even, so direct sums of this state reach the bound for every possible k.

*These are all.* **The two sides of (b) are equal exactly if the state is, up to changes inside the parties, a direct sum of k/2 copies of this state and of a state that is built from pairs.** So for c₋ ≠ 0 the inequality in (c) is strict, since such a direct sum has a twist with index 0. Proof:

Let the sides be equal. Then ψ(E) vanishes outside 𝒱, and Jensen's inequality is an equality for each vector of the basis. So E = −2/5 on 𝒟^{1/2}𝒦, E = 1/5 on the other 2k dimensions of 𝒱, and E = 0 outside. From (1+E)𝒟^{1/2}ζ = (3/5)𝒟^{1/2}ζ and 𝒩ζ = ⅓ζ follows 𝒟ζ = (5/9)ζ. So 𝒟 = 5/9 on all parts of ζ, that is on 𝒱, and there 𝒢² = −1/9. Work with 𝓛 = 3𝒢−Γ̂, so 𝒦 = ker 𝓛.
(1) 𝓛Γ̂ζ = 3𝒢Γ̂ζ−Γ̂²ζ = 9𝒢²ζ+ζ = 0 for ζ in 𝒦. So Γ̂ and 3𝒢 map 𝒦 into itself, and 𝒢 maps 𝒱 into itself.
(2) Let S be the part of Γ̂ from 𝒱 to its complement. The blocks of Γ̂² = −1 say that Δ is half the anticommutator of 𝒢 and Γ̂−𝒢. Since Δ keeps 𝒱, 𝒢S+S𝒢 = 0, so 𝒢²S = S𝒢² = −S/9. Let v in 𝒱 be orthogonal to 𝒦. There 𝒩 = (5/9)(6/5) = ⅔ and 𝓛² = 2−6𝒩 = −2. 𝓛 commutes with 𝓛², and 𝓛² = 2−6𝒩 keeps 𝒱 and its complement. The part of 𝓛v outside 𝒱 is −Sv. So 𝓛²Sv = −2Sv *[the reason was added later]*, and since Δ = 0 on the complement, 𝒟Sv = 𝒩Sv = ⅔Sv, so 𝒢²Sv = −⅓Sv. Both together say Sv = 0. So Γ̂ is a direct sum over 𝒱 and its complement. On the complement the three products vanish, and by Theorem 2 (b) that part is built from pairs.
(3) On 𝒱 the matrix Δ = 1/9−⅓Π, with the projection Π onto 𝒦, has no diagonal blocks. So Π has the blocks ⅓ there, and ζ ↦ √3ζ_X is an orthogonal map from 𝒦 onto the part 𝒱_X. Use it to name the vectors of the three parts alike: 𝒦 consists of the vectors (x,x,x). By (1) the three blocks of 3𝒢 are one matrix J, with J² = −1. So k is even.
(4) Let Q = 1−Π and 𝓛 = JQ+M. From Γ̂ = J−𝓛 and Γ̂² = −1 one gets J𝓛+𝓛J = 𝓛² = −2Q, so JM+MJ = 0 and M² = −Q. M has no diagonal blocks and its rows add up to 0. So M has the blocks m at AB, BC, CA and −m at BA, CB, AC, with m symmetric, 3m² = 1 and Jm = −mJ. So R = √3m and J are a reflection and a rotation that anticommute, and they split into k/2 equal blocks of size 2. So Γ̂ on 𝒱 is k/2 copies of one matrix of size 6. ∎
(The matrix is checked in `t_equal.py`. In `t_equal2.py` eight states found by a search, with four Majorana operators in each party and k = 2 or 4, reach the bound. All of them split in this way.)

### 12. WORDING. A shorter proof of (35)

With 𝓛 = 3𝒢−Γ̂ the eigenvectors are simply the kernel of 𝓛, for 6𝒩−2 = 𝓛ᵀ𝓛. On it 3𝒢ζ = Γ̂ζ. So 9⟨𝒢ζ,𝒢ζ′⟩ = ⟨Γ̂ζ,Γ̂ζ′⟩ = ⟨ζ,ζ′⟩, and ⟨ζ,𝒟ζ′⟩ = ½(1+1/9)⟨ζ,ζ′⟩ = (5/9)⟨ζ,ζ′⟩. That is (35), in one line and without P. The twist is then needed only to say what the kernel of 𝓛 is, and for (a) and (c).

### 13. WORDING. "at most 3k dimensions"

The step is correct, but the reader needs half a sentence. The dimension can be much smaller: for the W state k = 4 and 𝒱 has 6 dimensions, not 12. In my tests it lies between 3k/2 and 3k, and many values between them occur *[corrected later: it said "every value"]*. The inequality survives because ψ is convex with ψ(0) = 0: "if there are fewer than 2k of them, add zeros". Counting gives more: if 𝒱 has the dimension k+m, then 4GM2 ≥ kψ(−2/5)+mψ(2k/5m), and m ≤ Σ_X min(k,2n_X)−k. For the W state (k = 4, m = 2) this is an equality with GM2 = ½ log(125/81), the largest value in Theorem 3 for one mode. So the same argument joins Theorems 3 and 13.

### 14. WORDING. Single sentences

- "A Chern number ν forces at least |ν| orbitals for which the twist is 0: the turned orbital is orthogonal to all filled ones." For one sign of ν it is the adjoint of the twist. Better: "... at least |ν| filled orbitals f for which wf, or for the other sign w\*f, is orthogonal to all filled ones."
- "New here, as far as we found: a contour that is never negative". The contour of [CV14] is never negative either. Better: "New here, as far as we found: a contour for the multi-entropy, which is never negative like that of [CV14], and bounds ...".
- "If r(j) ≥ ℓ for all of n operators" → "for all n operators".
- "The constants are far from the best ones." Give one case, or the reader will misjudge it. On a gapped sheet of 9×9 places I get GM2 = 2·10⁻⁷, while (b) says at most 3·10⁴.
- First page: "An insulator with the Chern number ν has" → "In the infinite plane an insulator with the Chern number ν has".
- "for an ideal edge [LZO24] finds": give the formula its meaning, "with the total central charge c+c̄ of the modes that cannot be gapped".

## What I verified in part 1, and how

D = derived again on paper. T = tested with my own program.

| Step | How |
|---|---|
| Def. 4 and 12 (a): integral for the logarithm, block of the inverse, (32), g ≥ 0, basis does not matter, sum is GM2, zero set | D; T: 3,971 random states with parties of 0 to 4 modes, least eigenvalue of each block; (32) by quadrature for 20 states |
| (33) and the two distances, also for a party without modes | D |
| 12 (b): entries, t ≤ G, sums ≤ G², each of the three norms used once, Theorem 2 (d) used correctly | D; T: 3,971 states with places on a line, in the plane, on a grid and in random metrics; gapped sheets |
| 12 (c): K²G² ≥ 1, norm of 𝒲F ≤ ½K²G² by Schur's test, |r(x)−r(x′)| ≤ d, convexity in η, norm of ℰ ≤ ¼, norm of the inverse, 𝒩 ⪰ ⅓, integral = 8, constant ½ | D; T: both norms and the bound on the same states |
| "r(j) is the radius of the smallest ball", junction law | D |
| Infinitely many modes: Σ\|Δ\| ≤ ½K²G²Σe^{−r/2ξ}, trace class, trace 0, finite for three sectors (compactness of the unit circle), 4GM2 = Tr ψ(E) | D |
| 3𝒫 = P+P₁+P₂, 𝓛 = 2i(P₁+P₂−1), (34) | D; T: 69 states |
| 13 (a): identity for two projections, both determinants, complex conjugate, sign of Z | D; T: against the definition of Z and of the purities, with state vectors of up to 6 modes, also with an empty party: 69 states, largest error 4·10⁻¹⁵ |
| 13 (b): both kinds of vectors, eigenvalue ⅓, orthogonal (one in ran P₁, one in ker P₁), 𝒦 has dimension k, and is all of the eigenspace | D; T: 2,883 general states with exact kernels, k = 2 to 12, in 1,717 of them k is larger than the number of Majorana operators of a party |
| (35), the value −2/5, trace 0 on 𝒱, dimension ≤ 3k, Jensen for operators, fewer than 2k vectors, the sum | D; T: same states. Least quotient 1.034 for random states, 1.000000000 in the search |
| The best number: M² = 1, rank 3, 𝒟 = 5/9, eigenvalues of 𝒩, value, k = 4 | D; T |
| 13 (c): u, angle ≤ π/3, compact commutators, real part ≥ ½, Fredholm, index of 𝖳 = index of PuP, k ≥ 2\|c₋\|, (b) for infinitely many modes | D. In numbers: trace formula for the index, two models |
| Index for superconductors: P acts on all Majorana operators, its number is Kitaev's, c₋ is half of it; for an insulator P = p ⊕ conj(1−p) has twice the Chern number | D |
| "Insulators": partner wf, factor 2 | D; T: full real covariance against the formula for orbitals, 6×6 torus, 12 digits |
| "In a finite sample" | D (exact form, see point 4); T: 20,000 states, never closer than a factor 2.04 |
| Torus numbers | T: 3.98913 (16), 3.98975 (24), 3.98977 (32). I did not run 40 |
| Open square with 28 places: 1.048 and 1.000, trace 1.0000 | T: 1.04836, 1.00003, 0.999998 |
| "For three equal sectors we found no value below" | T: m = 1.55 to 1.7, star turned by 0 to 90 degrees, 20 places: 1.0021 to 1.0043 |
| Least value 0.9844 | T: 0.98443 without symmetry, see point 3 |
| ‖𝖳\*f‖² = 0.5000 at the end of the search and in the best state | T: 0.50000 in the best state; 0.502 for the Landau level in a small sample |
| [LZO24], [WIK26], [GL26], [IM26], [SZS22], [LSK22] | read in the arXiv versions, the passages in question. The description of [IM26] and [GL26] is fair |

**Not checked.** The published version of [LZO24]. The texts of [ASS94], [BDF77], [KIT06], [BBR13], [CV14]; I used what I know of them. The size 40 on the torus. The pictures on the pages. That no earlier paper has a lower bound for GM2 (I made no search). Theorems 1 and 2 were taken as proved, but their use here is tested against the definition.

## Verdicts, part 1

| Statement | Verdict |
|---|---|
| Theorem 12 (a) | correct |
| Theorem 12 (b) | correct |
| Theorem 12 (c) | correct |
| Theorem 13 (a) | correct |
| Theorem 13 (b), with the best number | correct; a simpler best state and the case of equality are in point 11 |
| Theorem 13 (c) | correct, and strict for c₋ ≠ 0; the index argument needs credit to [WIK26] |
| The bound for a finite sample | correct, weak; the sharp form is in point 4 |
| The expected number is not a lower bound | confirmed in double precision, to all digits given; not proved, and the table should say so |
| The use of [BDF77] | not correct as written (point 2) |
| The number 0.0853 | confirmed by a search without symmetry; the text describes the search wrongly (point 3) |

---

# PART 2. The rewritten Theorem 13

I read `(work folder)/GAUSSIAN.md` as it was at 14:57 (my copy: `versions/part2_GAUSSIAN.md`), from "### Theorem 13" to "**The number that field theory expects.**", and the small changes elsewhere. Every claim on your list was derived again on paper and tested apart from the others (`p2_steps.py`, `p2_rest.py`, `p2_torus.py`, `p2_converse.py`).

## Short answer

The new version is better than the old one: it is shorter, it needs no complex numbers for the bounds, and (b) is sharp for every σ. All steps of the proofs hold, (35) too. I could not break any of them.

**One sentence is false: "By (b) the converse holds too".** One claim is true but does not follow from the text: "the same factor in (b)". And (a) and (b) can be one statement, with a shorter proof that says more and also repairs the second point.

(Before I read this version I had found the bound (b) myself, with another proof and in a stronger form: point 4 of part 1. So (b) is confirmed independently.)

## Points

### 2.1 SERIOUS (false sentence). "By (b) the converse holds too"

**Where.** "What it says": "So no singular value of the twist is smaller than ½. By (b) the converse holds too, with a number: the smaller the least singular value, the larger GM2 must be."

**What is wrong.** The sentence before says: built from pairs ⟹ no singular value below ½. The converse would be: no singular value below ½ ⟹ built from pairs. This is false. What (b) gives is the same direction again, read backwards and with a number: a singular value below ½ ⟹ GM2 > 0 ⟹ not built from pairs.

**Counterexamples.**
- One particle that is in A, B and C with the probabilities 0.8, 0.1, 0.1. The singular values of the twist are 0.7, 0.7 and 1, and GM2 = 0.0242.
- √(2/3)|000⟩+√(1/6)(|011⟩+|101⟩). The least singular value is exactly ½, and GM2 = 0.0738. This is more than ½ log(125/108) = 0.0731, the cost of a whole unit of the Chern number.
- Your own trivial insulator, m = 2.5 in `data/insulator.js`: the least singular value is 0.877, and GM2 = 0.0036.
- Of 20,000 random states 222 have no singular value below ½. GM2 goes up to 0.064 among them.

The present `theorem_13` in `tools/gaussian.py` contains the second state, with the comment "no singular value of the twist is below 1/2, and GM2 is not 0". So the test contradicts the sentence.

**Repair.** "So no singular value of the twist is smaller than ½. By (b) this has a number: if one is smaller, the state is not built from pairs, and the smaller it is, the larger GM2 must be. The converse is false: for one particle that is in A, B and C with the probabilities 0.8, 0.1 and 0.1 no singular value is below 0.7, and GM2 = 0.024."

### 2.2 MINOR (true, but not shown). "and the same factor in (b)"

**Where.** "Insulators", last sentence.

**What is wrong.** (b) as stated knows only the least singular value. That this value now occurs four times and not twice does not enter it. So "So ... the bounds are twice as large" follows for (a), where k counts, and not for (b).

**It is true.** Short reason: on orbitals and their complex conjugates 𝒩 and 𝒟 are direct sums of two parts with the same eigenvalues, because (1−p)₁+(1−p)₂−1 = −(p₁+p₂−1). So det M = (det M_p)². Apply (35) to M_p on the orbitals with the two eigenvectors η₊, η₋ of p₁+p₂−1 for the eigenvalues ±σ. Their images under 𝒟^{1/2} are orthogonal, for in ⟨(2p−1)η₊+2ση₊, (2p−1)η₋−2ση₋⟩ the two mixed terms cancel. So 4GM2 = −2 log det M_p is twice the bound of (b).

An even shorter reason is the statement in point 2.3, where the number of singular values counts.

*Tests.* 12,000 states with a fixed number of particles: the partners always exist, the smallest quotient of GM2 and twice (b) is 1.247. Two copies of the best state have a fixed number of particles (Theorem 6 (b)) and reach twice (b) for 50 values of σ. So the factor 2 is also the best one for insulators.

### 2.3 MINOR, recommended. One statement in place of (a) and (b), with a shorter proof

(a) is not a case of (b) if k > 2, and (b) forgets all small singular values but one pair. This matters for the main example. On the torus with four meeting points, 24 places a side and m = 1, the twist pwp has the singular value 0.0007 **twice**. With its factor 2, (b) gives GM2 ≥ 0.146. With a count it is 0.292, and the truth is 0.371.

**Statement.** *Let 0 ≤ σ ≤ ½ and α = ⅓(1−2σ). Let m be the number of singular values of 𝓛, with multiplicity, that are at most 2σ. Then*
$$GM_2\ \ge\ \tfrac m4\,\log\frac{(1+\alpha^2)^3}{1+4\alpha^3+3\alpha^4}.$$
*For σ = 0 this is (a). For the least singular value, where m ≥ 2, it gives (b). For each σ and each even m it is the best bound: take m/2 copies of the state with this α.*

*Proof.* Let 𝒦 be the span of the eigenvectors of 𝓛ᵀ𝓛 with eigenvalues of at most 4σ². It has the dimension m. Let ζ be a unit vector in it. Then ‖𝓛ζ‖ ≤ 2σ, and ‖Γ̂ζ‖ = 1, so ‖Γ̂ζ+𝓛ζ‖ ≥ 1−2σ = 3α. By (34) ⟨ζ,𝒩ζ⟩ ≤ ½(1−2α+3α²) and ⟨ζ,𝒟ζ⟩ ≥ ½(1+α²). So the quotient is at most ν, **for every ζ in 𝒦**. Every vector of the space 𝒟^{1/2}𝒦 is 𝒟^{1/2}ζ for such a ζ. So for every orthonormal basis of this space the numbers ⟨y_i,My_i⟩ are at most ν. Now (35) with m vectors is the claim. ∎

This needs neither the normal form of an antisymmetric matrix nor the orthogonality of the two vectors 𝒟^{1/2}ζ_i. For σ < ½ it holds for infinitely many modes as it stands; m is finite there, because GM2 is. And the paragraph "Insulators" becomes one line: each singular value of pwp below ½ counts four times in m, twice for pwp and its adjoint, and twice for the partners.

*Tests.* `t_search.py`: 417 climbs over all pure Gaussian states with up to 8 modes that try to break exactly this statement. The least quotient is 1.000000000.

The sum over all singular values, each with its own σ, is also true and also reached (part 1, point 4). It contains this statement. Its proof needs one more page.

### 2.4 MINOR. "each of them twice" in (c)

"The singular values of 𝓛 are those of 𝖳 times 2, each of them twice. And k is the dimension of the kernel of 𝖳 plus that of the kernel of 𝖳\*." For finitely many modes both are right. For infinitely many modes, the case of (d), the first is wrong for the value 0: if the index is 1, the kernel of 𝖳 can have the dimension 1 and that of 𝖳\* the dimension 0, and then 0 occurs once. Also Z is a finite number only for finitely many modes.

**Repair.** "For finitely many modes Z = ..., and the singular values of 𝓛 are those of 𝖳 times 2, each of them twice. In general they are twice those of 𝖳 together with twice those of 𝖳\*. So k is ..."

### 2.5 WORDING. The case q = 0 in (35)

"So if there are q more, their numbers add up to q+Σ(1−ν_i), and their product is at most (1+(1/q)Σ(1−ν_i))^q." For q = 0 this divides by 0. Then the trace says Σν_i = k, so all ν_i are 1, and nothing is to show. It does occur: in 181 of my 40,000 random matrices. Add: "If q = 0, all ν_i are 1, and (35) says det M ≤ 1."

### 2.6 WORDING. Single sentences

- "In a finite sample without symmetry the kernels of 𝖳 and 𝖳\* have the same dimension". They have the same dimension in every finite sample. The symmetry has to do with the next sentence, whether the value is exactly 0. And that the value is small is an expectation, not shown. Better: "In a finite sample the kernels of 𝖳 and 𝖳\* have the same dimension. So the partner of the orbital at one meeting point sits at another one, or on the edge. In general the two mix a little, and a small singular value stands in place of 0: 0.0007 for a square with periodic edges, 24 places a side and m = 1." (That GM2 of large samples tends to the sum of the values in the plane is the proposition in part 1, point 5.)
- "These are rotations of the plane. So 𝒩−𝒟 has the eigenvalues ...". Correct, but a reader has to find two steps. Better: "They commute with e, so they are rotations of the plane. Read them as complex numbers. Then 𝒩−𝒟 is a self-adjoint 3×3 matrix with zeros on the diagonal and three numbers of size c = ½α(1−α) beside it. Its eigenvalues obey λ³ = 3c²λ+2c³cos θ, so they are 2c cos((θ+2πl)/3)".
- "There is 𝒟 = ½(1+𝒢ᵀ𝒢)." Better: "The diagonal blocks of 𝒩 are 𝒟 = ½(1+𝒢ᵀ𝒢)."
- First page: "and for each singular value this bound is the best one" → "for each value below ½".
- "Would be refuted by. A covariance for which (b) fails" → "(a) or (b)", as long as they are two statements.
- Section 12: "Parts (a) to (c) of Theorem 13 are tested too, (a) and (c) in exact numbers with √−3". These two tests use states with a fixed number of particles only. Say so.
- It is worth a clause that k is even for finitely many modes, so copies of the state with α = ⅓ reach (a) for every possible k. The full list of states with equality is in part 1, point 11.

### 2.7 What is unchanged

The points 1, 2, 3, 5, 6, 7, 8 and 9 of part 1 hold for this version word for word. The most important one is the first: (c) and (d) still use the operator PwP, its index and its proof without naming [WIK26]. Three sentences that I criticised in part 1 are repaired here ("the twist, or its adjoint", the simpler best state, and the bound for a finite sample).

## Your list, one by one

| Claim | On paper | In numbers |
|---|---|---|
| (34) | follows from 6𝒩−2 = 𝓛ᵀ𝓛 and 3𝒢 = Γ̂+𝓛 | 7,757 states, error 5·10⁻¹⁴ |
| (35) | correct. Hadamard for the basis adapted to 𝒱 and its complement; numbers 1 outside 𝒱; trace on 𝒱 is its dimension | 40,000 **arbitrary** positive matrices with unit diagonal blocks, not only from states, with k up to the number of eigenvalues below 1. No violation |
| "we may put 2k for q" | correct: (1+s/q)^q grows with q for s ≥ 0, and s = Σ(1−ν_i) ≥ 0. Only q = 0 needs a word (2.5) | holds each time; 25 of the 29 pairs (k,q) that occurred have q < 2k |
| "we may put ν for ν_i" | correct: after the first replacement the derivative of the logarithm is 1/ν_i − 1/(1+s/2k) ≥ 0, since ν_i ≤ 1 ≤ 1+s/2k, and this stays so on the way | holds each time |
| 𝒟^{1/2}ζ₁ ⊥ 𝒟^{1/2}ζ₂ | correct: of the four terms two are zero by ζ₁ ⊥ ζ₂, two by antisymmetry. Not needed, see 2.3 | error 6·10⁻¹⁰ (divided by σ) |
| From ‖Γ̂ζ+𝓛ζ‖ ≥ 1−2σ to ν | correct. It uses 2σ ≤ 1. The numerator is exactly ½(1−2α+3α²), the denominator at least ½(1+α²) | 1.0495 is the least quotient for random states, and 1.000000000 in the search for the stronger form with a count |
| The bound is reached for every σ in [0,½], by the **least** singular value | correct. 𝓛ᵀ𝓛 has (1−3α)² twice and 1+3α ≥ 1 four times. At σ = ½ all six are 1 | 501 values of σ, covariance from the state vector: least singular value 2σ up to 9·10⁻¹⁶, GM2 up to 10⁻¹⁵ |
| cos θ = −1 | correct: 8(d³−3c²d+2c³cos θ) with d = ½(1+α²) and c = ½α(1−α) is 1+4α³+3α⁴ only for cos θ = −1 (if 0 < α < 1) | same test |
| Singular values twice, and the count of the kernel in (c) | correct for finitely many modes (2.4) | 7,757 states up to 6·10⁻¹⁵; 2,361 states with a kernel, no wrong count |
| (d): PūP·PuP and PuP·PūP, index, Hadamard for det(1+E) by a limit | correct. The limit: cut E to the first n vectors of the basis. This converges in trace norm, each determinant is at most the product of the first n numbers, and from some n on all further numbers are 1 | not tested as such; index: see part 1 |
| Insulators: partner, factor 2 in (a) | correct | 12,000 states |
| Insulators: factor 2 in (b) | true, reason missing (2.2) | 12,000 states, and equality for 50 values of σ |
| "no singular value of the twist is smaller than ½ in a state built from pairs" | correct. w commutes with changes inside the parties, so 𝖳 is a direct sum over the blocks. For a block in two parties the numerical range of w lies on a side of the triangle, at the distance ½ or more from 0 | 4,000 states, also with odd numbers of Majorana operators in a block. Least value 0.500000 |
| "the converse holds too" | **false** (2.1) | counterexamples |

**Not checked in part 2.** The Lean proofs, and the other proof of (35) that a later trial copy mentions. Figure 5 as a picture (the numbers in its caption agree with the data file). The later trial copy of the note; I saw that it still has the false sentence of 2.1.

## Verdicts, part 2

| Statement | Verdict |
|---|---|
| 13 (a) | correct |
| (35) | correct; add the case q = 0 |
| 13 (b), and that it is the best bound for each σ | correct |
| 13 (c) | correct for finitely many modes; repair one clause for infinitely many |
| 13 (d) | correct (and strict for c₋ ≠ 0, part 1, point 11); credit to [WIK26] is missing |
| "Insulators" | correct; the factor in (b) needs a reason |
| "the converse holds too" | false |
| (a) and (b) together | replace by the statement in 2.3 |
