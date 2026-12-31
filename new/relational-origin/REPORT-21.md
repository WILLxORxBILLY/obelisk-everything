# 21 · One relation that restores both operands

[20 · Histogram](REPORT-20.md) · [Exact implementation](persistence/join.py) · [Lean](persistence/Join.lean) · [Native inverse](persistence/Anonymous.obl) · [Checks](CHECKS.md)

**Construction.** A leaf changes the relation through its actor. A join changes it through the output target's own name. At the last operation the least incoming link identifies the pivot. Its parity tells whether the pivot came from a hit or from a join. There is no stored cut, stack of prior calls, parallel tree index or external history tape. The relation itself has enough capacity to encode the actual tree, and we charge this capacity in full.

The choice to give a join its own update is an additional implementation rule. A join is not an effective self-hit. Declaring it invisible everywhere makes restoration impossible. The issue here is whether it can be invisible at precisely the desired projections.

## 1 · The old obstruction and the new construction

Work with actual values, a fixed full bank of nonzero profiles in finite even rank, the symmetric moving counts $K$, and chunks with known initial target $x$. A leaf is a successful call. Two chunks can be joined when the first output is the second input. All ordered binary bracketings of a legal word are available. Undo has to restore the actual two **values**, with no supplied cut. It need not recreate arbitrary physical identities of aliased objects.

[Observer 20](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a9e1aef/new/observer-composition/REPORT-20.md) already proves that anonymous splitting requires $C_n(g)\,\mathrm{Cat}_{n-1}$ labels over a fixed length and complete effect for all such trees, with actor-identifying leaves. [Observer 22 `3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5a9e1aef/new/observer-composition/REPORT-22.md) explains how a chronological column and a supplied cut permit replay. The counterexample $(AA)A$ versus $A(AA)$ is theirs. Their cardinality result and exact enumerative upper bound are not new claims here. The construction below is a different realization with local algebraic composition, no supplied cut and no replay of a decoded operand during join.

## 2 · The polynomials

Let $M_a=K_{:a}e_a^\top$, so $M_a^2=0$ by self-silence. For a scalar $c$ let

$$L_a(c)=I+cM_a,\qquad L_a(c)^{-1}=I-cM_a.$$

It adds $cK_{ia}$ times row $a$ to row $i$. Use one indeterminate $t$, putting $m(t)=t^2(t-1)$. Associate a matrix $P$ to a pointed tree.

* A leaf with actor $a$ has $P=L_a(t)$.
* A join with left and right matrices $P_L,P_R$ and final target $y$ has $P=L_y(m(t))P_RP_L$.

The actual relation is $X=P K$ with entries between profile labels. One can view $tX_{:x}$ as the incoming links to an initially loaded target $x$. Opposite readings use the same factors in chronological order with **each shear coefficient negated**, acting on the same symmetric bank. They follow from the tree and are optional for splitting. The bank is constant. These are the weighted forms of the directed shears of 13. Multiplying the two opposite increments by a common coefficient still cancels the cross terms under simultaneous transport, with the residual term proportional to $K_{aa}=0$. Carrying the coefficient with its actor through conjugation gives the decorated crossing identity. This does not impose the unchanged-name identity (N) of 19.

The leaf guard is checked on the actual chronological state. The join is an extra reversible operation on exterior readings at a compatible boundary. It needs the output profile already present at the right operand. It is deliberately a silent pivot and has zero binary effect. It never gives the guard permission to fire a self-hit.

### Join from just two relations

The matrix $K$ may be singular. In rank four its rank is 10 out of 15. Choose once a rational matrix $G$ with $KGK=K$ by linear elimination. This choice is a static computational aid. The output does not depend on it. For $X_L=P_LK$ and $X_R=P_RK$,

$$\boxed{X_{L,R}=L_y(m(t))\,X_R G X_L.}$$

Each factor preserves the column space of $K$ since its increment lies in that space. Thus $K G X_L=X_L$ and $X_R G X_L=P_R X_L$. This proves the formula, integrality and independence of the chosen section. A relabeling simply relabels the relation. The one-time basis choice supplies no distinguishing information to the output. [join.py](persistence/join.py) clears a common denominator and checks exact divisibility. The operator $P$ need never be kept alongside $X$.

**Required access.** The two actual endpoint values must meet and the installed operation needs the two relation tables, scalar operations and the fixed bank. This is an explicit realization with full operand access, not a proof that the resources arrive through a lone one-bit port. The columns other than the actual start are formal responses evolved by total algebra. They are not assertions that the guarded word succeeds on those inputs.

## 3 · Several readings of exactly this construction

| Reading | What survives |
|---|---|
| $X(1)_{:x}$ modulo two | The original profile comparisons $B(i,y)$ by F18. Two independent probes give the F5 frame on a plane. |
| $t X_{:x}$ modulo $t^3$, together with the bit reading | The quadratic control of 18, with opposite coefficients for the outgoing direction. |
| All diagonal entries of $[t]X$ | The quadratic displacements of 20 at all initial references, hence every actor multiplicity. |
| $\operatorname{tr}([t]X)/(13\cdot 2^{N-1}-8)$ | The signed degree of the chronological leaves, with the inverse sign used for an inverse leaf. |
| $X(1)_{:x}$ over the integers | The faithful directed chronological record of 13. All bracketings agree. |
| $X(3)_{:x}$ over the integers | The full pointed ordered tree, including the actual cut at every join. |

Here $[t]X$ denotes the coefficient of $t$. Indeed the join coefficient has order at least two at zero, so

$$[t]X=\sum_a c_a M_aK=K\operatorname{diag}(c)K.$$

Its diagonal is the entrywise-square transform $Wc$ of 20. Summation gives the stated degree. At $t=1$ the extra factor disappears exactly. At $t=3$ its coefficient is 18. Both specializations have the same parity for every entry, so the last one reads the original endpoint as well.

If all the readings are wanted simultaneously with fixed polynomial width, reduce normalized $X$ modulo the monic polynomial $t^2(t-1)(t-3)$. This preserves the constant and linear coefficients and both evaluations. Multiplying the first two coefficients by $t$ gives the required two orders for the truncated link. One may instead keep only $X(3)$ for join and split. At fixed rank the stored integer widths are $O(n)$ bits for $n$ leaves. Each of the $2n-1$ row operations increases the maximum absolute entry at $3$ by a factor at most $55$. The two low coefficients grow at most linearly in magnitude. No infinite-precision real number is used.

**Scope of “quotient.”** These are compatible projections and observations of a common relation. They do not form a single chain of congruences for every allowed operation. Both matrix evaluations respect the corresponding forward joins. Evaluation at 1 cannot support anonymous splitting. Restricting to a single quadratic column can even lose prefix reuse. A chronology-only observation is necessarily blind to which actual bracketing was used. The earliest exposure of a distinction matters.

## 4 · Anonymous inverse

For the rest use $X=X(3)$ and the column $h=X_{:x}$, without the overall factor of 3. At loading $h=K_{:x}$ has one zero. At a leaf the incoming pivot is odd by the guard. At a join the pivot is the current target itself, hence even by self-silence. Every pivot used is positive. This holds for the first effective leaf and thereafter every entry is positive. A join always has nonempty operands.

For either type of step the pivot stays unchanged. Each nonpivot becomes strictly larger than the pivot, since it receives at least twice the positive pivot. Thus the unique minimum identifies the pivot $a$, and its parity identifies the coefficient $c$ (odd means 3, even means 18). Subtract $c K_{ia}$ times the pivot row from every row. This restores the whole previous relation, without looking at an operand log. The unique zero recognizes the initial state.

In reverse order a leaf gives one actor. A join gives a binary node followed by its right subtree and then its left subtree. These codes are prefix-free by induction on the tree. [Join.lean](persistence/Join.lean) proves uniqueness of positive-pivot decoding for both weights, the prefix lemma and pointed tree injectivity for trajectories satisfying the stated parity format. The projection and legal generation arguments above justify that format.

To return **both actual operands** from the stored table, remove one root join. Set a transient integer $b=1$ and a transient matrix $Q=I$. While $b>0$ peel one more step from $X$.

1. For the removed factor $L_a(c)$ update $Q\leftarrow QL_a(c)$. The factors arrive last first.
2. A join replaces one pending subtree by two, increasing $b$ by one. A leaf decreases $b$ by one.

When $b$ first reaches zero, exactly the right subtree has been removed. The surviving table is $X_L$ and $Q=P_R$. The right table is $QK$. Read the intermediate target from $X_L$ by parity and use that as the right start. This is the actual inverse on the attained image. No word or tree is materialized in the algorithm. It uses one transient matrix, a pending-node count and arithmetic workspace, all charged as workspace. The subtraction steps see only the current table. They stop by the binary arities, with no supplied duration. A leaf refuses splitting.

### The smallest example

Use the plane, actor $A=1$, initial target 2. The column is normalized as above.

| Tree | Stored $X(3)_{:2}$ | Restored left column | Restored right column |
|---|---|---|---|
| $(AA)A$ | $(1582095,1605501,29244)$ | $(2919,54,2973)$ | $(3,27,30)$ |
| $A(AA)$ | $(9075,9153,84)$ | $(3,27,30)$ | $(2919,2973,54)$ |

The values differ because the first join is genuinely installed at a different boundary. The chronological, original and quadratic readings agree. The [native program](persistence/Anonymous.obl) takes just the three 23-bit final integers for each of 48 three-leaf plane trees. It finds and removes the root operation and reads the next minimum's parity to determine the actual cut. It refutes recovery of the cut from the whole chronology and start. [Python](persistence/join.py) restores both entire operands by the algorithm above, recursively checking every join, for all plane words from 1 through six leaves and rank-four words from 1 through three. Relabeling transports the construction. [Outputs](evidence/join.txt) include both rank-four silent orders.

### Price and limit

For a fixed successful start and fixed effect and length, there is exactly one attained table per spelled ordered tree. There are no encoding choices to distinguish different runs of the same tree. Conversely successive exact anonymous splits down to the identifiable leaves distinguish every such tree. Thus the number of attained labels over that fibre is exactly the lower bound of Observer 20. The raw integer layout is wider than a packed optimal index. Its order of growth at fixed rank is optimal, including for a single repeated actor by the Catalan count. The mechanism makes the structure real in the relation. It does not make the information free.

If the join must be literally associative on physical values or must act only by ordinary chronological composition, this construction is excluded and the three-letter no-go applies. If every change must be an effective hit on the old target, the silent join is likewise excluded. If complete physical rollback must leave a visible fact of having undone, the rollback and the display contradict each other. Those are separate contracts.
