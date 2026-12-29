# Which geometric preservation law would settle the weights?

[Proof lemmas](Fluctuation.lean) · [Lean results](lean.log) · [Compiled actor tests](check.py) · [Exact counts](check.log)

For **one** raw law, the squared length lost at the coarsest possible compression of a single binary test completely characterizes the weights when it is preserved across the admissible views below. This needs neither a minimum-memory premise nor a prior over starts. There is a precise limitation. Existence of an invariant geometry on the future profiles does not guarantee its agreement with the empirical compression lengths of an execution.

## Which norm?

Use the [reversible extension](../../execution/README.md#which-parts-come-from-obelisk). Assume the physical turn menu acts transitively on the extended states $S$ and consists of fixed single F18 turns exchanging whole visible fibres. Permit every finite word on a copy. Let $D$ erase the extra flat rank. A raw law $\mu$ on the 4,382 reports may come from one orbit, with no requirement on starts or on absent reports. We use the [6:48 identity](../../../../recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md#L245-L280) with the projection $P_0$ onto constants. For a binary read $B$ of mass $p=\mu(B=1)$ and $T_B$ multiplication by $(-1)^B$, its defect on the constant line is

$$
L(B)=\|(I-P_0)T_B1\|^2=1-(1-2p)^2=4p(1-p).
$$

This forgets which sign predominates. It is the length of the fluctuating part squared. The number is also the second derivative at zero of the signed log partition function. It differs from the defect at the 294-record projection.

Let $q$ read whether any early sign was negative. A flat produces zero. The only zero among curved words is the all-plus word. For a word $W$, retain $B=q\circ W$ exactly when $D\vdash B$ by [F15](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md). The resulting yes sets are exactly eight whole visible records with one specified raw signed word removed from a curved record among those eight.

Indeed a permutation of the physical states carries the excluded point to a point. A flat preimage would split an erased fibre. Conversely send the specified signed word to the all-plus word by transitivity, then permute the other records while fixing that fibre pointwise. [Path swaps](../../sweep/README.md#what-the-terminal-words-can-and-cannot-see) implement this correction. These are final-answer tests. An intermediate state need not be recoverable after erasure.

## Sharp finite theorem

The following statements are equivalent for any law with at least two attained raw reports.

1. The 4,096 signed words have the same mass $b$ and every flat word has mass $512b$.
2. All recoverable $q\circ W$ have the same defect $L$.
3. The following 4,382 recoverable readings have the same defect $L$.

Give each curve $v$ its own set $A_v$ of seven distinct flats, disjoint across curves. Use consecutive packs from flat zero. For each of the 512 words $w$ over $v$ take the support
$$
A_v\cup (v\setminus\{w\})
$$
where a visible record denotes its entire raw fibre. This gives 4,096 readings. Choose the row at curve zero excluding the all-plus word as a reference. From that row form 279 more by replacing flat zero by each flat outside $A_0$. Form six more by replacing each other member of $A_0$ by flat seven. Finally replace flat zero by the whole of curve one. These 286 replacements complete the list. No particular numerical value for the defect is prescribed.

**First consider equality of the yes masses.** The replacements force equality between every two flat masses. The first 4,096 readings then give the same punctured-curve mass for every excluded word. Within each curve this equates all 512 individual masses. Each punctured mass is therefore 511 times its common individual mass, equating those masses across profiles. The last replacement equates one flat with an entire curve. Conversely the target gives every such reading mass $(8\cdot512-1)b$, even outside this list.

The calculation used only linear equalities and so also applies to signed input vectors. If all the reading sums are zero, $(8\cdot512-1)b=0$, hence the entire vector vanishes. The incidence matrix is invertible. In particular no two columns coincide.

**Now discard the sign of the bias.** If the common defect is zero, every bit is constant on the support. The distinct columns force a point mass. This is the only additional solution if one allows degenerate laws.

Otherwise all tests have positive yes mass. If two tests of masses $x,y$ agree in defect, then
$$
(x-y)(1-x-y)=0.
$$
When their supports and a third positive test are pairwise disjoint, $x+y<1$, so $x=y$. Take one reference in each pack. All eight are disjoint. Every other test, including the replacements, is disjoint from at least six of these references. Thus all yes masses agree. This proves the equivalence. [Lean](Fluctuation.lean) checks the scalar identity and the sufficient disjointness argument in arbitrary finite families.

**Optimality.** Any fixed list of $m<4382$ recoverable readings gives at most $m-1$ independent linear constraints by equating all yes masses. Together with normalization there is still a nonzero direction of perturbation through the strictly positive target. A sufficiently small perturbation preserves positivity and all those equalities, hence also equality of the defects. Rational perturbations suffice. This lower bound concerns pairwise equality of unknown defect values on arbitrary raw laws. It does not apply to measured numerical targets, joint covariances or a restricted class of controllers.

**A tempting substitution fails.** Replace just the last row by the unmodified $q$. Give each flat mass $a$ and each signed word mass $b$. The first 4,381 readings all have mass $7a+511b$. The unmodified test has mass $4095b$. At $a/b=510/279$ their sum is $286a+4096b=1$. Every test has the same defect, but the ratio is wrong. The disjointness step cannot simply be omitted.

## Compatibility with one invariant geometry

The [earlier metric criterion](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d/3-studies/exchange-and-witnesses/metric-29078/Read.md#L9-L39) establishes existence of a positive invariant inner product on the span of differences of future profiles under its hypotheses. It explicitly leaves the identification with a particular empirical metric open. Use the full finite state-indicator embedding here. The dual of the span of differences is real functions on $S$ modulo constants. All pullbacks act there by permutations of coordinates before quotienting.

**Exact compatibility criterion.** The target holds iff a positive inner product on this quotient is invariant under the manual actors and gives the signed functions of the 4,382 tests their empirical squared lengths $L$. Necessity follows by taking the covariance form of the uniform extended law, since its pushforward is then the empirical raw law. This constructs a mathematical witness. It says nothing about the observed frequencies of the pad values in the given run. Conversely the signed functions are translates of one function, so invariance gives equal lengths, positive since all tests are nonconstant on $S$. The theorem applies. In fact one may weaken invariance to requiring isometry just along these word transports of this one distinction.

Mere existence of an invariant metric is automatic for finite permutations and holds just as well for the [510 and 514 control](../../execution/README.md#countermodels-on-the-same-exchange-menu). The calibration with observed lengths is substantive. Isometry on all extended functions measured by the actual full-state distribution would be stronger. It forces uniformity on $S$ by moving singleton indicators in the full $L^2$ norm. The earlier minimum controller can give the correct raw counts with many absent pads.

## A different projection changes what is determined

Let $U(B\mid R)=\mathbb E\operatorname{Var}((-1)^B\mid R)$ with the 294 visible records $R$. Each recoverable test now has exactly one nonconstant fibre, the punctured curve $v$ with excluded word $w$. For $b_w=\mu(w)$ and $c_v=\mu(v)>0$,
$$
U(B\mid R)=4b_w(1-b_w/c_v).
$$
A null curve contributes zero. If these defects are all equal and positive then every curved word has positive mass. Within a fixed curve two different masses would sum to the entire curve mass, impossible since a third is positive. Consequently $U=4c_v(511)/512^2$ forces equality across curves. Conversely equal signed weights suffice. The flat weights are entirely invisible. Equality at zero says every curve supports at most one word.

**How one-pair erasures supply the missing test.** Suppose the signed weights have been equalized this way and all records are attained. Merge just two records $i,j$. For any signed distinction with conditional means $m_i,m_j$ and record masses $w_i,w_j$, the increase of the mean defect is
$$
\Delta U_{ij}=\frac{w_iw_j}{w_i+w_j}(m_i-m_j)^2.
$$
This follows by replacing both conditional means by their weighted average. [Lean](Fluctuation.lean) checks the identity. For any pair one can keep the same binary probe family, choosing a punctured curve outside the pair and including just one endpoint among its seven other records. Thus the squared contrast is four for every pair. Alternatively use the original comparison $Y$ on edges joining distinct bias classes $+1,0,-1$, dividing by its known squared contrast.

When the record masses are otherwise unconstrained, equal normalized losses on the edges of a nonempty graph force equality **iff every component has an odd cycle**. Indeed the reciprocals $r_i=1/w_i$ obey $r_i+r_j=c$ on each edge with a common $c$. Alternation around an odd cycle pins the entire component at $c/2$. In a bipartite component assign two different positive values summing to $c$ and rescale globally to normalize. Isolated vertices are free. In our application the equal signed weights impose additional equalities among the eight curves. Apply the same criterion after identifying the curved vertices, keeping any resulting loops as odd cycles. The proof is unchanged, with the curve vertex counted eight times in normalization.

After this identification there are 287 vertices. A triangle through one aligned flat, one mixed flat and the common curve vertex, with the remaining flats attached to that curve vertex, uses exactly 287 edges. This is minimal since each component needs at least as many edges as vertices. The 294-vertex criterion above concerns the erasure equations alone. In the raw experiment with already equal signed weights the quotient criterion is the sharp one.

## Checks

Use the [prepared toolchain](../../Verification.md#reproduce) and Bash with pipe failure checking in this directory.

~~~bash
bash replay.sh | diff -u lean.log -
python3 -I check.py | diff -u check.log -
~~~

The [strict Lean replay](lean.log) gives six dependency reports and exit zero. The [exact program](check.py) constructs the 4,382 supports as actual actor words in the earlier [572-actor menu](../../execution/ring.py), replays them on all records by tracking inverse rank translations, and checks the 4,382-by-4,382 matrix by binary elimination. Full rank modulo two implies full rank over the reals. The [results](check.log) include exact fractions for the target and countermodels. The general rank, calibration, graph and optimality arguments are written proofs.
