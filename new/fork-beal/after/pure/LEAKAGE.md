# Exclusion on restrictions and one missing dimension

[Report 11](REPORT.md) · [Starting equivalence](../guard/LISTS.md) · [Power-scale reduction](../guard/ONE.md) · [Lean](Bases.lean) · [Finite protocol](bases.py) · [Data](bases.json)

## L1. An exact condition on an implementation

Fix $m\ge1$, $a=m+1$, a fixed rational $0<\gamma<1$, and a power of two $q=2^b\ge a+2$. Work over $\mathbb F_q$ in one fixed basis. Take any deterministic polynomial-time implementation $A$ of $D_m$, clocked everywhere. Normalize invalid response codes into $[a]$. Assume its guarantee only on its original promise. Use a fully disclosed **always-enabled** $a$-colour source on $n$ bits, with fewer than $2^k$ wrong tapes for $k=\lfloor n^\gamma\rfloor$. Call the prevailing colour $c$.

Partition the tape into $r=\lfloor(n-k-2)/b\rfloor$ field coordinates followed by $d=n-br$ trailing bits. Handle bounded small arities by direct evaluation with strict predominance. A prefix $x\in\mathbb F_q^r$ specifies a block of $2^d$ tapes, where $k+2\le d\le k+b+1$. Each block is **more than three-quarters correct**. Restrict the circuit literally, substituting the prefix bits by references to the two constants. Retain all gates and remap later wire indices. Call this $C_x$. Define
$$
 g(x)=A(C_x),\qquad E=\{x:g(x)=c\}.
$$
The set $E$ is the leakage. If a block is pure then $g(x)\ne c$. A mixed block is an illegal query even if it has a single wrong seed. Thus $|E|<2^k$. We never assume a stochastic distribution, recognition, or soundness of the invalid replies.

**Sufficient condition.** Uniformly from the disclosed source, provide $R\ge1$ distinct monomials in the $r$ field coordinates, and an integer exception budget $J\ge0$, with $R,J$ bounded by known polynomials in the source length $H$. In any one variable the exponent of each monomial is at most $e$ with $ae\le q-2$. Suppose some **nonzero linear combination**, unknown to the algorithm, vanishes on all but at most $J$ members of $E$. Equivalently, after those deletions the evaluation matrix on the leaked prefixes has rank strictly below $R$. One lost dimension suffices. No degree bound on the total across variables is needed. A uniform polynomial-time bijection with efficient inverse on prefixes is allowed before evaluation by querying its inverse at each chosen point.

Then one can deterministically exclude a colour different from $c$ in at most
$$
                       a((J+1)R-1)+1
$$
calls to $A$, or use direct enumeration in the small-domain case below. Each selected prefix is used only once. This is a condition on the **answers of one program** on disclosed restrictions. It can be weaker than a condition on all corrupted blocks.

**Equivalence.** Assuming $D_m$, the following conditions are equivalent.

1. $\mathrm{prBPP}=\mathrm{prZPP}$.
2. Some uniform implementation of $D_m$ satisfies the preceding condition on every such source.
3. Some such implementation works even with the fixed dictionary $1,x_1,\ldots,x_r$ and $J=0$.

For sufficiency it is enough to have the condition on the particular circuits produced by the [extractor and recoding reduction](../guard/ONE.md#12-almost-every-seed-can-work-and-the-same-uniform-problem-remains) from the joint questions in [Report 10 §§2–3](../guard/LISTS.md). The property is **existential in the program**. We do not prove that $D_m$ supplies such a program. The equivalence isolates a concrete target allowing many incorrect answers, even though the converse construction will have none.

## L2. Adaptive proof

Keep one active row span per omitted colour, initially zero. Whenever a span reaches dimension $R$, save its basis, clear just that span and keep going until some colour has $J+1$ complete bases. To add a row, for each colour select a nonzero vector in the annihilator of the current span by elimination. Its coefficients give a nonzero formal polynomial because the monomials are distinct. Multiply these $a$ polynomials. Their product is nonzero in the polynomial ring over a field and has degree at most $ae$ **in each coordinate**. There are at most $R^a$ raw terms, and identical monomials are combined with their actual field coefficients.

Find an unused point where the product evaluates nonzero. At a nonzero residual polynomial, at most $ae$ substitutions for the next coordinate make it the zero polynomial. Indeed any one nonzero coefficient polynomial in that coordinate has at most this many roots. At least two substitutions survive. Test them by collecting the residual coefficients. Enumerate the first needed leaves by depth-first search, descending only into nonzero residuals. There are at least $2^r$ leaves and at most a polynomial amount of work per visited root-to-leaf length. If $2^r$ is smaller than the displayed call bound, enumerate the original cube directly. For large $n$, $n\le 2b(r+1)+O(1)$, so this is polynomial in $H$ for fixed $b$. Otherwise checking at most one more leaf than the number of prior queries finds a fresh one.

The row lies outside **every** active span by construction. Whatever reply occurs, one rank increases. Before stopping, each colour has gained at most $(J+1)R-1$ ranks counting all its completed batches. This proves the call bound. Return the colour with $J+1$ completed bases. If it were $c$, each basis would contain at least one of the exceptional points, since no nonzero functional vanishes on a basis. The bases are disjoint. This would require $J+1$ exceptions. [Bases.lean](Bases.lean) checks the disjoint-exception argument, aggregate capacity and branching count. The polynomial argument and algorithm are written proofs.

The canonical substitutions change the raw header and wire references. If $u,v$ are the original AND and NOT counts, $w$ the payload width and $g_0(i)=2\lfloor\log_2 i\rfloor+1$, the new bit length is
$$
 \sum_{j\in(d,u,v,w)}g_0(j+1)+u+v+(2u+v+1+w)\lceil\log_2(d+2+u+v)\rceil.
$$
If the $d\le H'$ convention needs enforcement, retain $d$ extra unused ANDs and include them in $u$. Use the same deterministic rule for all prefixes. Fixed field operations, row elimination and the at most $R^a$ product terms have polynomial bit cost including the $r$ indices per exponent vector. No interpolation over an exponential tape table is required. A colouring where the condition fails can defeat the final conclusion, but cannot prevent the clock from stopping.

A slightly broader version allows a fixed **uniform list of polynomially many sparse polynomials** in place of the monomials. Use a common ordered monomial dictionary for coefficient storage and require the list to be linearly independent as formal polynomials, with the same individual exponent bound. Gaussian elimination checks independence. Any annihilator then still gives a nonzero polynomial.

## L3. Both directions and the quantifiers

Applying the procedure on every required almost-unanimous input gives deterministic dense search by the stated [Report 10 reduction](../guard/REPORT.md#2-how-close-to-unanimity-is-enough). This includes handling all invalid phases by the earlier packing argument. Hence $\mathrm{prBPP}=\mathrm{prP}$ and in particular $\mathrm{prBPP}=\mathrm{prZPP}$. The calculation returns only an exclusion. Extracting a seed requires the earlier reduction.

Conversely under $D_m$ and item 1, the same report already gives $\mathrm{prBPP}=\mathrm{prP}$. There is a **single** implementation handling both legal single-colour samplers with blanks and total samplers with one colour of mass above $3/4$. On this union of promises simulate two independent trials, using the first enabled answer or a default if both blank. For legal single-colour inputs this returns the desired colour with probability at least $3/4$. For total inputs the first trial suffices. Decide each output bit by deterministic simulation of this bounded-error promise and exclude any different colour. The two promises agree on their intersection. The resulting program is legal on every original input and never leaks on any block considered here. This proves item 3. Item 3 implies item 2 immediately.

Consequently, **if** $D_m$ holds and the equality fails, for every fixed implementation and every such uniform proposal there must be failures at arbitrarily large lengths. Otherwise a finite exception list could be handled by counting. On each failure the leaked prefixes span the entire feature space even after any $J$ deletions. This implies at least $\lfloor J/R\rfloor+1$ pairwise disjoint leaked bases by successively removing the earlier bases. There is no inference from rank alone to time hardness.

## L4. What legality cannot enforce

A legal implementation can systematically fail this proposal. Starting with any implementation, change it so that when two designated tapes of a query emit **different nonblank colours** it excludes 0, and otherwise uses the original program. This branch is recognizable by evaluation and is unreachable on a legal input.

Take total source colour 0 except for colour 1 on the all-zero suffix of each prefix in a selected set $U$. Designate the all-zero and all-one suffixes. The modified program leaks on **exactly** $U$. For a uniform example take $U$ to consist of prefixes of field Hamming weight at most $t=\lfloor\log_2(r+1)\rfloor$. For large $n$, its cardinality lies below $2^{O_b(\log^2 n)}$ and hence below $2^k$, yet it exceeds every polynomial in $H$ for the explicit polynomial-size counter circuit. Test each field word for nonzero, count these flags with the [population bank](COST.md#c5-sharp-order-for-the-raw-rank-criterion), compare with $t$, and AND with the suffix zero test. Padding a column to a power of two minus one costs at most twice its length in compressors. With fixed $b$ this uses $O(n)$ products and ordinary gates and $H=O(n\log n)$ with valid constant-width colour coding.

No fixed-degree total polynomial dictionary of the stated kind can give a relation here, even after polynomially many deletions in the original coordinates. For degree at most $u$ fixed, the field ball of radius $u$ is unisolvent for testing nonzero polynomials of individual degree below $q$. Set all but a monomial's support to zero. The restricted polynomial retains that term, and interpolation one variable at a time gives a nonzero evaluation. The same holds after translation. In the radius-$t$ ball pack disjoint translates of radius $u$ greedily with centres of weight at most $t-u$. Each selected centre forbids at most $h=\sum_{i\le2u}\binom ri(q-1)^i$ other centres including itself. The number available divided by $h$ exceeds every polynomial in $H$. At least one whole test ball survives. In particular the fixed affine dictionary fails robustly.

This reversal is limited. A product of $t+1$ distinct coordinate variables vanishes on this $U$, so a syntax-dependent dictionary of unbounded total degree solves the same example. The counterexample also leaves open choosing a different implementation. A wrapper spoiling every programming strategy has not been constructed.

**Field size matters.** On two colours over the binary field, the two proper zero sets of $x$ and $x+1$ cover the whole line. Returning the coordinate bit as the omission makes both colour spans proper for the dictionary $(1,x)$. There is no simultaneous rank-increasing point. This example concerns the row-selection argument. The condition $q-ae\ge2$ also provides fresh points for the deletion version. If $J=0$ one need only avoid the currently active spans, and $q>ae$ suffices.

**Lineage.** The algorithm extends the [two-colour adaptive test](native/RANK.md) to omission outputs with an unknown leaked colour, multiple disjoint bases and searchable field products. The quantifiers use the original [exclusion and explicit syntax contract](../exclusion/PROMISES.md). All changes of coordinates and feature computations are charged. The result is an equivalence and a barrier to relying on legality alone.

## L5. Disclosed reversal with actual queries

[bases.py](bases.py) uses $a=3$, $q=8$ with defining polynomial $X^3+X+1$, four field coordinates and seven suffix bits. Here $n=19$, $k=4$ at the square-root scale, $R=5$ with affine features and $J=1$. Colour zero is the prevailing colour. Each listed prefix has exactly one tape of colour one. The disclosure uses a disjunction of matching terms and retains the twelve complemented prefix wires first. Restriction substitutes the references to constants and preserves those gates. A mixed target elicits omission zero by comparing its first and last tapes. For these pure targets both tests return zero and the last retained prefix bit selects omission one or two. This can be extended using any original solver on targets where both inspected tapes blank, using any different colour on a single observed colour and arbitrary replies on demonstrated conflicts. The fixture requires no assumed general solver.

* With leaks at the origin and the four unit vectors, one deletion leaves a proper span. The first five replies complete an **incorrect** basis. Two disjoint bases of colour one finish on step 24, within the bound of 28.
* For the reversal, precompute the first ten distinct adaptive points on a transcript of omissions zero, then disclose exactly this error list. The same procedure finishes after ten replies, incorrectly excluding zero. Each of the two leaked bases survives as a full basis when one deletion hits the other. Every illegal answer remains allowed.

The [exact streams](bases.json) include the original gates and every consulted restriction. Both source circuits meet the strict minority bound of sixteen, with 1295 and 2616 bits respectively. [The log](bases.log) records $A,T,H,V,c,L$ for each source and a restriction. $V,c,L$ are counts for a two-bit tagged payload calculated by the original formula. The actual binary circuit streams are parsed, and every suffix on each visited block is evaluated. The program also checks all 250047 ordered triples of nonzero univariate affine polynomials over this field. At least five evaluations survive, exactly the root bound here. These checks complement the general proofs.
