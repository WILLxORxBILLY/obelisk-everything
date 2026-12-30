# One word, one switch or one hidden routing?

[Report](README.md) · [Native run](native.log) · [Independent evaluation](independent.log) · [Exact data](native.json) · [Source](words.py)

**On the actual H=1 repair, varying a hidden routing while preserving the one-step channel gives six operational types. Their one-preparation likelihoods have rank three. Reuse over two preparations raises it to six. The last distinction needs exactly ten returned signs, even with arbitrary adaptive interleaving.** This calculation uses the actual paired words and three public leaves. It assumes the specified controller access and named repair of [report 20](../carrier/Native.md).

## Same first step, different next experiment

Retain the old three parities on all 4,096 active words and all 286 flats. Each old active name has 256 words of each sign. Pair index $j$ and sign bit $n$ give old name $286+\lfloor j/256\rfloor$, rank $2(j\bmod256)+n$, sign $(-1)^n$. As in report 20, the turns on $c_0,c_1,c_2,z_8$ flip $n$ and XOR $j$ with $0,64,128,1024$ respectively. A flat holds. All 36 passive hit readings agree across these words, so those readings cannot stand in for a tested sign. The 36 counters and the active word addresses are different sets.

Use the [original H=1 assignment](../signed/atlas/partition1.csv) or [H=13 assignment](../signed/atlas/partition13.csv), with $M=150528H$ integer mass. Let $C$ denote the repaired bin. Keep exactly the counted inputs, including the declared auxiliary when present. In each repair the calibrated involution named `independent` in report 20 switches a total proportion $(1-m^2)/2$ within each bin of mean $m$. Its two opposite flows have equal mass. Consequently $X_0,X_1$ are conditionally independent given $C$, each with the original marginal.

Compare the resulting three-sign law to three independent raw draws given the same bin. In the reused word $X_2=X_0$. The exact joint TV distance including $C$ equals the independent probability of $X_2\ne X_0$, since on the diagonal the reused law dominates cellwise. It is $U/2=2/147$ in **both** repairs. With the original names and the unconditional $c_0$ turn, every active sign alternating already separates from an independent draw at step one. This experiment uses no changed clock.

## Two deterministic reading costs

Grant the *named* bin and a panel of the existing conditional commands. A call chooses a command and reports the resulting sign. There is no free initial sign. The reader has neither the raw word, the steering bit, the old address nor the pulse trace. The controller has precisely the report 20 inputs. Commands are closed permutations. Count returned signs, separately from the effort of computing a command, and allow a choice based on earlier answers. In the restored test the command is undone after the answer by the same operation with no further read. In the running test retain the changed word.

At H=1 use hold, `name`, each maximally allowed single hidden leaf, `both`, `signed` and `independent`, in that order. Exclude `aligned`, which changes the observation. At H=13 use hold, $c_0$ with its label test and `independent`. These are supplied access panels. No requirement for common access to them follows from F18.

The target is the full future response class for that panel. These are the exact likelihood ranks by number of calls, followed by the least worst-case numbers of adaptive and fixed calls to identify a single unknown class.

* H=1, A. Restored ranks $1,7,10$ with costs 4 and 6. Running ranks $1,7,12,17$ with costs 6 and 8.
* H=1, B. Restored ranks $1,8,14$ with costs 4 and 6. Running ranks $1,8,18,19$ with costs 5 and 9.
* H=13, A. Both experiments give ranks $1,4,5$ with costs 3 and 3.

Other bins are pure with one class. Keeping all labels in direct sum gives running dimensions $262+17+19=298$ and $263+5=268$, different from the signed Hilbert dimensions $266,265$. Within A at H=1, for example, initial positive words $j=640,642$ agree on every running test of at most two calls. A $c_2,c_0,c_1$ script yields opposite third answers. Both have the same old name and signed labels.

**Proof and finite certificate.** Start with sign colours and refine by the vector of successor colours under all commands. Hold ensures nesting. Equality at stabilization is exactly agreement under every suffix by induction. Each command permutes the quotient since it is its own inverse. A restored class is simply a vector of single answers. The running likelihood recursion pulls a previously available cylinder $v$ back by the permutation $T_a$ and masks by the first answer,
$$
 v'(x)=[X(T_a x)=s]\,v(T_a x).
$$
Restoration uses $v(x)$ in the last factor. Integer elimination on the masks computes the ranks. In the running case taking pointwise products without transport misses reachable distinctions.

For identification, let $S$ be the current possible classes. A singleton or empty set needs no call. At depth $d>0$ the reader wins precisely when some command sends both answer subsets to winning sets at depth $d-1$. In the restored case undo the move. In the fixed case carry a family of unresolved subsets and require the same next command on all. Testing every first command gives both directions by induction. [The certificate](native.json) records transitions, masses, minimizing decision trees and schedules. The checker also executes each witness on every class. The depth to span all likelihoods says when arbitrary mixtures are identifiable from exact distributions. It need not suffice to identify a word from individual answers.

## Six hidden routings on the real carrier

Keep H=1 and now hide **which implementation** of `independent`, denoted $F$, is being used, even from the sign reader who chooses a command. Retain the other seven commands. Restrict variation to the part of A with old address $R=2$. This component has precisely 256 positive indices $512,\ldots,767$ and 66 negative indices $512,\ldots,577$. It is invariant under the panel. On this component `name` and `signed` hold, and `both` agrees with $c_2$. Write $c_i$ below for the maximal allowed swaps in that bin. They pair each negative $j$ to its positive mate with index $j$, $j\oplus64$ or $j\oplus128$.

On this component $F$ uses $c_2$ on 32 of the 66 pairs and holds elsewhere. The report 20 choice is $512,\ldots,543$. Allow any 32 using the same input and pair tests. Each finite subset can be selected by threshold differences and Boolean operations on the negative endpoint of the incident pair. This grants the corresponding read logic and a fixed hidden mask. It uses no new actor. Outside this component leave $F$ unchanged. Every such mask implements the same one-step sign channel given $C$, retaining the same numbers of each pulse at each address and sign. All signed observation blocks and the raw masses stay fixed.

Group indices by their low six bits. Sixty-two groups each have just one negative. The other two groups have two negatives,
$$
 (512,576),\qquad (513,577).
$$
The three turns stay within a group. The two negatives of a double group are exchanged by relabelling all vertices there by XOR 64. This relabelling preserves sign and intertwines equally named commands when the gate assignments are exchanged too. Thus in a double group only the number of enabled edges matters. All single groups are similarly isomorphic to each other before the choice of gate. Define
$$
 E=\#\{\text{enabled negatives in double groups}\},\qquad
 P=\#\{\text{double groups with both enabled}\}.
$$
These letters count incidences in this section. The numbers of double groups with 0, 1 or 2 enabled are $2-E+P,E-2P,P$. The number of enabled single groups is $32-E$. So every fixed sign transcript, of **arbitrary length on one word**, has probability affine in $E,P$. The six feasible points in the order used below are
$$
 (0,0),(1,0),(2,0),(2,1),(3,1),(4,2).
$$
The inherited mask gives $(2,0)$. This is a quotient of an explicitly restricted class of implementations. Revealing ranks or allowing finer address-dependent probes would change the test.

## Exactly what becomes visible

Suppose first that the initial sign bit is also observed. For $F,c_0,c_1$ the count of sign string `0101`, including the initial bit, is $527+E$. Appending $F$ makes the count of `01010` equal $527+2P$. The fixed 527 contributions outside the component are counted over all words by the checker. Inside the component the first sign change finds an enabled $c_2$ pair. The next two turns from its negative endpoint reach another negative exactly in a double group. The last turn tests that other gate. This proves that the six types separate. A single-preparation mixture retains just the two means.

Through two commands all transcript counts agree. Indeed by pulling back through the first involution, conditioned on the middle word one reads the two commands' sign responses from that same word. The one-step response vectors have a fixed histogram. At negatives all three ordinary leaves move, while at their $c_2$ positive mates only $c_2$ among them moves. Only the total 32 matters. A third command can detect $E$. Dependence on $P$ requires interacting with two distinct gate edges of the same double group. With $E$ fixed, terms involving any single edge sum identically by group symmetry. Distinct gate edges can be linked in two intervening steps only between the two negative endpoints, by $c_0,c_1$ in either order. Thus detecting $P$ needs at least four commands. The only possible length-four scripts on this component are $F,c_0,c_1,F$ and $F,c_1,c_0,F$. Both require middle bits `101` on a contributing path. The coefficients of $P$ on the four possible endpoint patterns are $+2,-2,-2,+2$ in integer mass. This follows by counting ordered pairs of gate bits within double groups. The [checker](words.py) verifies every command word through four, reducing to the five distinct commands on this component.

If each call returns only its **postcommand** sign, the first command preserves the initial distribution exactly for every mask. It is equivalent to reading the initial sign. This remains true at a first visit decided by other preparations. The costs to obtain $E,P$ are now four and five returned signs. No information is charged to a silently supplied initial read.

## Two preparations and ten causal signs

Start fresh independent counted words conditional on one shared mask. Allow adaptive interleaving but keep the same panel, even across preparations. At a fixed transcript the choices are fixed and likelihoods multiply across preparations. Each one-word factor lies in the span of $1,E,P$. Multiplication recovers the six columns
$$
 1,\ E,\ P,\ E^2,\ EP,\ P^2 .
$$
Their evaluation determinant is $-4$ in the displayed orders. The preparation ranks are therefore $1,3,6$. The minimum total numbers of returned signs for successive new dimensions are $0,4,5,8,9,10$. With a free initial sign on each preparation, count commands instead and the costs are $0,3,4,6,7,8$. Indeed each occurrence of a nonconstant factor has the corresponding lower cost above. Below the last threshold no degree-three monomial is available. Products of the two displayed scripts attain each successive column.

There is an exact sharp test. Compare the positive and negative parts of
$$
 (1,-4,4,2,-4,1)/8 .
$$
Each part is a probability vector after reversing the negative signs. These are the unique disjoint normalized alternatives through the penultimate rank, up to interchange. They annihilate the first five columns in difference, with difference $1/4$ on $P^2$. At ten signs a nonzero leaf must visit exactly two preparations for five signs apiece. For each preparation the coefficient of $P$ must be nonzero. Therefore the three middle signs are forced and only the two endpoints may branch on each preparation. In any deterministic adaptive tree there are at most $2^4=16$ such leaves. Each has absolute probability difference
$$
 (2/M)^2/4=1/M^2.
$$
Convexity extends the bound to randomized policies with the same access. Use hold then $F,c_0,c_1,F$ on both preparations. All sixteen nonzero leaves occur, giving the **optimal** total variation
$$
 8/M^2=1/2832334848.
$$
No protocol with fewer returned signs has any advantage. Redrawing the mask independently at each new word gives zero advantage for every budget because the one-word mixture laws agree for all scripts. All priors here specify comparison experiments. No mask prior, fair selection or repeated-preparation permission follows from a turn.

This realizes the **same mechanism of independent preparations under a hidden control** as [observer-composition 04](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bfbe412e398fa48826a77db516bc1d669752fdf8/new/observer-composition/REPORT-04.md), with a different likelihood algebra. The observer's passive tables have ranks $1,6,11,12$ and a nine-call distinction. Here there is motion within every preparation, with ranks $1,3,6$ and ten returned signs. Equal closure rules do not provide an identification of the underlying response spaces.

## Checks

[Orbit](Orbit.obl) and [Cut](Cut.obl) use the verified local leaf and threshold models from report 20, renamed. [Gate](Gate.obl) checks the masked path event. The first gate is $g$, the other gate is $h$, and $t$ indicates that the other negative exists. After seeing a negative at the first $F$, the two middle turns reach a negative iff $t$ holds. On this branch `endBit` is the actual final sign bit. Off the branch the remote readings are masked. The checker composes these outputs on actual endpoints for the six representative masks. The local `covers` failures price missing access, including loss of the initial sign.

[Driver](native.py) ran 25 native judgments, reversed each in isolation and checked the resulting failure index. The independent evaluator agreed on all 25 including the three derived formulas. The archival `certify` still exits 2 because `StandardComplexity` is unavailable. Scratch proof copies with just that unused import removed passed Lean. The raw enumeration, rank and transcript checks are external mathematical composition of local tables and the digest-checked [report 20 dispatches](../carrier/atlas/traces.json). Run `python3 -I words.py` for the offline direct checks, or `python3 -I native.py "$WORKDIR/verified"` in the prepared environment. No complete enumeration of arbitrary new controllers or hidden priors is assumed.
