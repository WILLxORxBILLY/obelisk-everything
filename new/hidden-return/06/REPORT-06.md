# Obelisk 06 · What can one wait remember?

**Hidden return · Sixth report**\
[Interactive atlas](atlas/index.html) · [Proof appendix](ONE-WAIT.md) · [Verification](LEDGER.md)

A single silent permutation suffices for undecidability. A run may wait, read, undo that read, wait again and read once more. **Both answers can be fair bits on each fixed script.** No computable function of the whole rational specification bounds the required preparation support on realizable inputs.

There is a sharp transition in the public delay menu. Allow an arbitrary finite transient before the first read in both classes.

* If the post-undo menu repeats periodically from **delay one**, finite realization is decidable. Delay zero can have its own rules. A finite linear program gives either a device or a separating inequality.
* If repetition need begin only at **delay two**, realization is recursively enumerable complete. One exceptional positive delay suffices. Only the first date needs special treatment before the first read.

The threshold classifies families of interfaces. It does not declare every instance with an exceptional delay difficult. The positive result extends to guarded rational linear cylinder laws. The negative one already uses finite rational conditional graphs with a fixed list of permitted probabilities.

![The positive, exceptional and inconsistent delay rules.](atlas/03.png)

<!-- page -->

## 1 · The interface and the two indices

Start from [Report 05](../05/BARRIER.md). In each run one initial draw selects a persistent point. The device has no additional source of chance. A command reads a deterministic output at the current point and applies a permutation. One silent command $W$ can be iterated. A first probe $R_a$ has a compulsory silent inverse $\bar R_a$. No other use of this inverse is permitted. The complete scripts are

$$W^i R_a\,\bar R_a\, W^j R_b.$$

The names may coincide. All selected outcomes, including zero cells and early stops, have prescribed cylinder probabilities. The second menu may depend on the first name and answer. A missing request imposes no constraint. A public refusal would instead be another required outcome. No date, phase flag or transcript is fed to the machine.

For a fixed seed, the two answers are entries $a_i,b_{i+j}$ of one array. Physical undo establishes this equality. A formal inverse in a proof would give no such experiment. Calling a different command that cycles the palette after an identity probe can turn certain same-name agreement at zero delay into certain disagreement. Bayesian conditioning on the first answer also cannot replace undo.

[Observer-composition 02](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bfbe412e398fa48826a77db516bc1d669752fdf8/new/observer-composition/REPORT-02.md) solves strongly connected deterministic preludes with finite stochastic test trees and allowed deterministic tails. Here even the two-answer fragment allows an unbounded wait **between** releases. The negative construction also has a transient entrance. It does not contradict that result.

The new point is that the first date can select a private event while the offset measures a calculation inside it. The clauses use two alternative first names on separate runs with the same preparation law. No inner measurement of a conditional probability is performed by the device. The analyst derives it from their prescribed joint distributions.

<!-- page -->

## 2 · Period compression

**Theorem 06.2.** Suppose the domain and cylinder targets repeat in the first date $i$ with period $A$ from $B$ onward, and in the delay $j$ with period $D$ from **one** onward. Include all first prefixes and treat $j=0$ separately. Take any positive multiple $L$ of $A,D$ with $L\ge B$. Realization is equivalent to a mixture of deterministic arrays of length $L$. The ordinary finite-table input gives $A,B,D$ directly. Different periods can be combined by taking common multiples.

**Proof.** Take an arbitrary finite device, and let $P$ be the order of its wait. For each supported seed keep the first $L$ columns and repeat them. For a required script put $r=i\bmod L$ and $s=(i+j)\bmod L$. We must justify the pair of columns $r,s$ in the original experiment, even if these wrap in the reverse order.

If $i<B$, use $i'=i$. Otherwise take $i'=r+LP(B+1)$. The complete first-date requirements are unchanged and the original device reaches the same point as at $r$. If $j=0$, choose $j'=0$. Otherwise choose $j'=s+LP-r$. This is strictly positive and congruent to $j$ modulo $D$. Its endpoint at $i'+j'$ uses the old column $s$ modulo $P$. Thus every requested cylinder of the shortened device equals one from the original experiment, on the same initial distribution. The first-date argument even works when $r<B$ and the later menu differs from its early counterpart. Both sets of requirements must then hold. Conversely store the array and advance its phase. Identity probes and their actual inverses suffice.

Compression never increases the number of positive seeds. A minimum seed count can therefore be found by searching subsets of these finite array types. For $m$ scalar probability rows excluding normalization, $m+1$ seeds and $L(m+1)$ physical points suffice by affine dependence. A separate enumeration up to this size gives the exact physical minimum, allowing different seeds on one physical cycle.

<!-- page -->

## 3 · Computing the periods and the certificate

For finite tables enumerate all color arrays with $L$ columns. For each request take every compatible first residue and delay residue. A transient date contributes its own residue. Each later date class visits every residue agreeing modulo $A$. Positive delay classes visit every residue agreeing modulo $D$, **including zero modulo $L$** where applicable. Each row evaluates to zero or one on each array. Solve $Mw=p,\ w\ge0$, including normalization. Infeasibility gives $yM\le0,\ yp>0$.

The [exact solver](decide.py) uses rational phase I with Bland's pivot rule. It verifies the resulting primal or dual directly. At mark mass $1/m$, require the same mark on dates congruent modulo $m$ and disjoint marks otherwise. The $m$ events partition the seed space and visits to a mark are separated by $m$ steps. Each seed needs period at least $m$. A uniform marked $m$-cycle realizes both minima. The [certificates](data/decisions.json) include $m=2,3,4,5$ and a root-only constraint that conflicts with its tail on a physical return.

**Rational linear extension.** Only the domain needs the stated guard periodicity. For each name and outcome cylinder take its rational linear series, zero extended outside the domain by the finite guard. Use unnormalized probabilities. Each resulting scalar array has a representation $u U^i C V^j v$ by inserting the fixed probe and undo factors. First-only rows omit the second power.

If feasible, each row is periodic separately on the two specified ranges, since a physical period works together with the guard periods. For any unary slice on either range of dimension at most $n$, its minimal rational recurrence polynomial divides both the characteristic polynomial and $X^P-1$ for some period $P$. This follows by taking the monic generator of the ideal of annihilating shifts. Every cyclotomic order $d$ involved has $\varphi(d)\le n$, hence $d\le2n^2$ by the prime product formula. Indeed $\varphi(d)^2/d$ has factors at least one except possibly $1/2$ at two. Thus the least common multiple through $2n^2$ works uniformly. Enlarge $A,D$ accordingly. Check both shift identities by rational span closure, or the first $n$ powers on either side of the shifted matrix by Cayley–Hamilton. Failure rejects. Success reduces to §2.

<!-- page -->

## 4 · Why an exceptional first delay matters

If a fair binary read must flip after one wait and says nothing about longer delays, period one fails while period two works. The lift in §2 would replace delay one with a later untested request. The full reduction exploits this freedom to compare a variable **only** to its actual next value. Delay zero carries local Boolean constraints. All-delay comparisons carry the checking rows.

Let $M_i$ denote a private event at the first date. Construct signs $S_i^+,S_i^-$ that are both positive inside it and opposite outside it. Against a later sign $H=2{\bf1}_E-1$, require both products to have mean zero. Then

$$0=E[(S_i^++S_i^-)H]=4\Pr(M_i\cap E)-2\Pr(M_i).$$

This supplies half-mass pins inside every earlier event at every later date. The implication allows arbitrary dependence. A fair spare sign independent of the ordinary bits is used only in the reverse construction. It is drawn once.

![One omitted product can hide maximal bias inside the selected row.](atlas/02.png)

A hidden initial rise forces a later drop in every finite physical cycle. Requiring a flag at a drop and equal flag masses at consecutive dates makes their common mass positive. Its magnitude can shrink with the required computation time. A specified uniform lower bound would invalidate this witness argument.

<!-- page -->

## 5 · A program on one clock

**Theorem 06.1** is proved in A1–A7. At each date the program counter follows a flow of unit total mass. A register $n$ is represented by $(2^{-n},4^{-n})$. A false zero branch would subtract a positive multiple of $(1,1,1)$ from an encoded triple. Its tangent score is then negative at exactly the tested dyadic parameter. Propagating two endpoint inequalities to arbitrary depth rules out the split. An elapsed register forces halt before a physical period ends.

![A four-step computation. Every row has its own depth zero.](atlas/01.png)

In the [compiled witness](data/clock.json), increment, positive decrement, zero test and halt occupy phases 0 through 3. Each row has probability $1/4$. A unit occupies $1/36$ of the row. At first date three and delay two, column one gives $x=1/2$ within that unit, hence mass $1/288$. At delay four the same row has returned to $1/8$.

The example has 27,360 ternary probe names, 110,592 positive initial atoms and 442,368 points. These are construction costs. The general lower bound is $T+2$ seeds for first halt time $T$. The 460 all-delay rows are tested on every ordered start and end phase, including returns to the root phase under the regular menu.

<!-- page -->

## 6 · Fair binary answers suffice

**Corollary 06.3.** The negative half remains true with two fair binary releases. Only agreement probabilities $1/3,1/2,2/3,1$ occur. This is a bound on answers per run and on the answer alphabet. The number of probe names grows with the program.

Introduce a common fair sign $G$ and require its agreement across one step. Replace a ternary name by three fair sign names $X_0,X_1,X_2$. At every date impose correlations $E X_k X_l=-1/3$ for distinct indices of that name and $E G X_k=1/3$. Every such prescription fixes a full pair law because the margins are fair. Expansion gives

$$E(X_0+X_1+X_2-G)^2=4+2(-1)-2(1)=0.$$

Thus precisely one sign differs from $G$ on every supported seed. Decode that index. Its probability is $1/3$. For each required ternary pair cell $p_{kl}$ require a comparison across exactly its original delay with

$$E X_k Y_l=4p_{kl}-1/3.$$

The two indicator factors $(1-GX_k)/2,(1-GY_l)/2$ therefore satisfy $E[{\bf1}_k{\bf1}_l]=p_{kl}$, since $G$ is common. Thus a binary solution decodes to a ternary solution on the same wait and seeds, using identity probe actions. In the other direction, take one independent fair $G$ initially and flip only the indicated coordinate in each triple. These signs are fair, with exactly the required correlations. This costs at most a factor two in the periodic-table witness. All comparisons still have a physical undo.

The [binary compiler](binary.py) streams 718,741 clauses for the example. It checks root overlaps, coincident delays and all three original pair laws. Lean checks the square expansion, one exceptional coordinate and the cell identity. A singleton answer alphabet on this promised, silent, tag-free interface has no such obstruction. One point then answers every legal call.

<!-- page -->

## 7 · Which returns actually help?

**Public recurrence after undo.** If the unary post-undo guard can return to its entrance by a positive legal wait with the same menu, its domains are periodic from zero. If a return is available from the first positive delay to that same positive-delay vertex, §2 still applies. In both cases the rational linear law is tested as in §3. A return to some later tail vertex alone is insufficient. In the reduction the tail can loop forever after two steps. One can even offer an extra terminal probe at every delay after every first name, always independent and uniform. Add a single independent color at preparation for that terminal-only probe. Older scripts persist on restriction, so hardness is unchanged.

**A shared legal path in the prelude.** Suppose every deterministic prefix ending at a vertex admits the same directed path back to the root, with all launch laws unchanged after root loops. In a finite device the loop permutations form a group by taking positive powers. Averaging the preparation over those loops preserves every launch cylinder by linearity. Push this law along any two paths to the same vertex, then along the common legal return. Both results equal the averaged root law. Injectivity of that return on measures proves equality already at the vertex. This is the mechanism of observer-composition 02. A formal inverse of a command does not give the required legal loop.

**Averaging after release can fail.** A fair alternating bit is read, undone and read again at each delay. Agreement is certain at even delays and impossible at odd ones. Averaging its post-read conditional law over the two physical phases would predict $1/2$ throughout. The wait changing the parity is no public loop preserving those demands. Even when an averaging argument is available, averages chosen separately for different observations must still arise on the same prepared points.

The root-only rise of A4 has no legal prelude return with the root's obligations. The post-delay tail also cannot return to its one-step comparison. This proof leaves open a fully recurrent prelude with an exceptional positive post-delay, unrestricted private plans and unbounded delays. Finite stochastic launch trees in that setting are already covered by the observer theorem.

<!-- page -->

## 8 · A bounded private plan test

**Theorem 06.4.** For a strongly connected deterministic prelude with vertex-indexed launch laws, allow a first read and true undo followed by a finite public graph of silent waits and terminal read menus. Give a cap $K$ on the number of distinct deterministic suffixes across all reached post-undo pairs (public vertex, physical point), including all waiting descendants. Count the public vertex in the suffix. A suffix specifies every enabled terminal answer and every wait continuation. Under rational finite public cylinder targets, existence with that cap is decidable.

Enumerate directed catalogs of at most $K$ nodes labeled by post vertex, answers and one child per enabled wait. Each represents its infinite unfolding. Check vertex consistency. At each physical type store the prelude membership set, full local letter outputs, and a set of required catalog nodes. For every enabled launch at a member vertex store its first answer and the selected post node for that answer. Impose its obligation **at this same point** by true undo. Check every local output conflict. Send each post obligation forward along its wait to the indicated child. For a prelude edge require membership of its source iff membership of its target at the destination type. Inverse letters also test reversed edges. This is the observer transport construction with finite catalogs replacing the bounded launch trees.

For each letter require nonnegative edge counts between allowed types with both margins equal to the same type counts. Inverses transpose counts. Normalize root membership to mass one. For each launch cylinder sum counts at its vertex whose answer and plan follow it. Equate this to the required probability. There are finitely many different rows by the product of the guard and the catalog, carrying the current node or failure for each original choice. Include forbidden outcomes. For rational linear targets the same equations reduce by span closure on the direct sum.

**Necessity.** Actual reached suffixes form a catalog by determinism. Loop averaging as in §7 introduces only previously legal launches. Sort distinct positive pushed masses over all vertices and points. At each threshold copy the entire device with weight the increment from the preceding threshold, starting at zero. Membership means the pushed mass is at least the threshold. This gives the required equivalences. Carry along every reached obligation on its copy. Telescoping recovers all cylinder weights. This is why empty prelude memberships must remain available.

<!-- page -->

## 9 · Finite execution and what the cap means

**Sufficiency of 06.4.** Before normalization and cylinder equations the nonnegative transport cone has entries $0,\pm1$ in its homogeneous equations. For $p$ scalar variables, a support-minimal nonzero ray is generated by integer minors bounded by $p!$. Indeed a second kernel direction would allow shrinking support, and a one-dimensional kernel admits the cofactor formula. Subtract each ray to a disappearing coordinate. At most $p$ rays suffice.

Build a separate population from the integer counts on each ray. Match its copies for each letter according to the edge counts. Use reversed matchings for inverse pairs and pair off-diagonal copies for involutions, fixing the diagonal. Weight each root member by its ray coefficient. The equivalences push precisely those weights onto members at each prelude vertex. Forward propagation of the catalog proves the required answers at every finite depth. All obligated suffixes are unfoldings of the chosen nodes, so the cap survives. At most $p^2p!$ points suffice for this catalog. Taking a maximum over catalogs makes the bound effective. Decomposing before the probability rows keeps arbitrary preparation weights available.

**A second sufficient cap.** Even with a transient entrance, suppose a launch at the root, on every outcome, exposes every probe name at every later delay, with waits unbounded. If at most $K$ deterministic post suffixes occur including all wait descendants, every prepared point's infinite word of complete answer vectors has at most $K$ distinct shifts. Two of the first $K+1$ shifts agree. The physical word was periodic from zero, so the difference is a period from zero. The least common multiple through $K$ suffices for the whole mixture. Check the cap also on candidate tables by enumerating subsets of the finite columns and counting their distinct reachable suffixes by ordinary finite-state equivalence.

A cap on distinct *public conditional distributions* is much weaker. The negative instances themselves have finite public graphs and an effectively bounded number of such rows for each input. They need no additional public memory to specify the challenge. Replacing the private catalog by these distributions would permit inconsistent answers on overlapping histories.

<!-- page -->

## 10 · Products of compatible plans

**Theorem 06.5.** Fix a finite list of latent laws, each carried by compatible deterministic plans on the stated interface. For a single table let $f_h(l)$ be the probability of an entire legal cylinder given latent value $l$. If tables are identically distributed and independent conditional on one shared $l$, with free independent table addresses, put

$$V_0=\langle 1\rangle,\qquad V_{d+1}=V_d+\sum_h f_h V_d$$

using pointwise products. Two mixing laws agree on all experiments on at most $d$ tables iff their difference annihilates $V_d$. This counts tables. A budget of individual calls requires restricting each product by the sum of its within-table call lengths.

For a fixed adaptive leaf, its requests and results are determined. Group the tests by table, preserving order. The leaf likelihood factors exactly as the product of the grouped likelihoods, times any known policy factors. Conversely independent scripts on separate tables produce each product. Linear span now proves both directions. This assumes each interleaving projects to legal local histories with no interaction or common state updates beyond the fixed latent variable. A retained point used twice inside one table contributes one joint likelihood. Its two factors cannot generally be separated.

If there are $s$ different latent response rows, the increasing sequence stabilizes by degree $s-1$. Equality of successive spaces gives closure under each generator. Alternatively isolate any one row by multiplying, for each other row, an affine normalization of a separating coordinate. This constructs its indicator. The degree bound is sharp for $s$ distinct Bernoulli parameters with one draw per table, by the Vandermonde ranks. A nonzero annihilator of a proper span has zero total mass and splits into two indistinguishable probability laws.

This is a statement about response laws. Operational consistency still requires a common physical assignment for every shared point within each plan. Also, a product representation for arbitrary batches does not furnish a finite closed device supplying infinitely many fresh samples. For fixed batch size the entire batch can be sampled in the initial preparation.

<!-- page -->

## 11 · The last independent coordinate

[Observer-composition 04](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bfbe412e398fa48826a77db516bc1d669752fdf8/new/observer-composition/REPORT-04.md) supplies twelve conditional laws. Each corresponds to a labeled pentagon on five vertices. Choose an edge of the complete graph uniformly. If it belongs to the pentagon, its endpoints are positive and the other three signs negative. Otherwise reverse the signs.

![The first six rows have Gram matrix 12I minus twice the all-ones matrix.](atlas/04.png)

A complete table identifies the edge and membership. Its likelihoods span one and the ten membership signs. Exact elimination gives dimensions $1,6,11,12$. The two equal-weight six-design families agree to degree two. At degree three use the edges $01,12,23$. Their membership-sign product has mean $\pm2/3$. For each edge the complementary triple of positions has mean product $-2/5$ times its membership sign. Hence the nine-call statistic has mean $(1-2\alpha)16/375$ at first-family mass $\alpha$.

The [independent reconstruction](data/designs.json) counts all 512 leaves of this schedule. Its TV distance is $16/375$. Every leaf through eight calls involves at most two tables with three or more calls. Smaller groups are design independent, so the families agree. A fresh forgotten turn for each table instead makes the product mean zero. Identifying the twelve-design model from weaker exchangeability data uses the separate hypothesis in the next section.

<!-- page -->

## 12 · Finite exchangeability can fail in one step

[Observer-composition 05](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bfbe412e398fa48826a77db516bc1d669752fdf8/new/observer-composition/REPORT-05.md) derives the twelve-law representation from consistency at all batch sizes, exchangeability and its specified pair and triple data. Its limit uses empirical frequencies, with the common mixture obtained along a subsequence. No finite exchangeability assumption alone gives that conclusion.

For any $N\ge10$, first choose a shared design and independent tables given it. Condition the batch on either product of the $N$ signs at address zero. Given the design and any proper subset of **whole tables**, at least one unused fair sign makes that product fair. Either conditioning therefore preserves every proper marginal exactly. Full-batch TV is one.

![The two choices can agree beyond any proposed fixed table budget.](atlas/05.png)

**Corollary 06.6.** Neither law even has an exchangeable extension to $N+1$ tables. Every leave-one-out product would have to equal the prescribed sign almost surely. Dividing any two such products forces the two omitted signs equal, contradicting their independent fair pair law. Quantitatively, in any exchangeable extension with those pair moments, the absolute mean of a leave-one-out product is at most $1/\sqrt{N+1}$. Average over omissions to obtain the full product times the mean sign and apply Cauchy–Schwarz. This is a test of the sharing hypothesis, independent of the clock obstruction.

<!-- page -->

## 13 · Adversarial audit of Report 05

**Quantifiers retained.** The [original reduction](../05/BARRIER.md) uses two silent directions $W,Q$, genuine probe inverses, and finite exact rational guarded targets. A fixed interpreter allows fixed guard, alphabet and bounded response rank while initial pin probabilities vary. The blank-program variant permits growing instructions. For the single wait I use the latter quantifiers. I make no fixed-name hardness claim for it.

**Returns and collisions.** At an old time position $W^i$, a $Q$ cycle returns under the auxiliary menu. The initial position can also return under a later time menu. One point must carry all those assignments. The pinned compiler appends the root layer to time and time to auxiliary with stable base names. [Python](audit.py) reconstructs the exact archived files in scratch. [Rust](checks/independent.rs) reconstructs reachable overlays separately, checks partition bitsets, permutation destinations, the six relabellings and every comparison. The 461,912 original location tests become **576,121** when repeated by legal overlay. All 24 overlays on 18 locations pass. Shifting just the second palette violates 14,475 same-point equality checks. The corrected publication is the baseline, as its [ledger](../05/LEDGER.md) records.

**Fractional zero branches.** For $x=2^{-n}$ choose $z=x^2/2$. At all coarser dyadic tangents the residual score $(x-s)^2-z(1-s)^2$ is nonnegative because $s\ge2x$. At $s=x$ it is strictly negative. The scalar tests through $n=32$ illustrate why fixing a tangent depth is unsound. They make no claim that a spurious full program always reaches that depth.

**Support.** For Report 05 the unit is pinned, so infinitely many distinct elapsed masses exclude even finite seed support on infinite physical space. A4 in the new proof instead needs finite physical recurrence to establish positivity. A nonreturning infinite shift can have one rise and no drop. Transferring the older stronger quantifier would be unjustified. Neither proof grants inverse access to the silent waits, assumes commutation of distinct directions, or supplies a fundamental transition law.

<!-- page -->

## 14 · What has been checked

[Lean](proof/OneWait.lean) imports the original rational arithmetic and checks masked rows, flag positivity, code descent, padded return, exclusion of fractional routing, deterministic trace induction for increment, test, jump and halt, and a halt strictly before a positive period. It also checks the positive-delay lift and binary identities. The stronger [flow proof](proof/Flow.lean) derives the actual register updates from the gated equations for arbitrary initial counters. It requires incoming domination, unit bounds, the pure-source outgoing rules, tangent checks, initialization and return of the elapsed coordinate. A5 supplies these hypotheses. Rational formalization suffices for a finite witness because at a fixed period the linear system has rational coefficients. The written proof also applies directly to real weights.

There are 7 imported and 20 new theorem dependency checks. The 21 generated native examples check finite identities. Raw native certification exits 2 on the missing historical StandardComplexity module. The replay preserves the raw exports, removes that one unused import and checks the remainder in Lean. The reduction from halting, compiler correctness, transports, and the general cutoff theorems are mathematical proofs with exact controls. This is a partial formalization.

**Reproduce the result.** [The replay guide](README.md) describes the portable inputs. The [offline instrument](atlas/index.html) contains all five new experiments and twelve earlier controls. Forward and backward displays use the plotted law. Time and bin together locate the projected state. A diagnostic bit can be private. For its sign $X$, record $R$ and preparation, the plotted coordinates are $d=|E X|$, $U=E\operatorname{Var}(X\mid R)$, and $d^2+U$. The rotated plot uses only this signed compression identity. Neither the adjoint nor rotating the view is a legal action.

**Remaining test.** With a recurrent first prelude, loop averaging makes the comparison data stationary over its return class. With unrestricted suffix plans, exceptional local comparisons still have to coexist with all-offset equations on a single periodic support. The natural next target is an effective stationarity argument or a stationary reduction for that subclass. The present lower bound spends its transient entrance exactly where that argument would need a common legal return.
