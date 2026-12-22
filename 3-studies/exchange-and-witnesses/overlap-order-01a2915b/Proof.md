# What overlap forces at a fusion boundary

[Interactive experiment](index.html) · [Executable study](Study.obl) · [Kernel proof](Probe.lean) · [Reproduction and source map](Evidence.md)

**Answer.** The universal implication fails. Even a shared live port, one common reversal on the triple, two applications of the same present-pair rule, the same merger on the two reflected placements, and exact F19 at the completed encounter leave the answer free. Table 13 requires an extra bit for either fixed order. Table 21 permits both. In this calibrated family the difference is exactly whether the repeated rule can preserve the ordered total at the intermediate cut. When it can, one output is conserved. Both orders then exist because one write can be the identity.

There is a second result for a different execution law. For the earlier table 12, every adjacent **10** in a string of retained input and output readings costs exactly one bit. This holds for arbitrarily long open chains. It distinguishes the order of whole encounters from the order of their individual writes.

## 1. What the words mean

In [D7](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md) the constructed questions use input, other and change. A judgment of recovery is external. [F12](../../../ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md) requires the following choices. They are part of this test.

| Component | Instantiation |
|---|---|
| X | Every attainable pair in K², or every triple in K³ with a single shared middle value. A separate forcing calculation ranges over all calibrated tables and their possible roots. |
| S | The two comparison bits of each live profile. At a mixed cut an updated position gives only its final value, the others give only their initial value. No earlier value, side, copy of a shared lead, elapsed time or trace label is available to the decoder. |
| T | The exact forward output on every input, in fixed slots. Ordered transformation, next view, syntax of the word, and choice of update order are separate targets. |
| 𝒜 | F7, F8, F18, comparisons and Boolean programs on their readings. F19 is the completed crossing. For the two-order question each slot gets one possibly idle assignment retaining the other slot. For the autonomous test one repeatable action W need only retain at least one slot per application. Admitted words name a left or right encounter. No global choosing rule follows from incidence. |
| C | F15 supplementary alphabet size and its worst-case binary width at a specified cut. Separately count distinct shared change nodes for Boolean production. Uniform running time is charged to an explicit machine over a specified family of inputs. |

In [F20](../../../ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md) a word is an ordered sequence of actions. A1 specifies permission and A2 selects an occurrence. Reversing an enacted word and realizing the *same* target by the other write order have different requirements. [F14](../../../ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md) also distinguishes equality on the output from equality of the traces. By [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md), with the whole present triple visible, equal triples have equal replies to every common word because every action is a function of that triple. Different triples differ already at the empty continuation. No independent position inside a word enters W. The observer may ask for W² without W counting to two.

### Actual incidence

[Incidence.obl](Incidence.obl) witnesses both orders of incidence using integer direction representatives of three distinct setpoints. Its auxiliary fourth port witnesses the common end and stores no data. [Probe.lean](Probe.lean) proves the entire family. Use one meridian and the primitive point with setpoint depths u,v given by withDepths u v (). Let the depths for A,B,C lie respectively in {1,2,3}, {4,5,6}, {7,8,9} divided by 10, in symbol order 0,t,s. These rationals witness the inequalities in [Primitives](../../obelisk-v7/core/Obelisk/Primitives.lean). No update uses a distance or a duration. Both adjacent pairs are exterior cells and their field exchanges are strict interior points. The vertical setpoint of AB **equals** the radial setpoint of BC. The proof applies [shares_of_common and shares_symm](../../obelisk-v7/core/Obelisk/SharedPorts.lean). A new B updates both incidences by construction. A single-coordinate move preserves [ShareLevel](../../obelisk-v7/core/Obelisk/Readings/CellTouching.lean) within the changing exterior cell. Incidence across the two neighbors exchanges roles. It is a different predicate.

The primitive field exchange swaps setpoints. The reversal on readings below is a constructed involution. We do not identify those maps. If a reciprocal copy on the other field is desired, conjugate the inverse action by field exchange. This adds no free choice of reversal at a fixed site. The counterexample already closes on the exterior representatives alone.

## 2. Reconstruct the transformation before encoding it

[Pair.obl](Pair.obl) starts with the [mixed-port comparison matrix](../confluence-01a2915b/Proof.md) on m,n,p,w. In the earlier occurrence notation they are 14,15,16,24. F7 fusion is other, written ⊕. Form r=m⊕n⊕p, t=w⊕n⊕p, s=t⊕r. Their comparison profiles in that order are 0001,1110,1111. The generated plane has zero and these three nonzero profiles. [F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md) gives B(t,s)=1. Store z,t,s as K with z the zero profile. Their two readings compare(s,x), compare(t,x) are 00,10,01. The symbol z is printed as 0. It is a reading, never an idle one-ended physical line.

[F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) gives Tₐx=x⊕B(a,x)a. J=Tᵣ exchanges t,s. E(x)=Jx⊕r exchanges z,r and fixes t,s. Apply [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) to E(x),E(y) and decode.

    C(x,y) = (E(T_{E(x)} E(y)), x)
    D(x,y) = T_{E(x)} T_{E(y)}                 rightmost acts first

The first component is the common value for equal symbols and the remaining third symbol for unequal ones. Only now label z,t,s by 0,1,2. In these indices C(x,y)=(2x−y,x) modulo three. This is a consequence of nine turn evaluations. Ternary addition is not F7. The [independent replay](nativecheck.py) evaluates D on **all 16 generated targets**. D has three values indexed by x−y. The diagonal has identity total. Each nonidentity total occupies exactly one three-cycle, inverse to the other.

**Raw counterexample with an actual braid.** On E-encoded nonzero factors update the first factor by T of the second, then the second by T of the newly written first. The two turns give C because on unequal factors the first becomes the third and the second becomes the old first. Both turns are involutions. The opposite first write for that same C leaves (x,x). Three inputs collapse for each x. Even an untouched live neighbor c gives only (x,x,c). One ternary supplement y is necessary and sufficient. [Braid.obl](Braid.obl) computes both adjacent paths for all 27 inputs. Algebraically the common triple is (2x−2y+z,2x−y,x). Reversing the two turns implements C⁻¹. This counterexample supplies genuine adjacent F19 composition, including its braid, but does not keep D through the individual turns. Even stronger, a single change to a raw factor preserving a fixed ordered product of invertible turns would give the very same turn by cancellation on both sides. The three turns are distinct. A nontrivial single-factor raw write is then impossible.

## 3. The exact recovery test

Write U for a bijective output chart. Write P=U C U⁻¹. For an initial pair (m,n) with P(m,n)=(m′,n′), the only possible intermediate readings are

    M first    (m′,n)             N first    (m,n′).

For each such reading V, the following three quantities coincide.

1. The least number of supplementary values allowing recovery of P.
2. The largest number of different P answers over one attained V.
3. The largest fibre size of V, since P is injective.

Lower bound by the distinct required answers. Upper bound by indexing the inputs in each fibre in the supplied lexical order. This is [F15](../../../ArkenOS/qntm-oblsk/obelisk/spec/F15/text.md) and the [attained-domain recovery theorem](../../obelisk-v7/core/Obelisk/Recovery.lean). For a finite full pair space, width zero makes V a permutation. The two maps V and P V⁻¹ then preserve the required untouched coordinates. This is exact for arbitrary conditional permutations. A restriction to a single elementary turn is stronger. Supplement width counts recovery at the cut, with no promise about clearing ancillary hardware in that same assignment.

Holding c fixed extends any collision to a triple. Even allowing the neighboring storage to be overwritten arbitrarily cannot evade the lower bound when its original value is unknown and must be restored. A fibre of size d times all k neighbor states has dk distinct required outcomes and only k free codes outside the mixed reading. The missing factor d survives. A prepared blank neighbor or correlation is a changed X.

## 4. A reciprocal, autonomous counterexample

Use the earlier calibration U(x,0)=(x,x), U(0,y)=(y,Jy). Five entries are fixed. The four remaining inputs tt,ts,st,ss permute the four unused outputs 0t,0s,t0,s0. The table numbers use these lexical orders. This gives all 24. The optional common-merger test is U(x,Jy)=swap U(x,y).

[Encoding.obl](Encoding.obl) constructs U₁₃ by Boolean other and change on the comparison flags. Its nonfixed entries in order are t0,0t,0s,s0. [Autonomous.obl](Autonomous.obl) implements this single rule.

| Present condition | W(m,n) |
|---|---|
| n=0 | (m,n) |
| n≠0 and m=0 | (n,n) |
| n≠0 and m=n | (m,Jn) |
| n≠0 and m=Jn | (0,n) |

The only moving cycle is

    0t → tt → ts → 0s → ss → st → 0t.

W fixes the three n=0 pairs. It neither consults a history nor chooses a phase. Every step retains a port. Direct composition gives W² U₁₃=U₁₃ C, and U₁₃ obeys the common-merger test. If d indexes the incoming decoded D, d=n for m≠0 and d=Jn otherwise. W takes d to −d. Thus the active total reverses at the intermediate cut and returns exactly at completion.

On a live triple let L and H apply W to AB and BC. Define R(a,b,c)=(a,Jb,c). Both L R L=R and H R H=R. Hence a **single reversal at the shared wire** converts either local action to its inverse. All words reverse by reversing their order and conjugating by R. [Shared.obl](Shared.obl) checks the two directions, their composite and interleaving. The pair updates really interact. Starting at 0ts, applying L then H gives t0s, whereas H then L gives 00s. Each map is a permutation. The second sees the current shared value. Choosing which pair meets next remains an admitted action in F20. No scheduling rule is smuggled into the port.

| Forced write | Two initial pairs | Same cut | Different forward outputs | Attaining extra bit |
|---|---|---|---|---|
| M first | 0t and st | tt | ts and tt | m=0 |
| N first | tt and ts | ts | 0s and ss | n=t |

Both cuts have five singleton fibres and two doubletons. Either bit repairs its entire order. W itself has nine different intermediate readings. It can write the same slot twice. That freedom is precisely why its existence does not prove either uniform schedule. [Probe.lean](Probe.lean) excludes even arbitrary deterministic two-write implementations in the prescribed orders.

### The stronger requirement of one known good order

The [previous table 12](../incidence-memory-01a2915b/Proof.md) already admits a fixed N-first realization, including preservation of the decoded pair total at both cuts. On its stored symbols F writes N by swapping 0 and m if m is active. G writes M by J if the current n is active. Otherwise the respective action is idle. P₁₂=G F. They are the F18 programs in Pair.obl. Both inverses are available. Reversal gives P₁₂⁻¹. For M first, tt and st both give tt with forward outputs t0 and tt. The exact extra bit is m=t.

This witness admits true interleaving. In execution order F_AB, G_AB, F_BC, G_BC can be rewritten as F_AB, F_BC, G_AB, G_BC because the middle two actions read the same B and change disjoint A,C. Every cut is a permutation. Each of those two actions uses that same B regardless of their order. This exchanges actions from different encounters. It cannot exchange F_AB with G_AB. D preservation refers to the active decoded pair. It does not assert conservation of a common raw triple product under these charted updates.

## 5. What extra condition actually forces both?

[Roots.obl](Roots.obl) considers a **single repeated** W on the full nine-pair alphabet, with W²=P, retaining at least one coordinate per step. The proof is short.

* W commutes with P and is bijective. It permutes the two moving cycles as wholes. If it preserves each, its restriction is a power Pʲ. The equation 2j=1 modulo 3 forces j=2. If it exchanges them, the image of a specified point of the first cycle can be any of three points of the other. Commutation and squaring determine all remaining images. These four possibilities exhaust the active part for every chart. Silent inputs may have any compatible involution. Fixing them always extends an admissible active part, and cannot change a mixed cut for P.
* Preserving D at the intermediate cut excludes exchanging cycles. This deduction is [forcedRoot](Probe.lean) with the exact fibre premise. In fact preserving one bit that separates the two active totals suffices. On the active part W=P². Each moving three-cycle must therefore have every pair in it sharing one coordinate. Such a triple lies in a single row or a single column. If two distinct points share one coordinate, a third outside that line cannot share with both.
* The two moving cycles in stored coordinates are U(ts) → ts → ss and U(st) → st → tt. Each contains two different first coordinates. Thus U(ts)=0s and U(st)=0t. These are precisely tables 15 and 21. Both give P(m,n)=(m−n,n). Conversely W(m,n)=(m+n,n) works, retaining the second port throughout. Its inverse is obtained by reflecting just one arm. The common-merger test selects 21, with U(x,y)=(x+y,x−y) in the derived indices.

| Same two-step test on moving inputs | Table numbers | Both uniform mixed cuts lossless |
|---|---|---|
| Retain a coordinate each step | 13, 15, 19, 21 | 15, 21 |
| Also require the common merger | 13, 21 | 21 |
| Require intermediate total preservation | 15, 21 | 15, 21 |
| Require both additions | 21 | 21 |

In [Atlas.obl](Atlas.obl) both cuts are lossless exactly on 15 and 21 even without assuming a square root. There is an equivalent repair by transport. If a known order exists and a product of separate port permutations R conjugates P to P⁻¹, conjugating the reversed realization by R realizes P in the other order. It preserves which register each elementary assignment writes. An exchange of the two slots also exchanges those roles and does not give this conclusion. Within the 24 charts the product reverser exists on 13,15,19,21. No uniform diagonal relabeling works. The shared reversal of 13 illustrates why the premise of one uniform order cannot be dropped. The reflected table 21 supplies product reversal and a good order. In all these statements a lossless mixed cut is a permission to factor the map in the declared assignment model. It does not mandate that the physical execution selects that word.

**If both assignments must be effective**, the positive branch fails that stronger test. Its N assignment is idle. If both must be single involutions, the nonidentity shear on M with fixed N has order three. It cannot be the one allowed involution. If repeated writes are allowed, even the table 12 inverse word twice gives the original crossing because P³=I. This is a different length and trace.

## 6. A compatibility obstruction on the actual overlap

One might demand the F19 braid on the *stored* neighboring pairs. No calibrated table satisfies it. Here is a proof without enumeration. Calibration gives P(ts)=ss and P(st)=tt. Let Q=P(tt)=U(st), which cannot be ts by injectivity. On tst, the left–right–left path gives sst, stt, ttt. The right–left–right path gives ttt, then (Q₁,Q₂,t), then (Q₁,P(Q₂,t)). For this to be ttt would require Q₁=t and, by the unique preimage of tt, Q₂=s. Contradiction. See [obstruct](Probe.lean).

Consequently no single bijection of the whole triple can simultaneously conjugate the two raw adjacent crossings to these two literal charted ones. Conjugation would preserve the relation. The raw law passes. A chart for one pair can be used by decoding before changing windows, with those transformations explicitly charged to the formulation. This proof excludes that shortcut of silently reusing the same three encoded slots. It does not exclude other encodings or larger carriers.

## 7. Exact cost of any cut along a chain

Consider a left-to-right sweep on n independent slots using a permutation with a lossless N-first cut. In the following formulas f and g are conditional permutations in the argument they update.

    c₁ = x₁
    cᵢ₊₁ = f(cᵢ,xᵢ₊₁)
    yᵢ = g(cᵢ,cᵢ₊₁)           yₙ = cₙ

The c coordinates are a bijective reparameterization of the original input. They are used to prove the count and are never extra memory in a cut. Write bᵢ=0 to keep xᵢ and bᵢ=1 to keep yᵢ. Let k count adjacent 10 pairs. Define

    H(a,b) = (g(a,b), f(a,·)⁻¹(b)).

If the alphabet has q symbols, H has d attained values and its largest fibre has size μ, the mixed record has exactly

    d^k q^(n−2k) attained records,     μᵏ inputs in its largest fibre.

**Proof.** Every 10 pair reads H on two consecutive c coordinates. Those pairs are disjoint. A maximal run of ones preceding that pair can be solved backwards by inverting g at fixed right argument. A run of zeros following it can be solved forwards by applying f at fixed left argument. Runs meeting at 01 require no equation between them. An initial zero run starts at x₁, and a final one run starts backwards at yₙ. Hence for every selection of preimages at the 10 pairs all other coordinates solve uniquely, with their readings independently arbitrary. Fibre sizes multiply, including for k=0. This proves both counts and attains the lower bound by local fibre indices. The binary width is ⌈log₂(μᵏ)⌉ with joint coding. This is a theorem about a fixed cut. It gives no free processor that computes arbitrary assignments locally.

[LocalCut.obl](LocalCut.obl) gives H for table 12. There are five singleton and two doubleton outputs. Each 10 costs one bit, attained by the flag cᵢ=t. The entire histogram is explicit. Exactly 3^(n−2k) binom(k,j) 5^(k−j) 2^j records have 2^j preimages. The only zero-width masks are 0*1*. Thus the unique order of *finalizing each slot once* with no loss is right to left. Feasibility uses arbitrary conditional permutations of the retained record. This differs from the elementary execution of the left-to-right sweep. For the reflected raw crossing C⁻¹ the cost is one ternary symbol per 10. For table 21 all masks work. [Sweep.obl](Sweep.obl) checks the eight three-site masks. [Native checks](native/log) cover 762 masks over the three families up to seven sites.

## 8. Force logic and computational cost

The full Z₂ flag representation, including its promise that 11 is never a single symbol, matters. [Cost.obl](Cost.obl) implements table 12 with three distinct change nodes. The two flags of N′ are nₜ ⊕ mₜ(1⊕nₛ) and nₛ ⊕ mₛ(1⊕nₜ). The shared third product is (n′ₜ⊕n′ₛ)(mₜ⊕mₛ), added to both M flags. For the lower bound, the three outputs n′ₜ,n′ₛ,m′ₜ are independent modulo affine functions of the four inputs. XOR over the rectangles {0,t}×{0,s}, {0,s}×{0,t}, {0,t}×{0,t} gives the three unit rows, respectively. Every affine input combination sums to zero on each. Each paid product enlarges the available linear span by at most one. Three are necessary. The file refutes zero-change formation for all seven nonempty combinations. This counts shared gates on nine promised cases, without making a circuit lower bound for any larger unpromised domain.

[Masks.obl](Masks.obl) gives a separate formation problem. On three mask bits a,b,c the need for a supplement is a(1⊕b) ⊕ b(1⊕c) = a ⊕ b ⊕ b(a⊕c). One paid product suffices. The rectangle with a=0 excludes affine formation. With a single output bit and a free decoder the only useful decoders for a nonconstant target are identity and complement. Thus the width-one formation cost is also one.

On arbitrary masks the no-supplement decision for table 12 is the language 0*1*. A scan starts before any 1, moves to the second state on its first 1, and enters an absorbing rejecting state on a subsequent 0. Induction on prefixes establishes these meanings. The start marker costs a transition. Each input symbol costs one. The machine halts at blank with no work tapes, within 2(n+1) steps in [StandardComplexity](../fundamental-9d56c052/lean/StandardComplexity.lean). In particular it belongs to DTIME(linear) and ClassP. A sequential reader must reach the last symbol to distinguish 1ⁿ from 1ⁿ⁻¹0 for n≥2. This gives linear worst-case time in that model. It says nothing about a universal problem of discovering admissible physical interactions from arbitrary descriptions.

**Remaining physical question.** Does a through-going comparison distinguish the two active ordered totals at *every* elementary encounter, with the same decoder before, within and after it? For the repeated-rule calibrated model that one bit decides between 13 and 21. Testing only after two applications misses the entire distinction. If the original factor meanings must also coexist on both overlapping pairs, the obstruction in §6 must be addressed separately.
