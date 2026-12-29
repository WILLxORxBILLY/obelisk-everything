# Must a newly made distinction participate again?

**No general obligation follows.** In the positive retained-item model a new result can be removed from a continuation while retaining access to every other comparison row the continuation reached. There is also an exact positive result. If development has to remain inside the same two hidden partner profiles, every positive link between them requires their difference as an operand. If the newly made item is the only available representative, sufficiently deep development inside that pair must use the very item.

[Interactive example](index.html) · [Native example](FirstUse.obl) · [Sharp length bound](Tradeoff.md) · [Verification](#verification)

## 1. What counts as participation?

A performed comparison is already granted. Use the [existing retained-item formulation](../active-existence/sources/WhatIsCounted.lean) and the [positive dictionary interpretation](../active-existence/Bridge.lean). An ordered pair of present items can be enacted when it compares positively. Its result is a retained construction name. Repeating an act adds another occurrence to the history, and leaves the same structural name available. The parents stay present. These are the hypotheses for the trace results. They were used in the [preceding study](../fixation/README.md). They are one existing formulation under [F12](../active-existence/sources/spec/F12.md). No step here makes that formulation universal.

Write Q for the new ordered item made from two names with profiles a and b, and q for its comparison row. A **use** means a later act takes the indicated item or a representative of the indicated row as an operand. Repeating Q's birth is a separate occurrence and need not use Q. All profile equalities are modulo equal comparison rows, allowing degenerate dictionaries.

| What is required? | What follows? |
|---|---|
| A further act solely because Q exists | No. The supplied history may end at Q. |
| Any finite list of other reachable row targets | One continuation reaches them all without using or remaking q. Extra intermediate rows may appear. |
| A specified reachable construction J | Use of fresh Q is inevitable exactly when J's construction includes an act with Q as an input. |
| Arbitrary construction depth in the unrestricted retained model | The exact Q can be avoided. Avoidance of its row is characterized by a fourth active row. |
| Arbitrary depth with every additional result in a specified positive pair x,y | If q=x+y, that row is required. Q can be avoided exactly when another name of q is already available. |
| Every positive replacement stays in the identified two-partner class | The actor row is x+y, and each step exchanges partners. |
| A bound on the number of acts | The bound can force a minimum number of direct uses in the family below. The primitives supply no such bound. |

In [F13](../active-existence/sources/spec/F13.md) the meaning and the derivation are separate. [F20](../active-existence/sources/spec/F20.md) histories are ordered and finite. Arbitrary depth means a witness for every requested finite depth. The constructions giving these witnesses are consistent prefixes. Neither a clock nor an infinite trace object is needed.

## 2. Eliminating a new row from every later calculation

Start with B(a,b)=1 and q=a+b. Suppose B(q,t)=1. By [F8](../active-existence/sources/spec/F8.md),

    B(a,t) XOR B(b,t) = 1.

Exactly one parent hits t. Call it a, exchanging the letters in this argument if needed. Then

    B(b,a+t) = B(b,a) XOR B(b,t) = 1.
    b+(a+t) = q+t.

Thus both steps in the following existing-language alternative are positive.

```text
q = produce(a,b)
direct = produce(q,c)
ac = produce(a,c)
recovered = produce(b,ac)
```

This fragment uses c for t and the dictionary of [FirstUse.obl](FirstUse.obl). If t has b's row, the desired result is a itself and no step is needed. Otherwise a+t cannot equal q. The output q+t differs from q by positivity. Already available rows can be reused at either step.

[Bypass.lean](Bypass.lean) proves this for an arbitrary binary dictionary with symmetry and zero diagonal. [Eliminate.lean](Eliminate.lean) inducts on the whole supplied positive continuation. It maintains a representative of every row so far apart from q. A product returning q is skipped. An ordinary product takes at most one step. A product with an operand in row q takes at most two. At each step already present results are skipped.

For a continuation of length L, there is **one legal replacement of length at most 2L** in which every added row is new, no operand or output has row q, and every other row attained by the original history is available at the end. The replacement can start just after Q was made. It can even start immediately before that act when comparing alternative derivations. The historical act is never deleted from the actual record.

The proof is about attainable rows. It permits different intermediate readings, names, total length and [F22](../active-existence/sources/spec/F22.md) permissions. It assumes that one can consider any legal sequence of positive acts on retained items. It does not turn knowledge of a hidden profile into a local choice procedure.

## 3. Why this does not defeat the earlier identity result

The [identity study](../identity/README.md) fixes a callable self turn, certain shared marks, and arbitrary common comparison terms. If the self slot is identified and two different partner rows x and y remain possible, then B(x,y)=1. [Moving.lean](../fixation/Moving.lean) proves that a positive replacement of the partner preserves the class exactly when the actor has row x+y.

Take self q and partner t with B(q,t)=1. The hidden alternatives are t and t+q. Here the row forced on each positive replacement is q itself. In the parent route, B(q,a)=1, so

    B(q,a+t) = 1 XOR 1 = 0.

The detour leaves the active class at its first step and returns at the second. Also B(a,t+q) is the opposite of B(a,t). A selector reading only the common class cannot choose the first positive **named** parent correctly on both alternatives. Giving it the absolute parent reading would already split the class. [Factor.lean](Factor.lean) proves these conclusions.

The explicit example has a,b,c,d as in [FirstUse.obl](FirstUse.obl), fixed marks c+d and b+c, self q and partner c. [LinksUse.lean](LinksUse.lean) checks identification, ambiguity of c and q+c, the class exit through a+c and the compulsory actor. Marks describe the observation and supply no additional retained item. The named parent detour is an alternative construction viewed from outside that restricted interface.

In the total profile language the following identities hold on *all* inputs, including silent ones, for B(a,b)=1. Write F for `produce` and T for `turn`.

    F(F(a,b),t) = F(b,F(a,t)) + F(a,F(b,t))
    T_q(t) = T_a(T_b(T_a(t))).

The first sum is profile XOR. The second identity is the [F18](../active-existence/sources/spec/F18.md) conjugation behind [F19](../active-existence/sources/spec/F19.md). [ParentPaths.obl](ParentPaths.obl) checks all 16 inputs of the example. [Factor.lean](Factor.lean) proves the formulas generally. These total expressions can evaluate silent branches, and intermediate values may include q on parent inputs. The strictly positive elimination proof separately handles these cases.

## 4. How much depth can avoid q?

[GrowthAvoid.lean](GrowthAvoid.lean) proves the criterion for any excluded row. A continuation of unbounded depth avoiding that row as input exists exactly when some already available positive pair has **both operands and its output** outside the excluded row. If such a pair exists, keep one operand and feed the result back to it. Depth increases even though the profile alternates. Otherwise every permitted avoiding result has the excluded row. No such result can supply the next input, so the old maximum depth increases by at most one.

For a positive birth q=a+b, [Triangle.lean](Triangle.lean) gives a simpler equivalent test. **Some fourth retained row outside {a,b,q} must hit a retained item.** An outside row hitting q, or producing q with its partner, hits one parent and hence supplies a positive pair avoiding q. Conversely a positive pair entirely inside {a,b} can only return q. In the charge plane continued unbounded depth therefore requires q's row. A fourth row silent to every retained item would not suffice.

The exact name behaves differently. [Name.lean](Name.lean) proves that the reversed construction (b,a) supplies a different name with q's row. After that one act, nesting the reversed name with a parent gives arbitrary depth without ever using Q. [Names.obl](Names.obl) checks the profile calculations. The Lean bridge confirms that making the alias changes the exact named permission state.

In a suffix confined to the two partner rows x,y, the reverse construction would emit q=x+y outside that pair. If a partner is available, [Name.inside](Name.lean) proves that arbitrary depth avoiding Q is then possible **if and only if a different representative of q was already present**. The proof uses [the previous dependency theorem](../fixation/Branches.lean). Every act using a newly available partner to produce another partner needs a previously available representative of q.

## 5. An exact obligation without a deadline

[Obligation.lean](Obligation.lean) uses [the existing account of construction ancestry](../active-existence/Past.lean). Immediately after the first formation of Q, it has never yet been an input. For any reachable exact target J, every successful continuation uses Q precisely when an act in J's ancestry takes Q as an operand. The necessity direction follows from the named dependency tree. For sufficiency of avoidance, perform the target's own construction.

Even with such a goal, every permitted prefix can be followed by a realization of J. Combining this with the reversed-name witness gives arbitrarily deep delays before a necessary use. A demand for the descendant constrains what must happen somewhere in a successful history. It cannot by itself specify the next event or require a successful history to run.

## 6. When direct participation saves acts

The [length theorem](Tradeoff.md) exhibits N requested targets and a fresh q. If exactly D targets are first created directly with an operand in row q, the minimum continuation length in this family is 2N−D. Avoiding Q alone costs N+1. Avoiding every representative costs 2N. Using Q for every target costs N. All subsets of D targets attain the same count. The construction proves the factor two in the general upper bound is sharp for arbitrarily many demands.

The count measures positive acts, independently of paid `change` nodes. Nothing selects a shortest trace by default. The distinction between possible actions and selection remains the one in [D6](../active-existence/sources/spec/D6.md) and [D7](../active-existence/sources/spec/D7.md).

## Verification

[Commands and exits](evidence/commands.log) · [Verification log](evidence/verification.log) · [Source hashes](evidence/results.json) · [Independent checks](evidence/audit.json) · [Page checks](evidence/page.log)

| Native program | Judgments | Run | Checked source |
|---|---:|---|---|
| [FirstUse](FirstUse.obl) | 21 | [JSON](evidence/FirstUse.json) | [Lean](evidence/FirstUse.lean) |
| [Names](Names.obl) | 17 | [JSON](evidence/Names.json) | [Lean](evidence/Names.lean) |
| [ParentPaths](ParentPaths.obl) | 14 | [JSON](evidence/ParentPaths.json) | [Lean](evidence/ParentPaths.lean) |

All 52 judgments passed. Each individually reversed control failed exactly at its own index. Lean 4.36.0 checked 51 supplemental theorem dependency reports and 78 reports from the three generated certificates. No added axiom, proof placeholder or native_decide. Dependencies are subsets of propext, Classical.choice and Quot.sound. The raw certify calls exited 2 because StandardComplexity was unavailable. Only its unused import was removed for the checked versions. Both sources and logs are preserved. The earlier isolated evaluator uses the collection's obelisk-core stand-in. These tests check that dictionary and the listed proofs. The general lower bound in Tradeoff.md is a separate written proof.

[The audit](audit.py) checks 1,920 ordered positive-pair and target combinations, 4,096 initial inventories for fixed a,b in the four-dimensional example, and all 30 target subsets for N=1 through 4. It recovers all 22,458 additional rows across those inventories. The [offline illustration test](test_page.py) checks 340 assignments per screen width at 360 and 1120 pixels.

### Replay

The archive contains the preceding [fixation package](../fixation/README.md#replay) unchanged. This is a local supplement to research commit a633699f71fa0ee615bd8b0d62ae6daad56552aa on base 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. Follow the preceding replay through its verifier. Use Python 3.12, Lean 4.36.0 on PATH and a fresh destination. The last test needs Playwright and Chromium. From participation/ the commands are

```sh
sha256sum -c MANIFEST.sha256
base=/workspace/scratch/obelisk
python -B verify.py "$base/boundary/replay" "$base/participation/release" "$base/access/release" "$base/formation/release" "$base/active-existence/release" "$base/fixation/checked" "$base/turn/verified" "$base/orientation/verified"
python -B audit.py | diff - evidence/audit.json
python -B test_page.py | diff - evidence/page.log
```
