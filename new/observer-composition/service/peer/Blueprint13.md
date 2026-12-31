# Blueprint 13 · Can a generated reference reach a named port?

[Execution atlas](visual/index.html) · [Physical ledger](ACCESS.md) · [Independent consumer](CONSUMER.md) · [Replay](REPLAY.md)

**Yes for an installed family of operations. No for a value that the grammar will accept in place of the original Port.** The two specifications already differ on a bank of two names. We can pass a generated profile on a wire to an independently written program. It can address a real installed slot, get its separate answer, issue literal named line compositions, and pass on a new reference. It cannot bind the name of the selected recipient to one variable of type Port. The construction also separates a record of the event from evidence that the event actually occurred.

This extends Blueprint 12 at `ae659876a92f942581d010b879958375b08ca7ce`. It uses the 68-bit literal rank-six population and its Dense Open. The 45-bit fresh marked trees have a different entry condition. Neither the dictionary nor a previous source changes.

![A single packet takes two paths after the private answer](visual/journey.svg)

## 1 · An experiment that distinguishes the interfaces

Start with packet 11089, the literal path $10\to11\to15$. Open gives 15. An installed two-turn device sends $15\to14\to26$. Neither the caller's packet nor program B's text names this answer as its destination. A receives the private comparison of site 26 over the selected ingress. It retains a receipt and gives B **only** a fresh profile whose low coordinates are 26. B constructs a named family, addresses the site afresh, and produces successor 27. Its answer decides by arithmetic whether the next invocation receives 26 or 27. The two invocations use disjoint local bindings.

|Native run|Packet|Actors|Ingress|Handle|Receipt|B bit|Next call|Second bit|
|---|---:|---|---:|---:|---:|---:|---:|---:|
|Twin0|11089|1, 20|0|26|26|0|26|0|
|Twin1|11089|1, 20|0|26|90|1|27|0|
|Occurrence|11089|1, 20|1|26|218|1|27|0|
|OtherHistory|11090|1, 20|0|26|90|1|27|0|
|OtherRoute|11089|1, 4|0|10|10|0|10|0|
|Padding|$2^{68}-1$|1, 20|1|0|0|0|0|0|

The twins have identical input bindings, schedule and public site comparisons. Only the symmetric incidence of site 26 with the private reader differs. The program text after the model header is byte-identical. All six runs agree byte for byte after input loading. Diagnostic outputs are computed after constructing the program and supply no controls. In [the native receipts](evidence/native.log) the last three digests cover the post-header body, common post-load body and expected readings. No claim of secrecy applies to a reader of the full installation file.

[Recall](native/Recall.obl) and [Resample](native/Resample.obl) start cold with the same stored 218. Both decode old bit 1, ingress 1 and address 26. They get different **current** answers, 1 and 0. Reusing an address requires an agreed placement of names. It does not transport an installation, its private data or its trust boundary.

## 2 · An operational reference without a cast

Use adjacent symplectic coordinates on $V=\mathbb F_2^6$ and a perpendicular plane $e=64,f=128$ with $B(e,f)=1$. A turn is $T_a x=x+B(a,x)a$. Addition is `other` on profiles. The installed original names are `p1` with value $f$ and `t1` through `t63` with values $t_i=i+b_i e$. The bank satisfies $\sum_{i=1}^7 b_i=1$ over the field. Consequently its first seven tags sum to $e$. No quadratic chart for these private lifts is assumed. All public tag pairings equal $B(i,j)$. The reader sees $B(f,t_i)=b_i$. There are 62 independent private bits, including a freely changeable answer at 26. Each individual site can vary. The seven seed bits cannot all vary independently at once.

A live reference is any $h=j+\delta e$ in $e^\perp$. Zero low coordinates mean off. Here are the three identities that make the interface executable, for $p,q,w\in e^\perp$ and $s\in\mathbb F_2$.

$$
T_p q+T_{p+e}q=B(p,q)e,\qquad
D(w)=T_{e+f}(T_f w+w)=B(f,w)e,
$$

$$
M(se,w)=T_{w+f}(se)+se+T_{e+f}(se)=s w .
$$

The first follows by equality of the two comparison bits. The second turns $B(f,w)f$ into $B(f,w)e$. In the third, $T_{w+f}$ contributes $s(w+f)$ to the input and the last turn cancels $sf$. Six paired probes thus extract the low coordinates without knowing the lift. Cleaning $t_i$ adds $D(t_i)$. These are expressions in the existing language, with no access to numeric components by the issuer.

**Reachability.** Open the actual 68 input rails over the 288,860,735,533,098,613,311 codes of Report 11. Refusal gives no destination. Packet zero is a valid empty start. Inject the six output rails and two independently furnished six-bit actor words by the mask identity. Apply $U=T_bT_a$ to the endpoint $x$. Zero actors are allowed as identities. For nonzero $x,j$ one turn suffices exactly for equality or $B(x,j)=1$. In the latter case the actor is $x+j$. Distinct silent points impose independent equations $B(x,w)=B(j,w)=1$, so any solution gives actors $x+w,w+j$. Thus two turns are sharp. Existence of this factorization supplies neither intention nor a choice of the inputs.

**Contact.** Decode $s_i=[j=i]$ by prefix products. With ingress $c$, issue both opportunities $s_{i1}=s_ic,\ s_{i0}=s_i+s_{i1}$ at every site. For $y_i$ the lowest axis hitting $i$, use $g=M(s_{iu}e,y_i)$. The live slot becomes $v=T_g t_i=t_i+g$. Copy that version to the monitor and apply the same turn to restore the slot. The first identity gives acknowledgement $B(v,t_i)e=s_{iu}e$. The site acting on the pulse returns $T_{t_i}g+g=s_{iu}t_i$. Mask this again by the measured acknowledgement. Sum all returns into $\Delta$, and all lane-one acknowledgements into $l$. At most one response survives. The retained outputs are

$$
h=\Delta+D(\Delta)=j,\qquad R=\Delta+T_{e+f}l=j+b_j e+cf
$$

on success, both zero on refusal. Copy out, reverse the producer's work and reverse Open. The original packet and inputs remain physically present for undo. [The linker](issuer.py) makes them inaccessible to B. A profile equal to a Port's value is never supplied as that Port.

**Continuation.** [Program B](consumer.py) was authored separately against the handle and bank alone. It independently decodes in two halves, performs a second genuine pulse and return, and gives the next reference $N(j)=j+y_j$ on success. For each actual name it also builds the literal lines $i\to y_i\to i+y_i$ and composes them. All three names differ, the adjacent pairings hit, and the junction is the very same Port. Nominal comparison with name $k$, followed by masking in the reading sort, gives

$$
A_k[i]=[j=i]\,[k=i\ \text{or}\ k=i+y_i].
$$

These are 63 separately addressable columns plus off. Forgetting their column labels gives only 42 different unordered pairs for successes. The next profile is computed from the pulses and tag, never from a terminal reading. The next live address is $j+M(b_j e,j+N(j))$. No gate depends on which instruction the host chose after a reading.

**Compositional scope.** For any finite family of safe, total profile expressions, evaluate each against its actual name and mask its result. For results outside $e^\perp$ first split off the $f$ component and mask that separately as proved in [the continuation law](CONSUMER.md). Sum, then repeat on the returned profile. This proves closure by induction for any fixed finite circuit of such calls. Reading outputs admit their own masks. A family of lines can remain distributed until observed. Effectful branches require a legal inactive operation such as the zero pulse, or an explicitly permitted restoration. This construction cannot selectively issue an irreversible external effect by performing all effects and hiding their outputs.

![The native and nominal interfaces](visual/interface.svg)

## 3 · Where a Port really is indispensable

**Rigidity theorem.** Fix the installed names and a checked, inlined program. Across successful evaluations of any single endpoint expression the original Port it denotes, if any, is fixed. The same holds separately for the two ends of a line. Success itself may depend on the data.

Inspect the archived Rust sources under `w/fundamental/rust/src` in the replay engine. The model creates named slots. A coordinate declaration `port(u,v)` allocates its own name, even if its geometry agrees with an old one (`engine.rs`, allocation near 514 and 1110). An alias follows its binding. Restricting a successful result by a guard cannot change the binding. The two-argument turn and generated sums have profile sort. The checker requires Port endpoints for `line` and original participants for the graph turn (`checker.rs` around 164, 539–592 and 735–769). Cases and observations do not eliminate into an input-dependent Port. Line construction fixes both ends, and a successful composition inherits the two outside ends. This is structural induction, including partial operations. Endpoint incidence and junction tests use actual identity (`engine.rs` around 1220 and 1450). [The Lean model](lean/Nominal.lean) proves the induction on this abstraction. The syntax inventory is a separate source audit.

[Aliases](consumer/Aliases.obl) has distinct $b,c$ with equal comparison rows. Lines $a\to b$ and $b\to d$ compose. Substitution of $c\to d$ fails. The columns distinguish $b$ and $c$. [Cast](consumer/Cast.obl.reject) tries the generated value itself and is rejected. Even perfect geometric identification of a unique installed row cannot change the sort.

**Smallest missing facility.** One constant choice works. With two different required old names on two successful inputs the theorem fails immediately for any proposed single Port output. The indispensable semantic capability is a nonconstant choice of installed identity. Restricted to a two-way request this is exactly a controlled binary choice of two old names. If made available on a live distinguishable bit, binary choice would suffice for any finite family by a decision tree. This is a characterization of the missing interface only. No such word is used. For binary switches alone a 63-source output cone needs at least 62 switches and depth six, since a connected binary cone with $m$ switches can have at most $m+1$ leaves and depth $d$ admits at most $2^d$. Prune one leaf of the full six-bit tree, retaining validity separately. A 64th explicit null alternative would take 63 switches. A controlled **issuer** for a single exclusive external call is a different requirement again.

**Attainable substitute and converse.** Under the shared bank contract, the handle at the cut has exactly 64 operational classes, witnessed by the 63 distinct singleton responses and off. Hence six bits are necessary without side information and sufficient. Testing a private return alone suffices to separate addresses across installations by setting the two incidences differently and using a spare seed to correct parity. If an arbitrary lift must be reconstructed, the extra lift bit matters. If an old identity has multiple identical lifts or the client uses a different naming convention, the installation agreement must be carried separately. No function of an unlabelled profile can distinguish a swap of indistinguishable names. The receipt is outside the handle interface.

## 4 · What an event record can certify

![Equal answers can have different provenance](visual/evidence.svg)

Fix a trusted installation, two separate ingress paths with exclusive opportunity per successful call, and a fresh record position for this invocation. Require the taps to observe the actual versions before and after the turn, with no write path from substitute copies. The trusted code runs exactly once on this position. Under these hypotheses the acknowledgement identity proves the following equivalence. An idle record means no change. Otherwise the recorded site and lane are exactly those that changed, and the answer is the site's returned bit. The relying operation must compare the decoded fields with its expected request. The data for that check must also be supplied. This is **conditional authentication by placement and custody**. It is a statement about the modeled slot transition.

With no side information there are $1+63\cdot2\cdot2=253$ distinguishable records. Every success is realized by appropriate actors, lane and private bit. So eight bits are necessary and $R$ attains them. Given the current nonzero handle, four possible histories remain and two more bits suffice. Keeping a handle wire and a complete receipt uses two physical slots here. The refusal record deliberately forgets the requested ingress. The input remains for exact reversal.

**Converses.** A missing event can leave the same echoed answer because the restored site was always available as actor. [Live](native/Live.obl) and [Suppress](native/Suppress.obl) differ at the actual tap. [Substitute](native/Substitute.obl) reroutes the tap to an equal-valued shadow. The first four presented values agree with Live. The independent internal probes distinguish the two. For any continuation restricted to the equal presentation and equal other inputs, induction on its operations gives equal observations. This rules out self-authentication even with unlimited computation. A trustworthy difference crossing the cut is necessary. One protected bit suffices for a binary occurred/skipped question at a known, once-used position. Protecting a full answer or a sequence requires protecting the relevant fields and freshness as well. The header, wiring and execution discipline are assumptions a native file cannot enforce against its replacement.

The same argument applies to the issuer. Lane 0 and lane 1 need genuinely different inputs or protected ingress wires. Setting a public lane bit merely records a claim. An imported receipt is replayable. With no trusted position or retained state even a perfect past record cannot distinguish a fresh identical call. The hot program retains the complete original 68-bit packet, actors and ingress until reversal. Packets 11089 and 11090 ($10\to14\to15$ for the latter) show why the endpoint receipt alone misses the junction. For these two alternatives at least one further bit is required. Arbitrary ordered histories require their own counts. No overwritten unknown bit or inherited actor identity is used.

## 5 · Exactly how much the routing policy reveals

![Conditional routing fibres and the number of additional observations](visual/routes.svg)

Assume $x\ne0$ and an actual observed $j=U(x)$, with $U=T_bT_a$ fixed but unknown. One further probe means an issued query of the same device on any chosen six-dimensional input with the **full** output profile available. A single private reply bit does not give this interface. The table gives worst-case additional probes for learning the entire action, even adaptively.

|First observation|Ordered pairs|Actions|Additional probes|Extra bits for the ordered pair given $x,j$|
|---|---:|---:|---:|---:|
|$j=x$|1,056|417|5|11|
|$B(x,j)=1$|80|32|5|7|
|$j\ne x$ and $B(x,j)=0$|16|8|1|4|

**Proof of multiplicity.** From $x$, 32 first actors fix it, and each of 32 hitting endpoints has one first actor. For a return there are $32^2+32$ possibilities. For a hit there are $32+32$ single moves and 16 common hitting intermediates. For a distinct silent endpoint only the 16 intermediates contribute. These sums use independence of the two distinct linear forms. The totals give $1056+32\cdot80+30\cdot16=4096$. Uniform multiplicities are counts, without assuming an issuer distribution.

**Distinct silent endpoint.** Put $d=x+j$. Both turns fire, $a+b=d$ and $B(a,b)=0$ since $B(x,d)=0$. Thus the two turns commute. Probe any $w$ with $B(w,d)=1$. Exactly one actor hits it, so $s=w+U(w)$ is that actor. Recover the whole action as $T_{d+s}T_s$, including its inverse by reversing the reconstructed operations. The two orders produce the same action on every input. No more than these two orders survive because the probe recovered the unordered pair. Hence eight actions are possible and one further query is necessary and sufficient. For $15\to26$ take $w=2$. Its answer 3 identifies the pair $\{1,20\}$. [LearnOne](native/LearnOne.obl) and [LearnSwap](native/LearnSwap.obl) reproduce all 63 outputs, invert them, then call B on the prediction $10\to31$. Two negative controls refuse the wrong first-observation classes.

**Positive endpoint.** Let $d=x+j$. Every compatible action has form $T_d T_h$ with $h\perp x$. If only the second fires take $h=a$. If only the first fires take $h=T_d b$ by conjugation. If both fire then $d=a+b$, $B(a,b)=1$ and $h=b$ by the same conjugation. Conversely all 32 silent $h$ work. Distinct $h$ give distinct transvections, including the zero identity. Strip the known final turn and consider the all-identity transcript. With fewer than five additional queries a nonzero $h$ perpendicular to $x$ and all queried vectors still exists. It gives the very same transcript, including adaptive query choices. For $j=x$ use identity versus $T_h$ directly. A basis completion of $x$ gives a matching five-query upper bound in both cases. [LearnFive](native/LearnFive.obl) replaces the pivot axis by $x$ using live masks and reconstructs each vector by linearity. Choosing the one-probe or five-probe program is itself a policy decision. The fixed five-probe machine incurs all five.

**Count of actions.** The independent [Rust enumeration](identification.rs) groups all ordered pairs by their six basis images. It gives 1,681 actions, one with 64 presentations, 1,008 with two and 672 with three. Subtracting the other fibres leaves $1681-32\cdot32-30\cdot8=417$. The counts agree at every entry. [Lean](lean/Identification.lean) verifies the structural factorizations and ambiguity. The table separates the costs of describing the action, giving queries and recovering actor order. For fixed $x$ and no supplied $j$, retaining the two original actor words, lane and private answer costs exactly 14 bits for all successful histories in this contract. Knowing the entire action still need not identify the actors.


## 6 · Undo after further calls

The linked machine copies its two producer outputs, clears its working registers by exact inverse, runs B twice with feedback and finally reverses all post-calibration register operations in reverse order. Every XOR or turn leaves its distinct source untouched and is an involution on the target. Consequently the reverse is defined even for a refusal. In the interpreter these are explicit single-assignment versions. The in-place interpretation, live work and retained outputs are separately priced in [the ledger](ACCESS.md). Copies taken by an outside observer are outside this inverse.

For a smaller cut that discards earlier registers, the following bounds explain why invertibility cannot simply be assumed. Partition the 63 addresses into triples $L,R,H$ by the lowest nonzero adjacent block 01, 10, 11 with higher bits fixed. There are 21 triples. $N$ sends $L,R$ to $H$ and $H$ to $R$. Thus $N^3=N$ and for every **known** positive depth exactly one extra bit suffices and is sometimes necessary to recover the original address. Record whether it was $L$. Recover the first successor by applying $N$ another $n-1$ times after $n$ calls and use the ticket. [TwoHop1](consumer/TwoHop1.obl) and [TwoHop2](consumer/TwoHop2.obl) give native examples and [Ticket](consumer/Ticket.lean) proves the iteration law.

With response-dependent feedback each member either stays or goes to its successor. For a fixed known private policy, the maximum number of sources per final address is as follows. Each cell gives the maximum alone and then with the **first** private answer retained.

|Bits on $L,R,H$|Depth 1|All depths at least 2|
|---|---|---|
|000 or 011|1 / 1|1 / 1|
|001, 010 or 100|2 / 1|2 / 1|
|101|2 / 1|3 / 2|
|110|3 / 2|3 / 2|
|111|2 / 2|2 / 2|

Enumerate the two allowed images of each member as in [the exact table](evidence/boundary.log). On three points every image after two steps lies on a cycle. Subsequent steps permute those images, preserving every fibre, including those refined by the first answer. This proves the table at unbounded known depths. A rank inside the surviving fibre is sufficient and necessary by injectivity. Without the first answer two extra bits can be necessary. With it one additional bit can still be necessary. This prices source recovery with the same known bank. An unknown depth, a changed bank or an obligation to reproduce every issued event changes the question.

## 7 · The typed obstruction survives perfect addressing

For a typed tree with ordered leaves $a_i$ and prefix $p_i=\sum_{k<i} a_k$, a literal realization with the same leaves and bracketing exists in the full installed bank exactly when

$$ B(s,a_i)=1+B(p_i,a_i)\quad\text{for all }i. $$

Indeed, the incoming point must be $s+p_i$. Conversely these hits realize the ordered edges. At a join with child sums $u,v$ and entry $z$, induction gives $B(z,u)=B(z+u,v)=1$. Typed positivity $B(u,v)=1$ gives $B(z,v)=0$, hence $B(z,u+v)=1$. The joined endpoints differ and remain nonzero. Affine elimination gives zero or $2^{6-r}$ starts for leaf rank $r$. On a smaller installation the visited names must actually be present. Any common symplectic relabeling, including $U$, carries solutions bijectively.

The typed tree $((1,2),(1,15))$ produces 3, 14 and then 13. The first and third leaves require $B(s,1)=B(s+3,1)=1$, impossible since $B(3,1)=1$. [NoStart](native/NoStart.obl) checks the typed positives and all 63 starts. [Routing](lean/Routing.lean) excludes every common two-turn repair. [Rust](check.rs) counts 6,720 with no start, 120,960 with four and 6,720 with eight among the 134,400 four-leaf typed trees. Every typed cherry has 16 starts. In the other direction, packet 11089 has actors 1 and 4, a silent pair. It is a legal literal join and fails the typed guard. The ten-leaf fraction 6.11159686% comes from [Blueprint 12 §4](../blueprint-contact/REPORT-12.md), without a new ten-leaf census.

## 8 · Complementary participation and policy identification

The [pinned manifest](peers/manifest.tsv) includes Origin 35–37 at `abee4abf4163173bb34f3970cf8d37a7c98df32e` and Observer material at `910784a0b4295e16e9ff8af03d473c9ba7bada44`. [Cross-replay](cross.sh) reproduces [these outputs](evidence/cross.log).

* In [Origin 35](peers/O35) let an actual $x\to y$ produce $z$. If $w$ met maker $a$ and $b$ is the other maker, $B(w,z)=1+B(w,b)$. Precisely one of $b,z$ is positive. A live reference to each candidate and their comparison can implement the complementary target by a mask. A required response, connectivity and continued participation are separate premises. [Origin 36](peers/O36) states the continuing-activity condition. Issuing a fixed finite list demonstrates none of these eventuality claims on its own.
* [Origin 37](peers/O37) has two schedules with first calls $(1,0),(1,2)$ followed by $(0,1)$ versus $(3,1)$. The third profile triples agree and one construction identity differs. The replay checks 4,096 aligned receipts and the 96-call native comparison. Across Complement, Erasure and Echo all 56 individual judgments fail when reversed singly. The shadow test here shows the same limitation at the physical tap.
* [Observer's five labels](peers/Policy) give exactly 424 compatible laws as bare equations. Under the known actual question policy all 50,592 projected five-label messages isolate one law each across 499,968 contexts. Each still permits 2–30 law/chart contexts. The atlas recomputes a seven-context example. The full lists also isolate the law directly. The five labels are a projection of a longer acquisition. A decoder relying on the issuer has to be given that policy and a reason it was followed. The replay includes the independent enumeration and Lean leakage lemma.

This is the practical boundary. A fixed circuit can deliver a reference, use its returned bit in another call and restore its own working state. Inferring a policy from real queries needs access to those queries. Identifying an occurrence needs a protected difference in the actual history. No terminal observer, equality of profiles or compiler convention creates that difference.

