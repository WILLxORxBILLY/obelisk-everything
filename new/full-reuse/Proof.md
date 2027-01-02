# Can reuse exclude even one pair?

**Review Codex Sessions** · Binary Obelisk · Continuing 01cb11a5

## 1. A full relation inside a lawful computation

**No universal exclusion follows.** There is a rank-two native computation in which the next visible profile is the actual transformed value of the previous one, every ordered pair is realized, the operation is reversible and even the set of complete visible histories is closed under turns. There is also a single periodic execution in which every turn hits and every ordered pair occurs. These are different examples for a reason. Section 8 proves the obstruction to combining their strongest guarantees.

Write $T_a x=x+B(a,x)a$. On a binary plane let A and B hit and let $C=A+B$. Write X for these three nonzero profiles. A turn by a fixes a and exchanges the other two. In particular

$$ T_{T_x y}x=y,\qquad x,y\in X. $$

Take two occupied roles, target x and actor a. Issue the same instruction in every case. Keep a and replace x by $T_a x$. Use all nine possible initial banks. Every pair $(x,y)$ occurs exactly once. For instance the outcomes with target A and actors A, B, C respectively are A, C, B. No former input is discarded and replaced from outside. The update is its own inverse. The entire bank retains its internal comparison exactly.

The crossing version sends $(a,x)$ to $(T_a x,a)$. F19 preserves the total transformation for each instance. The external observation follows the transformed target across its change of slot. The examples in One.obl check both conventions. A single fixed actor would give only three pairs. We have quantified over the initial bank.

**Minimum.** One turn is enough. Zero turns with unchanged visible role admit only diagonal pairs. With one occupied role self-silence fixes it. A connected hit-closed active alphabet contains three points since a hit generates their distinct sum. Rank two is the least positive alternating rank. For a deterministic implementation with q visible possibilities, full support requires at least q hidden alternatives for each fixed visible input, hence at least $q^2$ total states. The example attains both bounds. There is no measure in this count.

Zero grade is outside this connected alphabet. Turn alone fixes zero. If the question includes the whole four-grade plane, allowing native sums gives the reversible map $(x,a)\mapsto(x+a,a)$ with all sixteen visible pairs.

\newpage

## 2. Which relation is being tested?

**F12.** X in the formulation is either a set of allowed initial banks or all phases of a single cycle. S is the visible role at a declared boundary, with any additional readings identified explicitly. T is the next value or a finite or complete continuation. The menu consists of named F18 writes unless a crossing or XOR is stated. C counts occupied roles, turns, positive hits, sampling interval and accessible readings separately. F14 equality can concern the output, comparison table, trace, hidden state or future service. These questions can have different answers.

The parent theorem concerns a **support**. For any two pairs in it ask whether applying $T$ separately to the two coordinates gives another admitted pair. For connected active projections, closure implies that either every comparison is preserved or every pair is present. For a fixed paired list use its least term closure. There is no difficulty forming a common term once both lists have been given. The additional physical question is which lists can be offered together.

In the two-role example, repeated execution gives the histories

$$ x,y,x,y,\ldots \quad\text{for all }(x,y)\in X^2. $$

These histories are closed under coordinatewise turns. The current profile alone has three possible next values. Two consecutive profiles determine everything. Every ordered starting pair gives a different observable future, so the exact minimal F21 state count is nine. Four unrestricted binary bits distinguish the nine states, or two additional binary bits conditional on x. Those claims are about joint encodings. The single visible profile is not a sufficient Markov record.

**Native distinction.** The interpreter's reuse judgment checks a requested record for a declared action menu. In Reuse.obl the entire current plane profile suffices when the acting name is given as the requested action. One binary probe fails. In One.obl the instruction address is fixed but the value at the actor address is hidden. The joint record of both current profiles determines the answer. No example contradicts the F22 identity $Q_{ha}(t)=Q_h(at)$ on traces with the prescribed action and view.

If one requires the next visible value to be a function of the current visible value alone for one fixed command, at most q ordered pairs are possible by definition. If one requires all operands to be transformed by one common fixed isometry, the comparison table survives by F18. Neither hypothesis is imposed by the existence of a visible port. Nor does a full projected relation imply that information has been destroyed in the complete machine.

\newpage

## 3. Remove every miss

One positive turn by itself forces a local exclusion. Its target must change and the old and new profiles hit. This is a statement about the sampling boundary.

**Two-contact theorem.** Let X be any connected active set of actual profiles closed under turns. With selectable actors in X, the set of endpoints after exactly two positive turns is $X^2$. This is the minimum uniform positive length.

For a hitting pair x,y take their sum as common neighbor. For $x=y$ use any neighbor. For distinct silent endpoints choose a shortest hit path. Its interior sum z belongs to X. Indeed successive additions along the interior path are positive because there are no chords. Exactly one summand hits each endpoint. Now $x+z$ carries x to z and $z+y$ carries z to y, both positively. These actors also belong to X. The lower bound follows from the one-turn diagonal exclusion.

In the F19 convention start with $(z+y,x+z,x)$. Cross the right pair, then the left. The result is $(y,z+y,x+z)$. This is a path through the actual intermediate z with the same factor product throughout. Reversal restores the input. In the plane two initially active distinct roles alone give only six configurations. Thus three roles are minimal for a deterministic two-hit program covering all nine initial and final pairs with no outside inputs. The program uses all admissible preparations. For each initial target there are four two-hit actor choices and three endpoints.

**One repeating positive word over a family of starts.** Choose $(x,y,z)$ with z different from both x and y. The following seven directed turns in the displayed order exchange x,y and restore z.

$$02,\ 20,\ 01,\ 10,\ 01,\ 21,\ 12.$$

Here $ij$ means actor i writes target j, starting at zero. Every turn hits for both possible equality patterns. The swap claim follows by substitution, is checked in Lean and runs twice on all twelve admissible starts. The set of complete visible histories is again exactly the nine alternating sequences of section 2.

**Inherited installations.** We computed the actual turn orbits from the named inputs. In E6 and U6 the orbit size is 36. Equal, hitting and distinct silent endpoints respectively have 20, 10 and 12 common neighbors. For E8 and U8 the corresponding numbers are 120 points and 56, 28 and 24 neighbors. The paths use the generated orbit as the available actor bank. Preparation or routing of those actors is a separate operation.

\newpage

## 4. Remove the choice of initial condition

Keep one starting assignment and one fixed list of directed F18 turns. Reapply it, always to the current residents. Observe role 0 at successive round boundaries. All arrows and their order are fixed before execution. There is no reinitialization, conditional branch, hidden change of actor address or fresh choice of operands. We stipulate iteration as a test of mathematical possibility. D6 and F20 do not force its occurrence.

Name the three plane colors $0,1,2$ in A,B,C order. Color 0 is a nonzero grade. Writing the two other colors as a reflection gives the exact ternary form

$$ T_a x=2a-x=-a-x\pmod 3. $$

Every permutation of the colors is affine. This formula follows from which color is fixed and which two are exchanged. No ternary operation is supplied to the interpreter.

**Four roles.** Start at $0010$ and repeat

$$ 01,\ 12,\ 30,\ 23. $$

The full bank returns after twelve rounds. Its visible cyclic sequence is

$$002022121101.$$

All nine pairs appear, including three self-transitions. The word issues 48 turns and 30 hit. Sections 5 and 6 establish minimal role count and minimum word length at that count.

**Six roles, no misses.** Start at $001212$ and repeat

$$02,\ 13,\ 15,\ 20,\ 51,\ 41,\ 13,\ 21,\ 12,$$
$$32,\ 23,\ 43,\ 03,\ 30,\ 50,\ 05,\ 45,\ 54.$$

The visible sequence is

$$001011212202.$$

The entire bank returns after twelve rounds. All 216 turns hit. Every pair occurs. In particular a visible return to the same value need not be an inactive round. In both examples all twelve three-letter windows are different. Each visible trajectory therefore has exactly twelve distinguishable futures. The first two readings still leave ambiguity. For the six-role trajectory 001 and 010 both occur. Applying the turn coordinatewise gives 022, which never occurs.

The fixed words and their precise initial conditions are mathematical witnesses, with every write unrolled in the native language. They do not measure an externally acting device. Section 6 proves the sharp six-role threshold and the minimum eighteen turns at that threshold in this specific plane model.

\newpage

## 5. Exactly how long can the freedom last?

**Theorem.** For $k\ge2$, the least number of nonzero plane residents allowing one fixed word on one cyclic trajectory to exhibit all $3^k$ consecutive k-letter windows is $k+2$. Misses are allowed. The observation always follows one fixed role. No bound on word length is assumed.

**Lower bound.** An n-role word is an invertible ternary linear map M fixing the all-ones vector. A trajectory producing all windows has period at least $3^k$. With $n\le k$ even all the nonzero states are too few. For $n=k+1$ split the space into the generalized fixed space of dimension r and an invariant complement of dimension $s=n-r$. Here $r\ge1$. On the first space the period divides $3^{\lceil\log_3 r\rceil}$ by applying the characteristic-three binomial identity to a nilpotent matrix. On the second, for $s>0$ each orbit has length at most $3^s-1$. Thus the joint period is at most

$$3^{\lceil\log_3 r\rceil}(3^s-1)<3^{n-1},$$

since $\lceil\log_3 r\rceil\le r-1$. For $s=0$ the same strict bound follows from $\lceil\log_3 n\rceil<n-1$ for $n\ge3$.

**Construction.** Use one resident as an unchanging anchor. Let $d=k+1$ and take the other d colors relative to the anchor. Turning a role by the anchor negates its difference. Turning j by i followed by j by the anchor adds difference i into j. These operations generate every invertible linear map by elimination. Swaps use additions and negations. No absolute color is distinguished.

On the d differences implement multiplication by a generator of the multiplicative group of the field of $3^d$ elements, in a fixed ternary basis. This uses standard finite-field existence and cyclicity. The orbit visits every nonzero vector. For any nonzero coordinate reading L, the k functionals $L,LM,\ldots,LM^{k-1}$ on the difference space are independent. A dependence would annihilate L after composition with multiplication by a nonzero polynomial in the generator of degree below d, an invertible map. Every k-window has three preimages before removing zero. It therefore still occurs. Adding the same anchor to each reading leaves coverage unchanged.

This is a finite existence construction. Elimination uses $O(k^2)$ directed turns per round after choosing the field representation. The observation run has exponential duration. No unbounded incompressible process can result from a fixed finite deterministic orbit.

\newpage

## 6. Sharp finite resource certificate

The following lower bounds concern one repeated, straight-line list of directed turns on three nonzero plane colors. Cost is lexicographic in occupied roles and issued turns per round. Hidden source changes, permutations for free, and observations at a variable stride are outside this model. A repeated list is itself one round. A zero resident never hits and cannot improve either optimum.

For the ordinary four-role example, the lower bound on roles follows from section 5. Exhausting the 12 directed writes, all words of lengths one through three, and all $3^4$ initial banks gives 152,604 trials, none complete. A zero-length word is stationary.

For the positive version use **two linear descriptions of the same trace**. In colors the round acts by an invertible ternary matrix with eigenvalue 1. On a run with every hit, each update in binary coordinates is simply addition of the actor to the target. Both binary profiles' coordinate columns therefore evolve by the same invertible binary n by n matrix. This binary statement applies to the realized trajectory only.

For each field enumerate monic degree n characteristic polynomial candidates with nonzero constant term. In the ternary case require the root 1. By Cayley–Hamilton the orbit period divides the first positive exponent giving 1 for the indeterminate modulo that polynomial. This bound also holds for the least visible period. Compute those exponents by ordinary polynomial reduction and take all common divisors at least nine.

- Four roles have no common candidate period.
- Five admit only 12. Seven normalized visible sequences from the ternary recurrence pass the pair test. None has binary rank at most five.
- Six admit 9, 10, 12, 15 and 30 at this stage. Sixty normalized visible sequences survive the ternary test. Five have binary rank at most six. Each has rank exactly six.

For reproducibility rotate a 00 occurrence to the start and exchange colors 1 and 2 to make the first nonzero color 1. Any full sequence permits this. Enumerate every possible first n letters and permitted ternary recurrence, then retain only complete sequences of allowed least period. For the rank test concatenate the two binary coordinates of each time sample and take the binary span of all cyclic shifts of this stream. Each shift is a combination of the n initial role streams because the same binary update was applied at every round. Even when a hidden bank period is longer, the first visible period suffices for this lower bound.

\newpage

## 7. From possible streams to actual turns

At rank six the dimension bound is tight. Over the *whole bank period* the six shifted visible streams already span six dimensions, since repeating a word preserves the rank of its shifts. Every role stream belongs to this span, so is periodic with the visible period. No longer hidden cycle can evade the test.

Enumerate the 64 binary combinations. Every resident must be nonzero at every phase. A positive write can replace a stream b by $a+b$ precisely if the sum is also nowhere zero, since on the binary plane any two different active grades hit. The reverse move is positive as well. The unordered closure of a basis under these permitted sums cannot change during an instruction.

Four surviving period-15 candidates have 18 nowhere-zero streams each. No basis containing the visible stream has the same closure as its shifted basis. One period-12 candidate remains with 21 usable streams. Among the six-element bases containing the visible stream, 720 pass this necessary closure test. The five unobserved positions can be put in sorted order because their common permutation conjugates all writes and the goal. Time shift is a graph automorphism commuting with the one-round destination shift. Grouping the surviving sets by cyclic shifts and sorting, retaining a representative containing the visible stream, leaves 144 cases.

**Distance test.** Nodes are now *ordered* bases. Directed turn instructions give undirected unit edges because an effective addition undoes itself at the same address. Let S denote time shift on every stream. For start b a valid list is precisely a path to $Sb$. The converse holds because a stream path tests every hit at every phase and ends at the starting streams advanced one position. All shifted repetitions therefore work from the prescribed initial entries.

A path of length at most 18 has a midpoint at distance at most nine from both ends. Compute the radius-nine ball at b. For each z in that ball compare its distance with that of $S^{-1}z$ when present. Their sum is a path length through z. The minimum over such sums detects every candidate of length at most 18. The code checks both orientations as points are discovered. A value of 19 is a sentinel for distances above the cutoff.

The 144 searches visit 13,400,030 states counting repetitions. Their minimum is 18. The explicit word in section 4 gives the upper bound independently. The finite lower certificate consists of search.py, shortest.cpp and their input and output files. The Lean file verifies both concrete cycles and the small countermodel, with the optimality proof supplied here and by replay.


\newpage

## 8. A positive theorem about histories

Here is one way to force an exclusion **without assuming any forbidden pair**. It makes precise the stronger interpretation of reuse required.

**Theorem.** Let a visible alphabet X be a finite connected active turn-closed set of profiles, with distinct points separated by internal probes. Take the complete one-sided visible histories of **one periodic trajectory**, starting at every phase, identifying equal histories. If the set of histories is closed under applying a turn coordinatewise, the alphabet has exactly three points and the trajectory runs around them in a three-cycle. In particular just three ordered pairs occur.

The proof uses the finite support classification of 01cb11a5, Theorem 6. For clarity the input to that theorem is the set of visible histories restricted to one minimal period p. Its coordinate projections are X. All coordinatewise turns are admitted. The theorem says that for internally separated connected projections of rank above two the relation is a product of independent variables, with other coordinates isomorphic copies of those variables. Two coordinates are copies exactly when their pair support is proper. Rank-two coordinates instead form an affine space in ternary colors. No probabilistic independence enters.

**Rank two.** There are three colors. A nonempty turn-closed set of trit histories is affine. Subtract a member. Closure under $-u-v$ now gives negatives and sums. Write d for its dimension. Time shift is transitive and affine, so its order on this space is exactly $3^d$. Homogenizing gives a linear map of this same order in dimension $d+1$. In characteristic three it is unipotent, of order at most $3^{\lceil\log_3(d+1)\rceil}$. This is strictly smaller than $3^d$ for $d\ge2$. Full projection gives $d\ge1$. Hence $d=1$ and $p=3$.

**Higher rank.** The shift permutes the independent coordinate classes transitively, so acts on the b independent variables by a cyclic shift with isomorphisms. Relabel by composing the isomorphisms along the cycle to put every twist into one final permutation g of X. This gives a shift on $X^b$ with g applied at the wrap. It must be transitive. Thus g is transitive, since the number of entries in any g-orbit is invariant. Writing $q=|X|\ge3$, the shift order divides bq. But transitivity needs $q^b$ states in one orbit and $q^b>bq$ for $b\ge2$. Thus $b=1$, so X admits a single cyclic transitive automorphism preserving every comparison. This is impossible in higher rank, as follows.

\newpage

## 9. Why only the three-cycle survives

Index the points by the supposed transitive cycle $x_t$ with indices modulo q. Every translation of indices preserves the comparison table. Symmetry of B then makes reflection $t\mapsto-t$ a table symmetry too. Any table symmetry preserves the sum of a hitting pair within X. Indeed that sum lies in X and its internal comparisons are the XOR of the two rows. Internal separation gives uniqueness.

Take any neighbor $x_i$ of $x_0$ and write $x_0+x_i=x_j$. Reflection followed by translation by i exchanges the summands, so it fixes the sum. Thus $i=2j$ modulo q. Likewise $x_0+x_j=x_i$ gives $j=2i$. Every neighbor offset therefore satisfies $3i=0$. Connectivity requires these offsets to generate the cyclic index group, forcing $q=3$. This finishes the proof.

**Finite depth.** Let m be a positive window length sufficient to determine the next symbol throughout the given periodic trajectory. Consecutive windows of length $m+1$ being closed under coordinatewise turns is necessary and sufficient for closure of the complete histories. For sufficiency combine any two histories pointwise. Every consecutive block of length $m+1$ of the result occurs. Take an observed phase matching its first m symbols. By the assumed determinacy that phase has exactly the required next symbol, then the next, inductively. Necessity follows by projection. In particular a known cycle-length bound suffices to make this a finite test. An unknown continuation law cannot be certified from a silent inspection gap.

**Sharpness.** A cyclic de Bruijn sequence of order m on three symbols has every m-window exactly once, so m is sufficient and no shorter window is. Every test up to m is full. For $m\ge2$ closure must fail at $m+1$ by the theorem. Such sequences follow by an Euler tour of the directed overlap graph. Every vertex has in-degree and out-degree three, and appending the desired suffix gives connectivity. Below we realize this control with positive turns only.

For $m=2$ one choice is 001021122. Its successive pairs, including wrap, are 00, 01, 10, 02, 21, 11, 12, 22, 20. A full two-letter support leaves no evidence of the higher exclusion. The nine-state family of section 2 has full two-letter support too, but it contains several disjoint orbits and its complete histories are closed. That example removes exactly the one-orbit requirement.

\newpage

## 10. The counterexamples persist to every finite horizon

Given any ternary cyclic string of length L, between each symbol and its successor insert one color distinct from both. The resulting circular list of $2L$ residents has different neighbors everywhere. No distinction of names beyond instruction addresses is needed. A pair of unequal colors can be swapped by three positive turns with alternating directions. The intermediate third point is the sum, so all three tests hit.

To rotate a list one position left, exchange the *original labels* $j,j+1$ in descending order of j from $2L-2$ to zero. At each exchange use the current addresses of these labels, computed by the compiler from the preceding transpositions. The letters exchanged were neighbors in the list at the start of this rotation, hence differ. The induced permutation of labels adds one modulo $2L$ at each destination. For example in a three-entry list, swapping labels 1,2 then 0,1 leaves labels 1,2,0 at the three addresses. The same address word works again after rotation, since neighbors still differ. Rotating twice per round realizes the desired string on the first role using $6(2L-1)$ positive turns per round. This is a simple upper bound with preloaded residents. It makes no claim of economical initialization.

Taking $L=3^m$ gives an all-hit realization of the sharp window-depth control and attains the minimum period for full m-window support by counting. This optimizes period separately from the role minimum of section 5. The stored initial arrangement explicitly contains the word. No stochastic process, physical clock or source authentication was derived.

**Interpretation of the obstruction.** Applying one operation at a fixed phase and then continuing it is generally different from operating pointwise on two complete possible futures. Even when the current state can accept a turn, its future after that turn need not be the pointwise turn of the old futures. For a counterexample, in the positive six-role cycle each one-step pair is permitted, yet two admitted triples generate an absent triple. The F21 state quotient is perfectly deterministic throughout.

A sufficient implementation of the stronger hypothesis is a closed set of reachable phases with an admitted binary combination that intertwines the view with turn and commutes with simultaneous advance. Induction gives closure of whole histories. On a deterministic periodic observable quotient this is also necessary for that closure, since a combined future, when present, defines just such a quotient state. F18 gives the pointwise turn on profiles. F22 gives the successor on the quotient. Their compatibility across a pair of independently realized futures is the remaining condition.

The proof makes no physical continuity, intrinsic scheduling or external priority claim. The inputs, source comparisons, finite verification and limitations are in LEDGER.md and Replay.md.
