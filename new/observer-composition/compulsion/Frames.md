# A common frame for both lifts

[Reconstructed roots](roots.py) · [Group obstruction checker](obstructions.py) · [Controller compiler](joint.py) · [Compiled table](evidence/controller.json) · [Quaternionic comparison](peer/Common.md)

**Minimum 491,520 states.** Fix one of the ordered openings. A command names a slot and offers its current grade to all seven other slots. All binary grades transform by the same transvection. The comparisons of the roster are unchanged at command boundaries. We ask for one coherent group action on a nonempty deterministic frame register, separating every kernel difference at every launch. Here a frame tracks both the signed product automorphism and the orthogonal lift of the common grade action. The register need not recover the full grade action itself. This is the joint version of the [61,440-state signed problem](peer/Common.md).

## 1 · Commands and the two lifts

Let $V$ be the binary grade space, with the E coordinates throughout. Use the word convention

$$J_xJ_y=(-1)^{\eta(x,y)}J_{x+y},\qquad
\eta(x,y)=\sum_i x_i(y_i+\sum_{j<i}B(e_i,e_j)y_j).$$

The bilinear exponent has diagonal Q and symmetrization B. Associativity follows by expansion. Write $S_a$ for the map multiplying a hitting word on the right by $J_a$, fixing commuting words. It is an automorphism by the sign cancellation in [the product proof](sign/README.md). Its square is $\chi_a$ where $\chi_r(J_y)=(-1)^{B(r,y)}J_y$. The actor is part of the live signed roster. Replacing $J_a$ by its negative changes the map by a character.

Write $R_a$ for reflection in the actual price root of [Report 50](../REPORT-50.md). It carries grade lines by $T_a$. For whole-frame orthogonal transport, $R_a$ reverses its normal. A grade program that merely offers a to all other recipients has no operation on the sign of a. Equipping it with the orthogonal lift of the entire frame is an explicit additional demand.

Put $U_a=(S_a,R_a)$. Use original positive generators when writing an action at the identity. If the current common transform is F then the new transform is $FU_a$, since the live command is its conjugate by F. This right multiplication follows for the product lift by multiplicativity including the current sign of the actor. For roots the actor sign cancels in the reflection formula. Arbitrary initial signs can be carried as the initial character and choices of representative columns. A returned grade basis makes the linear part of the product-sign update the identity.

Both openings generate the full plus orthogonal group O of order 348,364,800 on grades, checked by exact permutation orders against $2\cdot2^{12}\cdot15\cdot3\cdot15\cdot63$. The kernel of the generated joint group $\Gamma\to O$ lies in $V^*\times\{I,-I\}$. Indeed product automorphisms over the same grades differ by a character, and orthogonal maps over the same lines differ by a common sign by connectedness of the nonorthogonality graph. Command squares supply all 256 characters alone. The following word supplies the other factor alone on both openings.

$$w=(0\,1\,2\,4\,7\,5\,6\,3)^3.$$

The [exact trace](evidence/roots.json) multiplies integer Gram reflections and the elementary signed products. All eight product signs are restored and every root is negated. Testing the eight independent columns suffices for both actions. As a control, four each of commands 0 through 5 give the identity on both lifts. Both words cost 168 directed grade offers, with 72 hits on E or 120 on U. The opening hit pattern is invariant at each command boundary. Their intermediate grades and command sequences are distinguishable if retained. Of 40,320 orders repeated three times, 7,296 on E and 1,024 on U give geometric reversal, with 384 orders common to both. This count concerns the geometric component.

**Optimality in this menu.** The two opening root Gram matrices are unimodular and their inverses have diagonal two. Thus the dual $w_i$ of each opening root $a_i$ has squared length two. Under a prefix P the vector $P w_i$ changes only on letter i, by subtracting $P a_i$. Its inner product with $w_i$ starts at two and is one after that first occurrence. Every subsequent decrease is at most two by the norm bound. At $-I$ it must be minus two. Each command therefore occurs at least three times. [Price.lean](formal/Price.lean) proves the general $3n$ argument given the integral dual-action hypotheses. The 24-command bound counts these generators, with no arbitrary reflection freely supplied.

Hence the kernel K is the full product of order 512. Immediately this proves that carrying a signed multiplication automorphism, even exactly, cannot by itself recover the orthogonal lift. The converse fails already on a doubled command. This independence holds over a fixed common grade realization.

## 2 · Sharp lower bound

The frame contract means a nonempty $\Gamma$-set with K free. It imposes the relations of the group, hence identical joint maps act identically and inverses really undo. Any stabilizer projects injectively to a subgroup $H\le O$. Its inverse projection is a section over H. Each such orbit costs $512[O:H]$ states. Conversely a section gives a coset action with K free, since K is normal and misses the stabilizer. We need the least index of a simultaneous section.

**External input.** As in [the peer proof](peer/Common.md) we use the [ATLAS maximal-subgroup list from GAP CTblLib](https://www.math.rwth-aachen.de/homes/sam/ctbllib/ctbltoc/data/O8%2B%282%29.html), [snapshot](peer/ctbllib.html), for the simple subgroup $\Omega=\Omega_8^+(2)$ of order 174,182,400. Its only maximal classes of index strictly below 960 are three of index 120 of type $\mathrm{Sp}_6(2)$ and three of index 135 of type $2^6:A_8$. We use the standard simplicity of $\mathrm{Sp}_6(2)$ and $A_8$. These classification facts are external. No classification of subgroups of the full O is needed.

Here are verification details sufficient to use the list. The 270 maximal singular four-spaces are enumerated directly. Parity of intersection dimension with one chosen space separates two families of 135. Each generating transvection interchanges them. The kernel of this exchange is the index-two simple subgroup. [The checker](obstructions.py) verifies the following subgroups by permutations of the 256 grades, testing linearity on all basis increments, charge, both families and orders. Distinct orbit signatures prevent conjugacy inside $\Omega$. Each constructed index 120 or 135 group is maximal since no smaller proper maximal index divides its index.

* The natural point stabilizer at charged $p=1$ is generated by $T_p T_a$ for charged $a\ne p$ silent to p. Its orbits on both families have size 135.
* Use four complementary hyperbolic pairs $(6,33),(9,18),(105,106),(151,255)$ in the peer exterior construction. On subset masks a hyperbolic generator inserts a bit if absent, its partner deletes if present. Use the linear combination $\gamma(a)$ and restrict $\gamma(1)\gamma(a)$ to even subsets, pairing complements as in [the exact implementation](obstructions.py). The 63 choices as above generate a subgroup with orbits $(135),(63,72)$. Conjugation by $T_1$ exchanges these signatures. Each has order 1,451,520.
* The three order-1,290,240 groups have orbit signatures $(15,120),(15,120)$ and $(15,120),(1,64,70)$ and its reverse. Use products of pairs of transvections fixing the singular grade 6 for the first. For the second take the maps $x\mapsto x+B(e,x)a+B(a,x)e$ with e a first member of one hyperbolic pair and a either member of another. Conjugate by $T_1$ for the third. In each group nine explicit reproducible commutators generate a subgroup of the full order. This verifies perfectness directly.

A proper subgroup of one of those six maximal groups has relative index at least eight. A smaller coset action would send a simple $\mathrm{Sp}_6(2)$ into $S_7$, impossible by order. In $2^6:A_8$ it kills $A_8$ by simplicity and order, leaving an abelian image of a perfect group. Thus all proper subgroups of $\Omega$ of index below 960 have just been enumerated.

**Natural obstruction, four generators suffice.** Put $(p,a,b,c,d)=(1,110,7,8,97)$. All five are charged and pairwise silent, with $a=b+c+d$. For a signed section lift $T_pT_a$ to $\chi_r S_pS_a$. Squaring it gives the character of

$$p+a+B(r,p)p+B(r,a)a.$$

This must vanish, forcing $B(r,a)=B(r,p)=1$. Commutation with the lift $\chi_s S_pS_b$ forces

$$B(r,p)p+B(r,b)b=B(s,p)p+B(s,a)a.$$

The three distinct charged, mutually silent grades are independent. Thus $B(r,b)=0$, and likewise for c and d. This contradicts $a=b+c+d$. This small obstruction replaces the signed elimination for this class.

**The other two classes fail geometrically.** In each use the generator with $a=7$. In the first class its eight axis images are $(32,11,155,41,112,1,97,118)$. It is an involution M. Set the lift sign at 1 to one, then propagate along each nonorthogonal edge by

$$s_y=s_xG_{xy}G_{Mx,My}.$$

The propagation is consistent on every edge and gives $s_xs_{Mx}=-1$ on every vertex. The only other possible lift negates all signs, leaving the same square. Thus neither can lift this involution to an involution. The conjugate class fails identically. The same bad involution, acting on the 135 cosets of any odd-index maximal subgroup here, has a fixed coset. Each such subgroup therefore contains a conjugate of it.

If $[O:H]<960$, then $[\Omega:\Omega\cap H]\le[O:H]$. The whole $\Omega$ fails by the natural obstruction, and all remaining cases have just failed. No simultaneous section of smaller index exists.

## 3 · Matching construction

Choose grades $(1,2,7,39,29,97,148,104)$ along an $A_8$ path. These form a binary basis. Identify them with consecutive pairs in the even subsets of nine points, with charge half the size modulo two. Adjacent swaps act by their transvections. This action of $S_9$ is faithful. Its index in O is 960.

Use nine formal anticommuting involutions $c_i$ and identify the eight signed units with $c_i c_{i+1}$. The squares, commutations and independent grade basis give the same even word group. Permuting the nine axes supplies a signed section. For roots use the eight path reflections. The path has the usual adjacent order-three and distant commuting relations. [The compiler](joint.py) checks all these Coxeter relations simultaneously on all 120 signed lines and product units. The signed corrections are available because the full K was generated. The lift is therefore simultaneous.

For an actual deterministic controller write a state $(i,r,e)$ as a chart i among 960, an eight-bit grade r and one central bit e. Maintain the coset of the inverse accumulated word so each chronological command becomes left multiplication by $U_a^{-1}$. A representative is $\chi_r(-I)^e\sigma_i$ modulo the section on the right. The nine unordered stars of eight pairs identify the chart. A permutation fixing those stars as a set acts by a permutation of the nine points on their intersections, which span. For every representative factor

$$U_a^{-1}\sigma_i=\chi_d(-I)^z\sigma_j h,\qquad h\in\widetilde S_9.$$

The compiled update is $(j,T_a r+d,e+z)$. The [table](evidence/controller.json) verifies every residual discrepancy on all 120 lines for all 11,520 rows across the 12 distinct opening actors. Each row takes 19 raw bits if densely packed, or 218,880 bits total, excluding address logic and wiring. Each update uses an indexed row, the parity test for $T_a$, conditional addition, correction and a bit toggle. Its inverse is its third power. [Replay](evidence/joint.log) visits every state from zero under each opening separately. Forward eccentricities are 13 and 12. On every state the 24-command word toggles just the central bit, its control is identity, and the inverse restores everything.

This is a finite controller alongside the native program. Executing the grade calls gives no automatic table lookup, state installation, clock, issuer, source attachment or independently readable flag. The exact minimum concerns persistent deterministic states with the stated free-kernel and composition requirements. It is neither a quantum dimension nor a minimum for recording all histories.

## 4 · Remove the runtime lookup using only ordinary turns

The later [peer execution proof](peer/Enact.md) realizes the signed-only 61,440-frame register on 135 binary roles by 180 positive calls. It suggests a sharper implementation for the larger joint orbit. We can exploit the **agreement of the two signs under the stabilizer**.

**A ternary realization of exactly the minimum number of frames.** Index 120 roles by the charged lines. In the $S_9$ chart mark the 36 pairs, leaving 84 roles empty. On each marked pair multiply the orientation sign of the difference of axes by the ordering sign of its two-letter signed product. Here “multiply” just means retaining one bit of agreement. Reversing the ordering changes both signs together. Therefore the assignment is fixed by the simultaneous $S_9$ section. [The compiler](trits.py) constructs it by propagating one positive entry along its orbit and verifies all generator equations.

A transformation preserving the support permutes the nine stars. Indeed in the graph on the 36 pairs, a clique of size eight must be a star since a pairwise intersecting family lacking a common endpoint has at most three edges. These stars recover the pairs by their intersections. Thus the projected stabilizer is exactly $S_9$. If a kernel element fixes the marking then $B(r,v)+e=0$ for every pair v. The three pairs of a triangle sum to zero, so $e=0$. The pairs span, so $r=0$. This proves the stabilizer is precisely the section and the orbit has exactly 491,520 elements. The check independently constructs all 960 supports and 512 patterns per support and verifies every transition against the small controller. The zero and the two signed values are all **classical grade codes**.

**Compile a command.** Use the inverse command as in §3. On the 120 lines it exchanges 28 pairs. On each pair the two sign changes have odd parity because its square is the product character of the actor. The command therefore exchanges the two ternary values and negates just one, with the choice fixed before launch. Among the fixed addresses only the actor itself is negated, from reversal of the normal. Empty remains empty under negation.

Use any two charged hitting grades A and B, with $C=A+B$. Represent positive by A, negative by B and empty by C. All three grades hit each other when distinct. On two roles the chronological word $ij,ji,ij$ swaps unequal values, and is stationary when equal. An offer from a separate fixed C transposes A and B, fixing C. This is an exact F18 implementation on all nine inputs. [Lean checks](formal/Ternary.lean) verify the abstract trit table, reversal, exchange and both possible output negations. Thus each command requires in this implementation

$$28(3+1)+1=113\text{ attempted turns}.$$

The 28 blocks are disjoint. With simultaneous read access to C and disjoint writes the ideal depth is four. Serial execution needs only one C and no scratch role. The four-attempt bound for a single block is sharp with two writable trits, fixed read-only stock and fixed addresses for all nine inputs. Both outputs must be written. If the first changed destination is written only once, its output is still bijective in its own old input at fixed other input, contrary to exchange. In three attempts its first and last writes must surround the sole write to the other destination. That middle write must use the first destination. The first write must depend on the other destination or the middle output would still be bijective in its old value. The last must use the middle output since the first update retained dependence on the first input. All three are then mutual offers, stationary on equal signs, contradicting the required single negation. No optimality across correlated blocks is claimed.

**Resource boundary.** The launch uses the first two original grades and one turn to obtain C. With repeated operands in the native expression language use 120 further positive terms, one per code symbol, choosing $T_C(B),T_C(A),T_A(B)$ respectively. The seed has 16 positive, 20 negative and 84 empty entries. This costs 121 positive evaluations, 120 writable roles and one retained read-only C. The emitter's conservative data liveness peak is 128 values including unused original inputs and intermediate outputs. It uses nine different grades including the eight inputs. A serial schedule has 113 address pairs per command, or 1,582 bits in a direct 7+7-bit address listing per command, plus command selection. The observed hit range is exactly 8 through 71 per command across the full orbit and twelve actors, so misses cost 42 through 105. The launch presumes expression fanout and allocation. A closed eight-slot in-place device cannot allocate those roles by executing more turns. No scratchless eight-role compiler or autonomous issuer is claimed.

[The eight additional native programs](evidence/frame-native.json) execute one command, the loop, the control and loop followed by literal reversed calls, in both openings. The loop body costs 2,712 attempts and changes the 36 nonempty entries to their opposites, which a single comparison at a known occupied launch address can expose. The control restores them. Loop hits are 1,136 and 1,155, control hits 800 and 1,156. Thus the register operations have different activity logs even though the underlying two grade-broadcast schedules have equal aggregate costs within each bank. The inverse programs restore the full ternary launch. Interpreter audit includes 960 binary comparisons of final roles per program plus scalar verification gates. The interpreter evaluates all intermediate grades. [Replay details](ATLAS.md) give the exact scope of negative controls.

The 19-bit minimum concerns the cardinality of the valid code. This implementation uses 120 physical trits plus the separate fixed actor, with a restricted set of reachable patterns. The encoding makes a commanded history difference actionable with ordinary turns. A detached controller supplied the same commands passes every check while the intended recipient sits idle. Binding the advance to the actual encounter remains an independent causal requirement.
