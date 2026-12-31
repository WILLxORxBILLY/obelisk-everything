# C · A receipt that directs its own later question

## C1 · Separate the times of the tests

Use one occupied cell of [Receipt.md](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Receipt.md). Let $p_h>0$ sum to one. Prepare $\Omega=\sum_h\sqrt{p_h}|h,h\rangle$ on live system and inaccessible reference. A system-only isometry with fixed clean apparatus returns a live system and keeps the apparatus. Test squared projection onto the original matched vector with identity on the apparatus. Write $F$ for this pre-query score.

On a separate challenge of the **same write**, require success at least $1-\epsilon$ for every basis preparation $h$, target $f_h$. Only the retained apparatus is available plus at most $r$ subsequent adaptive classical questions to a stable external table as in A1. Instruments and final measurements are arbitrary finite ones. Every positive path must be legal. The table is a specified conditional service on these basis trials. No extra copy of $h$ is made in the reference test. A later measurement of the live label giving these answers would have to be authorized, and may itself destroy coherence.

The ability to write controlled by $h$ at capture is substantive. This is an upper bound on fidelity even for less capable writers in this model. It is only attainable with the stated access. One cannot perform the write after an irreversible merge by pretending that its hidden row is still readable.

Let $\mathcal T$ contain every deterministic question tree of depth at most $r$ with terminal answers, including arbitrary choices on unused branches. For each $h$, mark separately trees whose path on $h$ is legal and trees whose path is legal and correct. The same tree can be usable on some rows and illegal on others. A receipt steering the choice may avoid those rows.

<!-- page -->

## C2 · Exact finite program

**Theorem 17.8.** With unrestricted finite retained dimension,
$$
 \boxed{F_{\max}=\max_{a\ge0}\ \sum_{t\in\mathcal T}
                     \left(\sum_h p_h a_{ht}\right)^2 }
$$
subject to $\sum_t a_{ht}^2=1$, zero amplitudes on illegal paths, and $\sum_{t\text{ correct on }h}a_{ht}^2\ge1-\epsilon$.

This is finite even with a query-dependent continuation. Put $x_{ht}=a_{ht}^2$. The objective is a sum of linear terms and positive multiples of geometric means. Replace each cross term by a variable $z\ge0$ with $z^2\le x_{ht}x_{jt}$. This gives a second-order cone program. For algebraic data threshold comparison is decidable by real quantifier elimination. No approximation is needed in the examples.

**Construction.** Leave each live basis label in place and write $\sum_t a_{ht}|t\rangle$. Orthogonality of the live system makes this an isometry. On demand measure the tree index and execute it. The score is exactly the displayed objective.

**Upper bound, first step.** Write the actual isometry as $|h\rangle\mapsto\sum_j|j\rangle e_{jh}$. Then $F=\|\sum_h p_h e_{hh}\|^2$. Purify the apparatus state for row $h$ as
$$
 v_h=|*\rangle e_{hh}+\sum_{j\ne h}|h,j\rangle e_{jh}.
$$
These bookkeeping flags are orthogonal. Their omission from the challenge leaves every probability unchanged. Also $\|\sum p_h v_h\|^2\ge F$. Instruments now act on the apparatus alone with flags untouched. This avoids assuming the live labels were already returned exactly. The next step converts the entire protocol to tree amplitudes.

<!-- page -->

## C3 · Coherently choosing among incompatible continuations

Induct on remaining depth for any finite collection of unnormalized pure vectors $v_h$, with the original weights fixed. Seek nonnegative rows of amplitudes with squared norms $\|v_h\|^2$, preserving the per-row probabilities of terminal outcomes and actual paths, and with aggregate norm at least $\|\sum p_h v_h\|$.

Dilate the instrument for the first decision to an isometry with orthogonal decision flags, retaining Kraus indices as workspace. The squared norm splits as a sum over first choices. For a terminal label replace the vectors in its sector by their norms in one column. The triangle inequality proves domination and covers the base case.

For a first question $q$ let $v_{hq}$ denote the post-decision vectors. Ignore zero rows. Partition by actual reply $b$. Apply induction separately to each reply, giving rows $a_h^b$ indexed by child trees. Write
$$
 s_b=\sum_{h:a_h(q)=b} p_h a_h^b ,
$$
where $a_h(q)$ here denotes the external reply. Let $u_b=s_b/\|s_b\|$ when nonzero and use a dummy unit coordinate otherwise. Give row $h$ with reply $b$ the tensor product of its own $a_h^b$ and $u_c$ in every other child position $c$. Columns now select a **whole** tuple of children before the answer. Row norms and actual paths are preserved. Only the actual child needs to be legal for this row. In this sector the weighted sum has norm
$$
 \sum_b\|s_b\|\ \ge\ \sum_b\left\|\sum_{h:a_h(q)=b}p_h v_{hq}\right\|
 \ \ge\ \left\|\sum_h p_h v_{hq}\right\|.
$$
Putting the sectors together proves the induction. If duplicate tree labels arise, replace their coordinates in each row by the Euclidean norm. Cauchy–Schwarz only increases the objective. This proof makes no claim of preserving the original apparatus dimension or post-query reference state.

<!-- page -->

## C4 · The dual meaning of a lost distinction

Call $S$ compatible when $d(S)\le r$ in A2. At zero error, the nonzero rows of each column form such a set. Conversely every compatible set has a witnessing column.

**Corollary 17.9.** For exact recovery
$$
 F_{\max}=\min_{\tau_h>0}\ \sum_h p_h^2/\tau_h,
 \qquad \sum_{h\in S}\tau_h\le1
             \quad\text{for every compatible }S .
$$
Indeed weighted Cauchy–Schwarz gives the upper bound column by column. Every singleton is compatible. The optimum is attained away from zero and strict feasibility holds. The convex multiplier conditions give nonnegative $\lambda_S$ supported on tight sets, with $p_h^2/\tau_h^2=\sum_{S\ni h}\lambda_S$. On each such set use amplitudes $\sqrt{\lambda_S}\tau_h/p_h$, zero elsewhere. They normalize every row and saturate the inequalities. Repeated trees can be tagged. A deterministic log instead partitions into compatible sets and its best score is $\max\sum_S p(S)^2$, attained with one orthogonal record per part.

At $r=0$ with binary target and plus mass $w$, the largest inner product between opposite rows is $2\sqrt{\epsilon(1-\epsilon)}$ for $0\le\epsilon\le1/2$. Group columns by answer, apply Cauchy–Schwarz, and set the two Bernoulli parameters as close as permitted. Equal rows within each class and the two extremal square-root vectors attain the bound. Thus
$$
 1-F_{\max}=\tfrac12(1-2\sqrt{\epsilon(1-\epsilon)})\,4w(1-w),
$$
recovering the packet's cell formula with B8's actual defect. The dual replaces a single sign variance when different side questions are available. In particular $F=1$ at zero error exactly when a single compatible tree covers the population, by equality in the triangle inequality.

<!-- page -->

## C5 · The uniform bound and the parity receiver

Suppose $N$ equally likely rows and no tree is correct on more than $c$ rows. For an upper bound pad each column's successful set arbitrarily to size $c$. Let $u$ be the mean squared amplitude **outside** these padded sets, so $u\le\epsilon$. For each column bound the inside sum by $\sqrt c$ times its inside norm, and similarly outside. Take the Euclidean norm across columns and apply the triangle inequality. This gives
$$
 F\le \frac{(\sqrt{c(1-e)}+\sqrt{(N-c)e})^2}{N},
 \qquad e=\min(\epsilon,1-c/N),
$$
using the maximizing admissible $u$. Equality holds for a family of everywhere legal trees with success sets of size $c$ in which every row has equal incidence. Take the equal superposition of its incident columns with total squared mass $1-e$, and of its other columns with mass $e$. The two norm vectors are proportional. All-correct and single-row cases use just a common correct column.

**Corollary 17.10.** Consider a uniform B7 code cell at age $t>0$, of size $N=2^{\min(t-1,m)}$. At a capture that can still address these prefixes, protect the matched reference and demand later identification of the exact prefix. Give $j$ further binary reads of available original sites among 2 through $\min(t,m+1)$. Then the displayed bound is sharp with $c=\min(N,2^j)$. A tree has at most $2^j$ leaves. Read a fixed set of independent missing coordinates and use one column per assignment of the other missing coordinates. These equal-sized success sets partition the cell.

At zero error the exact fidelity is $c/N$ and least retained dimension $N/c$. For the lower bound guess the $j$ answers as in B6, giving dimension at least $N/2^j$. The partition attains both. The unresolved cell costs one factor of two in reference score per missing bit that cannot be read later.

<!-- page -->

## C6 · Three real rows defeat every deterministic log

![Retained dimension and per-row error](atlas/04.png)

Use E8, U11 and U3 at the critical node. Their ordered replies are $00,01,10$. Demand the ordered pair with one later W or V. Every pair of rows can be separated. No tree gets all three right. A fixed deterministic receipt preserving the most coherence groups two together, giving $5/9$. By C5 the exact unrestricted curve is
$$
 F_{\max}=\tfrac13(\sqrt{2(1-e)}+\sqrt e)^2,
 \qquad e=\min(\epsilon,1/3).
$$
Use one column for each omitted row, asking a question separating the other two and returning one of those two labels. This gives $2/3$ at zero error. Each exact write vector has two equal positive entries, one for each pair containing its label. Every two have inner product $1/2$. There is no common question for all three.

Dimension one at zero error is impossible. With a single retained state the first question has a common distribution. Every positive first choice must work simultaneously, impossible. The minimum dimension allowing any exact recovery is two. Its fidelity price is strictly between the deterministic and unrestricted optima.

<!-- page -->

## C7 · Sharp dimension-two obstruction

**Proposition 17.11.** For the three rows, exact challenge success and retained dimension two imply $F\le(3+2\sqrt2)/9$. Equality is possible.

Write $u,v,w$ for the correct-return components $e_{hh}$ in order. Let $E$ be the effect of choosing W, assigning any early stops to W and ignoring that reply. V has effect $I-E$. Exact discrimination after a common reply forces
$$
 \langle u,Ev\rangle=0,\qquad \langle u,(I-E)w\rangle=0.
$$
Indeed the corresponding two branches must be perfectly distinguished by subsequent measurements. They have orthogonal supports, also on the indicated components. Equivalently split the choice effect into its terminal decision effects for that common reply. Each term kills at least one of the two vectors.

Bound $\|u+v+w\|^2$. A zero vector gives at most four. Otherwise allow independent complex scalings within unit disks on the three rays. Convexity in each scaling permits unit vectors at the maximum. If $Eu=0$ or $Eu=u$, one other vector is orthogonal to $u$, giving norm at most $1+\sqrt2$.

In an orthonormal basis set $u=(1,0)$, $Eu=(a,b)$ with $0<a<1$ and $b\ge0$. Positivity and $E^2\le E$ imply $b^2\le a(1-a)$. Up to phases the other vectors are
$$
 v=(A,-\sqrt{1-A^2}),\quad w=(B,\sqrt{1-B^2}),
 \quad A=\frac b{\sqrt{a^2+b^2}},\quad
 B=\frac b{\sqrt{(1-a)^2+b^2}}.
$$
Their unphased inner product is $-C$ with $C\ge0$ by the same inequality, and $A^2+B^2+C^2+2ABC=1$ by the Gram determinant.

<!-- page -->

## C8 · Saturation and compatibility limits

Let $z$ be the cosine of the relative phase. The sum of the three real cross terms is at most
$$
                \sqrt{A^2+B^2+2ABz}-Cz.
$$
For $z\ge0$ use $A+B\le\sqrt2$. For $z\le0$ use $\sqrt{1-C^2}+C\le\sqrt2$. This proves the bound. Take $u=|0\rangle$, $v=(|0\rangle+|1\rangle)/\sqrt2$, $w=|1\rangle$. Ask V. A one identifies $v$. On zero measure in the coordinate basis to separate $u,w$. This achieves equality, including over real amplitudes. Three dimensions are therefore necessary and sufficient for the unrestricted optimum. [Exact Gram controls](data/fidelity.json) give both constructions and the deterministic log.

**What composes.** A forced set in A2, one legal strategy, and a compatible set in C4 refer to exactly the same rows and supplied exterior only when those contracts match. On such a set with a specified positive law and a genuine row-controlled write, C4 gives its additional receipt score. Without that write, C2 is only a relaxation. If a common continuation already exists, a blank apparatus suffices at this cut. If every apparatus response must already be sharp before the first question, use $r=0$ for that demand.

A separate payload can pass unaltered by tensoring identity. This does not preserve a superposition over the receipt labels. The actuator, returned live label, retained apparatus and future decision memory must not be confused. The two-dimensional calculation charges only what crosses the cut as apparatus. Its later classical action, measurement and delivery still need execution. Testing after those actions, requiring disposal-free return of the receipt as well, or granting coherent oracle queries would pose different optimization problems.
