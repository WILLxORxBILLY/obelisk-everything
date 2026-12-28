# Where order survives at the fusion boundary

[Interactive experiment](index.html) · [Evidence and reproduction](Evidence.md) · [Kernel proofs](Probe.lean) · [Previous composition law](../confluence-01a2915b/Proof.md)

**Result.** The primitive rules alone leave the routing open. On the three-profile carrier, one local requirement settles the question. Suppose either one of two lossless calibrated outputs has enough information to predict its own value after a single F19 crossing, on every input. This forces the second output to carry the ordered transformation. It forces the first to be independent of slot order and to vanish on opposite inputs. This conclusion uses no assumed order symmetry, associativity, addition of histories or coherence.

There is a limit in precisely the same experiment. If a crossing of the *input factors* is an admitted continuation, a single application distinguishes the two opposite orders at the first port. Instantaneous cancellation cannot be promoted to equality of all observable futures. These are consistent statements about two different records.

## 1. The experiment and its domains

Use [F2](../../../ArkenOS/qntm-oblsk/obelisk/spec/F2/text.md), [F7](../../../ArkenOS/qntm-oblsk/obelisk/spec/F7/text.md), [F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md), [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) and [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md). The [frozen primitive file](../../obelisk-v7/core/Obelisk/Primitives.lean) defines a metric-free interface and two-setpoint admissibility. There is no rule in these definitions for discarding a port. [F20](../../../ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md) retains the order of enacted interactions. A fixed wiring word requires no global clock.

From the [mixed star](../reference-01a2915b/Boundary.md), the three demands 14,15,16 give r=23 by F7. The transverse comparison 24 distinguishes t=13 and s=12. On the plane {0,t,s,r} define

    Tₐb = b + B(a,b)a       J = Tᵣ       E(b) = J(b) + r.

Here + denotes binary profile fusion. J exchanges t,s and fixes 0,r. E exchanges 0,r and fixes t,s. Use external K={0,t,s}, internal I={r,t,s}, and E in both directions. No zero witness is permitted inside I. Allowing that witness would make every pair of turn graphs compatible at zero.

A reversible two-port test U:K²→K² has outputs M,N. For the calibrated conclusions, use the previous isolated-input responses

    U(x,0)=(x,x),            U(0,x)=(x,Jx).                     (1)

There are five specified input rows. The nine ordered inputs are all admitted. Both outputs together are the complete retained record. No other output distinguishes preimages. The two slots are physical incidences, not time stamps.

The crossing C on external labels is F19 in the chart E. If u=E(x) and v=E(y), then

    C(x,y) = (E(Tᵤv),x).

The slot permutation S(x,y)=(y,x) differs from C. Also distinguish the mirror placement F(x,y)=(x,Jy), the reflected crossing C′=FCF, and the inverse crossing C⁻¹. C′ uses the same operation with a changed second lead. It is not the inverse. An F19 identity preserves the ordered transformation. Enacting C with the factors retained is an additional use of the wiring. An action on an already encoded output pair is U C U⁻¹, not a gate acting on M alone.

## 2. Recover both outputs from actual F19 transformations

On each input construct two transformations

    D₀(x,y) = Tᵤ Tᵥ,              W₀(x,y) = Tᵤ T_(Jv).

Products act rightmost first. Read each at the same generated r and apply E and J to calibrate the labels. Define D=JE D₀(r), W=JE W₀(r). The [dictionary computation](Contacts.obl) leaves off the final common J so the raw sign convention is inspectable. [The checker](native/run.py) applies J and verifies equality to the previous two-crossing implementation, slot by slot. It tests the full actions on all 16 generated star targets. One reference reading distinguishes the three possible actions of each type.

The zero tests have a definition even without ternary coordinates. On the internal nonzero plane each turn fixes its actor and exchanges the other two. Two such graphs have a common input-output pair exactly when the actors coincide. Therefore

    D=0 ⇔ the live graphs of Tᵤ and Tᵥ are compatible ⇔ x=y.
    W=0 ⇔ the live graphs of Tᵤ and T_(Jv) are compatible ⇔ x=Jy.

[Placement.meeting and Placement.opposite](Probe.lean) check these statements with the frozen PortRecovery.compatible and no_order. The no_order theorem concerns compatibility. It does not establish the symmetry of an arbitrary computed output.

To describe the entire action, name r,t,s internally by 0,1,2. The three turn permutations have the exact formula Tᵤ(v)=−u−v modulo three, since equal entries stay fixed and unequal entries give the third. This is a coordinate description of the derived permutations. Externally 0,t,s now have the same names 0,1,2. In these coordinates

    C(x,y)=(2x−y,x),          Jx=−x,
    D₀(z)=z+y−x,             W₀(z)=z−x−y,
    D=x−y,                   W=x+y.

The transformation identities on the plane extend to the full star because both sides fix its orthogonal complement. Direct substitution gives

    D C = D,      W C′ = W,       D S = J D,       W S = W.

The old construction U=(W,D) thus reads the ordered total on one arm and the ordered total with one lead exchanged on the other. For that second placement, interchanging the two original slots gives the very same transformation. This accounts for the entire first value, including its nonzero cases.

## 3. Why this placement is selected by one local obligation

For an output q say that it can update itself through C if there exists a function k on its values with

    q(Cp)=k(q(p))   for all nine p.                             (2)

This is the [F15](../../../ArkenOS/qntm-oblsk/obelisk/spec/F15/text.md) preservation test q ⊢ q∘C. It implies all repetitions by induction. Neither the form of k nor which output passes is prescribed.

### A unique three-class record without any calibration

The F19 action is exactly

    00, tt, ss fixed
    ts → 0t → s0 → ts
    st → 0s → t0 → st.

Either projection of an arbitrary bijection on nine inputs has three readings with three preimages each. If (2) holds then k³=identity on those readings. There is a fixed reading since C has fixed inputs. A permutation of three objects of order dividing three with a fixed object is identity. Thus q is constant on each cycle. Each nontrivial cycle already fills one whole class. All three fixed points must form the remaining class. This partition is precisely D, up to renaming.

The reflected crossing selects W by conjugation. The two partitions meet in singletons. Hence a device that carries one self-updating reading for each placement has exactly the pair (W,D) up to independent output renamings and exchange of wires. There are 2·3!·3!=72 such devices among 9!=362,880, with no sign calibration. If the same merger is used on both arms via F, the second test automatically follows from the first. The 72 reduce to 12 since both labels then share one renaming. This is where the distinction between a shared rule and two arbitrary encoders matters.

### One placement with calibration

Assume (1) and (2) for **either** output. M cannot qualify, since M(t,0)=M(0,t)=t while D(t,0) and D(0,t) differ. N therefore carries D and (1) fixes its names. Thus N(ts)=s and N(st)=t. For each fixed nonzero N, the already assigned single-input rows consume the two possible nonzero M readings. Losslessness leaves only zero for M on ts and st. In fact M is symmetric everywhere by (1), the two opposite rows and the diagonal tautology.

    U(t,s)=(0,s),      U(s,t)=(0,t).

[Placement.firstCannot, Placement.forced and Placement.inhabit](Probe.lean) prove the conditional result and exhibit a simultaneous witness on the three-symbol domain. Calibration is restricted to that domain. Extending it to the excluded fourth profile would contradict injectivity since Jr=r.

This forces those two rows and the full second projection. It leaves two options for M(tt), M(ss). Both exist. If the same merger is used on both arms so N(x,y)=M(x,Jy), then M(x,y)=D(x,Jy)=W(x,y). The full table is unique. Requiring a separate reading for C′ also selects it. No associativity axiom is used.

### The negative control

The [previous primitive rival](../confluence-01a2915b/Rival.obl) first applies

    (x,y) ↦ (x,T_[Tᵣx,x] y)

then uses the derived gate. The subscript is binary otherness. This reversible step leaves both single-input axes untouched and reverses the second live label when the first is live. It gives ts↦s0 and st↦t0. It fails (2) on both outputs. Its second output is 0 at both 00 and ts. The next crossing keeps 00 at 00 and sends ts to 0t, whose second output is s. Even retaining the single predicate “the total is identity” is insufficient to select the good gate. On this rival, the first output vanishes exactly on the diagonal, so it already detects that predicate. The missing distinction is between the two nonidentity totals.

The existence of a self-updating arm is a real additional condition. A device permitted to consult the entire pair can always update using U C U⁻¹. Global Markovianity therefore does not imply (2). Without calibration or a common merger, a single autonomous arm need not force symmetry of its partner. For example (x,x−y) is reversible and the second value persists while the first names the original slot.

## 4. The first output cannot hide order through an admitted crossing

Now use the [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) question about identical suffixes and the [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) quotient. On the two opposite orders the result is universal under (1), even without a special gate.

    C(t,s)=(0,t),    C(s,t)=(0,s)
    M(C(t,s))=t,     M(C(s,t))=s.

A single crossing and a single transverse comparison distinguish the two orders. If the initial M was silent on both, this is a shortest distinguishing continuation. The [F14](../../../ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md) claim of mechanical equality fails whenever that continuation is admitted. Keeping ordering in trace separately may already be required even if the continuation is forbidden.

For the derived gate there is an exact account of the reappearance of the distinction.

    (M,N) after C  = (M−N,N)
    (M,N) after C′ = (M,N−M)
    (M,N) after S  = (M,−N).

These follow by substituting the external label coordinates. The first output alone at two cuts recovers N=M−M′ and hence the entire input. There are three possible N for a given M. In a menu of binary comparisons an additional two bits are necessary in the worst case, attained by comparing the new reading against t and s. For the restricted opposite pair one bit suffices. [Native whole-input receipt](native/next.receipt.json) · [Restricted pair](native/lost.receipt.json).

There is still an exact reflection statement. Since S C S=C⁻¹ and M S=M, one has M Cᵏ S=M C⁻ᵏ. Mirroring the continuation along with the input keeps the reading equal. F21 compares the *same* suffix. A reflected experiment and a mechanical equivalence are different requirements.

## 5. Which continuations preserve the separation?

The left and right independent cyclic relabelings X,Y are implemented by applying Tᵣ Tₜ internally to the respective factor. This advances its name by one. For the derived gate, either input rotation can be propagated through either output without reading the other. The first label alone updates under rotations by adding the net two increments. The second updates by their difference. A second direct proof uses just the first input. If M is sufficient for its own update under X, then M(x,y)=M(M(x,y),0) forces M(Xx,y)=X M(x,y) by the single-input law. Iterate from x=0 to force M=x+y. This is the content of [Placement.transport](Probe.lean) applied to the generated three-cycle.

| Authorized suffixes, derived gate | Classes needed for M | Classes needed for N |
|---|---:|---:|
| Independent rotations | 3 | 3 |
| C alone | 9 | 3 |
| Independent rotations and C | 9 | 3 |
| Also allow J on one input | 9 | 9 |

These are the numbers of distinct observable futures of the ordered inputs. The last turn transfers one coordinate into the other up to sign, so a single output at two cuts suffices. There are no invented clocks. The cuts are successive compositions of permitted operations.

**Stronger statement for arbitrary records.** Under both independent rotations any future equivalence on the nine inputs is translation-invariant. Its class of 00 is a subgroup H, and the remaining classes are cosets, by translating equivalent pairs. The only proper nonzero subgroups are lines in the two-dimensional ternary plane. Invariance under C requires an invariant line. Since C has order three and a line has only two nonzero vectors, its generator must be fixed. The only such line is the diagonal. The sole intermediate quotient is therefore D. Adding either a one-leg J or the reflected crossing eliminates that line. Only the constant and the fully distinguishing records remain. This proof does not assume balanced labels.

Thus for independent rotations plus C, even the weaker requirement that **one output have fewer than nine distinct observable futures** forces the same second-port selection on calibrated devices. A first output invariant only at this cut can still require nine states for reuse. All 21,147 partitions were checked independently in [the sweep](native/sweep.log).

## 6. Why the earlier four-state crossing behaves differently

The earlier [four-state encounter](../encounter-01a2915b/Report.md) selected the two crossing directions in a cyclic four-state reading using its own additional assumptions. The frozen [FourStates.Bq](../../obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean#L123) uses C(x,y)=(2x−y,x) modulo four. The old [three-color encounter](../encounter-to-closure-dec18/Bridge.md) gives the same formula modulo three. The following extension assumes a finite abelian label group A and that crossing formula. It makes no claim that every such carrier is supplied by F7.

Let σ=x+y, δ=x−y. For A, write kA for the image of multiplication by k and A[k] for its kernel. Admit all independent translations and C. The three exact indices are

| Question | Answer |
|---|---|
| How many input pairs share a given attained (σ,δ)? | c = size of A[2] |
| How many future states does reading σ require? | size of A times size of 4A |
| How many values can the finest reusable record identifying every swapped pair retain? | h = size of A/4A |

**Proof of the first two.** A collision of (σ,δ) has simultaneous difference (a,−a) with 2a=0. Conversely every such difference is invisible to that pair of readings. Under C the new sum is σ′=3x−y=4x−σ. The combined record (σ,σ′) is therefore equivalent to (σ,4x). All combinations of σ and 4x occur. Under independent shifts by a,b this record changes by (a+b,4a). Under C it becomes (4x−σ,3·4x−4σ). It predicts every suffix. Both coordinates are necessary since the empty suffix and one crossing recover them.

**Proof of maximality.** Any mechanical equivalence identifying every swapped pair must identify all pairs with equal sum. Indeed translating the equivalence (a,0) ∼ (0,a) kills every difference (a,−a). Crossing this difference produces (3a,a), with sum 4a. Translation and transitivity now identify every pair whose sums differ by an element of 4A. Conversely σ modulo 4A respects swap, translations and C, the last acting by negation. It is the finest possible such record. [Placement.stable, maximal, twoReads and twoCost](Probe.lean) check the algebra over an arbitrary integer module. The index counts follow by counting finite fibres.

The largest order-blind record and the smallest sum memory have product |A|². There is a second sharp tradeoff. Doubling on A[4] has kernel A[2] and image contained in A[2]. Thus

    h = |A[4]| ≤ |A[2]|² = c².

Full reversibility of the sum-and-difference pair forces c=1. It then forces h=1. A nonconstant reusable record blind to every swap is impossible in that regime. Conversely, a reusable order-blind record with h values forces at least ceiling(√h) completions per attained sum-and-difference pair, and at least ceiling(log₂ c) extra binary readings to recover the input. A label enumerating each fibre attains this information bound when arbitrary binary probes are admitted. Cyclic four, and its direct powers, attain h=c².

| A | c | h | Sum memory |
|---|---:|---:|---:|
| Cyclic 3 | 1 | 1 | 9 |
| Cyclic 4 | 2 | 4 | 4 |
| Two binary factors | 4 | 4 | 4 |
| Cyclic 6 | 2 | 2 | 18 |
| Cyclic 8 | 2 | 4 | 16 |
| Two cyclic 4 factors | 4 | 16 | 16 |

In the four-state crossing the complete sum evolves by negation without knowing orientation. The pair (σ,δ) loses the simultaneous half-turn. That loss concerns the proposed two readings. The four-state crossing itself is reversible. A single extra bit distinguishing x from x+2 repairs the pair. In the three-state crossing no half-turn is lost. The price is that a same-suffix crossing can reveal the orientation again.

## 7. What is left at the boundary

There are two physically distinct contracts. If a boundary must hand one complete three-valued reading to a next contact which can apply F19 without consulting its partner, then the ordered total is forced on that lead. The other lead is order independent at the cut, and the preceding active support test follows. If both placements must be available on separate leads, even the labels of the full operation are fixed up to renaming. If only the joint record needs to remain Markovian, the matched rival is still allowed. Neither an unoriented interface nor the absence of a global clock decides the permitted continuation set.

The next discriminating test is to isolate a single output and ask whether its value after one input crossing is determined by its present value. A collision between two preparations with the same present reading and different next readings refutes that claim for that output. For the second arm, the two states 00 and ts already expose the matched rival. Full certification requires all its fibres. This is a test of the boundary's information routing. It does not infer probabilities, wave functions or a coherent implementation.
