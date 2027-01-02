# What the signed compiler kept and what it lost

**Use the December 12 exchange terms as the source language and the newer boundary declarations to specify what an implementation must preserve.** A fixed-width signed program is a useful implementation for some boundaries. It cannot implement all the exchange programs, even when users ask for just one output bit.

I compared the executable [ob](../native/ob) and [dual backend](../native/mirror.py) with the historical [axiom](../../forcing/axiom/Axiom.lean#L14), [execution terms](../../forcing/execution/Terms.lean#L8) and [computation formulas](../../forcing/computation/ChargeCircuit.lean#L10). The larger [design sketch](../native/README.md#L51) discusses other operations. The signed compiler does not implement all of them. The comparison concerns the permitted operations inside each language. Python, Lean and the Swift engine have wider capabilities.

## What changed

| Question | December 12 | Signed prototype |
|---|---|---|
| What is a value? | A port in a model of the exchange law. Three distinct ports force an infinite carrier. The separate charge network uses three active charges. | An n-cell word with two binary masks and phase modulo four. At a sealed boundary, the running value can be a smaller record. |
| What is a program? | A finite tree of variables, constants and S(a,b,x). All three slots can contain expressions. [Substitution](../../forcing/execution/Terms.lean#L24) preserves the meaning. | A menu of fixed left and right words around one live input, optionally dual. Sequences compose. A computed answer cannot directly become a new anchor. |
| How does it run? | [Clean compilation](../../forcing/execution/Capacity.lean#L74) writes an answer into a blank, preserves inputs and restores scratch given a frame, prepared registers and at least one live control reference. The [same table](../../forcing/execution/Capacity.lean#L117) without that capability fails. | [Executable compiler](../native/ob#L87) produces compact sign updates, witnesses for missing distinctions and, for small dual examples, state tables. |
| What is equality? | Equality of ports supports arbitrary substitution. The historical studies also analyze partial information and restricted detectors. | Equality after every permitted future sign test. Adding a new action can invalidate earlier merges. |
| What is the resource? | Wires and scratch ports. One port can take infinitely many values. [Residual memory](../../forcing/execution/Residual.lean#L34) matters for reversible computation. | Bits for a fixed observable contract. Discarding the original before a later extension can be irreversible even when the original actions were reversible. |
| What is supplied? | A substantial universal law and a distinct triple. Computation separately supplies reference roles, wiring, shared inputs and hidden assignments. | X and Z masks, phase and its multiplication rule, width, sign readout, menu, optional dual. These choices deliver an exact algorithm and specialize the theory. |

The [one-axiom study](../../forcing/axiom/README.md#L28) describes the law as a proposal. I have not assumed that bare otherness uniquely selects it, that its nondegenerate models have exactly the historical quantum interpretation, or that three active charges alone provide reversible hardware.

## The same two exchanges can cost three states or lead to unbounded memory

Fix three distinct ports i, o, e. Write d = S(i,o,e). Keep just the yes/no observation “is the answer o?” Allow every port as a starting value. The actions are ordinary terms.

    A(x) = S(i,o,x)      fixes i,o and exchanges e,d
    B(x) = S(e,d,x)      fixes e,d and exchanges i,o
    C(x) = S(i,e,x)      uses a different pair as anchors

[The original fourth-port theorem](../../forcing/axiom/Axiom.lean#L46) gives the two swaps. I proved the following conclusions directly from the historical law in [Orbit.lean](Orbit.lean).

| Permitted actions | Exact number of distinguishable states | Reason |
|---|---:|---|
| A alone | 2 | It fixes o and is reversible. Only the current yes/no answer matters. |
| A and B | 3 | The classes are o, i and all others. A leaves the classes unchanged, B swaps the first two. Reading now and after B suffices. |
| A, B and C | Infinite | A and C alone already generate infinitely many different return times. |

[Three classes](Orbit.lean#L25) is an equivalence for every finite action sequence. All classes occur since o, i and e exist. [Forward](Orbit.lean#L53) transports the historical free progression to arbitrary named ports. Starting at o, repeating A then C gives distinct positions f(0), f(1), …. Applying C then A exactly n times returns f(n) to o and cannot return any other f(m) to o. [No finite record](Orbit.lean#L83) can preserve all these answers. The proof uses neither a numerical chart nor unrestricted new constants. At horizon 2N primitive steps at least N+1 states are required, by the same prefixes.

**Concrete instance.** In the harmonic example take i = ∞, o = 0, e = 1, d = −1. A negates, B reciprocates and C sends x to 2 − x. Inputs 2 and 4 agree forever with A and B. One C sends them to 0 and −2. The forward pair adds 2 and the reverse pair subtracts 2. The numbers illustrate the proof.

**Executable comparison.** In [compare.ob](compare.ob), named_view uses J for i, −J for o and I for every other port. The identity action and dual implement A and B on those three records. This encoding preserves the declared yes/no experiments. It throws away the difference between e and d. The current compiler reports four states on the unrestricted 16 words. Three are used on the promised encoding. This is a reason to support declared input domains. C breaks the abstraction for every finite representation, even with a different encoding.

Under the more generous menu of all fixed anchor pairs, [no_merge](Comparison.lean#L89) shows that every single nonconstant binary detector suffices to separate every pair of ports in one suitably chosen step. Restricting the menu is what makes compression possible here.

## Translating computation into exchange

The [historical network](../../forcing/computation/ChargeGate.lean#L28) describes NAND by constraints on three active charge roles and four private ports. Its [two-charge obstruction](../../forcing/computation/Binary.lean#L43) applies to networks of disequality and pins. It does not rule out other operations on bits.

Here is a translation of those Boolean formulas into exchange expressions. Choose i for true and o for false. Use e as a third reference. For Boolean inputs u,v, the intermediate port S(u,e,v) equals i exactly when both inputs equal i. The historical [switchTerm](../../forcing/execution/Diagonal.lean#L22) sends i to o and every other port to i. Hence

    NAND(u,v) = switchTerm(S(u,e,v))

[Comparison.lean](Comparison.lean#L23) implements the translation, taking a variable to a variable, a reference to a fixed port, and each join to this term. [same_answer](Comparison.lean#L67) proves that the charge network admits an encoded Boolean answer exactly when the translated term evaluates to the same encoded answer. The proof covers arbitrary formula depth and valid frames. This translates the external function. It does not identify the hidden charges with internal ports.

[clean_bit](Comparison.lean#L78) combines this with the historical truth-table compiler and clean execution theorem. Every Boolean function of finitely many inputs has a clean single-output implementation under the specified control assumption. In particular, take each next-state bit of a fixed finite signed machine, with the action fixed or encoded as additional bits. Extend unused bit patterns arbitrarily. Each function can be expressed this way. This is a representability result, with no efficiency guarantee, proof of the Python parser, or construction of a closed reversible loop that discards old inputs.

## What the signed machine can do

1. **Exact storage price.** For a fixed menu of two-sided products and a sign read, the [one-step proof](../native/Probe.lean#L50) reduces arbitrary futures to the current sign and linear probes. Over all signed inputs the [minimum](../native/Results.md) is 1 + the binary rank of the probe rows. Dual changes the formula. The fresh [compiler run](ob.log) and [independent partition refinement](test.log) give 4, 8 and 16 states as the menu grows, hence 2, 3 and 4 bits.
2. **A concrete counterexample before erasure.** With only Z · W · iX, the compiler merges I and iZ. Asking for W · X would expose different signs. It reports the missing bit. Once the input is erased the example cannot tell which original occurred.
3. **Boolean readout.** On one cell with x,z as two raw input bits and phase zero, applying −I then dual gives 1 XOR xz. The [tests](test.py) check every input against all six assignments of the charge roles and the port term. Exhausting the action group gives 64 fixed-side transformations with 8 possible Boolean readings. With dual there are 128 transformations and all 16 readings. These counts rely on this encoding.
4. **Why a gate readout is different from wiring.** At fixed width every straight-line action sequence has form L · D^b(W) · R. D is the involutive automorphism exchanging X and Z. Move each D past the constants to get this form. Every word has fourth power I. Squaring a macro removes D, so eight repetitions always restore the input. Even before the state count matters this rules out compiling the nonrepeating forward pair into one fixed signed macro. An external controller that stores additional information changes the model.

## Design consequence

Keep the unrestricted ternary expression as source syntax. Make permission to use an input as a live anchor explicit. Let a boundary specify its input domain, visible questions and allowed continuations. The compiler must justify a compact representation against those declarations. It should distinguish a proved finite encoding, a proved unbounded requirement and an unresolved case. The signed backend is one fast case. Signed phase and coherent control still need explicit realization data. A matching Boolean function alone says nothing about phase, costs or physical equivalence.

## Reproduce

From this study directory run `bash check.sh` and `python3 -B test.py`. The first command uses Lean 4.36.0 with the existing v6 libraries and places local compiled dependencies under obj. The second uses the signed compiler on fresh examples. [Proof output](proof.log) · [Dependency log](rebuild.log) · [Input program](compare.ob) · [Machine output](ob.log) · [Test results](test.log). The new theorems are conditional on the assumptions in their signatures. The Python tests illustrate the results and do not verify the entire compiler.
