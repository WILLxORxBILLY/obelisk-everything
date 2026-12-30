# The missing quantifier between a selector and a hidden cube

[Transfer record and sources](PROVENANCE.md) · [One-bit archive replay](standard/README.md) · [New finite-stage proof](Uniform.lean) · [Countermodel](Omission.lean)

## What has actually been checked

The surviving `StandardComplexity` theorem is about **one** binary language, with the archive's `NPComplete` assumption and an exhausting schedule of `ClassP` questions. [AllPanels](standard/AllPanels.lean) derives the equivalent all-finite-panels statement for that bit, using the [reconstructed binary score](standard/PanelReplay.lean). This checks a characterization. Neither side has been established unconditionally.

The stronger G00557 report fixes $k>0$ and takes as domain $X$ the encodings with exactly **one extendible initial word of length $k$**. There can be many full completions. Denote that initial word by $Y(x)$. A panel $Q$ is any fixed finite list of polynomial-time Boolean questions of the whole encoding. No locality, fixed change budget, symmetry, output distribution or bound on their polynomial exponents is supplied. The condition in the report is

$$
\forall Q\ \exists r\ \forall y\in\{0,1\}^k\ \exists x\in X:
\quad Q(x)=r,\quad Y(x)=y .
$$

The report relates this to $P\ne NP$ using a special property of the promise problem in G00556. The recovered Lean header for the one-bit result does not include that argument. This study proves the following reductions of the **cube condition**. It does not formalize that additional complexity-theoretic identification or settle the condition.

## A precise finite target

Fix a single panel. Present its promised inputs on finite Boolean cubes of dimension $n$ with masks $g_{n,r}$ and words $Y_n$. Require two things.

1. Every masked point represents a genuine input giving its stated record and word.
2. Every genuine input has a representative giving its actual record and word at **every sufficiently late stage**.

For example, at stage $n$ include encodings of length at most $n-1$, using a final delimiter 1 followed by zeros. Set the mask to zero off the promise. The masks are mathematical indicators. Computing them efficiently has **not** been assumed.

[`eventual`](Uniform.lean) gives the exact equivalent

$$
\exists r,N\ \forall n\ge N\ \exists p_n,\quad
\deg p_n\le n-1,\qquad
\forall y,\quad
\bigoplus_{a:Y_n(a)=y}g_{n,r}(a)p_n(a)=1 .
$$

Indeed choose one input for each word at the same record and take the largest of their entry times. Apply [the finite cutoff theorem](PARITY.md) at every later stage. Conversely any one successful stage gives all words at an actual record. The record is fixed across stages. Weights can change with the stage. The equivalent column test retains every **nonconstant** raw coefficient of every masked joint product and asks whether the full column lies outside the span of the proper columns. No method for obtaining those coefficients at low cost follows.

The infinite multiplicity in the report follows from the all-panels cube condition when the class admits finite exceptions. For any bound $N$, refine the panel by singleton tests for the finitely many encodings of size below $N$. A full record of the refinement cannot contain any such input because at least two words are required. Forget the extra readings. Since there are finitely many old records, one works beyond every cutoff. [`cofinal`](Uniform.lean) checks this last step. With a countable enumeration of the allowed questions, use nested prefixes. Full records project to full records. The finitely branching tree has an infinite path if every level is nonempty, by repeatedly choosing a child with arbitrarily deep descendants. Representatives at depth $n$ can escape the first $n$ individual encodings by including their singleton questions. This compatible path argument is by hand.

## Sharp failure of the one-bit inference

[`noAvoid`](Uniform.lean) states that a panel has a full fibre iff there is no table $d$ assigning a **wrong** word to each record, $Y(x)\ne d(Q(x))$ everywhere. For binary answers a wrong answer can simply be complemented. For four or more words the distinction is substantial.

Here is a counterexample stronger than separate coordinate ambiguity. Take a finite word set $W$ of size at least three. Inputs are triples $(i,y,n)$ with $i,y\in W$, $i\ne y$ and $n$ a natural number. The answer is $y$. Permit finite panels which, above some index, depend only on $i$. This countable family is closed under joining panels, finite edits and Boolean postprocessing. It separates any two given inputs by a singleton question.

* For **every** panel and **every** proper subset of words, one record contains every word of that subset infinitely often. Choose an excluded label $i$ outside the subset. This works at every sufficiently large index.
* Thus every prescribed pair survives, every nonconstant binary function of the word stays ambiguous on some fibre, and every projection onto fewer coordinates can be full.
* The label panel $Q=i$ has **no** full record. Every fibre omits exactly one word. The omitted word depends on the record.

[Omission.lean](Omission.lean) checks the model, closure under joining, full proper subsets, the pair consequence and the failure. This is a sharp logical counterexample to inferring the cube from finite determination, exhaustion and binary ambiguity alone. The allowed class here is an abstract family. It is not the class of all polynomial-time questions on ordinary encodings, so it does not contradict G00557.

## Why a low-degree approach needs more input

Even with one fixed panel and one fixed presentation, the [sharp family](SHARP.md) shows why ignoring a single layer can lose support. Moreover replacing each case by $2^b$ labelled copies and ignoring those labels in both the panel and the answer leaves support unchanged. Every test weighted below raw degree $b$ now vanishes. More precisely the exact certificate degree rises by $b$ whenever finite. The odd-test pullbacks have the same degrees in $n+b$ variables as before. This is an immediate application of `cutoff`. A class of all questions might also query the labels, so this is a diagnostic about a proposed inference for a fixed panel.

The order of quantifiers matters even with a single exposed bit. For any fixed finite window a finite lookup question can return the first target bit throughout that window, excluding the full cube there. This is a polynomial-time question with a window-dependent description. No bound on the necessary window can depend only on the width. Conversely a different bounded panel for each window need not define any one uniform panel.

The remaining task in the original setting is to exclude a **single** polynomial-time panel with a globally valid missing-word table, or exhibit one. On the finite side the new rank and expansion results restrict simultaneous paid computations. They supply no bound on the full class in G00557. In particular the rank ceiling becomes automatic once the total width and paid count reach the raw dimension. The uniform obstruction remains open.
