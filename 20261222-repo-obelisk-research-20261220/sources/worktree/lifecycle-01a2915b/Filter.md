# What a fusion filter permits and what it hides

[Try all 512 panels](index.html) · [Raw contact model](Contact.md) · [Restriction enumeration](native/slice.py) · [Expanded enumeration](native/tests.py) · [Native results](native/results.log)

Take the six occurrences with triples 123 and 456. The [balanced charge construction](readers/origin.md) uses opposite occurrences as minimal neutral reversals. In [the returning network](Contact.md) the same quotient V arises from the common frame, parity and vacancy. Choose the balanced split there. The nine cross pairs U have square zero, the six within-side pairs square one. These are bosonic and fermionic labels in this quadratic model. The symbol ij denotes a class of bits, never a path between two geometric points.

## One space, two perpendicular tests

The [spin program](../whole-board-01a290db/Derivation.md) intersects candidates with demands ⟨x,t⟩=1 for mixed t, and permits within-side turns. The latter are precisely within-side transpositions. They permute the nine demands. Consequently every program, with input set Y, has output

    R ∩ g(Y),   g ∈ S₃ × S₃,     R an intersection of demands.

Every such pair is obtainable. The blank supplies R. Feeding singleton inputs distinguishes different partial inverse maps y ↦ g⁻¹y for y in R. This gives 113 domains and 2,197 distinct programs. We test whether a fixed return can reproduce that partial map on R. Invert the return to go in the forward direction with the same output filter. This assumes a separate ability to enforce the filter. A single trajectory does not intrinsically produce a set of survivors.

For any nonempty set S of possible inputs put D=span{x+y | x,y in S}. A fixed even affine return can match a prescribed odd g throughout S precisely when some odd permutation in the permitted group fixes D pointwise. Indeed, cancel g and take differences. Conversely correct the common offset using one member of S. For linear returns fixing the origin replace D by span(S).

Each nonzero difference has a unique pair representative. To fix each pair setwise one may permute exactly the sites with identical incidence columns across those pairs. A transposition of two such sites is equivalent to a nonzero pair in D perpendicular. This gives three rules.

* **H, named triples.** D perpendicular must contain a same-triple pair. With t such a pair the sign c=⟨x,t⟩ is constant on S. The affine correction x ↦ (ij)x+c t fixes all of S and reverses permutation parity.
* **O, unordered split.** The H rule suffices. There is one further possibility. An odd permutation exchanging the two triples may fix all differences. Every fixed pair must then be mixed, and two such pairs cannot share an endpoint. Conversely a subset of a perfect matching is fixed by the product of its three transpositions, an odd side exchange. This covers precisely the additional case. Allowing the exchange of the triples is weaker than discarding the quadratic split.
* **A, all even permutations.** Any nonzero perpendicular pair works, equivalently dim D < 4.

Here the group restriction is on the linear part. A translation may change q. These rules are statements of agreement on a specified set. They do not require agreement on rejected inputs. The [independent restriction check](native/tests.py) explicitly compares the maps modulo common translation, then checks these criteria. For even target permutations no correction is needed.

| Surviving inputs | Domains | Programs | H affine | O affine | A affine |
|---:|---:|---:|---:|---:|---:|
| 0 | 1 | 1 | 1 | 1 | 1 |
| 1 | 15 | 99 | 99 | 99 | 99 |
| 2 | 51 | 765 | 765 | 765 | 765 |
| 4 | 36 | 972 | 648 | 972 | 972 |
| 8 | 9 | 324 | 162 | 162 | 324 |
| 16 | 1 | 36 | 18 | 18 | 18 |
| **Total** | **113** | **2,197** | **1,693** | **2,017** | **2,179** |

With origin fixed the totals are 1,693, 1,693 and 2,017. The two occurrences of 2,017 agree on these particular domains. Their mechanisms differ on arbitrary inputs. Take three independent vectors together with zero. Its affine dimension is three, and A with the origin fixed succeeds. For O choose the three independent vectors in the kernel of a mixed normal, for instance 14,25,26 in the kernel of 14. No within-side normal vanishes there, and an entire three-space cannot be contained in a matching plane, so O affine fails.

## A different question forces a different native instance

We must choose one return per observation fibre. [REPAIR](readers/repair.md) explains why treating action selection as ordinary identification on the original points loses the obstruction. Every pair can share an affine correction. A group of points can fail. Every minimal failing set is affinely independent, since a redundant point could be removed without changing D. Thus testing sizes through five is exhaustive.

| Linear permission | Minimal forbidden subsets | Distinct restrictions on the menu | Minimum mixed tests | Optima |
|---|---|---:|---:|---:|
| H | 96 triples and 144 quadruples | 15 | 2 | 18 |
| O | 1,008 quadruples | 9 | 2 | 36 |
| A | 2,688 quintuples | 1 | 1 | 9 |

For H, two mixed tests sharing a site yield a same-side sum. Disjoint ones instead complete a matching. For O either type works. For A any mixed test works. No zero-test panel works on the whole space. The zero-test fibre is the entire space. On H and O the single-test difference space has dimension three with only a mixed normal. These arguments prove the minima even with adaptive choice of comparisons. The counts refer to fixed panels. For a **specified** same-side sign there are only three optimal two-test panels. Determining every label costs four, with 81 optima.

The [compiler](native/force.py) gives each obstruction one synthetic pair with different targets. A feature distinguishes the pair iff it varies somewhere on that obstruction. Merge identical constraint masks. The frozen kernel now solves exactly the common-action problem by finite recovery. [Lean](proof/Probe.lean) proves both directions of the general conversion assuming sound and complete obstructions. The Python computation checks those finite conditions by comparing the direct fibre criterion against the compiled tests on **every** panel, and independently counts the restricted permutations on all 113 domains. No engine inferred the legal hardware from a table of desired answers.

## The dual failure

Routing on R examines D perpendicular. Phase certification inside R examines D itself. The [channel proof](readers/phase.md) assumes a common deterministic device with exact pure output on each basis input. Its isometry has columns |g(x)⟩⊗eₓ. Calibrated plus interference on x,y has probability (1+Re⟨eᵧ,eₓ⟩)/2. Passing with certainty forces eₓ=eᵧ. The full target follows iff the tests connect the survivors. A component-dependent sign or a private component record supplies the converse. Since R is affine, mixed tests have components equal to cosets of span(D∩U) inside D. The same 81 bases that recover every label certify the unrestricted coherence when each direction tests all of its pairs.

Of the 51 two-point domains, 45 have a mixed difference. The other six are precisely the stars. For example, demand 14,15,16. Set bit 1 to one using complement freedom. Bits 4,5,6 must vanish. Exactly one of 2,3 is one, giving R={12,13}. Their difference is 23. Every larger nonempty domain has a connected mixed test graph by [enumeration](native/detail.json). These six domains carry 36 partial programs. Each needs one new same-side interference direction. A fixed menu covering all six needs all six such directions. The alternative is a calibrated extension through a third label outside the original filter on this very device.

**A forced action on the blind pair.** Impose one further naturality requirement. The chosen affine extension of the swap must commute on V with every site permutation preserving the unordered survivor pair. Those permutations exchange 2 and 3 freely and permute 456 freely. Their centralizer in S₆ is just identity and (23), since the symmetric group on the unused triple has trivial center. Faithfulness on V lets us use that calculation for linear parts. Evenness eliminates (23). Thus the unique equivariant affine action is translation by 23, and no origin-fixing equivariant action works. Two Bq double crossings along 0–2–0–3–0 implement that translation. The [raw check](native/route.log) covers 1,024 frame-labelled starts. It fixes the resulting operation by symmetry, while the two commuting backtracks can still be performed in either order. A silent controller remains a rival to forced execution.

An additional coherent control can compare this very pair. Prepare 12, coherently apply the translation on one branch, run the device, and on that branch realign the returned labels by translation through their known output difference. An X-basis test on the control gives exactly the visibility above if the controlled routes are clean and calibrated. Recording which route was used destroys this implication. This is the connection to [coherent returns](readers/return.md) and [C76](readers/junction.md).
