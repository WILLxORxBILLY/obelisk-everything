# Report 11 · Can exclusion force zero error?

[Interactive atlas](atlas.html) · [Eight plates](README.md#visual-atlas) · [Replay index](README.md) · [Previous reduction](../guard/REPORT.md) · [Starting point](https://github.com/WILLxORxBILLY/obelisk-everything/commit/96b82d2c32ffffa0b04fa6d5104ea4ecff8a1b4a)

**The general implication remains open.** [Section 7](#7-a-sharper-target-for-the-program-itself) gives an exact condition on a choice of exclusion program. We can remove superpolynomially many errors using conditions on either side of the circuit. One condition needs a sound local calculation only occasionally. Another requires no way of recognizing an error.

## 1. What must be proved

For fixed $m\ge1$, $D_m$ excludes one of $m+1$ colours deterministically in polynomial time on disclosed circuits with a single nonblank colour of mass at least half. Every invalid reply is unconstrained. Even one wrong nonblank seed can invalidate the query. A clocked zero-error procedure may blank, must never err on legal inputs, and must succeed at least half the time. This convention is equivalent to expected polynomial time on the promise by truncation and repetition. All polynomial bounds use true input bits $H$.

[Report 10](../guard/LISTS.md) makes $D_m$ plus $\mathrm{prBPP}=\mathrm{prZPP}$ equivalent to deterministic dense search, also equivalent to $\mathrm{prBPP}=\mathrm{prP}$. Even $m=1$ therefore includes [Fortnow's Promise-ZPP question](https://blog.computationalcomplexity.org/2025/01/my-drunken-theorem.html). [Li, Pyne and Tell, Theorem I.15](https://eccc.weizmann.ac.il/report/2024/139/download/) give a different characterization using certified derandomization. Their certification condition is an additional hypothesis here.

Consider **total binary** circuits $f$ on $n$ raw bits with fewer than $2^k$ minority tapes, $k=\lfloor n^\gamma\rfloor$ for any one fixed rational $0<\gamma<1$. Take $k\le n-2$, handling bounded small arities by counting with strict predominance. Zero-error recovery on this class is **equivalent** to $\mathrm{prBPP}=\mathrm{prZPP}$. The easy direction draws a seed for bounded error. In reverse, amplify a bounded-error decision to success at least $3/4$ and use [the explicit extractor rows](../guard/ONE.md). A row majority can be wrong only if at most half the votes are correct. A set of $2^k$ such rows would contradict the $1/8$ extraction guarantee. Apply recovery, with no query on an unpurified two-colour output. This only needs recovery on the resulting images.

## 2. A syntax condition on the frequent side

[Full proof and gate accounting](FLATS.md). Suppose on an inverse-polynomial fraction of random centres a clocked procedure can produce an affine flat through the centre of dimension $d$ with some colour on at least $1/2+\delta$ of its points. Every return must be sound, including at unusual centres. Require known polynomial bounds on $1/\delta$ and $2^{k-d}$ and the size inequality there, automatic or covered by counting at the stated power scale for $d\le k$.

There is a zero-error sampler. Keep only charts adding provably many fresh seeds, certified by counting ordered triples from previous charts via binary elimination. This works even with a large shared core. On the 16-bit example the union reaches 36 while the pairwise lower bound has fallen to −48. A deterministic chart at **every** centre even gives deterministic recovery. The partial version suffices for a legal $D_m$ query. Testing arbitrary suggested flats for purity is coNP-complete even when the centre is known correct on promised total circuits by [§4](FLATS.md#4-a-syntactic-supply-of-pure-flats). A sufficient gate proof can be far simpler.

## 3. A condition on the errors without a recognizer

For the set $S$ of wrong nonblank tapes, suppose each error apart from at most $J$ is the XOR of at least $\rho |S|^2$ ordered triples of errors. Given polynomial bounds on $J,1/\rho$, deterministic recovery works on total inputs. With blanks and correct mass at least half we can form a legal sampler. Its success is at least $33/49$. Apply $D_m$ for exclusion. For $m>1$ that call can leave several answers.

The [Fourier proof](FLATS.md#3-an-alternative-without-finding-any-flats) bounds the mass of the errors on **every translate** of a small-bias probe set. A strict majority of errors on a large enough flat through each error works with inverse-polynomial margin, even without a procedure producing any such flat. A vanishing margin and near-maximal *average* triple counts still permit errors on every point of a prescribed polynomial probe set. [Lean](Triple.lean) checks the local triple bound and Fourier estimate under the stated character identities.

In particular, a simultaneous bank of $s$ shared products with $s+k\le n+O(\log H)$ suffices. [The proof](BIAS.md) also handles a width-$w$ panel determining the answer with $s+w+k\le n+O(\log H)$, provided the original answer circuit is available for the probes. No efficient panel decoder follows. A separate [adaptive criterion](native/RANK.md) applies to disclosed feature maps with searchable pair tests.

## 4. What the language verifies

The [native control](native/README.md) uses actual build, Force and cover judgments. Rotating the rare error line spoils a three-vote correction on two seeds. One leaked payload destroys exclusive support. A legal colour, a raw satisfying seed and a complete tagged model are different objects. In the [December 21 problem](../../PROVENANCE.md) the cube concerns joint **labels on an attained record**. Neither parity nor the paid formation of a product implies existence of an executable selector. Nothing here changes a rule of the original [algorithm](../../Algorithm.lean).

## 5. The obstruction on disclosed syntax

[Recognition and cost proof](COST.md) · [Two actual circuits](gap.json) · [Reversal data](boundary.json)

Even among circuits where a fixed one-hot prefix already gives the right answer, recognizing whether the errors have the simplest possible shape can encode CNF unsatisfiability. There is a simultaneous gap in **minimum** shared products, minimum products plus panel width, low-degree rank, and pointwise triple abundance. This persists for a supplied bank with additive excess bounded by an arbitrarily small fixed positive power of the base cost, as quantified in C1. It obstructs a complete recognizer, while leaving sufficient constructions open.

On the 270-bit control, changing three bits of the circuit description changes the error rank at degree one from 16 to 271. Both descriptions have 145386 bits and 17955 tagged clauses. A separate population circuit shows that just beyond logarithmic product excess even the entire polynomial-size raw monomial test can lose its rank deficit. The proof of sharpness concerns that criterion.

## 6. A sharp access bound, including exclusion

[Access theorem and limits](ACCESS.md) · [Lean](Trace.lean)

A fully disclosed family with at most $B$ bad tapes defeats zero-error procedures and deterministic one-level exclusion reductions under **both** limits of $p$ affine readings of the whole syntax and $B$ seed readings, with the per-target charges specified in A1. The affine budget admits arbitrary global linear combinations and covers shared banks with products plus width at most that budget. At $p+1$ syntax readings the answer is deterministic. At $B+1$ seed readings a translated unanimity test works with zero error if $2B(B+1)\le2^n$. Thus in the stated model the bounds are exact.

The single-trace proof also constructs one oracle and one fixed extension of its first-level exclusion problem which together still fail deterministic bounded-error simulation. This is **not** a counterexample to the implication in §1. An algorithm witnessing $D_m$ has a program, and an outer computation may exploit that program or use larger portions of the syntax. A first-level extension need not answer correctly about circuits calling the extension.

**Remaining question.** Can the disclosed gates produce a sound partial chart on inverse-polynomially many centres, or otherwise obtain a zero-error answer, without deciding a global recognition problem? Neither an efficient construction on every extractor image nor a general impossibility follows here.

## 7. A sharper target for the program itself

[Equivalence and proof](LEAKAGE.md) · [Adaptive control](bases.log) · [Lean](Bases.lean)

**Under $D_m$, the missing equality is equivalent to existence of an implementation whose wrong exclusions lose just one dimension on canonical restrictions.** Keep $d$ trailing bits where $k+2\le d\le k+O_m(1)$, and treat the prefix in fixed-size field coordinates. Every block is over three-quarters correct. The program may nevertheless exclude the true colour on mixed blocks. Consider just the prefixes where it actually does so.

It suffices that for every required source those prefixes, after polynomially many deletions, satisfy a single unknown nonzero polynomial relation in a uniform, polynomial-sized family with the individual exponent bound in L1. Degree in total can grow. The algorithm does not know the true colour, relation or deleted points. It chooses prefixes increasing the rank of whichever omission comes back. Enough disjoint complete bases certify a safe exclusion. Report 10 then gives deterministic dense search. Conversely under the extra equality and $D_m$, a deterministic gap solver supplies an implementation with **empty** leakage.

This gives a specific selection problem for a uniform program. Legality alone allows an implementation that defeats even the fixed-degree version, with a disclosed gate family. It does not follow that every implementation fails. In the 19-bit control the first completed basis gives a wrong exclusion. Requiring two disjoint bases tolerates one exceptional prefix. In the reversal ten deliberately placed errors defeat even that larger test.
