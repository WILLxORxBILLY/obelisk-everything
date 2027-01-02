# What reaches a peer?

**Review Codex Sessions · 2 January 2027 · audit of 3f605182**

## 1. The correction

Let a finite list of grades be evaluated twice in one binary alternating comparison bank. No independence of the entries, no probability, no occurrence rule and no clock are assumed. To compare grades themselves we use a common identification. To compare tables we need only aligned input labels.

A change of value, a change of direct answer and a difference somewhere in the answers to possible programs are three distinct tests. The original four-grade example separates the first two. We show below that the third can hold at **every nonzero comparison row** even when some of the first two tests fail. Neither evaluation entails delivery of a result.

### What survived rechecking

Write $d=x+x'$ and $e=y+y'$ for the changes. F7 gives $\Delta(x+y)=d+e$. If $d\ne0$, $y$ and $x+y$ cannot both retain their values. This concerns the value if the formula is evaluated. If $y=0$ it does not even supply a new distinct object.

For $n$ named inputs, let $X,Y$ map binary selection masks to the corresponding sums in the two evaluations. The fraction of masks that change grade is $1-2^{-\mathrm{rank}(X+Y)}$. A nonzero change moves at least half. Write $M,N$ for the two input comparison tables. The fraction changing comparison row against the other masks is $1-2^{-\mathrm{rank}(M+N)}$. Nonzero alternating rank is at least two, so at least three quarters change if any entry flips. Both counts are kernel counts including the empty mask.

These are fractions of the $2^n$ parity masks. They do not count present residents, histories, syntax trees, or separate writes. In the next example exactly one of four residents moves and two of four direct rows change. This refutes both percentages for residents.

\newpage

# 2. Two attempts to falsify the claim

## Was the first counterexample just a relabeling?

Yes, when observed through the internal two-input table alone. On a positive pair $a,b$ write $h=a+b$. The grade $P(a,x)=T_a(x)+x=B(a,x)a$ is $a$ both at $b$ and at $h$, and zero at $a$. Turning $x$ by that computed peer exchanges $b,h$. Both ordered lists $(a,b),(a,h)$ have the same table. The single global turn $T_a$ carries one list to the other. All scalar tests built only by comparing F7 and F18 terms agree by induction. Distinguishing those states by $B(b,x)$ holds an extra old argument fixed.

This is still the smallest nontrivial alternating bank and a valid counterexample about grade values. It leaves a stronger objection about an internally changed table.

## Can a peer remain fixed through an intrinsic change?

Start with a path $x$ to $y$ to $z$ to $t$. Only adjacent labels compare positively. Replace $x$ by $v=T_y(x)=x+y$. This is also the turn by $P(y,x)$, which recomputes to $y$ at $v$.

$$M=\begin{pmatrix}0&1&0&0\\1&0&1&0\\0&1&0&1\\0&0&1&0\end{pmatrix}
\qquad
N=\begin{pmatrix}0&1&1&0\\1&0&1&0\\1&1&0&1\\0&0&1&0\end{pmatrix}.$$

Both matrices have rank four. Edge count rises from three to four, so no relabeling removes the change. All grades are distinct and independent within each list. The lists themselves lie on one reversible orbit. Peer $y$ retains its grade and its whole direct row $1010$. Nevertheless

$$B(y,T_x z)=1,\qquad B(y,T_v z)=0.$$

Even $t$, which did not act, can distinguish by comparing against $T_z x$ or $T_z v$. This uses the same probe formula at each evaluation. No old input is stored. Three input labels already suffice by omitting $t$ from the probe system. Two cannot suffice, since a change of their only edge alters both rows. Rank four is minimal for the ambient separated bank with distinct nonzero resident grades on both sides, since every distinct nonzero pair in the positive plane compares positively. The three-input restriction itself has a radical.

\newpage

# 3. Exact visibility for a specified peer

Let $w$ be a reader, possibly an input or a term. Denote its rows on the $n$ named grades by $l,l'$. Reader values can differ between evaluations. A probe is a fixed grade program on those names with a single terminal comparison at $w$. No extra grade constant or equality test is given. Count F18 turns, with F7 sums free. The same probe runs in each of the two given cases.

* If $l\ne l'$, some named input distinguishes at zero turns.
* If $l=l'=0$, every grade probe returns zero. A term stays in the input span.
* If $l=l'$ and $M=N$, every probe gives the same bit. Inductively the same formal combination works at both ends, since each internal turn compares by the same table.
* If $l=l'\ne0$ and $C=M+N\ne0$, the exact minimum is **one turn**.

For the last case take masks $a,b$ with $C(a,b)=1$ and a mask $r$ with $l(r)=1$. Use $T_u b$ as probe. Its two answers differ by

$$l(u)\,C(u,b).$$

If $l(a)=1$, choose $u=a$. Otherwise both $r$ and $a+r$ are positive to the reader. Exactly one has changed comparison with $b$. Use that one. No sum alone can work, since the row is unchanged. The proof requires neither nondegeneracy of the lists nor a product of allowed cases.

### Quantifiers and enactment

Each responsive peer has **some** such probe. Different peers may require different probes. On a full bank no single grade difference is positive to all nonzero readers. A change in the internal table makes every nonzero row distinguishable on the expanded domain of program probes. This says nothing about the result of a particular installed program, notification, delivery or update of the peer itself.

The one-turn construction assumes planning for the two cases. The next section removes the need to know the changed comparison.

\newpage

# 4. Reading the table from one position

Take the peer to be a named grade $w$. Grant repeatable access to the same configuration and arbitrary F7 inputs to F18 with one comparison at $w$ per query. No internal comparison bit is returned. Let the row $l$ be known and nonzero. Choose $r\ne w$ positive in that row. In the formal span of names other than $w$ use the basis

$$h_i=e_i+(1+l_i)e_r \qquad (i\ne w).$$

It fixes $e_r$ and is self-inverse. Every $h_i$ compares positively with $w$. For $i<j$, both different from $w$, the terminal query gives

$$B(w,T_{h_i}h_j)=1+B(h_i,h_j).$$

The transformed table is now known because its remaining row is all ones off the diagonal. Undo the basis change to recover the original table. The algorithm uses $\binom{n-1}{2}$ binary readings, each with a single turn. Without the row, spend $n-1$ direct readings first. No joint reading of old and new cases is used.

### Sharp scalar acquisition cost

When every alternating table with that row is admissible, all remaining upper-triangle bits are free. The binary decision-tree bound gives exactly the stated number of outputs even adaptively. With only the promise of a nonzero row and $n\ge3$, there are $(2^{n-1}-1)2^{\binom{n-1}{2}}$ tables, requiring $\binom n2$ bits, attained above. For $n=2$ that promise identifies the table outright. All tables can be evaluated in a fixed separated bank of rank at least $2\lfloor n/2\rfloor$ if dependencies are allowed. Quotient each formal table by its radical and embed by symplectic pairs.

These are scalar output counts. Retain the calibrated row and the recovered bits, and charge separately for preparation, repeated stable access and restoration. A restricted family can cost less. A zero row cannot learn the missing block in this interface when more than one completion is allowed.

\newpage

# 5. What if fusion is unavailable?

## Exact distance for turn circuits

Keep the named reader $w$. Use the original grades as leaves, no free sums, no extra tests, and a terminal comparison with $w$. Each gate appends $T_a b$ for available grades $a,b$ at unit cost. Reuse is free. The result holds also if a unit gate may append the positive production $B(a,b)(a+b)$.

Let $S$ be the positions with changed raw rows, the endpoints of the flipped edges. Let $d$ be distance from $w$ to $S$ in the first graph of positive comparisons. It equals distance in the common positive graph since each edge up to the first arrival has an unchanged endpoint. Distance is infinite when there is no such path.

**The minimum number of gates is exactly $d$.** Infinite means no probe in this language can distinguish.

### Construction

Take a shortest path $w=i_0,\ldots,i_d$ and an edge $i_d j$ that changes. Start the probe at $j$ and apply the turns by $i_d,i_{d-1},\ldots,i_1$ in that order. To evaluate, move turns across the pairing in reverse order using $B(w,T_a b)=B(T_a w,b)$. The transformed reader accumulates exactly the sum of the path vertices in both evaluations. At each step only the immediate predecessor pairs positively with the next vertex, by shortestness. Of those vertices only the last has a changed row. The final comparison therefore flips. For $d=0$, just read $j$.

### Lower bound, including shared intermediate gates

Appending one grade can reduce the distance by at most one, proved on the next page. A terminal raw difference requires distance zero. This argument charges total gates and does not restrict the circuit to a chain. It concerns evaluation of terms with retained operands. Requiring actual contacts, consuming the terms, forbidding silent trials or limiting available axes changes the contract.

\newpage

# 6. Why a gate saves at most one step

Append a new label $v$ computed from $a,b$. Look first at the graph before the change. Its value at $v$ is zero, a copy of $b$, or the sum of adjacent $a,b$. Thus its neighbors are empty, the neighbors of $b$, or a subset of the union of the two parent neighborhoods. A path through $v$ between old vertices can bypass it using at most three old edges in place of two. This costs at most one extra step, including when a neighboring vertex is itself a parent. Walks with repetitions can be shortened.

**Case 1. The new row agrees.** No old row gains a difference. A shortest path to an old differing row uses $v$ at most once. Bypassing as above proves that the old distance is at most the new distance plus one.

**Case 2. The new row differs.** At least one parent was in $S$, since otherwise the control and both parent rows agree. A shortest path to a difference cannot pass through $v$ internally. If it ends at $v$, its preceding vertex is adjacent to a contributing parent. When $v$ copies $b$, that parent is in $S$ because either the control changed or the copied row differs. When $v$ is the sum, both parents are at old distance at least $d-1$ because they are adjacent and one is in $S$. In either case reaching $v$ takes at least $d-1$ steps. Zero in the first graph has no entering edge.

If the path ends instead at a newly differing old vertex outside $S$, the control bit must have flipped. That vertex had unchanged comparisons to both parents, and at least one must be positive for the new entry to differ. Both parents are in $S$, so the vertex is at distance at least $d-1$. This argument also precludes reaching an initially disconnected difference by any finite succession of gates.

### Where free fusion matters

For two positive disconnected edges $(0,1),(2,3)$ remove the second edge. Peer 0 cannot detect this by any turn circuit on the unfused labels. Yet the actor $1+2$ turning label 3 gives a distinguishing reading immediately at 0. Numerals here name labels, not zero grades.

\newpage

# 7. The same tests for everyone

Consider **all formal fusion readers** $w\in E=\mathbb F_2^n$ with row pair $(Mw,Nw)\ne(0,0)$. Each reads the same list of grade probes. The goal is for at least one of its own answers to differ. Assume $C=M+N\ne0$, free fusion, both tables known for planning, and no reader-specific inputs to the probe circuit. Put

$$K=\ker C,\qquad J=\ker M\cap\ker N,\qquad s=\dim M(K)=\dim K-\dim J.$$

The exact joint minimum is **$n-\dim J$ common probes with $s$ turns total**, even allowing sharing. One may use $\mathrm{rank}\,C$ raw probes and $s$ probes with one turn each. The resulting grade probes are common. Obtaining individual answers would still require terminal comparisons.

**Necessity.** A probe represented by masks $p,q$ in the two cases gives difference $w^T(Mp+Nq)$. Each test imposes one linear condition on readers that miss it. Their common kernel must be $J$. This gives the probe bound. On $K$ the difference is $(Mw)^T(p+q)$. The span of the mask differences starts at zero and does not grow under fusion. Each turn appends one mask difference, increasing its dimension by at most one. Separating $K/J$ thus needs at least $s$ turns.

**Construction.** Independent columns of $C$ give raw probes whose common kernel is $K$. Fix $b$ with $Cb\ne0$. The masks $u$ satisfying $u^TCb=1$ span $E$. Indeed, adding a fixed such mask to each other one supplies the entire kernel of that functional. Select $s$ whose evaluations form a basis on $M(K)$. Use $T_u b$ for those probes. On $K$ their differences are $(Mw)^Tu$, completing the test. This also gives polynomial synthesis from the two tables by elimination without listing $2^n$ masks. With $M=N$ no common program distinguishes any fusion reader.

**Cancellation.** On the path use $x,z,T_z x,T_x z$. Both $y$ and $t$ detect via $T_z x$, so $y+t$ misses that same probe. It detects via $T_x z$. The four probes cover all 15 nonempty masks. In each of the 64 eight-grade hits the joint optimum is eight probes and six turns. No conclusion here requires that the 255 nonempty masks be installed as readers.

\newpage

# 8. Checks against the wider system

**Direct tests.** A fresh locked build reproduced the original Lean, native, circuit search, PDF and lab replay. An independently implemented C++ calculation checked every ordered pair of triples on the four-dimensional bank. Of 16,777,216 pairs, 2,154,496 keep the same table. In the other 14,622,720, precisely six of eight mask rows change. This tests the counts and the selector construction. The underlying general proofs use linearity.

**Probe access.** All 64 alternating tables on four named inputs were paired in both orders, with every reader, giving 16,384 tests. There were 24 cases where one fused actor worked and no chain of original turns worked. The lower bound extends the obstruction to arbitrary circuits under section 5. All 224 nonzero-row instances decoded the complete four-label table. All 4,032 unequal ordered pairs attained both common test bounds. The native Menu control reads every nonempty mask on the path.

**Observer 53.** We used the historical E and U bases and every positive ordered hit under that report's mathematical update. The changed target is the only resident whose grade moves. For each of the eight readers we supplied the same chosen probe formula to both evaluations. Across the 512 cases, 272 distinguished directly, 240 required one turn with fusion, and 24 of the latter needed two turns without fusion. The program probes require extra access beyond a resident hit. These costs are not counts of forced encounters.

**Scope.** The original turn-closure and separate-ancestry results motivate the distinction between recombining inputs and transporting one probe. F14 separates scalar equality from mechanical equality. F18 supplies an algebraic turn. F20 and F22 reserve execution and the continuation law. Core XVII's signed comparisons and Entropy 52's occurrence evidence are richer observation contracts. Nothing here shows that equal grade tables imply equality of signed records, source identity or all conceivable histories.

The prior memory result also survives. A record must distinguish every source distinction exactly when it determines the source, if every pair is tested. A restricted transition relation tests fewer pairs. A detecting bit need not provide a self-updating state. None of these results establishes synchronization of independent language-model sessions.
