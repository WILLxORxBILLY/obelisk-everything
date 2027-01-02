# Dossier: quadratic Bell rigidity (Dec 19 manuscript, paper-07)

Candidate: "Complete Characterization of Quadratic Bell Constraints for All n-Qubit Pure States via Characteristic-2 Frobenius-Pigeonhole Rigidity", dated December 19, 2026. Register entries C017 and C018.

Checked 2027-01-01 by an independent checker. Nothing in the repository was changed. The manuscript's script and Lean file were read as text. Neither was run or built.

## In brief

- **The definition is wrong for the paper's own example.** main.tex line 26 uses the conjugated-copy law. The primary papers, and the manuscript's own script and Lean comments, use identical copies. Under the literal definition the c = 1 witness fails. In fact it then has no quadratic constraint at all.
- **Under identical copies, the mathematical claims hold** (in the readings of section 1.3). The checks covered 1,817 exact pure states from n = 1 to n = 4, under both laws, and found no counterexample. The witness works. The Frobenius-pigeonhole proof of T² = T is valid, given the premises its Lean file supplies.
- **Priority: the main results are superseded.** Tobias Haug's arXiv:2609.27128 v1 (22 Sep 2026) proves the stabilizer-free classification and the Boolean structure, and more. It was posted about 10 hours before Aguilar-Jerbi-Eisert-Bittel posted the conjecture. The Dec 19 manuscript cites only the latter.
- **What is new here (ours):**
  - A sharper form of the pure-state theorem: plain F2 sums suffice, with no products, once partial swaps in all Clifford frames are allowed (Lemma N1, proved).
  - A mixed-state classification under identical copies, checked exactly with no violation. Its proof is a sketch.
  - A characterization of when c = 1 occurs: at n = 2 it holds exactly when psi^T psi = 0. At n = 3 that condition is not enough (12 explicit countermodels).
- **Earlier verdicts.** Portfolio.md line 341 is confirmed on both counts. Rigidity.md is confirmed, with two refinements (section 4).

Conventions. Bell labels are q = (x, z) in F2^{2n}. P_q is the Hermitian Pauli. [u,v] is the symplectic form. kappa(q) = sum of x_i z_i counts Y factors. Two laws appear below:

- **ID** (identical copies): b(q) = |<Phi_q| psi (x) psi>|² = 2^-n |psi^T P_q psi|².
- **CJ** (conjugated copy): b(q) = |<Phi_q| psi (x) conj(psi)>|² = 2^-n <psi|P_q|psi>².

A degree-at-most-2 Boolean polynomial f is *exact* if it vanishes on the Bell support. Its polar form is B_f, and T_f = J B_f, where J is the matrix of [.,.]. This is the manuscript's T = Omega(M + M^T) and Haug's E_f.

---

## 1. Exact source statements and hypotheses

### 1.1 Pins

All pins below replay with `python3 pins.py` (63/63 verified). pins.log lists every pin in the full form commit:path:line, one per line. Short names used in the text:

- TEX = `d92abba426b55635cc47e15e88d22c280556e9bf:4-outside-problems/20261222-repo-obelisk-research-20261220/local-paper-packages-2026-12-19/paper-07-quadratic-bell-rigidity/main.tex`
- LEAN = same folder, `lean/P9_QuadraticBellRigidity.lean`.
- PY = same folder, `scripts/verify_p9_two_way.py`.

The five package files match the package's own SHA256SUMS at this commit.

| Short | Full pin | Content |
|---|---|---|
| TEX:16 | d92abba426b55635cc47e15e88d22c280556e9bf:…/paper-07-quadratic-bell-rigidity/main.tex:16 | date, December 19, 2026 |
| TEX:22 | …/main.tex:22 | abstract; "General mixed states rho remain an open follow-up" |
| TEX:26 | …/main.tex:26 | definition b_psi(q) = \|<Phi_q \| psi (x) psi*>\|² |
| TEX:30-33 | …/main.tex:30-33 | Theorem 1 |
| TEX:35-38 | …/main.tex:35-38 | Corollary 2 |
| TEX:40-43 | …/main.tex:40-43 | Proposition 3 |
| TEX:47-53 | …/main.tex:47-53 | Lean claims; line 53 says the stabilizer reduction, conjugation law and spanning are "verified in" the script |
| LEAN:3 | …/lean/P9_QuadraticBellRigidity.lean:3 | "zero sorry/admit/native_decide/custom axioms" |
| LEAN:272-277 | …/lean/P9_QuadraticBellRigidity.lean:272-277 | `frobenius_pigeonhole_rigidity` |
| LEAN:367-373 | …:367-373 | `pure_state_forces_idempotent` (premise `hspan`, line 371) |
| LEAN:402, 418-424 | …:402, 418-424 | symplectic orthogonality; `idempotent_subspace_commutes` |
| LEAN:518-526 | …:518-526 | n = 2 census of 64 polar forms |
| LEAN:530, 534-547 | …:530, 534-547 | witness comment and theorem |
| LEAN:540 | …:540 | unresolved note "square = 36? Check exact signs" |
| PY:15-25 | …/scripts/verify_p9_two_way.py:15-25 | docstring claims (Higuchi-Sudbery M4, "all 2048" quadrics, product states) |
| PY:113-118 | …/verify_p9_two_way.py:113-118 | label convention (interleaved bits, qubit 0 = least significant index bit) |
| PY:305, 340-341 | …/verify_p9_two_way.py:305, 340-341 | witness; the "Bell overlap" is computed as psi^T psi (no conjugate) |
| PY:395-450 | …/verify_p9_two_way.py:395-450 | ideal ranks; line 430 is a bilinear form with no conjugate |
| BIB:4 | …/refs.bib:4 | sole reference: eprint 2609.27565 |
| REG:58-61 | 2a6cc7027:new/joint-acquisition-frontier/UNPUBLISHED-THEOREM-REGISTER-20261231.md:58-61 | C017, C018 (cite only Aguilar et al.) |
| PORT:341 | d92abba426b55635cc47e15e88d22c280556e9bf:4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Portfolio.md:341 | earlier verdict (Haug collision; wrong distribution) |
| RIG:5-35 | d92abba426b55635cc47e15e88d22c280556e9bf:4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-audit-20261220/field/Rigidity.md:5,7,19,32,33,34,35 | earlier audit |
| AJEB:433, 478, 537, 722 | d92abba426b55635cc47e15e88d22c280556e9bf:3-studies/outside-problems/em-p9-p11-bell-udp-selftest/p9-quadratic-bell/sources/arxiv_src/main.tex:433, 478, 537, 722 | repo copy of the Aguilar et al. source: conjecture, ID law, coordinates, stabilizer c-values. Matches live v1; see section 4. |
| ALG:1283-1336 | 4e55549d9fce8b6c72efdcfde647feca1faec91a:algorithm-20261223/ALGORITHM.md:1283-1336 | section 4.1 protocol (head of origin/claude/obelisk-algorithm-walkthrough at check time) |

(In the table, "…" abbreviates the TEX folder path given above.)

### 1.2 The definition problem

- **The manuscript's definition (TEX:26)** is |<Phi_q | psi (x) psi*>|². That equals 2^-n <psi|P_q|psi>². The origin q = 0 always has weight 2^-n, so it is always in the support. Therefore no constraint with c = 1 can ever hold under this definition.
- **The witness (TEX:42)** is a c = 1 constraint. It needs the origin outside the support.
- **The script** computes the "Bell overlap" as psi^T psi (PY:340-341), and the ideal coordinates as psi^T P psi (PY:430). Both have no conjugate, which is the identical-copy law.
- **The Lean comments** (LEAN:530, 537) use <psi|II|psi*> = 1 + 4 + 4 − 9 = 0. That is also the identical-copy law.
- **The primary papers** both use identical copies: Aguilar et al. Definition 3, Eq. (29), b_psi(P) = (1/d)|<psi|P|psi*>|² (AJEB:478); Haug Eq. (B2), p_psi(v) = d^-1|<psi*|W_v|psi>|².

So the manuscript is internally inconsistent. Line 26 reads like a transcription slip (an inference; the text does not say). The conjugated law is a real distribution in the literature (the "characteristic distribution", which needs conjugate copies), but it is not the one the conjecture is about.

### 1.3 Theorem 1 (TEX:30-33), hypotheses as written

- **Hypotheses.** Any pure n-qubit state. Any (M, c) with q^T M q = c on the support.
- **Conclusion.** "(M,c) reduces, via a Clifford/affine-symplectic transformation, to a combination of stabilizer constraints (a^T q = c') and subsystem-purity constraints (B = M+M^T = C^{-T} Omega^S C^{-1})."
- **Unstated.** Which law; what "combination" means (plain F2 sums, or sums of products); and whether subsystem-purity constraints may come from any Clifford frame or only the stabilizer-free core's.

I test three precise readings. All use identical copies unless marked.

- **R-lin-all:** K(psi) = F2-span of (exact affine stabilizer equations) and (exact partial-swap polynomials in all Clifford frames).
- **R-ideal-core:** K(psi) = F2-span of (products of exact affine equations with affine functions) and (exact partial swaps whose plane lies inside the stabilizer-orthogonal and avoids the stabilizer space). This is Haug's and Rigidity.md's form.
- **R-lin-core:** as R-ideal-core, but with plain F2 sums instead of products.

Here "partial swap after a Clifford" means the pull-back of kappa_A = sum over i in A of x_i z_i through the label map of C (x) C (identical copies) or C (x) conj(C) (conjugated copy). Under identical copies this pull-back depends only on the symplectic subspace W = F^-1(span of A's Paulis). It is s_W, defined by (−1)^{s_W(v)} = 2^-m sum over w in W of (−1)^{kappa(w)+[w,v]}. Its constant term is s_W(0) = Arf(kappa restricted to W). I verified this against all 6 (n = 1) and all 720 (n = 2) label maps built from explicit Clifford matrices (check_pure.log, Part B).

### 1.4 Corollary 2 (TEX:35-38)

On the stabilizer-free core, every T = Omega(M+M^T) from an exact constraint satisfies T² = T and is Omega-self-adjoint. Because these T form a linear space, they commute. The corollary then calls them "a commutative Boolean algebra of symplectic projections". Closure under products and the presence of the identity are asserted, not proved: the Lean proves only commutation (LEAN:418-424).

### 1.5 Proposition 3 (TEX:40-43)

- (a) The degree-2 rational vanishing ideal of the Bell vectors of generic complex pure states has dimension 0 for n = 1, 2, 3 ("ranks 6/6, 55/55, 666/666"). For real states it has dimension 3 (n = 1) and 40 (n = 2).
- (b) The rational witness psi = (1,2,2,3i)/sqrt18 has max |<P_u>| = 2/3. It satisfies T² = T with unit purity on {YI, XY, ZY}, and c = 1 "from U_C^T U_C ≠ I".
- Note: (a) concerns polynomial relations among the probabilities, over the whole state family. It is a different object from the F2 support constraints of a fixed state.

### 1.6 Lean statements (read, not built)

- **`frobenius_pigeonhole_rigidity` (LEAN:272-277).**
  - Premises: a finite F2 space; a linear T, with S = I + T; a function x into an abstract unit interval; the multiplicative law x(u) = x(Su)·x(Tu) for all u (`hmul`, line 275); and x(w) < 1 for w ≠ 0 (`h_nostab`, line 276).
  - Conclusion: T(Su) = 0 whenever x(u) > 0 (line 277).
- **`pure_state_forces_idempotent` (LEAN:367-373).** Adds the premise that the support spans the space (`hspan`, line 371). It concludes T² = T.
- **Verdict on these two.** Both are correct finite algebra. I re-derived them: monotone orbits, a pigeonhole cycle, then T^N + S^N = I for N a power of 2. But every quantum fact is a supplied premise. The magnitude law, stabilizer freeness and spanning appear as hypotheses. Theorem 1 itself has no Lean statement.
- **`n2_rational_clifford_product_witness` (LEAN:534-547).** Checks four integer identities only:
  - 1 + 4 + 4 + 9 = 18;
  - 1 + 4 + 4 − 9 = 0;
  - 324 + 144 + 36 + 144 = 648;
  - 144 < 324.

  It does not check the constraint on the support. The expectation values appear only as literal integers; none is computed from psi in Lean. The claim max |<P>| = 2/3 is represented by the single inequality 144 < 324.
- **Comment versus proof.** Line 540 keeps the note "square = 36? Check exact signs". The header (LEAN:3) and main.tex (TEX:47) claim a clean Lean 4.36.0 build. Not verified.

### 1.7 The script (read, not run)

Its code checks four things:

- the operator conjugation identity;
- the char-2 identity T^16 + S^16 = I on random T;
- the witness's Pauli expectations and psi^T psi = 0;
- the n = 2 census, and the ideal ranks by random-point modular rank.

Its docstring (PY:15-25) promises checks on Higuchi-Sudbery M4 and its logical state, on "all 2048" binary quadrics, and Boolean commutativity on Clifford-dressed products. None of these is in the code. TEX:53 says the script verifies the stabilizer reduction and the spanning of the support. It does not.

---

## 2. Independent check and results

### 2.1 Method (different from the manuscript's)

- **Exact supports.** Amplitudes are cyclotomic integers Z[zeta_24], which contain i, omega, zeta_8, sqrt2 and sqrt3. Supports are computed exactly under both laws.
- **The full kernel.** For each state, K = all degree-at-most-2 Boolean polynomials vanishing on the support, found as an F2 kernel. The test is then whether explicit generating families span K. The manuscript instead argues from the polar form.
- **Explicit Cliffords.** The partial-swap families are cross-checked against pull-backs through explicit Clifford matrices.
- **Families.**
  - n = 1: all 624 Gaussian-integer vectors with entries in {−2..2} + i{−2..2}, plus special states.
  - n = 2: all 60 stabilizer states; products; 150 Clifford-hidden products; 150 one-stabilizer states; 300 generic complex and 100 real states; the witness; chi = (0,1,w,w²); and others.
  - n = 3: 246 states in 14 families.
  - n = 4: 14 samples, including the Higuchi-Sudbery M4.
- Scripts: `check_pure.py` (seed 20270101), `check_mixed.py`, `check_ideal.py`, `check_lemma.py`, `protocol_reading.py`. `run_all.py` replays everything in about 35 s. Two replays gave identical outputs.

### 2.2 Results (check_pure.log)

| test | n=1 ID / CJ | n=2 ID / CJ | n=3 ID / CJ |
|---|---|---|---|
| states | 632 / 632 | 925 / 925 | 246 / 246 |
| affine exact ⇔ stabilizer, c = kappa(u) (ID) or 0 (CJ) | all / all | all / all | all / all |
| K = span(R-lin-all) | 632 / 632 | 925 / 925 | 246 / 246 |
| K = span(R-ideal-core), states with stabilizers | 144 / 144 | 355 / 355 | 73 / 73 |
| K = span(R-lin-core), states with stabilizers (diagnostic) | **0**/144 / **0**/144 | **0**/355 / **0**/355 | **0**/73 / **0**/73 |
| stabilizer-free: every exact T_f idempotent | 488 / 488 | 570 / 570 | 173 / 173 |
| stabilizer-free: each exact f is the partial swap of im T_f (ID: unit purity; CJ: criterion below) | 488 / 488 | 570 / 570 | 173 / 173 |
| stabilizer-free: T's commute and are closed under products | 488 / 488 | 570 / 570 | 173 / 173 |
| ID: f(0) = Arf(kappa restricted to im T_f) | 488 | 570 | 173 |
| ID: dim K = number of unit-purity atoms (from expectations, not from the support) | 488 | 570 | 173 |
| ID: dim K = k(2n−k) + k(k+1)/2 + r (r known by construction) | 8 | 522 | 193 |
| exact character identity, sum of b(v)(−1)^[u,v] against (±)<P_u>² | 632 / 632 | 925 / 925 | 11 / 11 |

At n = 4 (Part F), all 28 runs (14 states × 2 laws) pass the affine, generation and idempotence tests. For the M4 state under identical copies: k = 2, dim K = 17, so the core has r = 2 blocks. Its logical state chi is itself a hidden product with a c = 1 constraint.

**Counterexamples to any expected test: 0.**

The CJ criterion for an exact constraint kappa(pi_W v) + [a,v] is: 2^-m times the sum over w in W of (−1)^{kappa(w)+[a,w]} <P_w>² equals 1.

### 2.3 What this establishes about the two laws

- **ID law.** All three structural claims hold on every tested state:
  - T² = T on the stabilizer-free part;
  - each exact constraint is a partial swap across a true product cut in a Clifford frame;
  - the cuts form a Boolean algebra containing I.

  The complete answer, for every pure state, is K = span(exact affine stabilizer equations, exact partial swaps in all frames). Its dimension is k(2n−k) + k(k+1)/2 + r, with k the stabilizer rank and r the number of irreducible blocks of the residual state.
- **CJ law (the literal definition).**
  - The polar-form statement survives. T² = T holds because the magnitude law x(u) = x(Su)x(Tu) is the same.
  - The meaning changes. An exact constraint is a CJ-frame pull-back kappa_A∘F, and it is exact exactly when the marginal on W is pure AND real in that frame (a transpose relation). It is not exact merely because the marginal is pure.
  - The top element I is usually absent: kappa is exact only for real states, up to phase.
  - No c = 1 constraint ever exists.

### 2.4 Lemma N1 (new, ours): products are sums of partial swaps

**Statement.** Let u be a nonzero stabilizer label of psi, so P_u psi = ±psi. Let e_u = [u,.] + kappa(u) be its exact affine equation. Take any w with [u,w] = 1, and let W = span{u, w}. Then:

1. W has unit purity, because P_w and P_{u+w} anticommute with the stabilizer, so their expectations vanish. Hence s_W is exact.
2. s_W = e_u · ([w,.] + kappa(w)), pointwise.

As w runs over the affine hyperplane [u,w] = 1, the functions [w,.] + kappa(w), together with the constant 1, span all affine functions. So every product e_u·l with l affine is an F2 sum of e_u and exact partial swaps.

**Proof.** Expand s_W in the symplectic basis (u, w). Then kappa(alpha·u + beta·w) = alpha·kappa(u) + beta·kappa(w) + alpha·beta, with alpha = [v,w] and beta = [v,u] = e_u(v) + kappa(u). The Arf term equals kappa(u)·kappa(w) and cancels.

**Check.** `check_lemma.py` verifies identity 2 and the spanning for every (u,w) at n = 1, 2, 3 (6, 120 and 2,016 pairs). The argument uses only "rho lies in one eigenspace of P_u", so it also holds for mixed states.

**Consequence.** Haug's example x1x2 (and our least countermodel x1 + x0x1 for |00>) is a sum of two exact partial swaps from frames that mix a stabilized qubit with others. So the manuscript's loose word "combination" is salvageable as a plain sum, provided partial swaps may come from any frame.

### 2.5 Theorem (all pure states, ID law) and proof sketch

**Statement.** K(psi) = span(exact affine stabilizer equations, exact partial swaps in all Clifford frames). The dimension formula above holds.

**Proof sketch.**

1. By Haug's Lemma S1, a Clifford maps psi to |b> ⊗ phi with phi stabilizer-free. Label maps are affine and preserve degree, exactness and the partial-swap family (Haug Eq. C3; our Part B).
2. The support is {x = 0 on the stabilized qubits, z free} × supp(phi).
3. Write an exact f as (core part) + (terms containing a stabilized x_i). Because every z pattern occurs on the stabilized qubits, the z-dependent coefficients are exact affine functions of the core. These vanish by stabilizer freeness (Haug Eq. B8).
4. The core part is a sum of block swaps (Haug Theorem S4). The x_i terms are products, which Lemma N1 turns into swap sums.
5. Counting monomials that contain a stabilized x_i gives k(2n−k) + k(k+1)/2.

I derived this sketch myself, but after reading Rigidity.md, whose line 19 takes the same route; N1 is new. It relies on Haug's Theorem S4, whose proof pages I read only in part.

### 2.6 Mixed states (the case the manuscript leaves open)

**Where the primary sources stand.** Aguilar et al. define the Bell distribution b_rho for every state (Def. 3, Eq. 27). Their conjecture sentence is not restricted to pure states. Haug treats pure inputs only; his App. F.3 leaves noisy inputs to "a further stability argument". The manuscript calls the mixed case open (TEX:22).

**Key fact.** Under identical copies, b_rho(q) = (1/d) Tr[P rho P rho^T] is a sum of non-negative terms. So the support, and the whole quadratic kernel, depend only on the range R of rho. The search therefore runs over ranges.

**Search (check_mixed.log).** 7,779 ranges at n = 2 (1,224 pairs from a 50-vector pool plus 100 structured hidden ranges; 6,455 triples), and 48 structured samples at n = 3. Zero violations of any test or prediction:

- all 6,455 rank-3 ranges have K = 0;
- all 136 rank-2 ranges with a Pauli stabilizer have dim K = 4, exactly the stabilizer ideal;
- rank-2 stabilizer-free ranges have dim K ≤ 1 (1,079 with 0; 109 with 1). Each nonzero f is s_W with a pure marginal on W;
- the identity projection never appears for a mixed state.
- n = 3 samples: 2 pure blocks give dim K = 2; 1 block gives 1; with one stabilizer and one pure block, 7 = 5 + 1 + 1; generic pairs give 0.

**Statement (N2).** For any density matrix under identical copies:

- K(rho) = span(exact affine equations, exact partial swaps s_W with rho_W pure).
- After removing the Pauli stabilizers of the range, every exact T_f is idempotent.
- The exact cuts form a Boolean ring (closed under symmetric difference and intersection). Its top element is I exactly when rho is pure.

**Proof sketch (N2).**

1. Affine exactness holds iff the range lies in one eigenspace of P_u, with c = kappa(u). This follows from the character formula with Tr(P_u rho)².
2. Decode the stabilizers. The restriction step from 2.5 works unchanged.
3. The residual range has no stabilizer. A complex space is not a finite union of proper subspaces, so the range contains a stabilizer-free pure vector chi. Every core equation is exact on chi, so it is a union-of-blocks swap by Haug S4.
4. Exactness on the range means the marginal on that union is pure. Intersections of such cuts stay pure, and sums stay exact, which gives the ring.
5. Lemma N1 covers the products.

This is the same route as Rigidity.md line 33, so the proof idea is not independent of that lane. The exact search is independent. As far as I found, the statement is not public (section 4).

### 2.7 When is c = 1? (N3, new statement)

- **Stabilizer-free pure states, ID law.** Every exact f equals s_W for W = im T_f. So f(0) = Arf(kappa restricted to W) (checked: c_equals_arf, all cases). Hence an exact c = 1 constraint exists exactly when psi is a product across some W ⊕ W^perp with Arf(kappa|W) = 1. Through an explicit frame, c = kappa_A(t_C), where P_t is the Pauli proportional to C C^T. This is the manuscript's "U_C^T U_C ≠ I", and Aguilar's Lemma 6.
- **At n = 2 the two Arf-1 planes are {YI,XY,ZY} and {IY,YX,YZ}.** They are complementary. Their swap polynomials vanish on the whole quadric kappa = 0 except the origin. The support always lies in that quadric. Hence, for every pure 2-qubit state, psi^T psi = 0 holds if and only if the c = 1 constraint s_W of an Arf-1 plane is exact. This is the Hill-Wootters magic-basis concurrence criterion seen in a Clifford frame, so it is classical. Checked on all 570 stabilizer-free 2-qubit states: the 10 with psi^T psi = 0 all have it, and none of the others does (Force: Is, section 7).
- **At n = 3 the origin test is not enough.** 12 stabilizer-free states have psi^T psi = 0 but no c = 1 constraint; their only exact quadratic is kappa. Example Z0 = (−1−i, −2, 1+i, 0, −2+2i, −2−i, 1, 2·sqrt2·i): its support is the 35-label quadric minus the origin, and dim K = 1. Rigidity.md's remark that "an origin overlap of zero alone does not certify the equation" is therefore right for n ≥ 3 but wrong at n = 2.

### 2.8 The witness, exactly (check_pure.log Part A)

- **ID law.**
  - Support: the 9 labels IZ ZI ZZ IX ZX XI XZ XX YY. This is the quadric minus II, in our names with qubit 0 first.
  - The constraint q^T M q = 1, with M = [15,14,4,8] read as the script's bit rows, holds on all 9.
  - f_M equals s_W for the manuscript's plane {YI, XY, ZY}, which is {IY, YX, YZ} in our qubit order. T² = T, the purity is exactly 1, and Arf = 1.
  - The explicit frame S0, H0, S1, CX01 makes psi a product of two non-stabilizer qubits with Bloch vectors (2/3, 1/3, −2/3) and (−2/3, −1/3, 2/3). The label map sends II to YY, and kappa_A(YY) = 1, which gives c = 1.
- **CJ law.** All 16 labels are in the support, so the witness has no quadratic constraint. f_M = 1 at II, XY, YI, ZY.
- **Other readings of M.** The Aguilar qubit order gives the same result. The block reading (x1, x2, z1, z2) fails under both laws. So does c = 0.

### 2.9 Proposition 3(a), ideal dimensions (check_ideal.log)

All five numbers are confirmed with a different method:

| case | rank | dim I_2 | method |
|---|---|---|---|
| n = 1, complex | 6 | 0 | exact rational |
| n = 2, complex | 55 | 0 | exact rational |
| n = 3, complex | 666 | 0 | full rank mod two primes, which certifies full rational rank |
| n = 1, real | 3 | 3 | exact rational |
| n = 2, real | 15 | 40 | exact rational |

Method:

- Complex states: write b_q b_q' = F(psi)F(conj psi) with F a quartic. The rank of these products equals the rank of the integer Gram matrix (F_i·F_j)².
- Real states: exact rational rank of the symbolic coefficient vectors. The script's modular evaluation can only give a lower bound on a deficient rank; this gives the exact value.

---

## 3. Countermodels and adversarial controls

**Countermodels to the manuscript as written**

1. **The witness under its own definition (TEX:26) fails.** The origin is in the support, and under that law the state has no constraint at all (2.8).
2. **The "plain combination" reading with core-only partial swaps fails for every state with a stabilizer** (0/572 across n = 1..3, both laws). The least case in our order is |00> with f = x1 + x0·x1 (protocol_reading.log). Haug's x1x2 for |0> ⊗ phi is the same phenomenon.
3. **The claim that the script verifies the reduction and spanning (TEX:53) fails.** The code contains neither check (1.7).
4. **Calling the origin condition a c = 1 certificate beyond n = 2 fails.** Z0 to Z11 at n = 3 (2.7).

**Negative controls that must fail, and did**

- f_M under the CJ law;
- f_M with c = 0;
- f_M in the block coordinate reading;
- R-lin-core on states with stabilizers.
- **Fake supports.**
  - All 65,535 nonempty subsets of F2^4 were tried as fake supports.
  - 60,229 of them have no exact affine function, so they look stabilizer-free.
  - Of those, 50,108 carry an exact quadratic with non-idempotent T.
  - None of the 50,108 is the support of any tested state.
- **Mutations.** Deleting one label from a realized stabilizer-free support gives a non-idempotent exact quadratic in 90 of 100 affine-free mutants.

So rigidity is a real property of quantum supports, not of arbitrary sets.

**Positive controls that must pass, and did**

- **Core self-test.** 1,049 checks: field identities, Hermiticity, the transpose rule P^T = (−1)^kappa P, commutation signs, and the Fourier formula for s_W equal to the projection formula for every nonzero nondegenerate subspace at n ≤ 3 (673 of them at n = 3).
- **Exact character identities** for every tested state. Note that this is where the two laws differ: ID gives (−1)^kappa(u) <P_u>², CJ gives <P_u>².
- **Explicit Clifford pull-backs** (6 and 720 label maps) equal the formula families: 2 and 22 distinct functions for ID, 4 and 71 for CJ. The ID maps are affine, with shifts from S gates. The CJ maps are linear.
- **The n = 2 census** of the 64 polar forms gives 1 zero, 1 identity, 20 projections, 15 nilpotent, 15 shifted nilpotent, 12 with T² + T + I = 0. This matches LEAN:518-526.
- **Real states** have equal ID and CJ supports (200/200).
- **dim K equals the number of unit-purity atoms.** This compares support data against expectation data, computed independently.

**Figure.** `bellrig_figure.svg`, drawn by `draw_figure.py`:

- Left panel: the 41 distinct ID supports realized at n = 2, as an inclusion diagram. The classes are 15 stabilizer states, 15 one-stabilizer states, 10 hidden products and 1 generic support. A ring marks the origin excluded, so c = 1.
- Right panel: the witness under both laws, with f_M printed in each cell and the violations marked.

---

## 4. External priority per claim

**Primary papers, read in the live v1 PDFs through alphaXiv, with dates from the arXiv abstract pages.**

*Haug, arXiv:2609.27128 v1, "Efficient Learning of Clifford-Scrambled Product States"* (submitted 2026-09-22 22:39:55 UTC, single version).

- Identical-copy law (p. 2; Eq. B2).
- Affine equations correspond to stabilizers with c = q(a) (Eq. 6, B8).
- **Theorem 1 (p. 3).** "For a stabilizer-free pure state, every E_f, f ∈ K_psi, is idempotent. These maps form a commutative Boolean algebra whose minimal nonzero projectors define unique irreducible symplectic subspaces, up to ordering. In that frame, K_psi is exactly the span of the block-swap equations."
- App. B: the x1x2 example for |0> ⊗ phi, and Lemma S1 (stabilizer removal).
- App. C: Lemma S2 (idempotence by a maximal-expectation argument); the purity bound (C12-C16), which turns an idempotent into a true product cut; Theorem S4 (C17-C18), with product closure, uniqueness, dim K = r, and the Clifford-product width.
- Theorem 4 / Lemma S7 cover approximate versions.
- Mixed inputs are not treated.

*Aguilar, Jerbi, Eisert, Bittel, arXiv:2609.27565 v1, "Efficient learning of Clifford disentanglers and typical t-doped unitaries with exponentially more T gates"* (submitted 2026-09-23 08:48:39 UTC; PDF dated Sep 24).

- Definition 3, Eqs. (27)-(29): the ID law, defined for all rho.
- Eqs. (40)-(41): the global swap.
- Eqs. (69)-(73): stabilizers, with c = 1 for imaginary ones.
- Lemma 4: the generalized purity identity.
- Lemma 5: diagonal symmetries imply product and stabilizer structure.
- Lemma 6: U_C^T U_C is a Pauli.
- Lemma 1: the affine Clifford action.
- Theorem 1 and Corollary 1: block structure for stabilizer-free products.
- Conjecture, end of Sec. 1.3 (p. 10): "We conjecture that all quadratic Bell constraints necessarily reduce to stabilizer and subsystem purities (up to affine transformations)."

The repo copy (AJEB pins) matches v1 on every passage checked.

**Per claim**

| claim | status against primary papers |
|---|---|
| Theorem 1, stabilizer-free part (C017) | **Superseded** by Haug Theorem 1, which is stronger: uniqueness, exact span, width. Haug posted about 10 hours before the conjecture appeared. The Dec 19 manuscript cites only Aguilar et al. (BIB:4). |
| Theorem 1 for pure states with stabilizers | A short corollary of Haug Lemma S1 and his App. B remark. Haug does not state the full kernel for states with stabilizers as a theorem in the parts I read. The linear-span form (N1, 2.4) is not found in either paper. |
| Corollary 2 (C018): T² = T, commutation, Boolean algebra | **Superseded** by Haug Lemma S2 and Theorem S4. Product closure is proved there and not in the manuscript. The Frobenius-pigeonhole proof is a valid alternative route to idempotence, not a new result. |
| Proposition 3(b), the c = 1 witness (ID law) | An illustration of Aguilar Lemma 6 and Haug Eqs. B4-B6 (the phase gate shifts the origin). The n = 2 criterion is classical (Hill-Wootters). |
| Proposition 3(a), ideal dimensions | Not found in either paper. Peripheral. |
| N2, the mixed identical-copy classification | Not found. Aguilar's conjecture is stated for their general-rho framework. Haug is pure-only. Adjacent but not overlapping: Liao and Zhuang, arXiv:2609.27177 (23 Sep 2026), learn Clifford-encoded block-product mixed states from Bell-estimated squared Pauli expectations and do not classify support constraints. Y. Li, Hexagon 2612.08384 (26 Dec 2026), studies averaged two-copy preparation moments with no Clifford frames. |
| N3, when c = 1 occurs | The mechanism is in Aguilar Lemma 6 and Haug B4-B6. The n = 2 statement is classical. The n ≥ 3 countermodels were not found stated. |

**Search record.**

- alphaXiv discover_papers (two queries, one limited to after 2026-09-20).
- OpenAlex citing works of both papers, 4 each: Tang-Steckmann 2610.03307 (noise-robust stabilizer structure); Li Hexagon 2612.08384 and 2612.08388; Epperly-Lee-Surti 2612.00431 (non-Abelian StateHSP); Wakaura-Tanimae (Research Square). None classifies quadratic Bell constraints.
- One Lune query over peer-reviewed venues: nothing on this classification.
- Queries used only generic terms and arXiv ids.

**Earlier verdicts tested**

- **PORT:341 ("Complete priority collision … wrong two-copy distribution").** Confirmed on both counts. "Complete" is slightly strong for the stabilizer part, which Haug handles only as a preprocessing step, but that part is routine.
- **RIG (Rigidity.md).**
  - Its dates, identifiers and summaries of Haug and Aguilar are accurate.
  - Line 19's point that plain sums of affine equations miss x1x2 is true. But plain sums become sufficient once all-frame partial swaps are allowed (N1).
  - Line 32 on the conjugated law agrees with our CJ results.
  - Line 33's mixed corollary agrees with our exact search.
  - Line 34 is refined: the origin test does certify c = 1 at n = 2, not beyond.
- Agreement with Rigidity.md is not counted as evidence. Only the primary papers and the exact checks above are.

---

## 5. Unresolved obligations

1. **The Lean was not rebuilt.** The version string "Lean 4.36.0" and the "zero sorry" claim are unverified. The quantum bridge (`hmul`, `h_nostab`, `hspan`) is not formalized anywhere in the package.
2. **The manuscript has no written proof** of the stabilizer reduction or of spanning, and its script does not check them. Anyone reviving it must cite Haug Lemma S1 and S2, or write these steps out.
3. **Our all-pure theorem (2.5) and mixed classification (2.6) are sketches.** They rely on Haug Theorem S4, which I read only in part, not line by line. A full written proof of N2 is still owed, in particular the Boolean-ring step for ranges with several stabilizer-free vectors.
4. **The checks are finite.** Exhaustive families at n = 1, structured and random families at n = 2 and 3, and samples at n = 4. They are not a proof for general n.
5. **The literature search was scoped.** I did not read the reference list of Aguilar et al. to see whether it cites Haug (10 hours apart, so unlikely).
6. **Open problems not attempted:**
   - a classification for the conjugated law with mixed states (rho ⊗ conj rho), beyond the n = 2 side check in check_mixed.log;
   - higher-degree constraints;
   - robust or approximate versions, beyond Haug Theorem 4.
7. **The authors' intended meaning** of "combination" in Theorem 1 cannot be recovered from the text. Section 2.3 gives the readings under which it is true.

---

## 6. Evidence roles per claim

| claim | written proof (whose) | our exact script check | Lean (reported by source, not rebuilt) | native .obl |
|---|---|---|---|---|
| T1, stabilizer-free, ID law | Haug Thm 1, App. C | check_pure.py: n=1..3 families, n=4 samples, 0 counterexamples | none: Theorem 1 is not stated in Lean | none |
| T1, all pure states, linear span (N1 + 2.5) | ours (sketch plus Lemma N1 proof); relies on Haug S1/S4 | check_pure.py gen_lin; check_lemma.py | none | none |
| T1 under the CJ law (twisted swaps) | ours (derivation in 2.3); same conclusion in Rigidity.md line 32 | check_pure.py, CJ columns | none | none |
| C2: T² = T | Haug Lemma S2; manuscript's Frobenius route, re-derived by us | core_idem (all stabilizer-free cases, both laws) | `frobenius_pigeonhole_rigidity`, `pure_state_forces_idempotent` (finite algebra with supplied quantum premises) | none |
| C2: commutation / Boolean algebra | Haug Thm S4 (closure); commutation is trivial | boolean_commute, boolean_closed | `idempotent_subspace_commutes` (commutation only) | none |
| P3(b): witness, ID law | none in the manuscript | Part A: exact support, constraint, frame, purity, Arf | four integer identities only (LEAN:534-547) | none |
| P3(b): witness under TEX:26 | refuted (section 1.2) | Part A: fails | none | none |
| P3(a): ideal dimensions | none | check_ideal.py, different method | none | none |
| TEX:53 claims about the script | refuted by reading | by reading PY (not run) | none | none |
| N2: mixed classification | ours (sketch), same route as Rigidity.md line 33 | check_mixed.py, 7,779 + 48 ranges, 0 violations | none | none |
| N3: when c = 1 occurs | ours (2.7) | c_equals_arf; protocol_reading.py | none | none |

---

## 7. The section 4.1 reading (mine; a reading, not a native run)

**Step 0, ground.** Words used: `case`, `read`, `covers`, `force`, `derive`, `other`, `change`, `turn`. Register items used:

- F12: the formulation;
- F15: the least collision;
- F16: the force names;
- D5 and F11: `other` (XOR) is free, `change` (AND) costs 1 per distinct node (ALG:334, 562);
- F4, F7, F8: alternating zero-diagonal tables and nondegenerate pairings;
- F18: turns x ↦ x + B(a,x)a.

Everything quantum (Bell sampling, Pauli, Clifford, purity, Arf) is adjacent language.

**A correspondence (reading).**

- The Bell labels with [.,.] form a separating comparison space in the F8 sense.
- Polar forms B_f are F4-type alternating tables.
- The linear part of every Clifford relabeling is a word in F18 turns (symplectic transvections generate the symplectic group).
- Under identical copies the relabeling adds a fixed shift t. That shift is the source of c = 1.

**Step 1, formulate (F12).**

- X: for each state in check_pure.py's n = 2 order (925 states), the pairs (state, f) with f of degree at most 2. The order is fixed.
- T: "f is exact" under a declared law (ID, or separately CJ).
- S: "f is derivable from the declared readings", where the readings are the exact affine equations and a declared family of exact partial swaps. The constant 1 is declared absent (section 4.2 asks for this choice to be stated): it is never exact on a nonempty support.
- 𝒜: `other` only (plain XOR sums), or `other` plus `change` (products with affine factors).
- C: the F11 count of distinct `change` nodes. The checks are exhaustive, so no Unknown arises.

**Step 2, strip (premises, each with the case that breaks the conclusion without it).**

| premise | breaking case without it |
|---|---|
| (i) identical-copy law (supplied) | the witness under CJ |
| (ii) purity (supplied) | a mixed rho loses kappa; the ring then lacks I |
| (iii) no stabilizer, for T² = T | \|0> ⊗ phi with x1x2 (T² = 0 ≠ T) |
| (iv) magnitude law `hmul`, (v) spanning `hspan` (supplied in the Lean) | a fake support, e.g. II IZ ZI IX XI, with a nilpotent T |
| (vi) which partial swaps count | decides whether products are needed (Step 6) |

**Step 2b, layer.** This is a sufficiency test.

**Step 3, test (`covers`).**

| reading | result |
|---|---|
| Affine equations only | **Collision**. Least exact-but-underivable case: state #0 (\|00>) with f = x1 + x0x1. Its twin is any non-exact polynomial of the same state, which is also underivable. |
| Affine equations + core-only swaps, `other` only | **Collision**, same least case. Holds for 0 of 355 states with a stabilizer. |
| Affine equations + core-only swaps, `other` + `change` | **Determined** (925/925). |
| Affine equations + swaps in all frames, `other` only | **Determined** (925/925). Proved for all n by N1 plus 2.5. |

The same four results hold for the CJ law.

**Step 4, force.** Record: "the origin is outside the ID support". Target: "an exact c = 1 quadratic exists". Stabilizer-free states only.

- n = 2: **Is** (10 of 10; proved).
- n = 3: **Both**. Least yes: clifford_prod3 C0. Least no: Z0.

**Step 6, repair.** With core-only swaps, the collision is repaired by adding products, which means paid `change` nodes. Measured against affine equations plus core lifts, the price is:

| law | k = 1 | k = 2 |
|---|---|---|
| ID | 1 node | 5 nodes |
| CJ | 1 or 3 nodes | 5 nodes |

Against affine equations alone, the price would be k(2n−k) + k(k−1)/2 nodes. Admitting swaps in frames that mix stabilized and residual qubits repairs it at cost 0 (free `other` only). That is the minimum, and Lemma N1 gives the construction.

**Step 7, composition.** The classification is invariant under Clifford relabeling: the family is closed under it, and all 720 explicit maps at n = 2 were checked. The ID maps are affine and the CJ maps are linear, so a pass in one frame carries over to all frames.

**Steps 8-9, outcome.**

- **Prove:** the ID-law theorem for all pure states in the linear-span form, with N1 as a certificate. The stabilizer-free core is Haug's.
- **Reduce:** the "products with affine factors" premise is unnecessary once all-frame swaps are admitted.
- **Refute, with witnesses:**
  - the manuscript's definition against its own witness;
  - the claim in TEX:53 about what the script verifies;
  - the origin test as a c = 1 certificate at n ≥ 3.

---

### Files (all in this folder)

- `DOSSIER.md` (this file) and `results.json` (claim id → status, evidence role, pins).
- Core and self-test: `bellcore.py`, `selftest_core.py` / `.log`.
- Checks and logs:
  - `check_pure.py` / `.log` / `.json`
  - `check_mixed.py` / `.log` / `.json`
  - `check_ideal.py` / `.log`
  - `check_lemma.py` / `.log`
  - `protocol_reading.py` / `.log`
- Replay: `pins.py` / `.log`; `make_results.py`; `run_all.py` / `.log`.
- Figure: `draw_figure.py` → `bellrig_figure.svg`.

Rerun: `python3 run_all.py` (about 35 s; `pins.py` reads the repository read-only through `git show`).
