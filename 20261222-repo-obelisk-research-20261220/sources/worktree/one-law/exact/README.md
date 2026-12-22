# A distinction that survives once

[When the metric entered the prose](HISTORY.md) · [Lean verification](verification.log)

Take one type $B$, one map $s$ from $B$ to itself and one sentence using only equality, logic and application.

$$
\boxed{\exists p,q\quad s(p)\ne s(q)\quad\land\quad s(s(p))=s(s(q)).}
$$

**A distinction survives one application and disappears on the next.** There is no primitive number of states, zero, order, distance, amplitude, clock or reverse operation here. This is a proposed reduction of the algebra of the two actions. The theorem below states exactly what the sentence recovers.

## An instance in the existing setpoints

Work on a single meridian. Each point is already determined by its [two setpoint labels](../../chatgpt-intake/core/Obelisk/Pairs.lean#L27-L58) $x=1-h$ and $y=r$. Their [order](../../chatgpt-intake/core/Obelisk/ThreeOrders.lean#L8-L16) already distinguishes the two fields. Package this comparison as one map

$$
s(x,y)=(y,\min(x,y)).
$$

This is a proposed test of a static point. One application uses the existing swap on the exterior side and the vertical setpoint on the interior side. It assigns no elapsed time to the calculation. Below the apex plane, with $0\le h<1$ and $r\ge0$, every point has one of three behaviors.

| Point | Action on its labels | Number of changes |
|---|---|---|
| Lateral boundary, $x=y$ | $(x,x)$ stays fixed | 0 |
| Interior, $y<x$ | $(x,y)\to(y,y)$ | 1 |
| Strictly outside, $x<y$ | $(x,y)\to(y,x)\to(x,x)$ | 2 |

The apex is the separately designated fixed pair $(0,0)$. The exterior sites include the lateral boundary. Cell admissibility additionally requires $y\le1$. The original pair retains both setpoints even when the final value has forgotten one.

If $x<y$, set $p=(x,y)$ and $q=(y,x)$. Their first results are $(y,x)$ and $(x,x)$. Their second results coincide at $(x,x)$. This is the witness for the one sentence. The test commutes with every strictly increasing relabeling, even when it changes the spacing of every adjacent pair. [Checked classification, invariance and comparison to the locked predicates](Setpoints.lean)

## The algebra obtained from the sentence

For any self-map $s$, take formal integer sums of its inputs. Extend $s$ by addition to a map $F$. Distinct inputs can now be compared by subtraction. No norm or inner product enters. The witness is the formal difference $v=[p]-[q]$, with $Fv\ne0$ and $F^2v=0$. Conversely, if no such pair exists, $s$ is injective on its image and $F$ is injective on its image as well.

There are two groups of differences to compare.

* $U=\ker F^2/\ker F$ remembers differences lost on the second application, identifying those already lost on the first.
* $L=\operatorname{im}F\cap\ker F$ consists of differences that can appear as an output and then disappear.

The rule $u([v])=Fv$ is a canonical isomorphism from $U$ to $L$. Its inverse acts on these groups. No inverse of $s$ or choice of a preimage on the original set is required.

On $L\oplus U$, use $a(l,w)=(u(w),0)$ and $b(l,w)=(0,u^{-1}(l))$. Then

$$
X=a+b,\qquad Z=ab-ba,\qquad
X^2=Z^2=I,\quad XZ=-ZX,\quad (XZ)^2=-I.
$$

**The two orders differ exactly when the one sentence holds.** Without a witness the two groups are zero and the operator identities alone are vacuous. This converse is for the specified construction. [Proof for an arbitrary self-map](Graded.lean#L294-L354) · [Application to the setpoint map](Join.lean)

The two groups may carry many independent differences. This proof recovers a pair of actions with possible multiplicity. It neither stipulates a two-element universe nor reconstructs every detail of the original space from a forgotten difference. The field classification above uses the existing ordered setpoint domain, bounds and apex. Those are not consequences of the existential sentence. No physical dynamics, positivity rule, complex scalars or tensor law follows here.

## Independent checks

[Partial.lean](Partial.lean) isolates the last available action of any partial function and checks the four nonzero relations and their products under composition and relational converse. [Arrow.lean](Arrow.lean) identifies the scalar two-by-two block with the project's lifts and proves why a reverse need not be canonical on an ungraded space. These files are separate from the setpoint proof.

The distinction matters for the pasted discussion of categorical quantum mechanics. [Abramsky and Coecke, sections 3 and 7](https://arxiv.org/pdf/quant-ph/0402130) include a model using sets and relations, where reversal is relational converse. [Selinger, theorem 2.2](https://arxiv.org/pdf/1207.6972) addresses the validity of equations. It gives no license to infer a metric, probabilities or a uniquely selected Hilbert-space model from the diagram rules alone.

Run `./check.sh` here with the existing sibling checkout, or pass a built Obelisk v6 checkout as its first argument. The script checks the locked primitive digest, compiles the five files with warnings treated as errors and prints the theorem dependencies.
