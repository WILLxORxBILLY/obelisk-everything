# 40 · Did the write return to its source?

[Interactive atlas](resident/index.html) · [Seven plates](resident/evidence/plates.pdf) · [Proof status and replay](resident/ATLAS.md) · [Assignment](resident/peer/FOCUS.md) · [Publication](releases/README.md)

An equal-valued copy defeats every experiment in which the resident only supplies an actor value. There is a stronger operation already expressible with turns. Let the first comparison control a write **to** the returning resident. Take the result from the change at the original recipient, then undo. A write diverted to an equal-valued decoy leaves the original unchanged. The challenge and the numerical product now have the same data path.

This needs continuing access to the original writable positions. It does **not** require a correct return selector, a lack of aliases, a frame index, a private history flag or an oracle giving the product. The distinction is relative to the first bank. Moving all observations with an equal copy is still fatal to an absolute claim.

## 1 · The joint realization criterion

Use the [finite joint history model of Report 39](REPORT-39.md). Fix the actual legal transitions, initialized possibilities, observed letters, controlled resources, demanded answers, joins, inverses and visible round boundary. Include all allowed silent alternatives. Keep hidden roles in the analysis only. The following refines that theorem into tests for a reusable elementary comparison.

1. **One exposed operation.** At every admitted call cut, the same executable operation and its actual continuations must supply the specified answers on every reachable joint row. For a public bilinear comparator in a common separated chart $g$, extract $C(x,y,z)=g(M_xy,z)$. Check trilinearity, symmetry, diagonal calibration $C(x,x,z)=g(x,z)$, and idempotence on a spanning basis and its pair sums. These are tests of one function, including the reuse of the actual result. If that function has only a partially observable specification, require a common legal extension fitting every observation and every demanded future. For a claim of *unique identification*, all survivors must agree on the demanded geometry, up to the allowed common relabeling.
2. **The actual source.** Demand equality of the reconstructed atoms to the contributions in the specified physical installation, and demand the specified bindings of occurrences. For every accepted cut, take two compatible histories with the same delivered record. There must be no history in this fibre lacking a demanded attachment or transfer. Equivalently, for each forbidden source history, intersect the plant with a monitor recognizing that history and require its accepted releases disjoint from the claimed releases. These monitors are proof variables, never controls for the apparatus. Sections 2–3 replace this semantic test by finite algebraic tests for concrete physical classes.
3. **One legal choice.** In the same search, impose one preparation relation, one decoder on the permitted record, one physical prescription per available instruction, genuine sharing at aliases, and the transposed obligations for its inverse. On a choice fibre intersect the sets of permissible complete continuations, including all coupled roles. An empty intersection rules out execution even if every numerical result is right. Require equivariance where orientation is absent. On hidden hardware with limited state include that controller in the plant. No separate choices of encodings, input histories or table entries for competing programs.
4. **Conditional service.** From the prepared supports apply the [recurring service test](ground/Service.lean) with violations above losing. On boards of compatible histories start $D_R^0=\varnothing$. Admit a board in $D_R^{j+1}$ if an available action has nonempty outcomes on every possible state, every unpaid successor belongs to $D_R^j$, and every verified renewal returns to $R$. Require each initial board in $\nu R.\bigcup_j D_R^j$. This assumes finite sufficient state and observable renewal. If there is no controller choice, test all actual transitions. Infinite unpaid silence is a loss. Only observations actually delivered can select a next action.

**Theorem.** For this contract, existence is equivalent to one assignment satisfying all four clauses. Clauses 1 and 2 can be discharged together by the rooted experiment below under its stated fault class. An apparatus certified only by the ungrounded equations of clause 1 cannot in general discharge clause 2.

**Proof.** From an execution take its reachable joint rows and its actual stable product, ports, controls and return obligations. Its product has the displayed atomic expansion, so every listed reuse test passes. Independent certification rules out each bad fibre. At each history its actual policy is a common choice. Finite branching bounds the depth to the next release on a winning residual tree, giving the postfixed inclusion. Conversely, the [packet proof](resident/peer/Reuse-rigidity.md) applies to the one candidate in clause 1. Pair expansion gives commuting multipliers, hence associativity. The finite Boolean algebra of idempotents has disjoint atoms spanning the space. Metric invariance kills distinct cross terms and nondegeneracy gives norm one on each atom. This is the unique unordered frame. No supplied unit is required for this argument. The finite counts below **do** use a prior unit calibration. Clause 2 identifies those atoms and operations with the required physical roles. Clause 3 allows induction through each actual use and its reverse without changing implementations. Least inner ranks decrease until renewal and the largest invariant region allows another round. This constructs a strategy only under the stated selection capabilities. The physical restrictions must hold on every joint successor, including new external inputs. A test on a few calls cannot by itself assert that the next call belongs to this class. ∎

The genuinely new reductions are below. In particular the proof does not use the fact that an unissued interaction might never start as a substitute for testing its attachment.

## 2 · Write-back comparison

Take the full separated setup of [Dynamics](ground/peer/Action.md), $L=FF^\top B$ with first residents $v_i$ the unknown columns of $F$, and $g=(LB^{-1})^{-1}$. For physical arguments $x,y$ put $a=F^\top Bx$, $b=F^\top By$. Thus the public inputs for the meet are $Lx=Fa$ and $Ly=Fb$. Let $u=L^{-1}\operatorname{diag}(LB^{-1})$ hit every resident. The diagonal is $F\mathbf1$ over the binary field. We assume full public calibration, exact access to the specified source positions and sufficient work space. These resources are separate from learning the frame.

### Actual incidence, including bad routes

A bank step starts and ends at the same $n$ root positions. At its start obtain one comparison at each root. The pulse from root $i$ travels to at most one position $f(i)$, possibly to no root at all. Inputs can collide. We allow omissions and equal decoys. The routing is fixed across this certification and the claimed continuation, or must be checked again under a contract that forces the tested relation to persist. In the generalized linear model write $H_{ji}$ for the parity of visits to root $j$ by pulse $i$. No other writer, fabricated pickup or relocation of every root tap is allowed in the positive theorem. These restrictions are falsifiable by extra instruments but are not consequences of F18.

**Construction entirely on profiles.** Write $\delta_s z=T_s z+z$. Generate $\delta_u(\delta_{v_i} y)=b_i u$. For nonzero $x$ choose a public $q$ hitting $u,x$. The linear constraints are consistent whether they coincide or are independent. Then $\delta_x\delta_q(b_i u)=b_i x$. For $x=u$ use the first result directly. The actual routed call is
$$
                   w\longmapsto T_{b_i x}w.
$$
It changes the destination by $b_i B(x,w)x$. All such writes at that root compose by XOR since $B(x,x)=0$. Pre- and during-write differences against $q$ give
$$
 \delta_q(v_j')+\delta_q(v_j) = m_j q,\qquad m_j=a_j(Hb)_j.
$$
Reverse the visits while retaining these probes. Then $\delta_{v_j}\delta_u(m_j q)=m_j v_j$. Aggregate these contributions once. At $x=0$ the numerical answer is identically zero and supplies no occurrence evidence. At nonzero $x$ this proves
$$
                    \boxed{Y_H(x,y)=F\,\operatorname{diag}(a)\,H b.}
$$

There is no receipt stored at a different address in place of the numerical effect. The pre-read, held versions, continuing root access, temporary registers, routing, aggregation and issuance all cost resources. A declared source in the evaluator is an argument. In hardware each successive register version must belong to the designated ongoing position. A reader following the moved copy violates that premise. The [native word](resident/write.py) implements the formula, the projection, a common decision and a fresh reuse on the live product.

### Exact price of the added witness

For a known frame in the at-most-one-return model let $k$ unit-selector calls carry launch patterns $b^{(l)}$. Let $s_i$ be column $i$ of the resulting $k$-row binary table. Compare each returned vector with $Ly$. The following are equivalent.

* Every passing routing returns each pulse to its own actual root.
* The $s_i$ are distinct and nonzero.

An empty root gives zero, so all roots must be occupied. At most $n$ visits then force exactly one incoming visit per root. The delivered column identifies its source. This uses no rule at all for multiply occupied roots, provided the full observations faithfully expose the per-root singleton and empty results. In the additive circuit the invertible $F$ provides that implication. Conversely a zero column permits deletion, and identical columns admit a transposition. [Lean](resident/Binding.lean) checks the finite argument with arbitrary aggregation on collisions. Thus the sharp price is $\lceil\log_2(n+1)\rceil$. The lower bound holds on the honest path even for adaptive, non-unit selectors since deleting a silent source or interchanging identical columns leaves $Hb$ unchanged on every question. For a known bijection with no omissions, zero is allowed, giving $\lceil\log_2 n\rceil$. These are aggregate calls under a specified interface, not scalar output bits.

If the physical contract instead permits arbitrary binary fanout, $H$ can be any binary matrix. Equality on all inputs is equivalent to $H=I$ and determines parities only. At least $n$ full returns or $n^2$ linear scalar returns are necessary and sufficient when the frame is known. Along the honest path fewer rows leave a nonzero linear perturbation of $I$. Unit-selector basis inputs suffice. For either of two unknown distinct frames with common $L$ **and** mandatory frame identification, these prices become $n+1$ full returns (even adaptive) and $n^2+1$ fixed linear scalar returns. With only $n$ returns every call on an honest path would have to have rank $n$ in $H$, hence $a=\mathbf1$ and no frame information.

**Scope of the scalar fanout claim.** For a fixed linear scalar panel, rank $n^2$ on each frame with $n^2$ answers would make both maps surjective onto the entire answer space, contradicting disjoint acceptance. With adaptation and frame-specific rank loss on the other branch, that surjectivity argument cannot be used. The $n^2+1$ result above is for **fixed** scalar panels. The upper construction first probes $H$ at the unit, then uses a distinguishing scalar. An unrestricted adaptive bit lower bound of $n^2$ follows on each honest path. Extra pairs of visits or an invocation followed by inverse can destroy historical fidelity at any width.

### Simultaneous attainment on both blind positive-frame pairs

The paid requests below use ambient integer coordinates. No entry depends on the hidden frame. The integer row masks of $B$ and the frame conventions are [pinned here](ground/peer/Action.md). The final product of each panel has a non-unit selector.

| Contact graphs | Ordered calls $(x,y)$ | Honest E | Honest U |
|---|---|---|---|
| 5 / 9 | (15,43), (15,39), (18,58) | 53, 58, 18 | 53, 58, 29 |
| 12 / 20 | (255,50), (255,49), (255,162), (113,58) | 218, 229, 211, 80 | 218, 229, 211, 92 |

In either installation the prefix ending just before the last call here has nonzero code at every root. For rank six the unit prefix gives $1,2,1,2,3,3$. For rank eight it gives $6,5,2,1,5,2,7,7$. Thus a passing prefix forces a permutation with just three independent pair swaps. In increasing order of the [eight possibilities](resident/price.json), the last vectors are

| Rank | E | U |
|---|---|---|
| 6 | 18, 2, 16, 0, 22, 6, 20, 4 | 29, 13, 16, 0, 22, 6, 27, 11 |
| 8 | 80, 16, 112, 48, 64, 0, 96, 32 | 92, 28, 119, 55, 65, 1, 106, 42 |

Only the first entries are genuine and neither can occur in the other list. This proves **three and four** respectively, fixed and adaptive. The last challenge simultaneously identifies the actual frame. This price includes neither a prior unit-panel exercise nor a factor oracle.

**Exact scalar compression for that fixed rank-six panel.** Read each vector with the dot masks $(1,4,10,32)$, $(7,8,32)$, $(1,2,4,16)$ respectively. Each is a physical comparison after the public $B^{-1}$ conversion. The little-endian blocks are $(11,7,10)$ and $(11,7,13)$. Accept these only. The eleven bits are sharp for fixed linear projections taken separately on these three returns.

* The last return, conditional on the first two correct, takes every value in a three-dimensional subspace for each frame. Fewer than three bits permit a within-frame collision with the honest answer. Exactly three would cover every output in both frames. Thus four are necessary.
* For the first two, keep the last full vector. For each frame form the exact set of triples by XOR-adding each source's seven possible individual contributions, tracking multiplicities. Each has 15,605 distinct words on $7^6$ routings. No kernel product $K_1\times K_2\times\{0\}$ may contain a nonzero difference from either legal transcript to any other word. Enumerate first subspaces inside the allowed differences and second subspaces compatible with every first vector. Counts by total dimension 0 through 5 are $1,42,337,643,228,18$, none larger. To enumerate a binary subspace branch on its smallest nonzero integer $j$ and recurse on the members with its leading bit clear whose translates by $j$ also qualify. These are exactly the smaller coset representatives. Thus at least seven earlier bits are needed. [Exact checker](resident/price.py) tests the final compressed prescription against every assignment. A freely encoded terminal verdict needs only three symbols if evidence can be discarded. These are different costs.


## 3 · When two wrong routes hide each other

Allow arbitrary fixed functions $H,P$ of a whole binary lane word before and after the actual masked writes, with visible operation $P D_a H$ where $D_a b=a\land b$. No side wire. The mask acts at the **actual** resident in this chart. The unit test $PH=I$ makes both functions permutations by finiteness. Every exposed operator is now idempotent, even if both wires are wrong. Thus reuse alone can become completely uninformative. Diagonal calibration $P D_b H b=b$ implies $H b\le b$ pointwise. Following its permutation cycle forces equality everywhere. Both routes are identity. [Lean](resident/Binding.lean) proves the cycle argument for arbitrary index types with finite orbits. The full diagonal after the unit is sharp among diagonal-only questions, excluding the redundant top. If any other $b$ goes untested, exchange it with the top and undo the exchange afterwards. All other diagonals pass.

**Fewer whole operators.** In a known true chart, require $P D_a H=D_a$ for a list of masks after unit agreement. Write $s_i$ for the signature of index $i$ across masks. Then both mixers are forced to be identity iff **no signature is the intersection of any collection of the others**, including the empty intersection (full). For linear mixers the test reduces to distinct signatures.

Indeed $H$ must commute with those projections. In the unique square-free binary polynomial for $H_i$, every monomial on a set $S$ must have $\bigcap_{j\in S}s_j=s_i$, by comparing coefficients after each projection. A violation of the criterion permits the involution adding that monomial to coordinate $i$ with $i\notin S$. Otherwise every surviving monomial contains $i$, so $H b\le b$ again. The linear case permits only degree one. If the candidate masks have to be generated by name, this is a calibration price after obtaining an applicable frame chart, not a blind mask oracle.

Complementing signatures turns the condition into forbidding unions of other members. [Independent enumeration](resident/obstructions.py) gives maximum sizes $1,2,4,7$ at one through four masks. Thus six coordinates need four and eight need five. All two-element absence sets on five positions give ten columns for the latter upper bound. All 40,320 reversible mixers on three coordinates were also checked directly against all 256 mask families. The reduction includes nonlinear bypasses that a linear commutator calculation would miss.

**What standard echo buys.** [Our second circuit, proof and controls](resident/native/README.md) directly use $T_v,T_x,T_w$ on a held signal. For return permutations allowed to change with the selector, idempotence and $M_a a=a$ per selector suffice for its correct numerical meet. The reason is that a partial permutation matrix can be idempotent only on fixed nonzero columns. Even with input-dependent permutations, singleton sparsity, commutative bilinearity and calibrated singleton diagonals suffice. Three moving lanes already give a failure of the weaker slice test. A nine-edge calculation changing the return at selector 16 reproduces the whole five-edge record while passing every slice idempotence test. A copied actor passes the genuine numerical panel.

[Integration 18](resident/peer/Paired.md) isolates arbitrary fixed return **profiles** by raw echo differences. [Blueprint 17](resident/peer/Pilots.md) uses two probes with truthful local version access and fixed paths. The hypotheses and counted resources differ from §2. Equal-profile token substitution survives both value tests. Our added evidence is the dependence of an original **writable** state on the return leg. [Origin 44](ground/peer/Origin44.md) can independently establish equal contributions in a saturated two-bank circuit by reciprocal omissions. This can establish an internal shared update, but a copy of both banks still satisfies the equations. The unit and diagonal proof above handles common pre/post mixing under its own path restriction.

## 4 · A joint certificate with actual repetition

The [pinned proof](resident/peer/Reuse-rigidity.md) and both original finite scripts were replayed. [Independent enumeration and proofs](resident/scalar/README.md) construct the 1,024 forms as alternating defects annihilating the unit and check them against all orthonormal frames. There are 52 basis survivors and 32 actual frames. The 20 others are oriented odd triple splits. [Blueprint 17](resident/peer/Adversary.md) independently studies the link classification. [Origin 47](resident/peer/Origin47.md) exhibits two positive overcomplete rivals in the particular physical rank-six bank. None of the twenty is a six-column elementary frame. The [six scalar identification result](resident/peer/Source04.md) of Papers 04 does not require a repeated discrepancy in every rejected run.

Now require every refusal to include **an observed scalar discrepancy** on reusing the very same output under the same selector, and every accepted run to exercise a repeat. The exact price on the fixed 52-case population is **eight fixed or six adaptive product calls**. Normalize each first bit by XOR with the reference meet. Ask $(1,2,4),(3,5,8),(3,9,16),(5,9,17)$. If the first three answers agree use $(21,3,12)$, otherwise $(3,12,17)$. Repeat that final selector on its actual first result and compare with the same reader. The five first bits code all 32 frames. Every false form shows an actual discrepancy in this selected repeat. Six bits are necessary for 33 outcomes. With seven fixed calls one would need exactly five informative first calls and two repeats, but each balanced first bit can expose at most eight of the twenty through its repeat. See [the exact enumeration, attaining fixed word and Lean checks](resident/scalar/README.md).

If the adversary instead chooses a fresh false product *between* chains, witnessing failure on every bad run is impossible. Exact identification or refusal from the transcript still costs **seven**, fixed or adaptive, with a repeat required on the good path. A switch *inside* the last chain, form 7 to 25 with the actual intermediate 61 preserved, defeats that program. These are different promises about operation continuity. These query prices exclude obtaining the basis promise, physical routing and a live gate compiler. In particular they do not beat [the ten-bit bound](resident/peer/Certification-gap.md) on unconstrained calibrated rank-six forms.

### An exact reduction to Papers' Theorem J

Here is a coupled model where the global association condition **is** failure of reuse. It gives a different experiment from [Papers 04's independent product example](resident/peer/Papers04.md). Use the same 52-case promise and define
$$
 q(x)=\langle (M_x^2+M_x)3,12\rangle .
$$
This is quadratic on binary vectors by linearity of $M_x$ in $x$. It vanishes at all six axes and the unit by the promise. Write its pair coefficients $q_{ij}=q(e_i+e_j)$.

**Claim.** On this population $q=0$ iff the entire product is reusable. In fact $q(7)$ and $q(21)$ suffice, and no one evaluation suffices. There are precisely 360 ordered input/reader pairs that give a faithful single quadratic in this way.

For a false split $A,B$, each of size three, write $P_Ax$ for the restriction to $A$ plus its parity times $A$. The [split identity](resident/scalar/README.md) makes the defect pairing against $y,z$ the determinant of the two rows $(P_Ax\cdot y,P_Ax\cdot z)$ and $(P_Bx\cdot y,P_Bx\cdot z)$. Color each position by its two bits of $y,z$. As $x$ varies the rows independently span the within-triple color differences. A monochromatic triple defeats the contraction. Otherwise it fails exactly when both triples lie in parallel two-point lines. With all multiplicities at most two there are just two possibilities. Multiplicities $2,2,1,1$ can be split along parallel lines each containing one double and one single. Multiplicities $2,2,2$ cannot, as each line carries even mass. The latter gives $4\cdot6!/(2!)^3=360$. The pair $3,12$ has these multiplicities. [Lean](resident/Patch.lean) checks the two chosen evaluations on every split. Any one $x$ is constant on some triple, killing that whole test. [Independent direct matrices](resident/obstructions.py) give 12 nonzero quadratics of evaluation weight 16 counting multiplicities, eight of weight 24, and 32 zeros.

Use [Theorem J](resident/peer/Joint.md) with $W=B=\mathbb F_2^6$, one identity slot and directions $e_0,\ldots,e_5,\mathbf1$. Then $A=\mathbb F_2$, central quotient zero. Inflate the explicit trilinear sign exponent $\sum_{i<j}q_{ij}x_i y_j z_j$ from $B$. Each local patch sees the trivial cochain because the formula vanishes on its generating triple. Even the full slant commutator is blind, since third differences of a quadratic vanish. A global nonvanishing phase product implies $q=0$ by taking the diagonal in the associativity equation. Conversely zero gives the trivial associator. The remaining seven relative signs must be $b_i=h\cdot w_i$ for one $h$. Necessity follows by bilinearity of the commutator of the global projective class on this abelian group. Sufficiency is explicit via the sign cocycle $(-1)^{a(h\cdot y)}$ on $(a,x),(a',y)$. The very same $h$ implements these comparisons $C(h,w_i,\mathbf1)$ in the calibrated Boolean product.

Thus one common Boolean product, selector and phase class exist precisely for the two vanishing evaluations **and** even sign parity. All proper sign subfamilies extend. In J's separate tariff each sign requires a single handle costing three replicas. Worst decision price here is **23** for two diagonal evaluations plus all seven signs. On the all-zero path every sign is needed and a single diagonal misses a split. If computing the diagonals by repeated product calls instead, charge four such calls in addition to the signs. The map is a constructed reduction of obstructions with a specified phase presentation. Arbitrary phase systems, scalar multiplication on other supports and physical phase access are outside that implication.

## 5 · A common receiver can cost less than a sharp record

[Full proof and checks](resident/sector/README.md). In the opposite-sector experiment of Report 39 let odd $k$ axes have common radius $t$ and sector masses $p<q$. An isometric encoder sees the task through a specified partition. A single program-controlled quantum channel receives the program and signed payload, with the sign withheld from the encoder. For worst half trace error $E\le t(q-p)/k$, put $\rho=(q-p)/(1-p)$ and $\eta=E/[t(1-p)]$. The exact least matched reference leakage with full axis access is
$$
 (\sqrt{\rho-\eta}-\sqrt{(k-1)\eta})^2/k.
$$
Every common processor induces one measurement of the program by resolving its opposite-sector Kraus components into joint sign spaces and assigning each to a flipped axis. This supplies simultaneous bounds on probabilities of harmful versus useful transfers. A Cauchy–Schwarz estimate on the same measurement bounds protected leakage. A coherent controlled mixture attains it. [The proof](resident/sector/README.md) supplies the sharp formula for arbitrary source partitions and the dimension at equality.

At $k=3,t=1,p=1/2,q=3/4$ relate tasks to installations E,U,U. An actual frame bit splits one from two. Exact conversion costs **1/6** protected leakage with all task information, **2/9** with coherent control by that one split, and **4/9** if the split must remain sharply readable. Constant information forces error at least **1/12**. The 4/9 value agrees with [Receipt](resident/peer/Receipt.md) at zero error. The 2/9 task has no obligation to decode the control itself. As in [Entropy 34](resident/peer/EntropyBinding.md), retaining a distinguishing intermediate can change the price. In §2 the honest unit responses are common, but the final vector distinguishes the frames. Coherent uncomputation and quantum access to the split are additional requirements. Neither the classical tape nor a copied scalar supplies them automatically.

## 6 · What executed

[Source compiler](resident/write.py) · [Exact ledger](resident/write.json) · [Positive and reversed controls](resident/evidence/checkout.log) · [Second, positive-actor echo circuit](resident/native/README.md)

The primary rank-six word uses the 11 projection bits for a live two-flag decoder, converts the final product by $L^{-1}$ through projected axes, and actually reissues the selector on that operand. It exercises the repeat on every trial, exposing it separately from the two flags. Rank eight uses all 32 projection bits. A wider test harness compares every diagnostic sample and every restored slot on a basis. Correct flags are judged by the native Force statement, with its reversal required to fail. The deployment view is narrower.

| Forward plus reverse, honest | Rank 6 | Rank 8 |
|---|---:|---:|
| Axes, primary, decoy positions | 18 | 24 |
| Independent header pairs | 153 | 276 |
| Peak slots including nil | 309 | 577 |
| F18 turns | 624 | 1,152 |
| Sums, plus one nil formation | 1,256 | 2,386 |
| Distinct directed addresses | 652 | 1,233 |
| Changed destinations E / U | 1,230 / 1,316 | 2,408 / 2,584 |
| Peak distinct simultaneous profiles E / U | 20 / 26 | 29 / 34 |
| Five-byte instruction tape | 9,400 bytes | 17,690 bytes |
| Direct sequential pointer through halt | 11 bits | 12 bits |
| Diagnostic projections plus two verdict bits | 2,268 | 5,608 |

Slot allocation includes copies, temporary recipients and work for reversal. The compiler is straight-line, with total F18 including zero and possibly singular actors. It is not a positive-only construction. Rank-eight $u=255$ has charge zero. The separate echo circuit uses positive nonzero actors. Neither implementation gives an intrinsic instruction issuer. Charging setup, holding and transport as actual hardware beyond these addressed-register counts needs a specific machine.

The 24 write runs and 14 echo runs include reversed judgments. A single diverted equal copy, alias, skip, early undo or fixed swap fails the write panel. Moving **all** root roles and readout together passes. Three visits give the same effect as one. A swap only on the first call between equal first bits passes, and a diversion after acceptance changes the later nine-edge result from 29 to 16. Every slot restores. These are constructive limits on scope, including actual inverse and continuation.

**For the other branches.** A continuing root difference is enough in the one-visit model. It replaces a supplied source label with a specific operational resource. A proof of atom geometry alone, an algebraically valid installed simulator, a verified first transfer, and a source-authenticated repeated comparison have distinct acceptance sets. No one of the first three entitles a later program to assume the fourth.
