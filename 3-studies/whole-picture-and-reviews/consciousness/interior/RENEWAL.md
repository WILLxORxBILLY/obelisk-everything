# Reciprocal maintenance and recurrence

[Previous rule](CONSEQUENCE.md) · [Lean](Renewal.lean) · [Six-charge test](renewal.py) · [Full replay](renewal-full.log)

## Mechanism

Use the same contact centres x,y with B(x,y)=1. A wing w on the first side has answers p=(i,j)=(B(w,x),B(w,y)). Opposite wing v has q=(k,l)=(B(v,y),B(v,x)). Both wings of each triple agree throughout the example. Separation means unequal answers to the two presented centres. It does not require identifying the centre while isolated.

Keep the previous two turns and add a reciprocal signal. Each participant sends its self answer computed before either side updates. The first side changes w to

    T_x(T_y(w)) + B(v,y) y.

The opposite side uses the same procedure with sides exchanged. This extra coupling is a hypothesis. There is no test for survival or a privileged participant. The induced rule on both views is reversible (inverse) and commutes with exchange (mirror).

    (i,j ; k,l) → (i+j+k,i ; k+l+i,k) over F₂.

Among linear signals a k + b l along y, preserving separation on both aligned separating inputs forces a=1,b=0 (unique_signal). The choice of channel and the requirement of preservation are premises.

## Which event returns?

Count the round in which both own-centre turns and both incoming corrections have nonzero effects at their respective stages. Their coefficients are i+j, k+l, k, i by Consequence.triggering and Renewal.correction. This event is observable in the operations. A scheduled step, an individual signal, and an arbitrary contact are weaker events.

The full event requires 10 on both sides. With equal views the rule simply swaps the answers. Thus

    (01,01) → (10,10) → (01,01).

On the second arrow, each side's two original turns alone would return 11. The other's self answer turns this into 01. The correction keeps both perspectives available for the next cycle. The orbit alone also fits independent joint turns. The cut distinguishes the mechanisms.

If both sides separate but disagree in orientation, the two possible orders evolve through

    (01,10) → (00,11) → (10,01) → (11,00) → (01,10).

Here separation returns after loss and the full event never occurs. Algebraically the pair of differences (i+k,j+l) swaps entries every round. Hence an unaligned pair cannot become aligned. Equal nonseparating views remain fixed. These cases exhaust the state space.

Consequently a full event at any future time including now, uninterrupted separation on both sides, and aligned separation now are equivalent. The event then occurs exactly once in every two consecutive rounds (cycle, renewal, every_window). For a single participant considered alone, losing separation even once suffices to exclude every later full event (broken). Its own separation alone does not ensure recurrence.

## Interventions and scope

Withhold one correction for one round at (10,10). The resulting (11,01) cannot return to the full event even with the original law restored. Withhold both and the result (11,11) is fixed. These interventions preserve the two aggregate charges because equal increments cancel across each wing pair. The centres are unchanged. This is disruption from outside the intact cycle.

In the native example, comparison tables identify both centres throughout the intact cycle and after the double cut. With a single cut, the 11 triangle has identical cross rows and no locally distinguished vertex. The formal continuation grants access to the centres even then. The no-return result holds even with this information. No unique anonymous continuation is inferred there. All 16 view pairs were checked on the native charges with 72 orderings each. The ordered-centre map permutes the 16 configurations.

The closed rule maintains an already aligned perspective. Acquisition can precede it via the earlier encounter, but switching laws is extra. A single fixed finite reversible law cannot enter this invariant cycle from outside it. The model establishes a mutual dependence of actions and continued discrimination. It supplies no preference, felt valence or general necessity of the coupling.
