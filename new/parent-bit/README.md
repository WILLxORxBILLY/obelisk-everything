# Must the action itself remember the parent comparison?

[Obelisk algorithm and replay](Run.md) · [Earlier conditional result](../derivation/README.md) · [Verification](#verification)

**No.** A calculation may compare the parents, select the unique hitting parent, and use that selection in three positive moves. The resulting transformation on all targets can still be exactly the same for a silent and a positive parent pair. This holds even when all four parents came from one performed positive chain. The parent bit remains available if either parent is identified.

## 1. What is forced

Write z = x + q for `other(x,q)`, e = B(x,q), and T_z(w) = w + B(z,w)z. Work over binary comparison profiles modulo identical rows. Arithmetic is in the binary field. [F18](../witness/sources/F18.md) gives an elementary turn. For a general U, retain the earlier study's explicit **representation test**

    B(w,U(w)) = B(z,w)    for every w.

Substitute x or q. By bilinearity, symmetry and self-silence,

    B(x,U(x)) = B(z,x) = B(x,q) = B(z,q) = B(q,U(q)).

Thus identifying **either** original parent tells us where to read the bit in the action table. More generally B(r,U(r)) gives e exactly when B(z,r+x)=0. If U also preserves the comparison geometry, B(Uᵏx,Uᵏ⁺¹x) = e for every k, and likewise for q. For any comparison-preserving transformation V, even without the representation test, B(Vx,Vq)=e. None of those equations labels which rows in an unmarked table came from the construction. [Marked.obl](Marked.obl) · [Lean](Motion.lean#L21).

## 2. What is supplied, and what can disappear

[OneChain.obl](OneChain.obl) uses four ports with just a–b and c–d positive. The common start is a+b. Eight consecutive positive productions give

    a+c, a+b, a, a+b, b+c+d, a+b, b+d, a+b.

Take the first and third outputs as one pair, the fifth and seventh as the other. Both pairs sum to c. Their comparisons are 0 and 1. The same boundary a+b hits all four.

Here is the common calculation, with w supplied. It uses existing operations only.

```obl
z = other(x,q)
s = other(produce(w,produce(w,x)),produce(w,produce(w,q)))
gate = produce(x,q)
h = other(s,produce(gate,produce(gate,w)))
first = turn(h,w)
second = turn(z,first)
result = turn(h,second)
```

For w=d every row of the following table has four distinct target profiles. Each step compares positively with the preceding target.

| Parents | e | Selected s | Actor h | Start | First | Second | Final |
|---|---:|---|---|---|---|---|---|
| a+c, a | 0 | a+c | a+c | d | a+c+d | a+d | c+d |
| b+c+d, b+d | 1 | b+c+d | b+c | d | b+c+d | b+d | c+d |

The parent comparison has a real operational effect in the second row. It contributes d to the actor, changing the intermediate value. Comparing the first result with b separates the paths. The [instrumented replay](evidence/dispatch.json) checks the actual gates and target turns against the original runner. All eight births and all six target turns hit. Some internal `produce` gates deliberately miss.

### Why the final transformations agree on every input

Put l=B(x,w), r=B(q,w), f=l+r. Unfolding `produce` gives

    produce(v,produce(v,t)) = B(v,t)t
    s = l x + r q
    gate = e z
    h = s + e f w.

On a witness f=1, exactly one parent hits and s is that parent. Now B(s,z)=ef, B(s,w)=f and B(w,w)=0, so

    B(h,z) = ef + ef² = 0
    B(h,w) = f.

The program computes h once from the original input. Since h is silent to z, their turns commute by [F19](../witness/sources/F19.md). The first and third turns cancel in the net map. Each of the three turn gates reads f, even though each sees an updated target. Hence

    T_h T_z T_h(w) = T_z(w)     for all x,q,w.

This is a proof about the result. The program executes its written steps. No rewrite was performed. [Through.lean](Through.lean#L22) proves selection, the three gate readings and full function equality. [NativeParent.lean](NativeParent.lean) instantiates the result directly on the generated profiles. [AllInputs.obl](AllInputs.obl) independently compares both paths against T_c on the entire four-port space.

### Why no further experiment on this map alone can recover the bit

For any simultaneous translation (x,q) ↦ (x+t,q+t), the sum stays fixed and the bit changes by B(z,t). For a silent independent pair pick t hitting z. The translated pair is positive, hence nonzero and distinct, and yields the same complete T_z. [Parent.collision](Through.lean#L82) and [Parent.lost](Through.lean#L89) prove this for every such pair.

Starting with the same external data, any common sequence of calls to equal maps produces equal answers. This holds for adaptive tests by induction on the transcript. The next test is a function of equal preceding answers. [F15](../witness/sources/F15.md) therefore fails for the map as record and e as target. [F16](sources/F16.md) gives Undetermined. [F17](sources/F17.md) provides no decoder even if constants are allowed. [F22](../witness/sources/F22.md) can distinguish histories when the specified future view includes a checkpoint or a parent label. That changes the record.

There is also an independent check in the signed-word interface. [Signs.obl](Signs.obl) compares the ordered products XI·XX and IJ·IZ, where J=XZ in the runner. Both give the same signed word +IX. Reversing the first gives +IX and reversing the second gives −IX. The order comparison reveals the bit. A single ordered product need not. These are signed words, a separate representation from F18 turns.

## 3. Minimum repair

**After the sum is known**, one Boolean distinction suffices in any ambiguous fibre of T_z. Keep B(z,x). Zero additional bits cannot work there because of the collision. Formally, on any restricted family of pairs the map T_z alone suffices exactly when, for each fixed z, every difference between possible first parents belongs to the hyperplane z⊥. This follows by subtracting their bits.

**Before the other parent is known**, suppose the only extra record is R(x), prepared independently of q and z. Across all distinct nonzero pairs at rank n≥4, (T_z,R(x)) recovers the bit exactly when R separates all nonzero profiles. To see this, let x and u be different nonzero profiles sharing a code. Of the 2^(n−1) sums hitting x+u, at most two equal x or u. Choose any remaining z. Then (x,x+z) and (u,u+z) are legal, have the same action and code, and opposite bits. Conversely a code identifying x allows the marked test. The minimum is 2^n−1 symbols, or n fixed binary digits. [Prior.lean](Prior.lean#L48) proves the equivalence assuming every positive plane admits an active orthogonal vector. This holds because the plane is nondegenerate and its orthogonal complement has dimension n−2. At rank two all distinct nonzero pairs are positive.

## 4. When does the unmarked action remember?

Here is a necessary and sufficient condition. Consider assignments U to all distinct nonzero pairs. Require geometry preservation and the representation test above. On positive pairs assume the map is T_z. This last condition follows from the [previous span bound](../derivation/PositivePlane.lean#L23). The following equivalence needs **no span bound for silent pairs**.

> The complete map determines e if and only if every silent pair moves at least one target w with B(w,U(w))=0.

A move means a change of comparison profile. To prove necessity, suppose some silent pair makes no such move. Its map fixes the whole hyperplane z⊥. [Enact.fixed_forces_turn](../enactment/Composition.lean#L46) then forces T_z. This collides with a positive decomposition of the same sum. Conversely, if all silent pairs have such a move, testing for its existence separates them from all positive pairs, since no T_z has one. [Parent.criterion](Motion.lean#L75) proves both directions.

In particular a single elementary turn representing the sum **cannot** retain the bit across the mixed domain. Even supplying the bit as a control cannot help if all available output profiles stay in span{z,w}. [Parent.one_direction](Motion.lean#L108) forces T_z for every such isometry with the required self-read.

In the earlier three-input grammar the bit-preserving alternative on silent pairs is exactly C=T_q T_x. For a common positive target a, C(a)=a+z despite B(a,C(a))=0. Both individual turns hit. This produces the required silent net change. [SilentChange.obl](SilentChange.obl) detects it using fixed target probes across all seven decompositions of c. When w hits z, C(w) is the product of w with the unique hitting parent.

**Execution and selection.** F13 preserves the written derivation. F20 and F22 determine what follows under a specified continuation. The prefix can end after the positive productions and brackets. The alternative calculation selects a parent internally and still realizes T_z. Thus selection during one computation, selection of a net transformation, and the obligation to start a computation are independent questions here. The primitives do not impose the map-only retention target or initiate a turn.

## Verification

See [the run record](Run.md) for exact assumptions, tests, limitations and replay. The original programs, checked Lean certificates, unmodified emissions and evaluator logs are stored alongside this report.
