# One persistent collision forces the square law

## Scope

Take an even $n\ge 2$ and an ordered positive frame, meaning independent letters $e_i$ with $B(e_i,e_k)=1$ exactly for $i\ne k$. Use $V=\mathbb F_2^n$ and let $x(w)$ be the XOR of letters. The frame exists at J8, witnessed independently by native positives. In these coordinates $B=I+{\bf1}{\bf1}^t$ squares to the identity. There is no norm. A word can be empty. No acceptance language, repetition, sign, prescribed inverse, bit budget, bidirectional insertion, or marked boundary is supplied.

Use a deterministic finite record $R$ of all words, with only reachable states counted. It provides **one** current bit $B(e_1,x)$. The following operations must descend to functions of the record, meaning only that equality survives them.

* Append any one letter.
* Re-express a word letter by letter under a supplied change of frame $S_j$. Keep $j$ and replace each $i\ne j$ by a shortest spelling of $e_i+e_j$, independently choosing $ij$ or $ji$ once per ordered pair and keeping the choice fixed. Extend by concatenation. Include all actors $j$.

The grade action is precisely the F18 turn $\tau_j x=x+B(e_j,x)e_j$. The spelling rule is an **added** F12 construction on histories. F18 on the result of a word alone would only specify its grade. In particular we do not ask for $S_j^2=1$ on records. Nonempty positive words in this text mean words of positive length, without a sign convention.

## The exact obstruction

Call a finite composition of these operations a context, including the empty one. **Reset** means there is one context after which every two input words of the same original grade agree in record. Equivalently the minimum context image size is $2^n$.

1. Grade is already recoverable. From a probe and its reading after $S_j$, for $j\ne1$, XOR gives $B(e_j,x)$. Invert $B$. Every context acts bijectively on grades, which proves the image assertion. Thus the zero-grade decision is available even on a resettable machine.
2. Failure of reset is equivalent to the existence of **one** same-grade pair whose records never coincide after any common context. Indeed if each such pair can merge, start with the whole finite image and successively coalesce any remaining same-grade pair. Determinism preserves all existing identifications. After at most $|R|-2^n$ strict reductions we have a reset. Conversely a surviving pair obstructs every reset. A surviving pair can be chosen nonempty by appending a letter. In a machine minimized for a given future readout service this says that after each common context some further allowed test can still separate the pair. Irrelevant hidden tags should first be quotiented out when pricing that service.
3. A surviving pair translates by right appends to **every** grade, remaining a surviving pair there. Thus failure of reset costs at least $2^{n+1}$ states. At equality there are exactly two at each grade, every pair within a grade survives, and **all operations are permutations**. This proof needs only forward substitution compatibility.

These alternatives exhaust the possibilities. A finite machine with a reset admits forgetting down to grade by a legal context. No grade-only machine can serve a persistent distinction. In the nonreset class the following construction attains the bound and **every minimizer is the same word quotient**. Without this distinction requirement the unique minimum quotient is grade itself.

## Why the square and interchange are forced

Label the two states at each $x$ separately by a bit, arbitrarily. Every permutation over a grade permutation adds a bit depending only on the source grade. Write $A_i$ for an append and use chronological products. Write $d_j(x)$ for the bit change of $A_j^2$ and $g_j(x)$ for that of $S_j^2$, both over the identity. Commuting $A_j$ with its square gives $d_j(x+e_j)=d_j(x)$.

Compute the record of $S_j^2(wi)$ for $i\ne j$ two ways. The spelling of $i$ becomes $ijj$ or $jji$. Consequently

$$g_j(x+e_i)+g_j(x)=d_j(x+e_i)\quad\text{or}\quad d_j(x),$$

respectively. Evaluating the same equation at $x+e_i$ shows $d_j$ is invariant along every other direction too. It is constant. Denote the simultaneous fibre flip by $Z$, central among all the permutations in use. Thus $A_j^2=Z^{d_j}$.

Now $S_j$ carries $ii$ to $(ij)^2$ or $(ji)^2$. Its surjectivity makes the latter action $Z^{d_i}$ everywhere. The two squares are conjugate by an append, so either order gives the same square. In comparison $ijji$ acts by $Z^{d_i+d_j}$. Cancelling the common prefix $ij$ gives $A_j A_i=A_i A_j Z^{d_j}$. Reversing the roles gives $d_i=d_j$. If this common bit were zero, commuting involutions would reduce every word to its XOR from the blank, contradicting survival. Therefore

$$ A_i^2=Z,\qquad A_i A_j=Z A_j A_i\quad(i\ne j). $$

This derivation is independent of a gauge for the tag, a choice of orientation for each spelling and a Boolean gate model. Moreover $S_j^2$ fixes the blank. Its increment must be $B(e_j,x)$ by the difference equations. Each frame substitution has order **four**, although its underlying turn has order two.

## Existence and unique equality relation

Sort in increasing order. Every inverted pair and every equal pair removed costs one flip. More precisely the bit is the number of strict inversions plus $\sum_i\lfloor m_i/2\rfloor$ modulo two for letter multiplicities $m_i$. Distinct grades and opposite bits are distinguished. Concatenation is exactly

$$(x,p)(y,r)=(x+y,p+r+C(x,y)),\qquad C(x,y)=\sum_{i\ge j}x_i y_j.$$

Bilinearity proves associativity. The identity is $(0,0)$, the central flip is $z=(0,1)$ and $a_i=(e_i,0)$. The relations above together with central $z$ of order two present this group by sorting and counting the resulting distinct normal forms. Each proposed substitution fixes $z$ and maps $a_i$ to its chosen spelling. Every image has square $z$ since its weight is one or two. Pairwise commutators are preserved because $C+C^t=B$ and $\tau_j$ preserves $B$ by expansion. Hence this defines a homomorphism. Its kernel has grade zero and cannot contain $z$, so it is an automorphism. Every state is reached, and the two states above zero never merge. This proves attainment.

* Any word now has square $(0,q(x))$, $q(x)=|x|+\binom{|x|}{2}\bmod2$. Thus the [VI unmatched service](../descent/UNMATCHED.md) follows as a capability even if the input never contains a doubled word. Read the final bit relative to the blank. The test works for half weights zero, one and two. Larger weights follow the periodic square law, which is not a general nonempty test.
* Closure of the grade means $x=0$. Testing it costs no extra retained state. For a separate combinational output with free constants and XOR, $\prod_i(1+x_i)$ takes $n-1$ products, optimal by the usual multiplicative degree bound (a product circuit with $k$ ANDs has degree at most $k+1$ by expanding a monomial back through the DAG, using idempotence for duplicated wires, so at most $k$ binary branchings). This tests grade alone even if a tag is supplied as a further independent input. Full identity also tests the sign. A requirement to reject, a requirement that the source emit doubles and an actual rejection event are three separate execution choices.
* Both insertion ends descend automatically. The forced group gives the algebraic input of [III](../selection/CHARGE.md). A linear representation in which $z$ acts by minus identity and any spectral state selection still require their own hypotheses.

## Sharp failures

**Bare Obelisk.** The XOR recorder, using these very turns and every F8 reading, passes all grade continuation tests. Closed $ii$ and the blank coincide. F2 positive comparison of distinct grades still holds. Another formulation may expose the sorted bit at the same grade. F12 allows both. Even given the richer recorder one can take precisely the same transition system and change the terminal policy on nonzero grades, or connect two deterministic sources with different word schedules. F21 constrains the consequences of permitted tests. It cannot choose those tests or sources.

**A fleeting distinction is insufficient.** Take all spellings $ij$. Split only grade $e_1$ by whether the last letter is 1. Both cases occur ($1,122$). Each append and each substitution computes the next record using just the old grade and its own name since substituted nonempty words end in the actor. This has exactly $2^n+1$ states, optimal for mere strict refinement. Every append resets.

**Every actor matters in the absence of frame renamings.** Omit $S_k$ and change $C$ to $C+x_k y_k$. All the other substitutions still act by automorphisms. Indeed $q'=q+x_k$ is preserved by the remaining $\tau_j$, and the commutator is unchanged. The signed group is reached using any other letter square. It has the same optimal size when grade is required and makes $kk$ trivial. If the sole probe no longer recovers grade under a reduced menu, this example still works under the stronger requirement to expose grade. Alternatively one transitive cyclic renaming and one right-spelling actor suffice by conjugation, since renaming descends in both directions by finite order. Requiring every $S_j$ to be involutive on the minimizer is incompatible with survival.

**Price matters.** A valid larger countermodel retains every letter count modulo four alongside the signed group. Substitutions act by invertible integer shears modulo four. The square of $1$ and the square of $2$ become distinct and the record no longer has the forced two-state fibres. All substitutions and appends are still reversible.

**Quantifier.** Within these operations, failure of a common reset is exactly the obstruction to erasing all within-grade distinctions, and exactly the threshold used for the minimum theorem. It is necessary for the forced quotient and sufficient with minimization. There is no unrestricted weakest physical formulation. The theorem does not say every larger nonreset machine contains this quotient.
