# What must survive when a relation makes itself complete?

**“Two fields meet at a boundary. The dualities emerge.”**

Consider a population with eight constituents and no externally preferred first constituent. Its symmetric relation singles out a first question if one insists on recovering an unknown member in three replies. Let every pair that distinguishes one another produce its third, and repeat until nothing is missing. One now has 136 constituents and access to every comparison among them. **Which member used to be the uniquely required first question?**

The completed relation cannot tell us. Every one of the 136 members could have been that first question. More strongly, 789,626,880 different original eight-member sets give precisely the same completed relation under the two-origin-type promise of O061. A second construction below extracts the ONE BIT quantum problem from three such histories. A third shows how a demand for one old answer, chosen later, can force the retention of an entire sequence. Together these answer a concrete form of the question that the six sessions kept returning to. When does generating more distinctions require keeping a distinction about how they arose?

[Count the origins](Origins.md) · [Sharp merger bounds](Sharp.md) · [Construct the inverse](Inverse.md) · [Repeated quantum answers](Fresh.md) · [Evidence and coverage](Scope.md)

## 1. What is primitive and what follows?

Start by allowing two occurrences to be compared. Taking the result to be Boolean, symmetric and irreflexive is a mathematical interpretation of otherness. It already gives a direction without ordering the occurrences in time. Write $N(u)$ for the things that distinguish $u$. The implication $N(u)\subseteq N(v)$ is defined entirely from the comparisons. It can hold strictly. On a path of four sites the first and third have neighborhoods $\{2\}$ and $\{2,4\}$.

Now impose the positive-third law. For a positive pair $s,t$, require a charge whose replies are the exclusive-or of theirs against all probes. This requires an answer profile. If profiles separate individuals it also determines a unique individual. Neither existence of a particular realization nor the occurrence of an update follows from forming a row sum on paper. O020–O048 examine these separate steps, including different carriers for identical rows. The [full Otherness derivation](../Foundations/chapters/O.md) and [updated audit](audits/O.md) distinguish them.

Here is the mechanism by which the derived direction disappears. When $N(u)$ is a nonempty strict subset of $N(v)$ the reply types $11,01$ occur, and $10$ is missing. Take witnesses $s,t$ of those two present types. If they pair positively, their third has type $10$. If they pair silently, $v$ and $t$ pair positively. Their third retains type $01$ because $u,v$ pair silently, and it now pairs positively with $s$. One further third gives $10$. The old $01$ persists. Thus a strict positive implication breaks in at most two rounds, even though the two measured eight-site populations take four rounds to saturate.

A static relation really can distinguish roles. Closing it can also remove the very asymmetry which distinguished them. Reading a particular role subsequently requires a way to tell the generating histories apart.

## 2. One equation with two directions in time

For a possible history $h$ let $R(h)$ denote everything the receiver gets for free. For a permitted future test $a$, let $f_a(h)$ be its required answer. Define the full answer profile $F(h)=(f_a(h))_a$. For finite sets and a writer that knows $h$ in time to leave a message, the minimum unrestricted supplementary alphabet is
$$
 K=\max_r |\{F(h):R(h)=r\}|.
$$
Different answers on one fibre need different messages. Number the profiles separately on each fibre and decode the resulting number with $r$. For exact quantum decoding without additional shared resources, any two profiles in the fibre have an effect with expectations zero and one. Positivity forces the corresponding supports into orthogonal eigenspaces. The same count gives the minimum dimension.

The formula distinguishes three questions that sound very similar.

* If $f_a$ is a **past event**, complete agreement of present states can make a decoder impossible without a surviving record. This is what happens to O061's generator and P038's deleted trigger.
* If $f_a$ is a **future response of the present**, two identical complete states already agree under the same law and controls. With all command words included, the profile itself updates by prefixing the next command. This is the minimum reusable predictive state of J060 and J066.
* If $f_a$ is an **instruction for which operation to perform**, a list of possible answers can still leave the next step ambiguous. O061's two implication diagrams agree, but after a negative first reply one requires role 3 and the other role 2. The extra comparison must be available before making that decision.

There are precise limits on the formula. A restricted writer may be unable to distinguish the profiles. With a hidden next free record, even updating the local numbering can require a third label where two suffice for static decoding. The triangle obstruction in the [joint audit](audits/J.md) proves this. For a many-valued acceptable answer, every group sharing one message must have a common acceptable response in each context. Pairwise compatibility alone can fail. The [common equations](../Foundations/Kernel.md) derive that version and its composition rules.

## 3. A literal reduction from Otherness to the quantum menu

Use the named 136-charge space proved in [Which eight generated the 136?](Origins.md). Its comparison is a binary alternating form $b$, with charges the value-one vectors of a quadratic function $q$. Use decimal masks for vectors. Take these three possible old populations:
$$
\begin{aligned}
 S_0&=\{1,2,4,8,16,32,64,128\},\\
 S_1&=\{1,36,34,46,2,70,18,139\},\\
 S_2&=\{1,3,5,9,17,32,64,128\}.
\end{aligned}
$$
The first two are the two graphs transported into a common coordinate system. The third is the image of the first by the internal exchange $x\mapsto x+b(x,1)1$. It also generates the entire space of charges. Ask whether charge 4, 18 or 3 belonged to the old population. The exact table, in that order, is $I_3$. This gives three predictive profiles on a single complete present. Asking only which of the two abstract graph types occurred would merge the first and third.

Require that each selected answer be correct with probability $3/4$. This reliability level is an independent experimental condition. It follows that the yes table is
$$
 P=\tfrac14\mathbf1\mathbf1^{\mathsf T}+\tfrac12 I_3 .
$$
This is exactly B015. The information problem is now physical. One preparation $\rho_i$ must exist before the question is chosen. All three effects $E_j$ must act on that same system with $\operatorname{tr}(\rho_i E_j)=P_{ij}$. Minimize the least $r$ with $\rho_i\preceq r\rho_j$ for all ordered pairs. A single yes event gives the pair bound three. It misses the simultaneous cost.

The [ONE BIT derivation](audits/B.md) gives the classical optimum $2+\sqrt7$ and the quantum optimum $r_*\approx4.064319$, the root between four and five of
$$
 r_*^4+2r_*^3-19r_*^2-20r_*-12=0 .
$$
The optimal quantum realization mixes three orthogonal classical levels with a two-level trine. To see why those two pieces fit, write $T_i$ for the three Pauli reflections separated by 120 degrees. The qubit states have Bloch length $v=4/(r_*+2)$. The trine yes probabilities are $(1+v)/2$ on the matching state and $(1-v/2)/2$ otherwise. Average them equally with the trit probabilities $r_* /(r_*+2)$ and $1/(r_*+2)$. The answers are exactly $3/4$ and $1/4$. The limiting qubit order inequality gives $v=(r_*-1)/\sqrt{r_*^2+r_*+1}$, yielding the quartic. The lower bound against arbitrary dimensions uses the separate positive certificate in B015. Exhibiting this carrier alone would prove only attainment.

A qubit suffices when the ratio is unrestricted. At optimal ratio the occupied support requires at least five levels. Optimizing entropy deficit under the additional B015 conditions gives a twelve-level solution. J001–J003 ask about a different simultaneous constraint, a single encoder and decoder across a quantum cut preserving a family of Majorana products. Their order-dependent bounds and shared-cut proof appear in the [joint chapter](../Foundations/chapters/J.md). Neither a count of output labels nor optimizing each observable in isolation gives that channel.

[Exact membership calculation](common.py) · [Computed sets and tests](common.log) · [Physical integration](bridges/Physical.md)

## 4. What changes when the question can be asked again?

Keep one unknown origin. Require each answer to be conditionally correct at the same reliability, after every possible transcript. At seven questions the [fresh-answer proof](Fresh.md) gives
$$
 2209.4991 < r_Q(7)\le r_C(7)\le4373,\qquad r_C(7)\ge2916 .
$$
The lower bound preserves two alternatives through the same six negative replies, then allows a choice of the final question. The upper bound inverts a randomized trit once and updates two likelihood differences. Repeating an optimal single-use preparation independently would give a much larger upper bound. The exponential rate of initial contrast is exactly $\log_2 3$ per question in both models. Requiring the same physical code to return after each result imposes additional restrictions. The exact finite optima above one round remain open here.

**Extension to all 789,626,880 origins.** Let $M$ be that number, keep the old seed fixed, and allow all 136 membership questions after every transcript. Under the same conditional reliability, the logarithmic rate remains exactly $\log_2 3$. For the lower bound restrict to the three seeds and three tests above. For the upper bound use an $M$-ary latent label, with preparation matrix $[(r-1)I+\mathbf1\mathbf1^{\mathsf T}]/(r+M-1)$. For each transcript $w$ let $L_i(w)$ be its prescribed likelihood from seed $i$. Invert the matrix to obtain
$$
 Q_j(w)=\frac{(r+M-1)L_j(w)-\sum_i L_i(w)}{r-1}.
$$
For $r=1+(M-1)(3^N-1)$ the numerator is nonnegative because each of the other $M-1$ likelihoods is at most $3^N L_j$. It is positive before the deadline. The empty word has mass one. For every next question the two child masses sum to the parent by linearity. Ratios therefore implement one causal simulator. A finite register retaining the transcript through $N$ steps suffices. Each fixed question and reply appends injectively on the relevant prefixes, and this partial injection extends to a permutation of the finite register. The construction gives a rate theorem for fixed $M$, with a large prefactor and no claim of efficient implementation for the full origin family.

**Now change the history instead.** Let a new independently selectable seed arrive each cycle and close to the same present. Suppose the receiver may later ask *one exact membership question about any one of the last $n$ seeds*. Two distinct windows differ at some age and then at some member. That one question separates them. Thus exactly $M^n$ states are needed, attained by shifting a list of seed indices. A window of seven independently chosen seeds costs $\lceil7\log_2 M\rceil=207$ bits. Only their graph types cost seven. J066's autonomous activity signal has just $n+1$ words because after one unchanged step the complete autonomous plant remains fixed. The different growth laws follow directly from the allowed histories. [Small two-step Obelisk check](receipts/windows.json)

## 5. Can the rule itself force the distinction to survive?

P037 and P038 attack the gap between a needed answer and a surviving mechanism. Use the current simple even-degree graph as the entire state and replace its adjacency by the parity of its own two-step paths. Nothing else carries the old edges. At seven sites there are sixteen named roots of one settled graph in the stated model. An external writer can preserve the root in four bits. Five literal edge queries can be required by the restricted interface. A clean reversible realization keeping the visible graph settled for $T$ visits must instead distinguish $1+15T$ hidden alternatives. The [prior-art audit](audits/P.md) and [time integration](bridges/Time.md) give the classification and the duration proof.

Removing a first moment changes the model again. In a finite deterministic world the beginningless sector is a union of cycles. On an infinite carrier even connectedness at every time and maximum degree eight allow complete erasure. The [connected model](Local.md) couples moving dyadic contacts to a stable idempotent background. If the two histories first agree now and a site differed one step earlier, one side needs at least $2k$ distinct neighbors at that site over the past $k$ steps and at least $2^k+2$ sites in its component $k$ steps ago. The [finite extremizers](Sharp.md) attain each price separately.

This makes an assumption weaker than finite space sufficient. If each site has only finitely many possible neighbors over its own past, every site's columns form a finite binary vector space on which the time shift is invertible. A linear dependence of future columns recovers the previous one from the current matrix. The [inverse construction](Inverse.md) also gives a connected world with no global period in which every finite panel of sites is periodic. The joint period is the least common multiple of the observed periods. An observer's finite clock and the recurrence of the entire world are thus logically independent in one direction. A globally periodic world with a fixed readout always gives a periodic readout.

## 6. Where observation ends and geometry begins

C035 uses a cell with exterior coordinates $x\le y$, point $(a,b)$ and feet $(a,a),(b,b)$ with $a<b$. Both projections require one field to offer $b$ and the other $a$ on the same local input $(a,b)$. Independent offers on the direct leg then admit $(b,a)$, an interior point. The obstruction is exact if all full mixed contacts are exposed and all outputs must stay exterior. For distinct quaternion graphs the two projection edges force the endpoint label difference to vanish modulo four. The direct full edge then exists precisely at zero twist. Under these conditions exterior safety selects C76. A guard admitting only overlapping intervals can hide the direct leg and save the untwisted system. The reverse pair exists in the other field. Requiring every composite to stay exterior is the decisive added condition. [Clock construction](../Foundations/chapters/C.md) · [Selection and countermodel](audits/C.md)

X039 demonstrates a second way that identifying every permitted marginal can miss a joint fact. At multiplicity 1320 a family of switches leaves all cut histograms fixed and varies 165 triangle parities independently. If the receiver may choose one triangle later, the exact supplement costs 165 bits. For the nested family of cumulative tests derived in the [access integration](bridges/Access.md), the same cube has just 166 answer profiles. This is the same quantifier change that made a single delayed membership question cost the whole seed. The unrestricted multiplicity-one $K_{11}$ endpoint stays open. At the sharp endpoint Fourier support below $2^{28}$ forces translation-period dimension at least seven and affine dimension at most fifty. That conditional rigidity theorem leaves the existence problem open. [COPY derivation](../Foundations/chapters/X.md) · [Corrections and switches](audits/X.md)

## 7. The foundational conclusion

The strongest common result is conditional and constructive. **A relation can generate an asymmetry, use it to select an action, and then produce a larger relation from which the old choice is unrecoverable.** A later interaction that demands that choice forces a surviving distinction. The size of the distinction depends on what the later interaction may ask. The origin count, the physical quantum experiment and the time-window count above all use the same underlying completed relation.

The outstanding logical step is the obligation itself. A world that only uses completed comparisons can dispense with generator identities. A world that must address yesterday's first constituent cannot. The original axiom allows both readings until the permitted compositions specify a consequence that separates them. Local invertibility supplies one possible mechanism for retention under a specified rule. An exterior-only composition supplies one possible selector under a specified geometry. Neither settles a universal arrow of time, gravitational response, or uniqueness of the physical law.

For the supporting reductions see [all fifteen earlier connections](../Foundations/Dependencies.md), [the common physical carrier](../Foundations/Carrier.md), [the two clock laws](../Foundations/Joins.md), and [the cost of the next fault](../Foundations/Renewal.md). The six earlier long chapters remain alongside the six new audits. Read the audits first where conclusions changed.
