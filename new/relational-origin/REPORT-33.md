# 33 · The price of splitting a mark

[31 · Calibration](REPORT-31.md) · [32 · Local incidence](REPORT-32.md) · [Lean](partition/Packing.lean) · [Dense and interleaved codes](partition/trees.py) · [Native fixture](partition/Interleave.obl)

**For rank six through ten fresh leaves, the smallest reusable packet is 45 bits at peak three. At peak two the exact successful-split price is 192 bits.** If a direct success bit on arbitrary submissions is also required, peak two fails at any width. These figures measure the parent alone. Prepared workspace, the initial rails, distinct destinations and a fixed program are additional resources.

## 1 · The exact closed fragment of positive composition

Take the proposed partition of 31. Admit fresh leaves, ordered binary positive productions, and ask that **every internal result** be marked under the same reader. No order is recorded between disjoint branches. Equal meanings may occur in different positions. This is a value tree, without occurrence identifiers, sharing or an execution log.

At a positive join the output is marked iff its two inputs have equal charge. Therefore a legal internal node has either two leaves or two nonleaves. Conversely this rule and positivity at every join suffice, by induction. This is forced by the stated preservation demand. It needs no actor list. In a typed supply, two fresh ports create a first mark and two produced ports can compose. A mixed positive call must be excluded at such a boundary. If silent turns with no production are allowed they leave a target unchanged. If only the **final** charge matters, intervening violations and repairs are possible. The fixed, transported and typed contracts answer different questions.

A minimal failure of an untyped pool is $1,2\mapsto 3$ followed by $1,3\mapsto2$. A minimal positive example of two composable marked branches is $3,13\mapsto14$ in rank four. One can use $1,2$ and $4,9$ as their respective fresh makers. Rank two has only one mark and no such join. An actual leaf need never be offered for a second call. None of these rules creates the first encounter.

**Connection to the production bank.** In 31 the extra reading $1+Q$ adds under every positive join. Thus the output of any positive tree of fresh leaves reads exactly the parity of its leaf count. This alone cannot certify that the *internal* joins were marked. For instance, four leaves with successive left-fold values $3,2,3$ from $1,2,1,1$ finish marked and fail internally. The formal charge-one invariant of [28](REPORT-28.md) lives on generated labels. The fresh-leaf parity reading is its linear correction on the lift of 31. Erasing the actual branches loses the internal test.

## 2 · Exactly what must be remembered

Contract each sibling pair of leaves (a cherry) to one vertex. The result is an arbitrary full ordered binary tree on $n$ such leaves. The counts $k,\ell,M,F$ are those of [32](REPORT-32.md). For **one fixed root mark**, the number of original trees with $2n$ fresh leaves is

$$C_n=\mathrm{Cat}_{n-1}k^n\ell^{n-1},\qquad
C_1=k,\quad C_n=\ell\sum_{i=1}^{n-1}C_i C_{n-i}.$$

For each split size the first marked child ranges over $\ell$ possible makers, the second is forced by the sum. Each bottom pair has $k$ possibilities. This proves the recurrence and closed form, including zero for $n>1$ at rank two. Even one mark cannot specify its makers. At rank four the distinct fresh pairs $(1,2),(5,6)$ have the same output 3.

With uniform independent fresh leaves, for a fixed admissible shape, each legal assignment has the same probability before conditioning. Its success probability is $M k^n\ell^{n-1}/F^{2n}$, so the conditional root is uniform whenever defined. A uniform choice among contracted shapes also remains uniform under success at fixed $n$. The uncertainty once the root is known is then exactly $\log_2 C_n$. With a fixed shape remove the Catalan factor. For arbitrary independent subtree laws, recurse on *unnormalized* legal masses by summing $p(a)q(a+z)$ over the applicable maker set at each join. Conditioning on $z$, the residual entropy is the entropy of the first child root plus the posterior average of the two child residual entropies. Include a split-size or shape choice in the first digit if random. Conditional independence here follows by factorization given the child roots. With correlated branches use the joint law and the chain rule. A full set of separating indicator probes has conditional covariance rank equal to support size minus one as in 32. The actual process supplies none of these probabilities by logic alone.

### Dense inverse

Through $h$ cherries, the parent population is $P_h=M\sum_{n=1}^h C_n$. A packet that must also represent fresh children and a distinct blank uses exactly

$$w_3=\lceil\log_2(1+F+P_h)\rceil.$$

Distinct trees separate by recursive successful splits, including observing fresh leaves and recognizing the case of a leaf. This proves the lower bound for this demand. To attain it, use zero for blank, then list fresh values, then marks in order, then sizes within each mark. Within a size, order by left size, first maker, left rank and right rank. The recurrence gives contiguous blocks. Subtraction and quotient with remainder invert each block. No size, hidden time, root identity or factorization is supplied to Split. [Code](partition/trees.py) implements both directions. Merely testing whether some creation happened is a strictly cheaper question.

Let $J(a,b)$ denote the parent code on legal pairs and zero otherwise. Let $S(p)$ be the decoded pair or $(0,0)$ on a nonparent. On distinct banks perform

$$p\gets p\oplus J(a,b),\qquad (a,b)\gets(a,b)\oplus S(p).$$

Each line is an involution on the full bit cube. Forward order with blank parent clears valid children or holds a rejected submission. Reverse order with blank children splits or holds a nonparent. A separate prepared success bit can copy the first validity result, with the same bit and exact inverse required for undo. [Observer 29](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bc16d7c3/new/observer-composition/REPORT-29.md) supplies three-profile execution of finite Boolean permutations with charged initialized work. This proves existence at this width. The dense code is checked in Python. The native program below implements the other layout.

## 3 · Exact width at peak two

Use Observer's cost model. For each slot and instruction count distinct values **across allowed simultaneous inputs**, then maximize. Addresses are fixed. One update is injective at fixed single selector. Slots start with binary rails or constants and expose direct binary outputs. No joint input preprocessing or side information. Recursive outputs use the same packet convention. At peak two every readout is affine on its actual input support. Indeed a partial injection between two binary stage ranges extends to a permutation and hence XOR by a selector-dependent bit. Such a bit is affine in the one selector. Composition preserves affinity even on a restricted support.

**Theorem.** For $r\ge4$ and $h\ge1$, the least width for successful recursive splits under that contract is exactly

$$\boxed{w_2=r\,2^h.}$$

**Lower bound in ranks at least six.** Write $D_0$ for the dimension of the difference span of all fresh codes. For $i\ge1$ write $D_i$ for the difference span dimension of **all** marked trees through $i$ cherries. Fresh codes are distinct and $2^{r-1}<F<2^r$, so $D_0\ge r$.

Any two fresh roots have a common fresh partner. Any two marked roots have a common marked partner. For distinct fresh roots the count is $N/8-sB(x,y)/4$. For distinct marked roots it is $N/8-s(3+(-1)^{B(x,y)})/8$. The latter follows by expanding $(1-\epsilon)(1-\chi_x)(1-\chi_y)/8$ as in 32. Both are positive in rank at least six. Equal roots use $D$ or $\ell$. Every marked partner has a one-cherry realization.

To compare two arbitrary child trees through $i-1$, join each against the **same** one-cherry tree at a common partner. For $i=1$ use fresh children and a common fresh partner. Both parent sizes fit $i$. The linear part of Split sends the difference to the desired left difference with zero on the right. Exchange the arms for the other half. Its image contains the direct sum of both child difference spaces. Hence $D_i\ge2D_{i-1}$, proving the bound. The partners may vary from comparison to comparison. The same linear map works for them all. [Lean](partition/Packing.lean) proves the direct-sum surjection on generated differences given these two arm hypotheses, and the numerical induction. The finite-dimensional rank implication is the written argument above.

**Matching construction.** Allocate $2^h$ slots of $r$ bits, using all-zero as absence. A fresh leaf has its nonzero value at slot zero and zeros elsewhere. For a parent place left slot $i$ at $2i$, right slot $i$ at $2i+1$. A tree through $j$ cherries only uses slots below $2^j$ by induction. Each successful child at horizon $h$ fits the low half, even for the deepest unbalanced tree. The parent has both slots zero and one **occupied**, distinguishing it from a leaf. Deinterleave and pad with zeros to recover both exact children, with no shape bits. This proves injectivity and the matching upper bound. The clean join and split are fixed moves of binary rails to prepared blanks. Observer's copy word `x35x5x3` then reverse copy onto the original transfers a bit in 14 turns at peak two. The untouched high halves of the child banks are already blank. Reading whether an arbitrary packet is legal is outside this successful-transfer contract.

**Refusals change the theorem.** In rank at least four present left fresh choices $1,2$ against right fresh choices $2,4$. Only $(1,2)$ succeeds. The four input packets sum to zero bitwise in any separate encoding. The success bit sums to one. No peak-two affine readout can supply it at any width. A status rail or a separately computed validity predicate is an extra observable.

**Why rank four also attains the formula.** Use the span $U_i$ generated by differences of trees through $i$ cherries with roots in the **same** marked triangle. Include both triangles in this one span, without using differences across triangles. For $i>1$ any two roots in one triangle have a common partner there. Joining to it stays in the same triangle since the sum of two vertices is its third. Hence Split maps $U_i$ onto a space containing both independent copies of $U_{i-1}$.

For the base consider any two fresh points $x,x'$ with $B(x,x')=1$. They have $N/8-s/4=1$ common fresh partner $w$. The output marks $x+w,x'+w$ hit since their pairing is $1+1+1=1$ in the field. They therefore belong to the same triangle. Their cherry-code difference belongs to $U_1$ and maps to the desired leaf difference on one arm alone. The fresh hit graph is connected, so summing along paths gives every fresh difference. Both arm orders work. Thus $\dim U_1\ge 2D_0$ and the same lower bound follows. At five cherries the sharp width is 128 bits versus 24 for the dense layout. Rank two terminates at the first pair.

## 4 · What actually ran

At rank six, $F=35$, $M=28$, $k=20$, $\ell=12$. At $h=5$ the counts per root are $20, 4800, 2304000, 1382400000, 928972800000$. There are 26,050,010,246,960 possible parents. The dense width with leaves and blank is 45, and the successful peak-two optimum is 192. [Blueprint 11](https://github.com/WILLxORxBILLY/obelisk-everything/blob/381bf6b6/new/blueprint-literal/REPORT-11.md) proves 68 bits sufficient and at least 1,280 necessary at peak two for a **different** ten-leaf language of literal endpoints and noncollapsed joins. Its direct-sum argument motivates this one. Here equal-role incidence halves the depth parameter and common partners let us match the lower bound. Neither result changes the other's contract.

* [Native source](partition/Interleave.obl) and [generator](partition/move.py) evaluate nine actual positive productions and their local reversals with retained first makers. A mixed turn erases the root and the second restores it. The distinct rail experiment executes the full 192-bit transfer and inverse, 2,688 F18 turns each way. The layout uses six-bit values encoded on rails 1 and 2. It pays for the parent and two separate banks and prepared constants. Input rails are installed from the same tree. No conversion from an opaque generated meaning into a packet or port is assumed. [All 22 reversed judgments](evidence/interleave.txt) fail individually.
* [Finite audit](evidence/tree.txt) inverts every parent through three cherries in rank four and two in rank six, tests all 262,144 rank-four two-cherry nine-bit input pairs, checks arbitrary data-shear reversals and samples every size and root boundary through rank ten at five cherries. The general argument is independent of sampling.
* A live marked root witnesses a creation only with certified fresh starts and permitted access. It supplies neither the children nor the global completion flag of [30](REPORT-30.md). Keeping an invertible packet restores the particular composition. Undo can return the entire observable system to its starting state. An eternal record of having run cannot then be read from that state.
