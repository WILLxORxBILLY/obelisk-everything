# How much can order alone hide?

**Two blocks that each fix the old profiles generate only the alternating changes supported on H by changing their order. Allow the two blocks to have the same old action as each other, and the order changes together generate the entire two-probe ambiguity.** The difference between the two results can already be seen on eight names.

Use the [entropy response calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/21a08a821c8c86e6ca44d517bc5bed8b10248145/new/entropy-geometric-frontier-20261228/reduction/README.md) with a finite connected binary start containing an edge. Use all finite seed words, including silent holds, and arbitrary additional probe columns. The observation is the total transformation on the enlarged table. Neither production costs nor access to intermediate firings are counted. Keep the indexed names distinct. We use the integration notation V for formal parities, P for old profiles, R for the radical, H for the translations preserving the positive closure, and R₀ for the charge-zero part of R.

For each swap compare XY and YX with the **same two words**, using chronological order. Keep a difference only when their total actions agree under all extensions by at most one probe. Measure the difference by XOR of their response matrices. Take the binary span over such pairs. These are generated differences. This does not say that one swap suffices.

## First menu — both old actions are identity

Let D be the old matrix. A response Z adds Zf to a target with old comparison column f. For X followed by Y the response is X+Y+YDX, using the same letters for matrices. The order gap is therefore X D Y + Y D X.

Split V into a nondegenerate complement and R, in coordinates where D has upper block B and zeros elsewhere. For a block acting trivially on P, DZD=0. The transpose law Z+Zᵀ=ZᵀDZ then makes the off-diagonal blocks transposes, with lower left F landing in H by [the simultaneous kernel theorem](Kernel.md). Every such F occurs since B is invertible. For two blocks with lower left F and G, the gap is supported in the radical block and equals
$$
 F B G^\top+G B F^\top.
$$
It is alternating with image in H. Conversely a positive pair of complement vectors coupled to any h,k in H gives the elementary wedge hkᵀ+khᵀ. So the span is exactly Λ²H. More precisely, if d=rank D, one swap gives exactly the alternating forms in this space of rank at most 2d. The bound follows from the two products. For sufficiency use paired coordinates for B, so F B Gᵀ can be any sum of d outer products in H. Split the desired alternating matrix into at most d paired wedges. Thus rank 2s costs exactly ⌈s/d⌉ such swaps when differences are added.

## Second menu — the two old actions are equal

For h in H and any p in V one can realize the response
$$
 U(p,h)=ph^\top+hp^\top+q(p)hh^\top.
$$
This is the entropy study's doublet construction. Express p as a sum of seeds a. For each use the two turns a,a+h. Both are attainable and expand into seed words by conjugation. The doublet contributions add with pairwise corrections B(a,b)hhᵀ, giving precisely the charge term. This U fixes old profiles.

Take any word W fixing the **profile of p**, and write Wp=p+r on old parities. Then r lies in R₀ because the word preserves charge. On the enlarged space W still fixes h and r since they compare silently with every old actor. Conjugating U by W replaces p by p+r and fixes the charge term. Equivalently the difference between applying W before U and applying it after U is exactly
$$
 r h^\top+h r^\top .
$$
[Swap.lean](Swap.lean) proves the operator identity for the two cross terms and its listener formula. The optional diagonal term cancels since W fixes h and preserves comparison. This difference is central, so prepending W to both chronological words leaves the difference unchanged. In particular swapping **W and WU** has the same gap since the resulting words are WWU and WUW. Both blocks now have the same old action. The class of r modulo H is exactly [the closed-run bit](Crossings.md).

For the general conclusion use the [written connected-start classification](https://github.com/WILLxORxBILLY/obelisk-everything/blob/21a08a821c8c86e6ca44d517bc5bed8b10248145/new/entropy-geometric-frontier-20261228/reduction/Sources.md). Every gap invisible to one probe belongs to Λ²R₀. When H=R₀ the first menu already suffices. Otherwise R₀/H has dimension one and V/H is the even subsets on m sites, m divisible by four and at least eight, with attained actors projecting to pairs. Take W swapping the members of a perfect matching. Select one site from each pair to form p modulo H. Its size m/2 is even, so it has a lift in V. W carries it to its complement. Thus r represents the nonzero coset, and the second menu gives r wedged with every h in H. Together with Λ²H this spans Λ²R₀. The extra dimension of the **span of gaps** in this case is dim H. This proof is conditional on the cited classification. The entire classification and width statements are written arguments, not Lean claims.

## A direct test independent of the classification

Give the names A through H the site pairs 12, 34, 56, 78, 13, 13, 15, 37. Compare by parity of intersection. Here H as a letter denotes 37. Write h=E+F, p=G+H and r=A+B+C+D. The radical is spanned by h,r, both charge zero. Closure gives 56 parities and its translation subgroup is precisely {0,h}. The first menu therefore gives zero.

Set W=ABCD and U=EFGHEFHG. The first doublet uses 13 and its twin. The second conjugates these by G,H to 57 and its twin. Their sum gives U(p,h) since 13 XOR 57 equals 15 XOR 37, also as formal parities after the conjugation. W sends p to p+r. In both swaps, (W,U) and (W,WU), changing order is invisible to every single probe. A target touching only A and a listener touching only E see opposite answers. Both blocks in the second swap have the same old action. The two experiments need not have the same endpoint as each other.

[Direct enumeration](swapcheck.py) checks all 256 old masks, all 256 single columns and all 65,536 ordered pairs in each experiment. Exactly 24,576 pairs distinguish each swap. The restrictions to r,h have to be independent, giving six ordered choices out of sixteen. [Native witness](Swap.obl) tests the indicated enlarged table with silent mutual entry. It does not supply the probes from the old start.

## Replay and limits

Run `bash lean.sh` and, with the [same stand-in build](Replay.md) as before, `python3 -B swapcheck.py`. [Lean log](logs/lean-swap.txt) · [native and enumeration log](logs/swap-native.txt). Lean 4.36.0 checked swap, observed and self_silent using only propext. Native evaluation passed twelve judgments and rejected twelve individual reversals. No separate exported certificate is claimed for Swap. The first Lean draft omitted a cancellation. The first native draft incorrectly demanded constant readings across both experiments. The corrected test compares orders within each experiment. Both drafts and their diagnostics are preserved in attempts and logs.

## One swap at a prescribed old action

Here is a sharper test needing no index classification. Fix any realizable g on P. Choose a basis p₁,…,pₗ of Fix(g), representatives xᵢ in V, and any seed-word lift W₀ of g. Put rᵢ=W₀xᵢ+xᵢ. **The exact set of one-probe-invisible order gaps for a single swap of two lifts of g** is
$$
\left\{\sum_{i=1}^l (r_i+z_i)\wedge h_i : z_i,h_i\in H\right\}.
$$
In particular if g fixes no nonzero profile no such swap is detectable even by two probes. If H is nonzero, a gap outside Λ²H occurs precisely when the closed-run map on Fix(g) is nonzero.

**Proof.** Every pair has chronological form W, WU with U acting trivially on P (undo W by reversal). On V the latter adds a map F from P into H. Invisibility for a single new probe implies equal actions on formal old parities, since an arbitrary new listener separates different parities of the same old input. Hence the actions of W and U on V commute, or Fg=F. By the perfect pairing on P and invariance under g this is equivalent to
$$
 F(y)=\sum_i B(y,p_i) h_i .
$$
Use the product of U(xᵢ,hᵢ) for these terms. Its response can differ from the original U by a central response only. Indeed the relative response annihilates every old column, so ZD=0 and the transpose law also gives DZ=0. Such a factor has no effect on a swap difference. Moving W past each doublet product now adds the central wedges (Wxᵢ+xᵢ)∧hᵢ by the operator identity. They add without correction because D annihilates both sides of each wedge. Conversely all hᵢ are available independently and all Wxᵢ+xᵢ can be set to rᵢ+zᵢ simultaneously by the integration kernel theorem on the independent pᵢ. Each resulting gap vanishes on one-probe tests. This proves both directions. [Direct response enumeration](fixed.py) checks the set equality on [four small tables](logs/fixed.txt).

**Next question.** Minimize the seed cost of this witness under a specified menu. Then ask what a participant can retain while the two blocks are made, without inserting arbitrary new probes. A fresh operand made exclusively from old names cannot itself supply a column outside im D. A retained trace or an independently supplied item changes that premise.
