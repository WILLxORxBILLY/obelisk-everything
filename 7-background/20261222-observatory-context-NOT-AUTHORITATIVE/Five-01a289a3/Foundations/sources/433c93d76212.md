# Finite local distinctions and unbounded predictive rank

**Verdict.** Finitely many local alternatives and a single recursive comparison rule permit infinite predictive dimension. If the entire internal configuration belongs to a fixed finite set and this configuration determines its update and the next output probabilities, the dimension is finite. These statements are compatible. A finite list of available cell states says nothing about how many cells can retain independent distinctions.

[Kernel witness](Probe.lean#L544) · [Rank theorem](Probe.lean#L253) · [Exact repair](Probe.lean#L270) · [Online generator](Probe.lean#L342) · [Finite boundary theorem](Probe.lean#L382) · [Axiom audit](audit.log)

## 1. What is given

The exchange experiment has alternatives A and B at a return to a path. They spell 0 and 11 in raw steps, including a compulsory return for B. We supply the origin, an ordered grouping into disjoint pairs, and the rule AA, BB → silence, AB → A, BA → B. We consider all legal finite histories, all finite future word questions, and a splitting, normalized, positive law. In an n-pair window reproduce the original length-k law conditional only on emitting k letters. No schedule or assigned location of the ties is observed.

Write F(h) for the mass of a finite return history. Predictive dimension refers to the real linear span of the functions v ↦ F(hv)/F(h). Equivalently it is the rank of the matrix F(hv), since scaling positive rows is invertible. Even allowing signed coordinates, any fixed finite family of basis forecasts gives a uniform upper bound. The prior finite-law study works with the equivalent column span on nonempty h. The additional empty row changes rank by at most one.

The counterexample uses the [prior expansion](../order-memory/Bias.lean) with parameter 0 < p < 1. Put m(B)=p, m(A)=q=1−p. At a new pair, with probability one half insert a tie whose letter has law m. Otherwise request the next letter a of a parent governed by the same law and produce a followed by its opposite. The choice to insert a tie is independent of the parent. The previous fixed-point construction establishes a genuine full-support law F on finite prefixes. Equivalently the operation maps a parent law f to Exp(f) with

    Exp(f)(aa v) = m(a) Exp(f)(v)/2
    Exp(f)(aā v) = Exp(f_a)(v)/2,     f_a(v) = f(av)
    Exp(f)(a)    = [m(a) f(ε) + f(a)]/2
    Exp(f)(ε)    = f(ε).

Here F = Exp(F) and F(a)=m(a). Every prescribed output x of length k has window mass binomial(n,k) F(x)/2^n. This works at every depth. [windowProfile](Probe.lean#L505) proves the common multiplier, and [rivals](Memory.lean#L292) supplies reproduction.

The representation initially sounds as though it requires an already existing infinite sequence of parents. The next construction generates the same law online from an empty record. There is no incoming stream of parent letters. The stochastic rule, the ability to add a cell on demand and the parameter are supplied. Neither a source of randomness nor a favored value of p follows from a bare relation of difference.

## 2. A generator with one three-state rule

Every level is empty, holds A, or holds B. Start with no occupied cells. Feed each new return to the first level. An empty level holds it. A holding level clears itself, discarding an equal pair and passing the held letter inward on an unequal pair. Repeat only if a letter passes inward. Allocate a new empty cell if reached. This is precisely the [earlier reader](../order-memory/Reader.lean#L8) applied recursively. No history is replayed to update it.

To *generate* the next return, compute its distribution from those cells. The unused tail supplies m. Given a deeper next-letter distribution r, the local rule produces

| Cell | Probability of next letter b |
|---|---|
| Empty | (m(b)+r(b))/2 |
| Holding a, b=a | m(a)/(m(a)+r(a)) |
| Holding a, b≠a | r(a)/(m(a)+r(a)) |

These are local conditional probabilities. After seeing a as the first of a pair there are two possible causes, a tie of weight m(a)/2 and a mixed pair of weight r(a)/2. Normalizing gives the last two entries. [factorize](Probe.lean#L325) proves that all complete pairs contribute a common scalar and the residual parent history is exactly the emitted word. The scalar cancels in conditional probabilities. [online](Probe.lean#L342) proves this formula for every h with |h| < 2^D using D cells. By the chain rule the generated prefix probabilities equal F. Extra empty cells have no effect because mixing m with itself gives m.

The number of letters reaching level j, indexed from zero, is at most floor(|h|/2^j). Consequently no cells are needed at the start, and at most floor(log₂ |h|)+1 are needed for nonempty h. No clock or external depth schedule is needed. Each finite run uses finite space. There is no uniform bound over all runs.

**Removing exact real arithmetic from the implementation.** At p=1/4 sample m by returning B exactly when two fair bits are both one. A clear cell uses one fair bit to choose between m and a deeper sample. At a cell holding a, choose between those same proposals uniformly, then draw from the chosen law. If the draw is a, return a for the local proposal or its opposite for the deeper proposal. Otherwise repeat. The success probability per attempt is (m(a)+r(a))/2 ≥ 1/8. All probes are read-only and use fresh randomness. By induction on the finite depth each sample terminates almost surely, and the ratio of the two accepting events gives exactly the displayed rule. Only after the sampled return is obtained do the cells change. This implementation uses a finite control alphabet, a bounded amount of working storage per active level and unbounded possible running time. It is a written construction. The Lean theorem verifies the exact conditional formula. The independent random bits are a modeling input. The same sampler for p=1/2 can use the first bit alone.

## 3. At depth d there are 2^d independent predictions

Let E substitute AB for A and BA for B. For a tape t of d arbitrary letters, outermost first, set

    H(ε) = ε,      H(at) = E(H(t))a,      G(t) = E(H(t)).

The history H(t) has length 2^d−1. Reading it leaves exactly the d letters of t pending. G(t) leaves one clear outer cell followed by those same d letters. This is proved by [realizes and stores](Probe.lean#L485). G(t) contains 2^d−1 copies of each letter, takes 3(2^d−1) raw steps and ends at exactly the original labeled path. Its possible continuations, raw duration and return count are independent of t. [same and guarded](Probe.lean#L229) prove these claims about the record using the legal exchange and the guarded continuation criterion.

**Theorem.** For each p ≠ 1/2 and every d, all 2^d conditional laws after G(t) are linearly independent. Pairwise distinguishability alone would give a weaker result, since a continuous posterior over two hidden states can give infinitely many different predictions in a two-dimensional span.

**Proof.** Work first with the unnormalized rows R_t(v)=F(H(t)v). Their common length implies

    R_at(v) = 2^(−|H(t)|) Exp(R_t)(av).

For distinct x,y and all test suffixes v, each row at depth d obeys

    R_t((xy)^4 v) = λ_d(x,y) R_t((xy)^2 v),
    λ_0(x,y) = m(x)/8,       λ_d(x,y) = m(y)/8 for d ≥ 1.

At depth zero two additional mixed pairs cost 1/4 and send xx to the next level, a tie of weight m(x)/2. For a pending cell the initial x closes that cell. The subsequent complete pairs are yx, and each sends y inward. The extra two pairs now add yy after at least one y has already passed inward. For any row R at a boundary or with a pending letter, R(yyyv)=m(y)R(yv)/2. At a boundary the first two letters tie. With a pending letter the first y closes it and the next two tie. This proves the two loop formulas. See [runs through cycles](Probe.lean#L46).

Suppose a combination of rows at depth d+1 vanishes. Group its coefficients by their outermost letter, obtaining depth-d combinations f and g for A and B. Test on A E(v) and B E(v) and cancel the common nonzero scalar. For every v,

    q f(v) + g(Bv) = 0,       f(Av) + p g(v) = 0.

Eliminating the other term gives f(ABv)=pq f(v) and g(BAv)=pq g(v). A nonzero f would require (pq)²=λ_d(A,B) by iterating twice and four times. A nonzero g would likewise require (pq)²=λ_d(B,A). The two λ values are different for any bias, even at a parameter where one of these equalities holds. Thus at least one combination vanishes and the coupled equations force the other to vanish. Induction from the single nonzero row F proves independence. This argument is [checked in Lean](Probe.lean#L107).

Finally evaluate the normalized forecasts after G(t) on E(v). The values equal 2^(−|v|) R_t(v)/F(H(t)). All row and column factors are positive, so independence survives. This is [rank](Probe.lean#L253). The conclusion is uniform over all positive biases and all depths.

### Exact minimum repair

Fix d and p ≠ 1/2. The admissible inputs here are the G(t) histories. The record is the labeled graph, legal future menu, raw duration and return count. The target is the whole conditional future law. For d ≥ 1 this record collides. By Obelisk.recovery_iff_constant_on_fibres a tag repairs it exactly when it distinguishes every tape. Thus 2^d values, or d fixed-width bits, are necessary. Reading the d held letters attains the bound. The decoder uses the displayed prediction rule and updates the cells for subsequent tests. [minimum and collision](Probe.lean#L270) give both directions directly. This exact cost concerns the stated family at a known depth. There is no claim of d bits for every possible history at that horizon.

Even a hidden mixture or signed representation needs at least 2^d coordinates on this family by [hidden](Probe.lean#L294). Therefore for these n = 2(2^d−1) return histories the required rank is at least n/2+1. The [column-space argument](Probe.lean#L404) rules out finite predictive dimension in the exact space of the previous study. A finite number of cells at each instant and unbounded rank coexist.

## 4. What would actually force finiteness?

[finiteCut](Probe.lean#L382) uses a finite total state S with an update δ(s,b) and equal one-step probabilities whenever histories have the same state. By induction, the probability of bv in state s is the probability of b times the probability of v in δ(s,b). The entire law is therefore spanned by at most |S| functions. This gives a local sufficient condition without assuming equality of all future tests. For a latent stochastic system, a finite catalogue of state-conditional laws and conditional independence of the future from the earlier history given state give the same bound by posterior mixing.

With full support and all-window reproduction, [the previous written theorem](../finite-law/README.md) then yields the fair law for arbitrary finite rank. Its general analytic step remains a written proof. **Within the recursive family here the entire equivalence is kernel-checked independently of that analytic step** in [dichotomy](Probe.lean#L454).

    finite predictive dimension  ↔  p = 1/2  ↔  raw law = fair  ↔  exhaustive erasure.

At p=1/2 every local formula returns one half. At every other p the rank lower bound applies and the AB and BA weights differ. The unique fair return law gives 2^(−|w|) to w and assigns weight one to a compulsory raw continuation.

### What otherness leaves undetermined

The parameter profile records all possible return continuations and the normalized window factors for all words and all windows. These factors are exactly the probabilities of the corresponding emission counts. They agree for every p. The raw laws differ already at F(B)=p. [selection](Probe.lean#L522) applies Obelisk.recovery_iff_constant_on_fibres directly to this second collision. Every adequate added tag must distinguish the rates, and reading p attains the minimum separation. [witness](Probe.lean#L544) instantiates both p=1/4 and p=1/2. Thus identical relational possibilities, even augmented by the comparison rule, all-window reproduction and count probabilities, force neither finite rank nor a unique law. This refutes the implication from the weaker structural record. It says nothing about whether the actual exchange dynamics must implement the extra recursive storage or stochastic choices.

## 5. Reproduction and scope

Run `bash replay.sh` in this folder. The [input script](inputs.sh) checks prior source digests, replays the saved adversaries and earlier exact tests, copies cached prerequisites and checks the prior order-memory and finite-law modules locally. [Receipts](inputs.log) · [Lean output](probe.log) · [Axioms](audit.log) · [Exact calculations](arithmetic.log). Lean 4.36.0 ran one file at a time with `-j1 -DwarningAsError=true`. No Lake build. The audit covers 34 new theorems and four imports. The only allowed axioms are propext, Classical.choice and Quot.sound.

For the finite displays the row is G(t) and the column for u is E(reverse(H(u)) A). [Fraction arithmetic](check.py) verifies the conditional probabilities in two independent ways, then does exact elimination on all displayed matrices. Their ranks are 2^d at p=1/4 and 3/4, and one at p=1/2 for d=1 through 4. This particular short list of columns is verified only at those settings. The general Lean result uses all suffixes. The color scale measures a cell probability divided by the unweighted mean of that test across rows. This is a display normalization, with no uniform history prior in the theorem.

[Canon searches](canon.log) and [guarded statements and witnesses](signatures.log) record the route checks. The classical action rival was replayed. Unsigned-step divisibility, geometry alone, finite bilinear confinement and the escape bound concern different targets or extra hypotheses. Here the memory is literally the set of unconsumed letters, the target is the conditional future distribution, and no indivisibility, geometry experiment or time arrow is inferred. The gains over the preceding recursive studies are the online conditional construction, the simultaneous independent family at a common horizon, and the exact repair and rank bounds for that family.
