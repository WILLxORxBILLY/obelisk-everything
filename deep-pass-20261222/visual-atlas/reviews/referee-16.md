> The raw report of the sixteenth AI reader of this atlas. It read Theorem 2 (d) and Proposition 11 of GAUSSIAN.md. The author of the atlas asked for it, and is an AI agent of the same family. Nothing is changed below this box. The programs that it names are not part of the atlas. What was done about each point: [REVIEW.md](../REVIEW.md), G93 to G104.

# Referee report: Theorem 2 (d) and Proposition 11 of GAUSSIAN.md

File read: `visual-atlas/GAUSSIAN.md` as committed, 549 lines, sha256 `ee2b3cb9...645ddd`. A copy is in `read_version.md`. All line numbers are those of this version. While I was working, others edited the file in the working folder. See the section "The page changed while I was reading". My programs are in `t/` next to this report. They were written from scratch. I read parts of `tools/gaussian.py` and `REVIEW.md` after my main programs for both results were written, to see what was covered before. I copied nothing.

## Verdicts

| Result | Verdict |
|---|---|
| Theorem 2 (d), GM_2 <= 0.2701 Sigma | **correct as stated** |
| "No number below 0.26602 will do" (line 113) | **correct as stated** |
| Theorem 8 (b) with 0.406 | **correct as stated** |
| Proposition 11 (a), Z_q > 0 | **correct as stated** |
| Proposition 11 (b), both halves, and that both bounds are reached | **correct as stated** |
| The proof of Proposition 11, with (29), (30), (31) | correct. But one definition is missing, and the formulas are false if a reader guesses wrong (F1) |
| New part (c) and new (31) in the edited working copy | correct |

I found no fatal and no major error. I found four minor points (F1 to F4) and five points of wording (F5 to F9).

## The page changed while I was reading

The working copy (not committed, sha256 `0bc3d3ad...` when I last looked, copy in `working_copy_seen.md`) already holds repairs that were taken from an unfinished draft of this report. I compared it with my findings.

- **An error of my draft was copied, and must be taken out.** My draft said that for even operators all usual kinds of partial trace agree. **That is false.** I found this out only later, by a test (F1). `REVIEW.md`, row G98, now says "All operators there are even, so all conventions agree". Write instead: "The fermionic partial trace is meant. The ordinary one in the Jordan-Wigner picture gives other numbers."
- Repaired and right: F2, F3, F5, F6, F7, F8, the clause that defines the partial trace (first half of F1), and the example for the fixed parity.
- Still open: rho_G for a group of parties that do not stand side by side (second half of F1), and F9.
- **F4 is only half repaired.** The new text asks that "the two parties share nothing else". For q >= 4 that is not enough. Take the pairs X-Y and V-W. Then S_X = S_Y = log 2, but S^(4) = 2 log 2 and S^(3) = log 2. The page says log 2 and 0. Write "and nothing else is shared".
- New part (c) and new (31): correct. I derived them from (30), and compared (c) with the sum over all copies for 40 states with q = 3 and 4: equal to 4e-14. The two "exactly if" sentences are right too. The Schmidt decomposition must be the fermionic one: E_i and F_i are polynomials in the Majorana operators of X and of Y. With the ordinary one of the Jordan-Wigner matrix, copy after copy, (c) is wrong by up to 0.14 for q = 4 (`f1_newtext.py`). One clause would make this safe.
- Not checked: the new sentences that say that (c) is known for spins [ERI26, JUN26].
- The page and `REVIEW.md` already tell what I found. The verdict they give is the right one. Two details: the final number of climbs is 16,993, not 9,443. And for (d) I derived lines 122 to 126 in my own way; the other steps I checked along the lines of the page.

## Findings

**F1. Minor. Lines 491 and 492: "the partial trace" is not defined.**
The proof needs the *fermionic* partial trace. This is the operator tau of the algebra of Y with Tr(tau O) = Tr(M O) for every O in this algebra. The note lets operators act through the Jordan-Wigner representation (line 33). There a reader will take the ordinary trace over the tensor factors. But Y has modes in many copies, and traced modes stand between them. Then the two are different, also for even operators.
Evidence (`d14_partial_trace4.py`): with the fermionic one Z_q = Tr tau tau^* holds to 1e-13 for q = 3 and 4. With the ordinary one, copy after copy, Tr tau tau^* is between 0.62 and 1.17 times Z_3, and between 0.55 and 1.03 times Z_4.
The same holds for rho_G in line 486, if the modes of the group G do not stand side by side. Example: order A, C, B, D, with A-B and C-D maximally entangled. For G = {A,B} the fermionic purity is 1, and Z_2 = 1. The purity of the state of the two separate sites is 1/2 (`d15_group.py`).
An earlier draft of this report called this a point of wording and said that all conventions agree. That was my error.
Repair: add on line 491 "The partial trace keeps the Majorana products that lie in Y, and multiplies them by the dimension of the rest. In a Jordan-Wigner picture in which the modes of Y stand first, it is the ordinary one." Say in Definition 3 or on line 486 that rho_G is meant in the same way.

**F2. Minor. Line 510** ("In that family all steps of the proof of (d) up to (4a) are equalities, except one").
This is true only for 0 < 1-4eps <= sqrt2-1.
- For 1-4eps > sqrt2-1 the step m'_j >= gamma_j - gamma_j^2 is strict too. At 1-4eps = 0.8 the slack is 0.061.
- For 1-4eps < 0 the majorization step is strict. At -0.2 the slack is 0.36. There it is the step p_i <= y(p'_i) that is an equality.

Evidence: `b7_family.py`. By hand: in the family m_1 = xi(alpha) and m'_1 = alpha - alpha^2 with alpha = 1-4eps. But gamma_1 is the *smaller* root of xi(gamma) = m_1, so gamma_1 = alpha only up to sqrt2-1.
Repair: add "for 0 < 1-4eps <= sqrt2-1, where the largest quotient lies".

**F3. Minor (rounding). Lines 139, 368 and 510.**
Line 139: "No climb from a random state went higher than the first of these" (0.26602). Line 368: "The dashed line is 0.26602 Sigma. No state above it was found." Line 510: "Is it the first one?"
The family itself is above 0.26602. Its largest quotient is 0.2660206861, at 1-4eps = 0.169467. The proof on line 132 needs exactly this. So these sentences are false in the seventh decimal, and the best number cannot be 0.26602.
Repair: where an upper statement is meant, write 0.266021, or "the largest value in the family, 0.2660207".

**F4. Minor (an argument that lacks a condition). Line 497.**
"The second one, if every mode of X is maximally entangled with a mode of Y: then S_X = S_Y = n_X log 2, so S^(q) = n_X log 2 ..., and S^(q-1) = 0."
This needs "and nothing else is shared". Counterexample to the chain: X has mode 0, Y has modes 1 and 2, W has mode 3, and 0-1 and 2-3 are maximally entangled. Then S_Y = 2 log 2, S^(3) = 2 log 2 and S^(2) = log 2 (`d12_line497.py`).
The claim itself (the bound is reached) is still true, also in such cases: the state is a product, and Z_q is a product over the factors. I confirmed exact equality for 8,460 states in which the rest shares anything it likes.
Repair: add "and nothing else is shared", or give the product argument.

**F5. Wording. Lines 132 and 135.** The number 0.26602 is "shown by the states below", but below only Sigma is given for these states, not GM_2. The reader cannot check the number there.
Repair: add, with alpha = 1-4eps: GM_2 = 1/2 log[(1+alpha^2)^3/(1+4alpha^3+3alpha^4)], Sigma = 6 alpha^2 (1-alpha)^2, and the quotient at 0.169 is 0.2660205.

**F6. Wording. Line 132.** The 20,000 numbers are part of the proof. The page does not say how they were computed or how much room there is. The program of the atlas uses double precision.
I did it again with integers and outward rounding. The largest of the 20,000 bounds is at most 0.2700555389, so the room is 4.4e-5. Double precision is enough.
Repair: say "the largest of them is 0.27006".
Remark: the true maximum of (4a) is 0.2700187836, at gamma = 0.2005964. With finer parts the same proof gives 0.27002 (also checked with intervals).

**F7. Wording. Lines 494 to 496.** A matrix and a group of parties are both called G, in two fonts, two lines apart.

**F8. Wording (a gap of one clause). Line 127.** "For every l": for l larger than the number of negative eigenvalues there are no eigenvectors to take. There the right side no longer grows, and the left side does not fall, so the claim is clear.

**F9. Wording. Line 139** ("ran into states that are built from pairs, with all parties maximally mixed").
This cannot hold if one party has more modes than the two others together. My climbs with the sizes (1,1,3) and (1,1,4) also end at 1/4. There only A, B and the part of C that is paired with them are maximally mixed. The rest of C is pure by itself.
Repair: add "up to modes that share nothing with the other parties".

**Remark on the hypothesis "fixed parity".** It is needed, and the page could say so in one line. Take one mode, psi = (|0>+|1>)/sqrt2 and q = 3. Then Z_3 = 1/4, 0 or 1 if the mode is in party 1, 2 or 3. So without it (a) fails, the order of the parties matters, and both halves of (31) fail. For random states without fixed parity Z_q is often not real, and both halves fail often (`d6_mixed.py`).

## Theorem 2 (d): what I checked

**The proof, line by line.** All steps hold.
- (4), the trace 1/2 Sigma, and "equally many" (Sylvester's law): correct.
- The identity on line 123: correct. Checked symbolically, and on 7,451 random rational states of 11 shapes, some with an empty party, with 22,353 values of gamma of both signs. The counts of negative and positive eigenvalues were exact too.
- The signs of the factors, xi(sqrt2-1) = sqrt2-1, xi grows, the limit: correct.
- Case gamma = -g: correct. It is used only for g <= 0.366.
- Ky Fan step and majorization, also for odd numbers of terms: correct.
- y' as given; y'' = 4g(3g^3-7g^2-9g-3)/((1+2g)^3(1+g^2)^3) < 0. So H'' >= 16 chi - 4 = 0.3216 > 0: correct.
- The factor 12 chi (4 chi from the majorization plus 8 chi), and that the bracket falls: correct. The bracket is never used outside the range of y.
- gamma <= 0.05: the bound is 0.2674472 < 0.2675: correct.

**My own derivation of lines 122 to 126.** For a unit vector v put u = |G_d v|^2 with the diagonal blocks G_d, and delta = <v, Delta v>. The blocks of Gamma^2 = -1 give 1/2 (G_d^T Gamma + Gamma^T G_d) = G_d^T G_d - Delta. So <G_d v, Gamma v> = u - delta. Since |Gamma v| = 1, Cauchy-Schwarz gives |u - delta| <= sqrt u. And <v, D v> = (1+u)/2. So
-delta <= sqrt u - u and delta <= sqrt u + u.
On the j-dimensional space where Delta <= -m_j D this says xi(sqrt u) >= m_j. So sqrt u >= gamma_j and -delta >= m_j (1+gamma_j^2)/2 = gamma_j - gamma_j^2. Min-max gives m'_j >= gamma_j - gamma_j^2. The same with the other sign gives p_i <= y(p'_i). This agrees with the page. It also shows m'_j <= 1/4. Tested on 33,093 states.

**Attempts to break it.**
- 97,262 states with 0 to 4 modes for each party: random, near states built from pairs, near product states. No step fails beyond 2e-15.
- 14,580 rational states with exact determinants and rigorous logarithms, many of them close to the extremal state: (a) and (d) hold.
- 16,993 climbs with up to 9 modes in 11 shapes. No quotient was larger than 0.2660206861. In the run in which I classified all 3,966 end points, 2,816 were at this value, 1,148 near 1/4, and 2 had not converged (0.266017 and 0.266019).
- A trap for others: near states with Sigma about 1e-15 a plain computation shows quotients like 0.44 or 1.16. That is rounding. In 60-digit arithmetic they are 0.2500.

**The numbers.**
- 0.2701: proved with integer intervals (`a2_interval.py`).
- 0.26602: the quotient at 1-4eps = 0.169 lies in [0.26602053817, 0.26602053818]. I also made an exact certificate from the definitions alone. Take psi = (7943|000> + 5900(|011>+|101>+|110>))/12943. Its contraction, purities and covariance are exact fractions, and GM_2/Sigma = 0.266020403964594 > 0.26602 (`a4_certificate.py`).
- 0.406: 0.2701 x 3/2 = 0.40515.
- 4.33: 16 x 0.2701 = 4.3216. Also right: 0.3246 for q = 3 (0.3245930), and that the quotient rises steadily from 1/16 to its maximum along the family.

**Theorem 8 (b).** I derived Sigma <= 3/2 |Delta|^2 again. For each block between two parties the weights are 2, 3, 3 and 0. The step P_BC <= 1 - P_BA is used and is right. On 65,289 pairs of states the sum of the bounds reached 1.482 |Delta|^2, never more than 3/2. In 2,967 climbs GM_2/|Delta|^2 reached 0.12590. This agrees with the 0.126 on the page.

## Proposition 11: what I checked

**The proof, line by line.** All steps hold.
- V fixes the vacuum and sends c to c' and c' to -c. This is the J_Y = (0 -1; 1 0) of Definition 3. Correct.
- The sign (-1)^{l(l+1)/2} appears twice and cancels. (29) checked with matrices for all pairs K, L with 1, 2 and 3 modes (4,096 pairs for 3 modes).
- After the new order of the copies, J_Y = (0 -1; 1 0) and J_X = diag(j_X, j_X^-1). Checked as matrices for q = 3 to 6 and every Y. The second block is -j_X, because e_X e_Y = -e_Y e_X.
- "All parties are alike": for each Y the matrices J_Y^-1 J_X are the standard ones up to a signed permutation of whole copies. Checked for q = 3 to 6.
- Fixed parity is used three times: the order and the signs of copies, that |Phi><Phi| is even, and that tau and sigma are even. Each use is right.
- The partial trace of the second half is tau^*: correct for the fermionic partial trace, because the even operator A commutes with the algebra of Y. I also computed tau itself for q = 3 and 4: Tr tau tau^* = Z_q to 1e-13 (see F1).
- The sign (-1)^{|L|+|K||L|}: correct, and only K = L survives.
- (30): for |K| and |L| of different parity both sides are 0; otherwise y_K'^* y'_L is even and the trace splits. Correct.
- The powers of 2: D = 2^{n_X N/4}, D^2 rows, and -2/N log D^-2 = n_X log 2. Correct.
- The step for q-1 parties uses the same sigma with N/2 copies, and S^(q-1) has the factor 4/N. So Definition 3 is used consistently. For q = 3 it is Definition 2, and Theorem 10 (27), (28) use the same U.

**My own form of the proof.** Write sigma = sum s_KM E_K F_M in orthonormal Majorana products of X and of Y. Then Z_{q-1} = |s|_2^2 and Z_q = Tr (s s^*)^2. The rank of s is at most 2^{min(n_X,n_Y) N/2}. This gives both halves of (31) at once, with the minimum. It also gives the cases of equality: rank 1 for the first bound, and all singular values equal and of full number for the second.

**Attempts to break it.** My evaluator (`zq.cpp`) sums over the occupation numbers in all N copies, and gets the sign by counting crossings. It agrees with explicit operators on all copies, with purities (q = 2) and with Definition 2 (q = 3), to 1e-15.
- Exact integers, both parities, modes of the parties interleaved, empty parties allowed: 14,543 states with q = 3 (up to 5 modes), 4,953 with q = 4 (up to 5 modes), 309 with q = 5 (16 copies, at most 4 terms in the state, up to 6 modes). In 76,437 mergers Z_q is real and positive, does not depend on the order of the parties, and (31) holds.
- Near equality, exact: 16,833 states exactly on one of the two bounds, and 16,827 small changes of them. None crosses.
- Climbs for both quotients for q = 3 and q = 4: they come as close as 6e-11 and stay on the right side.
- (30) against the sum over copies for 53 states with q = 3, 4, 5: equal to 4e-13. For dense Gaussian states with q = 5, (30) agrees with the determinant (27) to 2e-14.
- (27) against the sum over copies for 6,937 Gaussian states, q = 3, 4, 5: equal to 4e-11.
- Larger Gaussian states through (27), q = 3 to 6: 1,286 mergers, both halves hold.
- The numbers in the remarks of section 8 are right: 7/4 log 2, 9/4 log 2 and 2 log 2 without signs, 2 log 2 with signs.

## Not checked

- The cited works, and every claim about what is new.
- The Lean files, the drawings, the programs of the atlas (read in part, not run).
- Theorems 3 to 7 and 9, Theorem 8 (a) and (c). Theorem 10 only as far as (27) is concerned, and the number for q = 3.
- Theorem 1 only by numbers (the contraction against sqrt(det N), 1e-14), not its proof.
- For q = 5 the sum over all copies was done only for states with at most 4 terms, and for q = 6 only the determinant.
- Whether 0.2660207 is the best number in (d). I found nothing larger, and have no proof.
- `REVIEW.md`, `README.md` and the web pages, except where they quote these numbers or this report. The new tests in the edited `tools/gaussian.py`.

## Programs (folder `t/`)

Run them with `../venv/bin/python` inside `t/`, with OPENBLAS_NUM_THREADS=1 if the machine is busy. Each run takes less than two minutes.
- Theorem 2 (d): `a1_onevar`, `a2_interval`, `a3_numbers`, `a4_certificate`, `a5_sharper` (the numbers); `b1_symbolic`, `b2_exact_steps`, `b3_lists`, `b6_own`, `b7_family` (the steps); `b4_climb`, `b5_climb2`, `b8_endpoints`, `b9_quarter` (climbs); `c1_thm8b` and `e1_more` (Theorem 8 (b)).
- Proposition 11: `zq.cpp` and `zq.py` (the sum over copies); `d1_check_engine` (is that program right?); `d2_exact_merge`, `d3_q5`, `d8_near_equality`, `d9_climb` (attempts to break it); `d4_formula30`, `d5_gauss`, `d11_dense_q5` ((30) and (27)); `d6_mixed` (no fixed parity); `d7_remarks`, `d10_signs`, `d12_line497`; `d13_partial_trace`, `d14_partial_trace4`, `d15_group` (F1); `f1_newtext` (the new text).
