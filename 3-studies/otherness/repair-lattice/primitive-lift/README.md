# What the comparison laws force

[Interactive signed histories](index.html) · [Lean audit](axioms.log) · [Replay](replay.log) · [Exact experiments](experiment.log)

**One positive event fixes an entire interaction law under frame symmetry. Its signed action still needs memory. Even a complete signed action can leave absolute orientation undetermined.**

Here are the quantifiers. For every nondegenerate binary alternating profile space, a deterministic partial actor law natural under changes of comparison frame has only five possible restrictions to ordered positive pairs. One live changing event forces the F18 turn on the whole positive orbit. For **every** multiplication-preserving signed implementation of all turns in finite rank r ≥ 4, there exists **one** F19 rewrite family carrying 2^r different signed actions at the same unsigned endpoint and firing parity. Finally, for coherently selectable exact signed-axis swaps, one orientation bit is necessary and sufficient for uniform absolute sign recovery in the closed apparatus below.

## 1. Admission, enactment and actor selection

Read [F2](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F2/text.md), [F7](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F7/text.md) and [F8](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md) literally. Form V from binary sums of rows of a symmetric silent-diagonal comparison D. The bilinear B is well defined since any zero row sum pairs to zero with all generators. It is alternating by cancellation and nondegenerate since evaluating a nonzero profile finds a generator that detects it. A positive pair exists. The four elementary profiles are 0, a, x, a+x on its plane.

The map T_w(y) = y + B(y,w)w is an involution preserving B by expansion. Thus it can be used as a **mathematical change of coordinates** before anyone can execute it. This distinction avoids assuming the very gate at issue. We work on the generated space. An application retaining a distinguished subset of raw anchors can have fewer allowed changes of frame.

### Exact classification on positive contacts

A partial permission A(a,x) and a deterministic target output R(a,x) are indexed by an ordered actor and target. The actor is retained. Assume that permission is invariant under every simultaneous T_w and that the output of a permitted contact transforms by T_w as well. No linearity, injectivity, comparison preservation, or behavior on silent pairs is required here. No hidden clock or other state is available to break the symmetry. These are extra operational conditions.

| Restriction to B(a,x)=1 | Output | B(a,output) | B(x,output) |
|---|---|---:|---:|
| Denied everywhere | undefined | — | — |
| Erase | 0 | 0 | 0 |
| Copy actor | a | 0 | 1 |
| Idle | x | 1 | 0 |
| Turn | x+a | 1 | 1 |

**Proof.** The transvections act transitively on ordered positive pairs. For any nonzero a,b there is a w pairing positively with both. Choose separate witnesses and, if neither works for both, add them. A positive pair a,w can be interchanged by T_(a+w). Two such steps send a to b. With b fixed, any two positive partners t,y can be matched by T_(t+y) if B(t,y)=1. Otherwise first turn t by b and repeat. This proves transitivity constructively. Thus a single permitted positive event licenses all of them. For the output, every turn silent to both inputs fixes both. Hence it must fix the output, which lies in their plane. More explicitly the only allowed output pairings with probes orthogonal to a are zero or those of x. In the second case the missing component is a multiple of a. Nondegeneracy leaves precisely the four displayed outputs. Transitivity fixes the same expression everywhere, and each expression is equivariant. [Admission.orbit, localMenu, forced](Admission.lean).

Consequently, for a given positive witness, a contact that occurs, changes its target and stays positive with its actor is **necessary and sufficient** for universal positive turning in this model. The witness may be a single permitted test. Observing a permission in a model does not schedule an event in the world. Listing outputs in order (updated target, retained actor) produces [F19](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md). The choice of port order is explicit.

Each restriction matters. Permit nothing to remove occurrence. Use the identity to remove motion, actor copy to remove remaining positivity, and turn on only one named positive pair to remove frame symmetry. For the last example the other positive pairs can be idle even when every pair is permitted. These countermodels share the whole original comparison table and all recursive XOR answers. Even reversible admissible dynamics need not realize the turn.

**Sharp repair.** To identify which of the five policies is present, three binary probes are necessary since four possible codes do not suffice. Read permission, then compare the output with the two inputs, giving a fixed default on denial. For just the positive-turn predicate the conjunction of those responses is enough if arbitrary Boolean summaries are free. The [native policy panel](contact.json) counts the elementary probes. This is the information cost of diagnosing a policy.

### Extending to silent contacts and choosing a direction

The positive theorem does not decide silent updates. For example, one can add a to every silent x other than 0 and a and leave 0,a fixed, retaining positive turns. This is a frame-natural permutation for each actor. Rank four supplies an independent silent pair where it differs from F18.

For a total target law preserving all comparisons at fixed actor and respecting frame changes, exactly two policies survive, universal idle and the F18 turn on every input. Indeed comparison preservation implies injectivity. For each b silent to a, the law commutes with T_b, so the output and input have identical fixed-point status under T_b. They therefore have identical pairings with all such b. By [Probe.hidden](Probe.lean) their difference is zero or a. Preservation between two targets forces a common toggle rule, either no change or precisely B(x,a). Transitivity transports any nontrivial actor to all nonzero actors. The zero actor is idle. The proof uses no finite dimension. One positive test of B(output,x) recovers the whole law by the actual Obelisk fibre theorem. [Probe.dichotomy and recover](Probe.lean) · [native experiment](admission.json).

An **unordered** positive pair cannot select its own actor equivariantly. T_(a+x) interchanges the two and preserves the unordered input, fixing neither candidate. [Admission.anonymous](Admission.lean). One marked endpoint, or a choice of ordering relative to two physical leads, repairs precisely this twofold ambiguity. A frame-invariant scalar alone cannot designate either endpoint. A named actor was already available in the ordered theorem. No schedule among unrelated contacts follows from these results.

## 2. A forced orientation defect inside the crossing law

Now supply the ability to use all directions, repeated turns, and a signed observable realization. This is an additional model. It is motivated by the Pauli reading of F8 and uses the same phase convention as [BinarySign](/Users/will/Developer/obelisk-v7/core/Obelisk/Readings/BinarySign.lean). An unsigned permutation of profiles is itself an exact implementation of the abstract algebra and requires no signs at all.

Take Hermitian Pauli representatives P_x with P_x P_y = i^c(x,y) P_(x+y). Exchanging the order adds 2B(x,y) modulo four. A lift of a turn sends

    P_x ↦ (−1)^s(a,x) P_(T_a x).

Preservation of multiplication gives the sole additional constraint used by the proof

    c(x,y) + 2s(a,x+y) = c(T_a x,T_a y) + 2(s(a,x) ⊕ s(a,y))    mod 4.

No choice of the individual lift signs is prescribed. [Defect.Lift](Defect.lean) states exactly those two identities. A concrete inhabitant for two qubits uses P_(u,v) = i^(u·v) X^u Z^v with integer dot in the exponent and U_a = (I+iP_a)/√2. On a positive pair U_a P_x U_a† = iP_a P_x. [Model.keep](Model.lean) checks all 4,096 triples on the four-dimensional binary space by kernel reduction. [Model.sharp](Model.lean) applies to **every** lift in this instance.

### A three-test identity

Write S(w,x) for the sign bit accumulated in chronological word w on input x. Let Δ(u,v;x) = S(u,x) ⊕ S(v,x). Choose nonzero independent silent a,b and choose x,z with B(x,a)=0, B(x,b)=1, B(z,a)=1. Such a configuration exists in any symplectic basis of rank at least four. Then

    Δ(aa, empty; z)
      ⊕ Δ(ab, ba; x)
      ⊕ Δ(a(a+b), (a+b)a; x)  =  1.

For the square, T_a swaps z and z+a. Their product changes order, which contributes the extra 1 since they anticommute. Hence the first term is 1+s(a,a). For the silent swap the difference is s(a,b) by additivity of s(a,·) on a⊥. The last term is s(a,a+b). Those three s terms cancel. [Defect.triangle](Defect.lean).

The first test can be replaced **without changing its value** by Δ(aaz,zaa;a). This is two adjacent F19 rewrites

    a a z  →  a (a+z) a  →  z a a.

The two remaining tests are single silent F19 swaps. All three comparisons now preserve the entire endpoint and the firing parity on every input. The first-firing yes/no function is also unchanged, since the scheduled span is unchanged. For the double move any extra two firings by a cancel. These are fixed comparisons of words, with no assumed execution cost for physically moving a wire.

**Sharp rewrite distance.** If some silent adjacent exchange changes sign, one crossing suffices. Otherwise the displayed double move must change sign. No single active rewrite preserves the whole firing parity. On u,v with B(u,v)=1 its local parity before the rewrite is B(x,v), after it is B(x,u), and their difference is B(x,u+v). Prefixes are invertible, suffixes see identical labels. For the canonical rotations all silent pairs commute as operators, making two necessary. Thus two crossings are sufficient and worst-case sharp. This counts crossing replacements between schedules, not calls of a physical gate.

### The full memory theorem

Let r=dim V ≥ 4. For every lift there is a single F19 family of schedules with identical identity endpoint, first-firing function and entire firing parity, yet **exactly 2^r different signed actions occur within that common record**.

1. Close the detected witness by appending a common reverse schedule. Its unsigned endpoint becomes identity and its sign difference stays nonzero. Differences at equal endpoints are additive by cancellation in the multiplication identity, so the gap is a nonzero functional f.
2. Concatenation of paired identity loops adds their gaps. Surrounding both by the same actor t pulls back the gap to f∘T_t. If f(t)=1 their sum is exactly x ↦ B(x,t). Nondegeneracy and a common positive witness propagate this construction to every direction d. Every pair remains related by actual F19 moves and has equal firing parity. [Defect.every](Defect.lean).
3. Concatenate baseline blocks, each offering one equivalent replacement. Make one such block for each basis functional, and independently select its baseline or replacement. All the words lie in one rewrite family. Their gaps from the baseline exhaust the dual. Even the multiset of actors is unchanged in the paired endpoints of the construction. [Orbit.common and exactPrice](Orbit.lean) alternatively produce a common baseline indexed by all vectors at once, and invoke Obelisk on that family.
4. Conversely, for equal unsigned endpoints the sign difference is additive. It is determined by its r values on a basis. Thus the endpoint plus r sign bits always decodes the signed transformation, which composes under arbitrary later signed turns. [Orbit.linearGap and basis](Orbit.lean).

The first-firing function here means whether any turn fires, as in the [three-record study](../../synthesis-3e80-ports/Theorems.md). It does not include the first firing time, a wire log or the actual schedule. If a complete word and its lift convention are retained the signs can be recomputed. This theorem prices the information lost by the specified quotient.

![One F19 family and the sign readouts of four basis probes](orbit.svg)

In the pictured example four blocks use a dual pair a,z for each of X₁,Z₁,X₂,Z₂. Each block chooses aa zz or z aa z. Their difference is B(·,z) for the canonical lifts. [All words and probe profiles](orbit4.json). For the first qubit alone XXZZ sends X to −X and ZXXZ sends X to +X. Both return the unsigned input. The [native basis panel](basis4.json) requires all four supplied probes. With all fifteen nonzero probes there are 840 minimum unordered bases by direct enumeration.

**Independent classical and signed costs.** The earlier four-turn loop b,a,a+b,a with B(a,b)=1 changes firing parity by B(·,b) and returns every label. Prefix it as needed, then use the new blocks to vary the signs independently at fixed parity. A common full-span suffix can fix the first-firing function without removing any difference. With just the endpoint and that function retained, the joint firing and signed target has 2^(2r) possibilities on a worst fibre, costing 2r bits. The construction checks 256 combinations for two qubits. The different parity classes need not belong to one rewrite orbit.

**The dimension threshold is real.** In rank two, choose each signed turn to act as minus its transposition matrix on the three nonidentity Pauli axes. These determinant-positive signed permutations preserve the oriented Pauli product and compose according to the underlying permutation. No sign memory is needed there. For a fixed conventional Pauli basis any two lift choices for a given turn differ by a linear sign, so there are four choices per actor. Exhausting 64 choices gives 4 with no endpoint ambiguity, 4 with sign determined by endpoint and firing parity together but not endpoint alone, and 56 with four independent sign possibilities at fixed endpoint and parity. See [finite closure](experiment.py).

## 3. The absolute sign is a different resource

The signed action is conjugation on observables. It is unchanged on replacing a unitary by any global phase times that unitary. A coherent choice between idle and the same operation promotes that phase to a physical relative phase. The contact permission in §1 does not supply this choice.

On the elementary plane fix signed Pauli axes X,Z. The turn by their sum swaps their unsigned labels. Supply the stronger signed swap U X = Z U and U Z = X U on a qubit. Comparing the four entries gives

    U = u M,       M = [[1,1],[1,−1]],        |u|² = 1/2.

This uses a two-dimensional unitary realization and a fixed signed frame. If exact involution U²=I is also required, 2u²=1, so U=±H. These elementary reductions are checked in [Orientation.swap and sheets](Orientation.lean). The full-menu signed obstruction of §2 warns against imposing every unsigned relation as an exact signed relation.

**Two physical countermodels.** In both worlds allow all profile permutations from the previous section, ordinary H, signed basis permutations, basis preparation, measurement and classical feedback. The extra resource under test is a coherently routed lift, with bypass exactly identity. We restrict other operations to rational matrices up to a common branch scalar, allowing clean reversible logic. There is no other orientation reference.

* A controlled H gives the sign on one fresh definite eigeninput by a Hadamard test, preserving the eigeninput. That qubit, rotated by the rational quarter turn if needed, is a returned reference.
* A controlled exp(iπ/4)H has the very same conjugation on every observable, even signed observables. Its selected block is (1+i)M/2. The entire routed gate has entries in ℚ(i). No exact conclusive sign history exists because √2 is outside that field. An ordinary uncontrolled H is already rational up to a scalar. Even admitting additional projective Pauli turns has a blind realization, since (I+iP_a)/√2 is rational over ℚ(i) up to a scalar. If controlled versions of those extra turns are supplied, choosing the common phase exp(iπ/4) also puts their entire routed entries in ℚ(i).

The second controlled gate squares to i on its active arm. If exact controlled involution is imposed, it is excluded. A different obstruction survives that imposition.

### Unknown involution and the exact repair

Allow an arbitrary nonempty family of controlled selectors with signs η_i ∈ {0,1}, selected blocks (−1)^ηᵢ H. The input data have H eigenvalue (−1)^d. The rest of the experiment has rational matrices up to a common scalar per refined branch. A known family of extra controls over ℚ(i) works too for the obstruction. The parameter stays fixed between uses. Test any selector on the data. The two output path weights before normalization are 1 ± (−1)^(d+ηᵢ). Thus the entire accessible relative record on this finite family is

    R(d,η)_i = d ⊕ η_i.

This is also an upper bound for exact distinctions of arbitrary adaptive procedures. Compare (d,η) with (1−d,1−η). Use the unnormalized input eigenvectors (1,−1±√2). The two initial inputs are conjugates, and every selected unitary on one branch is conjugated to its counterpart on the other branch by √2 ↦ −√2. Bypass entries are unchanged. On any common finite outcome history, strip common branch scalars, multiply and sum. Every final coordinate remains conjugate. Its zero status is therefore identical. This is [Orientation.branchPair and obstruction](Orientation.lean) with the [field lemmas](../path-record/Anchor.lean). A zero-error wrong answer must vanish on every terminal history separately. Almost sure stopping cannot hide a successful answer entirely at infinite time. Probabilities of some nonconclusive observations may differ. This is a zero-error statement.

For any advice tag A on the selector settings, Obelisk yields

    exact absolute sign recovery  ⇔  A(η) ≠ A(1−η) for every η.

Necessity follows from those collisions. Sufficiency follows from the relative record and the attained decoder. One named selector sign attains the minimum of **two tag values**. This particular finite repair is executable by a single test regardless of the other signs. The [native three-selector case](calibration.json) has exactly three one-probe solutions. Any odd parity of selector signs would work as a supplied tag. Even parity cannot. A known h reference can calibrate a selector in one use while being returned, which connects the tag to [the reusable-program theorem](../reuse-law/README.md).

A sign label cannot turn an uncontrolled channel into a routed unitary. With only projective access, H and −H are operationally identical and even a fully described ordinary H supplies no new coefficient over the free gates. The one-bit price presupposes an actual coherent sector in which the relative sign acts.

## 4. Exact cost for an arbitrary unknown coherent phase

**Single-selector theorem.** Keep the coherent selector diag(I,u M) with a fixed unknown u on the circle |u|²=1/2. Use the rational apparatus above with no other coefficient source. Let S be a nonempty promise of u values. A successful call budget n means every promised setting and sign has a positive conclusive finite history with at most n calls. The constructed zero-error reader eventually succeeds almost surely by offline retries. Unlimited copies of the unknown gate as a *description* or controlled calls to a different phase reference are not allowed.

Put K=ℚ(√2). Let I(S) be the ideal of polynomials in K[X] vanishing on S. If this ideal is zero, recovery is impossible. Otherwise take its monic least-degree nonzero element G. Write σG for coefficient conjugation only, keeping the actual argument u fixed.

    Exact recovery  ⇔  (σG)(u) ≠ 0 for all u ∈ S.
    Minimum live-history selector calls  =  deg G   whenever feasible.

**Upper obstruction from any adaptive protocol.** Track a positive terminal coordinate on input (1,−1−√2). Strip common nonzero branch scalars. It starts with coefficients in K. Every selector entry is constant or linear in u. Rational gates and basis tests form linear combinations. After n calls the coordinate is a polynomial F(u) of degree at most n. Its paired coordinate on the positive eigeninput is (σF)(u), even for complex u. The zero-error condition gives F ∈ I(S). Positive success requires a coordinate with (σF)(u) nonzero at each demanded setting. Euclidean division by G shows G divides every such F, proving the lower bound and the obstruction. The same reasoning applies without a uniform call bound, since any live finite branch supplies a nonzero polynomial. The [Lean polynomial proof](Phase.lean) shows that different live branches at different settings collapse to one least-degree polynomial with no increase in degree. It works with two coefficient embeddings into a common field.

**Attaining recipe.** Write G=A−√2 B with rational polynomials A,B. On S one has A=√2 B and σG=2√2 B, so B never vanishes. Prepare the amplitudes (B,A−B) by a common signed sum of monomials. More explicitly, clear a common denominator, use one index slot per unit of integer coefficient, and prepare a power-of-two uniform index by H gates. Flag unused slots. Compute the exponent, requested output bit and sign reversibly. In round j enable the selector on a fresh target zero exactly when the slot exponent is at least j. The active arm's zero-to-zero amplitude is u. Uncompute the enable each time without reading the index. Apply the coefficient sign, write the output bit, and erase the slot-derived workspace by its inverse computation. Postselect all selector targets zero, the used branch and the index returned to its uniform state. There is one common normalization and exactly deg G selector rounds. The output is proportional to the known positive H eigenvector. A failed offline attempt touches no data. Success has strictly positive probability at each setting, so repeated independent attempts eventually succeed there. The [rational reflection reader](../reuse-law/README.md) then reads fresh signs with this returned reference. The cost here is the least possible conclusive path budget, not a worst stopping time or a mean.

**Complete classical repair classification.** Any nonzero polynomial has finitely many roots, all algebraic here. Thus no infinite promise can be repaired by finitely many classical labels. For a finite algebraic promise, G is the product of the distinct monic minimal polynomials over K. Associate to each setting its minimal factor m. Conjugation is an involution on those factors.

| Factor pattern | Exact unrestricted calibration price |
|---|---|
| A transcendental point, or m = σm for some point | Impossible even with a singleton tag fibre there |
| No self-conjugate factor and no represented opposite pair | One tag value |
| No self-conjugate factor but at least one represented opposite pair | Two tag values |

Indeed, a finite tag fibre works exactly when it contains no factor together with its conjugate. Different roots of the same irreducible factor can stay together. The conflict graph is a disjoint union of complete bipartite graphs on paired factor classes and isolated vertices. Assign the two sides different bits independently on every component. Conversely each opposite pair is an Obelisk collision requiring different labels. The assumption of a finite promise of one unknown complex scalar is essential. The arbitrary graphs of [more general program menus](../program-dimension/README.md) do not contradict this classification.

Examples with r=√2:

* S={1/r,−1/r} has opposite linear factors. One bit reduces the cost to one call.
* S={(1+i)/2} has minimal polynomial X²−X+1/2 over K, fixed by conjugation. A label cannot restore access.
* S={1/r,(3+4i)/(5r)} has G=(X−1/r)(X²−3rX/5+1/2). Its conjugate has neither actual root. No calibration bit is required, but three selector calls are necessary and sufficient on a live history. The second point alone requires two calls.

The last example shows why counting unknown settings alone can give the wrong answer. The degree counts algebraic conjugates that an operational zero must also kill.

## 5. How far execution has been derived

A transvection with a fixed actor is linear. A succession of fixed actors on one profile stays linear. If two variable profiles can meet and return their values on separate leads, the derived turn on an ordered frame gives

    T_(a,0)(t,b) = (t ⊕ ab, b).

Retaining the actor gives a reversible Boolean product update. The [earlier placement proof](../descent-test/Turn.lean) also handles nonzero actors using more coordinates. Thus one nontrivial comparison interaction has computational force once operand routing is supplied. Nothing in the primitive XOR syntax schedules two dependent operands on those leads. In particular the classical reversible map does not certify a coherent implementation with no leaked path record. A basis permutation and the same permutation followed by a copied output in an inaccessible register agree on all basis labels and differ on a superposition. The [inverse-loop test](../descent-test/Proof.md) diagnoses that distinction. A controlled coherent selector in §§3–4 is an explicit change of regime.

This explains three separate meanings of orientation. An ordered actor is a marked endpoint of a positive contact. A signed observable frame records the signs with which a schedule transports generating observables. An absolute reference fixes the phase of a coherently selected lift against a bypass. A label repairing one is not automatically a physical implementation of the others.

The [admission counterexample](../../admission-01a2915b/Proof.md) shows why preserving the completed crossing need not fix intermediate ports. The [incidence study](../../incidence-memory-01a2915b/Proof.md) distinguishes immediate and delayed arm access. The [return study](../../return-01a290db/Report.md) tests whether the receiving family can return its comparison. We supply neither named hidden access nor a forced return in the primitive argument. Our added symmetry is under **all** transvections of the generated space, stronger than relabeling raw anchors alone. Restricting the actor set or keeping a hidden context changes the orbit proof. [F20](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md) leaves scheduling open, and [F22](/Users/will/ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) identifies state only after specifying permitted futures.

The [preceding saturation theorem](../parity-map/README.md) begins with a retained program and no further meter. The new scalar calculation concerns acquisition before that cut. A successfully prepared absolute reference answers all future requests. Without it, the supplied program promise and the probability demands of the previous theorem still matter. The conditional transfer to the [even-ring sign construction](../path-record/README.md) uses its named sectors and routing assumptions. No claim that the binary algebra alone produces a Hilbert space, an apparatus, a clock or physical interactions follows.

## 6. Proof and reproduction boundary

Run `./replay.sh >replay.log 2>&1` inside this folder. Lean 4.36.0 runs with one worker and warnings as errors, writing local modules only. The imported [transvection results](/Users/will/Developer/obelisk-v7/ObeliskV6/Analysis/Propagation/Transvection.lean) are used as mathematical symmetries. [Obelisk recovery](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean) is applied directly to admission, future signs and calibration. [Canon queries](canon.sh) precede the study. The unrelated scale and entanglement obstructions in the crossing search supply no premise here.

| New Lean module | Reports | Scope |
|---|---:|---|
| [Probe](Probe.lean) | 11 | Total law dichotomy and one-test decoder |
| [Admission](Admission.lean) | 7 | Partial positive orbit, output menu, forcing, no anonymous actor |
| [Defect](Defect.lean) | 19 | Sign identity, contextual crossings and every linear gap |
| [Orbit](Orbit.lean) | 6 | Common representative family, sharp separation and basis decoder |
| [Model](Model.lean) | 7 | Actual rank-four multiplication, signed lift and countermodels |
| [Orientation](Orientation.lean) | 10 | Axis constraints, conjugate adaptive histories, selector calibration |
| [Phase](Phase.lean) | 4 | Least annihilator, divisibility, finiteness and branch collapse |

[64 axiom reports](axioms.log) · [full replay](replay.log) · [71 prior native receipts](fixtures.log). The replay includes the earlier Anchor module compared with its original output. The final phase audit and examples were appended after the first six modules completed. [Audit script](audit.py) checks all named declarations and the allowed axiom list. No Lake build. [Finite experiments](experiment.log) and [exact scalar examples](phases.log) are independent checks. Native records use one common ID where the computed observations coincide. Every checked request includes an expected SHA-256 and has a second local implementation result. The [factor experiment](factor.json) uses a conflict pair ID in verification only, never as an operational setting label.

The all-rank proof uses the existence of a symplectic basis for finite nondegenerate alternating B, seen by splitting off one positive plane and iterating on its orthogonal complement. The Lean lower bound takes the resulting four witnesses explicitly. The general Pauli realization, the physical implementations, the sharp replacement count, the degree accumulation and synthesis argument, the classification by irreducible factors, and the interpretation of prices in bits are written deductions. The finite rank-two classification is exhaustive computation. The matrices, label prices and successful path counts have different units and should not be added. This study makes no historical priority claim.
