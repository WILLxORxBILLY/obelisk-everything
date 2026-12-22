# Prior-art audit

**tracker #226** (third part). Agent-written, 2026-11-14. An audit of the statements of the second
part (`records/runs/20261114-interface-closure/`, I1 to I9) and of the tools of this part against
five literatures: lumpability, observability rank, Krylov subspaces, minimal realization,
conservative network transport. Prior art can show what is already known; it adopts nothing.

**How it was done.** Four scouts, one for each literature (realization theory took observability
rank and minimal realization together), each followed by a second, independent reader who opened
the decisive sources again. Their notes, with what each read and how, are in `prior_art/`
(`lumping.md`, `realization.md`, `krylov-distance.md`, `transport.md`, each with a `_check.md`).
This page is the owner's digest of those notes. The reading level of every source is given in
the tables: most were opened by a scout and the decisive ones of the scouts a second time; some
were read only through another work ("secondary"); a few are cited from memory with no source
opened, and say so; and the sources for F3 (Alon's paper among them, which is decisive for
F3 (c)) were opened once, by the owner, after the scouts had finished. "Not found" means not
found in the searches listed in the notes. It does not mean that nothing exists. The reviewer of
this part compared this digest with the notes (`reviews/adversary.md`, finding 9 and the verdict
on F6): the verdicts match the notes; one summary sentence here said more than the tables and
is corrected.

## 1. Verdict, statement by statement

| Statement of the second part | Verdict | Nearest sources |
|---|---|---|
| **I1** the least closed observation is the span of the readings and their successive rates of change | **Classical.** It is the observable part of a linear system (Kalman) and the smallest exact linear lumping | Ovchinnikov, Pérez Verona, Pogudin, Tribastone, *CLUE*, Bioinformatics 2021 (arXiv 2004.11961), supplementary Prop. I.1 and Algorithm 2, which re-prove Li and Rabitz 1989, 1991 (full text). The Kalman form: from memory, no primary source opened |
| **I3** the depth numbers are closed exactly when the totals between layers are the same along each layer | **Classical criterion, applied.** Strong (ordinary) lumpability of a Markov chain | Kemeny and Snell, *Finite Markov Chains* (1960; theorem number not verified); Buchholz, J. Appl. Probab. 31 (1994) 59–75 (both secondary). Applying it to the layers of the board is ours |
| **I4 (a), (b)** at least D_O + D_I + 3 numbers; max(D_O, D_I) + 2 with moves straight across | **Known technique, statement not found.** The mechanism (a power of a matrix with no negative off-diagonal entries vanishes below the distance and does not at the distance; the resulting staircase of independent vectors) is published for controllability of networks | Yazıcıoğlu, Abbas, Egerstedt, *Graph distances and controllability of networks*, IEEE TAC 61 (2016) 4125–4130, Lemma 3.1 and Theorem 3.2 (full text); Zhang, Cao, Camlibel, IEEE TAC 59 (2014) 745–750, Theorem 2 (prose read, formulas lost in extraction). Not found: readings that are amounts on whole sets, the distance measured inside the set to a cell that can leave it (which uses that the total is kept), two sets with a separating middle set, the "+1" from the pattern at rest |
| **I4b** one side's observer: max(D_O + 1, L_O) + 1 | **Half is a published special case.** The "L_O + 1" half, for undirected graphs with the adjacency matrix | Godsil, *Controllable subsets in graphs*, Ann. Comb. 16 (2012) 733–744, Lemma 4.1: covering radius ≤ dual degree, where dual degree + 1 is the rank of the walk matrix (full text). The "D_O + 1" half and the combination were not found |
| **I4 (c)** on the board with single moves: exactly 2n − 1 | **Not found as a statement.** Its two halves are the technique above and the classical criterion of I3 | — |
| **I8 (a), (b)** the least number is reached exactly when the next rates of change are combinations of the earlier ones | **Classical in kind** (a Krylov sequence stops at the first dependent vector); the form with two readings and the step that the other amount is then also in the span were not found | CLUE supplementary, Algorithm 2 (the tool) |
| **I8 (c)** the least observation need not be a grouping | **Known phenomenon.** Minimal exact linear lumpings need not be partitions | CLUE supplementary, Remark I.1 (an example with overlapping lumped variables). Our five-cell example is ours |
| **I2** the obstruction lemma and its positive form | **Not found** | — |
| **I5, I6** band-by-band readings cost of the order of a whole side | **Not found** | — |
| **I9** paired moves: exactly 2⌊(n−2)/2⌋ + 3; laws the same along the surface reaching it | **Not found.** Related only loosely: the least order of a positive (Markov) realization can exceed the degree | Benvenuti and Farina, Kybernetika 39 (2003) 217–228 (secondary) |

So, of the second part: I1 and the criterion of I3 are classical realization and lumping theory.
The lower bound I4 uses a published technique from the controllability of networks, turned from
inputs at single nodes to readings of whole sets; the statement itself, with its two sets, its
distance to an exit and its middle set, was not found. The statements about the board (I4 (c),
I5, I6, I9) and the obstruction lemma were not found. None of this should be called new without a
wider search; the literatures of zero forcing, output controllability and functions of Markov
chains (Gilbert 1959 and after) were only touched.

## 2. The tools of this part

| Tool | Status | Source, as read |
|---|---|---|
| Uniformization and its Poisson tail (F1) | Classical | Jensen, Skand. Aktuarietidskr. 36 (1953) 87–91 (bibliographic record only); a modern statement: Sherlock, Comput. Statist. 36 (2021) 2863–2887, eqs. (5), (6) (full text). The bound for a reading is the dual one-line step, re-derived by the second reader |
| Finite-horizon (time-limited) Gramians and balanced truncation | Classical technique; not used in a proof here | Redmann, Systems Control Lett. 2020 (arXiv 1907.05478), origin credited to Gawronski and Juang 1990; Schröder and Voigt (arXiv 2006.02495) for non-zero initial values (both full text). These bound forced systems from rest. For an unforced system whose law keeps a total (an eigenvalue zero), no a priori bound was found |
| Decay of singular values of Gramians | Classical technique; not used in a proof here | Beckermann and Townsend, SIAM Review 2019 (arXiv 1609.09494), Theorem 1 and Corollary 4 (full text); Baker, Embree, Sabino, SIAM J. Matrix Anal. Appl. 2015, restating Antoulas, Sorensen, Zhou and Penzl (secondary). A band-independent rank estimate from these is a conjecture of a scout, not a cited result |
| Widths for transport against diffusion | Context for F4 | Greif and Urban, Appl. Math. Lett. 2019 (arXiv 1903.08488) (full text): for transport of data with a jump the best N-dimensional approximation improves only like N^{−1/2} |
| The inequality for sums of real exponentials (F2) | **Confirmed in the source** | Borwein and Erdélyi, J. reine angew. Math. 476 (1996) 127–142, Theorem 3.2 (author's copy, full text, read by three readers): for f = a₀ + Σ_{j=1}^{n} a_j e^{λ_j t}, real a_j and λ_j, and y in (a, b), \|f′(y)\| ≤ (2n − 1)/min(y − a, b − y)·max_{[a,b]}\|f\|; Theorem 3.3 gives a lower bound (n − 1)/(e − 1) in place of 2n − 1. It holds for real exponents only |
| How sharp a front a Markov state can make | Context for F4 | Aldous and Shepp, Comm. Statist. Stochastic Models 3 (1987) 467–473: among phase-type distributions of order n the Erlang has the least variation (read through Arnold, Statist. Sci. 22 (2007), secondary); O'Cinneide, Ann. Appl. Probab. 1 (1991) 219–227 (secondary); the steepest-increase property, He, Horváth, Horváth, Telek, Adv. Appl. Probab. 51 (2019) 168–183 (full text) |
| How sharp a front a state that is not a law of amounts can make | Context for F4 | Battagliola and Peralta, arXiv 2604.26304 (2026): an explicit family of matrix-exponential distributions of order n whose squared coefficient of variation is of the order of log³n/n², against 1/n for Markov ones (read through a summarising fetch); Mészáros and Telek, Probab. Engrg. Inform. Sci. 36 (2022) 1171–1187 (abstract): numerical families, also with real eigenvalues. No proved lower bound for such distributions was found |
| Rank of a table close to the identity (F3 (c)) | Classical; **confirmed in the source** | Alon, *Perturbed identity matrices have high rank: proof and applications*, Combin. Probab. Comput. 18 (2009) 3–15 (author's copy, read by the owner through a quoting fetch): Lemma 2.2, for a real symmetric table with ones on the diagonal and other entries at most ε, rank ≥ n/(1 + (n − 1)ε²), which the paper calls well known; and the main theorem, for a real table with diagonal at least ½ and other entries at most ε, 1/(2√n) ≤ ε < ¼, rank ≥ c·log n/(ε² log(1/ε)). F3 (c) proves the lemma again and uses it with entrywise powers, which is the method of that paper |
| Entrywise approximate rank (F3 (b), (c)) | Classical notion; the bounds of F3 for the forecast table were not searched for | Alon, Lee, Shraibman, Vempala, *The approximate rank of a matrix and its algorithmic applications*, STOC 2013 (abstract only): the least rank of a table within ε of every entry. Udell and Townsend, *Why are big data matrices approximately low rank?*, arXiv 1705.07474 (abstract only): tables given by a smooth function of bounded hidden variables have such a rank of the order of the logarithm of their size. The table "is x at least j" of F3 (b) is the "greater-than" table of communication complexity; its literature was not opened |
| Order kept by a chain that moves one step at a time (F3 (a)); Hoeffding's inequality (F3 (b), (e)) | Classical; from memory, no source opened | Stochastic monotonicity of birth-and-death chains (the criterion for a general chain is Massey's; the reviewer used it for F3 (d)); Hoeffding, J. Amer. Statist. Assoc. 58 (1963) |
| A mixture replaced by a small sample of its terms (F3 (b), (e)) | Classical; from memory, no source opened | The empirical method attributed to Maurey; for oscillations, random Fourier features (Rahimi and Recht, 2007). F3 (e) applies it to the representation of the amounts by the damped oscillations of the uniformized chain; whether that application is in the literature was not searched |
| Error bounds for chains that are nearly lumpable | Context | Michel and Siegle, Performance Evaluation 2024 (arXiv 2403.07618), Theorem 5 (full text); Franceschinis and Muntz, Performance Evaluation 20 (1994) 223–243 (secondary). Upper bounds on the error of a given reduction; nothing on the least dimension |

## 3. Classical realization theory against what is specific to the interface, for this part

- **F1 is classical in its means.** (a) is uniformization. (b), the smaller board, is a
  truncation of the state space with the error counted in moves; no source was searched for
  this exact form, and it is elementary. (c) is the theorem of Schmidt, Eckart and Young applied
  to (b). What is specific is only what is being counted: the far bands of each side.
- **F2 is an application of a classical inequality.** The scouts found no statement that links
  the inequality of Borwein and Erdélyi to the forecasting of amounts, and no sup-norm version of
  the Aldous and Shepp bound. The second reader of the transport literature writes that none of
  its sources "is about interfaces, two sets, or lattice geometry".
- **F3 puts classical facts together.** That a chain moving one step at a time keeps the order
  of its amounts, that a table close to the identity has high rank, and that a mixture can be
  replaced by a small sample of its terms, are all textbook matter. Their use here (the two
  amounts of the interface are mixtures of cumulative amounts, and of damped oscillations; the
  forecast table at the times between crossings is close to the identity) was not looked for in
  the literature; it was found after the scouts had finished, and only the three sources named
  in section 2 were opened for it, by the owner.
- **F4 agrees with what is known in kind**: fronts carried by transport compress like the square
  root, diffusion compresses fast, and states that are not laws of amounts can be much sharper
  than Markov ones of the same size.

## 4. What was not covered

Kalman's and Gilbert's original papers; Kemeny and Snell, Buchholz, Franceschinis and Muntz,
Aldous and Shepp, O'Cinneide and Jensen in the original; the literatures of zero forcing and
output controllability in depth; the Hankel singular values of delays (seen only as search
snippets); anything on lattices with the eight neighbouring moves; the literature of
communication complexity on the approximate rank of the "greater-than" table, which bears on
F3 (b) and may hold a better bound than the one proved here.

## 5. How the web was read

Searches used generic mathematical terms only; nothing about the project, Will or any file was
sent. Pages were read through the search and fetch tools; nothing was uploaded and no software
was installed. Sites read: arxiv.org and its HTML mirror, authors' pages (tamu.edu, rug.nl,
uwaterloo.ca), EuDML and mathdoc records, Project Euclid, Cambridge Core abstracts, Wikipedia.
Several PDFs fetched by the scouts sit in this session's tool cache, outside the repository; they
were not copied into it and have not been deleted. Where a PDF would not render, a scout
extracted its text with a throwaway script in the session's scratch folder. Lapses the scouts
recorded themselves: one read a site's robots file only after its third request to that site
(nothing it asked for was disallowed), and one made two requests to a site before reading it.
One request was refused (HTTP 403) and was not retried. After the scouts, the owner made three
searches and three fetches for F3 (the author's copy of Alon's paper on princeton.edu, an
abstract on arxiv.org and one on the ECCC site of the Weizmann Institute), with the same generic
terms; no robots file was read for those three sites.
