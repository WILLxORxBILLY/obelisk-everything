# When the original turns can carry the optimal comparison register

[Earlier comparison closure](../../operational/bank/BANK.md) · [Construction](synth.py) · [Actual words](data.json) · [Lean lemmas](Section.lean) · [Replay](verify.sh)

A comparison quotient can be stable under every named turn and still have **no stable choice of one profile per class**, even a nonlinear choice. A separate obstruction is getting the register out of the input without irreversible erasure. Both have exact linear criteria.

## 1 · Make the interface precise

Take the [F8](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md) separated finite binary space $V$ with alternating pairing $B$, dimension $n$. Every profile including zero is an admissible input. Offer named total [F18](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) turns $T_a x=x+B(x,a)a$ and one common comparison readout with initial span $U$. Visible guards are additional current comparisons. Close $U$ and the required guards by adjoining each actor that hits the current span. Write $W$ for the result, $w=\dim W$ and

$$p:V\longrightarrow Q=W^*,\qquad p(x)(u)=B(x,u).$$

All syndromes occur by separation. The earlier closure theorem makes $w$ a necessary count of live bits. Every active name $a$ with $p(a)\ne0$ belongs to $W$. The induced action is $q\mapsto q+q(a)p(a)$. Silent names act trivially on $Q$ and may be skipped if the demand concerns only this record. This convention allows a guard readout and holding the state on refusal. A requirement to carry out the actual silent turn is stronger.

## 2 · Keep the names, keep the probes

A register here occupies profiles of $V$ itself. Decode by the same comparisons. Choose some initial profile above every syndrome, and run the literal names on those profiles. This section prices occupied values, deferring installation. Let $H$ span the active names and $R=H\cap W^\perp$. One may also include silent names in $W$ in $H$ if they must physically run.

**Literal theorem.** The least dimension of an invariant linear subspace mapping onto $Q$ is $w+\dim R$. An invariant set with exactly one representative per syndrome exists iff $R=0$. For a menu of active names this last equivalence survives allowing arbitrary replacement words in those names.

Indeed every named actor in $W$ hits some loaded profile, so linearity and invariance force the actor into the subspace. Hence the kernel costs at least $\dim R$. Extend $H$ by lifts of a complement to $p(H)$ to attain the bound. For the nonlinear obstruction write a nonzero $r\in R$ as $a_1+\ldots+a_l$ with independent offered actors. Prescribe
$$q(a_i)=1+\sum_{j<i}B(a_j,a_i).$$
These independent prescriptions extend to a syndrome. Every profile above it undergoes all the hits, ending displaced by $r$ at exactly the same syndrome. A one-value section is impossible.

For the replacement-word assertion, suppose one representative $s(q)$ suffices and a word $F$ in names from $W$ implements an active $a$. The difference $r=Fs(q)+T_a s(q)$ lies in $W\cap W^\perp$. Every $s(v)$ with $v(a)=0$ is fixed by both maps, so preservation of $B$ gives $v(r)=0$ for all such $v$. Hence $r\in\langle a\rangle$, and activity forces $r=0$. This proves rigidity on the section. [Physical.rigidity](Section.lean) checks the argument with the original row axioms.

For literal calls there is also a sharp **cardinality**. Label each syndrome edge by its actual displacement $q(a)a$, including loops. Let $K_q$ be the sums around closed walks at $q$. They form a subgroup by concatenation and reversal. Translations between fibres along every path are independent of the chosen lift, so a single orbit reaching $q$ meets its fibre in exactly one coset of $K_q$. One orbit per connected component suffices. Minimum occupancy is $\sum_q |K_q|$. An arbitrary labeling of these profiles by binary words would need additional wiring.

**Smallest active failure.** In rank four pair adjacent bits. Use probe 2 and active actors 1,5. Then $W=\langle2,1,5\rangle$, $R=\langle4\rangle$. The word 1 then 5 exchanges profiles 2 and 6 in one fibre. In label order $(2,1,5)$ with the first bit least significant, precisely syndromes 6 and 7 have a two-element loop subgroup. Minimum occupancy is ten versus eight logical values. [Loop.obl](Loop.obl) checks the exchange. In rank two an active name already forces $W=V$. In any rank one active name alone cannot give $R\ne0$. If a silent name must be carried literally, even the plane with $W=\langle a\rangle$ and actor $a$ fails. Skipping that command is essential to the active-only statement.

## 3 · Derive a loader and transport words without an arbitrary table

Allow a fixed sequence of named total turns on $V$ plus $m$ clean zero coordinates. The hardware pairs coordinates into independent alternating planes. Retain a whole independent $k$-coordinate block, leaving the other $n+m-k$ coordinates outside the continuing register. All three dimensions are even. The initial word may couple the blocks. Subsequent fixed words may use only the retained block. Name synthesis is allowed by supplying fixed profiles, or by [F15–F18 and the earlier wiring conventions](../../operational/force/FORCE.md) when those profiles can actually be formed and addressed. Supply terminal comparison access. The words themselves contain no commanded lookup of the hidden input. A named-block selector, an empty initialized block and permission to release the complement are separate resources.

**Extraction theorem.** For one actual stored code per syndrome the precise condition is the existence of an alternating form $C$ on $Q$ satisfying

$$
\begin{aligned}
 C(p(a),-)&\in\{0,\ \mathrm{ev}_a\} &&\text{for every active }a,\\
 k&\ge w+\dim\operatorname{rad} C,\\
 n+m-k&\ge\operatorname{rank}(B+p^*C).
\end{aligned}
$$

Here $\mathrm{ev}_a(q)=q(a)$. At **minimum width** $k=w$, no uniqueness or linear encoding assumption is needed. The exact test simplifies to

$$\boxed{\quad w\text{ even},\qquad H\cap W^\perp=0,\qquad m\ge\dim(W\cap W^\perp).\quad}$$

With no extra clean inputs the whole criterion becomes **nondegeneracy of $W$**. In this case choose a symplectic basis of $W$, route it to the retained planes and apply the projected names there. The closure and a basis elimination directly produce the minimum register. The released complement retains the input information absent from the quotient. Reclaiming that information or cleaning the complement without an inverse is a different task.

**Proof.** A fixed word is linear and preserves $B$. With one code per syndrome the retained map is $Jp$ for an injection $J:Q\to S$ into the retained space. Linearity follows by surjectivity of $p$. At $k=w$, any correct code already has this form by counting. No two syndromes can share a code since some future separates them. Every stored value is then used at initialization, so future codes for each syndrome are unique as well.

Set $C=J^*B_S$. The rank-one update preserves this form exactly when $q(a)C(p(a),v)=v(a)C(p(a),q)$ for all $q,v$. Set $q(a)=1$ to obtain the first test. [Physical.formCriterion](Section.lean) checks both directions. Embedding $Q$ with this Gram matrix needs one independent partner for each radical direction in addition to the $w$ dimensions. This is necessary because $JQ\cap(JQ)^\perp$ lies in the $(k-w)$-dimensional orthogonal complement. It suffices by splitting off nondegenerate pairs and assigning the radical vectors to separate unused planes, the [Blueprint embedding calculation](../../operational/peer/blueprint/FACTOR.md). On the discarded block the map $D$ from inputs must have Gram matrix $B+p^*C$ by preservation. This requires its rank in coordinates, and that many suffice by mapping the radical to zero and realizing the residual nondegenerate pairs.

Conversely construct $J,D$ by these two procedures. The desired column map $x\mapsto(Jp(x),Dx)$ preserves the input form, so its columns are independent. They have the same Gram matrix as the input axes. Each retained update also maps the independent $J$ columns to an independent frame with the same Gram matrix. Both transformations are realizable by turns. Align columns one after another. For current column $s$ and target $t$ distinct, their difference annihilates all previous aligned columns. If $B(s,t)=1$ use actor $s+t$. Otherwise choose $u$ with $B(s,u)=B(t,u)=1$ and the same pairings as $s$ with previous columns. These prescriptions are consistent because neither $s$ nor $t$ belongs to the previous span, and if $s+t$ lies there its prescribed value is $B(s,s+t)=0$. Separation supplies $u$. Use actors $s+u,u+t$. This costs at most two turns per column. Reverse each word for its actual inverse on its entire block. A basis of the dual readout extends from $JQ$ to the retained space and is realized by comparisons. The inverse loader still needs the released block.

To simplify at $k=w$, $C$ must be nondegenerate, hence $C(p(a),-)=\mathrm{ev}_a$ on all active names. Extend by linearity over $H$ to get $R=0$. Let $r=\dim(W\cap W^\perp)$. The kernel of $B+p^*C$ is contained in $W$ by testing $W^\perp$ and meets the radical of $W$ trivially by separation. Thus its rank is at least $n-w+r$, giving $m\ge r$. For sufficiency choose a complement $X$ of the radical in $W$ containing $H$. Define $C(p(x),q)=q(x)$ for all $x\in X$. The restriction to $p(X)$ is the nondegenerate pairing on $X$. The remaining summand in $Q$ consists of functionals annihilating $X$, of even dimension $r$, and can be paired independently. Then $X$ is in the residual kernel and all three tests pass.

A restricted source of actor names may fail the column alignment. For a finite allowed bank the exact extra test is orbit membership of the prescribed ordered frames under the permitted turns, searching jointly over the candidate embeddings $J,D$. The orbit graph gives words by path extraction. If the readout probes are restricted, require their restrictions to implement the demanded columns at the same embedding. The rank tests alone guarantee word synthesis when all fixed actors are permitted.

## 4 · Controls

[Separate.obl](Separate.obl) takes probe 2 and names 5,2. The compiler uses the loader word $3,11,9,1,6,8$, retains the low plane and implements the two live commands as turns 1 and 2 on it. [Guard.obl](Guard.obl) takes probe 1 and actor 8 with refusal visible. The syndrome is fixed. The initial two-plane input alone cannot release an independent two-bit register by turns. Two extra zero coordinates suffice with the computed loader $7,14,11,43,49$. Both native controls access the continuing block through its own probes and actors alone. These are finite profile evaluations. The harness supplies whole vectors of test cases and never routes their indices into a command.

Run `bash verify.sh` here with the pinned interpreter in `B` and Lean 4.36. The [independent orbit cover check](audit.py) exhausts all 65 nonzero proper rank-four comparison subspaces and every subset of names active within each, 1,150 instances with 615 literal gaps. [Synthesis](synth.py) constructs six examples, including rank six, checks reverse words and all original inputs, and exports the actual matrices and words. The linear algebra existence and cardinality statements are written proofs. The four Lean dependency checks cover the named lemmas. The 24 native judgments are individually reversed. Widths above count binary coordinates of an explicitly partitioned classical comparison space. The results confer no authorization to enact a turn or to materialize a new independent physical plane.
