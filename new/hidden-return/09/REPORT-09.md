# Obelisk 09 · How few probes suffice?

**Hidden return · Ninth report**\
[Interactive atlas](atlas/index.html) · [Proofs A](SINGLE.md) · [B](COMPACT.md) · [C](EXTERIOR.md) · [Evidence](LEDGER.md)

**One exceptional ordered comparison suffices for undecidability.** It can be a deterministic equality between two different fair signs one wait apart. With zero exceptions there is a terminating test. With a single self comparison there is one too. The distinction matters because one exceptional delay in [Report 08](../08/REPORT-08.md) carried many separate comparisons.

**The least number of binary probe names remains open.** For a constant tail from two, it lies in $[3,496]$ with unrestricted step comparisons, and in $[4,540]$ with just one. These are bounds on the onset of recursively enumerable (RE) completeness. We give a counted compiler and a new lower bound for the second problem.

![The endpoints refer to fixed menus. Only rational input numbers need change.](atlas/01.png)

All finite horizons still pass in the hard families. A cap on the number of positive seeds restores a computable decision, even with no bound on the size of an orbit. For the separate task of remembering ordered occurrences, regularity and a specified recording interface allow an exact decision even without a cap.

<!-- page -->

## 1 · What is counted

Use one public vertex with the same entrance menu for every $i\ge0$. A legal script has the form
$$W^i R_a\,\bar R_a W^j R_b.$$
Its prefixes are legal. The **one wait** $W$ is a permutation with no supplied inverse command. A **probe** is one reusable named operation $R_a$ with a fixed binary pre-action answer and a permutation on the same finite carrier. The matching silent command $\bar R_a$ is compulsory and actually restores the point. Identity actions are allowed. For $m$ names there are $m$ read labels, up to $m$ corresponding undo labels and one wait label. Only two signs are released in a complete script. No time, caller, selection bit, location or private record is an argument to the device.

There is one draw of a **seed** from a common law. Count a positive starting point once. A **physical point** includes all persistent modes, including phase. Unbounded finite private memory is allowed. A **certificate** can instead list finitely many deterministic periodic answer tables, rational weights and a common period. Actual cancellation gives these tables. Storing table and phase gives a converse with at most period times seed count points. Identical or shifted tables can share points.

For each ordered pair the guard can request a local row at $j=0$, a step at $j=1$ and a constant tail at every $j\ge2$. Each row specifies both fair margins and all four cells $(1+uvr)/4$ for signs $u,v$ and rational product mean $r$. All first answers are fair. Unspecified pairs are promises. Adaptation using a released sign uses these same cells. No path weights are supplied. Count an **exception** for each directed step beyond the saturated tail. A star in the files requests every lag including zero and one.

All helper flags, references and comparisons cost names or rows. A machine location and a register label in a proof do not provide extra read commands. A finite-horizon witness respects the requested dates only. A recurrent certificate must respect every join, including across repeated periods.

<!-- page -->

## 2 · One directed comparison

**Theorem 09.1** is sharp in the number of exceptional pairs. A constant tail on any pair fixes its correlation between *every* two columns. Lift the second date forward by sufficiently many whole physical periods. Without exceptional steps, repeat one column. With only self steps or a symmetric step specification, alternate two consecutive columns. Symmetry here includes both orientations with equal targets. A one-way requirement need not give its reverse.

To combine two copies, route one equation through the positive half of a persistent selector and the other through its negative half. Compare the routed signs one step apart. One zero product mean against a signed copy forces the first equation also on the unselected half. Its remaining error is nonnegative. A second test extends the other equation. [Appendix A](SINGLE.md) compiles the selector itself using fair pair laws.

![The missing transfer matters even when every alternative probe is fair.](atlas/02.png)

**Theorem 09.3.** [Appendix B](COMPACT.md) gives an explicit interpreter, arithmetic rows and padding proof. Its [496 names](data/menu.json) cost 23,982 rows including six steps. Five merges give [540 names](data/single.json) and 24,166 rows including one step. The guard stays fixed. Only rational correlations of degree at most four in $2^{-n}$ vary. The 82,414 names in 08 were for an illustrative device, so they give no previous numerical universality bound.

<!-- page -->

## 3 · Which small menus are left?

[07.4](../07/REPORT-07.md) decides up to two names with arbitrary steps. **Theorem 09.2** decides up to three names with one exception. In the delicate case with step $A_i B_{i+1}$ and tail $AC$, average over phase and global sign. The triple $(A_0,A_1,C_1)$ is exchangeable in its first two positions. Reuse the two orientations, filling in the second answer from its conditional law in each. [A5](SINGLE.md) handles every placement and proves completeness of the [64-table test](decide.py).

**Theorem 09.5.** Freeze self-tail names after checking their required correlation is one. On the other names form an undirected graph using local and step pairs *without* a cross tail. If every live cross tail joins different components, there is a terminating test for arbitrary steps. A period dividing $\operatorname{lcm}(1,\ldots,2^m)$ suffices.

**Proof.** Saturate tails and reject conflicting specifications. Condition on an original periodic table, keeping the frozen signs. For each component count its successive full columns over the period. Normalized edge counts form a circulation on at most $2^m$ vertices. Subtract the smallest positive mass on a directed simple cycle until empty. Give each such cycle its removed mass times length and choose its phase uniformly. This reproduces the component's complete adjacent law averaged over the original dates.

Make these choices independently *given the original table*. Every frozen comparison survives by the conditional time mean. For cross tails the resulting conditional expectation is the product of the two time means. Its original-table average is the required target by saturation over both dates. Within a component all remaining constraints use adjacent or single columns. This proves sufficiency of the bound. Enumerate that period and solve the linear weight problem.

Thus among three names a remaining candidate needs three live names, exactly one cross tail, both other edges linking its ends through the third name, and at least two exceptional steps with some asymmetry. Even there one can translate each name by its own integer offset on a stationary table. If all cross steps and local comparisons outside the tail align to lag zero, only self steps remain. Test consistency of the integer differences and undo the translation mathematically on the witness.

**Three-name refinement.** Any deterministic cross cell (product mean $\pm1$) identifies one whole stream with a signed translate of another. Substitute throughout. Two streams remain with lags of magnitude at most two. A self tail freezes its stream or is inconsistent. With no cross tail use the circulation proof on consecutive two-column blocks, at most 16 vertices. With a cross tail it fixes every cross moment, so use separate block circulations as above, rejecting conflicts. Reconstruct the eliminated stream after sampling. Even a deterministic self *step* suffices. Keep its period-two stream, include parity in each remaining circulation vertex, and sample the cycles aligned at the same parity. Cross-component products use time means within each parity and hence still match by saturation. Thus all remaining three-name candidates need genuinely noisy steps.

<!-- page -->

## 4 · Which resources matter?

**Independent delay repetition.** [Integration 08, Theorem 7](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce65596c/new/integration/report-08/07-frontier.md) permits arbitrary release depth. Both domain and complete cylinder law must survive replacing each positive gap independently by any congruent positive gap. That permits lifting gaps through the wait order while compressing to a public period. Here replacing one by a large gap can erase the sole copy obligation. One fair alternating sign already distinguishes a flip requested only at one from a flip required at all positive delays. The latter fails at a whole period. Full entrance recurrence alone gives no decision.

**One law for all tests.** With only fair marginals, hold one fair sign forever. With preparation chosen separately for each complete fixed script, assign its requested joint pair directly on that script's two positions, except that a repeated name at the same point must agree. Separate any prescribed positive gap using period $j+1$. Other positions may use initially sampled fair signs. Three local anticorrelations around a triangle pass separately and fail together. Independently redrawing a sign also loses sure agreement upon rereading. The hard task fixes one implementation before the script is chosen, as in Integration's uniform bets.

**Actual return.** Change the contract by allowing an arbitrary net permutation specific to the first name in place of restoration. Then the only checks beyond valid cells are consistency for each *ordered* pair wherever the constant tail overlaps an earlier request after lifting. This is necessary by the wait order. For sufficiency use a wait-fixed start region. Draw all first signs and, conditional on each first sign, a table of all second answers for even and odd delays. Use finite products of the prescribed conditional marginals. Put a tail target at both parities, filling unspecified entries freely. For each first name send each start to its own private two-cycle at phase zero. Extend each injection to a permutation on the finite union. A silent identity after that move suffices. A repeated name at delay zero can now negate itself.

The last change permits a genuine displacement. Merely allowing identity reads with genuine identity undo preserves hardness. No inverse wait or Bayesian operation performs the displacement.

<!-- page -->

## 5 · A cap on seeds suffices

**Theorem 09.6.** With at most $s$ positive seeds a sufficient period bound is
$$L=\binom{s}{\lfloor s/2\rfloor}^{\tau},$$
where $\tau$ is a minimum vertex cover size in the bipartite graph of exceptional steps, with separate source and target copies of each name.

At a cut after date $t$ remember the subset of seeds giving plus for each selected source at $t$ and each selected target at $t+1$. All subsets have mass one half. Strict positivity makes them an antichain. A uniformly ordered maximal subset chain hits a given size-$k$ set with probability $1/\binom{s}{k}$ and can hit at most one member. This proves the bound per name, also for smaller supports.

Among $L+1$ cuts two coincide, say $i<j$. Repeat columns $i+1$ through $j$. At the join each edge preserves its old pair from cut $i$ or cut $j$ because at least one endpoint agrees across cuts. Tails hold between arbitrary retained dates. No seed is added. Enumerate periods through $L$ and supports through $s$, then solve for weights. The [solver](decide.py) also exploits the finite list of possible subset equations on weights.

![Two complementary plans attain the four-date bound with two seeds.](atlas/03.png)

A physical cap instead permits direct enumeration of wait permutations and answers, followed by the same rational weight tests. No total computable bound on positive instances exists for either resource in 09.3, even given the input probabilities.

<!-- page -->

## 6 · The exterior occurrence record

[Relational origin 12](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-12.md) transports each effective actor back through preceding total turns. On an affine set of starts $D$ avoiding zero, of codimension $r$, the common hitting tests form a set $A_D$ of size $q=2^{r-1}$. Triangular inversion identifies its length-$h$ words with the actual spellings successful throughout $D$. This gives $q^h$ histories before choosing any probabilities. A finite side label with $f$ values leaves some fibre of size at least $\lceil q^h/f\rceil$. For $q>1$ no fixed recorder can retain them all.

For the complete partial effect, a letter $a$ sends $x$ to $x+a$ when $B(x,a)=1$, failing otherwise. Failure persists. For $B(a,b)=1$ put $c=a+b$. The spellings $aab$ and $bcc$ have the same complete effect by transport of the first hit through $b$ ([09 §1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af824/new/relational-origin/REPORT-09.md)). At rank four the [exact counts](data/histories.json) give 225 singleton-domain effects at length eight, with 991,872 to 1,075,200 spellings each.

![The right maximum needs 21 bits even with the effect and length supplied.](atlas/05.png)

Counting can force unbounded growth by itself. Conversely a recurrent read device needs only to fit the specified cells. Its state need never name the history. Feeding it the exterior trace would change the realization problem.

<!-- page -->

## 7 · Two histories per length can still be too many

**Theorem 09.4** in [Appendix C](EXTERIOR.md) decides existence and minimum size of an extra permutation recorder for a regular language, with length and a finite regular-fibre label supplied at decoding. The obstruction beyond bounded width is collision of synchronized repeated blocks at *integer* powers, including negative ones. A finite group construction proves the converse. For a given size cap the test simplifies to synchronized reachability.

**Theorem 09.7.** Take $a^j b$ and $ba^j$, $j\ge1$, one side label, separate permutations $A,B$ and start $x$. On at most $n$ points the latest possible first collision is one for $n\le2$. For $n\ge3$ it is
$$D(n)=\max\bigl(\{n\}\cup\{\operatorname{lcm}(r,s):r,s\ge1,\ r+s\le n\}\bigr).$$
The two endpoints are $BA^j x,A^j Bx$. A common return of $x,Bx$ under $A$ suffices. In one cycle this costs at most $n$. Otherwise use their two lengths. On a single $n$-cycle take $x=0$ and swap zero and one by $B$. Every positive exponent below $n$ separates for $n\ge3$. For disjoint cycles swap just the two chosen points. Equality requires both to return. On two or fewer points all permutations commute.

![A cap works through exponent H exactly when D exceeds H. No cap works forever.](atlas/04.png)

<!-- page -->

## 8 · What the evidence establishes

The proofs in A–C and sections 3–7 are mathematical arguments. The [Lean files](proof/Boundary.lean) and [merge proof](proof/Merge.lean) check fourteen components, including transfer on positive support, the three-sign exchange step, cut splicing, exact routing and collision arithmetic. They do not formalize the full undecidability or regular-language proofs.

The [compiler](menu.py) emits all pair rows. The [independent audit](checks/audit.py) checks layout and recovers the six step equations from their single replacement. [Rust](checks/verify.rs) independently evaluates 35,870 signed rows across four closed runs and recomputes the rank-four count. These finite checks exercise the construction. Neither halting nor impossibility on arbitrary inputs is inferred by sampling.

The [native route](native/Commit.obl) and [recorder](native/Recorder.obl) experiments each have ten judgments. All twenty pass. Changing just one judgment at a time produces the corresponding failure at exactly that position. The historical raw certifier exits 2 at its unavailable StandardComplexity import. We retain the raw output and remove only that import for the generated Lean checks. Native coverage tests concern finite read tables. The permutation interpretation is checked separately.

The [atlas](atlas/index.html) uses the exact [diagnostic paths](data/paths.json) with their own specified laws. Reversing the display uses conditional probabilities. It grants no command. The geometric view represents the signed diagnostic and its compression defect only. No geometry of machine states, probability law on occurrences or new selection principle is inferred.

**Open boundary.** The transfer proof trades step tests for names. It proves an exact exception count and gives no matching lower bound on the names consumed. The three-name case with more than one exceptional comparison is the first remaining case in the wider class. With one exceptional comparison the first remaining case is four names. A proof based solely on bounded successful horizons cannot solve either class in general as the menu grows.

[Replay guide](README.md) · [Run log](checks/run.log) · [Source ledger](LEDGER.md) · [Static atlas](atlas/Atlas-09.pdf)
