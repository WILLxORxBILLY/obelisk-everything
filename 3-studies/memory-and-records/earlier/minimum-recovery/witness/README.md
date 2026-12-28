# Can a distinction exist separately from its witness?

A positive comparison already contains a witness in one of its arguments. Reciprocal comparison gives two. No external observer is required. Asking whether one **particular** witness must exist in every possible realization is a different question. The actual comparison table cannot by itself specify the possible realizations.

## 1. What follows directly from otherness

Let $D(a,b)$ be the yes-or-no answer to whether $a$ is other than $b$. A witness to the difference between $a$ and $b$ is a probe $t$ giving different answers on them. Thus

$$W(a,b)=\{t:D(a,t)\ne D(b,t)\}.$$

Use one negative self-comparison, $D(b,b)=0$. Then

$$\boxed{D(a,b)=1\quad\Longleftrightarrow\quad b\in W(a,b).}$$

Indeed the two readings at $b$ are $D(a,b)$ and zero. Even symmetry is unnecessary here. With reciprocity and $D(a,a)=0$, $a$ also witnesses the difference. Any restriction retaining the pair and the relevant entries retains the witnesses. There is no regress to a third observer. This is comparison on a single domain in which an endpoint can occupy the probe position. It asserts no observation event. If even the negative diagonal is dropped, a constant yes table has positive entries and no differing rows.

For the two original objects the complete table is

| Object | Probe A | Probe B |
|---|---:|---:|
| A | 0 | 1 |
| B | 1 | 0 |

Both probes distinguish A from B. Only B detects A against the all-zero response. Thus the earlier statement about an indispensable witness concerns a different target. A profile detected by a single original can never be the disagreement of two *positively compared originals*, since those would both detect it.

An outside witness may be absent. Under ordinary inequality every third object answers yes on both endpoints. More generally, for a symmetric irreflexive table there is no outside witness exactly when swapping the two endpoints alone preserves the whole table. The only entries that could change are comparisons with other objects. [Bare.lean](Bare.lean)

## 2. What the actual table leaves open

For the stronger question, compare families of possible restrictions. In the actual path A–B–C–D, C is the unique external witness for A versus B. Its two readings are 0 and 1.

| Admitted restrictions of this same table | Does every restriction retaining AB also retain C? |
|---|---|
| ABCD and BC | Yes |
| ABCD, BC, AB and CD | No |

Both families include the full table. Both are invariant under every symmetry of the path. In every listed restriction the surviving objects have distinct rows and each has a positive comparison. These requirements still permit opposite answers about C. In the AB restriction the endpoints continue to witness one another. [Worlds.lean](Worlds.lean)

Thus the table determines the effects of a proposed restriction. Which restrictions describe possible worlds is further information. Nothing here equates an unavailable test with physical nonexistence.

## 3. What changes in the completed Obelisk algebra

For this part use the [recursive comparison](../recursive-otherness/Terms.lean) and [profile identity](../identity/Identity.lean) constructions. Comparing two open questions means taking the disagreement of their answers against each common probe. Identify questions with equal complete readings. In the resulting algebra $V$ with comparison $B$ and composition $+$,

$$B(p+q,t)=B(p,t)\oplus B(q,t).$$

The comparison is symmetric, alternating and separating. Write $0$ for the silent profile and $F_d=\{x:B(d,x)=1\}$ for all witnesses of an active profile $d$ against silence. In particular $F_{a+b}=W(a,b)$ when all completed probes are used.

For any $x\in F_d$, put $y=x+d$. Then

$$B(d,y)=1,\qquad B(x,y)=1,\qquad x+y=d.$$

So the two witnesses are themselves distinguished, and their disagreement reconstructs the very distinction they witness. This does not assert that $y$ was one of the original objects.

The relabeling $t\mapsto t+B(t,d)d$ preserves every comparison, fixes $d$ and every nonwitness, and exchanges each witness with its partner. Thus $d$ alone cannot identify a preferred witness. The three active members of the cell are pairwise positive, so they cannot be divided into two fixed kinds with every positive relation running between the kinds. [Family.lean](Family.lean)

## 4. An exact test of independent existence within the algebra

For a **conditional** interpretation, consider every subfamily that contains the target, is closed under comparisons, and can distinguish all its own members using its own probes. Call these internal subalgebras. This is an explicit criterion for a smaller system to stand on its own. It imposes no physical law.

**Theorem.** For $x\in F_d$, every internal subalgebra containing $d$ contains $x$ if and only if the whole algebra is $\{0,d,x,x+d\}$.

* Every internal subalgebra containing $d$ contains $0=d+d$. To distinguish those two, it must contain some witness $y$. Closure supplies $d+y$, so it contains a complete four-profile cell. Direct comparison within that cell separates its members.
* In a universe consisting of one such cell, either witness supplies the other. Both are necessary even though neither is preferred.
* If any $v$ exists outside the cell of $x$, choose $y=v$ when $v$ detects $d$, and $y=v+x$ otherwise. In both cases $y$ detects $d$ and lies outside the old cell. The new cell $\{0,d,y,d+y\}$ contains neither $x$ nor $x+d$.

In the larger case the intersection of **all** internal subalgebras containing $d$ is exactly $\{0,d\}$. On these two probes, both members give the word 00. The common part has lost the ability to distinguish its two members. Every admissible subalgebra contains a witness, and none of those witnesses is common to all. [Cells.lean](Cells.lean)

For the sixteen-profile example use two binary comparison cells, adding the two determinant readings modulo two. Set $d=1100$. The eight witnesses have first two bits 01 or 10. For each suffix 00, 01, 10 or 11 the two witnesses with that suffix form one of four cells through $d$. The diagram shows only the comparisons within the displayed cells. Zero is shared by all four.

## 5. What the witnesses collectively determine

Even if the original labels are lost, the comparisons among the full family $F_d$ suffice to reconstruct the completed algebra and identify $d$.

Fix any $w\in F_d$. Each $t$ is either a witness already or the sum of the two witnesses $w$ and $t+w$. Hence $F_d$ generates all of $V$ and its rows separate all completed profiles. The unique all-yes profile on these probes is $d$. Each witness has a unique complementary row on this same table, namely its partner $x+d$. [Family.lean](Family.lean)

Conversely the full witness families are exactly the inclusion-minimal probe deletions that destroy separation of the old profiles. Indeed, if $a\ne b$ become indistinguishable, every witness of $a+b$ was removed. No active witness family strictly contains another, by uniqueness of the all-yes profile. Restoring any one witness to the full set of nonwitnesses regenerates the entire algebra. [Loss.lean](Loss.lean)

## Verification

Run `bash check.sh` here with Lean 4.36.0 and Python 3. The [Lean log](check.log) reports nine modules including dependencies. The [independent enumeration](verify.py) checks 33,868 labelled graphs through six vertices and all 32,768 subsets of the fifteen nonzero profiles in the rank-four example. It finds twenty four-profile cells, four through each active profile, and fifteen minimal deletions, precisely the fifteen witness families. [Counts](verify.log)
