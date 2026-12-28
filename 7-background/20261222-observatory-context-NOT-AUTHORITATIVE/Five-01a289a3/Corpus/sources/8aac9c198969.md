# Preparing the two readings from a blank register

The [reusable extension](Extension.md) needs the tag h(x)=(B(x,u),B(x,v)), where u,v are independent, mutually silent charges in the four-bit visible space V. They span the hidden plane L. The tag occupies a paired binary space H with basis e,f and comparison 1 between them. A second such space R, when used, has basis E,F. All three spaces are mutually orthogonal. Write Ω for the sum of their comparisons.

Use only ordinary turns z ↦ z + Ω(z,q)q about fixed incoming charges q. A list of axes below is applied left to right. Every program works on all x with no test selecting the program from x. Both extra registers start at zero. The assumptions include a register split, available joint axes, a comparison law and actual encounters. The initial register contains no preassigned answer. The control axes do specify what is being asked.

## An earlier encounter that creates the required relation

Write α=B(x,u), β=B(x,v). Apply two turns about

    u+e+f,  v+f.

The first adds its axis α times. The second adds its axis β+α times since the two axes pair positively. The output is

    y = x + αu + (β+α)v,     hidden = αe + βf.

Both u and v are silent to both displacement directions, so h(y)=h(x). This is exactly the state needed to run the [encoded operations](Extension.lean) on y for any number of steps. The visible map is an involution and reaches every visible input. For example u=1, v=4, x=2 gives 2 → 3 → 7, with hidden coordinates (0,0) → (1,1) → (1,0). The final readings are those of both 2 and 7. The label itself has changed.

One use cannot generate four possible tags. From blank it produces at most zero and the hidden part of its axis. Two is sharp if the visible label may change.

### Which two encounters will do?

Let the two axes be p+h and q+k with visible p,q and hidden h,k. The hidden output is

    B(x,p)h + (B(x,q) + Ω(p+h,q+k)B(x,p))k.

It has rank two exactly when p,q and h,k are each independent pairs. Now h,k pair positively. If p,q are positive too, the joint axes are silent to each other. The visible map collapses p and q to the same value p+q, so the tag is not determined by the new visible label. If p,q are silent, the new visible label retains both readings and the hidden result is an invertible recoding of them. Thus among full-rank two-turn preparations retaining the full visible range, the participating visible directions themselves identify a silent plane. No particular plane is selected by the bare comparison table.

## Preserving the original charge

A third turn permits a smaller change. Use these axes

    u+v,  u+e,  u+v+f.

The three coefficients are α+β, α and β. This leaves y=x+αv and precisely h(x). Eight of the sixteen labels change, the minimum possible for any nonidentity linear map on four bits.

**No number of comparison-preserving turns on V plus H can prepare (x,h(x)) from (x,0) for every x.** Choose two starting labels whose tags are e and f. Their final comparison would differ from the initial one by 1. This obstruction applies even to arbitrary comparison-preserving maps. For u=1,v=4 take x=2 and x'=8.

If a record g(x) may remain elsewhere, conservation of the combined comparison forces

    Ω_R(g(x),g(x')) = Ω_H(h(x),h(x'))  for all x,x'.

The right side has rank two, so a second pair of hidden bits is necessary. In the minimum two-dimensional record, g is h up to an invertible comparison-preserving change of coordinates. Indeed the records of two labels with tags e,f pair positively and form a basis. Comparing any record to those two forces both its coordinates. No output convention for that record was assumed.

### Four turns suffice without changing the visible output

Use a second blank pair and the axes

    u,  u+e+E,  v,  v+f+F.

The first two turns cancel the visible shift and deposit α(e+E). The last two do the same for β(f+F). The vectors e+E and f+F pair to zero, since 1+1=0. The complete preparation is

    (x,0,0) → (x,h(x),h(x)).

Now leave R untouched and apply the reusable lifts to V plus H. For any subsequent word taking x to y the result is (y,h(y),h(x)). The second tag records the starting readings. It does not store the whole word. Undoing the entire history and preparation can clear it. Clearing it at preparation time while keeping the exact encoded state would contradict the comparison calculation.

This differs from the [blank-bank problem](Extension.md) where every prefix, including the very first use of a fixed lifted command, must already realize the visible dynamics on a blank start. Here a separate preparation program runs first. No one fixed controller family has been shown to do both jobs automatically.

### Minimum length

Let S be the span of the k fixed axes and P its projection onto V. Every displacement lies in S. Inputs in the perpendicular of P start silent to every axis and stay put. To generate a rank-two tag therefore requires dim P ≥ 2. If the visible output is unchanged, all displacements are hidden and span at least two dimensions. Thus dim S ≥ 2+2 and k ≥ 4. More generally the displacement rank is at most k−dim P plus the visible displacement rank. Since the tag requires rank two, the visible displacement rank is at least 4−k. For k=2 at least twelve of sixteen visible inputs change. For k=3 at least eight change. Both bounds are attained.

The same argument works for r independent readings against mutually silent directions with r even and a nondegenerate r-bit tag. Exact visible preservation needs at least r more record bits and 2r fixed turns. A second copy of the tag space and a pair of turns per reading, with matching hidden basis vectors on the two copies, attain both.

## What has to be supplied?

With only visible controls and blank orthogonal registers, every turn stays visible. Even adding purely hidden controls cannot change that, since those controls are silent to every visible input. Mixed axes are a real interaction resource. If axes must themselves be generated from visible charges and zeros by XOR and turns, the visible space is closed forever. Neither a schedule nor access across this split follows from the static relation. The [earlier encounter preparation](../encounter-preparation/README.md) works in a different instrument with a supplied schedule.

## Checks

Run `bash verify-preparation.sh`. [Lean](Preparation.lean) checks the three outputs in the representative plane, the obstruction and arbitrary-word reuse after the two- and four-turn preparations. The [enumeration](preparation.py) checks all 15 planes with all six ordered bases, every starting label, preserved pairings, and every two-axis program in the six-dimensional space. Of 3,969 programs, 1,260 produce all four tags, 540 also retain the full visible range, and six of those give exactly the ordered readings against 1 and 4. [Lean log](preparation-lean.log) and [finite results](preparation.log). The dimension bounds and generalization are written proofs.
