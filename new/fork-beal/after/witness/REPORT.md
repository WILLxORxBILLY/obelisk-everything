# The witness boundary for finite ambiguity

**Verified bundle 02 · Fork / Beal**
[Interactive atlas](witness.html) · [All source data](witness.json) · [Files and reproduction](README.md) · [December 21 evidence](../../PROVENANCE.md)

The starting point is [the profile](../CAP.md), $h(k)=\min(2^k,c)$, on ordered CNFs with one extendible prefix and any number of suffix witnesses. Here $c$ is the **minimum** endpoint. The results below are new conditional deductions and controls. No step assumes that the endpoint is finite in the actual problem.

**Main result.** If $1<c<\infty$, **NP and coNP differ**, while every language in their intersection has polynomial-size circuits. In that regime a bounded menu of promised prefix labels cannot be converted uniformly into an equally bounded deterministic menu of independent branch-validity answers at all fixed arities. The distinction already occurs on bases with a supplied satisfying assignment. Sections 3 and 12 give the deduction using a published complexity theorem.

## 1. A common witness is necessary

Appending unit clauses preserves the promise exactly when some old witness realizes all the commitments simultaneously. Every surviving formula has the old prefix. The possible patterns of simultaneously zero-fixable suffix sets are exactly all downward closed families containing the empty set. Each minimal forbidden set can be written as a positive disjunction, possibly requiring exponentially many clauses in total. [Lean proof and classification](FIX.md)

A uniform two-clause family suffices for the sharp failure of bounded consistency. In $x\land(z_1\lor\cdots\lor z_d)$ every proper set of zero fixes works and all $d$ fail together. After $t$ distinct fixes the count is $2^{d-t}-1$. The complete formula uses $O(d\log(d+1))$ bits even after all $d$ commitments.

![Actual lengths and every four-bit commitment](scale/fix.png)

## 2. One switch on a promised base

Take any CNF $G$ and use $B_G=x\land\bigwedge_{D\in G}(\neg s\lor D)$. Every base admits $(x,s,u)=(1,0,0^n)$. The commitment $s=1$ survives precisely if $G$ is satisfiable. The old answer and every surviving answer are 1. This proves NP-completeness of **survival on this indexed family**, without making the prefix of any base difficult. The committed formula can fall outside the promise. [Exact sizes](README.md#2-one-proposed-fix-on-an-easy-base) · [Guard.lean](Guard.lean)

## 3. The consequence for total languages

Set $b=\lceil\log_2 c\rceil$ and $t=2^b$. For a total language in NP and coNP, positive and negative verifiers give a promised CNF for each input by selecting the verifier with the prefix bit. On $t$ arbitrary inputs the independent-list theorem supplies a finite panel with at most $c$ membership vectors per transcript. The menu is a constant finite table at this arity. This gives polynomial-time enumeration with at most $t$ candidates, the Amir–Beigel–Gasarch criterion for $b$-cheatability. Their Corollary 3.9 gives membership in $\mathbf P/\mathrm{poly}\cap\mathrm{EL}_2$. Their Theorem 3.23 gives membership in P under their polynomial Turing self-reducibility hypothesis. [Exact hypotheses and sources](TOTAL.md)

## 4. What a certified history means

A causal sequence of promised bit queries has at most one transcript whose answers all admit witnesses, provided the true run exists and stays promised. At the first discrepancy the same query would admit opposite answers. True-path correctness suffices. For polynomial total length, a sparse assignment per query certifies the trace, giving both kinds of certificates for any Boolean readout on a total domain. [Trace.lean](Trace.lean)

Witness recovery is stronger than verification. A unique short witness has single-valued coordinates. In contrast, the 33-bit equality fixture admits 00 and 11 and rejects the two mixed suffixes. The individual 39-bit commitments each leave one witness. The 45-bit conjunction leaves none. The count parity and signed mass both vanish on the original and inconsistent formulas. [Exact witnesses](native/fixtures.json) · [Native proof scope](native/README.md)

![Membership, cost and masses](figures/witnesses.png)

## 5. Which quantities are polynomial?

The explicit encoding uses gamma counts and fixed-width literal indices. Unused variable positions can be numerous. A sparse certificate needs at most one bit per mentioned position. For example a single unit with $2^q$ declared variables takes $3q+9$ bits while its full ambient assignment has $2^q$ bits. Explicitly writing that full vector already exceeds any polynomial bound in the encoded length for this family. At list length $m$ there are $m^c$ ordered calls, each producing a fixed number of bits. Their local supports allow at most $c$ globally compatible words by the separating-columns lemma. A fixed lookup for a constant arity gives no license to store a separate chart for each growing $m$. [Detailed bit, circuit and transcript bounds](TOTAL.md#5-size-accounting)

## 6. A weaker bridge on nested queries

Consider $m$ independent switches with survival vector $1^r0^{m-r}$. Suppose there are polynomial certificates for lists of at most $m$ candidate words. Every nested instance must have an accepted certificate and every accepted list must include the true word. This would close level $m$ of the Boolean hierarchy over NP under complement. It suffices to certify even one excluded threshold. [Statement and scope](OMIT.md)

## 7. Why the hierarchy consequence follows

Use any nested NP cuts $r\ge i$ on a total domain and the guarded construction on their verifier encodings. The resulting tuples are nested everywhere. Let $D_i$ say some certified excluded rank is at least $i$. Shift $r$ up by one if some excluded rank exceeds it and down by one otherwise. The result stays in range and flips parity. Its upper cut at $i$ is the union of $[r\ge i+1]$ with $[r\ge i-1]\land D_i$. This is in NP. Thus the complement has a nested representation at the same level. [Omit.lean](Omit.lean) proves the rank shift and list implication. The translation to NP and the [published PH consequence](https://doi.org/10.1137/S0097539790178069) are written arguments.

## 8. The sharp limit of that argument

Without such a hierarchy collapse, $m+1$ candidates are necessary and sufficient on the nested domain for the stated certificate guarantee. Giving every threshold word attains that number. The cap by itself concerns promised labels. Failed commitments have no required label, so this stronger certificate condition has not been derived.

![The hypothetical certified omission](figures/omissions.png)

## 9. High rank on short actual inputs

A uniform family uses $p$ complementary-literal tautologies encoding $i$ and one final unit fixing $b$. Each formula takes exactly $9+7p+g(p+2)$ bits. The comparison $b[i<j]$ has triangular difference rank $2^p-1$. Equal tags hide every word. Adding relative XOR leaves at most two words, both achievable. Also exposing $b$ makes the answer unique. [Construction and exact data](TAGS.md)

## 10. Sharp shared cost

The comparison uses one product per position and one final product. Restricting the right tag to its low bit gives degree $p+2$, so the shared expansion requires at least $p+1$ products. With zero products and free decoding, the minimum widths are $2p+1$ for the comparison and $2p+2$ with relative XOR. The proof uses row and column weights to exclude any other translation period. These fixed-layout calculations are independent of parsing. The unbounded triangular order theorem on arbitrary panels still supplies no witness length bound.

![One comparison shared by three panels](figures/rank.png)

## 11. Blueprint's weighted full word

The alternating word forces a permutation of positive stops. The unweighted count is $n!$ and the mass with labelled independent weights is the permanent of their positive-stop matrix. Binary exact mass is #P-complete under polynomial-time Turing reductions. Natural positive mass asks for a perfect matching. Integer mass parity is determinant modulo two. Count support remains positive even for zero mass. [Independent Lean proof, source pins and classification](blueprint/README.md)

![Two histories with zero mass](figures/mass.png)

## 12. What an intermediate minimum would exclude

If NP = coNP, SAT satisfies section 3. By [Amir, Beigel and Gasarch, Corollary 3.24(i)](https://www.cs.umd.edu/~gasarch/papers/nonuniform.pdf#page=19) its cheatability forces P = NP. A polynomial first-bit test follows from membership of positive extendibility in NP. That contradicts $h(1)=2$ when $1<c<\infty$. Therefore an intermediate minimum implies NP differs from coNP.

On that same hypothesis a total certified path deciding arbitrary switch survival is impossible, since its negative readout certifies unsatisfiability. Even deterministic lists of at most $c$ possibilities for the survival vector of $2^{\lceil\log_2 c\rceil}$ arbitrary independent guards would imply SAT cheatability. [Details and quantifiers](TOTAL.md#12-excluding-total-validity-histories-under-an-intermediate-minimum)

**Open.** The existence of an intermediate minimum on actual promised CNFs, a general conversion from the cap to unique recovery, and P versus NP all remain unsettled. These conditional results add no observation, selection or persistence rule.

[Clean rebuild](rebuild.log) · [41 native checks and reversals](native/verify.log) · [Browser checks](render.log) · [Exact finite tests](uniform.log)
