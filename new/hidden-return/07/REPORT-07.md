# Obelisk 07 · Can every finite test pass?

**Hidden return · Seventh report**\
[Interactive atlas](atlas/index.html) · [Exact construction](RECURRENCE.md) · [Evidence](LEDGER.md)

**Yes.** Require the same legal entrance at every step, one silent permutation, a read, its physical undo, any further wait and a final read. Both answers can be fair bits. With five fixed probe names, every finite horizon can have a finite exact device although no finite device works forever. Every date has the full initial menu. Even the public entrance has period one.

The failure occurs at the first positive delay. With seven names only two copy probabilities need change together to reach finite devices of unbounded cost. The limit violates a recurrence on an *unrequested* product. The exact data are rational throughout.

![A hidden correlation and the arithmetic obstruction to a return.](atlas/01.png)

**What this settles.** The five-name proof is in A7–A8. A transient root is dispensable for failure of finite truncation and for failure of any bound based only on guard, alphabet and response rank. Sections 2–4 give a necessary and sufficient transport criterion and a computable distance to the closure. Section 6 solves the two-name constant-tail case. Undecidability for a fully recurrent entrance with the numerical data included remains open here. Report 06 proves it with a transient.

<!-- page -->

## 1 · What can carry a distinction?

In each run draw one persistent physical point from a fixed distribution. The point includes any private memory. Each supplied command has a deterministic output on its pre-action point and applies a fixed permutation. The only freely iterable silent command is $W$. Use the scripts and their prefixes

$$W^i R_a\,\bar R_a W^j R_b,\qquad i,j\ge0.$$

The compulsory silent command $\bar R_a$ restores that very point. It is available only in its declared slot. A missing request is a promise. Observable refusal would add a response. There is no input for elapsed time, supplier, earlier transcript or another party's choice. A selected name is available at use. The legal menu limits the experiments. It gives the device no phase label.

Write $f_a$ for the output of $R_a$. Thus a pair cell has probability

$$E\big[1_{f_a(W^i x)=u}\,1_{f_b(W^{i+j}x)=v}\big].$$

Use all prescribed cells, including zeros, and the first margins. A second request can depend on the first answer. Unnormalized cells suffice even at zero prefixes. Adaptive policies combine these cylinders with their own branch probabilities. A fixed script with fair margins can have strongly biased conditional answers. The proof never multiplies two marginals to obtain a joint law.

Physical undo is the reason for the shared argument. Conditioning updates a law. An adjoint depends on chosen weights. An algebraic inverse helps prove equalities. None supplies a legal return command. For instance a uniformly prepared sign can stay fixed under an identity probe and its undo. Substituting a flip in the undo slot preserves both margins and reverses certain same-name agreement. This violates the specified inverse.

**Scope.** All claims about realization here concern this finite classical interface. They give no physical law of motion, choice rule or implementation theorem for an unspecified native substrate.

<!-- page -->

## 2 · Saturating a recurrent entrance

Let the public first-date guard and target repeat from zero with period $A$. Let the post-undo guard and target repeat from delay two with period $D$. Delays zero and one can be exceptional. The only prelude is the unary wait. Take a common multiple $L$ of $A,D$ and group dates into blocks of $L$. One block contains a complete response for each phase and name, including private responses wherever there is no requirement. These are potential answers at the *same point* under alternative commands.

**Saturation lemma.** A tail request at phases $s,t$ with $t-s$ in its delay residue applies between *any two blocks*, including the same block, in either temporal order with the named roles fixed. In a finite device of wait order $P$, add sufficiently many multiples of $LP$ to the second date. This gives a legal delay at least two, unchanged phases and the identical physical endpoint. Every phase pair matching the residues is reached this way. No negative wait has been executed. A contradiction with an early row rejects immediately.

Average the preparation over the orbit of $W^L$. All required cells survive because the first entrance is recurrent and the delay is unchanged. This gives stationarity under block shift, without increasing physical size. Initial support can increase. The early tests now occupy one block or two neighbors. A tail row couples arbitrary blocks.

**Effective preliminary check.** For rational linear cylinders with only the domains known periodic, zero-extend each row using its guard. It has form $uU^i C V^jv$ of bounded dimension $d$, also allowing first-only rows. Finite feasibility forces pure periodicity on each stated range. Each unary slice there has minimal annihilator dividing a characteristic polynomial and some $X^P-1$. Each cyclotomic order $q$ has $\varphi(q)\le d$, hence $q\le 2d^2$ by the prime product formula. Enlarge the periods by the lcm through $2d^2$. Test the two shift identities by span closure as in [06 §3](../06/REPORT-06.md). Failure excludes finite devices. This step needs no bound on their order.

<!-- page -->

## 3 · A finite certificate at an unknown depth

**Theorem 07.2.** Finite realization holds iff for some $n\ge2$ a probability law on words of $n$ complete blocks has the following three properties. Use its positive support throughout.

1. Every first, local and adjacent cylinder fitting in the word has its target value. Each saturated tail cell has its prescribed mass on **every ordered block pair**, including equality.
2. The entire distributions of the prefix and suffix of length $n-1$ agree.
3. For each individual response indicator $b$ (phase, name, answer), write $b_j$ for its value on block $j$. As functions on the supported words,

$$b_{n-1}\in\operatorname{span}\{1,b_0,\ldots,b_{n-2}\}.$$

Call the last condition flatness. These ranks concern an actual plan law. The rank of the supplied cylinder array alone cannot certify it. At fixed $n$, enumerate supports, check column ranks over the rationals, then maximize the common lower bound on all chosen masses by linear programming. A positive optimum suffices. Rational input admits rational witnesses. [The solver](transport.py) also gives a finite branching alternative for fair signs. Try any feasible vertex. If its positive support fails flatness, every larger support containing it fails the same relation by restriction. Branch by excluding each of those words in turn. The same pruning applies to an exceeded support budget. At unknown depth this is a search for positive certificates.

**Necessity.** Use the stationary preparation in §2. On $N$ physical points each span starting from $1$ has dimension at most $N$. Once a new shift of an indicator is dependent, composition with $W^L$ keeps the span invariant. All the individual columns have therefore stopped gaining dimension at $n=N+1$ at the latest. Taking the actual window law gives the certificate.

**Why separate the names?** Cycle through the signed pairs $(+,-),(-,-),(-,+)$ uniformly. Including the constant, the pooled rank at one and two dates is three. Either individual sign still gains rank at date two. A predictor using the other name need not propagate a correlation required only against this one. The [transport check](transport.py) rejects this early certificate and accepts the next window. The example concerns the rank test alone.

<!-- page -->

## 4 · From balanced words to a physical wait

**Sufficiency.** On two supported words with equal prefix, flatness gives equality of every last answer. Thus each prefix has one successor, its suffix. Balance gives every positive prefix an incoming edge. A surjective self-map on a finite set is a permutation $T$. Each arrow transports exactly its source mass. This argument requires agreement on whole words. Pairwise couplings chosen separately could give incompatible successor choices.

Use a point $(p,s)$ consisting of a supported prefix and a phase $0\le s<L$. Start at phase zero with the prefix law. Increment the phase, applying $T$ at wrap. Read the indicated answer in the first block of $p$. Choose identity probes and their actual identity undos. This wait is a permutation and generates the certified window law, by overlap. The phase is charged to the point.

For a tail product fix the first indicator $a$ and the particular second indicator $b$. Write $b_j=b\circ T^j$. The flat relation has form

$$b_{n-1}=\alpha+\sum_{j=0}^{n-2}\lambda_j b_j.$$

The same relation holds at every translate. The known products $E[a b_j]$ for $0\le j<n$ all equal the requested $q$. Hence $q=\alpha E[a]+q\sum\lambda_j$. Induction gives $E[a b_j]=q$ forever. Periodicity gives all signed offsets as well. No unrequested cross product entered the induction. This proves the theorem.

**Costs.** With $h$ supported prefixes the construction uses $Lh$ points. For binary indicators of combined rank $r$ including one, $h\le2^{r-1}$ because a basis of actual columns including one determines each prefix. At $L=1$ the minimum $h$ is exactly the minimum physical size. A device of size $N$ gives at most $N$ such prefixes at $n=N+1$, so this also decides a specified physical budget. It does not minimize the pre-averaging seed count. No bound on private suffix plans is assumed.

<!-- page -->

## 5 · Distance to the finite devices

**Theorem 07.3.** Fix the periodic menu and take as coordinates its numerical cylinder cells, one per public residue and request. Let $R$ be the finite-device vectors in this real space. Let $O_n$ impose 07.2 without flatness. These are nested compact polytopes by projection. Then in maximum norm

$$R\subseteq O_n,\qquad \sup_{x\in O_n}\operatorname{dist}(x,R)\le1/n,
\qquad \overline R=\bigcap_{n\ge2}O_n.$$

**Proof.** Take an $n$-block law for $x$. Repeat each word cyclically and choose the starting block uniformly. Every local and saturated cell survives because every ordered pair, including a pair across the join, was checked. A one-step test crossing blocks can encounter one uncontrolled join among $n$. Each such cell changes by at most $1/n$. To enforce repetition in the first date with period $A$, additionally average initial shifts by $0,A,\ldots,L-A$. This preserves the bound and all exact rows. The resulting law has the required periodic structure. Conversely use §2 and project. This also proves the distance estimate for any target by minimizing its distance to $O_n$ and adding at most $1/n$. For fixed menu, preserving the cyclic orbit statistics takes only $O(n)$ orbits by affine dependence, counting every start phase and all $n$ block offsets. Each costs $Ln$ points.

The estimate concerns the full coordinates. An externally imposed affine slice, for example fixed one-step zeros, need not survive closing the join. The bound allows those cells to change. A positive distance gives a finite separating LP. Every point of the relative interior of the closure is feasible. Indeed $R$ is convex by disjoint union. Approximate the vertices of a small enclosing simplex in its affine hull by points of $R$ and retain containment. Dimension zero is immediate. Thus any missing point lies on the relative boundary.

The appendix exhibits a rational missing point. A stationary window for each $n$ follows also by averaging longer open windows and passing to a limit. Balanced transport without flatness is insufficient.

<!-- page -->

## 6 · Two probe names admit a cutoff

**Theorem 07.4.** Take one entrance vertex, fair binary probes, full pair requests, and a constant tail from delay two. With at most two names finite feasibility is decidable. Saturate first. A self-tail forces equality at all lags by the same-point test. Impose it by forcing that sign to stay across one step. If no cross-tail occurs, use a balanced adjacent law on the at most four simultaneous letters with all remaining local and step constraints. Decompose its circulation into simple directed cycles by repeatedly subtracting the minimum on a positive cycle. Each cycle has length at most four. Store its phases with uniform initial position. Even assigning a separate cycle for each subtraction takes at most 64 points.

With a cross-tail, both orientations at all lags must have the same correlation $k$. Reject any inconsistency. Let $a,b$ be the required chances that $X,Y$ stay across one step, choosing one if free. Then the exact criterion is

$$|k|\le\min(a,b).$$

Indeed $E[(X_0+X_1)Y_0/2]=k$, with absolute value at most $a$, and likewise for $b$. Lock mass $|k|$ on two fixed fair sign pairs of product $\operatorname{sign}(k)$. On the remaining interval $[|k|,1]$ take independent fair starting signs. Keep $X$ fixed below cut $a$, toggling otherwise, and use cut $b$ for $Y$. Only the lengths between cuts are used. This stationary construction needs at most 14 points. These tests are already complete in a balanced two-date window. The claim excludes answer-selective partial cells.

![An exact feasibility region and the separate effect of a growing public period.](atlas/04.png)

<!-- page -->

## 7 · Fixed names, growing guards

With one sign and period $m=2^d$, require correlation one at multiples of $m$ and zero otherwise, at every start. On the initial preparation the constant and the first $m$ signs are orthonormal. Both support and physical size are at least $m+1$. The single-indicator rank in §3 first stops growing at $m+1$ dates.

At most $4m$ points suffice. From the two words $(1),(1)$ recursively form $(A B,A(-B))$ by concatenation. In polynomial form the sum of squared magnitudes on the unit circle doubles, by the parallelogram identity with second term $z^{|A|}B(z)$. Thus all nonzero aperiodic autocorrelation coefficients sum to zero across the two words. Folding modulo $m$ gives the cyclic version. Mix both words, both global signs and all starting positions uniformly. This example varies the public guard, unlike A1.

**Proposition 07.5.** With an arbitrary finite initial transient, even a fixed finite number of probe names, a fixed probability palette and two fair bits suffice for the undecidability of [06 A1–A7](../06/ONE-WAIT.md).

Fix one universal counter interpreter with a unary input register. The stack simulation in 06 A5 applied to a universal machine with unary input gives such a fixed program. Use a fresh entry at date zero, blank counters and one jump to a loader. At dates $1,\ldots,n$ require its increment self-loop to have unit logical mass. At date $n+1$ require its exit edge to the interpreter to have unit mass. These are two reusable sets of extra equality tests of 06 A2, with private helpers for each set. Only their legal dates vary. The exit copies the register. No ordinary edge of the interpreter enters the loader or fresh entry. Reset on halt as before.

Through first halt the selected source and edge are pure, first by these pins and then by the original tangent proof. The elapsed register still forces halt. Conversely repeat the whole halting run including loading. The later loader visits may choose the same edges. Additional tests are required only at the specified early dates. All coefficients, names and the binary compiler are fixed. The growing unary prefix is effective and unbounded. This does not give hardness with a bounded transient.

<!-- page -->

## 8 · Removing one use of the transient root

**Proposition 07.6.** Even with a single recurrent entrance one can enforce a private event of strictly positive, unspecified mass in every finite device, while permitting disjoint equal rows on *every sufficiently long period*. Thus the small positive unit in 06 A4 can be obtained without a special first date.

Implement A1's seven signs as private Boolean colors using the constant ternary palette of 06 A2. For each local or all-delay product $g$, prescribe the symmetrized ternary law of agreement $(1+g)/2$. The equations depend only on agreement. Copy the next $A,B$ to helpers by one-step equality. Replace the two copy-error probabilities with just the pointwise implication

$$B_i\ne A_{i+1}\quad\text{or}\quad C_i\ne B_{i+1}
\quad\Longrightarrow\quad M_i.$$

Use Boolean clauses and the unconditional mass-equality construction of 06 A2 to require equal masses of successive $M$ events. A solution with zero mass would obey A2 of this report and is impossible. Conversely close the A3 window of any length $P\ge4$ at a uniform phase. Set $M_i$ exactly when the current phase is last. The only possible failures occur there. These events partition the points as $i$ ranges modulo $P$. Their masses are $1/P$, small enough for all equality fillers. Relabel the palette uniformly once. The fair triple compiler of 06 §6 applies to any of these symmetrized ternary cells $p$, using binary correlation $4p-1/3$. This costs a fixed menu and a finite probability list. No phase is exposed.

The witness can carry independent additional grid coordinates within each row, just as in 06 A3. This removes the **positivity** use of the root. The other use is synchronization of a pure entry across the computation. Averaging over prelude shifts makes all one-date control masses stationary. A prescription for pure entry at every date would block even a single compulsory departure. Conditioning on $M_i$ gives a start, but then a check at computation time $j$ and auxiliary depth $k$ needs a new justification for its joint masses. Two released cells alone do not supply a triple. I have no proof that synchronization can be compiled in general.

<!-- page -->

## 9 · Forgetting a present port

I use [answer 7413](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4d08ea2506816c232b3804ca09a6a540cd9decef/1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md#L1908) as the sovereign Markovian question. Its configuration consists of the private states, unrecoverable current wiring and operative junction state. No speaker label, unseen scheduler, external record or common time is available here. A port specifies a present identification and which operations can act at it. A legal command can distinguish two situations only if it is actually different at use.

For a supplied stochastic law $K_e(z,o,z')$ and displayed configuration $\pi z$, a Markov law on the display reproduces **every** initial point and every observed successor exactly iff

$$\sum_{\pi z'=d}K_e(z,o,z')$$

is constant on each fibre for every $e,o,d$ where requested. On a promised partial domain compare only defined rows. If availability is itself observable require equal availability too. Point preparations give necessity and conditional averaging gives sufficiency at every subsequent history. A fixed preparation or terminal tests alone can permit more merging. Without a supplied law this criterion makes no probability assignment.

**What is missing?** For fixed tests, assign a column per joint configuration with every legal answer probability including its context. For a common domain, signed changes of law invisible to a display matrix $P$ lie in $\ker P$. The exact lost response directions are $F(\ker P)$, with $F$ the joint test matrix. Rank is the sharp number of additional linear readings on a full simplex by factorization and small signed perturbations at its interior. Restrict to admissible differences on a specified affine family with relative interior. A kernel calculation gives no permutation.

For two fair ends, $Y=X$ and $Y=-X$ have identical separate laws. The missing product can vary throughout $[-1,1]$. A legal first read of $X$, real undo and read of $Y$ recover the product on each run. For these two candidate wirings this distinguishes one binary choice perfectly. Separate runs lack this joint cell. If both complete sharp end values are already present, their parity is a function of them and costs no extra register.

<!-- page -->

## 10 · Actual undo and the price of a name

**Theorem 07.7.** On a finite list of sharp configurations with promised partial arrows, specify which points must be identified, present command names after any renaming, and required output labels at sources. Test existence of a deterministic permutation implementation factoring through the identification, allowing further merges.

Orient all designated inverse arrows as reversed arrows of their forward generator, retaining the original output tests at their original sources. For self-inverse generators include both orientations. Starting with the required equivalences, repeatedly equate targets of equal sources and sources of equal targets under the same generator. Reject exactly when an output test of the same present name conflicts inside a class, including any required distinct tags or refusal labels. For an exact prescribed quotient require its equivalence already closed.

Indeed functionhood and injectivity force every merge. At termination each class relation is a partial injection. Match unused sources and targets arbitrarily. For a self-inverse generator extend the symmetric partial map by fixed points. Define each required output on its class. This realizes every path by induction. Reverse reasoning uses injectivity even for a forward-only permutation. It grants no additional legal tests. The theorem assumes independent generators except for the specified inverse equations.

![The same code recovery under three partitions of the current commands.](atlas/05.png)

Take distinct readable upstream codes $U_i$ and endpoints with a common different stage tag. Command $g(i)$ launches code $i$, and its named undo must restore it. With $n$ codes the sharp total is $n+\max_c|g^{-1}(c)|$ over command fibres. Each fibre needs separate endpoints. Reuse the same endpoint slots between fibres and implement each command by disjoint swaps. A terminal forward display alone can merge all endpoints. Retaining a common invertible launch still requires distinct images. Hiding a name while demanding different outputs at one identical point instead makes execution impossible.

<!-- page -->

## 11 · Which results transfer?

[Integration 06 §5](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ef1402f45a116c960ba42bbe35e7c62300e22e96/new/integration/report-06/05-descent.md) obtains a common, possibly nonorthogonal basis under distributivity. Every selected coordinate carries *all* its obligations. A nonzero determinant supplies a matching for each independent action. For paired inverse obligations intersect the forward allowed edges with the transpose of the backward allowed edges **before** testing Hall's inequalities. For fixed slots and a distinct inverse name this is necessary and sufficient by choosing a perfect matching and its inverse. A determinant proof for separate matrices need not provide this common matching. Nor do compatible support labels supply shared probabilities.

The obstruction in A1 is entirely classical. Every finite comparison window has a common positive table on ordinary atoms. Its supports belong to a Boolean algebra. Even so, there is no finite balanced periodic extension for all the prescribed probabilities. The missing test is exactly the propagation in §§3–4.

[Integration §4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ef1402f45a116c960ba42bbe35e7c62300e22e96/new/integration/report-06/04-nesting.md) uses the identical legal child word on two complementary obligations, with a shared terminal decoder and specified returns. For its nested banks mixed memory has $\log_2 D=\Theta_{k,\varepsilon}(T^{(k-1)/k})$ at fixed $0<\varepsilon<\gamma/2$, with linear exact bits on the original pure targets. The comparable step here is retaining the common suffix and identifying the current command. Those rates concern a different stopping and error contract. No such exponent follows for our exact two-release problem.

[Observer 06 §§4–7](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4d08ea2506816c232b3804ca09a6a540cd9decef/new/observer-composition/REPORT-06.md) recovers positive parents under its specified fusion. In the three-spoke example $a+c$ and $b$ have identical internal answers $(1,0,1)$ but different contact with the centre. The fourth spoke distinguishes them if supplied. The same distinction governs a promised port. [Meeting §24](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c3305f4c8204fd5371cc0acda82066081323891c/obl-20261223/DERIVATION.md) treats present joint incidence. I use that reading of the question without assuming an extra telemetry channel.

<!-- page -->

## 12 · Audit and use

The [replay](replay.sh) rebuilds Report 06's devices in scratch and compares the archived hashes. Its negative direction needs an arbitrary finite preparation, actual inverse cancellation, all ordered offsets and positive physical recurrence. Masks may overlap. The disjoint calendar and spare independent signs enter only the constructive direction. Elapsed event weights force $T+2$ distinct positive seeds by the strict finite-tail inequality through first halt. No fixed lower bound on the private unit enters. Restricting the computation to a long finite prefix loses the return contradiction.

[Audit.lean](proof/Audit.lean) checks the positive unit from one atom, filler capacity, conditional equalization, padding at every depth, and the passage from physical recurrence to the normalized forced-halt theorem. [Recurrent.lean](proof/Recurrent.lean) checks the signed row sum, denominator obstruction, inverse separation and linear shift propagation. [Transport.lean](proof/Transport.lean) derives unique predecessors from positive balanced masses. These are proof components. The universal-machine compiler, window theorem and general reduction remain written proofs. The historical native certifier still exits 2 on its unavailable StandardComplexity import. The raw evidence is preserved. Lean checks all 18 new generated claims after removing just that unused import.

![The exact closing cost and a lower bound on initial support.](atlas/03.png)

In the [offline atlas](atlas/index.html) start with the recurrent test. Compare the five-phase return to the open word. Inspect its seam, then vary the two-probe bound and the number of available return commands. The posterior plots specify their diagnostic event. Reading a conditional plot supplies no feedback. No three-dimensional embedding of the new hidden correlation is assumed.

**Next question.** Can a uniform procedure decide flat extension at a rational boundary point? The following appendix gives a family where arithmetic settles it.
