# Two unknowns in one interrogation

[Policy](policy.json) · [All rank-four traces](traces.json) · [Actual F18 circuit](eleven.py) · [Bills](eleven.json) · [First-role proof](Split.lean) · [Joint cost proof](Price.lean) · [Replay](verify.sh)

## The observation contract

The specimen is a pair of an unknown nondegenerate alternating form $B$ and a plus quadratic refinement $Q$ in disclosed binary coordinates. The available questions are $B(u,v)$ and authenticated $Q(z)$ in one fixed chart, with arbitrary nonzero addresses and both answers visible. Each asks one bit at unit cost. Refusal outside the stated interface conveys no answer. These algebraic probes preserve the specimen. A moving reference would have to transport every acquired label consistently. No negative event is inferred from silence. A label proves its own present value only.

Consider two delivery rules.

* **Joint signed evidence** consists of the actual labelled replies. Even if all negative polar replies are withheld, authenticated role probes alone can attain the signed upper bound below.
* **Separate positive delivery** requires actual positive polar calls certifying the polar law on their own. The delivered signed role calls then finish the chart. Calling $Q$ on three names can imply a positive polar equation. It does not count as having performed the demanded positive polar interrogation.

For a deterministic question tree the rivals giving the same answers to the queries along a path are exactly the worlds following it. Induct on the next command. Thus the entire signed equation list certifies the identified world without using label choice as a separate signal. When a sublist is emitted, intersect only the equations actually delivered. Revealing the controller's choice of sublist as information would change the test.

| Rank | Worlds | Standalone bits | Signed fixed | Signed adaptive | Separate positive fixed | Separate positive adaptive |
|---|---:|---:|---:|---:|---:|---:|
| 4 | 280 | 9 | 10 | 9 | 16 | **11** |
| 6 | 499,968 | 19 | 21 | **20** | at least 31 | [24 to 28](../mixed/README.md) |

In the separate fixed contract, add the exact polar-bank cost from [30](../../REPORT-30.md) to $n$ axis roles. Indeed every chart over each one law must still separate by its fixed role answers alone. A fixed polar bank must itself work on every law. This proves additivity for that particular contract.

## Signed learning

Write $n=2t$, $N=\binom n2$, $M=N+n$, $s=2^t$. Each of the $L$ admissible polar laws has $C=(2^n+s)/2$ plus charts. This follows by writing all charts as $Q+B(d,-)$, whose Gauss sign is positive precisely for $Q(d)=0$. Consequently $C>2^{n-1}$. Also each nonzero $z$ has exactly $F=(2^n+2s)/4$ fresh labels across the charts of each law. Count the pairs (fresh nonzero vector, plus chart). Every chart contributes $C-1$ vectors. The symplectic group is transitive on nonzero vectors by extending a vector and a partner to a symplectic basis. Hence $F=C(C-1)/(2^n-1)$.

**First-role obstruction.** For any exact adaptive tree of height $d$ one has

$$2^d\ge 2FL.$$

Before the first role probe all remaining polar laws still carry entire chart fibres. At an ordinary polar question follow the larger set of laws. If there have been $k$ such splits, at least $L/2^k$ laws remain. A role question is compulsory because every law still has several charts. Its fresh answer retains at least $FL/2^k$ actual worlds. The remaining $d-k-1$ bits must separate all of them. [Lean](Split.lean) proves the bound by induction on the whole tree under explicit per-law fibre hypotheses. Even all distinct first-role choices on different branches are allowed.

In rank six, $2FL=555520>2^{19}$. The 19-bit register therefore cannot be acquired in 19 scalar calls. At rank four the analogous lower bound is 336, above $2^8$.

**Matching calls.** Obtain $Q(e_i)$ on all axes, then use [30 §3](../../REPORT-30.md#3--signed-learning) to obtain $N-1$ polar entries. One can use $Q(e_i+e_j)$ instead of each polar probe since the axis labels are already held. The odd principal restriction has a one-dimensional radical, and its nonzero vector must pair to one against the last axis. This recovers the single omitted entry. In total $M-1$ calls suffice, achieving both minima above, even with only role tests if those addresses are actually available. [Independent audit](audit.py) evaluates every promised specimen at both ranks. At $n\ge8$ the general lower and upper bounds here can differ by one. No extrapolation of the first-role obstruction through that gap is used.

**Fixed lists.** For all $n\ge4$ the exact number is $M$. Fixed probe answers are linear in the $M$ polynomial coefficients. Every alternating difference occurs between two nondegenerate polar laws by [30 §3](../../REPORT-30.md#3--signed-learning). For each such pair the two chart sets project to more than half of the axis-label cube apiece. Translating either set by any proposed label difference leaves an intersection. This is the overlap step in [Lean](Split.lean). Thus every nonzero coefficient difference is a real collision witness if the observation matrix has a kernel. Axes and axis sums attain full rank. Rank two has only one polar law and three plus charts, so both fixed and adaptive cost two.

## Separate positive law evidence in rank four

**Exact lower bound.** Give the controller every positive polar call free. Charge each role reply and each polar miss one. Temporarily drop the positive certificate requirement and demand only identification of the actual joint world. On a set $U$ of live possibilities, let $v(U)$ be this relaxed minimax cost. Singletons and empty sets cost zero. For each genuine split into $U_0,U_1$, minimize

$$\max\{1+v(U_0),\quad [\text{role}]+v(U_1)\}.$$

Here $[\text{role}]$ is 1 for a role query and 0 for a polar query. A nonsplitting call can be deleted in this relaxation. Induction on population size proves the recurrence, including the free positive child. In [Price.lean](Price.lean), any lower potential satisfying the corresponding inequalities for all questions yields one actual branch attaining its price. Adding any lower bound on the count of positive polar replies on every branch is valid on that same input.

[policy.py](policy.py) tests term-by-term feasibility with a remaining budget. It uses all 15 point tests and all 35 distinct nonzero wedge rows on the 280 pairs. Membership is computed by the direct quadratic polynomial, retaining exactly forms of weight six, equivalently Gauss sum four. All nonzero role probes are equivalent for the first step under a common invertible change of coordinates, and all independent polar pairs are equivalent too. At a budget of six, after either possible first miss the remaining problem fails at five. The two live populations have sizes 168 and 120 respectively. Pruning a fixed-law fibre larger than the available binary capacity is valid since polar calls cannot split that fibre.

[lower.cpp](lower.cpp) independently recomputes a lower potential over every first question, without symmetry reduction. A single-law node may optimistically use any binary split. Values can be capped at seven and a query can be skipped when its first child already costs the current minimum. Recursing with smaller local caps preserves the truncated minimum. It still proves seven. The count of seven is a finite computation. The deduction from a lower potential is the separate Lean result. Every lawful delivery additionally needs at least four actual successes by the [all-rank certificate theorem](../../receipt/parity/Star.lean). Hence cost is at least **eleven**.

**Attainment.** During synthesis a live set and the accumulated positive rows must leave a completion to a four-row certificate for every represented law. Enumerating all four-element subsets gives 90 such certificates per law. Try a genuine split whose two successors are feasible, adding a row only on a polar hit. On a singleton, request any remaining members of a compatible certificate. The emitted [683-record program](policy.json) is independently sufficient evidence of the upper bound. Each row is an unsigned pair of four-bit labels and two successors. Start at index 0. A zero second label denotes a role query. Use successor 0 or 1 according to the actual answer. Index −1 ends the run and −2 is a promise breach. A packed external version would require 10-bit addresses and $683\cdot28=19124$ program bits. The circuit below compiles the decisions away.

The [independent checker](audit.py) reconstructs all laws and charts by binary column independence and integer Hadamard transforms. It verifies every record reachable, every branch ending in 6 to 11 calls, exactly four polar successes per branch, uniqueness from those four polar equations alone, and uniqueness of the chart from the role equations at that law. [Traces](traces.json) are tuples of the lexicographic polar mask, axis-charge mask and a sequence of (program index, first name, second name, reply). The true masks are analytical indices for checking. Neither is an input to the policy.

## A fixed turn schedule with eleven physical contacts

[eleven.py](eleven.py) compiles that positive program into one ordered sequence of 82,116 F18 turns, with no branching in the issuer. It connects the answers to the [same joint code](../code/pair.py). This experiment requires an authenticated bank for exactly six possible role addresses, 1, 2, 4, 8, 10 and 12. Role labels on non-axes 10 and 12 are additional supplied interfaces. The sharp 11 applies to this bank as well as the unrestricted bank, since the stronger lower bound allowed all fifteen roles.

Take the orthogonal sum of the rank-four rail space, unknown polar space and a separate seven-address space containing a referee and six role recipients, with seven dual coordinates. Couple the referee to each role recipient by that address's actual $Q$ value. The attached identity pairing to the duals makes the full space nonsingular and supplies a complete inspection panel. The controller may use only its mixed hooks and the declared interactions. This is an explicit transducer assumption. Nothing in polar turns alone calibrates these couplings. In the native fixture the 22 basis names and comparison matrix are supplied by the experiment. Their hidden entries only enter the controller through the 11 contact slots. Creating the 36 immutable hooks and marker uses 71 linear profile additions and one turn. Reserve and charge the 22 installed basis names separately from the 710 scheduled slots. The latter include the 36 hooks, five rail constants, two buses, 559 branch rails including the root, 99 labelled receipts and nine output rails. Reusing a supplied constant address can reduce the conservative physical allocation.

At each fixed stage precisely one prefix rail is on. Use the [switch](../route/switch.py) once per bus with all the prefix selectors. After reading, compute both child selectors where both replies are possible. Use a clean product for the hit and two controlled additions for the miss. Where only one reply is possible reuse the parent's selector. A charged normalization leaves the right bus at the profile indexed by $v+B(u,v)u$ or its analogue in the role plane. The child selectors run the correct release switch for that value. Reverse the left route as well. Once a branch has stopped, its subsequent requests are padded by the pair of zero profiles, using the same physical contact and no further hidden inquiry. Thus even the shorter paths pay for the full static schedule.

A terminal selector emits the nine-bit code using controlled additions. Reverse all selector computations with the retained replies, leaving both buses and every branch rail blank. This induction applies to every simultaneous input. No runtime table lookups, external flags, fresh operand copies or model-dependent activation are needed during this ordered word. The order and initial enactment still have to be provided. The 99-bit evidence bank retains all eleven (address, answer) records, including zero padding. Hand it off or explicitly retain it. The operator's 9-bit data count excludes this delivered transcript.

| Issued action | Turns |
|---|---:|
| Branch computation and clearance | 11,440 + 11,440 |
| Writing both receipt labels | 24,724 |
| Routing both operands and releasing them | 8,176 + 9,292 |
| Contacts and readout with normalization | 11 + 121 |
| Installing the code | 16,912 |
| Total excluding setup | 82,116 |

A direct array of actor and recipient slot addresses takes $82116\cdot20=1642320$ bits and a 17-bit position field including halt. [All-world replay](eleven.json) gives an exact simultaneous peak of 16 values including every transient recipient, 46,148 to 54,670 effective turns and 27,446 to 35,968 silent ones. These are measured costs for this design. Only its eleven-call count is proved optimal. The original evaluator separately runs the rank-four standard law with zero axis charges and the polar mask 12 with axis mask 1. It inspects 14,740 final pairings in each run for verification outside the controller. Export the first native graph with `python3 -B eleven.py /tmp/Positive.obl`. All checks run through `bash verify.sh` with the same evaluator in `B` as the parent replay.

## A lower bound for the stronger delivery rule at rank six

The [bitset calculation](parity.py) builds the entire truth table on 21 coefficients using point weights. A six-variable quadratic polynomial has the required nondegenerate plus chart precisely at weight 28. Indeed summing the square of its Gauss sum by translations gives zero or $64$ times the radical size. A Gauss sum of 8 forces trivial radical and positive sign. The inverse subset transform finds degree 9, with all 60 leading terms restricted to polar coefficients. Applying the transform a second time checks the full truth table.

Take a miss on each polar probe whenever possible and otherwise take its forced hit. At role calls follow any feasible answer. Along this path all hits are already implied by previous misses and role replies. Thus misses and roles alone must isolate a joint world at termination. Each answer is one affine equation in the polynomial coefficients. Multiplying the prior indicator by fewer than 12 affine agreement factors leaves degree below 21, hence an even total weight and no singleton. So at least 12 charged calls and independently 12 actual positive polar calls are needed on that same path. This proves a lower bound of **24**. Equality on this path requires all six axis variables to occur in the top-degree product. More precisely the role addresses must span the whole six-space. Otherwise a linear coordinate change among the six axis variables leaves one missing from all filters while the degree-nine part of the prior still contains none. The bound does not prove 24 attainable.
