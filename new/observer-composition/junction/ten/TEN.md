# Which ten points? From a comparison closure to a physical command

[Independent Lean](Ten.lean) · [Geometry and state counts](ten.json) · [Encoded update](encoded.json) · [Physical update](route.json) · [Replay](verify.sh)

## 1. Exact identification

Take the adjacent-pair alternating coordinates of [Report 26](../../REPORT-26.md). [Claude's comparison analysis](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c6cc3c8352e15f3ea3d9bbd11095f25c86eb1ad4/deep-pass-20261222/open-questions/CONTRACTS.md#L52-L79) counts ten meanings, thirty added witnesses and four original items on the four-vertex path under its K4 obligation. Its [root count](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c6cc3c8352e15f3ea3d9bbd11095f25c86eb1ad4/deep-pass-20261222/open-questions/CONTRACTS.md#L16) uses $A_4$ in the root-system sense. Here is an explicit isometry verifying the identification.

Map $1,3,5,8$ in that order to the successive edges $01,12,23,34$, each represented by its two endpoint bits in five coordinates. These are bases of the four-dimensional source and the even subsets of five points respectively. Their Gram matrices for [F8](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md) and dot product are the same path matrix, so the linear map preserves comparison. On even subsets a turn by edge $ij$ interchanges bits $i,j$. Two positive edges produce the third side of their triangle. All and only the ten edges of $K_5$ result, the positive $A_4$ roots modulo two. The **comparison graph** is the line graph of $K_5$. Each value has six neighbors and three unordered producers, one per third vertex.

| Generation by hits | Profile labels |
|---|---|
| Installed path | 1, 3, 5, 8 |
| First enlargement | 2, 6, 13 |
| Second enlargement | 7, 14, 15 |

The thirty pairs each produce one witness **if** the K4 contract issues each pair once. This recovers shares $4/34$ at each installed value and $3/34$ at the other six, or $1/10$ each when counting witnesses alone. Neither weight follows from the graph without the counting convention. The three fixed names 3, 5 and 8 alone generate six edges. They take a recipient initially at 1 through a four-element orbit $\{1,2,7,15\}$. Allowing both rail values 1,2 as actors gives the ten. Allowing unconditional sums instead generates all sixteen vector values, including zero. The auxiliary alternating group in Report 26 §6 acts on a four-edge star. Its group order and the root count here describe different objects.

The [native control](Ten.obl) builds the six new values with turns. It checks all 100 ordered updates and reversals through the four independent probes. In [the rejected control](NoPort.obl), the generated profile 2 has exactly the right edge interpretation but cannot be a line endpoint. The [checker](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/checker.rs#L551-L563) forbids that cast, as in [Claude's final note](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c6cc3c8352e15f3ea3d9bbd11095f25c86eb1ad4/deep-pass-20261222/open-questions/CONTRACTS.md#L114). Joining actual [Origin lines](../../collapse/peer/origin/REPORT-23.md) still needs declared ports.

## 2. How a silent restriction changes seven bytes

Keep [Blueprint's word and undo contract](../../collapse/peer/scan/PROOF.md) through ten calls. Count words admitting at least one fully hitting trajectory. The controller's alphabet and the command data alphabet are distinct. In particular actor 4 lies outside the ten even though the controller can process its six-bit encoding. The collision $[1,4],[4,1]$ uses 4. For an entirely internal example use $[1,8],[8,1]$. Each pair commutes and has a common nonempty domain since the two rows are independent and mutually silent. Exact pop distinguishes their orders.

| Allowed actors | Possible initial targets | Effective prefixes including empty | Bits |
|---|---|---:|---:|
| Ten | Ten | 702,118,391 | 30 |
| Ten | All 63 nonzero rank-six vectors | 707,398,631 | 30 |
| All 15 nonzero rank-four vectors | All 15 | 18,260,843,521 | 35 |
| All 63 | All 63 | 70,964,974,101,017,809 | 56 |

For the first three rows [the independent calculation](audit.py) starts with target set $Y$ and weight one. For each proposed actor send the entire current weight to $\{y+a:y\in Y,\ B(y,a)=1\}$ if nonempty. Add weights at equal destination sets. Each word follows exactly one such path regardless of the number of successful targets. Induction proves the counts. Pop to the first different actor or empty status proves the lower bound. Preorder enumeration gives the upper bound for a free table. These are information minima. Only the last row uses Blueprint's actual codec. The two ten-actor counts are cross-checked independently by swapping endpoint bits in even subsets. The high plane is silent and zero projection cannot start a nonempty word.

The first two rows agree through depth three. At depth four $[1,2,5,8]$ leaves exactly low profile 4, of weight four in the even-subset model. It cannot be reached from weight two by swaps. Also $[1,2]$ and $[1,8]$ have equal span rank but respectively nine and ten legal next choices among the ten. A rank-only recurrence cannot be ported unchanged to this menu.

## 3. Two physical meanings of a command

The following two programs both implement the total $T_a(y)$, including identity on misses and actor zero. They leave the actor intact. Blueprint legality, an actual-target hit flag and return of a removed history entry are separate operations. In particular an existentially feasible prefix does not guarantee a hit on an independently installed target.

**Encoded target.** Supply six actor and six writable target bits, each stored as one rank-four profile on rails 1 and 2. Supply one clean zero rail and the original three fixed actors. Compute $b=B(a,y)$ by six AND-controlled flips into that clean bit. Toggle each $y_i$ by $b a_i$. Undo the first six gates on the updated values. Alternation ensures $B(a,y+ba)=b$ so the clean bit returns to zero. An incorrectly initialized scratch bit changes the update, for example it moves a silent nonzero actor's target. Using the 23-turn word of [Report 26 §6](../../REPORT-26.md) gives **414 turns**, with no copies. The [implementation](encoded.py) checks all 4,096 pairs and the literal reverse. [Native controls](Encoded.obl) exercise a hit, a miss, reversal, all rail values and the scratch return.

**Physical rank-six target.** Instead install a single full six-coordinate target. The six command inputs are immutable profiles 1 or 2 embedded in the same rank-six space. Each issued letter applies one of those profiles or a fixed actor to that target. No additional recipient is allowed. **Exactly three further fixed actor names beyond 3,5,8 are necessary and sufficient for universal delivery.**

For necessity the original palette fixes the upper plane pointwise. Even $T_4(8)=12$ is outside its capabilities because the ten are invariant. With at most two extra names the effective generators come from at most six vectors, since $T_2=T_3 T_1 T_3$. If they do not span, some required displacement lies outside their span. If they form a basis, take the quadratic refinement $Q$ of $B$ with $Q=1$ on this basis. In basis coordinates it is the sum of the bits plus $\sum_{i<j}B(e_i,e_j)x_i x_j$. Every available turn preserves $Q$. A nonzero vector with $Q=0$ exists, for example the sum of two mutually silent basis elements, or the sum of three if all pairs hit. A turn about this vector changes $Q$ on a hitting target. As a cross-check all 768 unordered full-rank extensions by two names close to sizes 13, 21 and 36 with multiplicities 3, 105 and 660.

### Synthesis attaining the extra-name minimum

Add 16, 17 and 32. [The compiler](route.py) uses four elementary facts. Words below are in execution order. Inverses reverse their letters.

1. A live bit $x$ selects the fixed three-cycle $C=5,2$ by the word $x,5,x,5$, identity at 1 and $C$ at 2. To select a negative literal replace each occurrence of $x$ by $3,x,3$. To conjoin two selectors $U,V$, take the commutator of $U$ and the conjugate of $V$ by $3,8,5$, then conjugate the whole by 3. Failure on either input makes the commutator identity. With both true this gives $C$. [Lean](Ten.lean) checks the identity on the low four bits and every letter fixes the high bits.
2. On any conjunction containing a positive literal, the corresponding control supplies 2 whenever the conjunction holds. Breadth-first traversal from $(5,2)$ using the six constants and that 2 reaches **all 2,016 ordered hitting pairs** at distances through 20. The finite certificate is regenerated by `pair_orbits`. To select $T_p T_q$ in program order for any such pair, issue the inverse transport, then the selector, then the transport. Even on failed tests, when the transport itself might change, its two uses cancel. The conjugation law follows from preservation of $B$.
3. For any required nonzero $p$, extend it to a three-dimensional totally isotropic space. The search in `pairs` finds two more vectors by independence and orthogonality. The product of turns at its seven nonzero elements is identity. They commute and the sum of all seven outer products vanishes since each diagonal bit occurs four times and each off-diagonal pair twice. Thus the other six give $T_p$. Group them into three pairs. Replace each silent pair $l,r$ by $l,k,k,r$ with $k$ hitting both, possible by independence. Step 2 now provides a conditional $T_p$.
4. For each possible lowest active bit $j$ use that test to select $T_{e_j}$. Conjugate by a frame sending $e_j$ to $a$ on this test. Write $b$ for its paired unit. For each higher bit $i$ in increasing order, condition on that bit. If $e_i=b$, apply $T_b$. Otherwise apply $T_b T_{e_i} T_{b+e_i}$. On a vector $z$ the latter adds $B(b,z)e_i+B(e_i,z)b$. On the moving pivot the first coefficient stays one. The second contributes precisely the earlier partner's bit if present. Cancel each such unwanted term by $T_b$ conditioned on the two bits of that higher plane. The resulting frame has the stipulated image. Each pivot block uses inverse frame, selected turn, frame. All inactive pivots cancel, including all six on command zero.

The schedule is a compositional expression in the six input rails. The generation search handles pairs of geometric vectors, with no runtime table addressed by the command. [The live route](route.json) and its reverse pass all 4,096 actor and target pairs in bit-parallel simulation. The [native test](native.py) binds the actual rails for actor 4 and runs the full expansion $8\to12\to8$. The same comparison table installs both alternatives. Only input bindings and the explicit forward or reverse order vary.

| Resource per invocation | Encoded target | Physical target |
|---|---:|---:|
| Six command bits delivered | 6 rank-four slots | 6 rank-six slots |
| Initial target delivered | 6 rank-four slots | 1 rank-six slot |
| Clean scratch | 1 rank-four slot, restored | 0 |
| Fixed actors provided | 3 rank-four names | 6 rank-six names |
| Active recipient values across all inputs | Peak 4 | 64 at every stage |
| Command rail uses | 72 | 3,628 |
| Other live actor uses | 48 target and 24 scratch | 0 |
| Fixed actor uses | 270 | 15,346 |
| Addressed target writes including holds | 414 | 18,974 |
| Schedule choice | Forward or reverse supplied | Forward or reverse supplied |

Per-call read counts describe the two concrete words, with static point-to-point addressing at every issued turn. The routing lists themselves are supplied as part of the program. Reverse uses the same number of turns and needs the same command. A source producing the six input bits, intermediate transfers to these actual slots and an instruction sequencer require interfaces of their own. The figures grant no free copies or fresh rail values. The direct coordinate reservations for the live slots are $13\cdot4$ and $7\cdot6$, respectively, excluding fixed actors and test instrumentation. The encoded example's inspection ports and alternative input fixtures are outside the routing list. The rank-six target ranges over all 64 values at each stage because every prefix for a fixed input command is a permutation. The case of an already formed and routed raw actor is still simpler, one literal turn suffices. The minimality proof concerns the fixed names under the specified one-recipient interface, with no optimality claim on word lengths.

### Verification boundaries

With `B` the pinned executable run `bash verify.sh` here. [Lean](Ten.lean) proves the exact ten-element closure, quadratic obstruction step, cycle selector identities and the cancellation bit. The rank-six frame, induction and state counts have written proofs and finite checks. The negative `NoPort.obl` file is expected to fail during checking. The other two native controls carry 20 individually reversible verdicts. To inspect a full actuator program use `python3 -B native.py 4 8` or `python3 -B native.py 4 12 undo`.
