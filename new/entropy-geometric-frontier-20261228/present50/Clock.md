# When loss makes the old six rays sufficient

Keep every expression on the [restricted rays](../floor48/Floor.md) after preparation. In this chapter alone log means natural log. A matched pair of the same parity has prospective log radius $k+x_i+x_j+\delta$ from current parent log radii, with $k=\tfrac12\log(108/7)$ or $\tfrac12\log(112/27)$, both between .7 and 1.4. Use $|\delta|\le E=.006$, including the old [.995,1.005] range. Disturbance precedes the cap. Refusals leave the operands intact apart from ordinary loss.

**Criterion for a class of service histories.** On successive work events, including failed attempts, let a common cumulative log loss be nondecreasing. No reading of it is available. The allowed common sequences are specified independently of decisions. All exact common histories are allowed, with arbitrary contact errors. Additional monotone individual losses may differ from the common loss by at most $S=.001$ on each storage interval used below, including all prefixes. Provide repeated opportunities on every outstanding clause with common exposure gap at most $G=.004$ from entry and between visits, indefinitely if pending. Start each new layer at the last success of its predecessor, billing overhead against the next gap. Use nonconsuming access and actual filled-slot guards.

Under these hypotheses unbounded productive depth with **all operands retiring**, for every history, is possible iff every common sequence has divergent total loss. The sufficient construction also sustains arbitrary finite-width [binary logic](Logic.md) within the gap budget. Neither a uniform rate nor an external clock reading is needed. These progress and access premises are real constraints.

## Sufficiency by first successful contact

Begin each layer with one parity and logs in $[-A,0]$, $A=.25$. Each output has exactly one phase-compatible clause. With starting sum $w=k+x_i+x_j$, a visit at common exposure l attempts $w-2l+d$, with $|d|\le F=E+2S=.008$. Even the first visit overflows since $.7>2A+F+2G$. Divergence and repeated visits force a first success. Its exposure satisfies
$$
       (w-F)/2\le l<(w+F)/2+G
$$
by the preceding overflow. All slots therefore complete at common exposure $.096\le L<.708$. The child at the cut has log
$$
           y=w/2-L+e_i,\qquad |e_i|\le D=3F/2+G+S=.017 ,
$$
by subtracting the remaining individual loss. Every log is nonpositive. The last child is above $-2F-2G=-.024$. Throughout the layer even old inputs exceed $\exp(-.25-.708-.001)>1/3$. Success cannot skip the floor.

Include a triangle whose next three members each use the other two. Write R for its log diameter and X for total diameter, including this triangle. Differences of its three raw sums cancel one term. Thus $R'\le R/2+2D$. Any compute layer gives $X'\le X+2D$. Follow every compute layer with a pass using one data and one triangle input for each data output. Now $X''\le(X'+R')/2+2D$. It follows that $R\le4D$, $X\le10D$ at compute entry are invariant, with $X'\le12D$ in between. Even the widest layer has every log above $-.024-12D=-.228$, closing induction.

Prepare every initial slot with the corresponding cyclic P,Q at radius $\sqrt{16/21}$ before errors. Use at most G common exposure for this block and the same individual bounds. Diameter is at most $2E+3(G+S)=.027$ and the log limits hold. This pays for every loaded variant, with input-dependent addresses supplied. The rotating triangle is replaced continuously. The [Lean file](lean/Drift.lean) checks the bracket, centering, summable-tail correction and a separate triangle invariant with its own example constants.

## Necessity without an assumption about the policy

Suppose a common sequence has finite total. Work on it exactly and choose a finite cut after which remaining loss is below $E/4$. Record virtual log radii at this cut or at later birth. Thereafter let each attempted product gain include the two parents' cumulative losses since cut or birth, plus an arbitrary adversarial perturbation of magnitude at most $E/2$. It stays admissible and the wall sees exactly the virtual intact product. Actual extinction or subthreshold demand can only hurt service. The argument allows a controller that sees more than just the wall.

For clarity here is the retire-all version of the [moving-grid obstruction](../signal49/Minimum.md). Subtract fixed reference logs satisfying the two parity equations so that virtual product logs add. All usable virtual values lie in a bounded interval. Round them to shadows on a grid of width $E/2$. Every new candidate can be placed at the sum of parent shadows using at most $E/2$. Wait for the finite old population to retire. If it never does an operand is permanent. Now all shadows are exact. Enlarge grid width by a fixed factor greater than one small enough to move each bounded shadow by at most $E/4$, and repeat. After finitely many such epochs the only bounded shadow is zero. Thereafter choose positive perturbation $E/2$ on every product. Each child exceeds either parent by at least $E/4$ in these bounded coordinates. Depth is bounded, a contradiction. Report 49's changing gauge also excludes just one survivor. This includes zero loss, and does not assume that an intact-history controller would have taken the same decisions.

## Resource boundary

If loss per serialized work unit is c, assign one unit per candidate including skips and bill other work separately. A layer with n output bits uses at most $3+24n$ candidate positions per sweep. An implementation with sweep cost W and $Wc\le.004$ suffices, including any overhead. At most $\lceil .708/c\rceil$ units per layer are needed under that contract. Arbitrarily slow divergent loss need not give any uniform work bound. A rule advancing exposure only on successful hits can stall at the very first refusal.

Conversely with one successful write per unit, no saved copies evading age, and a floor on every live operand, at most $\lceil\log(8)/c\rceil$ post-startup values can coexist. Even real amplitudes cannot encode unbounded robust information here. In canonical occupied slots, agreement of direction and log bins of width E makes two stocks confusable. Choose gains to put each matched prospective pair at the common midpoint, since the two sums differ by at most $2E$. Equal future actions and losses keep synchronizing every child. Assume only wall readings and no informative erasure sensor. Thus each such slot contributes at most $\log_2(6\lceil\log(8)/E\rceil)$ distinguishable bits in the product bound. Slot pattern, external controls and history must be priced separately. At fixed E and constant cost per opportunity the attainable bit order is therefore $\Theta(1/c)$ for these stocks, without an efficiency claim for physical apparatus.
