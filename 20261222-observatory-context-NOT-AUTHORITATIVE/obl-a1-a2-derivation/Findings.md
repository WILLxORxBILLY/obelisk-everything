# A1 and A2 · Proposed amendment to decisions 03, 04 and 16

[Earlier recommendations](../obl-reconciliation-20261220/Decisions.md) · [Authored amendment](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/D6/text.md) · [Lean proofs](Boundary.lean) · [Axiom report](check.log) · [One-reply example](Decision.obl) · [Native receipt](receipt.json)

## A1. Separate application, transformation, admission and occurrence

On supplied input x, a query q has a determined value q(x). A value alone specifies no physical or historical event. With the same probes, values, comparison, permission relation and deterministic conditional updates, a service that receives no invocation can have the empty trace. A service invoked once can have a one-step trace. A rule requiring one of those behaviors is an extra premise. An already applied probe has an input and an occurrence by hypothesis.

With the additional F2 comparison assumptions and F8 bilinear extension, fix an actor a. Assume the intervention can only leave a target x alone or add a to it. Let f(x) be the bit choosing addition and b(x) = B(a,x). Require the same transformation on the whole target carrier to preserve pairwise B. Alternation cancels the quadratic term. Preservation is precisely

    f(x)b(y) = f(y)b(x)    for every x,y.

For a visible actor choose z with b(z)=1. Then f(x)=f(z)b(x) for every x. Either f is zero or f=b. Both work. This derives the F18 turn as the unique nonidentity map within these constraints, even allowing arbitrary nonlinear selectors. The Lean proof takes the three bilinear shift identities as explicit hypotheses. It proves the exact selector equivalence. When a has no positive comparison, those identities make every f preserve B. A nonzero radical direction can still matter under some other interface.

The transformation acts on the full family of possible targets. Merely preserving the one comparison between actor and actual target gives no such rigidity. Indeed B(a,x+a)=B(a,x) for every x. Both choices always preserve that one bit. If only participating pairs are transformed, justify the extension to a carrier-wide map before invoking the result.

The F19 forward crossing additionally moves a past x while preserving the product of turns. Under that requirement the new first turn must be T_a T_x T_a⁻¹. Identifying a particular label for that turn needs faithfulness or a convention. On a silent comparison, F19 exchanges ordered slots. Refusal with no swap and an admitted silent crossing differ. Nothing here requires a slot order, locality, contact, an actor direction or a positive guard. An identity reply may itself distinguish a history. If the mode specifies precisely the effective target changes of the nontrivial turn, their guard is b(x)=1 by calculation.

## A2. Selection relative to an obligation

Fix what the chooser can actually observe. Let C be a class of preparations presenting the same view. For a required single action that must be admitted and meet all declared constraints, intersect the successful menus across C. This is necessary and sufficient for a view-only choice on that class. If the reply must support a later decision, success must include a single decoder or continuing policy on the observations available then. Never substitute independent hidden-state policies. Uniformity under relabeling adds the further requirement that a selected named action be fixed by every symmetry of the visible situation. Existence on a full orbit then follows by transport.

On an unresolved class let q be a required bit. A single fixed candidate supplies one truthful deterministic bit r. Assume no other informative effect or side channel. Exact recovery is equivalent to r=q XOR c for some constant c on the class. Choose one case of each q value. Their replies must differ, exhausting the binary alphabet. Every other case is then forced into its answer's class. Conversely XOR c decodes. The choice of encoding may depend on the previously known class. The receiver must know the decoder.

In Decision.obl the target is the conjunction of two hidden bits. The first coordinate has a 2–2 split, leaving the target open on the positive side. A detector positive only on the joint-positive case has a 3–1 split and resolves the target outright. The detector is explicitly supplied as a hypothetical instrument. Its physical availability would require its own justification. If only the two coordinates are available and two replies are permitted, both orders succeed. The single-reply assumption therefore does real work. All seven finite judgments passed.

For a finite adaptive horizon and observations of a fixed quantity, start with classes on which the target is constant. A candidate first action works with k+1 replies if it is legal throughout the class and every possible observed reply leads to a class solvable within k replies. This is an induction on the depth of the decision tree. For state-changing probes track both the initial hypothesis and current state when the target concerns the past. Include refusal and cost according to contract. This construction computes a set of sufficient first moves. A singleton under a required response forces a choice. A tie leaves alternatives. An empty set reports that the obligation cannot be met with this information, action set and budget.

## Recommendation pending author choice

Use explicit application as the minimal interaction. Add typed changes only under a justified law. Allow an observation even when the target stays unchanged. An outstanding query can impose a response obligation under an authorization. Let the formulation specify which answers, futures or progress must be preserved. Derive viable first moves. Report unresolved symmetry and lack of a plan separately. Optimize only by a declared ordering. A standing commitment to seek questions without a supplied goal is a further foundational choice. The compiler can enforce it once defined. It cannot infer the commitment from the Boolean operations.
