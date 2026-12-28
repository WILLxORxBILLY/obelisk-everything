# Can the packet supply its own eight occurrences?

[Reading copy](Packet.pdf) · [Earlier study](../README.md) · [Lean replay](lean.log) · [Finite checks](packet/check.log) · [Native checks](native.log)

**Yes for the distinctions, conditionally. No for the joint claim that the primitives force their weights and wiring.** The [first construction](../crossing/README.md) split the unique curved history using three extra bits. Here three observable bits come from the packet's own signed glides. Each matters to a later question. No new case labels are needed. But the same permitted histories, probes, successors, and conditional sign experiments support different laws over histories.

### What the first crossing forces

There is a stronger implication than the original divisibility result. Fix **286 distinct flat covers** and the single curved baseline in the cyclic packet. The observer can distinguish the covers. On the baseline the additional record can be **any function** of its twelve internal signs. Require it to preserve the expected squared prediction losses on the specified placement tests. A fair binary intervention on early signs acts trivially when no early event occurs. Count each attained context once.

If the resulting comparison lies on **any positive capped first crossing**, then it has exactly 294 contexts. Precisely eight are curved. The switch changes the answer on every curved context and nowhere else. Up to a global complement, the flat counts are 269 and 17. None of the number eight, the pivotality identity, the minimum size or the crossing coordinates is assumed in [the Lean implication](Connector.lean).

$$
(M,N_0,N_1,F)=(294,269,17,8), \qquad (d,U,r^2)=(6/7,4/147,16/21).
$$

Under the same test, **three packet blocks are necessary and sufficient** for a positive uniformly counted crossing when the baseline distinctions come only from early signs. The [three-block instance](packet/README.md) attains the result. This is a statement about a chosen family of tests. The packet archive does not require every observer to have these tests.

### What is still supplied

The counter equations supply no sign record. The [prediction experiment](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/prediction.md) separately supplies independent fair internal signs conditional on a history and an allocation. A history prior is absent. Counting distinct responses once changes the weight of the baseline relative to counting histories once. In fact the latter convention with 287 histories **cannot reach any positive first crossing** using any finite number of additional independent fair bits in the fair-switch model. This holds even if we drop the proposed pivotality identity.

The [register](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md), [formulation](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md) and [trace](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) distinguish questions, available actions and selection. Enlarging the menu can even destroy the construction. One unrestricted [F18 turn](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) before a sign probe suffices to exclude **every** nonconstant sign record that must leave the same prediction tests unchanged.

## What an observer can retain without changing the prediction test

The [three-port classification](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/ThreePorts.lean#L20-L43) has one all-early history and one all-late history for each indexed exact cover. For $q>0$ blocks, [the early count](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/Early.lean#L63-L79) is $k=4q c$, with $c$ the common firing bit of the $c_j$ packets. There are $6q$ sites. The [per-history calibration](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/Bridge.lean#L32-L58) gives $\mathcal J=12(k/(6q))^2=16c/3$. All sites and radii here belong to the stated prediction model. No physical law is inferred.

**Why the tempting one-block answer fails.** Four fair signs give sixteen paths. Hide one and expose the other three. The eight prefixes each have conditional mass $1/8$. But at a concentrated site write their signed sum as $s$. The endpoint of the four-glide walk is $T=s\pm1$. The unconditional moments $(ET,ET^2)=(0,4)$ become $(s,s^2+1)$, with $s=\pm1,\pm3$. The very predictor used to obtain the curvature had averaged out these signs. Conditioning it on the prefix changes the experiment.

Even counting eight distinct future states requires care. If only the composed raw port at one site survives, three glides leave the four sums $-3,-1,1,3$ with multiplicities $1,3,3,1$. The [raw port](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/prediction.md#L5-L16) depends only on the sum. Appending the same glide word adds the same amount. No such continuation recovers the missing order. At separate named sites with loads $m_j$ the number of endpoint arrays is $\prod_j(m_j+1)$, giving four, six or eight according to placement. The concentrated placement is explicitly allowed.

**Test for the same prediction problem.** Work on the curved history. Use a record of named signs independent of placement. For each attained record require equality of expected row loss before and after disclosure for every admitted allocation and prediction. This stronger test protects the entire decision problem, including the optimum. Equality of one reported curvature number alone does not imply it.

At a site receiving a subset $S$ of glides, put $t=\sum_{i\in S}\epsilon_i$. The original coordinates give loss
$$
(x-t^2)^2+(y-2t)^2+(z-t)^2
=x^2+y^2+z^2-(4y+2z)t+(5-2x)t^2+t^4.
$$

Assume a menu that can put each $S$ together, the others at singleton sites, using zero predictions elsewhere and $(0,0,0),(1,0,0),(0,0,1)$ in turn at that site. These fit in $6q$ addresses. Differencing the predictions tests the first and second moments, then the fourth. Expanding on one, two and four positions gives the exact criterion, separately on **each** record fibre,
$$
E\left[\prod_{i\in A}\epsilon_i \,\middle|\, R\right]=0
\quad\text{for all } |A|\in\{1,2,4\}.
$$
The converse holds for any placement menu since repeated signs square to one. [Proof and hypotheses](loss/README.md) · [Lean equivalence](loss/Loss.lean). The original minimax result requires fewer placements. A different loss with a mixed linear-quadratic term could detect third moments.

## Why eight and local pivotality are forced together

On the $k=4q$ curved signs let $\mathcal B$ be one nonempty record fibre. Its conditional law is uniform because the internal signs are fair. Choose $x\in\mathcal B$ and put $Z=\sum_i x_i\epsilon_i=k-2\,\mathrm{dist}(x,\epsilon)$. Changing coordinates by fixed signs preserves the zero moments just proved. Thus
$$
E_{\mathcal B} Z^2=k,\qquad E_{\mathcal B} Z^4=3k^2-2k.
$$
For any polynomial $P(w)=(w-a)(w-b)$ nonnegative at the possible squared correlations, the single contribution from $x$ gives
$$
|\mathcal B|\,[3k^2-2k-(a+b)k+ab]\ \ge\ P(k^2).
$$
This uses every attained class, including classes of a nonlinear record. Choose consecutive possible squares for $a,b$.

| Early signs | Roots | At the center word | Mean | Minimum fibre size bound | Maximum class count bound |
|---|---|---|---|---|---|
| 4 | 0, 4 | 192 | 24 | 8 | 2 |
| 8 | 4, 16 | 2,880 | 80 | 36 | 7 |
| 12 | 4, 16 | 17,920 | 232 | 78 | 52 |

Let $C$ denote the number of curved classes. A context $R$ consists of the retained history and its sign record. Flat histories have the empty early word. Require a binary answer determined by context and the fair setting. On flats the switch cannot be read separately from its action. Let $F$ count contexts whose answer changes, so **only $F\le C$ has been used**. For the answer $Y$, put $X=(-1)^Y$, $d=|E X|$, $U=E\,\mathrm{Var}(X\mid R)$ and $r^2=d^2+U$. Counting each context once gives $d=A/M$ and $U=F/M$, where $A$ is the absolute difference between the two forced counts. The first crossing $64U=3r^4$ and the cap $r\le1$ give
$$
3(A^2+FM)^2=64FM^3,\qquad 64F\le3M,\qquad M\equiv A+F\pmod2 .
$$
The [earlier theorem](../crossing/Crossing.lean) gives $8\mid F$ and $M\ge294$ for $F>0$. The first two rows are impossible regardless of how many covers the instance has.

For three blocks and 286 distinct flat histories,
$$
294\le M=286+C\le338,\qquad 8\mid F,\qquad 0<F\le 3M/64<16.
$$
So $F=8$. The integer shell now leaves only $M=294,A=252$. [Support.lean](Support.lean) brackets $512M^3$ strictly between successive values of $3(A^2+8M)^2$ for each $295\le M\le338$ by kernel arithmetic. At 294 the solution is exact and unique by monotonicity. Hence $C=8=F$. Every curved class must respond. This proves the local identity $Y(i,0)\oplus Y(i,1)=c_i$ **without inserting it into the hypotheses**. [Connector.lean](Connector.lean) carries the conditional loss statement through this conclusion.

## Attaining the bound with the packet signs

Use the [cyclic three-register instance](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/hardness.md#L19-L37) with three blocks. Number the nine elements from zero. Choose indexed triples $012,345,015,234,678$ with multiplicities $269,1,17,1,1$. These are input parameters chosen to attain the sharp counts. Each triple has all three colors. Every cover includes $678$ and either the aligned pair $012,345$ or the mixed pair $015,234$. Thus the flat answer “does any selected triple cross blocks?” distinguishes the two counts without choosing 17 names from a symmetric list. A one-block instance with 286 copies of the same triple has no such relabeling-invariant designation.

Use the sign of each early packet's **internal glide**. These signs are distinct from the optional signed charges in the separate packet variant. Named access before summing the glides is a condition of this construction. Write $b_i$ for the negative-sign bit on $z_i$, and $a_j$ for that on $c_j$. Define
$$
v_j=b_j\oplus b_{j+3}\oplus b_{j+6}\quad(j=0,1,2),
\qquad h=a_0\oplus a_1\oplus a_2 .
$$
These are four disjoint triples. Keep the first three readings. Their eight patterns each have 512 preimages among 4,096 equally likely words. For each pattern 256 have each $h$. Flipping any one $c$ glide exchanges the two hidden settings without changing the visible record. On flat histories there is no early glide. The two commands act identically there. We never infer two distinct flat paths from those commands.

**Preservation.** A sign product on a partially used triple cancels by flipping a used and an unused member. A free coordinate cancels by its own flip. Thus the only surviving products have supports that are unions of whole recorded triples. No nonempty union has size one, two or four. The complete prediction experiment survives even disclosure of $h$.

**Why parity?** If a nonconstant local reading on three signs must pass those tests, the indicator of each of its nonempty fibres has vanishing Walsh coefficients of orders one and two. It therefore equals a constant plus a multiple of the triple product. Each proper fibre is exactly a parity class. With the three local distinctions required, the only freedom is renaming their outputs. Locality and the requirement to keep those distinctions are explicit. No uniqueness is claimed among arbitrary twelve-input encoders.

**Answer.** Read the parity of the negative early glides, XOR the mixed-cover answer. The parity is observable even from the total signed endpoint $T$, since $(12-T)/2\equiv T/2\bmod 2$ on the baseline. It is $v_0\oplus v_1\oplus v_2\oplus h$. It vanishes on the empty word. The derivative is now computed from a sign flip. Requiring reversal on every single-sign edge of a cube forces parity up to complement by following a path from the all-positive word. Requiring it only on the hidden switch leaves a visible base function free.

**Control.** Read the same mixed-cover bit XOR $v_0\oplus v_1\oplus v_2$, with empty parities zero. The histories, commands, future register queries and prediction losses are unchanged. Now all eight flips disappear, so $U=0$. The positive crossing is essential to the forcing argument.

[Exhaustive packet test](packet/README.md) · [Native parity](Column.obl) · [Paired responses](Profiles.obl). The ordered answer pairs $00,01,10,11$ have counts $269,4,4,17$.

## What admitted continuations change

The visible parities are operationally distinct if the observer can subsequently request any of the three register answers. Let a permitted update flip a named sign. Its effect on the parity record is a fixed bit flip, or the identity for a hidden group. Any sequence updates the three answers by XOR. Two different parity triples split already on some requested register. Equal triples stay equal under every common update. Thus these eight are exactly the coarsest reusable classes for this menu on the early branch. Candidate-identity queries distinguish the flat covers. Neither access is available from passive unit hits alone.

If the only desired answer is the response as a function of $h$, the XOR of the three visible bits suffices on the curved branch. There are then only **two** curved response classes. The difference matters. The record for all later questions costs three bits. Each bit is necessary, even though the prediction loss detects none of them. On the 294-class experiment the single-answer carrier has one extra signed direction for each of the eight free records, while the hidden answer at any one such record has just two alternatives.

### A single turn can destroy the entire solution

For a specified menu of invertible linear sign updates, the exact preservation test takes the sign products of sizes one, two and four and pulls each back along every allowed word. Every resulting character must still have zero conditional mean. This follows by applying the loss theorem after the update, since the unconditioned uniform cube is invariant. For a linear record, cancellation on affine fibres says equivalently that its row space avoids all the nonzero pulled-back characters.

Now give the same sign space a nondegenerate [F8 pairing](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md) and a separating bank of elementary sign probes. Allow any actor for one F18 turn before one of these probes. For each nonzero $y$ pick an elementary $e$ with $B(e,y)=1$ and set $a=y+e$. Then
$$
T_a e=e+B(a,e)a=y,\qquad B(e,T_a x)=B(y,x).
$$
Thus one turn exposes **every** nonzero character. If the retained record must leave all these singleton tests unchanged, all nonzero characters are balanced in each fibre. Character inversion makes each nonempty fibre the entire cube. [Turn.lean](Turn.lean) proves this in all finite dimensions. In particular only one curved class survives, incompatible with a uniformly counted positive crossing.

[Reveal.obl](Reveal.obl) exhibits the failure on two positive pairs $A,B$ and $C,D$. Keep the XOR of comparisons against $A,B,C$. The old $B$ comparison is fair on either parity fibre. Turn by $A+C$ and the same comparison is exactly the retained parity. This is a concrete change from one hidden bit to zero. The signed walk alone never specifies that all F18 actors may be used as glide controls.

## A weight obstruction that survives every fair-bit refinement

Conditional on the curved history, the eight register profiles have mass $1/8$ each. This says nothing about the prior mass $\theta$ of that history. With equal masses among flat covers there are three natural counts.

| What gets counted equally | Curved mass | Result |
|---|---|---|
| 287 histories | $1/287$ | Misses every positive crossing in the model below |
| 4,096 early sign words and 286 empty flat words | $4096/4382$ | Exceeds the cap on $U$ for the pivotal readout |
| 294 distinct response contexts | $8/294$ | Attains the specified crossing |

Uniform context counting assigns a flat word **512 times** the mass of one curved sign word. This is precisely the change needed to compensate for the unequal fibre sizes. It cannot be deduced from the conditional fairness of signs.

**Theorem.** Suppose $d=A/M$ and $U=F/M$ for integers $M>0,A\ge0,F>0$. If $M=H2^j$ with $H$ squarefree, there is no capped first crossing. This obstruction needs neither an identification with curvature nor the earlier parity condition.

*Proof.* Write $P=A^2+FM$. The shell gives $3P^2=64FM^3$. First suppose $M$ squarefree. Since $M^3$ divides $(3P)^2$, squarefreeness gives $M\mid 3P$. Writing $3P=Mb$ then gives $M\mid b^2$ and hence $M\mid b$. Thus $M^2\mid 3P$. Also $M\mid (3A)^2$, so $M\mid 3A$. Subtract $(3A)^2$ from $9P$ to obtain $M^2\mid 9FM$. Hence $M\le9F$, contradicting $64F\le3M$.

For the descent, double $M,A,F$ together. The shell persists and the parity condition holds automatically. The earlier divisibility theorem gives $8\mid 2F$. When $M$ is even, the shell forces $A$ even as well. Divide all three by two and repeat. [Weights.lean](Weights.lean) checks both steps.

In particular $287=7\cdot41$ is squarefree. Draw a uniform history, then any bounded number of independent fair bits. Pad shorter paths with unused bits. Any deterministic record and binary answer have $d$ on this common denominator. If the answer is forced or conditionally fair on each context, then $U$ is exactly the probability of the fair contexts, on the same denominator. The switch model has this property. No finite such refinement succeeds. The conclusion need not apply to unequal conditional biases, postselection, arbitrary probabilities or variable-length sampling with no finite bound.

**A second obstruction.** The original [minimax game](prior/README.md) supplies no history prior. Even asking for its least favourable prior fails. [Prior.lean](prior/Prior.lean) proves that the concentrated-address game assigns its entire least favourable mass to the curved case, equally across addresses. It assigns zero to every flat case. The per-history calculation used for $\mathcal J$ is a different optimization.

## What would force the weights?

**Fixed flat proportions.** With the matched sign response and equal mass per flat cover, $d=(126/143)(1-\theta)$ and $U=\theta$. Write $t(\theta)=\theta+d^2$. The shell requires
$$
64\theta=3t(\theta)^2.
$$
There is exactly one solution in $[0,1]$. The function $t$ takes values in $[0,1]$ and has derivative of magnitude at most one, so the right side divided by 64 has Lipschitz constant at most $3/32$. Substitution gives $\theta=4/147$. [Transport.lean](Transport.lean) checks uniqueness by exact factorization. Thus **if** equal flat mass and a positive shell are independently justified, fair signs force every context weight to be $1/294$. This is an inverse constraint. It does not explain why the system runs on the shell.

**Without those flat proportions.** The same record, admitted continuations and answer admit both laws below. Give equal mass within each displayed group and keep all conditional sign distributions unchanged.

| Total curved | Aligned | Mixed | $d$ | $r^2$ |
|---|---|---|---|---|
| $4/147$ | $269/294$ | $17/294$ | $6/7$ | $16/21$ |
| $12/961$ | $1631/1922$ | $267/1922$ | $22/31$ | $16/31$ |

Both obey the shell exactly, with different points. [Arithmetic check](audit.log). Even the original coordinates only fix the aggregate masses without constraints within each group.

**Stationarity on raw paths.** On the finite set of 4,096 curved words and 286 flat words, any total deterministic update preserving a full-support law must be surjective, hence a permutation. Its cycles have constant atom mass. The desired context-uniform lift has two different raw masses $1/150528$ and $1/294$. Every preserving update must therefore keep the two populations separate. Every family of such updates preserves *all* redistributions of their relative mass that are uniform within each population. No such family can uniquely select the desired prior. This all-size reweighting theorem is in [Transport.lean](Transport.lean). If one instead asks for invariance on the 294 classes themselves, equal mass is forced exactly when the undirected graph of the supplied permutation moves is connected. Mass is constant on components. A move relating the two populations on this quotient needs its own justification.

**When equality of averages does suffice.** For a command with conditional probability $z_i$, set $p_i=Y(i,0)\oplus Y(i,1)$. Inertia of flat words gives
$$
4z_i(1-z_i)p_i\le p_i\le c_i .
$$
Consequently, under common positive context weights, $U=E c$ holds iff $p=c$ everywhere and the command is fair at every curved context. This is [saturation](Weights.lean). If the empty word can read the command directly, the order $p\le c$ can fail. The [swapped control](packet/check.log) preserves even the entire answer-pair histogram while violating 16 local identities.

## Verification and research handoff

**Conclusion.** The glide signs can supply the missing distinctions. The packet's expected-loss experiment can remain exactly unchanged even when all four triple parities are known. For the specified 286-cover problem with uniform context counting, compatibility with any positive first crossing forces the eightfold multiplicity and exact local derivative. With the stronger one-turn test bank it is impossible. With uniform history counting it is impossible even after arbitrary finite fair-bit refinement. Neither the register nor the counter equations choose the observation menu or the measure.

The remaining issue is to exhibit a justified interaction between the flat and curved populations on the *actual* retained record. It would have to explain the ratio of the two raw masses, or change the underlying preparation. An invariance argument acting only by deterministic permutations of the same raw paths cannot do this. When a proposed apparatus permits access only to terminal sums, test the collisions there before asking how to weight the lost distinctions.

### Scope of the checks

The continuation starts at [81737d2](https://github.com/WILLxORxBILLY/obelisk-everything/tree/81737d2d6cc64e7740ef708d11686f6f768f0ff5/new/entropy-geometric-frontier-20261228). The packet files and dictionary are from [the consolidated base](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d). The first report describes the historical evidence separately. These results are a subsequent derivation.

* [Replay](replay.sh) and [log](lean.log) cover seven unchanged packet files, the earlier crossing file and seven new Lean files. All 15 compiled. All 32 new printed dependency reports use subsets of `propext`, `Quot.sound` and `Classical.choice`. The composed `forced_of_loss` starts with the specified sign-cube menu, counts, cap and shell. Its application to the explicit packet uses the separate incidence argument.
* [Exact enumeration](packet/check.py) and [log](packet/check.log) cover 310 packet candidates including indexed copies, 287 feasible histories, 4,096 words and all conditional moments of orders one, two and four. [Audit](audit.py) verifies the logs and checks the finite bounds, both proposed laws and one-turn probes.
* [Native replay](native.py) and [log](native.log) cover three new programs, 43 judgments and 43 individual reversals. The earlier evaluator uses the archive's v8 stand-in. The three raw certificates return 2 for the missing `StandardComplexity` import in that build. Lean checked all statements on copies after removing only that import. No proof body changed. See [the import investigation](../native/README.md#additional-raw-import-attempt-with-the-full-mathlib-cache). The native tables do not assert a probability law.
* The explicit constructions, local parity uniqueness, continuation graph criterion and interpretation of the arithmetic are written arguments. No new language rule, selection law or physical identification is proposed.

### Reproduce from this directory

Use the [pinned toolchains](../Verification.md#reproduce). Set `MATHLIB` to the prepared absolute Mathlib path. The scratch directory below is fresh. With an existing evaluator build, reuse its `verified` directory for the native step.

```bash
export MATHLIB
export WORKDIR="$(mktemp -d)"
bash replay.sh
python3 -I packet/check.py
python3 -I ../native/replay.py "$WORKDIR/verified"
python3 -I native.py "$WORKDIR/verified"
python3 -I audit.py
python3 -B render.py
```
