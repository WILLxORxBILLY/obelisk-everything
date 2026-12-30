# 07A · A causal rank, including the price of its inverse

[Formal scope](lean/README.md) · [Plane](native/README.md) · [Actual gate compiler](src/gates.rs) · [Rank and select](src/lib.rs)

## 1. What is being recovered

Use a separated binary symplectic space $V$ of even comparison rank $N$. Coordinates in the examples pair successive bits, with bit zero first. The admitted letters are the nonzero profiles. Actor $a$ on current target $x$ succeeds exactly when $B(x,a)=1$, then carries it to $x+a$. The native `produce` convention returns zero on failure. This is absorbing and a hit cannot produce zero. The caller supplies the next actor. No construction here decides to call it.

A history in the unrestricted experiment is a chronological **word** effective from at least one start. Its complete effect $g$ is its partial map on every nonzero profile. Different starts witnessing the same word are not different words. To retain the actual starting target as well, count start-word pairs or supply a priced starting coordinate. In a branch with a prescribed start use only effective words from that start. To implement a live target alongside a complete map, carry its value or derive it from authorized data. A single successful evaluation does not reveal the complete map.

Write an effect as a bitset $D$ and displacement $s$. The empty word has $D=V\setminus\{0\}$ and $s=0$. Append computes
$$D'=D\cap\{x:B(x,a)=1+B(s,a)\},\qquad s'=s+a.$$
An empty intersection means refusal. This is exactly the ordered restriction of the comparison and move, with no oracle for a hidden trajectory. Current effects are right-congruent. All prefixes and suffixes preserve equality of partial maps. By [Observer 18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/61d0c3ef1908ced46b86a4dc41e78c43ef6f0d4f/new/observer-composition/REPORT-18.md), even one actor on each side suffices as a family of feasibility tests to identify this observable. Asking for spelling is strictly stronger.

**Impossibility at an erased input.** If two words give identical accessible input to every installed operation, any deterministic continuation on matching calls has identical results by induction. A common decoder cannot assign two different spellings. Extra blank storage after the loss does nothing. This also forbids retroactive reconstruction by `compile`, `derive` or more comparisons. Reading a new distinction before it disappears is necessary.

## 2. The first collision

In the plane let $A=1,B=2,C=3$. From $C$, the chronological words $AAB$ and $BCC$ both end at $A$. They both fail at $A$ and $B$ as starting points. Thus the entire effect, duration and even the successful endpoint pair agree. There is no shorter plane collision among feasible words. At one call there are three maps and at two there are nine maps on nine words. At length three there are 21 effective words in twelve fibres, nine doubles and three singletons. A fixed start $C$ restricts this to eight words with five effects, three doubles and two singletons. The native [plane network](native/Plane.obl) attains **three total state bits** at the known terminal stage, or **one extra bit conditional on the effect**. Its three updates use only the current input and the preceding register, and all eight paths are reversible, including recovery of the actor sequence. The separate effect address plus tag would take four bits. The sharper three-bit packing matters.

Mixed triples give a uniform collision mechanism. At rank four there is also an earlier collision $1,4$ versus $4,1$ on a jointly hit silent pair. Thus the three-call statement is specific to the plane or the general guarantee for mixed triples. [Relational Origin 09](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af82478e3fb746d717e3e9393c76afaecf16e/new/relational-origin/REPORT-09.md) gives the respellings. [RankFour.obl](native/RankFour.obl) uses an explicit four-word schedule with two final effects. [Products.obl](native/Products.obl) checks all fifteen starts.

## 3. Exact capacity at every cut

Consider any layered deterministic partial graph with a single root. Include every legal extension, or put the additional legal obligation in the graph state. Fix an order on incoming edges of each vertex. Include distinct labels from the same predecessor separately.

**Theorem 1.** Let $c_0$ put one count on the root and zero elsewhere. Then
$$c_{t+1}(v)=\sum_{(u,a):T_t(u,a)=v}c_t(u).$$
The minimum added alphabet at known $(t,v)$ has size $c_t(v)$ on occupied fibres. With known time and a common supplementary register its size is $\max_v c_t(v)$. Across a horizon use the peak over every demanded cut. The minimum total code at known time, with effect decoded from it, has size $W_t=\sum_v c_t(v)$. With unknown duration that must also be recovered the joint minimum is $\sum_{t=0}^H W_t$. Widths are the ceilings of the base-two logarithms. A register of size one costs zero bits. Assume the legal current code is available and the interface can implement the operations below.

**Proof and execution.** A decoder has to be injective within each requested fibre. For the converse let $b(u,a)$ be the sum of the sizes of preceding blocks in the destination fibre. Initially the ordinal is zero. Read $(u,j)$ and the actual new $a$. Reject missing edges and $j\notin[0,c_t(u))$. Return
$$\bigl(T_t(u,a),\ b(u,a)+j\bigr).$$
The tick consumes no earlier letters. At undo locate the unique half-open interval containing the new ordinal. Its label returns the actor and predecessor, and subtraction recovers the old ordinal. The intervals partition the destination exactly, so induction proves both inverses and occupation of every ordinal. Repeating undo recovers the entire word. To decode without consuming the register, copy it into charged scratch or reverse and replay with a paid output buffer. To pack globally, add the prefix sum over the effects at this layer, and over earlier times too if time is internal. Unpacking uses the inverse ordered search. No named equivalence class is recovered for free. [Lean](lean/Exterior.lean) proves the conditional construction and its exact lower bound for arbitrary layered graphs satisfying the incoming-list contract.

The inverse of append **outputs** the last actor. There is no saved actor tape or independent receipt for this inverse. If a user calls pop as a destructive forward command then later wants to undo that pop, they must return the emitted actor or save enough distinguishing information. An ignored refusal leaves the register untouched. If refusals are to be part of the ordered transcript they need their own transitions and counts. Likewise an arbitrary alternation of successful calls, undos and abandoned branches cannot be recovered from the surviving stack. The inverse above restores precisely the surviving effective word.

## 4. Static and dynamic storage

The dense compiler at rank four orders effects by unsigned $(D,s)$ and incoming edges by $(a,D_{\rm prev},s_{\rm prev})$. Precomputation uses one edge lookup and count addition per enabled transition, plus tests of other letters, sorting, and prefix sums. For layer $t$, denote the numbers of states, edges and actors by $S_t,E_t,A$. There are $O(A S_t)$ transition tests, $E_t$ interval entries and $O(S_t+E_t)$ counts with $O(1+t\log A)$ bits. The bitset domain uses $2^N$ bits. These costs are paid by the explicit solver. The ordered-map program searches logarithmically in the number of stored blocks with exact integer arithmetic. The emitted Boolean networks use a different cost model in [07C](NATIVE.md).

| Known time | Effective words | Occupied effects | Maximum spellings | Added bits | Separate effect and added bits | Jointly packed bits |
|---|---:|---:|---:|---:|---:|---:|
| Plane 3 | 21 | 12 | 2 | 1 | 5 | 5 |
| Rank 4, 3 | 3,165 | 870 | 8 | 3 | 13 | 12 |
| Rank 4, 8 | 244,857,285 | 1,260 | 1,075,200 | 21 | 32 | 28 |
| Rank 6, 10 | 68,815,588,791,879,909 | 283,752 | 16,862,860,541,952 | 44 | 63 | 56 |

[All layers](evidence/scaling.csv) · [By span dimension](evidence/ranks.csv). The conditional ceilings come from full nonempty effects, including all failures. The new result is that a stepwise compiler and an inverse attain the conditional count without a history lookup or actor log. At rank four the generated modules implement the separate fields, and Rust and the interactive explorer also implement the joint packing. At rank six the 56-bit joint value is an attainable counting bound via explicit enumeration. The compact implementation uses the effect equations and ordinal instead.

## 5. Growth and what is being counted

For a fixed start every step has $2^{N-1}$ possible effective letters. Hence
$$\sum_g |D_g|c_t(g)=(2^N-1)2^{(N-1)t}.$$
The replay tests this at every layer. There are at most $S$ distinct nonempty effects at fixed rank. Thus the maximum conditional count lies between $2^{(N-1)t}/S$ and $2^{(N-1)t}$. The upper bound fixes one successful start per effect. This already proves growing live memory with sharp slope $N-1$. No bounded closed finite-state device can recover arbitrarily long ordered histories, even supplied the effect and duration. More locally, [Origin 09–12](https://github.com/WILLxORxBILLY/obelisk-everything/tree/a02af82478e3fb746d717e3e9393c76afaecf16e/new/relational-origin) gives the $r-1$ slope along attainable lengths at fixed rank-$r$ effect. Transported tests give $|D|2^{r-1}=2^{N-1}$ for nonempty words.

These are counts of spellings. Origin 10's duration-respecting equal-spelling laws and Origin 11's uniform walk impose additional hypotheses. Weighting by domain size counts starting witnesses. It changes frequencies, while the demanded decoder still has to distinguish every possible word. Origin 12's repeat statistics are properties of the law. No measure or new selector enters the encoder.
