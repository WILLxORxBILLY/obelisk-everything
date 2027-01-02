# When local signed encounters form one algebra

The [three-charge experiment](../Signed-Encounter-01a28995/Result.md) explains how an encounter can pass a sign to its next partner. The [central-square obstruction](../Grand-Weave-01a28996/Fourth/Synthesis.md) prices an extra phase once a global product has been selected. There is a question between them. If every active triple separately behaves like the imaginary quaternion units, when is there a single consistent multiplication behind all of them?

## The four-line criterion

Take a finite nondegenerate alternating binary space V of dimension 2m, m≥1. Use **all** its nonzero vectors as charges. Each charge a has two forms ±A. An active pair B(a,b)=1 produces one form of a+b. Reversing either input sign reverses the output. Reversing input order also reverses the output. On each active line {a,b,c=a+b}, choose a cyclic order. In that order AB=C, BC=A, CA=B, with the option to negate all three right sides. This local quaternion condition is an assumption here. It does not specify products for silent pairs.

**Theorem.** The following statements are equivalent.

1. Whenever both intermediate routes are active, (AB)C=A(BC).
2. All active products agree with ordinary skew Pauli multiplication after one choice of sign per charge, used consistently at every occurrence.
3. The table embeds faithfully in an associative group with a common central sign.

The words in the first test need only three letters. Equivalently compare all x,y,z with B(x,y)=B(y,z)=1 and B(x,z)=0. Equal outer charges are automatic. Each nontrivial failure involves four active lines on six charges. No silent product or reference orientation enters that test.

For a reference realization split V into symplectic pairs. In coordinates a=(x,z) use the real signed permutation XˣZᶻ multiplied by i to the power 1+x·z, with the dot product reduced modulo two. Each matrix squares to −I. Active partners anticommute, so their product squares to −I too and is one of the two chosen forms of their sum. Cyclic multiplication follows from squaring to −I. Hence 2 implies 3, and 3 implies 1.

## Why the local tests suffice

Measure each line's reversal against the reference by a bit f(a,b). The order of its two arguments and even the choice of the two points on that line do not affect f. The four-line condition becomes

    f(x,y) + f(x+y,z) + f(y,z) + f(x,y+z) = 0.                 (1)

Changing a point convention by a bit g adds g(a)+g(b)+g(a+b) to its line. Each point occurs evenly in (1). We prove that every f passing (1) can be removed this way. All arithmetic in the proof is binary.

**Remove a plane.** One plane has one line, so one change suffices. Inductively write V=W ⊥ U with U a plane. Use the theorem on W and extend its point changes by zero. Now all lines in W have f=0.

**Remove lines with one pure W point.** Fix nonzero u in U. On the nonzero points of W, join x,y when B(x,y)=1. Give this edge the bit of the line through (x,u),(y,u),(x+y,0). On any triangle x,y,z in this graph the three edge bits sum to zero. Indeed use (1) with (x,u), (x+y,0), (y+z,0) in that order. The fourth line lies in W.

Here is why triangle sums suffice in this particular graph. It is connected of diameter at most two, since two distinct vectors impose independent binary pairing tests. A shortest-path tree rooted anywhere makes all fundamental cycles have length at most five. A chord splits a cycle. A chordless four-cycle has a common neighbor of all four vertices. The four equations asking for pairing one are consistent because no odd subset sums to zero. A zero triple among the four would have to be an active triangle or a totally silent triple, and every triple in an induced square is a path. Coning to the neighbor fills the cycle by triangles. For an induced pentagon 1,2,3,4,5 choose a common neighbor of 1,3,4. The three are independent, since 3 and 4 pair positively while 1 is silent to both. This splits the pentagon into the closed walks 1–2–3–w–1, 3–4–w–3 and 1–w–4–5–1. The two quadrilaterals and the triangle have zero sum. Thus every cycle has zero sum.

Assign g(x,u) by summing along a path from a fixed root to x. Its edge differences remove all these bits simultaneously. Do this for each u. Lines involving a pure W point are now zero, since an active line with another point (x,u) cannot use x=0 or end at (0,u).

**Reduce the remaining lines to five types.** Write the three nonzero points of U as a,b,c. The only lines left have points (x,a),(y,b),(x+y,c) with B(x,y)=0. For any t in W the transvection v↦v+B(v,t)t preserves the current line bits. If two points p,q on a line move, apply (1) to t,p,p+q. Both terms involving t vanish. If no point moves there is nothing to prove.

These transvections move any nonzero W vector to any other. For a positive pair use their sum as the turning vector, otherwise go via a common neighbor. They also act transitively on ordered independent silent pairs. After matching x, work in x-perp modulo x, a nondegenerate alternating space. Lift the same moves there to x-perp. To change the resulting representative y to y+x choose t perpendicular to x and positive to y. The successive turns t,t+x do exactly this while fixing x. Thus only the following bits remain.

* P for three zero W projections.
* Dₐ, Dᵦ, D𝒸 for exactly one zero projection at the indicated position.
* G for three nonzero projections, when such lines exist.

Take x≠0 in W. In (1) use (0,a),(0,b),(x,a). The four lines give P+Dᵦ+D𝒸+Dₐ=0. Give all mixed points of U-label a,b,c constant changes A,B,C with A+B+C=G, using G=0 if absent. Give the pure point (0,a) change Dₐ+B+C and use the other two cyclic formulas. These changes preserve earlier zeros, kill each D and G, and kill P by the displayed relation. This proves 1 implies 2.
