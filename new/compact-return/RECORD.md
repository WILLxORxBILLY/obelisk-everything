# The comparison record that names the act

## What is forced

Two questions are different. At a frozen reachable cut, recover the source grade and exact next instruction, including release. Across one opportunity, infer from the **XOR of two readings alone** which side and which actor made an effective write, or that neither grade changed. For the second question allow every positive hit on any nonzero grades, even if off the selected route. No change does not certify an attempt. Use the same installed recorder at both cuts.

On the original eight, all 121 actuators give 242 side-specific displacements. With no change there are 243 labels. The following are minima for the stated interfaces.

| Fixed record | Bits | Task |
|---|---:|---|
| Linear joint | 10 | Name the event from the difference only |
| Linear joint | 15 | Name the event and separately preserve the source at every cut |
| Linear joint | 16 | Name the event and separately resume with source at every cut |
| Linear joint plus **one charge correction** | **14** | Both, on shortest paths for every input |

The last row also beats the linear price for source alone. It uses one existing quadratic **function**, not a single primitive AND. It requires access to that function at the encoder. The 11-probe adaptive tree in [Adaptive](ADAPTIVE.md) extracts a cut answer, with no fixed difference guarantee.

## What is supplied

For linear records, pay for independent mixed binary outputs. A one-charge record is any linear combination of the two grades and one fixed scalar linear combination of their two charges, with optional affine constants. The charge at the left alone suffices here. Event labels are relative to the installed frame and to **at most one** effective write in the gap. A second identical hit undoes the first, indistinguishable even from full endpoint records. A change on an unauthorized third register, a forged sample or a substituted bearer of the same grade need not be detectable.

## The minimum repair

### 1. What can an event recorder actually be?

Suppose a Boolean vector function F of the two nonzero grades has a fixed XOR increment per side and actuator, independent of the pre-state whenever the hit is legal. No polynomial assumption. On the original eight it necessarily has the form

    F(L,R) = A L + D R + u q(L) + v q(R) + constant.

Proof on the left, and identically on the right. For charged a,b hitting one another, take z with B(a,z)=1, B(b,z)=0. Two successive hits by a,b and the direct hit by a+b lead to the same point. Therefore the increments add. Closing the original eight basis grades by such positive sums yields precisely all 120 charged actors in layers 8,20,68,120. The increments on the basis thus determine those of the entire charged bank linearly. Subtract that linear function. The remaining increment is zero for all charged contacts and arbitrary on t. On a hit the charge difference is 1+q(actor), so a unique vector times q cancels this last increment. The one-grade contact graph is connected by [the repair proof](../paid-return/Selector.md). Apply this on both sides to obtain a constant. Conversely every displayed function has the required property.

Thus the two available charge terms follow from the demand for context-independent event differences and the original positive closure. An arbitrary assignment of a separate signature to each actuator would violate the two-step triangles.

### 2. Exact event-only price in either quadratic type

Let w be the Witt index, the largest dimension of a subspace on which q vanishes, and d=2m≥8. The sharp fixed linear width for displacements alone is **2d−w−2**. The proof also bounds any recorder of the displayed form since it is linear on charged displacements.

The two linear maps on the individual grades must each be injective. Every nonzero difference is the sum of two charged grades. Indeed the overlap count at h≠0 is (2^d−2ε·2^m)/4 by expanding the two indicators and summing the nontrivial polar character. Let the two images intersect in dimension k. Pull q back to the common k-space from each side to get quadratic functions f,g. They cannot both equal one at a point. Write S(f) for the mean of (−1)^f. Disjointness gives

    0 = 1 − S(f) − S(g) + S(f+g).

For a quadratic with zero constant, the mean is zero when its restriction to the polar radical is nonzero, by translation. Otherwise splitting into hyperbolic coordinate pairs of the polar form gives ±2^(−r/2) for polar rank r by the two-bit sum. A positive sign gives a totally singular subspace of dimension k−r/2 (pair the nonsplit planes in twos, or use the binary Witt decomposition). If k>w+2, both positive means are at most 1/8. The last mean is at least −1/2. This contradicts the equality, so k≤w+2.

For attainment, take a hyperbolic pair t,a, both singular, and complete it with e₂,f₂ through e_w,f_w. In the direct sum of the two grade spaces, hide the following w+2 independent pairs by taking the quotient

    (t,a),  (eᵢ,eᵢ) for 2 ≤ i ≤ w,
    (f₂,f₂+e₂),  (f₃,f₃+e₂+e₃).

Both projections are injective there. For coefficients x,y of the last two vectors, the charges on the two sides differ by x+xy+y. If either coefficient is nonzero, exactly one side is charged. The other is not t because it has a nonzero f-coordinate. If both vanish, both sides are singular and the right side cannot be t. Thus the kernel avoids every nonzero difference of legal displacements, including the exceptional actor. For plus type on eight ports this gives ten bits, versus eight by simple label counting. [event.py](event.py) constructs this quotient from the inherited B, anchored at t=6, a=33. Swift Core verifies deletion minimality within the resulting panel.

### 3. Why linear reuse costs another bit

The event quotient above hides (t,a). Extend the basis of its annihilator to the full 15-dimensional annihilator of just (t,a). This is the [source panel](THEOREM.md). The 1,001-write construction therefore preserves the event question too. But a linear 15-bit **resume** panel necessarily hides (t,t), equating t on the left and t on the right. A sixteenth bit is necessary and sufficient for joint linear reuse. The two requirements are separate tests, one on a single reading and one on its increment.

### 4. One charge gives a sharp 14-bit recorder

**General lower bound.** A recorder using at most one quadratic output direction needs at least 2d−2 bits even to resume with source. Write its outputs as a linear map on (L,R,s), where s is one fixed combination of q(L),q(R). Compare the entry (t+p,t) with the exit (t,t+r). A linear kernel vector (p,r,h) causes a collision exactly when

    h = λ q(t+p) + μ q(t+r)

for the chosen binary coefficients. This is a quadratic equation on the kernel. It has the zero solution. If output width were at most 2d−3 the kernel would have dimension at least four. A nonzero multilinear Boolean polynomial of degree at most two on k variables has support at least 2^(k−2). Apply this to the equality indicator, which is one at zero. The support bound follows by taking a highest-degree monomial and restricting all other variables arbitrarily. Each resulting cube has odd weight. Thus at least four solutions exist.

At most one solution has p=t, and at most one has r=t. To see this, the record restricted to either endpoint slab is injective on nonzero grades and hence on **all** grades. Indeed a collision across any fixed nonzero shift for a linear map plus a vector times a quadratic would repeat on an affine hyperplane or the entire space, by polarization. One can then avoid both zero endpoints. Hence each deleted input removes at most one solution. Of the remaining solutions, only the origin is permissible. Different sources conflict, and even a common non-home source has a first action distinct from release. Contradiction. With two independent charge directions the same argument uses the product of two quadratic indicators, giving the weaker bound 2d−3.

**Construction from conflicts.** Use the balanced, shortest [adaptive routes](adaptive.py). Begin with the 15-row annihilator P of (t,t) from [event.json](data/event.json). The joint records to separate are all reachable cuts, and independently all event displacements. For each cut attach its left charge. For each event attach the *change* of that charge, one precisely on a left t hit. Equal attached bits leave no within-family linear collisions. Every pair with opposite attached bits forbids exactly one offset, the XOR of their current readings. Remove that union. This leaves **26** offsets. The first in integer order is 1168. Recompute differences after applying this offset times the attached bit. The sole nonzero direction missing from both difference sets is 6358. Quotient it out by eliminating its lowest set bit. [charge.py](charge.py) computes these constants, all 14 physical rows and the resulting charge mask. It never chooses the constants from a test subset.

The record separates all 1,255 cuts, all 243 event labels and all 30,976 single-side hit instances (the inactive grade cancels). [Native Record](data/Record.obl) challenges every single row deletion and deletion of the entire charge term. Four companion .obl batches evaluate q from the basis coordinates, other and change, and force every bit on the complete cut domain. [charge.json](data/charge.json) contains the decoded labels and the exact map. A joint 14-bit monitor suffices to reselect the instruction and check the delta of that instruction after an interruption. It does not turn an opportunity into an occurrence.

## What remains

The 14-bit construction is for the original eight. The two-charge class is bounded between 13 and 14 there. The classification assumes a common signature for each event. A decoder accepting many different differences per event is a different question. The architecture records grades. Changing a central sign, a phase or a material identity while preserving the grades is outside the guarantee.
