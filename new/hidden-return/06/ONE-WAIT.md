# Proof appendix · Compiling two indices into one wait

## A1. Contract and result

**Theorem 06.1.** Finite exact closed classical realization is recursively enumerable complete already for the following rational guarded experiments. There is no computable preparation-support cutoff on positive inputs, even given the whole input. The same holds for the number of physical points.

Use a single initial probability distribution on a finite set. Each letter emits a deterministic function of its pre-action point and acts by one fixed permutation. There is no fresh random input, no access to the observer's transcript and no supplied date at the device. The only independently iterable silent advance is $W$. Each experiment has the form
$$W^i R_a\,\bar R_a\, W^j R_b,\qquad i,j\ge0.$$
The first and last probes each release one of three colors. The mandatory silent undo is the declared physical inverse of that particular first probe. It cannot be iterated or selected as an extra advance. There is no inverse command for $W$. Early stopping is allowed. All scripts start from the same preparation, on separate runs.

Only the initial date can have extra requirements. A probe comparison is required at offset zero, at offset one, or at **all** offsets. The menu can depend on the first name. No conditioning of availability on its answer is needed for hardness. Each requested pair law gives mass $d/3$ per diagonal and $(1-d)/6$ per off-diagonal cell. Only $d=0,1/2,1$ are needed. First colors are uniform. All common prefixes have consistent probabilities. Convert a pair table to a conditional second law by multiplying its row by three. This gives a finite public conditional graph and therefore a rational nonnegative guarded linear target. Taking cylinders also gives all adaptive policies, by multiplying the policy factors at their corresponding histories.

**Interpretation.** On any seed of positive weight, write $a_i$ for the answer to probe $a$ at $W^i$ of that seed. A comparison tests $a_i,b_{i+j}$, since the actual undo restores the point. A finite device gives one common period. Conversely any finitely supported law on such periodic tables is realized by storing the table and moving a phase, with identity probes and silent identity undos. The latter is a witness choice. The necessity argument makes no assumption of identity probes.

<!-- page -->

## A2. What a comparison can impose

Here are details of the compiler, including the simultaneous feasibility requirements inherited from [Report 05](../05/BARRIER.md).

Require a palette $A,B,C$ of pairwise different colors at each date, constant across one step by diagonal comparisons. A bit differs from $C$, with $A$ false and $B$ true. Pair laws with $d=0,1$ force disequality and equality on every positive seed. To satisfy these laws it suffices to construct the symbolic assignments first and choose one independent uniform permutation of the palette **once** at preparation. More generally the same relabelling turns any required equality probability $d$ into the specified nine-cell law. Necessity only uses agreement probabilities and pointwise zero cells.

Any local Boolean relation can be imposed. A negated bit differs from the original. For bits $x,y,z$, a triangle $u,v,z$ of distinct colors with $u\ne x,v\ne y$ exists exactly if $z$ can be selected from $x,y$. If the inputs agree, only their common value works. Otherwise the two remaining colors can be placed for either output. A clause selects true from its literals by a chain. A one-literal clause pins a bit. Copy any next-date bit into a local helper using an offset-one equality. Give separate helpers to separate constraints.

The unconditional construction enforces equality of the probabilities of small events $D,E$. Require a common filler $J$ disjoint from both and give $D\cup J$ and $E\cup J$ probability $1/2$ by comparing their colors to $A$. This forces equal masses. Conversely two masses $b\le1/4$ leave at least $1-2b$ outside their union, enough for a filler of mass $1/2-b$. To add masses, make equal-mass copies disjoint within each sum and take their union. For inequalities use nonnegative slack. This compiles homogeneous integer linear rows on event probabilities. With satisfying side totals at most $1/4$, all copies, unions and fillers can be chosen on a common sufficiently fine uniform grid for rational witnesses. Disjointness is only within a sum or as explicitly imposed. Different comparisons can reuse grid points.

A bit's probability is generally private. Its color alone is always uniform in this construction. The needed arithmetic comes from correlations on specified pairs. In particular no extra joint read of all the bit values is used.

<!-- page -->

## A3. A conditional linear row at every offset

Let $M_i$ be a hidden bit event at the first date. Use a further hidden sign $Z_i$. Define two local sign probes by Boolean constraints
$$S_i^+=S_i^-=+1\text{ on }M_i,\qquad
(S_i^+,S_i^-)=(Z_i,-Z_i)\text{ elsewhere}.$$
Use the same palette for signs throughout, mapping true to $+1$. For a bit event $E$ at date $t$, write $H_t=2{\bf1}_{E_t}-1$. Require the two pairs $S_i^\pm,H_{i+j}$ with $d=1/2$ for **all** $i,j$. Their sign correlations are zero. Adding them gives
$$2\Pr(M_i\cap E_{i+j})=\Pr(M_i).$$
No independence premise enters this implication. Conversely, whenever these equalities hold, a single fair $Z$ independent of all ordinary bits and used as every $Z_i$ makes each comparison separately correct. Relabel the palette independently. Choose no ordinary event using that coin. The two probes are distinct alternatives on separate runs.

Thus A2 works relative to every $M_i$ at every later date. Replace the half-mass comparisons for fillers by the two all-offset comparisons. Local Boolean relations still hold pointwise. For example the required disjoint sums at $t$ now have equal masses **inside each $M_i$** for $i\le t$. Their terms can involve both $t$ and $t+1$ by copying the latter locally. No controller passes $i$ to the second probe.

For sufficiency use disjoint rows $M_i$ indexed by the first date modulo a common period $P$. Every date $t$ then has one cell in each row. Construct the local copies and fillers independently inside these disjoint rows and combine them by union. At fixed $t$, row $i$ uses the data for check depth $(t-i)\bmod P$. A local event is now a single subset at that date. It is shared by **all** earlier first probes. Disjointness belongs only to the witness construction. For necessity the $M_i$ may overlap arbitrarily. The inequalities are still forced separately inside each one.

This is the second index. It is the position of the first probe relative to the second on the same clock, with a common initial atom throughout.

<!-- page -->

## A4. A positive unit without a supplied lower bound

Equalize the masses of $M_i,M_{i+1}$ using A2. Call the common mass $m$. Do not specify its value. Require a hidden mark $X$ with $X_0=0,X_1=1$, using root-only comparisons and one next-date copy. Require at every date
$$X_i=1,\ X_{i+1}=0\quad\Longrightarrow\quad M_i\text{ or }M_{i+1}.$$
A finite permutation returns every supported seed after a positive power. Its initial rise requires a drop on its cycle, so $m>0$. This uses recurrence of the physical clock. No experiment is started anew on a legal return to the public root.

For a witness of period $P\ge4$, assign each seed a uniform row $r$ and use $M_i=\{r=i\bmod P\}$. In row $r>0$ set $X$ high at phases 1 through $r$. In row zero set it high at all nonzero phases. Every drop touches the required flag. Then $m=1/P$. In particular the root constraint can be realized at every wrap.

Pick a sufficiently large **integer** $D$ from the finite list of arithmetic coefficients below. All time-coordinate events $E_{i,v}$ lie inside $M_i$. Require $D$ copies of a unit event there to sum in mass to $m$. Write $u=m/D>0$. A logical time value $v$ is encoded by $\Pr(E_{i,v})=uv$. Impose values between zero and one using linear rows scaled by $u$. Only the coefficient $D$ and half pins occur in the target, never the unknown numbers $m,u$. All ordinary time rows, including transitions across $W$, are global mass equations. In particular equalities between adjacent times can compare events from **different** rows.

For each auxiliary coordinate use a local bit $B_v$ at every date. Its logical value at $(i,j)$ is
$$v_{i,j}=\Pr(M_i\cap B_{v,i+j})/u.$$
Impose $E_{i,v}=M_i\cap B_{v,i}$ for each track initialized at time $i$, using Boolean operations. For auxiliary unit and bounds, carry a constant track with initial value one, copy its mass at each auxiliary step, and bound other coordinates by it. These are the conditional linear rows of A3. Strict positivity is needed only in dividing the proved equalities.

<!-- page -->

## A5. The simulated computation

Reduce halting of deterministic counter programs with blank counters, fresh entry and a halt label. Initial constants can always be written by initial instructions. A finite alphabet tape is simulated by two stacks of nonzero base digits, with the scanned symbol in control. Increment and zero-tested decrement on natural counters implement multiplication and division with remainder by a fixed base using a work counter and finite control. A new entry jump gives no ordinary incoming program edge there. This is the usual halting problem. Add one edge from halt to entry resetting all counters, and an elapsed counter incremented on ordinary steps.

At each time use nonnegative control masses summing to one in logical units. Edge masses have these outgoing sums and the next control as incoming sums. Give the root pure entry. Each counter at value $n$ is to have $(x,y)=(2^{-n},4^{-n})$. At entry require $(1,1)$. On each ordinary edge require halving and quartering for increment, doubling and quadrupling for decrement, and copying for unchanged counters. Gate a prescribed equality of difference $L$ by
$$-5(1-b)\le L\le5(1-b)$$
for the edge mass $b$, or entry coordinate for initialization. This is vacuous at zero and exact at one. Bound all coordinates by one. Clear denominators before compilation.

Use the tangent test on $(1,x,y)$ and, at each tested instruction with zero edge mass $z$, also on $(1-z,x-z,y-z)$. Inactive instructions have $z=0$. For positive-branch mass $b$ impose $2x\le 2-b$. Write $a=(c,x,y)$ and $G_s(a)=y-2sx+s^2 c$. Initialize each track at its indicated time triple. For successive auxiliary depths require
$$c'=c,\quad G_1(a)\ge0,\quad
G_s(a)\ge G_{2s}(a')/4\quad(s=0,1/2).$$
The difference is affine in $s$, so both endpoints imply the inequality throughout that interval. Iteration gives $G_{2^{-n}}(a_0)\ge0$. At an encoded positive counter the residual score there is $-z(1-2^{-n})^2$. Thus $z=0$. At zero, $x=1$ forces $b=0$. Starting at the pure entry, outgoing sums now select one edge, and incoming sums and gated equalities force the next pure configuration by induction.

<!-- page -->

## A6. One common finite permutation

**Halting gives a device.** Let $T$ be the first halt time. Repeat the $T+1$ time positions. Choose $P$ divisible by $T+1$, at least four and larger than every counter value through halt. Every valid auxiliary start is either zero or $C_n=(1,2^{-n},4^{-n})$. Hold zero fixed. For $C_n$ descend to $C_0$ in $n$ steps, stay there as needed and close back to $C_n$ on step $P$. Positive descents give equality in the two transport rows. From $C_0$ the right scores are $4^{-n}/4$ and $(1-2^{-n})^2/4$, at most the left scores $1,1/4$. Thus padding works. The clock length can serve every row and every track.

Construct disjoint uniform rows as in A4. At phase $t$, row $r$ stores the auxiliary probabilities for time $r$ at depth $(t-r)\bmod P$. Cell event subsets are chosen on a common grid. Use intersections at depth zero as the time events. Choose $D$ at least four times the largest ordinary side coefficient sum after clearing, excluding the special unit equation. Ordinary time and auxiliary sides, including the smaller side completed by slack, then cost at most a quarter of their ambient space. The exceptional equation $Du=m$ costs at most $1/4$ globally. A2 and A3 therefore supply all helpers simultaneously. Give global, conditional and initial-only constraints different helper names. Include all common tests at phase zero. They continue to hold on every return there. Uniform relabelling and the independent coin finish the witness. The **only** motion needed is advancing the stored phase modulo $P$.

**A finite device forces halting.** By A4 the unit is positive. The diagonal identifies the time values with depth zero on that same preparation. A3 and A5 force the exact computation. If halt is never reached, the elapsed event has masses $u2^{-i}$ at all dates, contradicting periodicity. No lower bound on $u$ was assumed. Blank initialization also shows all numerical pair targets come from one fixed finite list.

The construction is effective. It uses no access to internal masks, no command indexed by an unbounded integer and no silent operator capable of moving in a second direction.

<!-- page -->

## A7. Budgets, truncations and an exact certificate

On a halting run the elapsed events at dates 0 through $T$ have masses $u2^{-i}$. Each outweighs the entire later finite tail. Hence each contains a seed absent from every later event. Their union has mass less than one. This forces **at least $T+2$ positive seeds**, independently of the device's other points. A computable upper bound on seed count over all positive instances, even one allowed to read the full input, would bound halting time. Physical size dominates seed count, so the same impossibility applies there.

Positive instances are enumerable. For a proposed common period $P$, introduce all deterministic color arrays on the probe names and $P$ phases. Each legal comparison or prefix gives a linear row on their mixing weights by using the two indicated cells. Close the product of the finite public guard and the phase residues, retaining the first name, date residue and outcome where needed. Only finitely many such rows occur. Exact rational feasibility is necessary and sufficient by A1. Equivalently every real combination of the rows must score no higher than the maximum deterministic score with those coefficients. This is a whole-table condition. The minimum number of positive columns over periods equals the minimum seed count. The table and phase construction gives a size upper bound, which need not be sharp.

**Every finite truncation of the negative instances works.** Simulate the true finite prefix through the required dates, extend it beyond the last compared boundary, and periodize the witness only after that. More explicitly, for a horizon of $H$ commands use $P>2H+4$. Fill time values through at least $H+1$ from the true program, and all remaining time indices with arbitrary pure bounded counter codes of small index. Prepare auxiliary tracks for these starts as above, using zero residual only on a true zero edge. Choose the omitted time edge constraints freely beyond the horizon. Local copies or Boolean helpers for outgoing constraints are needed only at the phases where those tests can be launched. At an endpoint of a required comparison keep the same elementary probes and next-bit values. The uniform first law holds even for prefixes with no second answer required. This makes every finite prefix feasible. Each excluded **fixed** budget still has a finite witness by compactness as in [Report 04 A3](../04/COMPLETION.md).

At infinite physical size, recurrence need not hold. For example a single rise followed by a permanent high mark allows zero mask. The theorem concerns finite closed realization and support in such realizations. It is not an assertion about arbitrary infinite clocks.
