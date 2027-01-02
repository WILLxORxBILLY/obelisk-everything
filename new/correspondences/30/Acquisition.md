# A frame answers through its own turns

## What is admitted

Start with the [29 problem](../29/Repair.md), including its exact labeling order. In that problem a flag index is a point x and a functional f with f(x)=1. The index belongs to a frame when x is a basis vector and f its dual in that basis. Keep the choice of coordinates used to specify the target. The following is a **representation of the indices**, not an identification of the gln flag pairing with binary comparison.

Install three F5 planes. Represent a flag index by the F7 profile $p=(x,f)$ with F8 pairing
$$B((x,f),(y,g))=f(y)+g(x)\pmod2.$$
This is an F2 otherness matrix on six generators, pairing generator i with i+3 for i=0,1,2. It is alternating and nonsingular. F7 generates every profile. Pack x into bits 0–2 and f into bits 3–5. Thus the matrix rows are 8,16,32,1,2,4. No additional expression type is necessary.

**F12 access contract.** Unknown resident profiles $p_i=(x_i,f_i)$ really are the three members of one binary frame, in any order. An available source acts as the actor of an F18 turn on a working probe. It stays at its original site. A sweep visits each exactly once. The receiver can compare the result nondestructively with fixed profiles, retain the bits and run another sweep. All contacts in the transaction use the same resident frame. No actor index, basis number, tag, or precomputed per-instance value is input to the algorithm. The calibrated generators, their pairing, profile encoding, work preparation, admission of contacts, stability and exhaustive visitation are positive resources. Later sections remove these assumptions. For the alternative slot receiver we explicitly allow F8 comparison at each address.

## One-pass acquisition theorem

Construct fixed probes $a=13=(5,1)$ and $b=51=(3,6)$ by fusion of the given generators. Write $R=T_{p_3}T_{p_2}T_{p_1}$. Execute

~~~text
z ← R(a)
e ← compare(a,z)
h ← compare(b,z)
literal ← change(e,h)
restore probe by R(z)
~~~

**Claim.** The output literal is precisely the old tag, whose one-set is {0,1,17,25}. The bit e alone suffices in place of that tag for all 84 repaired incidences using the **unchanged** decoder. Thus, for the requested continuation one can discard h. It is unnecessary to compute or know an index to acquire either bit.

**Proof.** Duality gives $B(p_i,p_j)=0$ for every i,j. By F18, the turns commute and
$$Ru=u+\sum_iB(p_i,u)p_i,\quad R^2=I.$$
In particular $e=B(a,Ra)=B(a,\sum p_i)$ because bits square to themselves. Also $B(a,b)=0$, so $h=\bigoplus_i B(a,p_i)B(b,p_i)$. This is extra information beyond a linear read of the sum. Both quantities are independent of order. Evaluating the two displayed polynomials gives the following partition. The basis order is increasing lexicographic triples of independent integers from 1 to 7.

| e | h | Frame indices |
|---|---|---|
|0|0|2,5,6,7,11,12,16,18,22,23,24,26|
|0|1|3,4,9,15|
|1|0|8,10,13,14,19,20,21,27|
|1|1|0,1,17,25|

To reproduce the table by hand, for basis x,y,z use the duals $y\times z,z\times x,x\times y$ modulo two (the determinant is one). For example frame 0 has packed profiles 9,18,36. The first two turns leave 13 fixed and the third adds 36, giving 41. Both comparisons are one. Frame 16 has 18,44,13 and leaves 13 fixed. Both comparisons vanish. [Echo.lean](Echo.lean) verifies the truth of the final literal on the 28 triples by kernel reduction. [frame.py](frame.py) constructs the triples separately and checks every ordering.

Only labels 2,4,12,13 can change. Their incident frame sets respectively are {1,3,11}, {0,1,16}, {0,4,12}, {16,17,25}. None meets the row (1,0). Thus e gives all corrected answers. There is also a uniqueness statement. Among the 64 profiles u, only a has $B(u,\sum p_i)$ separating the exceptional occurrence from the other two at each of those four labels. For each label i with exception j, impose $B(u,s_j+s_k)=1$ for both other frames k, where $s_j$ is the sum. These eight linear tests have a unique solution, verified by enumeration in frame.py. This is a continuation-dependent compression, not a new definition of the literal.

## Sharp costs in different interfaces

The numbers below are worst-case binary observations in the specified menus. They are not interchangeable gate counts.

| Available question | Literal tag | Certificate |
|---|---:|---|
| Any fixed linear comparison of a single returned sweep probe | **2** | e,h above, one-bit impossibility below |
| Any linear comparison of the fused sum, adaptively | **3** | answer 1 exactly when low-to-high masks 6,24,41 on the packed sum give 0,0,1 |
| Any linear comparison of a single chosen slot, adaptively, arbitrary slot order as input | **4** | tree in frame.py |
| No coupling to any transverse reference | **impossible** | [invariance theorem](Rigidity.md) |

For the first menu one pass is enough, even with a single preparation of the working probe. The second observation can be skipped if e=0. For the repaired answers, given the role for lookup, one common binary read e suffices, and zero fails on label 4 in frames 0 and 16. The [second receiver](Rigidity.md) removes the role lookup input too.

**Lower-bound certificates.** Exhaust all $64^2$ pairs of input probe and comparator, with complements. The smallest nonempty support has size 8, whereas the tag has weight 4. This includes every affine bit of one returned probe. For each other menu, encode the target and every allowed question by bitsets on 28 or 168 cases. Depth zero is possible exactly on a monochrome set. Depth d is possible on a nonmonochrome set iff some permitted cut has both restrictions solvable at d−1. This follows by removing or adjoining a root. [frame.py](frame.py) tests all roots and both depth-one remainders for the sum, and all nonconstant recursive splits through depth three for the slot menu. It verifies the matching constructions. The integer i in the slot tree means slot floor((i−1)/63) probed by ordinary binary dot mask 1+((i−1) mod 63). Booleans 0 and 1 at the leaves are answers. Mixed menus or extra nonlinear sensors are outside these lower bounds.

## Return and identity

One sweep costs three admitted actor turns, with no source write. The two F8 comparisons and one shared F9 change deliver the literal. Three more turns clear the six-bit working profile. Two fixed probes can be formed from six ports with two and three fusions respectively. For a clean Boolean workspace, compute the AND into a blank answer by XOR, reverse the two controlled bit reads before the return sweep and release the scratch. This reversible realization uses four bit couplings and the controlled XOR of the product. It needs the reversible versions of the bit reads. Ordinary nondestructive classical observation plus a public record requires no claim of reversible erasure.

If only adjacent F19 crossings are available, begin in the order $(p_1,p_2,p_3,a)$ and apply boundaries 2,1,0 indexed from zero. The result is $(Ra,p_1,p_2,p_3)$. Read the probe, then undo at boundaries 0,1,2. A crossing on a silent pair is a swap, and on a positive pair it has period three by direct substitution. Thus its fifth positive power gives its inverse in both cases. This supplies an 18-positive-crossing implementation, or six crossings with inverse access. The position permutation also returns to identity. Neither count is claimed optimal. The native table uses the F18 version. The crossing circuit is independently enumerated in Python.

Three identity demands must be distinguished.

1. **Profile and named-site return.** The F18 computation is the identity on actor registers for each input, and restores the probe. With address-following crossings the path above returns the ordered registers. For strict immobility use the actor version. A nondisturbed classical payload is preserved if the interface acts as identity on that payload.
2. **Coherent return.** As a separate conditional lifting, suppose every operation is supplied as its reversible computational-basis permutation, with scratch uncomputed. On superpositions this implements the isometry $|p\rangle|0\rangle\mapsto |p\rangle|t(p)\rangle$ without additional leakage. A classical read preserves coherence inside each bit fibre. Preserving the full reduced input including coherences between opposite answers while reporting a perfect bit is impossible. The two output records are orthogonal, annihilating those off-diagonal terms on tracing them out. More generally a channel fixing all states of a subspace leaks no information there, by applying linearity to pairs and their superpositions. Keeping e instead of the literal can distinguish extra cases, so erase intermediate bits coherently if the required instrument is the literal alone. No Hilbert realization is inferred from F18.
3. **Authentication of the original physical body.** Compare an implementation that acts on the intended register and one that routes its state by a hidden swap to an equal-sized spare, performs the identical operation there and swaps back before any allowed cut. The two overall maps agree even tensored with an external reference, by conjugation by the swap. The body touched in between differs. Repeat the construction at each call. Every adaptive transcript agrees by induction. Thus F15 refutes certification of material identity for every deadline in this model. Even a perfectly correct tag does not identify which body implemented the turns. An intervention reaching the candidate bodies during the interval, or an independently enforced no-routing law, changes this premise.

All results refer to the stated input promise. Correctness on genuine frames cannot certify that a black box contains such a frame. Nor does the traversal law follow from F20.

## Why calibration still matters

In the pairing-only slot model of [Rigidity](Rigidity.md), two independent fixed references are necessary and sufficient for the literal tag. The rank-one failure tests every linear functional on the six-bit space, with all three slot values retained in order. The two explicit references span a rank-two bank. They are mutually silent. Their coordinates can be formed as other(x,z,a) and other(x,y,b,c) using iterated binary other on the six installed generator ports in Echo.obl. This uses no reference selected as a function of the hidden frame.

There is a separate gauge obstruction if even the correspondence of those ports to the target coordinates is unknown. Apply the same invertible binary change g to all vectors and its inverse transpose to all functionals, including every available reference. This preserves B, commutes with every turn and fusion, and transports the whole experiment with unchanged comparison record. It is transitive on ordered frames. A bit defined by the original numbered list is nonconstant on that orbit, so F15 excludes a universal decoder for it. Even fixing one member does not suffice. Its stabilizer acts as the full linear group on the remaining plane and moves frame 0 to 16 while fixing label 4. A controller can adopt a local coordinate convention only if the specification permits that change. A calibrated port is different from an input-dependent label, and its physical availability must still be justified.
