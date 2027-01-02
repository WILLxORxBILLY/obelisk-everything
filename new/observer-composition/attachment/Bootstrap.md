# Evidence before naming

[Main theorem](../REPORT-48.md) · [Contact inverse](pivot/README.md) · [Graph-only lower bound](anonymous/README.md) · [Proofs in Lean](formal/README.md) · [Replay](ATLAS.md)

## 1 · An inverse using only the exit

The two offers in §3 of the main report serve the full ordered task. One actual hit already has a remarkably rich consequence.

**Theorem.** Begin with any independent binary roster whose alternating Gram matrix G is self-inverse. The opening may be any such frame, with no chosen presentation. Observe only the current unordered grades after at most one hit. One can recover every positive directed grade pair against every other offer and idle precisely when isolated two-vertex components are excluded. A hit outside any such component is always recoverable.

Use the main report's s and L on the exit. Put $d=s+Ls$. Select a current grade a by the two predicates

$$
 a+L^2a=d,\qquad \exists w\in V\quad B(w,s)=0,\quad B(a,w)=1.
$$

If there is no such grade report no visible change. Otherwise the grade is unique, and the new and old recipients are respectively $z=La+d$ and $y=z+a$.

*Proof.* With no change all degrees are odd since $(G^2)_{ii}=1$, so no witness w exists. For a hit use current coordinates in the updated basis. Let e and f be the actor and recipient coordinate units. Define

$$D=Ge+f,\quad E=Gf+e.$$

Both vanish at e and f, have even weight, and $GD=E$, $GE=D$, $D^\mathsf{T}E=0$. Either both vanish, in which case the edge is isolated, or neither vanishes. The new Gram matrix M represents L. Conjugating the table by the elementary shear and inverting gives

$$ M=G+Df^\mathsf{T}+fD^\mathsf{T},\qquad
M^{-1}=G+Ee^\mathsf{T}+eE^\mathsf{T}.$$

The coordinates of d are $D=\mathbf 1+M\mathbf 1$. Also $ME=D$. Thus the first test asks for a column of $M+M^{-1}$ equal to E. Outside the two endpoints such columns are supported on the endpoints, so cannot equal the nonzero E. The e column is E and the f column is D. The actor meets every vertex in the support of D, precisely the even-degree witnesses. In a tie $D=E$ the f column of M is e and has no such neighbour. This leaves exactly the actor. Finally $Me+D=f$. If the original edge was isolated, the changed roster is itself an admissible opening with the same table and could have waited. This proves the obstruction for the unmarked class of openings.

This is an executable symmetric expression. The grade $w+\Delta_w(s)$ retains just the even vertices. Starting with $r=v$ and successively adding $\Delta_r(w_{\rm even})$ to r annihilates r on the first hit. Then $v+r$ gives the candidate precisely when a witness exists. Gate it to zero if any current probe hits $v+L^2v+d$. Invertibility makes that a zero test. Sum the candidates. Apply the same zero test for equality with z to restore the old roster in its delivered order. No loop order affects the answer. This gives the [actual term](internal.py). The [independent matrix search](exit_only.py) checks all 5,104 labelled self-inverse alternating tables in size eight, 145,376 visible directed hits and 4,256 isolated ones, as well as the smaller even sizes. The method works even when the exit has never been paired with an old copy.

Both original openings satisfy the hypothesis and have no isolated edges. Their degree sequences are constant three and five. The [native exit controls](controls/EFresh.obl) use 600 turns and 1,239 disagreements for recovery and rebuilding alone, peak 29 live grade values in the emitted evaluation order. The inverse theorem needs an actual one-step interval. A fixed in-place permutation of just eight registers cannot send all distinct exits of the same opening back to that one opening. The proof is injectivity. The term also returns evidence and makes use of scratch.

## 2 · What two returned grades can preserve

Here is a second construction where the entire positive route can arrive from outside the circuit. Its role is to isolate how much **observation** suffices even without selecting the actions. The hardware cost differs from the self-selecting circuit.

For each delivered unordered post-cut take $u=Ls$, $v=L^2s+L^3s$. No individual slots pass from one cut to the next. These can be formed by 24 turns and 53 disagreements. We have $B(u,v)=0$. Indeed L is self-adjoint for B, and $B(x,Lx)=\sum_i B(x,v_i)^2=B(x,s)$. Thus $B(Ls,L^2s)=B(Ls,s)=B(s,s)=0$ and $B(Ls,L^3s)=B(L^2s,L^2s)=0$. Information comes from comparing across cuts.

A single symplectic linear transformation, block diagonal with $I+J$ on each block of four, carries the E active chart to U. Here J is the all-one matrix. Its second block orthogonally mixes the four fixed spectators and fixes their sum. This preserves their total contribution to L. Hence all paired returns transport by that map throughout the six-letter service. Their joint Gram table is the same on both banks. The [checker](stamp.py) verifies the matrix identity and all 54 cuts.

**Restricted one-grade lower bound.** Let each vertex of a post-cut have colour given by the sequence of its bits in $M^t\mathbf1$ for $t\ge1$. A single returned sum with a fixed Boolean inclusion rule f on each individual colour cannot always identify even the intended first D against a competing offer on the known opening uniformly across E and U. The first 16 bits suffice for equality of two such sequences by the characteristic polynomial of the direct sum of the two matrices. Let p denote colour `ffff`, q colour `aaaa`, earliest bit least significant. The differences of the two possible returned grades are

| Intended versus actual | Difference |
|---|---|
| E D versus 46 | $18 f(p)$ |
| U D versus 63 | $77 f(q)$ |
| U D versus 14 | $23(f(p)+f(q))$ |

They cannot all be nonzero. Two returned sums as above do work on every one of the 432 positive menu choices against any competing attempt from the same known pre-state. This lower bound does not cover a rule conditioned on global properties of the exit. The inverse in §1 illustrates the strength of such extra computations.

**Four-cut acquisition.** Use the route $uw\operatorname{rev}(uw)$ of the main report without the extra seed. Require all six cross-pair blocks of the first four returns to agree with the template. These are 24 scalar tests. Enumerate every effective edge or idle at each prefix and retain the passing histories. Equivalent prefixes are identified only by a single opening automorphism. Having fixed a prefix, quotient the outgoing choices by its stabilizer and weight each extension by its orbit size. This is exact because each fixed relabelling preserves every previous test. The successive surviving counts are E $(25,48,48,48)$ and U $(41,128,256,128)$. All and only the presentations of the required prefix remain at cut four. The eight returned grades $r_0,\ldots,r_7$ form a basis in either bank.

As a rolling alternative compare every new pair with just the k preceding pairs. The exact thresholds over the 64 steps are 5 in E and 8 in U. With one fewer, 192 and 512 words survive respectively, four times the correct counts. Monotonicity gives sharpness. [Concrete competing paths](evidence/paths.json) pass all shorter-window tests. [Graph-only observation](anonymous/README.md) fails to force a wholly directed implementation of the whole U action in the same broad routing model. The additional information is in operands available jointly at different cuts.

## 3 · Five fixed linear references

Assume the bootstrap just proved. Retain fixed linear combinations of the eight returned grades. Use a single coefficient subspace for both banks. For a wrong alternative let x,y be the two changes from the intended post-return. Set $\pi(x)_i=B(x,r_i)$, and similarly for y. If the coefficient subspace is R, the alternative is invisible exactly when

$$\pi(x),\pi(y)\in R^\perp$$

for the ordinary binary coordinate pairing. Equivalently the kernel contains the subspace spanned by the two differences. In particular the problem involves lines **and** planes. This is necessary for immediate detection and sufficient by the first-deviation argument. It counts linear references to test those two returns. It is not the total amount of working memory or the minimum among unrelated ways of issuing turns.

**Exact enumeration.** Begin with the zero kernel. Adjoin each vector outside it together with its coset, retaining the new subspace just if it contains no forbidden span. Deduplicate by its sorted list of vectors. A valid subspace has only valid subspaces, so this exhausts all feasible dimensions. Results are

| Task | Alternatives | dim 1 | dim 2 | dim 3 | dim 4 |
|---|---:|---:|---:|---:|---:|
| Last 60 positive steps | 4,012 | 173 | 2,713 | 1,382 | 0 |
| Every menu hit on all 108 cuts | 14,304 | 130 | 958 | 71 | 0 |

Hence the least common rank is $8-3=5$. In the first row the only five-element subset of literal returns is 0, 1, 2, 4, 7. Minimizing the number of tests independently among their ten taps costs 247 after initialization or 271 including it. On the second row the literal minimum is seven, while five mixtures with masks 22, 106, 9, 80, 145 work. These mixtures are exactly K of the two-offer construction in the same presentation. See [fixed-path proof](price.py) and [whole-menu proof](drive.py). The row counts include idle once per choice and group misses with it. Only the second task needs the whole menu. No per-installation lower bound follows from a common-space calculation.

**Actuation without acquired role labels.** In the four-cut verifier use $r_0$ gated by every test as the running acceptance grade. Since $B(r_0,r_7)=1$, use that grade and $r_7$ to gate $r_1+r_2+r_4=X_0$. After successful rollback the only live hit of this actor silent to $r_4$ is the intended Y recipient. Applying the masked actor uniformly across the roster therefore makes the desired next change. This is [Run](machine.py). With the mixed references, [Drive](drive.py) instead derives both operands using the five-bit addresses. It selects the actor by filtering each live grade and summing the matches. It selects the recipient by broadcasting that actor through a second filter. A zeroed bank has only zero tags and all requested codes are nonzero. No grade-selection operation outside the circuit is used after the fourth cut.

## 4 · Native accounting

All positive runs start with eight ports and the rank-eight table. The table is supplied. The evaluator reports 256 generated profiles. The following are counts of the actual written grade expressions, before audit.

| Program | Turns | Other | Peak live | E grades | U grades |
|---|---:|---:|---:|---:|---:|
| Run | 2,448 | 4,944 | 21 | 243 | 232 |
| Drive | 15,315 | 27,655 | 21 | 162 | 172 |
| Pair | 11,297 | 22,846 | 28 | 247 | 246 |

* Run receives all 64 plant offers. It spends 1,536 turns on the paired returns, 813 on the verifier and 35 on the final offer.
* Drive receives four offers. It spends 96 turns forming returns, 72 checking them, 15 gating the references and $61\cdot248$ selecting and applying subsequent actions. It presumes its own continuation expressions run.
* Pair receives two offers. It retains one additional grade across the gap using seven disagreements. Moment formation costs 48 turns. Both comparisons and authorization of the eight distinct requested masks cost 34. Each issue costs 131 turns including eight possible recipient offers. The 67 inspections use 2,421 turns, including $3\cdot271$ for their gates. The signed read costs six turns, sign authorization three and the final validity gates six. Updating tracked operands and computing additional sums use 610 linear operations.

Peak counts use last use of a symbolic value and a new result before releasing dead arguments. They include original inputs and designated outputs. They describe a possible evaluation with that liveness discipline. The actual interpreter may retain the entire environment. Grade counts include every intermediate recipient even when later undone. The source is a fixed unrolled word with explicit data dependencies and scratch, and the verifier contains fixed expected equations. Program storage, preparation of a particular physical installation, execution time, physical capture and access to old grades have no exchange rate in the supplied laws. No claim of free installation or of a reversible eight-register controller is made.

[Native generator](native.py) verifies each value against an independent binary calculation, checks rank, declared source digest and every verdict. Pair adds 320 scalar audit comparisons, 320 Boolean products and 193 or 127 Boolean disagreements in E or U. Audit outputs never control the data circuit. The [programs](controls) cover 34 sources and 186 individual reversals of expected judgments, including reversal controls for the order, repeated hits, missing steps, stale signals, insufficient observation windows and detached successful work. Short programs reverse each verdict separately, larger programs reverse the first and last separately. The chronological inverse of a live sequence and reversal of a verification verdict are different checks. [Ledger 1](evidence/native.json) · [Ledger 2](evidence/drive.json) · [Ledger 3](evidence/pair.json).
