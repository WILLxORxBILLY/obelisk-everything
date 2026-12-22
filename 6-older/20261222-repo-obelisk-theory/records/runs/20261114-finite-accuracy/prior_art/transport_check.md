tracker #226

# Independent check of the transport scout's citations (T5, T6)

Second reader, prior-art audit for the finite-accuracy step. Written by Skyfire (agent-written), 2026-11-14.
Scope: only the eight citations handed to me (one for T5 plus one related, six for T6). Statements A to I and
tools T1 to T4 and T7 were not in this list and are not covered here.

## How I read things

- Borwein and Erdelyi 1996: the author's own copy (Erdelyi's homepage PDF, crelle2.pdf). The fetch tool could not
  render it, so I decompressed the text streams of the cached copy with a small throwaway script in the session
  scratchpad (nothing installed, nothing copied into the repository) and read sections 1, 3, the proofs of
  Theorems 3.2 and 3.3, and section 8. The math comes out with glyphs scrambled, but the theorem statements can be
  read. Bibliographic data confirmed on the EuDML record (doc 153831). Note: this is the author's preprint, not the
  typeset Crelle pages; I did not compare the two.
- Arnold 2007 (Statist. Sci. 22(3), 407-413, arXiv:0801.4221): full text extracted the same way; Section 6 read.
  This is my only source for Aldous-Shepp and O'Cinneide 1991, so for those two the reading is secondary.
- He, Horvath, Horvath, Telek 2019: full text (author-hosted PDF), extracted the same way; Section 2 (Lemma 1,
  Corollary 2.1), the start of Section 3, and Section 4 read.
- Battagliola-Peralta 2026: arXiv HTML, read through the fetch tool's model with two targeted questions. That is
  close to full text but was filtered through a summariser, so I count it as full text with that caveat.
- Erdelyi 2017 (mathnet), Meszaros-Telek 2022 (Cambridge Core), Horvath-Horvath-Telek 2019 (arXiv abstract page):
  abstract only.
- Conduct: arXiv's robots file read first (crawl-delay 15 s, /abs, /pdf, /html allowed); the three arXiv requests
  were spaced out. One request each to every other site. Honest user agent on the one curl. No lapses to record.
- Searches (3): the Crelle bibliographic record; the journal version of arXiv:1901.08627; plus the fetches above.

## T5. Borwein and Erdelyi, J. reine angew. Math. 476 (1996) 127-142

What the source says (Section 1, Section 3):
- E_n = { a_0 + sum_{j=1..n} a_j e^{lambda_j t} : a_j, lambda_j real }. The paper itself calls this the
  "n+1 term exponential sums with constant first term". So its dimension is n+1 (at most).
- Theorem 3.1: sup over the symmetric class (a_0 + sum_j (a_j e^{lambda_j t} + b_j e^{-lambda_j t}), all real) of
  |f'(0)| / ||f||_[-1,1] is exactly 2n-1.
- Theorem 3.2: for every n and every y in (a,b), sup over f in E_n of |f'(y)| / ||f||_[a,b] is at most
  (2n-1) / min{y-a, b-y}. Proof: E_n is contained in the symmetric class, then a linear substitution.
- Theorem 3.3: the same supremum is at least (1/(e-1)) (n-1) / min{y-a, b-y}. The proof uses Chebyshev polynomials
  of an exponential, with n odd.
- Introduction: this is Schmidt's inequality ||f'||_[a+delta, b-delta] <= c(n) delta^{-1} ||f||_[a,b] for delta in
  (0, (b-a)/2), with c(n) = 2n-1. So the brief's delta form is stated in the paper in so many words.
- Remark 8.2: Theorems 3.2 and 3.4 extend to E*_n = { sum_{j=1..l} P_{k_j}(t) e^{lambda_j t} : lambda_j real,
  deg P_{k_j} <= k_j, sum (k_j + 1) = n }. Remark 8.3: only Theorem 3.4 (the Nikolskii inequality) extends to
  complex exponents and complex coefficients. The introduction says instead that "Theorems 3.1 to 3.3" extend to
  E*_n, so the paper is not consistent with itself about which theorems extend.

The indexing caveat: E*_n as written has dimension n, while E_n has dimension n+1, so E_n sits inside E*_{n+1}.
Read literally, Remark 8.2 gives the constant 2n-1 for a space of dimension n. That is weaker than Theorem 3.2 on E_n,
so the literal reading cannot be the stronger of the two possible intended readings. The safe use is this: for a
real-exponent polynomial-times-exponential space of total dimension d (constant term included), take the
constant 2d-1. If the stronger reading is wanted, it has to be checked against the typeset Crelle text.

How it maps onto the next step (my own judgment, not the source's): a reading h e^{tQ} e(0) of a generator whose
closed span has dimension d is a polynomial-times-exponential sum of dimension at most d. It lies in E_n only when the
spectrum on that span is real and semisimple. A real spectrum holds for reversible generators. Complex exponents fall
outside the theorem: a single cos(omega t) shows that no constant depending only on n can exist. That counterexample
is the scout's and it is correct, but it is not in the paper. Non-reversible laws, such as some laws with paired
moves, can have complex spectra, and then T5 does not apply.

Verdict: confirmed. Read level: full text (author's preprint).

## T5 (related). Erdelyi, Sb. Math. 208(3) (2017) 433-464

The abstract treats four classes: E_n (complex exponents and coefficients), E_n^+ and E_n^- (by the sign of
Re lambda), and T_n (purely imaginary exponents). Its sharp result is an L2-type point inequality for T_n,
|f(0)| <= about 3n times a weighted L2[0,1] norm, together with a lower bound of n. Bernstein appears only as a
keyword. I found no sup-norm derivative bound for complex exponents in the abstract. Verdict: confirmed as
related. Read level: abstract.

## T6. Aldous and Shepp, Comm. Statist. Stochastic Models 3 (1987) 467-473

Arnold 2007, Section 6, says this. Order n means the least number of transient states. Aldous and Shepp showed
that the Erlang distribution (gamma(n, lambda)) has the smallest coefficient of variation among phase-type
distributions of order n. The SCV of gamma(n) is 1/n, so SCV >= 1/n. Battagliola-Peralta, Eq. (1), as read through
the fetch tool: for X in PH(n), the infimum of the SCV is 1/n. Arnold's reference list gives vol. 3, pp. 467-473,
MR0925936. I did not confirm the issue number "(3)". I did not open the original. Since a PH law with a
representation of size m has order at most m, the bound also holds per representation size, and He et al. say this
too ("size m ... >= 1/m"). Verdict: confirmed. Read level: secondary.

## T6. O'Cinneide, Ann. Appl. Probab. 1 (1991) 219-227

Arnold 2007, Section 6, says this. With the Lorenz order X <=_L Y iff E g(X/EX) <= E g(Y/EY) for every
continuous convex g, O'Cinneide showed that the order-n Erlang is <=_L every phase-type variable of order n. Arnold
calls this a generalisation of Aldous-Shepp, and the scout's "more general" is right on that account. It is a
scale-free spread comparison. It is not a quantile or sup-norm statement, and none follows from it without further
work. Verdict: confirmed. Read level: secondary (the original was not opened).

## T6. He, Horvath, Horvath, Telek, Adv. Appl. Probab. 51 (2019) 168-183, doi 10.1017/apr.2019.7

What the source says (Section 2): a PH representation (alpha, A) has size m; the density is f(t) = alpha e^{At}(-A1).
The steepest increase property was first published and partly proved by O'Cinneide (their [8]), and Yao (their
[12]) gave the complete proof. It says f'(t)/f(t) <= (m-1)/t for t > 0; equivalently, f(t)/t^{m-1} is decreasing.
Lemma 1 is the sharp form: f'/f <= (m-1)/t - lambda, where -lambda is the eigenvalue of A with the largest real
part, which is real and negative. Equality holds for Erlang(m, lambda). Corollary 2.1: Y is stochastically
smaller than Erlang(m, lambda), so E[Y^n] <= (m+n-1)!/((m-1)! lambda^n). The paper gives the reference years of
O'Cinneide and Yao only as citation keys in what I read. I saw O'Cinneide 1999 in the key list and did not check
the year 2002 for Yao.

Correction to the scout's wording: the bound SCV >= 1/(m(m+2)) is not about ordinary PH laws that happen to have
finite support (an ordinary PH law has unbounded support). It is about the class FTPH_1 of Ramaswami and Viswanath
(2014): Z = b + (Y | Y < T), a truncated ordinary PH variable Y of size m (Section 3 and Section 4).

The scout's own quantile bound, F(t) <= F(s)(t/s)^m for 0 < s < t, holds. I checked it. Since f(u)/u^{m-1} is
decreasing, f(v t/s) <= (t/s)^{m-1} f(v). Substituting u = v t/s gives F(t) = (t/s) int_0^s f(v t/s) dv
<= (t/s)^m F(s). The paper does not state this; it is a derived consequence and has not been reviewed.

Verdict: confirmed, with the class correction above. Read level: full text.

## T6. Battagliola and Peralta, arXiv:2604.26304v1 (29 Apr 2026)

The PF-CME family: f_m(t) = C_m e^{-t} W_m(omega_m (t-1)), where W_m is the Fejer kernel raised to the power
r_m = ceil(log m), with h_m = 2 log m + log log m and omega_m = 2 pi / h_m. Its minimal ME order is
n_m = 2 r_m (m-1) + 1 (Proposition 1). Theorem 6: Var = Theta(log m / m^2), so SCV = Theta(log^3 n / n^2).
Corollary 7: this is o(1/n), so the family beats Erlang asymptotically. Earlier concentrated-ME results (Horvath
et al.; Meszaros-Telek) are described as numerical searches at finite n. The conclusion leaves open whether a closed
form reaching Theta(n^-2) exists. The paper neither proves nor cites any lower bound of the form SCV >= c/n^2 for
ME laws. It notes that ME(n) strictly contains PH(n), so the 1/n bound does not carry over.

The scout's note says the paper "separates the two rates" as front widths m^-1/2 (positive) and m^-1 (signed). The
paper does not use widths or fronts. It compares SCVs only. Widths follow from the SCVs by taking square roots:
about n^{-1/2} for Erlang and about log^{3/2} n / n for PF-CME. That is the scout's inference, not the paper's
statement, and the variable is n (the ME order), not m.

Verdict: confirmed (the note overstates what the paper says, as above). Read level: full text, via the
summarising fetch.

## T6. Meszaros and Telek, Probab. Engrg. Inform. Sci. 36(4) (2022) 1171-1187, doi 10.1017/S0269964821000309

The abstract says this. The most concentrated PH law of order N has SCV 1/N. Concentrated ME laws of odd order
N = 2n+1 can have SCV below n^-2.1, and those have complex eigenvalues. The paper gives numerical methods for
the real-eigenvalue case (CME-R), and "investigations show" that the best CME-R of order 2n+1 has SCV below
n^-1.85. The abstract gives no proof. The full text is paywalled and was not read. Verdict: confirmed. Read level:
abstract.

## T6. Horvath, Horvath, Telek, arXiv:1901.08627 (23 Jan 2019)

The abstract describes a numerical optimisation procedure with a "hyper-trigonometric representation" and says
no symbolic construction of the most concentrated ME functions is available. It gives no SCV values. The arXiv page
says only "submitted for publication". The journal reference "Stoch. Models 36(2) 2020" is unconfirmed: one search
snippet (discovery only, not evidence) shows a later paper citing Horvath, Horvath, Telek, "High order
concentrated matrix-exponential distributions", Stoch. Models 36(2): 176-192 (2020). The title differs slightly and
I did not open the journal record. Verdict: confirmed for the content. The journal reference is from a secondary
snippet and unconfirmed. Read level: abstract.

## What this does and does not give the next step (my judgment)

- T5 gives a rigorous, n-dependent smoothness bound only for real-spectrum readings. Its constant is linear in the
  number of exponentials, which is the same linear growth as the exact closure dimension. On its own it does not
  give a band-independent approximate rank. It bounds how fast a d-term reading can change. It says nothing about
  how well few terms approximate many.
- T6 gives sharp positive (Markov) results: SCV >= 1/m, the Lorenz order, and steepest increase. These describe how
  sharp a front an m-state autonomous Markov surrogate can produce. Concentrated ME laws show that signed linear
  surrogates of the same order do much better (SCV o(1/n), proved for PF-CME). None of these sources gives a
  proved lower bound for signed surrogates. That is a real gap in the literature I read, which matters for
  separating a Markov state from a linear state.
- None of the sources is about interfaces, two sets, or lattice geometry. Any statement that combines them with the
  closure bounds C to G would be new work, not prior art.
