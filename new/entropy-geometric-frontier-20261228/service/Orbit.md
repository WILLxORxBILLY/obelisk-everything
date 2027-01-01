# The invariant left by the available action

## J.1 An intrinsic quotient on the actual four taps

Pack the four taps in low-to-high order into $x=i+4j$. In this appendix write masks in their **original six-bit positions**, $0,1,4,5$. The only nonidentity permitted change is translation by 3. Its orbits are pairs $[x]=\{x,x\oplus3\}$, indexed by the actual return leg $j$ and first parity $\chi_i$. These three bits are exactly the comparisons surviving the actuator for arbitrary inputs. The historical answer is character 51. In particular the character
$$
 \beta(x)=\chi_{35}(x)=\chi_i(-1)^{\lfloor j/2\rfloor}
$$
is conserved at each occurrence. It is readable from the two half paths, or as the answer times the character of bit 4. Both means of obtaining it require the indicated access.

For the archived lap [the only nonconstant character totals](../gate/Geometry.md) are 16, 48 and 32 at masks 33, 35 and 49. Only 35 survives translation by 3 among them. Thus every issue policy has the same eight pair totals
$$
 c_x+c_{x\oplus3}=64+6\beta(x).
$$
Equivalently add the two actual entries in each column of C.1 within each first-parity class. The two $\beta$ values have 280 and 232 occurrences. No policy can make all 16 equally frequent. The [independent count](orbit.py) checks every entry, even when both route margins are preserved.

**Sharp uniformity theorem.** The unique histogram attaining uniformity inside every pair is
$$
 c^*_x=32+3\beta(x).
$$
It is also the unique maximum of route entropy, and of mean F09 defect over *all* route characters with the name alone, among all admissible output laws on this stream. For each pair with fixed total the equally divided pair uniquely maximizes entropy and minimizes squared counts. The assignment preserves both required margins. Its operational consequence is stronger. Retain just mask 35. On each of its two eight-element fibres, all three hidden dimensions are now uniform and the historical sign is fair. This realizes the counted crossing and leaves exactly three conditional bits of route entropy, with normalized character defect $7/8$. The coefficient at 35 forces every linear record with uniform full-fibre posteriors to contain 35, by character cancellation. Conversely at $c^*$ every such record containing 35 is uniform inside each fibre. The sign survives as a quarter turn exactly if 51 is outside the row space of the record. Thus **the least linear disclosure is uniquely forced by the goal**, without selecting a basis for the hidden coordinates.

In contrast, on the unchanged 16-code histogram a linear record gives uniform full-fibre posteriors iff it contains all of $33,35,49$. These span a three-dimensional space containing 51. Uniformity then forces disclosure of the sign. In general uniformity on cosets means precisely that the histogram is constant there, equivalently its character support is in the retained space. Even an arbitrary deterministic partition of these 16 codes with uniform conditional route masses can mix signs only among the four codes of multiplicity 32. The other equal-count groups are single-sign. Hence $U\le128/512=1/4$, attained by grouping equal multiplicities. The original mask 35 alone has fair signs because the mask 16 total is zero, but its normalized character defect is $355/406<7/8$. This separates sign uncertainty from joint uncertainty on the same comparisons. A context splitting copies of a code is a different experiment.

Uniformity on an affine fibre makes any single parity either fair or fixed. Thus $C=U$ on any mixture of such fibres. This condition precludes the interior absolute maximum of $S+C$, which requires nonzero nonsaturated biases. A quarter turn on each active cell and the gold circle answer different questions.

## J.2 The sharp price of a retained switch

Moving from $c$ to $c^*$ requires the absolute half-difference in each pair as net switches. These are three on four pairs and one on four pairs. Move exactly these occurrences from the excess sides. **Sixteen changes suffice and are necessary.** Changing the controller does not authorize changing the original archive. Select the first eligible occurrences for a reproducible test.

Keep both $\beta$ and the edit bit. In the positive $\beta$ cell the minimum edits have six positive and two negative signs. In the negative cell the split reverses. The flag alone is sign-fair globally. Its joint defect with $\beta$ is $120873/121856$. The counted crossing is lost. To restore it while maintaining $c^*$, each $\beta$ cell must have equal sign counts among edits. In each cell each pair has one sign, and the only further possible moves preserving $c^*$ are cancelling pairs of edits. At least four more edits in the minority sign are required per cell. Move once each way additionally in every pair with net change one. This attains **24 changes**, three per pair, with six edits per sign per cell. With the new first path and flag the crossing is still impossible by C.2.

There is a stricter impossibility. For the output route $Y=X\oplus3e$ and any retained invariant $B$, conditioning on $e$ simply permutes the original route distribution. Thus
$$
 H(Y\mid B,e)=H(X\mid B,e)\le H(X\mid B),
 \qquad \overline D(Y\mid B,e)\le\overline D(X\mid B).
$$
Here $\overline D$ averages over all 16 characters. Equality for either holds exactly when the edit fractions do not vary across the input routes in the same cell. This follows from A.3 and its entropy analogue. At $B=\beta$ full three-bit uncertainty with the edit visible is therefore impossible, even at 24 edits. To attain the best possible disclosed value while producing $c^*$, a common edit fraction $\alpha$ in each cell must obey $(1-2\alpha)(c_x-c_{x\oplus3})=0$ on each pair. It must be one half. All 16 counts are even, so exactly **256 changes** attain the bound.

This last design has a local implementation without a frequency table. Use a toggle on each incoming code. Emit its old toggle as $e$, flip that toggle and issue $Y$. With the edit output attached, invert by computing $X$ from $Y,e$ and reversing its toggle. All toggles reset each archived lap, for any order. The one-bit side alphabet is minimal for universal exact limiting equalization in the finite reversible model below. This is a statement about alphabet size, not a lower bound of one bit of Shannon information per event. The output has to live somewhere.

For an arbitrary stream let $N_{[x]}$ count actual pair arrivals. For each pair the difference of the two delivered counts under this rule is bounded by two since each original code alternates. For uniform conditional measures on both $\beta$ fibres the exact missing input condition is that their four respective pair shares tend locally to one quarter as visits grow. Necessity follows from invariance. Sufficiency follows from this bound. With even an incomplete choice of branches apply B.1 within each recurrent pair to test whether its two sides can be equalized. When the unedited code frequencies converge within each $\beta$, the toggle also preserves the original sign means upon disclosure since the two edit frequencies differ by at most one per code. This does not guarantee fair signs on an arbitrary input stream. The proof concerns service occurrences attached to the same input, decision and output.

## J.3 A finite reversible process cannot guarantee a new histogram

Here the input is a route code, the output a route code on the same alphabet, one service per call. The state is finite, initially fixed, and the step on state and input is injective. No phase, address, clock, extra symbol or other writable register leaves the apparatus except the output. Require the same limiting output histogram $q$ for every ordering with a specified strictly positive rational limiting input histogram $p$. Even just ultimately periodic tests at that input law suffice.

**Rigidity.** The only possible $q$ are permutations of $p$. In fact there is one permutation $\pi$ for which every closed walk has output counts equal to $\pi$ applied to its input counts. This condition is sufficient on all paths. If each action must stay within the prescribed pair, so must $\pi$.

To prove it, restrict to reachable states. The finite step is a permutation on the product. The directed multigraph of states has equal in and out degrees and is strongly connected, since all vertices are reachable and no cut can have only outward edges. Each input letter $i$ has a cycle using it alone by forward iteration. Let $F_i$ be its normalized circulation of mass one and $r_i$ its output vector. Likewise following the inverse with constant output $j$ gives a cycle with that pure output. Use rational edge counts throughout.

There is a strictly positive circulation $W$ with input histogram $p$. Give each edge the same sufficiently small rational weight, then fill each missing input total with its $F_i$. For any rational normalized cycle $C$ with input histogram $a$, perturb $W$ to
$$
 W+\epsilon\left(C-\sum_i a_i F_i\right).
$$
A sufficiently small positive rational $\epsilon$ keeps every edge positive and leaves input totals unchanged. Clear denominators in each circulation and follow an Euler tour from the initial state repeatedly. Both tours must give $q$. Subtracting gives $\mathrm{out}(C)=\sum_i a_i r_i$. This argument replaces any presumed sampling or stationary law.

Apply the identity to each constant-output cycle. A pure output can be a convex combination only of copies of itself on the used inputs. Every pure output must therefore occur among the $r_i$. The two alphabets have equal finite size, so the $r_i$ form a permutation. Pair compatibility follows by testing the constant-input cycles. Removing loops now leaves bounded discrepancy on every prefix, proving sufficiency. In particular every unsuccessful controller has a finite periodic countertest at the very same input frequencies. If frequencies are prescribed only on a proper support, the construction of a positive circulation can fail.

The original $p=c/512$ is positive. No permutation sends it to $c^*/512$. The controller can succeed on a single supplied ordering by using the phase as a reference. For example count modulo 512 and apply a predetermined swap or identity to the incoming letter at each phase. That step is bijective and replays the chosen plan. It makes no guarantee on other orders. The toggle instead works across orders with one extra output bit. Preserving a copy of the source, the edit address, or the initial version is itself a further port if it carries the omitted information. Reversible conservation is what makes the distinction testable.

A small [countertest](orbit.log) uses the actual code pair 0 and 3 with counts $38,32$. Every permutation on one private bit and one incoming bit fails to equalize at least one periodic ordering in the test family. Include concatenations of differently ordered $19,16$ lists. Testing a single odd period can falsely vindicate an alternating mask because its second lap complements every output in the first.
