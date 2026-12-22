# Does continuity select preservation?

[Lean](Continuity.lean) · [Tests](test.py) · [Verification](check.log) · [Obelisk trials](recovery.json)

The [reference theorem](../reference/README.md) identified the stable informative bit on an incoming probe t as B(r,t), up to reversal, with r=x+y. Here both constituents experience the turn about q. The new relationship is s=r+B(r,q)q. We keep the probe labels fixed across time. We distinguish three demands.

* Keeping the capacity for a nonconstant judgment permits both kinds of turn. A turn is invertible and the complete nondegenerate comparison space separates all nonzero relationships.
* Keeping the same judgments on a restricted menu can also permit both.
* Keeping any common nonconstant answer decoded from each stage's single verdict on a sufficiently rich set of probes excludes transformation. This last requirement goes beyond continuing to evaluate.

## A closed counterexample

Take two orthogonal binary planes with paired bases A,B and d,e. Start at x=A, y=B. Offer p=A+B+e and q=A+d. These are retained external options for the evaluator. The test menu is their span. The live pair remains live under every common turn.

    B(r,p)=0,  B(r,q)=1,  B(q,p)=0.

Applying p changes both constituents and leaves r fixed. Applying q changes just one and takes r to r+q. Both moves preserve every comparison with the offered directions because those directions pair to zero with each other and themselves. This remains true after every finite word. There are four reachable ordered pairs. A system always choosing p, always choosing q, or alternating keeps the identical informative decision table. This does not assert that the complete pair of stored charges is identical. An extra memory or probe can distinguish the histories.

## Exact boundary

If B(r,q)=1, then for every t,

    B(s,t) + B(r,t) = B(q,t).

The transforming charge q never witnesses its own effect on the verdict about q. On a fixed probe space W the changed relationship retains the exact profile iff q is orthogonal to W. If q belongs to W this means q lies in the radical of W. When the original r itself remains an available probe, it immediately witnesses every such transformation. Moving all probes together with the evaluator instead preserves every comparison by isometry.

Suppose q is available and there is a fixed p with B(q,p)=1. Over 0,q,p,p+q the old and new answers then include 00,11 and both 01 and 10. The acted-on q supplies 11. The witness p supplies one off-diagonal pair and adding q supplies the other. If functions f,g of the respective single answers always agree, then f(0)=g(0)=f(1), and also g(1)=f(0). No informative common judgment survives. In a finite linear menu containing that square, uniform probes give all four outcomes equally often by translation. This concerns what can be decoded from the verdict alone, without the identity of the probe or an additional record. The ability to compute a new answer persists.

Thus if one requires continuity of the discrimination on such a fixed menu, and a preserving action is available, transformation is excluded. This selects a feasible action under a stated condition. It does not show that the system values having the same discrimination. A sense of pleasure or pain has not been derived.

Run ./check.sh with an optional built v6 checkout path. Lean proves the visibility test, self-reading invariance, menu example law and four-probe obstruction. Python checks closure of the example, all 2,016 positive six-bit transitions and 64,512 witness triples. Obelisk tries to recover the old bit from the new one on the original menu and after adjoining B.
