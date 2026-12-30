# Obelisk 03 · What can a record do?

**Hidden return research · Retention, faulty feedback and realization**

A four-state controller moves on a call. The move can leave the sign unchanged. One reliable bit suffices to recover the starting sign after any number of calls. At six attempts, keeping the whole controller readable inside a closed reversible machine already takes **68 states**. An invertible call can participate in an irreversible feedback loop.

![The delayed call and its visitor-controlled update](atlas/01.png)

**Main result.** For a complete classical outcome language of finite linear rank, two tests decide whether a finite closed permutation machine can generate it forever. The action with its outcome forgotten must have finite order. Undoing that action on each outcome branch must give an idempotent. If these pass, the exact state minimum equals the linear rank. If either fails, *no finite enlargement helps*. The proof constructs the machine from predictive answers alone (§5).

**Recovery result.** For an unknown bounded deterministic actuator with the specified independent visitor law, one separately measured moving gate usually suffices. At the first exceptional rate $2\sqrt3-3$, a twelve-phase device hides a difference at every date. Two gates suffice there. At complete refresh three are necessary in the worst case. [Appendix A](FAULTS.md) gives the sharp receipt bounds, the resonance theorem and the exact interpolation cost.

**How to read this report.** Sections 1–4 separate retention, defect and positive realization. Sections 5–7 give the closed criteria and execution cost. Sections 8–12 test the claims on three common fixtures and state the verification boundary. The [offline atlas](atlas/index.html) links all of them by the same controls. All clocks, instruments and weights are supplied.

<!-- page -->

## 1. What must remain answerable?

In [F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md), $Q_h(t)=\operatorname{view}(ht)$. Equality on all admitted continuations gives the minimal record when the view and legality have a common continuation interface. Appending the same action just restricts the questions. This argument uses neither weights nor coordinates. It explains why the relevant invariant is a kernel or an equivalence relation before it is a spectrum.

**Controlled version.** Fix a finite state set $X$ of size $n$, finite actions $a$ and outcomes $o$. Use column states throughout this report. Supply nonnegative branch matrices $M_{ao}$ with $\sum_o M_{ao}$ column stochastic. Include a clock or a controller in $X$ if its state is needed. A terminal menu is a family of rows $f$ containing mass $\mathbf1^T$ and every requested outcome effect. For a chronological word $w=(a_1,o_1)\cdots(a_j,o_j)$ put
$$M_w=M_{a_j o_j}\cdots M_{a_1 o_1},\qquad F_\infty=(fM_w)_{f,w}.$$
The empty word is included. This is a stack of unnormalized answers. No prior distribution is required. The algebra of row spans works also for supplied signed linear maps. Claims about probabilities require the stated positivity and normalization.

Start with the span of the terminal rows. Adjoin all right products by one branch, repeating to equality. Each strict step increases dimension. After at most $n-\dim W_0$ strict increases we have exactly the full row space $W$. Thus $N=\ker F_\infty$ is the **largest common invariant subspace invisible to the terminal rows**. Every predictive difference in the full experiment vanishes exactly on $N$. These assertions follow by induction on word length and closure under right multiplication.

Equal stacks give equal probabilities of every finite adaptive transcript. Choices given that transcript contribute the same policy factors. Dividing by positive prefix mass then gives all conditional answers. Conversely a different stack entry is a separating experiment when branch likelihoods and the terminal answers are requested. Conditional ratios alone can have a smaller quotient. Compare their cross products and definedness in that case.

**Online test.** A linear record $R$ with mass closes under the unnormalized branches on the full space iff $M_{ao}\ker R\subseteq\ker R$ for every branch. Exactly then $Rx\mapsto RM_{ao}x$ is well defined. To answer the menu also require the terminal rows to factor through $R$. On restricted families use attainable pairs. For deterministic bins on point states, closure with observations is equality within each bin of the probability of each **outcome and next bin** for each action. Necessity uses point starts and sufficiency follows by summing over the source bins.

If failure must be observable, include legality and an explicit failure transition. If an illegal word has no target at all, completing it can change the minimum. Agreement on overlapping requests need not even be transitive. The reversible theorem below uses total actions.

<!-- page -->

## 2. Additional linear information

**Theorem 03.4 · Repair at a cut.** Let $R$ include all already known rows. In an affine family with direction space $L$, let the columns of $Z$ span $L\cap\ker R$. Assume some feasible point admits small perturbations in every such direction. Then the exact additional number of unrestricted real linear readings for all future answers is
$$r_{\rm add}=\operatorname{rank}(F_\infty Z).$$
More generally the same conclusion holds if all record-equal differences lie in the stated span and every direction there occurs up to nonzero scale. The readings can be chosen from the future tests themselves. The price counts scalar values at the cut, even when the decoder is nonlinear.

**Proof.** If $H$ is the supplement, sufficiency forces $\ker(HZ)\subseteq\ker(F_\infty Z)$ by a feasible pair on each ray. Rank gives the lower bound. Select independent rows of $F_\infty Z$ spanning its row space and take their parent tests. Equal augmented records now force equal futures by linearity. After this first answer one may retain the predictive restriction and update it by prefixing. To keep **both** $R$ and the responses recursively, include $R$ among the terminal rows before closure. The prices can differ. For two hidden bits swapped by a silent step with only constant outputs, retaining the first bit adds no predictive burden. Updating that bit requires the second.

**Cycle form.** On the positive feasible edges of a past-by-stop table with both margins fixed, orient each edge from past to stop. The marginal equations are the signed incidence equations after changing the stop signs. A spanning forest gives one alternating circulation per chord. They span because eliminating the chord entries leaves a circulation on a forest, which vanishes by leaf removal. Delete forced zeros first. Averaging a feasible witness for each surviving edge gives the required relative interior. With cycle matrix $C$ and separate bins $G$, take
$$Z=C\,B,\qquad \operatorname{im}B=\ker(GC).$$
This recovers the sharp [static cycle criterion](../CYCLES.md) by taking all cell queries. For restricted futures it detects precisely which **combinations** of invisible cycles leak. An invisible cycle with zero full response is harmless for that menu. An initially invisible combination with a nonzero future response defeats closure if it is feasible. The first separating length is found by the same finite iteration.

Separate scalar rows can be packaged into gates only at the declared installation cost. Even exact rank gives no error norm. With a finite collection of integer tables one generic real row can encode the whole collection. A rank lower bound on that collection alone would be false. For [Blueprint's integer interface](https://github.com/WILLxORxBILLY/obelisk-everything/blob/afdf646838a887b51d47c240601bdad01da5d24e/new/blueprint-memory/INTEGER.md) use actual feasible differences and admissible readings.

<!-- page -->

## 3. From a kernel to the December defect

Choose metrics explicitly. Take a finite spanning stack $F$ with a positive definite test weight $W$, or give all countably many tests positive summable weights with bounded rows. Use the adjoint for the supplied domain metric. The positive defect on the extra coordinates satisfies
$$G=Z^*F^*WFZ,\qquad \langle v,Gv\rangle=\|FZv\|_W^2.$$
Its kernel is exactly the undetectable part, including redundant parameters of $Z$. Its rank is the repair price in §2. Unit weights on an infinite repeated stack can diverge. Duplicating a test or rescaling a coordinate without transporting its metric can change every nonzero eigenvalue. Finite prefixes with the same old weights give increasing quadratic forms. The kernel can stabilize while the eigenvalues continue changing.

**Theorem 03.5 · The two sides of the signed comparison.** For an orthogonal retained projection $P$, put $Q=I-P$. For a self-adjoint involution $T$ define $B=PTQ$ and $L=QTP=B^*$. Then
$$D=PTQTP=BB^*=L^*L=P-(PTP)^2,\qquad G_{\rm hidden}=B^*B.$$
The [December 21 defect](../../../recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md#L245) acts on the visible side. The one-step test Gram acts on the hidden side. Their positive eigenspaces correspond via $B$ and $B^*$ with inverse rescaling by the eigenvalue. Their zero multiplicities can differ.

**Proof and minimal extension.** Insert $I=P+Q$ in $PT^2P$. Every invariant extension containing $E=\operatorname{im}P$ contains $TE$, hence $E\oplus LE$. This sum equals $E+TE$, invariant because $T^2=I$. Its added dimension is $\operatorname{rank}D$. Even another self-adjoint involutive dilation of the same visible compression needs this many hidden coordinates by the same factorization. This recovers the historical claim with its metric and involution hypotheses.

**Many steps.** For a finite-dimensional unitary family $U_a$, observation by $P$ after words has minimal invariant extension
$$S=\operatorname{span}_{w} U_w^* E,\qquad
\dim S-\dim E=\operatorname{rank}\big((PU_w Q)_w\big).$$
Indeed $S$ is stable under each adjoint and hence under its inverse by finite dimension. The same holds in any competing invariant extension. Projecting the generating rows to $E^\perp$ proves the rank formula. With general linear maps, the dual row closure remains exact for prediction. Forward generation of physical vectors can cost more. Take $Te_1=e_2,\ Te_2=0$ and retain $e_1$. Every hidden-to-visible word vanishes, yet forward generation needs both vectors.

<!-- page -->

## 4. Which predictive states can a device implement?

Fix a nonempty family of allowed preparations. Let $V$ be the real span of their unnormalized residuals $F_\infty M_w\mu$. Write $r=\dim V$, $\ell$ for the empty mass, and $D_{ao}$ for prefixing a branch on answers. Thus $D_{ao}F_\infty x=F_\infty M_{ao}x$. This descends by §1. A normalized residual is obtained by dividing by its positive mass.

**Theorem 03.6 · Three distinct minima.**

1. **Exact deterministic observer.** With a known start label and all reported branches, the minimum number of record values is the cardinality of the reachable normalized residuals. A finite autonomous observer exists iff this set is finite. With time supplied to the decoder and update, count per layer and take the supremum for uniform storage. An alphabet of size $m$ needs $\lceil\log_2 m\rceil$ fixed-width bits.
2. **Positive machine inside the quotient.** Exactly $k$ available states suffice within $V$ iff there are $k$ mass-one vectors $v_i\in V$ whose convex hull contains every start, on which the terminal answers are valid, and with each $D_{ao}v_i$ in their nonnegative cone. In particular a positive realization at the lower bound $k=r$ exists iff there is such an invariant simplex with $r$ vertices.
3. **Positive machine with unrestricted latent futures.** The same criterion in the ambient space of formal answer lists with prefix shifts is exact. Alternatively require nonnegative $k$-state branch matrices with stochastic sums, valid terminal rows and initial probability vectors matching all requested entries through length $r+k-1$. This is a finite polynomial feasibility problem for finitely many starts, tests and actions with polynomial side constraints.

**Proof.** Two histories sharing a record must agree on all continuations. Normalized prefixing implements the converse. For a positive device take each point state's full future vector. Its branch decomposes by the positive transition column. Conversely use cone coefficients as transition columns. Their joint mass is one by consistency of the mass rows on $V$ (in the ambient version require the same consistency on each generator). Linear induction gives every requested word. Initial mixtures are chosen by the allowed preparation, with any required linear encoding imposed separately. The generated span contains $V$, so $k\ge r$ and equality forces internal independent generators. For the finite test, take the direct sum of the $r$-space representation and the candidate, with difference readouts. From at least one nonzero row, closure takes at most $r+k-1$ strict increases. Vanishing through that length suffices for all starts.

Individual latent futures can lie outside the reachable span. A failed search for extra generators **within** $V$ therefore supplies no general impossibility certificate above rank. No time bound on deciding finiteness of normalized reachability is implicit here.

<!-- page -->

## 5. When can the quotient run reversibly?

**Contract.** Every action is available after every history. A start can prepare a probability distribution once. Thereafter each action permutes the complete finite device and emits a deterministic symbol from its pre-action state. A controller can see emitted symbols, but the device cannot read back the output tape. No fresh randomness, private disposal, clock or auxiliary persistent state is free. We charge device states. A separate transcript store, if required, must also be charged. Here the language specifies all outcome words with their likelihoods. A repeatable read-only inquiry can be a letter when that is the stated protocol. A single destructive terminal test cannot be silently repeated.

**Theorem 03.7 · Closed realization at rank or impossibility.** For any consistent nonnegative classical outcome language of finite predictive rank $r$, form $A_a=\sum_o D_{ao}$ on $V$. A finite device of the above kind exists iff, for every action,

1. $A_a$ has finite order,
2. every $E_{ao}=A_a^{-1}D_{ao}$ satisfies $E_{ao}^2=E_{ao}$.

When these hold, **exactly $r$ states suffice and are necessary**. In (1) one can equivalently test $A_a^{\operatorname{lcm}(1,\ldots,r)}=I$ together with (2). No preexisting positive state realization is required.

**Necessity.** On a device the summed letter is a permutation. Undoing it after one outcome branch is a diagonal zero-one mask selecting the emitting origins. The reachable linear span is stable under branches and summed letters, hence also under the inverse permutations by powers. Invisible directions there are invariant under those same operations. The identities therefore descend to $V$.

**Sufficiency, first step.** In $V$ take the cone of lists nonnegative on every word. It spans $V$ by the given residuals. Its mass-one base is compact. Indeed every entry lies in $[0,1]$ by prefix consistency, a finite collection of entries gives coordinates, and the constraints are closed. A zero-mass element of the cone vanishes. Each $D_{ao}$ preserves the cone. Each $A_a$ permutes the base bijectively since its inverse is a positive power and it preserves mass.

Consequently the $E_{ao}$ are positive and sum to the identity. At an extreme point $v$ every summand $E_{ao}v$ must be a nonnegative multiple of $v$, by extremality after mass normalization. Idempotence forces that multiplier to be zero or one. Exactly one is one. On each extreme point the output is deterministic and the next point is $A_av$, again extreme. This conclusion uses the cone of **all** nonnegative predictions. Merely checking the eigenvalues of $A_a$ would miss the output condition.

<!-- page -->

## 6. Why no extra reversible states are needed

**Sufficiency, conclusion.** Each extreme point now answers every action word with a deterministic transcript. Take any finite list of distinct extreme points. For a designated one, choose a distinguishing word against each other member. Concatenate these experiments, returning after each by the reversed input word with each inverse implemented by a positive power. Ignore all outcomes on the returns. They restore the predictive point exactly because its transitions are deterministic.

The event of matching the designated transcripts on every outward leg is a linear functional, a finite sum of word entries. It is one on the designated point and zero on all other members of the list. Doing this for each member gives an identity minor after row combinations. Thus every such list is independent and has at most $r$ members. The compact convex base is the convex hull of its extreme points by the finite-dimensional extreme point theorem. It spans $V$, so there are exactly $r$ of them. They give a simplex, the required start mixtures and permutation actions. Their permutations also prove the finite exponent bound in §5. This completes the proof.

**Consequences.** The masks of different letters commute on the entire predictive span, even though the action permutations need not commute. A constructive extraction after passing the test uses the masks conjugated by products of the $A_a$. Enumerate the generated group to closure, now finite. Simultaneous zero-one eigenspaces separate the vertices since two identical answer profiles under all such conjugations would give the same word list. Normalize each one-dimensional space by mass. This recovers the device up to relabelling.

**Independent failures.** A single fair coin freshly redrawn at each step has rank one, $A=1$, $E_0=E_1=1/2$. The identity action passes and the masks fail. A noisy pulse with $0<\rho<1$ and point starts has honest masks but its hold action has determinant $\rho^4$, precluding finite order. A collapsing private phase can fail physical inversion while the visible sign language has an exact two-state permutation realization. [Exact reductions](data/realization.csv) cover all three.

**Scope in Obelisk.** The theorem charges the complete persistent device. Given accessible comparison bits, constants, reversible conditional XOR, temporary predicates and a controller supplied as in [Report 02](../02/REPORT-02.md), any finite permutation can be executed on a padded binary code. Swap two codewords differing in one bit by conditioning a flip on all other bits. Use a path of such adjacent swaps followed by its reverse omitting the final swap to transpose arbitrary endpoints. Uncompute predicates from unchanged controls. Copy the emitted bit to a clean external output before the permutation. This uses **other**, **change** and selected turns with explicit wires. F18 alone promises no arbitrary control logic. If only a restricted group of compiled operations is available, their action on the encoded states and legal output reads must also be verified.

<!-- page -->

## 7. What if the original physical labels must survive?

Supply deterministic maps $f_b:X\to X$ for all visitor letters, including idle. Prepare any point $x$, require its *current* label after every prefix through horizon $T$, and use one fixed permutation per letter at every depth. No exported garbage or external time. This is a stronger request than sign prediction.

**Theorem 03.8 · Exact closed execution cost.** Put
$$c_0(y)=1,\qquad c_{t+1}(y)=\max_b\sum_{x:f_b(x)=y}c_t(x).$$
The minimum device size is $\sum_y c_T(y)$. A literal product with a common extra register needs exactly $\max_y c_T(y)$ extra register values. A fresh one-step origin receipt with the letter supplied separately needs exactly $\max_{b,y}|f_b^{-1}(y)|$ labels. This last output can leave the device.

**Proof.** Count all distinct internal states reached by depth $t$ decoding to each label. Images of different states under the same letter must remain distinct. Images under different letters may overlap. This proves the recurrence as a lower bound. Idle makes the capacities nondecreasing. For attainment allocate $c_T(y)$ slots per label, assigning each slot its first level of availability. For each letter take all slots born through $T-1$ in birth order. At the required destination assign the next free slot. All inputs born by $t<T$ land within its first $c_{t+1}$ slots. Each partial injection extends to a permutation on the same finite set. Induction starting in slot one proves every prefix. Padding proves the product claim. Numbering each inverse fibre gives precisely the one-step receipt. For unlimited time a bounded integer sequence stabilizes, forcing every letter's incoming loads to equal the final positive capacities by summation. Hence each letter is onto, equivalently a permutation. This also suffices.

**Cyclic actuator.** On agreement hold, on disagreement enact a call moving one step around a sign cycle. Let $a$ edges change sign and $b$ preserve it. At destination $y$ with predecessor $x$ the recurrence gives $c_y+c_x$ for a change and $\max(c_y,c_x)$ for a preservation, using the previous counts. If $a>0$ the growth is exactly $\Theta(\lambda^t)$ where
$$(\lambda-1)^a\lambda^b=1,\qquad \lambda>1.$$
Indeed an eigenvector propagates from $x$ to $y$ by dividing by $\lambda-1$ or $\lambda$, respectively. The product condition closes it, the root is unique, and bounding the all-ones start between two positive multiples proves the estimate by monotonicity and homogeneity. A constant sign cycle stays at one copy per label.

For 0011 the two alternating counts obey $(u,v)\mapsto(u+v,u)$ from $(1,1)$. At six steps they are $(21,13)$ twice. This requires 68 states or 7 bits, versus 128 states for a two-state perfect pivot. See [actual compiled permutations](data/permutations.json).

<!-- page -->

### 7.1. The smaller sign language

Use the same total visitor letters and point starts but emit only the pre-visit sign at each step. Write $k(x)$ for the sign bit and $S$ for the fixed call map. Attach to each point its infinite string $k(x),k(Sx),k(S^2x),\ldots$.

**Corollary 03.9.** The number of distinct strings is exactly the deterministic, linear and positive minimum for this sign language. Closed reversible prediction forever is possible iff no call ever changes sign on the admitted full state set. Closed execution of every physical label forever additionally requires the call map to be bijective within each sign.

**Proof.** Equal strings allow identical updates on classes. An agreement leaves the string in place and a disagreement drops its first entry. A controller can always choose the next visitor to disagree with the known current sign when planning a distinguishing experiment from a candidate point. Equivalently, for a chosen string prescribe the complement of each of its first $m$ bits as the visitor word. Exactly the states sharing that prefix emit the target prefix. A common finite $m$ separates all unequal strings by finiteness. The resulting row restrictions form identity columns on the types, proving linear independence. Storing a type attains the bound. If some call crosses signs, choosing the destination's sign as visitor maps two distinct types to that same destination type. The summed action on this basis is singular. With no crossing the sign is constant and identity suffices. For the full labels apply §7 to the sign-preserving maps.

Of the 256 maps on four points labelled 0011, [16 admit closed sign prediction](data/guest_language.csv), of which [four admit closed physical execution](data/actuators.csv). The distinction is observable even if all that ever happens to the sign is a hold. Conversely 0011 around a cycle has four distinct strings and a bijective call, yet a visitor step defeats closed prediction.

![Two different memory costs under specified controls](atlas/04.png)

<!-- page -->

## 8. The four-by-two obstruction

Take the eight point preparations $(U,V,K)$, each bit in $\{0,1\}$. On a single trial choose **one** terminal measurement, $(U,K)$ or $(V,K)$. Across fresh preparations all bins of the chosen panel can be measured. This does not give a joint reading. In the table calibration version the past and stop margins are already known. Write $\chi_g=(-1)^g$, $g=U,V,U\oplus V$ and use three hidden columns $Z_g=\chi_{g\oplus K}/4$. These are coordinates for the full zero-margin space. Give them the ordinary Euclidean metric.

The panel rows span $1,\chi_K,\chi_U,\chi_V,\chi_{U\oplus K},\chi_{V\oplus K}$. Thus global linear rank is six, repair rank is two and the hidden Gram in raw probability bins is $\operatorname{diag}(1,1,0)$. The missing checkerboard survives. Admitting the extra side $K=0,U=1,V=1$ adds row $(-1,-1,1)/4$ on the kernel. The new eigenvalues are $1,(19\pm\sqrt{297})/32$. Global rank rises to seven, repair rank to three. Full sequential read-only access to both panels would give rank eight.

The two uniform past laws $K=U\oplus V$ and $K=1\oplus U\oplus V$ give exactly $1/4$ in each separate bin. Keeping $K=0,U=1$ forces opposite values of $V$. Its denominator is $1/4$ on both, the positive side has mass $1/4$ versus zero. With strict support on all eight cells neither outcome is forced. A zero-weight admitted case can still defeat Force. Use the Boolean witnesses or the exact nonempty supports for the specified interpretation. See [Collision.obl](../02/native/Collision.obl) and the [Blueprint checkpoint study](https://github.com/WILLxORxBILLY/obelisk-everything/blob/afdf646838a887b51d47c240601bdad01da5d24e/new/blueprint-memory/REPORT-01.md).

**Strict positive gap.** Even with randomized preparation and response, the two-panel point interface needs **eight positive states**. Each input has a deterministic answer to each request. Every latent state in its preparation support must give each of those answers with probability one. Different points have distinct answer lists, hence disjoint supports. Storing the original triple suffices and read-only implementation is reversible. The extra keep changes linear rank without changing the three physical bits or the eight deterministic types. With only the first panel four types suffice. The point bound assumes all eight inputs, not just the two extreme mixtures.

**A sharp small version.** Two separate binary terminal tests with all four deterministic answer pairs have rank three and need four positive states by the same argument. Fewer than four distinct deterministic lists cannot yield a gap. Any three distinct vertices of a binary cube are affinely independent since the open segment between two contains no vertex. Encode finite alphabets by indicator bins. This is the smallest deterministic-list gap.

<!-- page -->

## 9. The eight-state pulse and its observer

Read $K_i$, choose $a_i=0$ or $1$ from the available record, then execute
$$A_{i+1}=(V_i,U_i\oplus V_i),\qquad K_{i+1}=K_i\oplus a_i U_i\oplus e_i.$$
Here $A_i=(U_i,V_i)$ and the errors are independent bits with probability $q$ of one, $\rho=1-2q\ge0$. In the perfect service model the error is the actual post-pulse disagreement move. The conditional law of that move is independent of the live state. With a faulty actuator use Appendix A instead. [Pulse.obl](native/Pulse.obl) checks the noisily exposed bits, including the failure of exact point decoding when the errors are hidden.

Two pulses reveal $K_0$ and two successive XOR differences, independent noisy versions of $U_0,V_0$ conditional on the start. For $\rho>0$ the two binary channels are invertible. With point starts the complete ranks through lengths $0,1,2,3$ are $1,2,4,8$, since every shorter word uses only the corresponding initial bits. The extra ranks on §8's columns are $0,0,1,3$. On length-three probability bins the hidden Gram is
$$\operatorname{diag}(\rho^2/2,\rho^2/2,\rho^4/2).$$
The XOR transformation just permutes bins. The independent channels multiply the three character columns by $\rho,\rho,\rho^2$, and each has squared norm $1/2$. In contrast, measuring a single signed half-correlation at three separate passive dates gives diagonal entries $1,\rho^2,\rho^4$. A spectrum requires an instrument.

At $\rho=0$ only the current sign distinguishes points, so two states suffice with refresh. At $\rho>0$ eight positive states are necessary and sufficient. At $\rho=1$ both actions permute them with deterministic outputs. For $0<\rho<1$ even the hold action contracts volume, ruling out closed execution. At full refresh the point quotient has a singular summed action. From a uniform start alone its rank is just one and it still fails the mask test.

**Observer.** From the independent uniform start with time given, immediately after $t\ge1$ dispatches and before the next reading, the [Report 02 counting proof](../02/REPORT-02.md) gives for $0<\rho<1$
$$4\prod_{j=0}^2(2n_j+1),\qquad n_j=\#\{0\le i\le t-2:i\equiv j\bmod 3\}.$$
Each signed count of pulse readings on a character is attainable using holds. Their log likelihoods have independent character coefficients. The last sign and action specify four distinct final profiles. Full rank separates them. At six steps that means 300 records or nine bits. The endpoints give one and 32 records respectively. The physical state needs three bits. The rank-eight predictive restriction on normalized inputs has seven affine coordinates.

<!-- page -->

### 9.1. The cost of releasing every sign

[Integration 02](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dbb591059736ef0b4bbbfcfa6093f62923e438c3/new/integration/report-02/02-pulse.md) asks for a sign only at the chosen stop. At $\rho=3/4$ its rank is five and its exact classical closed cost grows linearly in the horizon. We instead release the initial sign and every sign after $n$ transitions. Require a permutation device as in §5, designed for the horizon. For every point start and policy allow total variation error at most $\epsilon$ on the **entire transcript**. No action input reveals fresh private noise to the machine.

**Theorem 03.10 · Sharp storage rate.** For $0\le\epsilon<1$, let $M$ be the fewest length-$n$ error strings covering mass at least $1-\epsilon$ under the iid law. For $n\ge1$ the minimum state count $N$ satisfies
$$2M\ \le\ N\ \le\ 8\min(2^n,M+n-1).$$
For $0<q<1/2$ and exact reproduction the lower inequality is strict. Consequently for $0<q\le1/2$ the exact bit rate is one per step, and at any fixed $0<\epsilon<1$ it is the binary entropy $h_2(q)$ bits per step.

**Lower proof.** Hold throughout. Given the initial sign, the successive XOR differences recover the entire error string. The subset of correct-start transcripts the deterministic device can emit must have target mass at least $1-\epsilon$. Each initial sign therefore needs at least $M$ states, disjoint by first output. If exact with $0<q<1/2$ and equality, every hold transcript comes from exactly one state. For each sign the preparation is then determined uniquely by the hold law, independent of the past pair. It cannot answer the first pulse, whose response depends on $U$.

**Upper proof.** Select words by decreasing individual probability. Within ties take whole cyclic rotation orbits until reaching the mass threshold. Each orbit has size at most $n$, so the last adds at most $n-1$ excess words. Prepare the tape once from the conditional law on this bank. Read the first tape bit as the error and rotate the tape. Each action permutes the joint eight-state register and tape, since one can undo the tape, the rotor and then both XORs. The tape law differs from the product law by at most $\epsilon$ in TV. Every adaptive transcript is a channel of this same tape with the specified starting point and policy. The guarantee is simultaneous and also holds for early stopping.

For exact output every string has positive mass. At full refresh exactly $2^{n+1}$ states suffice by rotating the initial sign followed by $n$ fair signs, ignoring actions. At zero error-bit probability deterministic transcripts need $2,4,8$ states at $n=0,1,\ge2$, by §9, storing only $K,U$ for one transition. For fixed positive tolerance the per-step negative log probability converges in probability to $h_2(q)$ by the law of large numbers. The typical set has size at most $2^{n(h_2(q)+\delta)}$ and each member carries at most $2^{-n(h_2(q)-\delta)}$. Covering fixed positive mass requires the matching exponent. [Exact tape banks](data/tapes.csv) check both construction and bounds.

<!-- page -->

## 10. The returned actor and the signed defect

The [original return experiment](../native/Return.obl) has actor $K$ with occurrence weights $2,1$ and restored mark $Y=0$. With the same actor, $Y'=Y\oplus K$. In the signed occurrence plane multiplication by $(-1)^K$ is $T=\operatorname{diag}(1,-1)$. After the square-root weight isometry the constant record is the line spanned by $e=(\sqrt2,1)^T/\sqrt3$. With $P=ee^*$, $m=e^*Te=1/3$, the defect is $(8/9)P$ and one additional linear coordinate suffices. Replacing the actual actor by independent draws gives mark-one probability $(1-m^t)/2$ after $t$ uses, versus $1/3$ on odd uses and zero on even uses for genuine reuse.

In an orthonormal basis starting at $e$, orient the other vector along $QTe$. For $|m|<1$, $T$ has rows $(m,\sqrt{1-m^2})$ and $(\sqrt{1-m^2},-m)$. Composing with $2P-I$ gives a planar rotation of cosine $m$. It is a quarter turn precisely at zero mean. Neither the rotation nor the spectrum selects a physical clock.

**Physical implementation.** For the streaming interface emitting the pre-turn mark, the reachable labels $(Y,K)$ are $00,01,11$. They generate $000\ldots,010\ldots,101\ldots$. One permutation swaps the last two. Their two-letter transcripts separate all three, and all three point residuals are reachable in the span even from the one mixed preparation. Thus the closed minimum is three states. At a restored mark, one actual actor bit suffices. Starting as an observer of the mixed preparation the first symbol is certain. Until the second reading there are two different mixed predictions at the two successive clocks. Thereafter two point predictions occur per layer. Without a clock there are five different residuals in total, two mixed and three pure.

![Test spectra and the supplied signed chart](atlas/05.png)

<!-- page -->

## 11. What backward motion means here

For a supplied column transition $A$, law $p$ and $p'=Ap$, the backward kernel on positive destination mass is $\operatorname{diag}(p)A^T\operatorname{diag}(p')^{-1}$. This is the weighted adjoint of the forward pullback on functions, by expanding the joint sum. On unattained columns the atlas places zeros. Multiplying this kernel into a posterior on the next state smooths the earlier state when further evidence depends on it only through that next state. No inverse action has been supplied. For an actual permutation this conditional kernel is its inverse on attained states. The delayed visitor in §7 merges two possible precursors and has no such physical inverse on the original labels.

![Forecast, terminal smoothing and a forced command sequence](atlas/02.png)

**Geometry.** For the declared binary question $X=(-1)^K$ given the current past $A$, let $m=E[X\mid A]$. The identity $1=d^2+U+V$ uses $d=|EX|,\ U=E(1-m^2),\ V=\operatorname{Var}m$. The [proved scalar chart](../REPORT-01.md) gives radius $\sqrt{d^2+U}$ at height $1-d$, or folded radius $\sqrt U$ at height $d$. The atlas uses a fixed meridian and plots discrete points, including boundary limits. Its entropy is the mean binary entropy of $(1+m)/2$ under the displayed law. At the two opposite parity preparations the entire conditional means reverse sign while these scalar coordinates agree. Repeating a displayed coordinate is therefore insufficient evidence for either a physical return or a hysteresis law.

**Evidence.** The general theorems are mathematical proofs in this report. [Lean](proof/Retention.lean) proves selected mechanisms, including the all-time recurrence cancellation, selector and receipt lemmas. [Native cases](native/) check the enacted Boolean operations. [Exact computations](checks/run.log) test the two criteria separately, build the finite machines and cross-check the failure examples. See the [ledger](LEDGER.md) for dependencies, certificate adaptation and open scope.

<!-- page -->

## 12. Which feedback signal should survive?

Let a matched disagreement request a call. For the delayed actuator $x=2K+J$ on 0011 the requested bit is $C$ and the actual sign move is $D=CJ$. The next phase is $J\oplus C$ and the next sign is $K\oplus D$. [Delayed.obl](native/Delayed.obl) checks that the command alone fails to recover the old sign. At visitor 1, state 1 enters state 2 while state 2 holds. The actual move bit distinguishes these origins. For another permitted actuator [three origins coincide](native/Triple.obl) and two share the same old sign. The one-bit sign receipt then fails to recover the whole physical predecessor. A three-label receipt is optimal given the visitor.

This separates an informationally successful feedback path from its cost in a closed implementation. Accumulating the parity of the **actual** moves is a single XOR update per observed move and restores the initial sign on any path. It gives no general right to discard a private phase reversibly. A flag of any prior match can help without access to actual moves, but its saturating OR update itself merges bit values. The price of one live bit in Appendix A counts logical storage on an open apparatus.

![Receipt guarantees and the twelve-phase invisible response](atlas/03.png)

**Connection to service.** The [entropy optimum](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1267ab1fb5d67a372cd48b40bf315b8fb4088438/new/entropy-geometric-frontier-20261228/reciprocal/README.md) uses a further performance premise that forces pivots and uniform active names under its hypotheses. The faulty devices here test what survives when that premise is relaxed. We keep the fresh visitor law as a separate input. Fixing the offer at $q=1/588$ does not make a faulty device optimal. No physical principle here supplies either the offer or a corrective policy.
