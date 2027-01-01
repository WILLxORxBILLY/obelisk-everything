# Joint price of a distinct occurrence

## A sharp carrier theorem with the actual fork

This chapter prices a stronger experiment on the original attached sixteen, including the two terminal disturbances in [Blueprint 24](https://github.com/WILLxORxBILLY/obelisk-everything/blob/69b4a440b719ee85bcdb24284685a51b7df068d4/new/blueprint-transfer/runtime/README.md). Let the issuing source bind an additional label $Z$ to each service before the first call, on a single archived lap. The label remains mandatory through undo to the issued root. Its $m$ possible values distinguish genuine classes of occurrences **if** the source enacts this identification. The label may group phases of different routes. Fix its assignment independently of initial sign orientations. No other phase or cut is supplied to the inverse. We count the required joint distinctions beyond the current bank, including the label. A phase counter available on the outside would change that cost.

Let $\ell$ count occupied pairs $(Z,Y)$ of label and terminal word. Require full label-free undo and exact restoration for arbitrary initial signs with independently possible flips of target and witness after the last call. As in Blueprint, allow a trusted entry sample, or deferred calibrated sampling immediately before the last contact, and use both terminal comparisons. Disturbances are corrected before the first pop. No uncharged termination flag or subsequent free erasure of a report is assumed.

**The exact extra alphabet is $m+2\ell$.** On the attached sixteen, the only occurrences of grade 128 are the root and the terminal. At the root all $m$ labels are possible with one fixed bank. At the end each $(Z,Y)$ admits both values of the original common orientation, by flipping the installed root that changes X and W together. The two terminal disturbances can make both returned residents agree with the chosen fixed bank, regardless of the word. Thus all alternatives have identical current values. They require different stopping, recovered letters, labels or restorations. This specializes Blueprint's 103-state collision for the broader language to a different support, with a new occurrence requirement.

Conversely use the prefix and label at proper cuts and add the original orientation at the terminal. Given a grade other than 128, any one attached route visits it at most twice. The grade list has only the five mirrored pairs of cuts $(0,9),(1,8),(2,7),(3,6),(4,5)$ in disjoint grade sets, by the installed rows. Counting two per $(Z,Y)$ bounds every other fibre by $2\ell$. Index the resulting states within grade. This retains the current phase class throughout, and the correct two comparisons restore the signed bank to its clean terminal before inversion. A late target flip relative to the sample, corrected for the formal answer, gives one disturbance. The relative reading against W then gives the other. The sample can be computed again on return across the last edge. No inverse label enters. This proof prices logical alternatives at the observation boundary, with the same permitted calibrated access and host custody as Blueprint. It does not count work to create a source label.

For clean service with no terminal fault duty the exact peak over visible grade is instead the largest number of distinct $(Z,P)$ at a grade, computable by union over cuts. With extra current signed access the fibres can shrink. For full phase identity the clean peak given grade is 1,024 and the two-fault peak 1,536. Without labels the attached clean peak is 17 and the two-fault peak 33. The eight active names are tested separately.

## The last lossless occurrence label

Let $R=(P_6,Z)$ and use the original phase counts. The exact sign/route identity of [Appendix A](Charge.md) makes maximizing $C$ precisely preserving as much future route entropy as possible on this reading. There is a number of occurrence labels after which even the best assignment must lose some.

**For general integer stocks** $(p_i,n_i)$ of the two signs in each prefix, equality of both $U$ and $C$ to the old values requires each nonempty split to have the same sign ratio. Thus the largest label count is
$$
 m_*=\sum_i\gcd(p_i,n_i).
$$
Every subcell must contain a positive integer multiple of the primitive pair and each distinct label needs at least one such subcell. Conversely divide the counts into primitive pairs and tag each separately. Any merger of these labels preserves the result because the prefix is still read. The argument allows pure original branches.

Here the four greatest common divisors are $2,4,2,4$, each twice. Thus **24 is sharp**. The [explicit assignment](receipts.json) sends successive occurrences of each code cyclically to the appropriate labels within its own pair. This requires its identity and a per-code visit count, or supplied phase access. It leaves $U=42671/42840$ and $C=0.997152399054\ldots$ at six. At label 25 even the optimum has $U=17295967/17364480$ and $C=0.997151912895\ldots$. The label count 24 here is unrelated to the earlier number of edited calls.

## Complete optimum from one through 512 labels

For each $m$ optimize over deterministic label assignments on the original inventory. There is **one assignment simultaneously maximizing** $U$ and $C$ and attaining the smallest terminal carrier among maximizers of either objective. That least carrier is
$$
 m+2\min\{2\max(m,8),\ m+240,\ 512\}.
$$
For instance at 24 labels it is 120 alternatives, requiring seven fixed bits. At 256 labels it is 1,248 alternatives with $U=23/24$. This is an existence and capacity statement given the assignment menu. It neither infers the labels nor postulates a scheduler. The following is a finite proof with a general analytic tail.

First let $a$ count occupied $(P_6,Z)$ cells. Necessarily $a\ge\max(m,8)$. If larger, merge subcells within old prefixes until equality holds, reassigning labels afterwards. Merging weakly increases each objective and cannot increase $\ell$ since the two routes inside a prefix are indexed by sign. For $m<8$ assign the eight whole cells surjectively to $m$ labels. For $m\ge8$ use one label per final subcell. Thus the reduction is exact for optimization with carrier as tie breaker, even when some optimum originally used more subcells.

For a part $(x,y)$ the additive value for $512U$ is $4xy/(x+y)$. The multiplicative value for $2^{512C}$ is
$$
 (x+y)^{x+y}/(x^x y^y)
$$
using $0^0=1$. The contribution to $\ell$ counts its nonzero entries. The [finite certificate](receipts.py) optimizes both values separately. In a stock $(a,b)$ split into $k$ positive-size parts, at least one has size at most $\lfloor(a+b)/k\rfloor$. Try every such substock and recurse on the remainder with $k-1$. At one part use the displayed values. Pure stocks or as many parts as individuals have zero defect and entropy. Convolve the eight lists by the required total part count. For each value retain minimum support at ties, plus minimum support among simultaneous winners, set to infinity when absent. Strict improvement of either component in a subproblem strictly improves the whole for that component. These updates are exact by induction.

All comparisons use integer arithmetic, including a common denominator for the defects and cross-products for entropy. The joint minimum is finite and matches both separate minima at every count. The [published plans](receipts.json) include all 512 witnesses, in prefix order of the [raw ledger](ledger.json), each triple giving positive count, negative count and repetition. The independent final recount checks both values and support from the chosen parts. The displayed logarithms alone are rounded.

## The two straight segments

Orient each stock with the original minority second. There are 240 minority occurrences, 272 majority and 32 excess. For either unnormalized value $F$ of one cell, meaning defect or entropy in bits, write $\alpha=F(2,1)-2$. This equals $2/3$ or $3\log_2 3-4$. For integer nonempty cells
$$
 F(x,y)\le 2y+\alpha(x-1).
$$
Pure cells satisfy this directly. For $1\le x\le y$ use $F\le x+y$. For $x\ge2y>0$ concavity of $F(x,1)$ and the secant from 1 to 2 give $F(x,y)\le2y+\alpha(x-y)$. In between, $y\ge2$ and $x-y\le y-1$ imply $x-y\le\alpha(x-1)$ since $\alpha\ge2/3$. Equality occurs only at $(1,0),(1,1),(2,1)$.

For $240\le m\le272$ the optimum is therefore $[480+\alpha(272-m)]/512$. Use $272-m$ triplets, $m-32$ opposite pairs and $m-240$ majority singletons. Each old stock can put up to its four excess entries into triplets. For $272\le m\le512$, nonempty cells of size $n$ have $F\le2(n-1)$ since singletons give zero and larger cells give at most $n$. The exact optimum for both is $(512-m)/256$. Split opposite pairs into singletons as required. These segments prove directly how the last bit of ambiguity is spent as occurrence identities become finer.
