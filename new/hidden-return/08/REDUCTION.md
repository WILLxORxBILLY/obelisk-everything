# Proof appendix · Synchronizing a recurrent computation

## A1 · Interface and theorem

**Theorem 08.1.** Finite exact realization is recursively enumerable complete on the following rational family. One public vertex allows the same first menu after every wait, including at date zero. Legal scripts and their prefixes are

$$W^i R_a\,\bar R_a W^j R_b,\qquad i,j\ge0.$$

A pair of names is tested at delay zero, one, or every delay. Domains depend only on names. Each fixed script has two marginally fair signs, whose entire pair law is prescribed. One initial draw, arbitrary finite support, fixed permutations and deterministic pre-action answers are allowed. The compulsory silent undo really restores the first point. No other inverse, fresh randomness, external clock, retained transcript input or communicating supplier is available. The hidden state can contain private plans of unbounded finite size.

Two restrictions separately preserve completeness.

* One fixed finite list of probabilities suffices if probe names may grow.
* Even the names, guard and requested pairs can all be fixed if the rational probabilities vary. In fact a single rational parameter on an explicit polynomial family suffices.

**Proof plan.** A closed table is a finite mixture of periodic arrays of answers, by physical cancellation and the finite order of the wait. Conversely an array and a phase, identity probes and their actual undos implement any such mixture. Enumerate periods. At each period all required residues and cylinder probabilities give a finite rational linear program on the word weights. This proves positive enumerability even for arbitrary real preparations. It allows rationalization on the same finite support, retaining positivity by a strict feasible margin.

Reduce blank deterministic counter-machine halting with increment, conditional decrement, jump and halt. This problem is complete by the two-stack simulation in [06 A5](../06/ONE-WAIT.md). First construct a finite system of rational linear rows on successive columns, with a condition on its first column. Its variables are bounded between zero and one. Sections A5–A7 compile that condition at every private start under the very same public menu. A8 fixes even the probe set.

<!-- page -->

## A2 · A loop that charges premature exits

Use the code $C_n=(1,2^{-n},4^{-n})$. A group of verification states has total mass $c$ and two coordinates $x,y$ between zero and $c$. Let $z$ be its outgoing exit mass and $J$ its incoming mass from outside, with $0\le z\le c$, $0\le J\le1-c$. Incoming coordinates $u,v$ are arbitrary in $[0,J]$. Require

$$c'=c-z+J,\qquad x'=2(x-z)+u,\qquad y'=4(y-z)+v,$$
$$y-2x+c\ge0,\qquad 2x+c-z\le 2c.$$

Only the present and the next date occur. These linear rows have no integrality requirement. Define the doubled, scaled tangent score with an allowance for mass outside the group

$$F_p(c,x,y)=2(p^2y-2px+c)+(1-c)p^2.$$

**Lemma 08.2.** At every date on an infinite feasible path, $F_{2^n}\ge0$ for every $n$. At a pure code $C_n$ the exit is exactly one if $n=0$ and exactly zero otherwise. For $n>0$ the next triple is $C_{n-1}$.

For $p\ge1$ write $F'_p$ for the next triple. Direct expansion gives

$$\begin{aligned}
 F_{2p}-F'_p-zp^2
 &=2z(p-1)(3p-1)+3p^2(1-c-J)\\
 &\quad+2p^2(J-v)+2(p-1)(p+1)J+4pu.
\end{aligned}$$

Every term is nonnegative, including for hostile re-entry. The endpoint row gives $F_1\ge0$. Induction on the exponent, starting one date later at each step, proves the assertion. At $C_n$, $F_{2^n}=0$. For $n>0$ take $p=2^{n-1}$. The positive exit charge forces $z=0$, and $J=0$ follows from $c=1$. At zero the second inequality forces $z=1$. This proof works on any path long enough for the indicated lookahead. The charge coefficient one cannot be increased uniformly for this score. At $p=1$, take $C_0$ exiting completely into an empty group.

<!-- page -->

## A3 · The finite linear machine

Insert a fresh jump on each outgoing test branch, so neither branch returns directly to its own group. This preserves halting. Use a fresh entry jump with no ordinary predecessor. For every instruction $l$ there is a normal label $T_l$. For every test add a private label $D_l$. Group just that test's $T_l,D_l$. Require nonnegative label masses summing to one and edge masses with current outgoing and next incoming sums equal to the corresponding labels.

* Jumps and increments have their prescribed destinations. Halt resets to entry. The initial column is pure entry.
* At test $l$ on register $r$, the zero edge leaves $T_l$ for the zero destination. The positive edge enters $D_l$ and decrements the real register once.
* From $D_l$ a continuation stays in $D_l$. An exit goes to the positive destination. Both preserve all ordinary registers.

For each group use A2, taking $z$ as the sum of its two exits. Take $J$ from edges entering from outside. The other two edges continue within the group. The bound $J\le1-c$ follows from the flow and is also safe to impose explicitly. When $T_l$ has mass one the group's $x,y$ equal the current code coordinates of register $r$. At $D_l$ they are separate scratch coordinates. At entry all registers are blank, and the elapsed coordinate $e$ equals one. Use $2^{-n},4^{-n}$ for the ordinary registers. Keep both coordinates in $[0,1]$ even on split rows.

A unit ordinary edge copies, halves and quarters, or doubles and quadruples the register coordinates according to its operation. Every nonreset edge, including each verification wait, halves $e$. Enforce every indicated equality $L=0$ gated by its edge or label mass $b$ using

$$-5(1-b)\le L\le5(1-b).$$

The bound covers the individual differences on the full unit box. Apply it to the entry, register, elapsed and test initialization equalities. This finishes a finite rational description. All rows other than the starting condition repeat at every step. There is no rule that forces a mixed row to evolve as a mixture of true runs.

<!-- page -->

## A4 · Why a periodic column forces halt

**Lemma 08.3.** A periodic solution with the specified initial column exists iff the program halts.

Suppose a pure normal label with correct registers is reached. For a jump or increment the edge mass is one. At a test its group is pure and initialized. If $n=0$, A2 forces the entire zero exit. Otherwise A2 forces the entire positive edge. It decrements the real register exactly once. At $D_l$ the scratch has code $C_{n-1}$. Repeating the lemma runs its value down to zero, consumes the exit step and reaches the correct positive destination. Real registers were frozen during verification. A positive test costs $n+1$ physical transitions before its destination. All pure edges give the unique correct successor by the incoming sums. Every such transition before reset halves $e$.

Starting at entry, induction simulates the actual computation until halt. If no halt occurs before a return at period $P>0$, the elapsed coordinate there is $2^{-P}$ instead of one. This also excludes a return in the middle of verification. [Simulation.lean](proof/Simulation.lean) proves this implication from the pure-source consequences of the rows and the unrestricted group laws. It distinguishes program steps from physical dates.

Conversely, if the program halts, use the resulting pure finite trajectory through first halt, followed by the reset, periodically. Within a group in use the scratch code follows A2. On arrival from outside choose $u,v$ to be the new code coordinates. On full exit the group becomes zero. The inserted jumps ensure no simultaneous arrival is required. Empty groups have zero coordinates. The endpoint score is a square on valid codes and the decrement condition holds. All inactive gates have room. All entries are rational. The period can be multiplied arbitrarily.

This also proves undecidability of the intermediate linear problem with a distinguished initial face. The finite input describes a convex rational relation on consecutive bounded vectors. No demand for integrality or optimization of a nonlinear objective is hidden in that statement.

<!-- page -->

## A5 · A present mark with no public first date

Here are the details needed from [07 A1–A5](../07/RECURRENCE.md) and [07 §8](../07/REPORT-07.md). Temporarily use three colors and a palette of three distinct probes held constant by one-step equality. A private bit is a color different from the third, read relative to the first two. For an agreement probability $d$ prescribe the symmetric pair law with $d/3$ per diagonal cell and $(1-d)/6$ per off-diagonal cell. Uniformly relabeling all colors once realizes it. Equality, disequality, Boolean clauses and next-date copies use the triangle construction of [06 A2](../06/ONE-WAIT.md).

Use the seven private signs of 07 A1, its entire same-date product matrix and its three all-delay zero products. Translate product $g$ to agreement $(1+g)/2$. Include a private bit $M$ and impose, at every date,

$$B_t\ne A_{t+1}\ \text{or}\ C_t\ne B_{t+1}\quad\Longrightarrow\quad M_t.$$

No prescribed error rate or mask frequency is needed. If every mark has zero mass, the local zero square forces $2A-B+2C=S_0+S_1+S_2$. The copies and all-delay products then give $2b_j-b_{j+1}+2b_{j+2}=0$ for $b_j=E[X_0 B_j]$, with $b_0=5/16,b_1=5/64$. In $32\,2^j b_j$ every positive-index numerator is odd. No finite period restores the first value. Thus some $M_i$ has positive mass.

Conversely for **any** $P\ge4$ use the exact rational word distribution of 07 A3 on $P$ dates. Its same-date and all ordered cross tests hold including across the join. Set $M$ exactly at the last phase and start at uniform phase. Both copies hold except possibly there. The mark events partition the seeds by residue and $\Pr(M_i)=1/P$. Disjointness belongs to this witness only. In particular no hidden row is selected or reset by an observer.

<!-- page -->

## A6 · Starting the same machine inside each mark

Use two private alternative first probes $L^+,L^-$ equal to $+1$ on $M$ and opposite outside. To require a terminal Boolean event $H$ to have conditional mass one half in each earlier mark, ask for both sign products against $2H-1$ to vanish at **every** delay. Their sum is

$$4\Pr(M_i\cap H_{i+j})-2\Pr(M_i).$$

For sufficiency one fixed fair spare sign independent of the ordinary assignments supplies the two opposite values outside the mark. No independence is needed for necessity.

For a positive mark work in its conditional probability units. Equalize masses of two small events $A,B$ by a common filler disjoint from both whose union with either has conditional mass one half. For equal masses $a\le1/4$ the complement of their union has at least $1-2a\ge1/2-a$ available. Represent a sum by disjoint equal-mass copies of the terms within that sum. Compare two sums by the same construction. Give inequalities a nonnegative slack event on the smaller side. Copies have separate names. All equalities of masses use these half tests, including equalities involving a copied next-date bit.

Clear denominators of A3 and take an integer $K\ge4$ at least four times the largest sum of positive or negative coefficients on a side, counting constants. Partition the point by $K$ Boolean events with equal conditional masses using local clauses and these comparisons. Let $U$ be the first event. For every variable $v$ have a terminal event $E_v$. At offset $j$ from any positive mark interpret its value as

$$v_j=K\Pr(E_{v,i+j}\mid M_i),\qquad 1=K\Pr(U_{i+j}\mid M_i).$$

Impose $E_v$ of mass at most that of $U$ and impose A3 this way. Sides including slack have mass at most a quarter in a true witness. At each site impose the single pointwise condition that on $M$, the entry label event equals $U$. This initializes a pure entry inside every positive mark. Entry gates initialize all other necessary coordinates. It uses only a present identification.

<!-- page -->

## A7 · One common realization

**Necessity.** Pick any positive $M_i$ in a proposed finite solution. All offsets within it give A3 on the same conditional law. In particular the next-bit copies used in one equation really are the events from the next column in that same row. A period of the physical wait is a period of these columns. A4 forces halt. Neither stationarity nor disjoint marks were used.

**Sufficiency.** Choose $P$ as in A4 and A5. A word, its current phase, and a sufficiently fine rational grid define the point. If the phase is $s$, place the logical column at offset $(s+1)\bmod P$ there, since the mark occurs at $P-1$. Use grid subsets of the specified sizes divided by $K$, with the unit and entry sets identical at the mark. The grid coordinate stays fixed under advance. At each phase the ordinary events and their next copies are now fixed. Create the local sums, fillers, slack, clause helpers and conditional comparisons there. All earlier marks that reach the same phase have identical offset modulo $P$ and impose exactly these same requirements. A common denominator suffices. Add the spare sign and the palette permutation at preparation. The only advancement is a permutation of present phases.

**Binary conversion.** By [06 §6](../06/REPORT-06.md) put a common fair sign $G$ across all steps. For each ternary name use three fair signs $Y_k$ with pair products $-1/3$ internally and $E[G Y_k]=1/3$. The square of $\sum Y_k-G$ has zero expectation. Exactly one coordinate differs from $G$, giving the color. For each ternary cell $p_{kl}$ require the two corresponding signs to have product mean $4p_{kl}-1/3$. Expanding the two color indicators gives exactly that cell. Conversely use a single independent fair $G$ and flip just the corresponding color coordinate. Each fixed script has fair answers. Adaptive policies follow from the unnormalized cells. All these alternatives still use two releases and their intervening physical undo.

The palette for blank machines is finite regardless of program size. The targets have finite rational conditional graphs. The reduction is effective without knowing the grid or period of a positive instance.

<!-- page -->

## A8 · Fixing even the names

**Frequency lemma.** Force a rational $q\in[0,1/4]$ into *every* marked row at *every* delay. Use three private bits $E,H,D$ and impose locally

$$D_{t+1}-D_t=H_t-E_t.$$

Prescribe both ordinary bit means $q$ and $E[E_t H_{t+j}]=q^2$ for all delays by bit comparisons against the palette and each other. Their agreement is $1-2q+2q^2$. Impose equal conditional masses of $E_t,E_{t+1}$ within every earlier mark by A6. The unconditional pins apply at every date.

On each seed the orbit frequencies of the two bits coincide by telescoping. Call the common frequency $r$. Average over a full period of first dates and a full period of delays. For each seed these range over all ordered phase pairs. Thus $E[r]=q$ and $E[r^2]=q^2$, forcing $r=q$ on every positive seed. Within a fixed positive mark the conditional expectations of the first bit are constant over offsets. Averaging them over a period gives $q$. No independence of mark and input was inferred from their separate laws.

To realize $q=a/b$, start two independent uniform residues modulo $b$ and advance both by $a$. Let the bits be their carry indicators and $D$ the indicator that the first residue is at least the second. Then the displayed difference holds, even on ties. Both residues stay uniform and independent across one selected date of each. Take them independently of the calendar. Enlarge $P$ by divisibility by $b$. At each phase all ordinary conditional sizes are as required. Grid refinements supply the fillers on the enlarged product.

Fix a universal counter interpreter with input register initially $n$. Its fresh entry is visited only at start or reset. Use two auxiliary variables pinned at all dates by comparing their events with two such frequency bits, at $q=t/K,t^2/K$, where $t=2^{-n}$. Gate equality of the input register with these two variables only at entry. Choose the fixed K after adding the gates. All other program rows and all probe names are fixed. The fair pair cells are polynomials of degree at most four in $t$. This is a computable unary-input reduction even with a fixed public guard and fixed names. It finishes 08.1.
