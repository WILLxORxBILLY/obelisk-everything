# 18 · A distinction across one boundary

[Control computation](persistence/control.py) · [Lean](persistence/Cut.lean) · [Native](persistence/Idle.obl) · [Checks](CHECKS.md) · [Prior arrow theorem](REPORT-17.md)

**A freshly installed boundary and the output of a hit must be incompatible answers to at least one available test, if the fact of use is ever to be decidable there.** There is an exact local test for this requirement. A reversible implementation has no least quotient in general. In particular, the ability to answer this question need not determine even the duration, let alone the spelling. Below, the same three plane profiles prove all three statements.

## 1 · What is actually given?

Let $x$ be a nonzero profile in the separated F8 space and let $a$ be a nonzero actor. For these experiments a hit is enabled exactly when $B(a,x)=1$, with next target $x+a$. This is the effective guard used in 09–17, a restriction of the total F18 turn. Availability of every such edge is a hypothesis. Inaction means the empty path. A supplied inverse is a different operation from a second positive hit. We exclude failed calls and idle ticks from the event alphabet.

| Question | Mathematical input | What follows |
|---|---|---|
| Is the hit possible? | Boundary values and guard | Its successor is defined on the hit set. |
| Is it being taken? | An actual row of execution, or a law selecting it | A particular transition has an input and an output. Existence of the row alone gives no selection. |
| Has a hit occurred? | A prepared run under the pure forward protocol | The path is nonempty. This is a predicate of cases. |
| Can this be established here? | The retained readings at this cut and all feasible cases giving them | F16 forces yes or no just when the compatible set is nonempty and unanimous. |

A trusted consecutive change of target already witnesses a hit under a one-step promise. With no such promise $aa$ can restore the target. The promise matters equally for the positive and negative answers. A run containing an actual step and its exact inverse on **the entire retained system** cannot be distinguished from idle there. Observing such an excursion requires leaving something outside the rollback. No construction below evades that fact.

### Smallest countermodel

Take two available items with comparison matrix $\left(\begin{smallmatrix}0&1\\1&0\end{smallmatrix}\right)$. Witnessed positivity forbids fewer. The four F5 readings in an ordered frame are $01,10,11,00$. F8 comparison of two profiles is **one** bit. Put a target $b$ on the same boundary as an actor $a$ with $B(a,b)=1$. Keep all current profile comparisons, shared identifications and every current F19 moving support. Admit idle and the two hits $b\to a+b\to b$. Every intermediate incidence matches. All retained readings, including both directions of every intrinsic support, agree at the end with idle. This is minimal in anchors, rank and positive length for a return under a hit-only guard. [Idle.obl](persistence/Idle.obl) checks a free Force answer on the shared reading and a forced answer on a changed one.

Neither F15 nor F16 declares every conceivable question mandatory. Here the occurrence question fails coverage. That is a correct judgment in this model. F9–F11 permit additional calculations, and a calculation on equal inputs still gives equal outputs. F12–F14 allow the formulation to require other distinctions. F20 admits empty and nonempty sequences, without installing the sequence itself at the target. One can also give the same model a selector taking no step at all. This disposes separately of automatic persistence and compulsory action.

**A different experiment.** A complete guarded map on *all* starts already distinguishes idle from every nonempty successful word. Its domain omits at least the first actor, while the empty word is total. Duration does so even more directly. A report of either is an extra reading, with its own acquisition cost. With total turns instead, $T_a^2=I$ on every input. No fresh-return claim can move silently between these experiments.

The elementary $aa$ counterexample and the distinction between full rollback and a second hit are already explicit in [Observer 19 `5](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a9e1aef/new/observer-composition/REPORT-19.md) and 13–17. The question below concerns the order of **all** the reversible implementations of just the use test.

## 2 · A local obligation with no specified arrow

Fix the actual shared boundary and its entire admissible population, with no independent recombination of equal pins. Write $s$ for the available record there. Make two kinds of rows from reachable cases.

* A loading row presents $s$ when a new boundary is installed.
* A hit row presents its **output** $s'$ on an actual enabled input $s\to s'$. Do not give the decoder its row type, previous record, actor, time or trace.

Require a single local predicate $P$ to be false at every loading and true at the output of every reachable hit. Operationally, a test of whether some incoming attachment can be witnessed must refuse on a fresh boundary and succeed after a hit. No particular predecessor or first actor has to be identified. There is no demand on unused values. One can use exactly the same rule for either choice of sign, or pool the two pure protocols and ask only whether the boundary is fresh.

**Cut theorem.** This contract is realizable as a test of the supplied readings iff no loading value occurs among the hit outputs. If realizable the answer on reachable records is unique. Proof: the two row sets must be disjoint by F15. Conversely take the set of attained outputs as the true set. Every nonempty finite path has a last row, so induction or last-step decomposition proves the assertion at any stopping point. This works for relational nondeterminism as well. If only a restricted language of tests is available, add the requirement that it separates these sets. On finite Boolean readings with constants and products, F17 supplies it. [Cut.lean](persistence/Cut.lean) proves the abstract assertions.

This is the exact minimal **observable obligation** in the order of required distinctions. It is deliberately equivalent to no fresh return. It would be circular to claim that phrasing it locally derives it from bare otherness. A use of the condition independent of a history display is a one-use interface where the same boundary must still accept installation at a fresh output and refuse it at every already attached output. If that behavior is required by the surrounding construction, an exterior distinction is necessary wherever the ordinary readings collide. The 32 words alone impose no such refusal. A record may prove use because of a constraint elsewhere, with no special recording pin, if the actual compatible cases already exclude idle.

For forward concatenation with only this observation the answer algebra is the two-element monoid $(\{0,1\},\lor,0)$, on domains where concatenation is permitted. Nonempty is absorbing. With guard/refusal or target readouts also required take the corresponding joint context quotient. With a fixed start and all current profile readings available, target and used bit suffice and are necessary on attained combinations. The update of the bit alone loses invertibility. If a pure direction sign is also requested, the two nonempty sheets must additionally be disjoint. Transposing both protocols leaves the unsigned test unchanged.

## 3 · The supplied quadratic control, reproduced

Let $K$ be the moving-support count of 16. Work at fixed finite rank with all original nonzero actor slots. Use

$$R=(\mathbb Z[t]/(t^3))\times\mathbb F_2,\qquad K_{ij}\mapsto(K_{ij}t,K_{ij}\bmod 2).$$

Use the opposite triangle shears of 15 on target links. Actor-to-actor links stay fixed. Write $x$ for the **initial** target, $y$ for its current profile. The incoming and outgoing links at slot $i$ are exactly

$$ (K_{ix}t+q_it^2,B(i,y)),\qquad(K_{ix}t-q_it^2,B(i,y)), $$
$$ q_i' = q_i+\epsilon K_{ia}K_{ax},\qquad y'=T_a y,\quad \epsilon=1\text{ or }-1. $$

The product of two linear terms gives the displayed increment, and all higher terms vanish. Projection to the bit is independent. Taking $t=1$ in the truncated ring would be invalid. The inverse uses the same actor and the opposite sign. This inherits the total **decorated** braid by the ring calculation of 15. It does not impose the unchanged-name braid on the enlarged action. The element representing one alternative has square $(t^2,1)\ne(t,1)$.

For the first hit $K_{ax}=3$, so $q_x$ changes by $9\epsilon$. Every further increment on a pure path has weakly the same sign. A single slot at the original target, recognizable by the unique zero linear term, witnesses the sign. Every $|q_i|\le9T$. At fixed rank the whole live record therefore costs $O(\log(T+1))$ bits through horizon $T$. Injectivity of one repeated hit rules out any repeated position through $T$ in either direction, by cancellation to the loading. To separate the two signs as well gives at least $2T+1$ states, including the loading, as in 17. Even for unsigned use alone there are at least $T+1$ forward positions. These are counts of live states without an external clock. Full ordered recovery costs $\Theta(T)$ bits at fixed rank at least two by 13–14. Irreversible use detection takes one bit above a target that can return.

**Coordinate audit.** In split coordinates the symplectic pairs are $(1,4),(2,8)$. From 1 the words $46,64$ both have the full map $1\leftrightarrow3,\ 5\leftrightarrow7$, undefined elsewhere. The common incoming quadratic vector in increasing slot order is

```text
18 12 18 6 18 6 18 15 15 15 15 15 15 15 15
```

The opposite vector is its negative. Swapping the places of basis bits 2 and 4 converts to the convention of 13–17, giving $26,62$ from 1. Reading $46$ from 1 literally in that earlier basis fails. [Split.obl](persistence/Split.obl) compares both composites on every input. [DegreeTwo.obl](persistence/DegreeTwo.obl) calculates the signed coefficients with actual bit gates for all 15 probes in both orders, then undoes the increments.

## 4 · No least reversible implementation

Order devices by information on actual histories. A common coarsening must identify every pair identified by either device. Require only that the same named forward call be injective on its successful records, that the use test be available and that each successful call update the record. Even with full access and the base target visible, **there is no least such device**.

Take the plane from $x$ with $a\ne x$ nonzero. Compare the following successful histories, all ending at $x+a$.

| History | Quadratic record | Target and signed degree |
|---|---|---|
| $a$ | $q$ | $(x+a,1)$ |
| $axx$ | $q$ | $(x+a,3)$ |
| $aaa$ | $3q$ | $(x+a,3)$ |

In the second row each call by $x$ has $K_{xx}=0$ in the linear loading and contributes zero, though both hit. The quadratic law is one valid device. The second device retains the target and updates a signed integer by one per forward call and minus one per inverse. This is a charged degree register, equivalent to a counter. Its role here is as an explicit comparison model. Report 19 gives its intrinsic incidence construction and the assumptions under which it is compulsory.

Any common coarsening identifies the first row with the last by transitivity. Cancel the final $a$ from both. The empty history now agrees with $aa$, contradicting the use test. The contradiction works even with the initial profile also given, and even if the two signs must be distinguishable. [Lean](persistence/Cut.lean) checks the cancellation step. Length three is minimal for this pair of kernels from a fixed start. Through length two the degree device never changes length, the quadratic device separates idle and the two possible first hits, and a two-step path either ends at the start or the remaining non-start profile. In the latter case its quadratic vector equals that of its first hit, whose endpoint is different. Thus no cross-length identification occurs there.

The local OR quotient is consequently real and exact for the visible question. It has no least reversible refinement in this class. The issue is not the number of bits. Both devices meet the optimal logarithmic order. Nor does a surviving fresh/use distinction imply that every later interval remains visible. The second row above contains an invisible nonempty interval after the first hit.

### Operational and entropy checks

The test applies directly to the reachable joint rows of [Blueprint 07D](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7a650b1d/new/blueprint-exterior/PORTS.md) and [Observer 19](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a9e1aef/new/observer-composition/REPORT-19.md). Load and hit outputs may be identified only if their demands are compatible. If a reading is hidden or ports must be implemented simultaneously, one must still solve those actual access constraints. On a finite full-support population, with $U$ the use bit, the exact defect for this display is

$$\mathbb E[\operatorname{Var}(U\mid R)]=\sum_{r:m_r>0} \frac{m_{r,0}m_{r,1}}{m_r}.$$

Here $m_{r,j}$ is joint probability mass and $m_r$ its row sum. Vanishing is precisely the disjointness test. For the equiprobable idle and $aa$ pair this is $1/4$ at the unchanged target and zero under either refinement. With zero-weight legal cases use the support test separately. For future closure apply the same test to all required pulled-back responses, as in [entropy 25](https://github.com/WILLxORxBILLY/obelisk-everything/blob/324c6d2d/new/entropy-geometric-frontier-20261228/action/Dynamics.md) and [Integration 09](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c0710437/new/integration/report-09/01-operational.md). One signed contrast alone need not detect every defect. Using common named **inverse** rows on promised valid inputs can force additional distinctions even when the forward defect is zero. Promising a correct inverse key differs from making every invalid key an observable refusal.
