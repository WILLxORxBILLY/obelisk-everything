# 32 · The cost of a joint return

[Reading copy](Report.pdf) · [Interactive atlas](atlas/Atlas.html) · [Seven plates](atlas/Plates.pdf) · [Evidence and replay](Replay.md)

## 1. The decision

**Both sharp ceilings of [Report 31](../sync/Reference.md) follow from signed comparisons without assuming a quantum instrument.** They require a common table of amounts and a specific joint comparison. A reversible return of every underlying profile by itself cannot force that comparison.

Here is the operational separation. Let $w=B(f,x)$ be a live answer. Add a single blank pair with coordinates $y,z$. Two [native turns](native/Native.md) implement
$$
      (x,y,z)\mapsto(x+zf,\ y+w+z,\ z).
$$
On the clean slice the entire original system and any reference return pointwise. The fixed flag reader has acquired $w$. This is optimal among fixed words on that carrier. The same operation must disturb the system when the dual flag is set.

The least information an observer must keep therefore depends on which inputs can be supplied again. A test of the dual flag and a test of joint signed amplitudes have different requirements.

## 2. Where the December geometry enters

The original [F09–F11 return](../history/README.md) uses sign multiplication $T$ and record projection $P$. Its compression defect
$$
                   D=PT(I-P)TP=L^*L
$$
has mean $U=r^2-d^2$ at depth $d=|EX|$. The annulus folds to radius $\sqrt U$ and area $\pi U$. Counting gives $d=6/7$, $U=4/147$, $r^2=16/21$ and $64U=3r^4$.

Write $b,a$ for the old and refined mean vectors and $v=E\|a-b\|^2$. On the packet this gain removes $\pi v$ of folded area. On a separately prepared table it increases the mean squared local radius by $v$.

For a single old joint table the [signed comparison theorem](Tables.md) gives
$$
 f\le f_{\parallel}=
 \frac{1+\|b\|^2+\sqrt{(1-\|b\|^2)(1-\|b\|^2-v)}}2 .
$$
A new identity splits the exact shortfall into squared minors and within-reply variance. It tracks the orientation retained by both quarter turns together.

## 3. Exactly one reference sign can matter

In the transverse experiment let $p,q$ be the old sign probabilities with $p\ge q$. Hold the system mean fixed on average. Forbid any increase of the matching reference plus intensity. The sharp reduction in the return ceiling is
$$
 \boxed{f_{\parallel}-f_\perp=(\sqrt p-\sqrt q)^2
       \frac{v}{4(1+\sqrt{4pq-v})}} .
$$
At positive gain and unequal probabilities every positive allowance increases the optimum. [The complete curve](Drift.md) follows by comparing three pairs of entries.

At the December chart the best transverse return rises from **0.990796287923** to **0.993013287088** as the permitted increase rises from zero to approximately **0.005871929274**. All local conditional means stay fixed.

If instead every reference probe is preserved, a local norm-preserving representation follows on the prepared column span. This stronger hypothesis explains why a mathematical instrument appears in the first place.

## 4. The proposed test can fail in plain sight

One pair of signed tables exposes the weakness of certifying only familiar answers. Shift the diagonal cross term and its opposite by equal amounts. Every real product response stays fixed. At a particular shift all sixty two-wire silent outcomes are positive.

The reported return is then $103305/151321$. The two sharp ceilings are only $99225/151321$ and $102361/151321$. A single additional product probe using the shared phase returns a negative value. Thus the shifted reports cannot come from joint count pools.

[The general certificate](Probes.md) proves more. At fixed interior transverse parameters, at most three real product settings and one suitably chosen complex product setting suffice to force the bound on real symmetric reports. Real product positivity alone cannot suffice. Possessing a phase symbol and having the calibrated settings available for use remain separate obligations.

## 5. Finite counts approach a forbidden endpoint

At $p=13/14,\ q=1/14,\ v=4/147$ the least intensity in one wrong-sign block is
$$
                       x_*=(1-\sqrt{5/21})/112 .
$$
Finite normalized signed counts have rational intensities. Consequently they cannot reach this equality point.

Could a finite table even have the required geometry? [The construction](Counts.md) uses the actual five questions on three wires. Three perpendicular coordinates of magnitude $2/21$ give exactly the required gain. Both entire averaged marginal matrices are restored. A sequence of rational positive pools reaches arbitrarily close to the real ceiling.

The [25 exact certificates](counts.json) keep the geometry fixed at every step. They are table constructions. Preparing those tables with a specified finite apparatus is a further task.

## 6. One site, four return tests

The [raw replay](native/physical.py) preserves all 4,382 words, eight active addresses and 286 inactive flats. At the finite optimum the live site gives 18 errors per orientation on 512 phases. Its active posterior magnitude is $55/64$.

* A clean classical capture preserves the system and reference exactly.
* A sign-only amplitude test with uniform auxiliary phases and permutation operations has sharp ceiling $73/128$. Nineteen values occur under different matchings of the actual phases.
* With free sign-controlled amplitudes the ceiling is $(1+\sqrt{1-(55/64)^2})/2$, about $0.755673$.
* When the reference marks every phase and only the site is copied, the joint projection returns $1/2$.

The same scalar defect permits all these answers under different stated experiments. **What survives is decided by the future comparison, the reference it can access and the way the receipt is made.**
