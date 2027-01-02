# From reversible data to an observable return

## What is forced

At the scanner head the two possible grades are 71 and 139. A separate meter storing m at 1 or 138 toggles by the head bit in **one** ordinary moving turn. The difference of the meter grades is 139. Both are cold to 71 and hot to 139. Apply the same turn before releasing the head to restore the borrowed meter. One operation in each direction is necessary for this independent, nonconstant output and restoration on the changing input. This narrowing of Master III's meter is by domain restriction. The passive grade 110 is cold to 1 and hot to 138, so address ambiguity invalidates the meter. The full comparison on two arbitrary odd operands has binary rank eight, checked on the basis and by the eight-term expansion in [service.py](service.py). It is a different task. All our three transfer writes are hits, so a bare hit counter contains zero symbol information at those cuts.

The data replay allows either the actual addressed grade meter under a stable observation barrier or the fixed parity detector of [Acquisition](Acquisition.md). Couple an independent reusable signal to each bit period, serviced at one cut per encounter. Use the Observable Loop gate with availability at 7 or 243, cap fit at 197 or 41, and returned parity at 11 or 209. Apply A to R, R to T, A to R. The middle hit is exactly the product of the two input bits and toggles the last resident. The first and third contacts undo each other on R. Repeating the word after the service restores the parity. All eight truth rows including refusals are checked. A changing hit is **not** inferred from the final restored parity. The mechanism receiving the transient instruction is supplied.

A full period with the addressed meter takes 3 productive transfer turns, 2 issued read/restore turns, 6 issued threshold turns including reversal, and 2 real side products. Thus **165 issued turns and 30 side products per 15-bit scan**, plus loads, polls, sampling, release barriers, copying to the reader and transport to the service site. The grade-only scanner's 45 writes are included. The three threshold inputs are separate residents, as is the meter. A single shared service requires a live link to the head, or local replication requires installation at every site and transfer of any shared radius. This accounting assumes the link. No unpriced long-range action is derived. The two additional fixed words are audited service procedures. They are not a claim that the scanner spontaneously actuates the analog service or autonomously sequences an added meter.

## What is supplied and the sharp loss law

Assume the calibrated geometric product $K(x,y)=2m(x)\times m(y)$ where $m(x)_i=\sum x-x_i$. Use squared radius $(\sum x)^2-3\sum_{i<j}x_ix_j$ and positive depth $\sum x$. The six side grades here are real triples consisting of basis axes and the cyclic rotations of $(20,5,-4)/21$. These are not binary tags. Use the initial ray through $K((1,0,0),(20,5,-4)/21)$ at squared radius $16/21$. Exact rational enumeration of the 144 two-product scripts gives 2,2,4,2 returning scripts respectively at gains $8/21,128/21,8,200/21$ with the intermediate radius between endpoints. Assume reusable calibrated sides. This is a restricted return menu and does not solve Entropy 48's stronger all-compositions problem.

Let $b=8/21$, $g=200/21$. At each visit allow b or, when available and safe, g. Cap the radius at one. Between consecutive completed visits let arbitrary attenuation be in $[1/h,1]$, $h\ge1$. Charge the complete interval including failed polls or constrain them separately. Suppose a denial may occur at most once in every q consecutive visits, with every such sequence admissible.

**Exact criterion** for an indefinite positive floor under this model is

$$h^q\le b g^{q-1}.$$

When feasible the largest uniform floor at every cut, including before service, is $b^2/(gh^2)$. This specializes the peer signal theorem with one full gap after a restart and places the gap correctly relative to the new controller.

**Proof.** Choose g iff available and safe. Whenever an available expansion is barred by the cap, the post-service radius exceeds $b/g$. Start after such a restart, or from initialization which is larger. Through n further services without a restart and up to the next service there are at most $n+1$ gaps. The radius is bounded below by

$$\frac bg h^{-n-1} g^n (b/g)^{\lceil n/q\rceil}.$$

In full blocks of q the multiplicative change is at least one. The minimum among the remaining partial blocks occurs after one denial since $g/h>1$. This gives $b^2/(gh^2)$. Conversely a denial every q visits with maximal losses forces collapse when the criterion fails. For sharpness run without losses or denials. Log radii modulo $\log(g/b)$ advance by $\log b$ independently of every choice. The rotation is irrational since $g/b=25$ and $b=8/21$. The cap gives arbitrarily late post-service radii at most $(b/g)\exp(\epsilon)$ by density. Take a maximum-loss gap, deny the next expansion and take another maximum-loss gap. Let $\epsilon$ decrease to zero. This proves the infimum even against history-dependent policies.

At h=2, q=3 suffices and q=2 fails with two-visit factor $400/441$. The guaranteed radius is $2/525$. The first attempted estimate $b^2/(gh)$ missed the gap immediately after the restart and failed the rational stress check. The corrected lower bound passes 61,440 ten-visit extreme paths. This arithmetic concerns radius, not an unknown physical unit of time.

## Minimum repair and remaining obstacle

For a worst-case loss $\lambda$ in log radius per charged operation and at most W such operations between services, use $h=\exp(\lambda W)$. If that maximum can be attained independently in every gap, the threshold is exactly $q\lambda W\le\log b+(q-1)\log g$. With unrestricted productive scheduling but positive loss per **attempt**, inactive-site polling alone can violate any finite W. Even eventual fairness permits an arbitrarily long finite delay. An exact positive floor then requires an independent service-gap guarantee, idle immunity, or equivalent protection. Productive uniqueness is insufficient.

Reversing data and restoring the meter never reverses dissipation or erases a record already released to a separate environment. The interpreter cannot test physical oscillator calibration, original bearer identity or the one-owner premise. These remain independent obligations.
