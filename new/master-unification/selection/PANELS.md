# How many comparisons can safely return together?

[Live contact](parity/README.md) · [Charge-only cost and the reset criterion](PRICE.md) · [Weighted read](READ.md) · [Nine actual frames](../matching/WIRE.md) · [Synthesis](panels.py) · [E](data/LeakE.obl) · [U](data/LeakU.obl) · [Certificates](data/panels.json)

## 1. What changed in the experiment

An observer who computes the single charge bit q may keep a transcript. Give the selector q **and** the transcript. The address b is uniform on the 2m-dimensional binary comparison space, d=2ᵐ. The private controller sees b and can replace its action by address y using s fresh fair signs. No private seed, corrected address, live data or further correlated record is accessible to the selector. The decision to accept can use *everything* released. The target is complete tracial replacement on conditioned delivery, with respect to the spectator after selection. This is the same source and [criterion (1)](PRICE.md#2-exact-criterion-for-any-accessible-record). It is equivalent to uniform y on every nonempty record cell. One Bell input certifies necessity.

A panel here reports B(a,b) for a in a fixed subspace C. Its **polar rank** is the rank of B restricted to C. Known offsets and invertible classical relabelings do not matter. Each comparison can be paid for by [the protected flag](READ.md). A frame of XI in this experiment specifies a *choice of comparisons on the waste*. XI does not itself send these results to its adversary.

| Information allowed to escape with q | Minimum fresh signs at m=4 | Additional restriction |
|---|---:|---|
| Any one specified commuting panel, including the full weighted decision transcript | 5 | 3 nonlinear products suffice and are necessary at 5 signs |
| One of two prespecified commuting panels, unknown to the controller | 5 | Same circuit price |
| A fixed panel of polar rank 2, 4, 6 or 8 | 6, 7, 8, 8 respectively | Products cost 2, 1, 0, 0 at minimum signs |
| Any one of eight specified XI frames | **7** | Unrestricted private table, reversible for every seed |
| Any one of the nine XI frames | **8** | Even with an unrestricted table |

In the last two rows exactly one frame may be read. The **same** recoder must work for each possible frame. This covers an independent public choice or a choice based on q. Choosing a frame after additional hidden measurements of b can itself disclose information. Simultaneous release of two transverse frames gives the whole address and immediately requires eight signs. The nine-frame lower bound works without this simultaneous access.

## 2. Force first, then count

Start with the two actual historical closure and frame experiments, including the transfer by 1,2,8,32. [The reader](panels.py) issues all 135 singular comparison rows from the original eight in each chart. On 256 cases, the terminal frame alone fails to force q. Its least collision is (1,107) in E and (1,26) in U. All nine frames fail separately. They force different questions from the address itself. Form the joint case record by adjoining q.

Take the [previous local menu](PRICE.md#4-native-derivation-controls-and-limits), which worked for a single charge. In both charts its rule 5 fails when the next v coordinates themselves can escape. Extend the menu by the missing next u. At position i the possible retained bit is

    v_{i+1} + A u_i + B v_i + C u_i v_i + D u_{i+1}.

The interpreter produces the sixteen candidate triples via otherness and change. None forces q. The host compares actual fibre counts on the sixteen panels obtained by choosing one of u_i,v_i per pair. Only rule 15, with **all four coefficients one**, succeeds on all sixteen panels. The first and last appearances of a selected row in a parity of the retained record explain its success at arbitrary rank.

## 3. The exact fixed-panel theorem

Let the polar rank be 2t. In the [XOR and AND model](PRICE.md#full-private-b-and-reversible-recoding) with k paid products, the attainable region is exactly

    s ≥ min(2m, m+t+1),                 s+k ≥ 2m.

Reversible recoding for every fixed seed suffices. Even the minimum entropy in *fixed fair signs* is independent of the radical dimension. No claim about variable-length sampling is intended.

**Reduction.** By symplectic elimination, choose t symplectic pairs spanning a nondegenerate part of C. Its radical in the complementary space is isotropic and extends to a Lagrangian. Choose conjugate partners. After absorbing the linear part of the charge by translation, q is the sum of the t exposed pair products and n=m−t remaining products x_i z_i, up to a known constant. The additional a independent radical questions disclose a of the z_i, where 0≤a≤n. All affine coordinate operations are free of paid products.

**Necessity.** If n=0 the record specifies b. If a<n, fix all disclosed z_i to zero in centered coordinates. One fibre size is

    2ᵃ 2^(n−a−1) (2^(n−a)+1).

If a=n>0, fix the disclosed vector z to any nonzero value. The fibre size for either charge is 2^(n−1). In both cases uniformity over d² outputs forces s≥2m−n+1. Forgetting the panel still leaves the charge, so the [parity lower bound](PRICE.md#full-private-b-and-reversible-recoding) gives s+k≥2m. Linear panel inputs and a free q do not change it.

**Construction.** For 0≤r≤n−1 retain the first r coordinates

    w_i = x_{i+1} + z_{i+1} + x_i + z_i + x_i z_i.

Keep all other coordinates except z₂ through z_{r+1}, and add independent signs to these 2m−r kept raw coordinates. The update replacing z_{i+1} by w_i runs in descending i, and reverses in ascending i. It needs one product per update. For n=0 use full averaging.

Even if one variable from **each** remaining pair is disclosed, every nonempty parity of the w's is balanced in each joint fibre. To see this, first condition on those disclosures without q. At the largest selected i the undisclosed variable in pair i+1 appears exactly once, linearly. The sign sum is zero. Add q to the parity. At the smallest selected i the product x_i z_i cancels and the undisclosed variable of pair i occurs exactly once, linearly. The sign sum is again zero. Adding and subtracting the two sums restricts to either q cell. Character inversion gives conditional uniformity. The fresh signs finish the construction. This works at once for all 2ⁿ choices of one variable per pair, even if that choice proceeds adaptively using prior answers and q, since every leaf is a restriction of such a disclosure. The algorithm costs polynomial time in m for the basis change (cubic suffices), then O(m) operations in those coordinates.

**Two arbitrary commuting panels.** Extend their subspaces to Lagrangians L and M. Select a basis for the intersection. The induced pairing between the quotients by that intersection is perfect. Lift dual bases, then pair the common intersection in their symplectic complement. In the resulting coordinates L and M each disclose one variable of every pair. One recoder therefore suffices for either panel. In particular we can cover the XI terminal frame and the [charged prefix](READ.md#3-achievability) together as alternatives. Once its four answers and q are known, the weighted tree's last query, its answer and its stopping time are determined. The claim includes those records, assuming an instrument retaining only these values. The actual implementation of the last comparison can leave further information, which requires separate treatment.

## 4. All nine possible frames force full averaging

Let S={b:q(b)=0}, including zero. On S define H_ab=(−1)^B(a,b). Directly summing the indicator of q=0 against a character gives

    H² = (d²/2) I + (d/2) H.

Indeed the unweighted term is d² times the delta function and the charge sign transform at a+c is d times (−1)^q(a+c). On S the latter sign is H_ac. Thus H is invertible, with inverse 2H/d²−I/d.

For each output y put h(b)=P(y|b)−1/d² on S. Protection on a frame and q forces every Fourier sum of h for characters in that frame to vanish. These characters are functions of its transcript. The nine XI frames partition the 135 nonzero singular grades. Hence Hh=0. **For every individual singular input b the recoder must give every y with probability 1/256.** This requires at least eight signs, even for unrestricted private control. Independent addition of eight signs suffices. The proof generalizes whenever the possible panels cover S. It does not say every odd input must itself be randomized uniformly.

There is also a tolerance statement. If every positive record cell on q=0 in every frame has Bell distance ≤δ after recoding, the vector over y of each row of Hh has ℓ₁ norm ≤2|S|δ by summing those cells. The inverse row norm is at most 2|S|/d²+1/d=1+2/d. At any singular b a source of s signs reaches at most 2ˢ outputs. Thus

    δ ≥ max(0,1−2ˢ/d²) / [(1+2/d)|S|].

This estimate gives a positive separation for imperfect reset. Its coefficient is not claimed sharp.

## 5. Omit any one frame and exactly one sign is saved

Here d=16. Denote the missing frame by K, including zero, and choose any other frame J. They are transverse totally singular four-spaces. Write b=(x,z) in dual coordinates with K={x=0}, J={z=0}, q=x·z. Every included frame is the graph z=Ax of a linear map with x·Ax=0. Its transcript is equivalent to c=z+Ax since the kernel of all its comparisons is this graph. Charge on a transcript cell is x·c.

**Six signs fail.** Fewer signs could be padded to six. For fixed output y, let n(b) count its preimages among 64 seeds at b, on S. Take h=n−64/256. Now F=Hh is supported in K, since all other singular comparisons remain covered and its zero coefficient vanishes. From the inverse formula, off K the value h(x,z) depends only on x since H_(x,z),(0,w)=(−1)^(x·w). Thus n(x,z)=a_x for x≠0 and x·z=0, with a_x nonnegative integers.

At any nonzero J reply z the even cell contains eight cases. It must contribute exactly two preimages of y. Consequently the sum of a_x over nonzero x orthogonal to z is at most two. If their total over all nonzero x were at least three, pick three occurrences with repetition. In four dimensions a nonzero z annihilates all three. This is impossible. Each y therefore contributes at most two to the total of the a_x. Summing over y gives at most 512. Summing first over the 15 nonzero x gives 15·64=960. This proves the obstruction.

**Seven signs suffice.** Define a 256 by 256 matrix N of nonnegative integer counts. Each output y specifies a four-bit r and a bit e and has three more unused label bits. In each of two consecutive two-bit blocks let M(p,l)=(l,p+l), so M²+M+I=0. The brackets below are 0 or 1. The dot products inside them are modulo two.

| Input b | N(b,y) |
|---|---:|
| q=0 and x≠0 | [r·x=1] |
| x=0 | 4([z=r]+[r=0]) |
| q=1 | [(Mx)·z=e] |

All row sums are 128. Check each frame reply c. In the even cell for c=0 the target is eight per output. A nonzero r gives eight solutions, and r=0 contributes eight at x=0. In the even cell for c≠0 the target is four. When r is independent of c there are four solutions. When r is zero or c all four come from x=0.

In the odd cells the function f=(Mx)·z is balanced on every nonempty cell. Indeed the sign transforms of f and f+q at (a,b) are d times the signs of b·M⁻¹a and b·(M+I)⁻¹a respectively, by summing over z first. The inverse matrices sum to I, so the transforms agree at every singular character. Their half difference is the transform of the sign of f restricted to odd inputs. It vanishes on every frame. Inverting on each frame gives the claimed balance. Each nonzero c contributes four odd preimages per y.

The column sums are therefore 8+15·(4+4)=128. Split N into 128 permutation matrices. One constructive method halves all even multiplicities and alternates along closed trails of the leftover odd entries in the bipartite support. Its degrees are even at every halving step. Each half has half the degree. Seven rounds produce the required permutations. Each seed chooses one permutation. Thus fixed-seed reversibility incurs no extra signs.

The constants above involve 256 classical addresses. The permutation compiler is polynomial in the **displayed table size**, exponential in a variable bit width. The stored table if materialized needs 128·256 bytes per omitted frame per chart, with the inverse obtainable by reversing each permutation. This does not include the private memory holding b, fresh signs, physical dispatch, routing or uncomputation. The general fixed-panel circuit price cannot simply be assigned to this table.

## 6. Audit and consequences

[Replay](logs/panels.log) tests the first collisions and sixteen native candidates, 31 canonical panel choices over all polar ranks, the exact integer character identity, all 680 unordered triples with repetition and each of the nine omissions in each chart. Per chart 1,152 permutations are reconstructed and summed back to their tables. Every table also fails on its omitted frame. [Digests](data/panels.json) use seed-major rows with one byte per output. [Lean](Dispatch.lean) proves Boolean cancellations and scalar implications of the inverse and counting arguments. The finite geometry, frame and operator arguments are written proofs. Exploratory small integer feasibility tests of the odd-sector splitting motivated the construction. They supply no proof and no solver is required for replay.

The striking difference between sixteen possible coordinate panels and nine possible XI frames is **which characters they cover**. Merely counting settings, comparing single-panel ranks or knowing that the selector obtained only one panel cannot settle the price. An unknown set of three to seven XI frames remains a separate optimization. So do arbitrary noisy instruments, memory about which basis was chosen, and the physical verification of the declared output restriction.
