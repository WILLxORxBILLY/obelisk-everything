# 1. Learning through blanks

[Report 07 §4](../replace/SLICE.md) · [Uniform exclusion](../exclusion/PROMISES.md) · [Rank proof](Learn.lean) · [Native fixture](native/README.md)

## 1.1 Implication

Let $C$ have true encoded length $H$. All machines have polynomial clocks on every input. At least half the seeds of a promised binary circuit enable, and all enabled seeds return the same bit. Fix a polynomial-time check $V(C,y)$ sound for **every** proposed word on every legal $C$. For bit recovery each accepted word names the correct bit. For seed search it must supply an actual enabled seed. Use polynomial word lengths $q$ with explicit padding. Checking a word does not certify the promise.

Fix $m$. Assume $D_m$, one deterministic program excluding a wrong colour from $m+1$ on every dense single-colour input. Consider a uniform polynomial sampler on $N$ fresh tape bits, blank or a word. Discard failing words. Suppose that on **each** legal input

1. one verified word $w$ occurs with probability at least $\delta=1/p(H)$ for a known positive integer polynomial bound $p$, counting blanks in the denominator, and
2. for each retained pair $(r,y)$, for **some** $i\in[1,t]$,
   $$ y\in P_i(r)+U_i . $$

Here $t,d\ge1$ are fixed, the $P_i$ are binary vector polynomials of degree at most $d$, and the fixed subspaces $U_i$ have dimension at most $s$ with a known polynomial bound on $2^s$. These witnesses may depend arbitrarily on $C$. The maps, subspaces, branch labels, heavy word and values at blanks need never be supplied. There may be exponentially many other accepted words.

**Then a uniform deterministic polynomial-time algorithm finds a verified word.** A partial sampler suffices under $D_m$ where Report 07 §4.3 used a raw evaluator. For one map this includes bounded-degree tape features followed by at most $s$ extra shared products, arbitrary depth and reuse, with affine final wires. Treat each extra product as a fresh bit. Each output is affine in these bits and the features, giving a common error space of rank at most $s$. Even arbitrary switches within that space are allowed. A nonlinear decoder outside this hypothesis cannot be charged as affine. The check and blanking test have unrestricted polynomial complexity.

## 1.2 Joint features

For $d\ge2$ take tape degree $D=dt$. For $d=1$ take $D=t-1$. For a prefix of $j$ output bits use **all** squarefree monomials
$$ r_A y_B,\quad |A|\le D,\quad B\subseteq[1,j],\quad |B|\le t. $$
Include 1. Their vector $\Phi_j$ has length $R\sum_{l=0}^t\binom jl$ where $R=\sum_{l=0}^D\binom Nl$. Denote by $\phi$ the tape monomials alone. For a batch of $K$ uniform tapes take the span $S_j$ of the retained feature rows with $y$ truncated to $j$. For a test tape $u$ grow prefixes by trying both next bits and keeping $z$ only if $\Phi_j(u,z)\in S_j$. Projection to shorter prefixes preserves membership.

**Union over all batches.** For $D=dt$, every surviving prefix is in one of the projected cosets $P_i(u)+U_i$. Otherwise for each $i$ choose a binary linear form killing the projected $U_i$ and separating $z$ from the projected $P_i(u)$, by extending a basis. Multiply the $t$ expressions $\ell_i(y+P_i(r))$ with truncation understood. This polynomial uses only the listed monomials after multilinearization. It vanishes on every observed row and equals 1 on the tested row, contradicting membership. The union of lists at fixed $u$ over all training draws has size at most $t2^s$.

**Affine saving.** At least $\delta/t$ of all tapes give $w$ in a common branch. Modulo that branch's $U_i$ an affine map's nonempty fibres all have mass $2^{-a}$ where $a$ is its linear rank in the quotient. Thus $2^a\le t/\delta$. Replace that entire branch by its fixed affine image enlarged by $U_i$, of size at most $2^s t/\delta$. A missed prefix is separated from this branch by an affine form of $y$ alone. The product has tape degree at most $t-1$. No need to identify this branch. In both cases cap the lists at
$$ B=2^s(t-1+tp(H)). $$
Abort to blank on overflow, impossible on legal inputs. If a polynomial number of groups have observable labels, try each label separately with $\delta$ divided by the number of groups. Such labels are extra information.

## 1.3 Why there is one fixed useful anchor

Set $K=\lceil4R/\delta\rceil$. In the **analysis only**, keep just rows with output $w$. Their tape features span $S$. If $\phi(u)\in S$, linearity in these features at fixed $w$ gives $\Phi_j(u,w_{\le j})\in S_j$ for every $j$. The full candidate list then contains $w$, even if the sampler always blanks at $u$.

Let $L_i$ be the fraction of all tapes giving $w$ whose feature is outside the heavy span after $i$ draws. The conditional expected rank gain on draw $i+1$ is exactly $L_i$. This uncovered fraction never increases and rank is at most $R$, so
$$ K\,\mathbb E L_K\le\sum_{i=0}^{K-1}\mathbb E L_i\le R. $$
This is [spanLoss](Learn.lean) with input vector zero on every other tape. The expected uniform mass of $\{u:\phi(u)\in S\}$ is at least $\delta-R/K$. Full rank is unnecessary.

For each batch this set solves simultaneous degree-$D$ equations from a basis of the annihilator of $S$. One explicit test multiset fools every such system to error $\epsilon=\delta/4$. Use [Report 07 §4.2](../replace/SLICE.md#42-a-criterion-with-no-bound-on-the-number-of-outputs), [Viola, Theorem 2](https://www.ccs.neu.edu/home/viola/papers/d.pdf) and the [intersection calculation](../replace/Slice.lean). A product of equation indicators expands into signs of XORs with coefficient norm at most one. For $D,N>0$ take $\beta=(\epsilon/16)^{2^{D-1}}$, $Q$ the least power of two at least $\max(2,N/\beta)$ and enumerate the $Q^{2D}$ indexed tapes obtained by summing $D$ independent field-based small-bias samples as specified there. For $D=0$ or $N=0$ one zero tape suffices.

Average over batches and test indices in either order. Some fixed index $u$ has
$$
 \Pr_{\rm batch}[w\text{ survives at }u]\ \ge\
 \Pr_{\rm batch}[\phi(u)\in S]\ \ge\ \delta-R/K-\epsilon\ \ge\ \delta/2.
$$
In [column](Learn.lean) use base count $\lceil(\delta-\epsilon)2^N\cdot\#\text{indices}\rceil$ and hit the indicator of heavy-span membership. The same test multiset works for every batch. The algorithm needs no labels for the heavy subset.

## 1.4 From lists to legal instances

For each index run the batch sampler inside the following circuits. Use [Report 06 §4.1](../glue/FILTERS.md#41-polynomially-many-outputs-suffice) with $b=\max(1,(B-1)q)$, all $2\le a\le2b$ and residues modulo $a$. Output the first surviving candidate in that residue or blank. Some filter isolates $w$ among the entire union at the good index by the least-common-multiple argument there. Its success before amplification is at least $\delta/2$. With $2p$ independent batches and first-success selection its success is at least $1-e^{-1}>1/2$. On that branch the output is always blank or $w$. For $t=1,d\ge2,s=0$ all indices are single-word or empty even before filtering, although density can fail.

Apply the fixed clocked $D_m$ program via [Report 05 §3.1](../exclusion/PROMISES.md#31-a-list-form-of-promise-derandomization) and verify every candidate on the original input. The legal branch lists $w$. No failure of density, conflict, rejected start or failed restriction supplies a bit. Other calls may be illegal and their replies arbitrary. Normalize replies and cap the list sizes on those branches too. This works for total clocked code and arbitrary consistent oracle replies outside the promise. It is **not** an all-queries-promised reduction. All exclusion queries can be prepared nonadaptively.

## 1.5 Resources and scope

All lengths are polynomial in $H$, including $N,q$. An empty output needs just the check. For $q>0$ at most $2Bq$ prefix tests use Gaussian elimination on at most $K+1$ rows and $R\sum_{l=0}^t\binom ql$ columns. There are $2b^2+b-1$ filters per index, with $2pKN$ random bits per amplified circuit and at most $q^m(m+1)^{2^m}$ exclusion calls per filter. Reuse observations across prefixes.

Use the fixed-clock unrolling in [Report 05 §3.2](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization), retaining all formatting costs. For an amplified circuit with $a_0$ AND and $b_0$ NOT gates the query has $\ell=2pKN$ input bits, $k=\lceil\log_2(m+1)\rceil$ output bits and
$$ a=a_0+(m-1)2^m+k(2^m-1),\qquad b'=b_0+m+3k(2^m-1). $$
Its exact length is $\sum_{z\in(\ell,a,b',k)}g(z+1)+a+b'+(2a+b'+1+k)\lceil\log_2(\ell+2+a+b')\rceil$, $g(x)=2\lfloor\log_2 x\rfloor+1$. Include padding in the counts to keep $\ell$ within description length. The tagged CNF is exclusive on the promised branch. These simulation counts are separate from Obelisk's paid products.

The proof needs only efficiently projectable prefix features of polynomial size, bounded degree in the tape at each fixed word, and polynomially bounded prefix lists in the **full graph span** at the tested anchors. Include the constant. A bounded-degree tape function at fixed word is linear in $\phi$, so the same proof works. The [sharpness family](DEGREE.md) tests that last list condition. For arbitrary disclosed circuits we have no procedure supplying such a frequent verified proposal. A frequent *answer* is automatic from the promise. It has no supplied polynomial check without a proof body.
