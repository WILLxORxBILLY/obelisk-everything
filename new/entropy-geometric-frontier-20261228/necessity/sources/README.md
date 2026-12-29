# Does a task already in the register or the packet select the weights?

[Study](../../README.md) · [Branch snapshot](../heads.txt) · [Prefix cancellation](Cancel.lean) · [Prediction](Dual.lean) · [Lean output](lean.log) · [Exact examples](check.log)

**No such selection follows from the tasks below.** Requiring the strongest cancellation on physical records collapses the record. Allowing a separate record of a fragment's action solves contextual reuse but leaves the schedule free. The packet's own robust prediction problem has an exact quantitative obstruction even when arbitrary placements are allowed.

## Where a task enters

* [D6, author's amendment](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md#L27) requires an execution law and, for autonomy, a selector. [D7](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md#L11-L28) allows justification through “a specific operational requirement”. [F12](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md#L3-L14) places required outcomes, admitted interactions and cost in the formulation.
* The [algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9ea0203c592980a6cfab96628d921b46f5e56571/algorithm-20261223/ALGORITHM.md#L1186-L1224) first asks for the target. Step 2c checks a common permitted action when several answers are acceptable. Steps 6 and 7 ask for minimum repair of a collision and retesting after composition. Neither optimizes memory over policies for an unstated visitation task. The [warning about “accepted obligation”](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9ea0203c592980a6cfab96628d921b46f5e56571/algorithm-20261223/ALGORITHM.md#L1243-L1248) specifically identifies this kind of extra premise.
* [F21](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md#L4-L19) compares answers for all admitted continuations. The [one-state, one-act proof](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9899f5fa88fb852c27964ecec98cdf0c667535d4/obl-20261223/checks/Next.lean#L11-L24) quantifies over a behaviour $f$ whose outcome includes the next act. Substituting the empty continuation shows equal response rows give that same act. Different behaviours can satisfy this theorem.
* The [framework's current step 118](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md#L585-L589) bounds lasting readings under two-sided carrying. See also the [separate bare-pair analysis](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c836b7be28857f7dd40811c676623d33de933da2/new/report-parity/bare/README.md#L3-L23). Even granting the framework's strongest firing interpretation, it explicitly says “Counts of events, as distinct from things, need a supplied schedule” [in its current inventory](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md#L659-L666). [Step 58](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md#L131) counts things from a start and [step 78](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md#L244-L249) counts a given pool against a port. Neither identifies that start or pool with the 294 packet records.

These references concern the scope of the stated tasks. The proofs below are independent of the numerical and historical claims on those branches.

### Two later branch updates

The [second snapshot](../heads-final.txt) records two advances by the time of verification. The [fresh contact result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6bbd32ebc81cd56094c8c0254668a35af5eada3d/new/open-exploration-20261228/existence/Fresh.md#L5-L10) restricts each next contact to a comparison just made positive. Its [first-send theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6bbd32ebc81cd56094c8c0254668a35af5eada3d/new/open-exploration-20261228/existence/First.md#L5-L14) distinguishes an operating record that has to support all first choices from a mechanism already committed to one. That experiment concerns a moving comparison graph. In the packet experiment a requirement that every counted command physically move the case would itself exclude the proposed ratio. The only moves alternate flats and profiles, giving exactly half the return to each side. Even erasing just the idle ticks of the exact controller yields that result on the reduced clock.

The [direct-product continuation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/39e48f9b0e5a2b870defb5d035427141f053026f/new/report-parity/direct/REUSE.md#L1-L12) relates agreement of derivation readings to the existence of arbitrarily deep representatives under a carrying hypothesis. Repeating a representative to arbitrary depth gives no relative visitation rates between the packet's finished histories.

## Prefix cancellation has an exact obstruction on the packet

Grant the [reversible packet extension](../../execution/README.md#the-intervention-and-the-autonomous-tick). Fix a memory value. The manual actors act transitively on the physical states and each actor is idle somewhere. Let $V$ be **any** function of the present physical state. It can even be the entire future response to requests from that state. Write $xw$ for applying a word $w$ at $x$.

The [internal dependence study](https://github.com/WILLxORxBILLY/obelisk-everything/blob/745231d88a72b42a8d7f75c7ef8428fa8564e3c3/new/open-exploration-20261228/dependence/README.md#L15-L26) asks whether one can cancel a prefix. Suppose every step preserves every distinction of this kind, so for any actor $a$ and words $u,v$,

$$
V(xau)=V(xav)\ \Longrightarrow\ V(xu)=V(xv).
$$

**Then $V$ is constant.** Induction extends the implication to every prefix $w$. Fix any actor $M$. From $x$ choose a word $w$ taking it to a point fixed by $M$. The empty suffix and $M$ agree there. Cancel $w$ to get $V(x)=V(xM)$. Every actor works, so transitivity gives the conclusion. [All-size proof](Cancel.lean). Neither finiteness nor reversibility is needed once transitivity and idle points are granted.

What if stored fragments must be applied to other incoming states? The [contextual criterion](https://github.com/WILLxORxBILLY/obelisk-everything/blob/745231d88a72b42a8d7f75c7ef8428fa8564e3c3/new/open-exploration-20261228/dependence/Context.md#L7-L16) gives a genuine stronger requirement. For all incoming physical states with distinguishable output, the minimum record **of a word** is its induced transformation. Different transformations disagree somewhere and composition suffices. In the packet the transformations are permutations, so cancellation holds on this record. Yet the very same minimum word evaluator can be fed repetitions of a single exchange, or a traversal of every state. For repetitions of an actor at an incident point, two states alternate forever. The contextual duty sets no multiplicity. To identify distinct transformations with equal weights would require another argument.

## An exact obstruction in the packet's own prediction problem

The [packet questions](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/hardness.md#L5-L17) ask for judgments over all compatible histories. For each history [the curvature reading](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/Bridge.lean#L54-L69) optimizes with that actual count. Across histories the separate [robust task](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/prediction.md#L19-L61) maximizes over placements and counts and averages only over the conditional fair signs. Could its **least favourable distribution** supply the missing scale?

Extend the [concentrated-site calculation](../../intrinsic/prior/README.md) to every finite mixture of allowed allocations. Keep the archived [Euclidean coordinates](../../../../3-studies/gravity-and-charge/earlier/gravity-complexity/Bridge.lean#L17-L24) $D=(1,0,0)$ and $L=(0,2,1)$. Let $m_j$ be the count at site $j$, $k=\sum_jm_j\le K$, $K>0$, $n\ge2$. The menu includes every placement of all $K$ glides at one site. Set

$$
\mu_j=\mathbb E m_j,\quad \rho=\mathbb E k/K,\quad
A=3K^2+3K,\quad C=K^2/n,\quad B=A-C.
$$

Here $B$ is the archived minimax value. Write $R^*$ for the **minimum average** loss under the proposed mixture. The following exact identity tests every candidate.

$$
\boxed{B-R^*=(1-\rho)\big[A-(1+\rho)C\big]
+3\,\mathbb E\sum_j m_j(K-m_j)
+\sum_j(\mu_j-\rho K/n)^2.}
$$

**Proof.** The increment at site $j$ is $(t_j^2,2t_j,t_j)$. Its conditional mean is $m_jD$ and its conditional second moment in squared length is $3m_j^2+3m_j$. Completing the square gives the unique optimal guess $\mu_jD$, with

$$
R^*=3\mathbb E\sum_jm_j^2+3\rho K-\sum_j\mu_j^2 .
$$

Subtract from $B$ and expand the last square. This proves the formula. The first bracket is at least $2K^2+3K$. The other two terms are nonnegative.

Thus for fixed $\rho$ the greatest possible $R^*$ is $A\rho-C\rho^2$ when the menu also permits zero glides. Equality requires and suffices that every positive-mass placement be empty or concentrated with $K$ glides, and each of the $n$ concentrated placements have mass $\rho/n$. These are aggregate masses over indistinguishable placements. The mixture is least favourable exactly when it reaches $B$, forcing $\rho=1$ and **zero flat mass**.

### Full attainable interval for the two packet counts

For $k\in\{0,K\}$ the number $\rho$ is the curved mass. In this case

$$
(6-\rho)K\rho\ \le R^*\le\ A\rho-C\rho^2.
$$

Indeed $\mu_j^2\le \rho\,\mathbb E m_j^2$ by Cauchy–Schwarz with the curved indicator, and $m_j^2\ge m_j$. For $\rho>0$ equality on the left requires and suffices that every curved placement occupy the same $K$ distinct sites once each. At $\rho=0$ the loss vanishes. If $n\ge K$ and the full allocation menu is allowed, both endpoints occur. Mixing their laws continuously with $\rho$ fixed attains every intermediate value. No uniform history prior enters this proof.

The present packet has $n=18,K=12$. The ratio of 512 per flat word to one per signed word requires $\rho=4096/(286\cdot512+4096)=4/147$. Even allowing all those placements, its entire Bayes range is

$$
\left[\frac{14048}{7203},\ \frac{275056}{21609}\right],
\qquad B=460,\qquad B-R^*\ge\frac{9665084}{21609}.
$$

This conclusion tests one possible operational justification. The mixture was introduced to examine equality in a prediction bound. The packet formulation itself requires no such mixture. Every score above is also blind to redistribution among flat histories since all of them have zero glides.

## Reproduction and scope

Use Python 3.12.14 and the [pinned Lean 4.36.0 and Mathlib setup](../../Verification.md#reproduce). From this directory run the following with absolute paths for MATHLIB and WORKDIR.

~~~bash
set -eo pipefail
export MATHLIB WORKDIR
bash check.sh | diff -u lean.log -
python3 -I check.py | diff -u check.log -
~~~

[The replay](check.sh) copies eight unmodified archive files to fresh scratch storage. [Dual.lean](Dual.lean) uses the actual allocated score, gives the excess identity, exact value and gap, upper bound with equality, strict exclusion, lower bound and numerical upper endpoint. Both [cancellation lemmas](Cancel.lean) have empty dependency lists. All nine new prediction results report only propext, Classical.choice and Quot.sound. The lower equality case, attaining laws, interval interpolation and interpretation are written proofs. [Exact checks](check.py) enumerate 8,191 sign words across lengths zero through twelve, all 77 shapes of a 12-glide placement up to permutation, and 1,155 rational mixtures. Both replays matched twice. The branch citations are source readings only.
