# What must disappear at two ends?

**An active line already has two complementary projections. Losing a distinction requires identifying alternatives somewhere.** There is an exact place where that happens in native Obelisk. The outer line of a composition omits its junction. A comparison at that same meeting can identify the junction, and the complete ordered action on a vector can be reversible. These three statements hold for the same two expressions.

This investigation starts with an existing expression. Nothing below gives another entity authority to activate it. The question is what follows about a *further* comparison, what must survive it, and which contact could serve. The seven programs use the unchanged dictionary. A named reading, candidate policy or bank of cases in a test is a hypothesis to vary. None is installed as a rule.

[Run the selector experiment](Selection.html) · [Reproduction, sources and assumptions](REPLAY.md)

## 1. What counts as loss?

F15 tests pairs of cases. With record R and required answer q,

    R covers q   ⇔   for every x,y,  R(x) = R(y) implies q(x) = q(y).

If two required answers differ on one record, even unlimited deterministic processing of *only that record* keeps them together. If the record already covers the answer, retaining an additional result beside it cannot break coverage. Both implications are [proved for arbitrary record types](Paths.lean#L6). This is why a comparison that ignores something and a participant that forgets something must be tested separately.

Here are four explicit choices of input and output. Changing either column changes the preservation question.

| Input | Available result | What can be recovered? |
|---|---|---|
| A vector, with active line T fixed | The vector after T acts | All of it |
| Two normalized expressions meeting at one fixed port | Their ordered product | Their difference, up to a common translation of the inputs |
| An ordered path through a junction | The single composed line | Its outer ends, with the junction absent |
| That same path | Incidences of the composed line and of either specified leg | The entire ordered path |

The rational carrier, the ordered line value and the binary readings have different types. Each calculation below identifies its type. An independent label for the identity or history of a sovereign participant is never inferred from an equal geometry.

## 2. An active expression

**Setpoints.** In one meridian θ a cell is given by x = 1−h and y = r. Its radial setpoint has depths (x,x) and its vertical setpoint (y,y). Together they recover (r,θ,h) = (y,θ,1−x). Each alone can give the same answer for distinct active cells. For example (1/4,1/2) and (1/4,3/4) agree radially, and (1/4,3/4) and (1/2,3/4) agree vertically. All satisfy 0 < x < y ≤ 1. The [joint recovery proof](Ends.lean#L112) even holds without strictness. For a collection of cells, forgetting which two setpoints belong together is another projection. For 0 < a < b < c < d ≤ 1, the two assignments (a,c),(b,d) and (a,d),(b,c) have identical separate lists.

**The rational line action.** Let p and q be two nonparallel directions and d = [p,q] their nonzero determinant. Using the actual el in the dictionary's Lean dependencies,

    T = el(p,q) = [ −(p₁q₂+q₁p₂)     2p₁q₁ ]
                  [ −2p₂q₂              p₁q₂+q₁p₂ ]
    Tp = −d p          Tq = d q          T² = d² I.

There is activity in the opposite rates. Both rates are nonzero. On vectors the inverse is T/d². On directions the action is an involution fixing both ends. Swapping the arguments preserves T and changes the sign of d. The unordered geometry therefore cannot itself tell the interpreter which end was written first. [Ends.active and word](Ends.lean#L42) also handle any nonzero traceless rational action with two independent eigenvectors and any fixed finite sequence of such actions. Two *different* sequences applied to different origins can collide.

The line supplies projections onto its ends over the rationals,

    Pp = (I − T/d)/2          Pq = (I + T/d)/2
    Pp + Pq = I              Pp Pq = 0.

Each kills the opposite eigenvector and retains its own. Both together reconstruct the input. [The proofs](Ends.lean#L59) work with the unnormalized numerators kI+T for k = ±d. They also give (kI+T)T = k(kI+T). Even watching the same component after arbitrarily many applications of T can never reveal the other component. Division by two belongs to this rational model. No division by two is used on binary readings.

### When does one more act reveal something?

Give the observer *one* nonzero linear reading L(x,y) = ux + vy on the rational plane. Allow the observer to keep its earlier reading. The kernel direction is w = (−v,u). The determinant of the two rows L and LT is −T.fixPoly(w). Consequently,

| Hidden direction | Information in L(v), L(Tv), L(T²v), … |
|---|---|
| Either end of T | One reading's worth forever |
| Any other direction | The full original vector after the second reading |

Indeed T² is scalar, so all later readings are multiples of the first two. The first reading alone always has a kernel. This gives an exact condition under which *one application is necessary and sufficient for full recovery in this observation test*. If the first reading is discarded and only the latest scalar survives, a single scalar at any fixed count still fails.

For T = diag(−1,1), the reading y hides x forever. The reading x+y followed by −x+y recovers x by half the difference and y by half the sum. The active line is identical. The channel changes. [Ends.single_fails through all_samples](Ends.lean#L129) prove the classification. This is a theorem on the mathematical realization. Native compare(port, lines) is a bit of incidence, so a separate native test appears below.

## 3. What actually crosses a common port?

Choose coordinates Q=(1,0) and normalize the other ends to (a,1) and (b,1). In this chart the dictionary's line is T(a) = [[−1,2a],[0,1]]. Negating both factors gives the convention of the language walkthrough. For a ≠ b,

    T(a) T(b) (x,y) = (x + 2(a−b)y, y)
    [T(a),T(b)] (x,y) = (4(a−b)y, 0).

There are three different questions here.

1. **Which two expressions met?** The product is unchanged under (a,b) ↦ (a+t,b+t). Equality of the products implies precisely that relation. Even all the products against a single common reference determine the participants only up to one shared translation. A participant that knows its own coordinate and the signed difference can reconstruct the other. This last claim concerns the full difference, which contains more information than the Boolean witness.
2. **What happened to the vector?** Reverse the order and the shift is undone. The entire vector survives. The result being insufficient to identify both operands coexists with its invertible action on the vector.
3. **What if only the commutator acts?** Its image and kernel are both Q. It destroys a component. It is square-zero, so calling it an idempotent projection would be inaccurate. As an *operator* it locates the very junction that compilation will omit.

[Ends.shared](Ends.lean#L82) checks singularity for an arbitrary nonzero junction and nonparallel outer ends. [The normalized calculation and its converse](Ends.lean#L186) include the common translation, inverse and family result. Normalization is important. Bare projective directions have no absolute scale.

[Contact.obl](Contact.obl) compares the two pairs (0,1) and (1,2). Both give the same meeting at A, including the same two witness scores 0 and 64. Their outer lines BC and CD differ. The final control deliberately compares BA with AB. Their matrices coincide, so the inner commutator is zero. Even a disjoint test line CD then passes witness. Reading a zero score as attachment requires a genuine nonzero boundary commutator.

## 4. The exact loss in native composition

For pairwise distinct p,q,r, write the two ordered inputs as pq and qr. Permission requires the matching middle and two distinct outer ends. In the coordinate examples all distinct names represent nonparallel directions. A one-end result is refused. When accepted the one line returned is pr.

For a port i let L, R and O be the incidence bits at i of the left leg, right leg and outside line. The four rows exhaust the cases.

| i | L | R | other(L,R) = O | change(L,R) |
|---|---:|---:|---:|---:|
| p | 1 | 0 | 1 | 0 |
| q | 1 | 1 | 0 | 1 |
| r | 0 | 1 | 1 | 0 |
| Elsewhere | 0 | 0 | 0 | 0 |

**The common end cancels in exactly the reading in which the outside line appears. The same common end is the only positive bit of the crossing.** These are identities of readings on legal pairs. They do not give a free constructor for the output line or determine whether a call was made. The language charges one paid change for compose. In the form calculation, compilation satisfies 2[p,r] form(pq) form(qr) = cross(pq,qr) form(pr). The two factors fixing q also have a commutator that kills q, so a linear combination and bracket alone cannot generate the outer line, which does not fix q.

Given O and L, recover R by other(O,L), and conversely. The intersection identifies q. The remaining endpoint of L is p and that of R is r. In contrast O plus the location of q still leaves path reversal if the outer ends have no roles. [Lines.lean](Lines.lean#L67) proves the identities and both reconstructions. [Incidence.obl](Incidence.obl) checks all 24 legal ordered paths on four ports, including the missing orientation. The [emitted case tables](Lines.lean#L142) are checked for distinctness, range and correct composition.

### The smallest junction collision

From [Junction.obl](Junction.obl), with A=(1,0), B=(0,1), C=(1,1), D=(1,−1),

    compose(AB,BC) → AC       witness(AB, AB, BC) succeeds    square 0
    compose(AD,DC) → AC       witness(AB, AD, DC) fails       square 64

The test uses the original operands. The identity for a shared q gives square 64[p,r]² form(test,q)². Thus the distinction exists at the meeting. All four incidences of the returned line meanwhile read (1,0,1,0) on both paths. Even its *ordered value* is identical. Native covers and derive both refute recovery, and force reports a free bit. The receipt identifies two required supplementary labels.

With n pairwise nonparallel ports and all allowed intermediates present, each ordered outside line has exactly n−2 possible middles. Three ports give only one. Four are the first collision. An additional record permits complete path recovery exactly if it separates possible middles within every fixed outer line. [Lines.exact_side](Lines.lean#L50) proves that criterion for arbitrary sets of paths. For n ≥ 3 this costs at least n−2 possible labels in the complete case. A fixed known right leg qr makes the composition injective on successful left inputs, with inverse right leg rq. [Roles.obl](Roles.obl) checks this and also shows how AB and BA, equal under every incidence reading, disagree on permission to compose with BC.

The receipt still contains both input ports of each leg. A diagnostic receipt is evidence about the call. It does not grant a running expression access to a log. Nor does the existence of a return value erase the two participants. If the only surviving state were AC in both paths, every present-only deterministic continuation with the same remaining inputs would agree on them forever.

### Does a missing junction force a return?

From AC, CB and CD are both legal. Restoring AB specifically requires CB. Restoring AD requires CD. [Lines.reverse_iff](Lines.lean#L29) gives the general unique inverse on an actual successful path. Restoring just the distinction permits both the original assignment and its swap, as the last six judgments of Junction show. With AC alone neither assignment can be chosen by origin. Distinct results listed in separate case rows test candidate assignments and do not furnish a hidden selector.

[PortRead.obl](PortRead.obl) instead asks whether an old B versus D distinction can reach the C reading. The two origins AB and AD are both silent there. With only that final reading, the empty suffix fails. Keeping the old inputs available to the composition itself, one successful right composition per case suffices. There are four possible pairs of resulting second ends CC, CB, DC and DB. Exactly CB and DC preserve the distinction, with opposite bit conventions. Thus some movement is needed for this transfer, with two successful one-step selections. Keeping the B reading from the start already suffices.

## 5. A selection theorem derived from the legal geometry

Take the directed line *as the present state* for this test. Supply a set of available lines and allow all successful right compositions within it. No priority, clock, waiting action, compulsory overwriting or probability is assumed. We first classify possibilities, then condition on taking steps.

For two line states x and y, some right composition carries x to y **if and only if** their first ends coincide and their second ends differ. The right operand is uniquely the line from the old second end to the new second end. This is [Lines.move and unique_rhs](Lines.lean#L13).

Thus, even through arbitrarily many successful compositions with arbitrary choices, the first end survives. With the complete menu and an observer of the whole present line, the only original questions recoverable over *all* paths with no step label are functions of that first end. Any two lines with that same first end are either equal or one step apart. If a reading of the current line hides information too, it must already cover the question. [Lines.survives](Lines.lean#L124) proves both directions.

### Exactly how an unknown count changes the result

Fix the first end A. Let x range over the available second ends and f(x) be the new second end selected from the present line. Require only successful moves when testing a *total moving policy*. This excludes calls that return a refusal. It does not assert that such a policy must exist or run.

- With a known count and fixed policy, preserving every original state at every common count is equivalent to injectivity of f. Necessity follows at one step. Sufficiency follows by composition.
- With no count, use the same decoder for every possible origin and every finite prefix, including zero further calls. The origin x after one step and origin f(x) after zero steps show the same line. Therefore q(x) = q(f(x)). Conversely this equality holds along the path by induction and the original question can be read at any point. This is [Paths.pool_iff](Paths.lean#L24).

Combine that equality with the port constraint. For an original question q the exact possibilities from x are

    all y such that y differs from x and q(y) equals q(x).

[Policies.candidates](Policies.lean#L18) derives this on an arbitrary bank with the same first end, distinct states and full right composition. A class of m states with one common q answer therefore gives m−1 choices at each of those states. In a finite bank there are ∏ (m−1)^m total moving policies over the nonempty classes. A singleton prevents one. Pairs force the partner. Larger classes permit alternatives. This count assumes only a deterministic function of the full present line, with no requirement of global injectivity.

### Three possible second ends

[Continuing.obl](Continuing.obl) takes AB, AC and AD. There are eight moving policies. Exactly two preserve all distinctions at every common count, the two opposite three-cycles. They disagree everywhere. Yet no moving policy on these three states can keep even one nonconstant original question without a count. Any nontrivial partition of three states has a singleton. [Policies.Three](Policies.lean#L48) proves the two results on the emitted machine.

### Four possible second ends and one observed move

[Paired.obl](Paired.obl) takes AB, AC, AD, AE. Suppose AB has already become AC under the same present-only selector, and the question is whether **any** nonconstant original distinction can survive without a count. The observer has the current line. The actor can distinguish every current line as well. The 12 available operands are exactly the directed links between two different second ends.

There must be at least two classes. Each needs at least two states. Four leaves only 2 + 2. The witnessed AB → AC puts B and C together, leaving D and E together. Every second end now has a single partner.

    AB ⇄ AC          AD ⇄ AE

The question itself is determined up to the names of its two values. The native bit other(compare(B,start), compare(C,start)) implements it. The actor still needs to distinguish B from C to pick BC versus CB. The same bit alone fails reuse. [Policies.Four.forced](Policies.lean#L123) quantifies over **all** question types and all enabled present-only choices on the emitted machine. [Existence](Policies.lean#L158) supplies the actual surviving bit.

There are 27 total moving policies after that one witnessed edge. Three preserve the whole state at every common count. Only the paired one preserves any nonconstant question under the single decoder across unknown counts. For a direct control, the four-cycle B → C → D → E → B has the same first edge and preserves everything at each known count. At C it chooses CD instead of CB. It cannot keep the old distinction with the count hidden. The [interactive table](Selection.html) enumerates the 27 possibilities. This count is an enumeration, while the uniqueness result has a separate proof.

Remove the witnessed edge and three different pairings remain. Add a fifth available second end and the observed B → C is consistent with both directions of a three-cycle on the other three while B and C exchange. Permit the trace to end and no extra event is required. The four-state conclusion has specific hypotheses.

## 6. Execution

An existing sovereign expression can be active, a meeting can have happened, and a junction can be unique. None of these facts specifies which result constitutes the *entire* next record. The examples give three logically different outcomes.

- If the requirement is continuing preservation and the distinction is still available, shortening an acceptable trace preserves the requirement. A prefix stopping at an already witnessed event uses no additional operation. This is [restriction of a preservation test](Paths.lean#L41), with F20's empty suffix.
- If a particular final readout already identifies two required answers, a successful route may need to act while the inputs can still be distinguished. With at least one successful route, **all successes must move exactly when zero further acts fail the test**. [Paths.need_nonempty](Paths.lean#L49) and PortRead give the criterion and an example.
- If every retained distinction between the two histories is gone, a present-only function on that remainder alone cannot choose different repairs for them. Providing a still-distinct participant, excitation or input changes the record.

The strongest conclusion is local. Geometry determines what cancels, what survives, when a return is unique and when a specified reading can learn by acting. The actual loss can be forced by an operation. Which operation occurs, and whether its partial answer exhausts what either participant retains, are separate questions. No selector or execution rule was added to obtain these results.
