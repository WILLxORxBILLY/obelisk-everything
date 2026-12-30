# 01 · What survives a return?

[Study index](README.md) · [Five plates](atlas/Atlas-01.pdf) · [Exact recovery and stability proofs](CYCLES.md) · [Source ledger](LEDGER.md)

**Result.** The same display can support one, two, three or four distinct continuation classes on four histories. The answer depends on what can still be done. A last-stop histogram that answers every ordinary replay can be insufficient even when supplemented by the exact histogram of the past. The missing quantity for two bits is one signed association. It controls both backward conditioning and the response to a legal intervention. The variance coordinates determine its magnitude but can lose its sign.

For larger alphabets the obstruction is a cycle space. With both margins given, split each stop according to the past labels tested by the receiver. A forest is necessary and sufficient for identification of the entire joint table. The [companion proof](CYCLES.md) gives the exact linear repair dimension, the sharp amplification of errors, the optimal gate count for two possible pasts per stop and the distinct price of observing individual sites. These claims concern this declared interface. They do not posit a universal Markov dynamics or a physical meaning for the chart.

## 1 · The smallest collision

Use two comparing ports $a,b$ with $B(a,b)=1$, both self-silent. The target is initially $b$. A supplied binary stop $K$ chooses $T_{Ka}$, where $T_v(x)=x+B(v,x)v$ over the binary field. Read $Y=B(b,x)$. On this orbit $x=b+Ya$, so $T_{Ka}$ sends $Y$ to $Y\oplus K$. This realizes the one-site prefix reuse exactly. The null actor is admitted. The same effect can be implemented by **other** with an available bit. [Return.obl](native/Return.obl) evaluates the turns and compares their outputs with the bit implementation.

| K | Supplied weight | Start | Write | Return | Reuse |
|---|---:|---:|---:|---:|---:|
| 0 | 2 | 0 | 0 | 0 | 0 |
| 1 | 1 | 0 | 1 | 0 | 1 |

At return even the target profile is identical. The actually retained mode is $K$, equivalently the first reading. The controller can replay this mode. An analyst told only that the site returned sees both alternatives and assigns probability $1/3$ to the second. No particular run stores one third. Seeing replay 1 later gives conditional probability one to the second history. A fresh draw with that same marginal instead leaves the earlier probability at $1/3$.

**Minimality and sharpness.** Two distinguishable histories, two possible outputs and two values of the hidden mode are necessary by collision. Under a common start, equal-length one-site XOR traces, nonidentical visible excursions and a return on every history, one move can only be zero. The first pair is 00 and 11, with one more step to distinguish. This counts the silent move and allows one constant path. Requiring both paths to leave, or allowing a preloaded silent register without a visible excursion, changes the minimum. There is no claim of smallest physical device. The [exhaustive check](experiment.py) finds zero, one and four distinguishing pairs of closed words of lengths 1, 2 and 3 with different final masks.

**A compressed receiver.** The enumerator retains a list of every choice ever made. The receiver keeps only a map $(k,y)\mapsto(c,m)$ of witness count and mass. A fresh stop $j$ creates $(j,y\oplus j)$ and contributes $(c,(2-j)m)$. Reuse creates $(k,y\oplus k)$ with unchanged pair. A keep deletes failing bins. An unconditional flip toggles $y$. Contributions add. These updates commute with collapsing labelled histories because the edge menu and weights are identical within each bin. This is a specialization of Blueprint's substitution result. The two implementations agree on all four bins after each step of each length-five program over these five instructions, including empty filters. For example five fresh draws after the initial one leave 64 labelled paths and four bins. A known complete word needs just its stop bins. Counts and masses stay separate. A reachable path of zero mass can still refute Force.

![Two-level transition graph](atlas/01.png)

## 2 · Which Markov property?

**Criterion.** Fix the time or include the remaining menu in the state. At each attained history $h$, specify enabled actions, then for each enabled action $e$ supply a row of probabilities of the emitted observation and the next retained record. An unavailable row is distinct from a silent transition. The statistic $R$ admits one controlled Markov update on these histories iff enabled sets agree on its fibres and for every such $e,o,r'$ the row sums

$$\sum_{h':R(h')=r'}P(o,h'\mid h,e)$$

are constant on each fibre. This is the strong lumpability condition on the history tree. Necessity follows from using the same receiver row. For sufficiency take the common row. Induction after each observation gives the entire joint law for any policy using the declared data, including stopping. The deterministic case compares actual output and successor instead of probabilities. For unnormalized counting, apply the test to both count and mass transitions if both outputs are owed. A probability-only criterion cannot detect proportional changes of total weight.

A supplied initial law and a restricted observer require less. Average each row over the conditional mixture of hidden histories at each attainable observer past. Equality of these **averages** for all observer pasts with the same record is necessary and sufficient by the same argument on the observer tree. Omit null conditioning events, not legal histories from the support test. In the minimal example an observer who saw the write predicts 0 or 1 at return. Thus $Y$ alone fails even this law-dependent test. If the write was private, a newly arriving observer can predict one replay from the constant mixture. That one correct average does not allow replacing the hidden stop by a fresh sample on every reuse.

**Minimal classes.** At a finite horizon start with the terminal questions. Working backwards, split according to enabled actions and the joint rows on observation and next class. These classes suffice by construction. Any recursively sufficient refinement must refine them by backwards induction, since equality of rows on finer classes implies equality on their unions. For deterministic traces they coincide with equality of all legal suffix responses, by prefixing the first distinguishing letter. For probabilistic traces distinguish this recursive requirement from equality of observable word laws alone. A mixture of two different hidden successor laws can match a third law. For the weaker terminal contract the minimal labels are simply the distinct full response rows by F15. A uniform supplement to an existing record needs as many labels as the largest number of necessary subclasses within any attained fibre. The pigeonhole bound is attained by reusing labels between fibres.

For the two returned histories a hold-only menu needs no supplement. Adding reuse needs exactly one bit. With no earlier stop access this agrees with the last-stop theorem. Each allowed site $i$ reads a tail $k>i$ by disagreement with the supplied word. The total and all tails recover each bin by subtraction. Restricting sites merges adjacent lengths. A fresh independent reset before any possible probe can make all old bins irrelevant.

## 3 · A later inquiry and an action on the same preparation

Take the ordered pairs $(A,K)=00,01,10,11$. Supply one of the following tables at preparation. Every pair is legal once. Weights specify an occurrence law independently of witness count. In particular the product law is just a paired control.

| Law | Integer weights, total 12 | $P(K=1)$ | $P(A=1\mid K=1)$ | $P(Y=1)$ gated | Gated minus independent gate |
|---|---|---:|---:|---:|---:|
| Plus | 5, 1, 3, 3 | 1/3 | 3/4 | 1/4 | +1/12 |
| Product | 4, 2, 4, 2 | 1/3 | 1/2 | 1/6 | 0 |
| Minus | 3, 3, 5, 1 | 1/3 | 1/4 | 1/12 | −1/12 |

**Clock and who sees what.** Start at 0. At 1 write $A$ and keep it privately. At 2 undo. At 3 write $K$ internally. At 4 undo. At 5 the controller enacts a previously specified gate $g(A)$, reusing the last prefix if open. At 6 repeat the same controlled XOR to restore the display. The input pair is unchanged. No one uses an outcome from 5 to choose the action at 5. The intervention changes the target at 5 on a definite set of histories. A commitment to reusing without a gate and a commitment to gating may be compared on the same prepared pairs. This comparison requires the stipulated stability of preparation across operations. Without it, different populations need not be comparable.

[Bridge.obl](native/Bridge.obl) wires the controlled branch as **change** and **other**, with actual successor $Y'=Y\oplus(g(A)K)$. It checks the return, the truth table, a later inverse and several failures of coverage. The schedules, weights and which reading was retained are explicit supplies outside the evaluator. Native declarations express related profiles and readings, with no implicit clock or weight sampler.

| Future tasks at 4, with the display restored | Minimal attained classes for actual replies |
|---|---|
| Hold only | all together |
| Hold or ordinary replay | $K=0$, $K=1$ |
| Output bit for every gate on $A$ | both $K=0$ together, then 01 and 11 separately |
| Also report $A$, or report which action was selected for each gate | four singletons |

For row three, the constant gate reads $K$ and the identity gate separates the two ones. A zero stop never changes the display. For row four the identity gate's decision reveals $A$ even on a zero stop. These are minimal **reply** classes. Executing an instruction with an accountable choice may require the fourth row. Lean proves the third criterion for arbitrary attained histories. A record on the four histories can be numerically identical while a request menu changes the correct quotient.

**Two margins fail.** Write $p=P(A=1)$, $q=P(K=1)$ and $z=P(A=1,K=1)$. The joint table in that order is

$$ (1-p-q+z,\ q-z,\ p-z,\ z),\qquad
\max(0,p+q-1)\le z\le\min(p,q).$$

Every point is attainable. Thus exactly one additional scalar is necessary in the nondegenerate family and sufficient, for instance the mass of change under $g(A)=A$. If $q>0$, its ratio to the ordinary replay mass is exactly the retrospective posterior $z/q$. Conditioning on $A=1$ instead predicts replay $z/p$ for $p>0$. Enacting hold suppresses every change, enacting unconditional reuse gives $q$, and gating by $A$ gives $z$. On the plus law these last three values are 0, 1/3 and 1/4. The intervention on the whole population differs from restricting the population. The causal contrast with plain reuse is $z-q$ and never positive. The signed contrast in the last table column compares against a different control, an **independent** gate with opening probability $p$. Its value is $z-pq$.

If only one of the two equiprobable values of $A$ may be selected for opening, the optimal side for maximizing ones reverses between plus and minus. The wrong decision costs $1/6$ in probability. Any randomized rule given just the common margins has worst regret at least $1/12$ on this pair, since the two regrets sum to $1/6$. Equal mixing attains it. A single orientation bit suffices to choose optimally for this objective. It does not specify the posterior in the continuous family.

![Filtering and enactment with separate information sets](atlas/02.png)

## 4 · Forward, adjoint, inverse

Use finite positive-mass supports and row probabilities. For a supplied joint law $w_{ij}$ let $\mu,\nu$ be the margins. A forward row $F_{ij}=w_{ij}/\mu_i$ acts on distributions on the right. On test functions it acts by $f\mapsto Ff$ at the earlier time. Its adjoint between the weighted spaces is

$$R_{ji}=\frac{\mu_iF_{ij}}{\nu_j},\qquad
\langle x,Fy\rangle_\mu=\sum_{ij}w_{ij}x_i y_j=\langle Rx,y\rangle_\nu.$$

Only source-positive rows are defined. No stationarity is needed. For the plus law with rows ordered 0,1 the two kernels are

$$F=\begin{pmatrix}5/6&1/6\\1/2&1/2\end{pmatrix},\qquad
R=\begin{pmatrix}5/8&3/8\\1/4&3/4\end{pmatrix}.$$

The transpose of $F$ does not even have unit row sums. In the common binary labeling $FR$ has first row $(9/16,7/16)$ and $RF$ has first row $(17/24,7/24)$. They act on different initial spaces and differ even after identifying the labels. Adjoint order reverses on composition by the inner product identity when the middle measure agrees. Composing adjacent conditional kernels gives the actual endpoint conditional only if the intermediate averaging is valid. Conditional independence suffices. For a fair bit, a constant middle reading and the same bit later, the composed row is fair and the true endpoint is identical. Retaining the bit repairs the failure.

**Filtering and smoothing.** A nonnegative likelihood $\ell$ updates a law $\alpha$ by dividing $\alpha_i\ell_i$ by $\alpha\ell$ if positive. An earlier belief predicts $\alpha F$. A likelihood on the later reading sends back the message $F\ell$, with no normalization required. Earlier smoothing weights $\alpha$ by this message. This follows by summing $\alpha_iF_{ij}\ell_j$ along the other axis. The reverse kernel for $\alpha$ averages conditional histories and depends on that law. For a multistage history tree use the actual edges, or a sufficient state, before multiplying messages. Likelihoods on the same fixed histories commute under normalized multiplication whenever the joint evidence is possible. With an intervention $S$, conditioning before the map agrees with conditioning after it when the earlier likelihood is the pullback $\ell\circ S$, by summing over preimages. On normalized measures equality for all pointwise comparisons of weights allows a common positive factor. Keeping the *same* test usually fails. A fair bit filtered to 1 and then flipped is 0. Flipping and then filtering to 1 gives 1.

**Action.** The inverse of a retained controlled XOR is the same controlled XOR. The F18 inverse of a word uses reversed actor order. For $B(a,b)=1$, applying $T_a$ then $T_b$ to $b$ gives $a$, while the other order gives $a+b$. Thus adjacent turns need not commute. They commute for silent actors by expanding the two formulas. Knowledge of the enacted word matters. Selecting flip exactly on input 1 sends both possible bits to zero if the action log is dropped. The conditional reverse then samples a prior, without undoing the action on a particular occurrence.

A reverse conditional undoes a forward sample **with certainty about the old input** precisely when every attained output has just one positive predecessor. Indeed the diagonal of $FR$ is an average of the probabilities assigned to that predecessor. Both directions invert on support precisely for a bijection. Zero conditional prediction error alone allows the constant map on two points. Even perfect invertible prediction does not imply detailed balance, as a uniform deterministic three-cycle shows. A controlled XOR preserving both controls is invertible and preserves Shannon entropy, yet the independent-bit gate has mixed difference 1 on the square. An XOR-only circuit is affine and has mixed difference 0. Thus exactly one **change** is necessary and sufficient with those inputs and a supplied baseline. A repeated named subexpression need not be charged twice. These are logical and program costs, without an energy claim.

**Selection.** For a declared set of possible controller inputs and legal alternatives, a state-only law of the next *reported* outcome, valid under all allowed selectors, exists iff all available alternatives give the same report law on each unresolved fibre, when deterministic choices at each such input are allowed. In the pointwise formulation this is precisely constancy on the union of action rows per fibre. Necessity follows by selecting either alternative at the same input, sufficiency by mixtures. If only a particular law of hidden states is available and selection is record-only, compare its conditional averages instead. For an actual unique command under compulsory progress the legal command must be unique or an extra restriction must choose it. At $K=1$ both hold and reuse are allowed and disagree. Demanding simultaneous feedback $Y'=g(Y')K$ with old display zero gives two fixed points for identity and none for negation at $K=1$. A delay makes each supplied policy causal. It does not choose that policy.

## 5 · What the cell measures about feedback

On the actual weighted occurrences take $X=(-1)^K$, $\mu=EX$, $d=|\mu|$, $m=E[X\mid A]$, $U=E(1-m^2)$ and $V=\operatorname{Var}(m)$. Centering and orthogonality of $X-m$ to every function of $A$ give $1=d^2+U+V$. Use the entropy branch's scalar assignment $r^2=d^2+U=1-V$, $h=1-d$. Consequently $0\le d\le r\le1$ and the folded transverse radius satisfies $s^2=r^2-d^2=U$. Depth zero belongs to closure. These coordinates use the positive sign branch and the plotted meridian is arbitrary. The variance azimuth, when defined, has $\sin^2\phi=U/(1-d^2)$. No incident direction is recovered.

### Feedback magnitude and the Bayesian cycle

**Theorem 3.** For any finite past $A$ and a nonconstant binary last stop, start at $K$, sample a past given that stop, then resample a stop given the past. This is a specified inference experiment, using conditionally independent draws. Its kernel $C=RF$ on the binary stop is
$$ C=\lambda I+(1-\lambda){\bf1}\nu,\qquad
\lambda=\frac{V}{1-d^2}=\frac{1-r^2}{1-d^2}=\cos^2\phi,$$
where $\nu$ is the stop marginal row. For binary $A$ of nontrivial mass $p$ the signed feedback contrast $\Delta=z-pq$ additionally satisfies
$$4\Delta^2=p(1-p)V,\qquad
P(A=1\mid K=1)-p=\Delta/q.$$

**Proof.** $C$ preserves constants and is self-adjoint under $\nu$, since $R=F^*$. Its remaining space is spanned by $X-\mu$. Its Rayleigh quotient is the ratio of the squared norms of $F(X-\mu)=m-\mu$ and $X-\mu$. This proves the kernel formula and its composition law, with $\lambda^j$ after $j$ resamplings. For binary $A$ the two conditional chances of stop 1 are $z/p,(q-z)/(1-p)$. Their difference is $\Delta/[p(1-p)]$. Taking the variance of the two signed means gives the first identity. The second is the definition of conditional probability. At constant $K$ there is no centered direction or meaningful ratio. A larger stop alphabet has several possible contrast modes. One Rayleigh quotient need not be an eigenvalue.

Each resampling cycle preserves a fraction $\lambda$ of the centered contrast. Independence gives complete replacement, perfect recovery gives identity. For plus and minus the same $(d,U,V)=(1/3,7/9,1/9)$ gives $\lambda=1/8$ and $|\Delta|=1/12$. Both even have the same conditional entropy and the same unordered fibre defects. They have opposite retrospective shifts and require opposite actions for the stated objective. Physical reuse followed by undo restores the target exactly in both. A closed projected loop cannot by itself establish hysteresis or holonomy. Here the loss is in resampling, and the erased sign is operationally measurable by a gate.

For a positive $2\times2$ table, the two conditional expectation projections onto functions of $A$ and $K$ commute exactly at independence. If they commute, their product projects onto the intersection. This consists only of constants by full support, so projecting any $K$ function onto $A$ gives its mean. Conversely independence makes both products expectation. Diagonal support breaks necessity because then both projections can be identical. In the plus case conditioning on the recorded past differs from projecting away the past before applying the gate.

![Measured feedback, variance and amplification](atlas/03.png)

### The best possible gate at a fixed point

**Theorem 4.** Let $A$ have arbitrary finite range. Allow every predicate $g(A)$, with the same last-stop preparation throughout. Compare to an independent gate with the **same opening rate as that predicate**. Put
$$G=\max_g|E[g(A)K]-E[g(A)]E[K]|,\quad a=1-d.$$
For $0\le V\le1-d^2$ the exact feasible extremes over finite laws at that point are
$$\frac V4\ \le\ G=\frac{E|m-\mu|}{4}\ \le\
\begin{cases}
\sqrt V/4 & (V\le a^2),\\
aV/[2(a^2+V)] & (V>a^2).
\end{cases}$$

**Proof and attainability.** Write $Z=m-\mu$ and, by swapping the sign if necessary for this proof, take $\mu=d$. The signed difference equals $-E[gZ]/2$ for the original sign convention. Its largest magnitude is attained on either sign of $Z$. Write $t=E Z_+=E Z_-$, so $G=t/2$. Since $-(1+d)\le Z\le a$, $V\le(a+1+d)t=2t$. Equality is realized by $m=1,d,-1$ with masses $V/(2a),1-V/(1-d^2),V/[2(1+d)]$ for $d<1$. Constant answers give zero directly.

Cauchy gives $2t\le\sqrt V$, sharp for the equiprobable values $m=d\pm\sqrt V$ when these fit. Otherwise suppose $t>a/2$, since smaller $t$ already satisfies the second bound. With $u=P(Z>0)$ one has $u\ge t/a>1/2$. By conditional Cauchy,
$$V\ge t^2/u+t^2/(1-u)\ge at/(1-t/a).$$
Solving gives the second bound. Equality uses $Z=a,-V/a$ with probabilities $V/(a^2+V),a^2/(a^2+V)$. Both signs fit since $V\le a(1+d)$. Each atom is realized by giving it conditional stop probability $(1-m)/2$. Real masses are allowed in this theorem. For rational conditional tables integer multiplication realizes the weights. On a given unsplittable archive the extremizers need not be available. Predicates on distinguishable finite labels are realizable by disjoint Boolean minterms with a supplied one. The optimizing predicate is chosen outside the expression from the supplied law. Neither unrestricted predicates nor knowledge of this law is a consequence of the cell.

For the paired example the point permits $1/36\le G\le1/12$. The fair binary past attains the upper end. The three-past lower construction attains the other end. Thus the point alone need not determine even the size of the best effect once the binary-past restriction is dropped.

### Compression defect, entropy and cost

The December comparison is the multiplication operator $T=M_X$ on the weighted occurrence space. With $P=E[\cdot\mid A]$, $T=T^*$ and $T^2=I$. On the record space $PTP=M_m$ and
$$D=PT(I-P)TP=L^*L=M_{1-m^2},\quad L=(I-P)TP.$$
The identities follow by expanding the square and using $P^2=P=P^*$. Thus $U=\langle1,D1\rangle$. Rank counts free positive-mass fibres. It gives the extra real dimension to preserve this signed involution on the record space. Any such extension must realize the residual Gram matrix, and adjoining the range of $L$ suffices since $T$ preserves $\operatorname{ran}P+T\operatorname{ran}P$.

* Minimal return with constant record gives scalar $D=8/9$. Two independent replays disagree with probability $4/9$, half the defect. Reusing the actual stop twice gives zero disagreement. Making the exceptional mass arbitrarily small drives $D$ to zero while the exact binary repair remains. Giving it zero mass makes $D=0$ even though an admitted zero-weight witness still defeats Force.
* On the paired laws with record $A$ the two diagonal entries are $5/9,1$ in one order or the other. Their rank is two. One more bit $K$ suffices on each fibre. One scalar $z$ repairs the two margins. In contrast a hold menu needs no repair. Setting the signed question to the returned display makes its defect zero while the next reuse still separates histories. With full support and the **same deterministic question**, zero defect does agree with coverage.
* A time shift need not be the signed comparison. On uniform triples use $S$ cycling the bits and $P$ retaining the first bit. The first centered sign goes to the second and then third. Both project to zero. Hence $PS(I-P)SP=0$ on the whole record space although $(I-P)SP$ has rank one. The lost sign returns at the third shift. The always-positive statistic uses $S^*$ on the left. The actual cycle is reversible yet a two-step test misses the memory.

For $h_2$ binary entropy in bits, the uncertainty of $K$ before a reading is $h_2(1/3)$. Given $A$ it is $(h_2(1/6)+1)/2$ in both paired controls. The difference equals $\sum_a P(a)D_{\rm KL}(F_a\|\nu)$ by expanding the logarithms, also the mean reverse information gain by symmetry of the joint formula. A single positive replay has posterior information gain $1-h_2(1/4)$ about the fair past in either control, despite its opposite direction. The cell's radial reading $h_2((1-r)/2)$ is a different function. In particular a blind observer at $r=1$ can have positive conditional entropy.

For the resampling cycle detailed balance holds because $\nu_k C_{kj}=\sum_a P(a)F_{ak}F_{aj}$. Its stationary two-point law has zero KL divergence from its transpose even with contraction. More generally the reverse built from the same joint table always reproduces its edge measure in reverse order. Calling that zero a physical entropy-production measurement would require an independently specified reverse protocol and interpretation. As a control, a deterministic three-cycle has zero forward uncertainty and infinite divergence of the stationary edge law from its transpose because supports are disjoint. It still admits inverse actions when those are supplied. Nothing here appoints a physical reverse.

### Where the geometry stops

The [cell definitions](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Geometry.lean) give equal arms $r-d$ and $h-(1-r)$. Their [fold](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Readings/ArchimedesChart.lean) gives the measured squared radius $s^2=U$. Holding $K$ as the question while refining the record from empty to $A$ to $(A,K)$ takes the plus point from wall through strict exterior to cone, always at $d=1/3$. Switching instead to the gated question $AK$ at fixed $A$ gives $d=1/2$, $U=1/2$, $r^2=3/4$. These are statistics of successively declared experiments. The plotted segments do not assert an interpolating dynamics.

In the entropy branch's symmetric real unit-rim family a necessary first-cross condition is $64U=3r^4$. The plus record gives residual $1280/27$ and the gated one $485/16$, both nonzero. All twelve tabulated points fail that first-shell equality. A cell assignment is therefore insufficient evidence of generation by a single such crossing. The paired calibration uses different constants. No quantum terminal channel, coherent memory cost or directional lift follows from this binary table. Noncommutation already occurs in the native turns and the conditional projections.

![Actual cell and folded meridians](atlas/04.png)

## 6 · Beyond the two-bit obstruction

The sharp recovery theorem and its hypotheses are in [Cycles](CYCLES.md). Its two-edge parallel ring is exactly the two-by-two table. With both margins known there is one independent circulation. Opening on $A=1$ splits both edges and reveals the missing coordinate. For a large ring even a gate that identifies every hidden mass can amplify errors without bound as the ring grows. Raw probes add a second obstruction, the order of prefix lengths.

![Raw site order control](atlas/05.png)

**Next target.** Determine the minimum number of separately read binary gates for an arbitrary sparse support with four or more possible pasts per stop, at a prescribed error factor. The full joint color theorem gives a lower bound. The joint partition test works for separate binary readings through three pasts per stop. Its sufficiency breaks already on four pasts and two stops. The problem is to characterize the kernels left by separately measured cuts and design a smallest stable family, without upgrading the receiver to a joint reader.
