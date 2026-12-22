# Can internal readings certify the elementary operation?

## December 17 cross-session decision

This thread can isolate what is identifiable about an operation from observations made with the same charges. [Actuality](../Otherness-Actuality/Distinguishing.md) separates a static table from a performed act. The [internal observer](../charge-observer/README.md) cannot see a common change of frame. The [instrument comparison](../physical-minimality/README.md) warns that common answers may conceal different physical states. The [reciprocal record](../reciprocal-records/README.md) asks what each participant retains. Here the participants remain available as controls. We certify the visible action on a separate target.

The [earlier three-use result](Action.md) assumed that each elementary output lay in the span of the inputs and tested equality of initial and final target labels. The result below removes that restriction and the equality test. It adds a silent-input calibration. The two sets of premises differ.

## Two uses and one comparison

Work in a nonzero binary space with nondegenerate alternating comparison B. The available labels are all nonzero vectors. F_a is any deterministic map on those labels, with the same map used on every invocation, no extra state, and unchanged controls. Assume

    B(a,t)=0 implies F_a(t)=t.

For every ordered pair a,b with B(a,b)=1 and every active t, compare a with the target after applying a then b. Demand

    B(a,F_b(F_a(t))) = B(b,t).                                  (2)

The right side is an input comparison, measurable on a separate preparation. Only one final bit is read per trial. We assume the readings and preparations are available. The statement does not imply that one trial suffices.

**Theorem.** Under this calibration, (2) is equivalent to F_a(t)=t+B(a,t)a on the entire active space. The same conclusion holds if one appends a final a before reading. There is no assumption of linearity, injectivity, name independence, confinement or motion on positive inputs.

**Proof.** If F_a(x)=F_a(y), the two final readings agree for every allowed b. Thus B(b,x+y)=0 for every b positive to a. These b span the space. Pick one such b₀. Every vector silent to a is the sum of b₀ and another positive partner. Hence x=y by nondegeneracy. The argument works with either test length.

Every F_a therefore preserves its own comparison bit. Silent targets are fixed. A positive target cannot land on a silent one because the latter already maps to itself. This makes the optional last a invisible to the readout.

Take B(b,x)=1 and write y=F_b(x). For any a silent to x and positive to b, the first update fixes x. Test (2) gives B(a,y)=1. In particular we may take a=x. For any u silent to both x and b we may also take a=x+u. Subtract the two readings to get B(u,y)=0. Thus y is confined to the plane of x,b. Explicitly, decompose any probe p as B(p,b)x+B(p,x)b plus a vector silent to both. Because B(x,y)=B(b,y)=1, the readings of y and x+b agree on all three summands. Hence y=x+b.

Conversely, under exchange, writing z=F_a(t) gives B(a,F_b(z))=B(a,z)+B(b,z)=B(b,t). A final a keeps this reading. This proves both claims.

**Distinguish the costs.** Two elementary uses certify the update through the family of readouts. Enacting the full action of a+b still needs three uses in the earlier fixed-sequence model. For example on the triangle, starting at a+b, two uses a then b end at b, while three return the original target.

**A quantitative obstruction.** For N states including zero, one collision F_a(x)=F_a(y) with x≠y forces at least N/4 failed trials. If x+y=a, all N/2 allowed b separate x,y. Otherwise independent rows give N/4 choices. For each such b the final bits coincide and the demanded bits differ. This bound diagnoses collisions only.

## Verification and the next question

The proof is written. [Finite check](readout.py) and [log](readout.log) enumerate all 729 calibrated plane tables for both tests. In dimensions four and six the program checks the separation count for a representative controller, every candidate positive output after the injectivity deduction, and the exchange predictions. It does not enumerate all larger tables.

**Deleting the silent calibration.** Injectivity survives the deletion, so in finite dimension only permutations need be considered. On the three active labels the checker exhausts all 216 triples of permutations. Exactly three satisfy (2). Besides exchange, assigning controller 1 the turn of 2, controller 2 the turn of 3 and controller 3 the turn of 1 also passes, as does the opposite cycle. These are physically distinct at the level of the named input-output table. For example applying controller 1 to target 1 can yield 3 instead of 1. One self-test resolves this ambiguity on the plane.

**Next test.** Does overlap of comparison triangles force the correct controller assignments without the silent calibration? The first unresolved size beyond the plane is 15 active charges. Distinguish a changed visible action from a hidden implementation delivering identical labels. The latter is outside this model.

[Follow-up](Calibration.md) resolves the 15-charge question with explicit counterexamples and a sufficient set of additional readings.
