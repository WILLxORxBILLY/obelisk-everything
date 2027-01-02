# The active three-defect return forces a missing operation

[Rotate the exact paths](index.html) · [Verification and sources](Evidence.md) · [Kernel proof](Probe.lean) · [Signed extension](Signed.md)

**Verdict.** The named Obelisk rules do not entail active three-defect return. In the shared reversible wiring below, there is an exact obstruction even when a router can change the interior record. On a finite closed set of definite port states, the number of starts that emit 1 cannot exceed the number of failures visible with one further comparison. The bound is sharp. With an untouched workspace at the XOR, a single active success forces a specific second start to fail, with no finiteness hypothesis.

## 1. What is being asked of the boundary

The frozen [Primitives](../../obelisk-v7/core/Obelisk/Primitives.lean) specify the interior field, exterior sites, boundary and two-setpoint admissibility. They do not specify a gate on amplitudes. Here H denotes the complete reusable state shared by these port calls. Identifying that state with a particular interior-field implementation would require an extra realization map. The symbol h below labels a state, never a height.

* [F14](../../../ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md) requires the chosen equality to be established before substitution. Mechanical equality compares all authorized continuations. Trace equality retains required ports. Matching a survivor is weaker than either test in general.
* [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) gives the reversible turn from [F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md). [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) takes (a,z) to (Tₐz,a) and preserves the ordered total transformation by conjugation. On triples the braid relation follows from TₐTᵦz = T_(Tₐb)Tₐz. This establishes an equality of two crossing words. It does not identify the two fusion trees or stipulate how alternative histories combine.
* [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) tests a trace by Qₕ(t) = view(ht). [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) takes the quotient by equal futures. We admit one fresh blank call and its output as a continuation. Where repeated or inverse calls are used below they are named explicitly. If both directions for each input label are admitted, equality of futures preserves the output and the next equivalence class. The inverse identities descend to that quotient. Thus the same arguments apply to closed mechanical states in that regime.

Use the zero-neighbor branch from the [aligned three-defect wiring](../complete-01a2915b/Proof.md#2-remove-the-known-mixing-gate-from-the-local-recoupling) and its [original checker](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/two-defect-fusion/triple_check.py). Keep the port order and remove the assigned Hadamard. The zero controls remove the neighbor phases in this branch. The original checker concerns a particular coherent realization. We test which rules suffice for its return.

Let U be **any bijection** of {0,1} × H and G its inverse. The two ports use the same U, same blank convention and literally the same current h. No reset, extra register, global clock, metric, chosen phase or outside controller is used. Start x = y = 0. Each displayed operation receives the preceding output.

    G(0,h) = (a,k)          U(0,k) = (y,t)
    (a,y,t) ↦ (s,y,r)       s = a XOR y
    G(s,r) = (x',m)         final output (x',y,m)

The frozen [square law](../../obelisk-v7/core/Obelisk/Readings/PortRecovery.lean) on a nonzero charge gives exactly (y,a) ↦ (y,a XOR y). The [central word](../../obelisk-v7/core/Obelisk/Readings/ClosureMemory.lean) flips the alternative on either end. Their application here requires the specified label identification and admitted wiring. The basic route has r=t. For the stronger test allow any r=ρ(a,y,t), even if ρ loses information. In the reversible examples each ρ at fixed a,y is a permutation.

Activity means y=1 somewhere. Complete return requires x'=0 and m=h for **every** h. We will weaken it to x'=0 and equality of just the next forward blank response. Cuts order a composition. They assign no durations.

## 2. The conservation equation

Define b(h) as the output bit of U(0,h) and a(h) as that of G(0,h). All counts are over each member of one finite closed H exactly once.

1. If a=0 then U(0,k)=(0,h), so y=0. Hence y ≤ a and the XOR is ordinary integer subtraction s=a−y.
2. Since U(0,m)=(s,r) whenever x'=0, a successful next-response test requires b(h)=b(m)=s. This holds regardless of how r was made.
3. The number of h with b(h)=0 is the number of arrows from the blank slice back into that slice. Counting the same arrows by their targets gives the number with a(h)=0. Therefore Σ b = Σ a.

Let Y count emissions of 1. Let N₊ and N₋ count b−s equal to +1 and −1. Let E count starts for which x'≠0 or b(m)≠b(h). Let F count exact failures. Then

    Y = Σ (b−s) = N₊ − N₋
    E ≥ N₊ + N₋ = Y + 2N₋
    Y ≤ E ≤ F.                                               (1)

This includes emissions on failed starts. Exact finite closure and one forward response suffice. Both directions of the implication in step 2 are not required. [Lean](Probe.lean) checks the local implications. The summation is a written double count.

The bound is sharp at every Y from 0 to d=|H|. Flip the label at Y chosen states, leave it untouched elsewhere, and use the bare route. Each chosen start emits 1 and fails on x. For **successful** active starts A we also have A ≤ d−F and A ≤ Y ≤ F, so A ≤ floor(d/2). The two-start construction below, in disjoint copies plus silent fixed states, attains A=F for every A up to that limit.

A uniform mixture over complete closed starts gives P(y=1) ≤ P(one-probe failure). The same follows for mixtures of whole reversible devices sampled independently of a uniform start, keeping each device fixed for the run. More generally the count uses only equal means of b and a. A measure invariant under U on an unbiased label times a workspace measure suffices, by counting flux through the blank slice. Arbitrarily selecting the favorable starts breaks the inference. On any finite sample of full runs the pointwise identity gives the bias correction E ≥ Y + Σ(b−a) + 2N₋. The forward and inverse probes refer to separate preparations of the same start.

## 3. Two actual turns attain the bound

Use the [mixed ports](../reference-01a2915b/Boundary.md) 14, 15, 16. Their pairwise sums give A=45, B=46 and A+B=56. Parity of overlap gives Bpair(A,B)=1. The sum 23 exchanges the survivors 13 and 12. The extra mixed port 24 distinguishes those survivors. The exchange and the choice of a readable reference plane play different roles.

Encode a called label l and the shared bit h by (1⊕l)A + hB. This is a declared port chart. On coordinates (p,q), T_A sends (p,q) to (p⊕q,q). T_B sends it to (p,p⊕q). Apply T_A then T_B, keeping both actors available. In the F19 crossing convention the word of actors B,A followed by the target moves to the transformed target followed by B,A. Feed the transformed target to the next port using the declared slot wiring. Both actors remain accounted for.

    U(l,h) = (l⊕h, 1⊕l)       G(l,h) = (1⊕h, l⊕1⊕h).

[Star.obl](Star.obl) generates the plane from the comparison table, [Turns.obl](Turns.obl) evaluates the chart and inverse, and [Return.obl](Return.obl) carries the shared bit through all uses. The inputs below are ordered (x,y,h).

| Start | G on x | U on y | Square | G on x | Exact return |
|---|---|---|---|---|---|
| 000 | 101 | 111 | 011 | 010 | yes, active |
| 001 | 000 | 001 | 001 | 000 | no, silent |

The two starts agree at the visible survivor. They even agree on the entire final pair (x',m). But the second start changed its workspace. A fresh blank would have replied 1 at the original second start and replies 0 after the run. This is an F14 mechanical failure with a named F21 witness. Two states are minimal for an active success, since with one state the only active gate flips the label and fails. That one-state flip itself can be enacted by T_A on B+lA.

This chart is an example of admitted wiring. The obstruction above quantifies over all U, so it does not depend on the origin, particular demands, or a preferred ordering of A and B.

## 4. The exact lost distinction on the bare route

Take r=t. Suppose start h succeeds actively. Then a=1 and s=0. Reversing the final call yields U(0,h)=(0,t). Consequently G(0,t)=(0,h), and t≠h because a(h)=1. Starting at t now gives

    G(0,t)=(0,h),   U(0,h)=(0,t),   s=0,   G(0,t)=(0,h).

This is a silent failure. The two different starts land at the very same (x',m)=(0,h), distinguished only by y. The map h↦t is injective. This proof needs no cardinality bound. One inverse blank call distinguishes the starts immediately. Under finite forward-only reuse, section 5 supplies a separating word.

By [recovery on fibres](../../obelisk-v7/core/Obelisk/Recovery.lean), the retained pair cannot decode the starting state. One extra binary observation is necessary in the presence of any such active success. It is sufficient on **all** inputs. Retain y, apply U to (x',m), undo the XOR, apply G to (y,t) and U to (a,k). This gives the original h. [Lean](Probe.lean) verifies the collision, impossibility and decoder for arbitrary H. Recoverability is a statement about information. Running this inverse undoes the output as well. It does not supply autonomous restoration while retaining a useful emitted label.

There is also a complete normal form for silent universal returns with r=t. If a=0 then y=0 and the output workspace is k. Success requires k=h, so (0,h) is fixed. Otherwise G(0,h)=(1,k). Universal success excludes y=1. Write U(0,k)=(0,t). Starting at t forces k=t by the preceding fixed-point case. Thus U(0,h)=(1,k) and U(1,k)=(0,h), with (0,k) fixed. Conversely every such disjoint collection of swaps works, with any permutation on the remaining label-1 slots. Choosing j moved blanks, their distinct fixed partners, then ordering the unused slots gives

    Σ_{0≤2j≤d} binom(d,j) (d−j)!² / (d−2j)!.

The values at d=1,2,3,4 are 1, 4, 18, 120. The [exhaustive check](computations/scan01/stdout.txt) classifies each individual gate as well as checking the totals.

## 5. How far a moving record can hide the failure

Draw i→j exactly when U(0,i)=(0,j). Each vertex has at most one predecessor and one successor. A start emitting 1 has no predecessor. If it passes the weak test, step 2 forces an outgoing edge. At any successor j, a(j)=0, y(j)=0. Passing there forces another outgoing edge. A path from a source cannot enter a cycle because that would give two predecessors. Thus either a failure occurs or all these vertices are distinct forever. The theorem **Active.escape** in [Probe.lean](Probe.lean) proves injectivity of this infinite orbit from universal weak return and a single emission. Distinct sources have disjoint paths. A terminal vertex reached by an edge necessarily fails.

In particular the obstruction applies when each blank iteration stays in a finite orbit, even if H itself is infinite. A fixed finite collection of registers initially holding finitely many binary profiles, updated only by F18, F19, otherness, reordering and fixed finitely many additional profiles, stays in their finite binary span. This remains true in an infinite ambient profile space. New independent inputs, unbounded storage or unbounded fresh port incidence require a separate proof of closure. No global clock or spatial recurrence is used.

**Sharp delay.** For d≥2 take H={0,…,d−1}. Use the following permutation.

    U(0,i)=(0,i+1) for i<d−1        U(0,d−1)=(1,1)
    U(1,0)=(1,0)                    U(1,d−1)=(0,0)
    U(1,i)=(1,i+1) for 1≤i<d−1.

Start 0 succeeds actively. With the bare XOR, start 1 fails. The first difference between starts 0 and 1 on forward blank calls comes on call d−1. No shorter forward word using either label separates them. Before then neither state can reach the last vertex in time to answer differently, since each call advances at most one position until that vertex. Conversely, following zeros from any source and its successor on a finite path separates them within d−1 calls. In this example the d starting states have distinct first-1 positions. Beyond the initial response, exactly d−2 of the subsequent individual blank responses are needed in that probe menu. They are nested threshold tests and k thresholds give at most k+1 intervals. The [Core and Local checks](native/core.log) verify those costs through d=8.

Now advance t cyclically only on (a,y)=(0,0). Starts 1 through d−2 return exactly and the last start fails on x'. This moves the unique failure to distance d−1. It also shows why the specific collision of section 4 is stronger than (1) and requires the bare wiring.

**An infinite exception with moving memory.** H is the integers. Use the following disjoint rules for U.

    U(0,h)=(0,h+1) when h≥0, otherwise (1,h)
    U(1,h)=(0,−1−h) when h≥0
    U(1,−1)=(0,0)
    U(1,h)=(1,−2−h) when h≤−2.

The four ranges partition both label slices without repetition. On (a,y)=00 set r=t+1. On 10 use r=−t. On 11 swap −1 and 1, fixing other t. On 01 use identity. All are permutations. For h>0 the middle call produces (0,h) and the route supplies (0,h+1)=U(0,h). At h=0 the first two calls give (1,−1) then (1,−1), so the route supplies (0,1)=U(0,0). For h<0 the first two calls give (1,−1−h) then (0,−h), so the route supplies (1,h)=U(0,h). Every start returns. Only 0 emits 1. The infinite ray 0→1→2→… never closes. This is an abstract reversible example with an unbounded workspace and additional transport. It is outside the fixed finite-span construction. [Direct check](native/routing.py).

## 6. What has been isolated

The F19 braid can hold exactly while the active recoupling fails. F21 permits a short test for the failure. F22 cannot quotient it away when the test is admitted. Under the stated finite shared wiring the relevant experimental signature is **more emissions than failures**, on a closed population. Neither observing a single good start nor witnessing a perfect visible survivor suffices.

**A matched control.** Keep G=U⁻¹ at both x calls. Change only the middle use to a different V on the very same workspace. Take U(l,h)=(l⊕h,1⊕h) and V(l,h)=(1⊕l,h). In image order 00,01,10,11 these are [01,10,11,00] and [10,11,00,01]. The route still leaves the workspace untouched.

| Start | G on x | V on y | Square | G on x |
|---|---|---|---|---|
| 000 | 101 | 111 | 011 | 010 |
| 001 | 000 | 010 | 110 | 011 |

Both starts succeed actively. This removes precisely the common forward law at the middle call. It breaks y ≤ a. The [exhaustive control](native/distinct.json) lists all ordered pairs passing both starts actively, using binary integer coding. Separately, restricting the original F18 example to its first start alone also passes. Equal wiring and closure of the tested starts are distinct requirements.

The [signed calculation](Signed.md) removes unitarity from the prior derivation and locates the relative minus sign. It still needs an additive law for indistinguishable alternatives. On a definite finite port, composing bijections or merely renaming their basis vectors cannot supply it. A violation of (1) rejects this execution model. It alone cannot uniquely diagnose quantum mechanics.
