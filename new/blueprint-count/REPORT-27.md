# 27 · Exact counting when both classes grow

[Live explorer](visual/index.html) · [Compiled native program](native/native/GroupedE.obl) · [Rust solver](rust/src/main.rs) · [Lean predecessor proof](lean/Reverse.lean) · [Replay](REPLAY.md)

**The count is computable exactly for arbitrary finite quotas.** One pair of integer partitions suffices. Its entire explicit recurrence has worst-case size $\exp((2\pi/\sqrt3+o(1))\sqrt L)$ at paid length $L$, with a matching example inside a single successful bank. Its useful part can be priced exactly in polynomial time before running it. A different argument proves that even arbitrary linear features cannot give a polynomial-size summary under actor composition.

**Complexity depends on the question.** With binary quotas and fully written integer outputs the worst-case bit complexity is singly exponential, unconditionally. With explicit paid length the preceding results settle the grouped recurrence and linear reuse models. Polynomial time versus counting hardness for an unrestricted algorithm computing one total at explicit length remains open in this report. The distinction matters because the signed difference already admits a direct formula.

## 1 · What the compiler must preserve

The supplied data are an ordered list of starting bits $P_i$, exact quotas $q_i$, zero self-comparison, unit comparison for every distinct pair and no selective internal test. Each payment requires a positive comparison and toggles every other comparison. A fixed transparent stationary commitment has one position, changes no paid guard and contributes no inversion. This includes Blueprint 26's E at paid depth four on the original installed mask. The general experiments count paid words. Other masks do not silently inherit that transparent E assumption. Choices have unit multiplicity per distinct actor. No weighting or issuer is inferred.

Let $L=\sum_i q_i$. The empty word has sign even. For a word $w$ use the parity of inversions of paid letters in the supplied order. Write $E,O$ for the even and odd populations, $T=E+O$ for the total and $\Delta=E-O$ for the signed difference. Support means $T>0$. A zero difference can occur at enormous positive support. Force on the sign needs support and one empty channel.

The [historical algorithm](../blueprint-derive/pins/ALGORITHM.md) asks which answers remain recoverable after forgetting. The local target here is the action on the two sign channels. Hit alone collides on cases 4 and 5. Core finds the two missing probes in the declared menu. Admission alone still collides on cases 5 and 7. A crossing bit repairs it. Closing under both slots gives three actions, deny, preserve and exchange. The archived Swift implementation of `finite` and `applyDecision` evaluates all 1,024 ordered pairs. The identity-column results supply the target columns to the historical language's `force` and `derive`. The synthesis uses 32 local cases, independent of quota size. See [Core receipt](native/evidence/core.json), [native generator](native/build.py) and [branch emitted into Rust](native/generated/branch.rs).

This local computation does not establish the global counting rule on its own. The next steps apply the same collision and closure test at arbitrary size by proof.

## 2 · The grouped recurrence

![Actual signed counts and branches](visual/count.svg)

An actor's comparison after $k$ payments of which $j$ are its own is $P_i\oplus((k-j)\bmod2)$. Thus the sequence of paid slots allocated to one actor must alternate in parity, starting even for a positive actor and odd for a negative one.

Consider a requested histogram of weight $k$. Its last letter can be actor $i$ with current count $j>0$ precisely when the predecessor has a realization and

$$
 P_i\oplus ((k-j)\bmod2)=1.
$$

Deleting that letter leaves all other counts fixed. Sever the association with final quotas outside this subproblem. A prefix reaching a specified histogram cannot have exceeded its final quotas earlier. Relabel within each initial class. The two **multisets of positive counts**, omitting zeroes, determine the total. Counting forward instead gives the analogous pair of partitions of remaining quotas by current bit. The [all-size Lean proof](lean/Residual.lean) establishes grouping of labelled positions, exact multiplicity and permutation invariance. [Reverse](lean/Reverse.lean) proves the last-letter recurrence equals the first-letter reference.

For the two channels, order the positive class before the negative class, then sort each by increasing count. Stable sorting the original actors swaps the answers just when the restriction of the sorting permutation to odd counts has odd parity. An inverted pair of actor labels toggles $q_i q_j$ comparisons. The old [Lean renaming theorem](../blueprint-symbolic/lean/Relabel.lean) proves the general correction.

Choose a bucket of $m$ actors at count $j$. Each deletion has the same predecessor pair of partitions. Put the shortened actor **after** the old copies of size $j-1$. Passing copies of size $j$ contributes $j(j-1)$ per inversion, which is even. Dropping a zero actor changes nothing. Let $h$ be the parity of all counts in higher buckets. If $r$ same-bucket labels follow the chosen actor, the appended letter toggles sign by

$$
 h\oplus ((j\bmod2)(r\bmod2)).
$$

Consequently the two possible toggles have weights $\lceil m/2\rceil$ and $\lfloor m/2\rfloor$, coalescing when $j$ is even. Let $u,v$ be the resulting keep and swap multiplicities. Add

$$
 (uE'+vO',\ vE'+uO')
$$

from that child. Start with $(1,0)$ at the empty pair. Denied buckets contribute zero. Every labelled word has exactly one last actor. No factorial correction remains. [Lean channel lemmas](lean/Lanes.lean) prove the compiled gate identity, even crossing on resort, bucket sum, channel sum and explicit signed examples. The entire Rust program is outside the Lean kernel.

The [Rust implementation](rust/src/main.rs) runs the derived circuit twice per tested bucket to route the two multiplicities, with an explicit stack and arbitrary-precision integers. At each root it independently checks the [Blueprint 26 cancellation formula](../blueprint-symbolic/lean/COUNT.md). For $m_i=\lfloor q_i/2\rfloor$, $s=\sum m_i$, $F=s!/\prod m_i!$, the empty difference is one. Otherwise with zero odd quotas use $F\sum_i P_i m_i/s$, with one odd $i$ use $P_i F$, with two odd $i<j$ use $(P_i-P_j)F$, and with more use zero. The [three-letter peeling theorem](../blueprint-symbolic/lean/Imbalance.lean) is rechecked. Thus total and both sign populations have the same polynomial-time status in $L$. The two reductions are addition in one direction and $(T\pm\Delta)/2$ in the other.

## 3 · Which notion of polynomial?

### 3.1 Binary quotas, exact written answers

Let $b$ count the bits of the ordered list of bits and ordinary binary integers, with linear-overhead separators. The worst-case time in bits is $2^{\Theta(b)}$ for the unsigned total, for the pair of populations, and even for the signed difference taken alone.

For a lower bound use $h$ actors of each type. Give two positives quota $2^{h+1}$ and every other actor quota two, with $h\ge3$. Open a third positive, discharge all the negatives in adjacent identical pairs and close that positive. Pay the other short positives in pairs. The two long actors can now spend their pairs in arbitrary order, giving at least $\binom{2^{h+1}}{2^h}\ge 2^{2^h}$ words. The input has $O(h)$ bits. The signed difference is at least half this large by the all-even formula. If large counts in **both** channels are desired, prepend four new unit actors of alternating starting types. They can pay in that order and restore all old comparisons. Four odd labels make $\Delta=0$, so each channel is at least half the same bound.

Conversely the grid contains at most $\prod_i(q_i+1)\le 2^{O(b)}$ entries, since $q_i+1\le2^{\mathrm{bitlength}(q_i)}$. Every grouped node encountered embeds in this grid. The length $L$ is at most $2^{O(b)}$ and the largest count has $O(1+L\log(n+2))$ bits. Polynomial work in these bounds per node still gives a singly exponential bit upper bound. This is an output-size obstruction. It says nothing against polynomial time in explicit paid length or compressed formulas.

### 3.2 Explicit length and an exact cost preflight

Let $M$ count the live pairs of partitions for one instance, meaning some assignment to the capacities occurs in a successful history. With $n$ nonzero quotas the [preflight](proofs/preflight.py) computes $M$ in $O(1+n(L+n))$ integer additions after sorting, on counters of $O(1+\sqrt L)$ bits. It never computes the counts of histories. The [proof of the preflight and sharp exponent](proofs/Sharp.md) includes the matching construction. The essential reduction is to sort capacities and counts in the same order within each class. If a particular size can have a spare capacity in any matching, its first sorted copy can. Only a parity balance, a first hit and an enabled spare for a nonempty suffix are needed.

Every positive node in the backward recursion is live. The guard and balance test detects a zero child without expanding it, by the alternating-stream criterion. Thus for a feasible root the Rust routine has between $M$ and $1+M(1+2\sqrt L)$ memo entries. There are at most $2\sqrt L$ distinct nonempty buckets since one class with $j$ sizes costs at least $j(j+1)/2$ units. A failed root costs at most the root and the empty seed. Consequently the routine has polynomial bit cost on a family **iff** $M$ is polynomially bounded there, counting the original input scan separately. This is a preflight for this compiler, without a guarantee for any other solver.

One broadly applicable sufficient condition is that after removing at most $r$ actors and ignoring quotas at most $d$, the remaining total weight is $O(\log^2(L+2))$, with $r,d$ fixed. At each subproblem record the $r$ exceptional counts, the at most $2d$ short multiplicities and a pair of partitions of the small remainder. The product bound is $(L+1)^{r+2d}\exp(O(\log(L+2)))$. It allows both initial classes to grow, unbounded individual quotas and a growing number of distinct intermediate sizes. The actual preflight also applies when this sufficient test fails.

For arbitrary instances the number of ordered pairs of partitions of total at most $L$ is bounded by $\exp(2\pi\sqrt{L/3})$. A common rounded Ferrers envelope realizes the same leading exponent **inside a single feasible bank at one depth**. Thus the worst-case natural logarithm of both memo size and bit work of this explicit solver is

$$
 (2\pi/\sqrt3+o(1))\sqrt L .
$$

The statement for bit work takes zero actors already removed, or charges the input scan separately. Keys cost $O(\sqrt L\log(L+2))$ bits as stored lists of triples. Per edge the tree map compares keys in logarithmically many comparisons in the number of entries and the two channels use small-multiplicity products and sums on $O(1+L\log(n+2))$-bit integers. All remaining stack, key and arithmetic overhead per visited node is polynomial in $L$. The implementation uses machine-sized checked length indices. The algorithmic bounds allow indices to grow.

![Exact memory and work by actor size](visual/growth.svg)

### 3.3 A lower bound independent of the recurrence

Suppose a summary must work after **adding more actors** with complete comparison across both banks. The [extension theorem](proofs/Observable.md) shows that the pair of partitions is exactly the coarsest unsigned record. Even two different banks that have equal counts in isolation must stay separate if their partitions differ. Append labelled singletons to occupy unused alternating slots. Their counts give a placement polynomial. Compare each bank with a fresh copy of itself and with the other bank. Inclusion-exclusion on shared slots recovers first the differences, then the sums, of the two multiplicities at each quota. This argument only needs contexts of linear paid length.

For the ordered signed extension service add one order bit exactly for two odd quotas of opposite type. This compact predictive record does not preserve the actor identities required for literal undo.

A linear summary means that for each context its answer can be obtained by a linear functional on a common vector of the bank. The same proof gives a separate rank obstruction of $\exp(\Omega(\sqrt L))$ features, allowing cancellation and arbitrary nonlinear preparation of those features. Direct coordinates indexed by the pair of partitions attain the order of the exponent. In contrast a deterministic partition number takes only $\Theta(\sqrt L)$ bits. Rank prices linear readout. This does not prove a complexity lower bound on one unrestricted joint computation.

## 4 · Actual execution and controls

The historical foundation and dictionary are unchanged. Input is an explicit ordered installation or a mathematical complete comparison table. The roster commission uses the previously authorized path, including the silent expression, and static profile tests. It supplies no new physical authorization. Every decision to issue, consume or restore a request remains outside this counting operation.

| Stage | Actual inputs, work and result |
|---|---|
| Commission and synthesis | Both original rosters, calibrated path and four paid axes. Native acquisition agrees on all 32 local rows. Core repair, composition, 64 branch and 16 adder force values feed the generated programs. The adder contracts to four XORs and one product. |
| Independent bounded circuit | [CountE](native/native/CountE.obl) and [CountU](native/native/CountU.obl) compute 144 labelled histograms on each of 16 target profiles per bank, 408 edges, at most 15 bits, 13,763 vector XORs and 7,984 products per program. The 4,608 returned triples match literal forward recursion. These circuits intentionally use the labelled grid. |
| Grouped native circuit | [GroupedE](native/native/GroupedE.obl) and [GroupedU](native/native/GroupedU.obl) contain 235 partition keys in the generating computation, 677 bucket edges and 834 sign terms for seven requests. Per roster there are 44,667 vector XORs and 23,095 products, and four input rows. All 56 triples match across the two programs and independent Rust and forward checks. The source files occupy 2,323,788 and 2,323,792 bytes. |
| Grouped input boundary | Two actual comparison columns A and B determine the initial bits of the two declared types. The additionally tested masks are generated target profiles. The six- and eight-label banks use logical actors assigned to the types. They do not claim new occupied sites or new physical evidence. Multiplicities and topology are explicit compilation inputs. |
| Rust execution | At 14 actors with quotas 1 through 7 in each class, 652,235 keys versus 1,625,702,400 labelled histograms, 2,439,277 edges, 85,735,608 bits summed over the memoized answer integers. This excludes allocated capacity, keys, stack and host metadata. Both channels equal 34,276,022,777,720,357,208,835,455,385,291,718,656. |
| Controls | Eight programs with all 43 judgments inverted one at a time. Each inversion changes only its judgment and must fail. Rust tests include all 9,331 ordered choices up to five actors through quota two. Extra controls include 1,152 mixed banks, 10,885 preflight checks, 661 padding tests, 1,296 marked-slot identities and full-rank integer matrices through 22 rows. |

The [grouped emitter](native/packed.py) accepts further finite requests. It constructs the dependency graph and bit widths on the host. Actual addition, conditional sign routing and comparison are native. The four probe rows run in parallel. To cover all four choices of starting bits it expands both types before admission, so its unpruned width is distinct from the live-width preflight. An unrestricted multinomial bounds every partial channel. Multiplying a child by its bucket multiplicity fits the parent's width because $m j\le k$ and the child bound is $j/k$ of the parent bound. Shifted copies implement multiplication by a known multiplicity. Carry overflow is checked and the four starting columns are tested for rank. The fixed interpreter work and memory limits still bound materializable programs. The larger grouped gate count and different panels do not imply a speed win.

| Ordered quotas with sign denoting starting bit | Even | Odd | Total |
|---|---:|---:|---:|
| $+2,-2,+2,-2$ | 28 | 16 | 44 |
| $+3,-3,+2,-2$ | 102 | 78 | 180 |
| $-3,+3,+2,-2$ | 78 | 102 | 180 |
| $+3,-2,+1,-2$ | 0 | 0 | 0 |
| $+1,-1,+2,-2,+3,-3$ | 2,992 | 2,992 | 5,984 |

[Lean receipts](lean/receipts.log) cover 124 named theorems, 68 in this study and 56 previous dependencies. Both 44 and the mixed signed result reduce in the kernel. The asymptotic exponent, first- and second-collision proof, rank theorem and binary output bounds are written mathematics with independent checks. No kernel proof of the code generator, full signed Rust implementation or asymptotic classification is claimed.

## 5 · Remaining scalar question

The unrestricted **explicit-length** problem belongs to counting polynomially checkable certificates. Use exactly one fixed-width index per actor payment, reject out-of-range indices, test the comparisons, update the quota and check the final sign when requested. Each word has one encoding. The membership statement supplies no hardness. Neither the shared-cut construction on disjoint edges nor arbitrary sparse incidence patterns preserve complete cross-hit. Importing either would change the problem.

A polynomial algorithm in this regime would have to avoid explicitly computing every live two-partition key in the worst case. It would also have to avoid a polynomial-width linear separation of arbitrary actor groups. The results do not exclude a nonlinear formula that sees the entire quota list at once.
