# 01 · When can the others determine a completely open expression?

[Map](README.md) · [Lean](Origin.lean) · [Independent enumeration](experiment.py) · [Journal](JOURNAL.md)

One positive comparison gives a four-word plane. Call the positive pair $a,b$ and fuse them to $q=a+b$. Suppose only $q$ and zero are fixed as reference words on this plane. Both $a$ and $b$ give the same answer to $q$. Two unknown words giving that answer can be compared. A zero says they agree. A one says they are opposite. Either way the comparison determines one word given the other. The turn by $q$ interchanges both at once and preserves the record.

**What makes this possible in general?** There is an exact test. It distinguishes complete availability of each individual value from the ability to infer one value from actual other values. Neither involves drawing a random case.

## 1 · What is given

Use [F1–F8](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec), F15, F16 and F18. F2 gives a symmetric, self-silent binary comparison with a hit. F4 permits recursive disagreement. By F7 take the space $V$ of generated comparison profiles, identifying equal profiles. F8's bilinear pairing $B$ descends because a vanishing profile is silent against all generators, hence against all words. The same argument gives nondegeneracy on profiles. Self-silence lifts by cancellation of off-diagonal pairs. Work at finite rank $N=\dim V$. No choice of raw items for an arbitrary profile is needed.

The question must specify what survives. Fix any span $A$ of reference words whose **values** are available. Put

$$K=A^\perp,\qquad k=N-\dim A>0,\qquad R=A\cap K.$$

$K$ consists of the changes invisible to the reference comparisons. A word in $R$ is available and silent to every reference. A nonzero such word still hits something in $V$. An observer, a schedule and a split into owners are absent from the definitions.

Take labeled slots $x_1,\ldots,x_n$. The declared case domain is **all** of $V^n$, allowing repeats and zero. The retained record $G$ consists of each slot's answers to a basis of $A$, and $B(x_i,x_j)$ for edges of a chosen undirected simple graph. All pair comparisons are the principal case. Fix a feasible record and call its set of completions $F$. The graph specifies access, with no claim that such access must exist. Restricting cases to positive births, a fixed raw alphabet, or a single history would change this problem.

For a slot $i$ ask both of the following.

* **Full.** Does its projection from $F$ fill its entire solo set $x_i+K$? This set has $2^k$ elements by linearity and nondegeneracy.
* **Fixed given the rest.** If two completions agree on every other actual word, must they agree at $i$? This is F15 on the fibre. It supplies no measured word for free.

## 2 · The exact criterion

Both properties hold at $i$ **if and only if** both tests pass.

1. Some $r\in R$ satisfies $B(x_i,r)=1$. This is already in $G$ by fusion.
2. In every completion $y$ of $G$, the reference words together with $i$'s neighbors span $V$.

When all pairs are compared, the second test has a particularly short form. Assemble the comparison matrix $C$ of a basis of $A$ followed by the slots. **Delete row and column $i$. The remaining matrix must have rank $N$.** A spanning list has Gram rank $N$ by nondegeneracy, and a smaller span gives strictly smaller rank. Thus the record itself suffices. The ambient rank must be known.

**Why the second test is exact.** Fix the other values in a completion $y$. Replacing slot $i$ by $y_i+u$ works exactly for

$$u\in (A+\operatorname{span}\{y_j:j\sim i\})^\perp.$$

The allowed changes form a singleton exactly at full span. Hence only the actual neighbors are needed for recovery. With missing edges the universal quantifier matters. In the plane with $A=0$ and just edges $12,13$, $(0,a,b)$ and $(0,0,0)$ have the same two zero answers. The neighbors span in the first completion and fail to span in the second. Checking just the first gives a false certificate.

**Why the first test suffices for fullness.** For $u\in K$ the simultaneous F18 turn $T_u$ fixes $A$ pointwise and preserves every compared pair. Aim to move $x_i$ to $x_i+u$. If $B(x_i,u)=1$, turn by $u$. Otherwise turn by $r$ and then by $r+u$. Indeed $B(r,u)=0$ and $B(x_i+r,r+u)=1$. These are bijections of the whole fibre. Consequently every solo value occurs **equally often** among distinct completions. This is counting. It makes no assertion about occurrence frequencies in time.

**Why the first test is necessary in conjunction with the second.** Failure to hit $R$ means $x_i\in R^\perp=A+K$, by finite duality. Thus the solo set contains some $v\in A$. If full, a completion realizes $v$ at $i$. In every other completion all its neighbors give the same comparisons to $v$, because $v$ is a reference word. Substituting $v$ therefore always works. Uniqueness given the others forces slot $i$ always to be $v$, contradicting $k>0$ and fullness.

[Origin.sharp](Origin.lean) checks both directions for arbitrary slot sets. The explicit `duality` input is the alternative just proved. `gap` is the nontriviality of $K$. `Test` uses the equivalent absence of a nonzero silent change. The rank translation and finite-dimensional duality are paper proofs.

## 3 · The least possible system

For **some** record to pass both tests at **every** slot of a nonempty list, it is necessary and sufficient that $R\ne0$, provided the graph and list size can be chosen. The smallest size is $k+1$. Every vertex needs at least $k$ neighbors to span modulo $A$, so a smallest graph is complete.

For attainment let $t=\dim R>0$. The quotient $V/A$ has dimension $k$ and maps onto $R^*$ by comparison. Choose a basis of the quotient whose first $t$ members project to a basis of $R^*$ and whose remaining members project to the first of these images. This is done by adding the first lift to a basis of the kernel. Append the sum of all $k$ basis members. If $t\ge2$, the second image coordinate of this sum is one. If $t=1$, $k$ is odd because $N$ and $\dim A-t$ are ranks of alternating forms and hence even. The sum again has nonzero image. Lift these $k+1$ words to $V$. Each hits $R$ and every deletion spans modulo $A$.

At this minimum their sole nonzero dependence modulo $A$ is the sum of all of them. Indeed every $k$ are independent, so any dependence uses all $k+1$ with coefficient one. **There is a forced reference word $s$ such that**

$$x_1+\cdots+x_{k+1}=s\in A.$$

The complete table identifies $s$. Find the unique combination of the reference basis whose sum with all slots compares silently with the whole spanning list. Thus the primitive `other` alone recovers each value from the others and $s$. Repeats are allowed, and $s$ can be zero. No agent selects an orientation.

## 4 · Exactly what a calibration buys

Assume the whole table is retained and has rank $N$. Take two completions. Sending corresponding list members to each other extends to a unique linear isometry fixing $A$ pointwise. Indeed all vanishing linear combinations are exactly the kernel of $C$ and both lists span. Conversely every such isometry gives a completion, different isometries giving different completions. This is the spanning case of the table argument in [framework `75](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e4a3ef1f34fd3227387b3e59ae82fdd03cb48109/framework-20261223/CHAIN.md#L230).

Suppose actual values of some fused words are additionally supplied and $A'$ is their span together with $A$. For any target fused word $w$ its value is now recoverable **exactly when** $w\in A'$. Membership suffices by the unique correspondence. Otherwise pick $u\in(A')^\perp$ hitting $w$. The simultaneous turn by $u$ respects everything supplied and moves $w$. Membership is testable by linear dependence modulo the kernel of $C$. This proves that at minimum all $k$ other values are needed if the only permitted calibrations are individual other slots. A fused calibration may cost less for a particular target.

For a check on counts, set $2m=k-t$. Split off a nondegenerate complement of $R$ in $A$. In the remaining space of dimension $k+t$ choose a fixed ordered basis of $R$. Choose dual partners in order with the prescribed pairings against all $t$ basis words and the previous partners. At stage $j=0,\ldots,t-1$, these $t+j$ constraints are independent, giving $2^{k-j}$ choices. On the leftover symplectic space of dimension $2m$ choose an ordered symplectic basis by picking a nonzero word and one partner hitting it, then passing to their orthogonal complement. Each choice specifies one isometry fixing $A$. The full fibre size is

$$2^{t(k-t)+t(t+1)/2}\prod_{j=1}^{m}(2^{2j}-1)2^{2j-1}.$$

## 5 · Scope

With $A=0$ there is no nonzero $R$. This rules out **the conjunction as defined here** when even the neutral profile is a solo possibility. It does not rule out relations without a frame. If $A=V$ there is no ambiguity to start with. A positive pair $a,b$ canonically defines an agreement space $(a+b)^\perp$ because its two readings agree exactly there. Passing that space as available reference values is a separate access assumption.

The result sharpens the [encounter test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d7e352f8774f4d212946f99c1a329663e626f0de/new/encounter/Proof.md). The same hit that certifies an outside partner also preserves **every** solo possibility even after the pair comparisons are imposed. With recoverability it becomes necessary. The proof uses profile algebra, with no physical cone, prior, external decoder, payoff or time evolution.

[Continue to 02 · What can a shared port actually fix?](REPORT-02.md)
