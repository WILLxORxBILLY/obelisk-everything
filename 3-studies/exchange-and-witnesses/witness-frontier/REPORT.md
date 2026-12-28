# How much composition can a comparison carry?

Obelisk · 12 December 2026

**A local test finds the four-step phase. A second, two-slot test decides whether systems share it.** These are separate questions. A phase can exist while every joint observation still distinguishes which system carries it. The compiler below computes the smallest records compatible with the operations one retains.

[Operation test](#the-reversible-profile-theorem) · [Symmetries](#the-reciprocal-pair-theorem) · [Composition](#the-two-slot-theorem) · [Compression](#the-gate-budget-theorem) · [Run the compiler](#backend-and-replay)

## What goes in

The [otherness study](sources/OTHERNESS.md#L15) proposes a symmetric yes-or-no comparison with zero diagonal. The [question language](input/minimum-recovery/recursive-otherness/Terms.lean#L12) asks whether two answers at the same probe differ. Identify expressions with equal answers at every probe. In the resulting [comparison algebra](input/minimum-recovery/identity/Identity.lean#L55), addition means disagreement, and $B$ is the resulting alternating binary pairing. On a finite table $M$ this is the row space, equivalently binary expressions modulo $\ker M$. These are the source definitions used here. The existence of an other alone specifies neither this question language nor which operations are allowed.

Choose an active distinction $d$. Its [witnesses](input/minimum-recovery/witness/Family.lean) are the $t$ with $B(d,t)=1$. Partner reversal is $Jt=t+d$. Directions modulo reversal form $E=d^\perp/\langle d\rangle$, with dimension $m=\operatorname{rank}(M)-2$. In fact the radical of $d^\perp$ is exactly the line through $d$. This gives the capacity for independent binary addresses. A basis still requires a choice. The [previous reduction](../witness-composition/REPORT.md#the-independent-directions-theorem) derives this in detail.

For lifts $a,b$ of directions in $E$, the available mathematical maps are

$$W(a,b)t=t+a+B(t,b)d,\qquad X_a=W(a,0),\quad Z_b=W(0,b).$$

Changing either lift by $d$ changes the sign. [Composition](sources/Weyl.lean#L40) gives $W(a,b)W(c,e)=J^{B(c,b)}W(a+c,b+e)$. The right side acts first in a product. This report investigates what remains of [the choices P5 and P6](sources/THEORY.md#L53) at the level of discrete records. Vector addition of states, amplitudes, probabilities and a physical tensor product are outside this result.

## The Reversible Profile Theorem

**Can an operation that undoes itself pass exactly the same order tests as $XZ$? Yes precisely when a central square root of partner reversal is available.**

Take a composition-closed family $H$ with a central involution $J$. Require each pair to commute or differ by $J$ on reversal of order. The profile of $h$ lists, for each $g$ in $H$, whether $hg=gh$. Here “undoes itself” means square equal to identity. Suppose $X^2=Z^2=1$ and $XZ=JZX$. Put $R=XZ$. Then $R^2=J$.

If $Y^2=1$ has the profile of $R$, it commutes with $R$. For any test $g$, either both pass or both introduce a reversal. The reversals cancel in $I=YR$. Hence $I$ commutes with every test and $I^2=J$. Conversely a central $I$ squaring to $J$ gives $Y=IR$ with $Y^2=1$. Removing the invertible central factor leaves each test unchanged. Going around both constructions changes the sign, leaving the orientation open.

For $X_a,Z_b$ with $B(a,b)=1$, put $c=a+b$. The [comparison-preserving lift](Isometry.lean#L44) $Y=W(c,c)$ undoes itself and reverses order up to $J$ with both generators. [Uniqueness up to sign](Isometry.lean#L23) follows because reversing exactly one member of any pair changes its answer. The [reciprocal operation](input/Gates.lean#L55) $W(b,a)$ squares to $J$ and its product with $R$ is $Y$. Passing the profile test against *every* operation still depends on $H$.

[Lean equivalence](Reversal.lean#L87) · [Two-generator form](Reversal.lean#L96) · [8K comparison](profile-plate-8k.png)

![Order tests on two equally compact systems](profile-plate.svg)

## The Five Menus Theorem

**On the eight witnesses of four mutually different names, fixing an ordered shift and control from the names leaves five closed signed families. Exactly one passes the profile test.**

Use the sum of all four names for $d$. The witnesses are the eight odd subsets. For distinct marked names $L,R,D$, take $a=L+D$ and $b=R+D$. The [search from names](from_names.py) constructs just $X_a,Z_b$ as inputs to the [permutation search](selection.py#L49). It derives $J=(XZ)^2$.

Of the 40,320 permutations, 32 satisfy both signed order conditions. Every pair among those 32 also satisfies the condition. The closed families containing $X,Z$ have sizes 8, 16, 16, 16 and 32. Exactly one has a matching involution. It has 16 operations and two such involutions, related by $J$. Both preserve the original witness comparison. Even allowing any outside permutation cannot match the full 32-operation profile by an involution.

All 24 markings succeed, giving six distinct families, each four times. The computation supplies no initial phase table. Marking matters. Keeping only the cycle type of $XZ$ admits 20 ordered involution factorizations of a fixed product with two four-cycles. The eight with two fixed points per generator admit no passing family.

## The Reciprocal Pair Theorem

**In every finite comparison dimension, exactly one inclusion-maximal passing Weyl family is invariant under all linear comparison symmetries fixing the marked pair. Its central root is $W(b,a)$ up to sign.**

Here $m=\dim E\ge2$ and $B(a,b)=1$. Work modulo signs. A potential root $s=(u,v)$ must satisfy

$$B(u,v)=1,\qquad B(u,b)=B(a,v)=0.$$

The [commutation form](sources/Weyl.lean#L73) on labels is $\omega((u,v),(h,k))=B(u,k)+B(h,v)$. Every passing family is contained in the preimage of $s^\perp$ for one such $s$, by the profile theorem. Each preimage itself passes since it contains the root, $X$ and $Z$. Distinct roots modulo sign give distinct hyperplanes by nondegeneracy over the binary field. Each hyperplane allows every shift $h$, since the nonzero $u$ allows adjustment of $k$. Together with $J$ this gives transitivity.

There are $(2^{m-1}-1)2^{m-2}$ choices. Choose nonzero $u$ in $b^\perp$. It cannot lie in the line through $a$, so precisely half the elements of $a^\perp$ pair positively with it. For the symmetry statement write $E=\langle a,b\rangle\oplus C$. Each nonzero residual component is moved by some flip $x\mapsto x+B(x,w)w$ with $w\in C$. Such flips preserve the pairing and fix $a,b$. Thus a fixed hyperplane requires both $u,v$ in the marked plane. The three equations then force $u=b,v=a$. Conversely this pair is fixed. Either sign yields the same family and the same transfer group.

[Independent enumeration](reciprocal.py) finds 1, 28, 496 and 8,128 maximal families in dimensions 2, 4, 6 and 8. Exactly one is invariant in each. It checks every hyperplane explicitly through dimension 6 and all root labels and residual flips through 8. The symmetries here are of the completed comparison space. Permutations of an original list of names may form a smaller group.

## The Two-Slot Theorem

**Every identification in a long record comes from a change that can move between two slots. All such changes commute.**

For equal-length words, say $l\sim r$ if they store the same record. The [exact hypotheses](Transport.lean#L10) are equivalence, faithful single entries, and the ability to insert or delete the same entry at any common position without changing agreement. Call this entry a spectator. Local updates must reach any letter from any other. They need preserve only swaps on the second slot, meaning $[y,x]\sim[x,y]$ implies $[y,gx]\sim[x,gy]$. There is no assumed invariance under reordering a word.

1. Suppose $[x,P]\sim[y,Q]$, where $P,Q$ stand for tails. Insert $y$ just before or after the first letter. Both results on the right are $[y,y,Q]$. Equate the left results and cancel $P$. This gives $[y,x]\sim[x,y]$. The same insertion works at any differing position.
2. For any $s$, choose $g$ taking $x$ to $s$. The swap now gives $[y,s]\sim[x,f(s)]$ with $f(s)=g(y)$. Cancellation makes that value unique. In particular $f(x)=y$.
3. Insert spectators in two ways into this last agreement. Both $[x,f(t),s]$ and $[x,t,f(s)]$ agree with $[y,t,s]$. Cancel $x$. The result $[f(t),s]\sim[t,f(s)]$ defines a **transfer**.
4. Updating the swap $[f(t),t]\sim[t,f(t)]$ shows that $f$ commutes with every allowed update. Reachability determines it from one value. Move $f$ and a second transfer $h$ from the first two entries of $[f(t),h(t),t]$ into the third in either order. Cancellation gives $fh=hf$. Products transfer, and reversing the original swap supplies an inverse by determination at one point.

![Two insertions into a concrete pair of words with equal sum](transfer-plate.svg)

Consequently the transfers form an abelian group $A$ acting freely. Pick one representative $r_i$ of each orbit. Each letter is uniquely $a\,r_i$. Store

$$\boxed{(i_1,\ldots,i_n,\ a_1a_2\cdots a_n)}.$$

This is exact. Slide each factor to the last slot. Conversely [the reduction lemma](Transport.lean#L102) says that agreement of $[x,a,P]$ and $[y,b,Q]$ requires a transfer $f$ taking $x$ to $y$ and agreement of $[a,P]$ with $[f(b),Q]$. Induction forces equal labels and equal products. Every abelian subgroup of the permutations commuting with a transitive update family gives such a code. Freeness follows by propagating one fixed point, and insertion cancels by group cancellation.

For $q$ letters and $n\ge1$, the number of records is $q^n/|A|^{n-1}$. A proposed local update works on the code exactly when it commutes with all transfers. A failure at $t$ separates $[f(t),t]$ from $[t,f(t)]$ after updating the second slot. This is a concrete counterexample for the caller.

[Lean insertion](Transport.lean#L39) · [Transport](Transport.lean#L52) · [Exchange](Transport.lean#L74) · [Inverse](Transport.lean#L91) · [Update criterion](Transport.lean#L116) · [8K figure](transfer-plate-8k.png)

## The Common Phase Theorem

**One agreement that changes even one local phase parity forces the exact sum of phases at every length.** There is a fixed two-slot experiment equivalent to that assertion.

Write a register as $(x,p)$ with any finite number of address bits $x$ and $p\in\mathbb Z/4$. Keep the preceding hypotheses. Allow a flip $X_i$ of each bit, a control $Z_i$ adding 2 precisely when bit $i$ is set, and $I$ adding 1. These [maps](Registers.lean#L12) act transitively. A transfer sends the all-zero origin to a point fixed by every control, hence with address zero. Commutation with flips and turns then forces a constant phase shift everywhere. The cyclic group of order four has only three subgroups. The [all-length classification](Compact.lean#L145) is therefore exact.

| Transfers | What survives in addition to the ordered addresses | Two one-bit registers | Three one-bit registers |
|---|---|---:|---:|
| Identity | Every local phase | 64 | 512 |
| Identity and $J$ | Each parity and the total phase | 32 | 128 |
| All four shifts | Total phase modulo four | 16 | 32 |

The middle row is precisely what [independent probes joined by disagreement](sources/Glue.lean#L51) see. Equality of all joint answers forces each local change in response to be constant, because each probe varies independently. The constants sum to zero, so exactly even sets of partner reversals disappear. A further identification changing a parity eliminates the first two rows. Equivalently, for the origin $o$, test just

$$[o,Io]\ \sim\ [Io,o].$$

If it holds, every equal-length comparison is exactly comparison of ordered addresses and the sum of phases. If it fails, the fully shared phase is ruled out. Allowing an independent local conjugation $p\mapsto-p$ leaves only shifts by 0 or 2, so sign sharing is then the strongest possible compression. For instance, conjugating the second entry separates the displayed pair into phase sums 3 and 1.

[Lean centralizer](Registers.lean#L98) · [Conjugation](Registers.lean#L113) · [Arbitrary parity change](Compact.lean#L185) · [Single experiment](Compact.lean#L197)

## The Third System Theorem

**Opposite phase orientations work for a pair. Repeating the same rule on all three pairs erases an individual sign.**

Keeping the difference $p-q$ hides a simultaneous advance $(1,1)$. On three slots the invisible changes therefore include

$$(1,1,0)+(1,0,1)-(0,1,1)=(2,0,0)\pmod4.$$

Cancel the two unchanged entries. A single register would agree with its own partner, violating faithfulness. Keeping $p+q$ instead hides $(1,-1)$ and preserves the total at every length.

There is a separate fixed-length check. Hold addresses fixed and start from the signed row above. A phase record is $(p,w)$ with $p$ the total and $w$ the vector of local parities whose XOR equals $p\bmod2$. Under independent turns, invisible differences form a subgroup. Exclude $(2,0)$ and impose invariance under slot transpositions for this check. An odd $p$ would double to $(2,0)$. Any nonconstant $w$ added to a transposition of itself generates a two-bit change at total zero. Permuting and adding gives the entire even subspace at total zero. No element of total 2 can coexist with it. Otherwise only constant vectors remain. For odd lengths at least three the only options are the signed and total-phase rows. At even lengths at least four there are two additional possibilities generated by $(0,\mathbf1)$ or $(2,\mathbf1)$. At length two the first coincides with total-phase agreement. Inserting a zero spectator turns the all-ones vector into a nonconstant vector, removing the exceptional choices under insertion and cancellation across lengths.

[Lean fixed-length argument](Sector.lean#L182) · [Coherence](Sector.lean#L273) · [From turns to differences](Sector.lean#L413) · [Exhaustive checks through seven slots](sectors.py)

## The Gate Budget Theorem

**A transitive signed Weyl family of $h$ operations needs at least $h$ distinct pair records. Equality is possible exactly when all permutations commuting with that family commute with each other.**

Use $m$ binary address coordinates, a sign bit and $q=2^{m+1}$ local records. Here a low phase bit, if present, counts among the $m$ coordinates. In dual coordinates the action is

$$(z,k)\longmapsto(z+a,k+b\cdot z+e).$$

Let $H$ be a transitive subgroup containing $J$, and let $L$ be its binary label space after removing signs. Its shifts cover every address. The Weyl maps commuting with $H$ are precisely the preimage of $L^{\perp_\omega}$ for $\omega((a,b),(u,v))=a\cdot v+u\cdot b$. Their number is $q^2/h$ by dimension.

This exhausts *all* commuting permutations. Each is determined by the image of the origin. That image must be fixed by the stabilizer of the origin in $H$. This stabilizer consists of $h/q$ pure controls, whose simultaneous fixed set has $q/(h/q)$ entries. The upper and lower counts agree. Since transfers must commute with one another, the two-slot formula gives $q^2/|A|\ge h$, with the stated equality criterion.

For eight letters the best pair/triple counts attained at 32, 16 and 8 operations are respectively **32/128, 16/32 and 8/8**. At the middle cost six families give a cyclic group of four transfers and six give the Klein four-group. The latter has no square root of $J$. Storage cost alone cannot decide between them. The reciprocal family from above has $h=q^2/4$ and has the cyclic group generated by its root as the entire centralizer. Thus its smallest coherent code keeps one four-step total and one ordered orbit label per slot.

![Cyclic and Klein transfers at the same storage cost](budget-plate.svg)

The [counting check](frontier_check.py#L159) requires $J$ in both $H$ and $A$. Put $d'=\dim L^{\perp_\omega}$ and $a'=\dim(A/\langle J\rangle)$. The perpendicular meets pure controls trivially by transitivity, so it is the graph of a linear map from a $d'$-dimensional shift space to the controls. Choose that space and an $a'$-dimensional subspace. On the latter the restricted pairing matrix must be symmetric for transfers to commute. Its diagonal vanishes exactly when every transfer squares to identity. Hence the number without a root is

$$ {m\brack d'}_2 {d'\brack a'}_2\,2^{m d'-a'(a'+1)/2}, $$

where the brackets count binary subspaces. Allowing a nonzero diagonal multiplies this count by $2^{a'}-1$. Exhaustive enumeration agrees for $m=2,3,4$, with 97, 8,081 and 3,074,401 choices of $(H,A)$ respectively. Of these 21, 345 and 13,425 attain equality. The odd dimension here tests the abstract binary action, independent of realization by an alternating comparison space.

[8K figure](budget-plate-8k.png) · [Exact counts](verify.log) · [Gate and record checks](gates.py)

## Backend and replay

The [compiler](compiler.py#L181) takes local maps as arrays and returns every tied optimum transfer group for a finite, transitively generated alphabet. It tries each possible image of the origin, propagates it along generator edges and rejects contradictions. The commuting self-maps are permutations since their images are nonempty invariant subsets. A maximal mutually commuting subset is closed under products and inverses by maximality. The exact clique search can take exponential time in the local group size. It never enumerates the product alphabet to compile a code.

From this directory, using Python 3.9 or newer and the standard library, the following starts from the four-name table. The numbers passed to encode index the eight witnesses in ascending mask order.

~~~python
from from_names import discover
H, code = discover(0, 1, 2)
left = code.encode([0, 1])
right = code.encode([2, 3, 4])
both = code.compose(left, right)
assert both == code.encode([0, 1, 2, 3, 4])
assert code.encode(code.representative(both)) == both
assert (code.count(1000) - 1).bit_length() == 1002
~~~

Composition concatenates base digits and multiplies the two shared indices. This is associative and needs no reconstruction. Use the same codebook for both inputs. The update method acts at one position and the conflict method returns a separating pair if that operation cannot descend. The [test suite](compiler_check.py) matches all 29 transitive signed Weyl families on eight letters and all 45 optimal choices. The 1,000-slot example needs 1,002 payload bits instead of 3,000 raw bits for known width and codebook. Decoding gives a representative of the class. The original tuple need not be recoverable.

Run **bash verify.sh** with Lean 4.36.0 and Python 3.9 or newer. From the original workspace, **bash verify.sh ..** uses live earlier modules. [Replay log](verify.log) covers 19 Lean modules including six new ones and seven Python checks. Lean checks the profile equivalence, isometries, transfers, register classification at all lengths and fixed-length sector results. The reciprocal symmetry proof, general orbit code, gate bound and counts have written proofs with computational checks. The printed Lean dependencies distinguish standard logical axioms from hypotheses in each theorem.

The package includes the earlier Lean modules and comparison sources used for replay. The linked previous report is optional workspace context. The three vector plates have standalone generators [profile](profile_plate.py), [transfer](transfer_plate.py) and [budget](budget_plate.py).

**Where the deduction stops.** Even after fixing the pair and its invariant maximal passing family, literal records, signed records and total-phase records all meet the same operational conditions. Independent disagreement probes distinguish the last two. To select total phase one must establish an actual lost parity distinction or require maximal compaction. The two-slot experiment gives a precise target for that remaining question.
