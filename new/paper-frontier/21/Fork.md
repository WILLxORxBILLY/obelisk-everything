# An unrestricted obstruction at dimension twelve

## Result

**$B(12)\ge145$.** For the [Sparse A graph](https://github.com/WILLxORxBILLY/obelisk-everything/blob/12dec8f5f412e8f03e6301b002edca362b537cf0/new/paper-frontier/20/trees.txt#L3) every word producing the missing trace direction costs at least 145. There is a witness of length 169. Moreover its rotations already span all 55 live quadratic signs. This puts this roster's price in $[145,169]$ for any nonzero image guard. By the [previous sparse theorem](../20/Twelve.md#the-sparse-upper-certificate), the maximum over connected eleven-actor rosters fitting twelve dimensions with at most fifteen edges lies in the same interval. The general twelve-dimensional upper problem remains open. The older lower bound was 75 by embedding.

The comparison rows in decimal are
$$
 (288,576,1152,768,512,1025,2,1028,9,26,164).
$$
Rank is ten, radical generator $r=1181$, ambient bill twelve. Write $q$ for the upper triangle quadratic and $Q=q+$ weight parity. Both take value one on $r$. The mask at the end of a word on arbitrary initial guard $y$ is $Xy$. By the [trace identities](../17/Growth.md), any grade loop on the nonzero image has $X=0$ or $rr^t$, with trace and length parity both one precisely in the latter case.

[Direct traversal](audit21.py) verifies that the nonzero image is one orbit. The eleven probe masks $Y$ in the [panel](rotations.json) are live and $\sum_{y\in Y} yy^t=\Gamma$, so XOR on them computes trace. The witness gives $X=rr^t$ on all 2,048 guards. Thus some generating word must have this residual. Such words are closed under rotation by centrality of the residual under $X*Z=X+Z+Z\Gamma X$. Rewriting a word below need only preserve its residual. There is no assumption that the individual signs survive each rewrite.

## A four-column distance

Require one word to give the right masks just on unit inputs $e_2,e_7,e_{10},e_5$. Call these four actors active for this test. Their individual target masks are $r,r,r,0$. The shortest length for these four columns together, even allowing either parity and dropping all other tests, is **126**.

Here is the [exact search](four.cpp). Keep the first mask in full. Subtract its column from each other off-image column. By linearity the new three guards are $132,1028,32$, all live. Their masks need only be stored modulo $r$, reducing the state to 41 bits. Indeed adding $r$ does not change subsequent hits. For a live guard $\Gamma v$, the current $v+x$ undergoes simple transvections and preserves $Q$. Since adding $r$ toggles $Q$, only one representative is possible. Thus the projected zero target for a live column forces the full zero. [Lean](Projection.lean) checks the Boolean call law under addition, representative changes and translation.

The generators are involutions. Translation of the first mask by $r$ is a commuting involution exchanging source and target. Generate one breadth-first ball $B_j$ around zero. An intersection with its translate first at radius $j$ gives distance $2j$ or $2j-1$. The latter holds exactly when the radius $j-1$ shell intersects the translated ball at radius $j$. All keys are stored exactly. On the last layer the search tests this second condition explicitly. Self-loops may be omitted for ordinary distance.

The [layer log](gate.txt) first meets at radius 63 after 248,659,809 states, with no odd shortcut. Replacing the last input by $e_6$ gives [119](four.txt) at radius 60 after 247,180,747 states. A [parity-aware three-column search](cube.cpp) with the first three guards costs [113](cube1024.txt). Its state includes the parity bit and the effect of a call missing on every column. These calculations concern simultaneous input columns of one algebraic identity. Some inputs are outside the live orbit.

## The silent interval theorem

Take a shortest word with $X=rr^t$ and minimize its vector of occurrence counts lexicographically in the order
$$
 9,\ 3,\ 8,\ 0,\ 5,\ 10.
$$
We prove that after commutations and a rotation it starts with **at least sixteen inactive calls**. Every call there misses on all four test inputs. The rest still has to solve the entire four-column problem. Thus the original price is at least $126+16=142$, hence at least **143** by odd parity.

The graph is a fork at actor 9. On the left are 4 and the arm $1,6$. On the right is the chain $3,8,0,5,10$, ending in a triangle on $10,2,7$. Only $5,10,2,7$ are active. There are at least ten visits to 9. To verify this auxiliary count, charge only actor 9 on guard 4, starting at mask zero. [The program](audit21.py) assigns shortest distances by nonnegative relaxation and independently checks every directed edge inequality. The target $1181$ has potential ten above the start. The program also checks that omitting any one actor makes this target inaccessible. [Lean](Law.lean) checks closure of the 20-mask set omitting actor 6, which is sufficient for the required extra left occurrence.

In any cyclic gap between successive occurrences of one listed actor, there is at most one occurrence of its successor in the list. Start with actor 10. Between two tens in a gap of 5, the only relevant letters are 2 and 7. Separate them by commutation from all the other intervening letters, which also commute with 10. Reduce the two-letter word by cancellations and the braid to length at most three. Write $a=10$ and $b,c$ for 2 and 7 in either order. Then
$$
 aa=1,\qquad aba=bab,\qquad abca=cabc,\qquad abcba=bcb
$$
as mask operations. The [triangle check](Fork.lean) evaluates all eight guard triples, including the three hit parities so that the external action is determined. Each replacement shortens or reduces the ten count. Working back along the chain, two copies of a successor in a gap can now be separated by at most one relevant next letter. Commutation then gives cancellation or a braid reducing the successor count. Earlier counts are unchanged. These contradictions prove the gap rule. In the backward induction use consecutive copies of the successor inside the gap.

## Gathering a whole block

Every gap between nines contains a 1 or 4. Otherwise the only possible neighbor of 9 inside is a single 3, and cancellation or a braid reduces length or the nine count. Actor 6 occurs somewhere, so at least one gap contains **two** left letters including that 6.

Take $p=4$ consecutive nines with that gap internal. Include all left letters of the $p-1$ interior gaps and the two adjacent gaps. There are at least $p+2$ such letters. They can be gathered against the nines since they commute with every right letter. The selected gaps are distinct even if $p$ grows to eight.

Include the $x$ threes strictly between the first and last selected nine. Include the $y$ eights strictly between the first and last of those threes, then the $z$ zeros strictly between the first and last of those eights. For fewer than two occurrences take the next interior empty. By the gap rule
$$
 x\le p-1,\quad y\le\max(0,x-1),\quad z\le\max(0,y-1).
$$
At $p=4$, $z\le1$. If $z=0$, extend the run of nines at one end until $z=1$ or $p=8$. Adding one nine adds at most one three, then at most one eight and one zero by the same gap rule, so $z$ cannot skip one. The selected positions stay inside a single unwrapped interval since there are at least ten nines.

Here is a precise contiguity check. Restore the letters level by level, starting with nines and the three left actors. The chosen letters form one interval in this projection. When reinstating threes, the threes preceding the first chosen nine or following the last can be slid across the outer left letters, while those between the nines stay inside. When reinstating eights their only obstruction among already restored letters is a three. Slide those outside the chosen threes off the corresponding end. If no three was selected, all eights within the interval can go out either end. Repeat for zeros. With at most one selected zero, every five can likewise be pushed out. Finally no selected letter touches $10,2,7$. Restoring those cannot break contiguity. This constructs a cyclic factor by legal swaps. It also explains why two zeros would require a new argument.

If $z=1$, then $y\ge2$ and $x\ge3$. The block has size at least $p+(p+2)+3+2+1\ge16$. At $p=8$ even the fork and left letters supply eighteen. The [Lean arithmetic](Fork.lean) checks both alternatives. This argument covers unrestricted words. It requires no pairing, tree, period, or pass decomposition.

[A constructive check](gather.py) normalizes the 169-letter example by strict descent, validates every resulting residual and gives the [actual gathered factor](gather.json). The four selected nines contain three threes, two eights and one zero at the successive levels. The five left gaps contribute nine more calls. The program checks every dependent pair before rotating the 19-call block to the start. All four guards miss throughout.

## Rigidity at 143

Suppose a shortest word costs at most 143. Then **every silent factor has length at most 17**. Start the same selection with any five consecutive nines, with no requirement on the location of 6. If $z=0$ grow it as before. Upon reaching $z=1$ at $p\ge6$ we get at least $6+7+6=19$ calls. Upon reaching eight nines with no zero, the base count is seventeen. Either a three adds one or a missing three forces an extra left call. Indeed in a gap without a three a single left letter would allow a cancellation or the braid reducing the nine count.

Thus $z\ge1$ already at five. If $z=1$ and $x=4$, we have at least $5+6+4+2+1=18$. If $x<4$ there is an extra left call in the interior and we have at least $5+7+3+2+1=18$. Both are impossible. Hence every run of five nines has $x=4,y=3,z=2$. The two zeros must have an intervening five, or the entire block can again be gathered with no active letter. There is at most one such five by normalization.

Sliding by one nine shows that each successive pair along $9,3,8,0,5$ alternates perfectly on the circle. Every gap on one level contains exactly one letter of the next, by the maximal counts just proved and the gap rule. In particular they all have the same count $m$. The four-nine construction now always has $3+2+1$ chain letters. The five neighboring left groups therefore have total length at most seven. Each has length one to three. [Lean](Fork.lean) checks the integer alternatives.

Up to commutations and cyclic start the whole word has $m$ successive rounds
$$
 L_j\quad 9\quad 3\quad 8\quad 0\quad 5\quad T_j,
$$
where $L_j$ uses $1,4,6$ and $T_j$ uses $2,7,10$. To see this, project away the right triangle, then remove the chain from the right end one actor at a time. Group the left gaps against their following nines. Lift this rearrangement, inserting each next chain actor just after its unique preceding neighbor, then each triangle group after its five. This is legal because each removed group attaches to a single actor in the shorter word. When lifting a swap in that word, the removed letters commute with at least one of its participants, so can be moved out of the way. Rotations lift by cutting at the corresponding gap. Each round costs at least six, so $10\le m\le23$.

## Excluding the rigid schedule

[The finite program](sweep.cpp) tests an enlarged class of these rounds. It drops correlations across gaps. Allow all left words of length one to three without immediate repetitions and with at least one 1 or 4. For the triangle, four steps of shortest-path relaxation suffice. Its unit operations are three transpositions sharing a center on four tokens. For an explicit faithful mask model put the three current guards equal to differences between a central bit and three leaf bits. A call swaps the center with the requested leaf. Its hit is exactly the change at that leaf, so the final permutation determines all three mask changes, including the effect on external guards. Every permutation of four tokens takes at most four star swaps. A cycle containing the center costs its length minus one and a nontrivial cycle avoiding it costs its length plus one. Check the possible partitions of four.

The initial guards tested together are $4,128,1024,32,1$. The target on each is $r$ times its pairing with $r$. First tabulate minimum remaining round costs for each pair consisting of the first guard and one other. Run backwards from its target. For $j$ rounds left, $T[j]$ permits a triangle followed by $j-1$ rounds. $D[j]$ additionally reverses the five fixed calls and the allowed left group. These pairwise minima are lower bounds used only to prune. At a common five-column state of spent cost $b$ discard it if any corresponding continuation price exceeds $143-b$. This is safe even inside a triangle, since a remaining suffix of that group is itself a triangle word. Keep the cheapest visit at each fixed stage. Intermediate triangle relaxations retain the option to stop as well as every one-step extension. All maps compare full keys. The five masks occupy 55 bits.

The [log](sweep.txt) starts with the four arrays of pair minima at zero, using 200 for saturation. For each $m$ it then gives the surviving frontier sizes after full rounds and, beyond the vertical bar, the final price or zero for absence. Every last entry is zero. The largest full-round frontier is 2,864,748 states in the nineteen-round case. Thus 143 is impossible. Odd parity proves **the lower bound 145**. A [positive control](positive.txt) sets the target by independent scalar execution of a ten-round word of length 80 and requires a solution at no greater cost.

## Cross-checks and limits

The [raw-coordinate audit](evidence.txt) recomputes the balls through radius 22 without quotient coordinates, on the two four-input sets and a five-input extension. The [fifth column test](packed.cpp) adds actor 0 to the stronger four-column set. It reached [561,612,521 folded states through depth 55](five.txt) without a meeting. This truncation is weaker than the four-column result. It proves no optimum. The fifth test is deliberately capped for replay.

In that test identify each state with its target translate using the high bit of the first mask as side. Retain the side and arrival depth. An opposite-side visit gives the sum of depths. Before that first meeting, folding has lost no states. The 50-bit key is mixed by invertible right XOR shifts and odd multiplication modulo $2^{50}$. The address, probe number and upper tag determine it uniquely, with a separate full-key overflow table. No fingerprint equality is accepted as a match.

The four-column result uses full-key linear probing independently of the folded implementation. Extending only the number of input columns can increase the state space much faster than it improves the lower bound. In the successful argument it is the silent interval that adds sixteen compulsory calls to an exact projected distance.

## What the witness actually buys

For the 169-call witness there are **163 distinct full live sign functions**, and their span has dimension 55. [Direct evaluation](audit21.py) on all 1,023 nonzero live guards agrees with [polarization](rotate.py) on a basis and its pair sums. Quadratic signs on ten variables without constant term have dimension at most 55, proving completeness. The unrotated word is negative on 384 live guards. This differs from the [111-call path witness](../20/Rotations.md), which has smaller rotation span.

On the eleven probes the same witness gives 106 distinct readings. Offsets $0,4,157,159$ give codes $12,8,4,0,6,14,2,5,1,11,10$ with the first reading least significant. Four binary readings are minimal even adaptively. [Native OBL](Spin.obl) executes the 44 specialized signed products, checks the four readings by force, derives eleven singleton classifiers and refutes recovery of each reading from the other three. A [host search](emit.py) selects offsets and specializes the hit paths. No permission to observe the signs or schedule repeated physical contacts follows from this calculation.
