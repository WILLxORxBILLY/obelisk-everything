# Exclusive availability, Force and the exact compositional geometry-to-logic compiler
**January 1, 2027.** This directly resolves the *semantic* compositional merge left open by [GEOMETRIC-LOGIC](GEOMETRIC-LOGIC.md). It also formally separates physical occurrence and source continuity from logical address reuse. No new native word is proposed.

## 1. The interface question
In the actual synchronized constant-scale six-phase stock, G(i,j) is defined exactly for i−j≡2 mod6 and then returns i−1 modulo 6. Inputs are encoded as Z_(3x), x∈{0,1}. The seven-product AND construction has three candidate outputs:
- F0=Z0 precisely when x=0;
- F1=Z0 precisely when x=1,y=0;
- T=Z3 precisely when x=1,y=1.
Exactly one result is **admissible** for every input. Since all candidate terms are formed through actual positive-comparison law, no separate Boolean AND or external selector evaluated x and y to choose the branch. The proof is of the legal partial evaluator, not of continued physical firing, delivery or custody.

The remaining problem is F12's joint answer: when can those different expressions stand for one reusable logical output? A mere claim that their values are the same cannot justify erasing the distinction between their source histories. We separate occupancy encoding from relational addressing.

## 2. Theorem A — exact exclusive merge using original otherness, and its irreducible occurrence bit

Let a finite bank of candidate output roles have actual availability bits p_i∈F₂, with sum p_i≤1 on all attained cases; fixed label b_i tells whether role i is a false cell Z0 or true cell Z3. If there is an available candidate, its logical answer is the associated bit. The exact joint output is
  e=XOR_i p_i,
  b=XOR_(i:b_i=1) p_i.
This is free `other` alone in the original XOR/AND **gate-count** model: no paid `change` is needed for the exclusive union once the p_i are genuinely obtained. Proof is the one-hot condition: all empty gives (0,0); one true gives (1,1); one false gives (1,0). An external selector, OR gate, real numerical operation or assumption of a weighted average is not necessary for the logical output. In the seven-node AND this is e_0=p_F0 XOR p_F1, e_1=p_T. The two output flags are one-hot when completion is attained.

**Sharp distinction:** if zero candidates are possible, all three outcomes (no result, false, true) need exactly three record values (two bits in a binary register). A single truth bit cannot tell a real false answer from no answer; one additional distinction is necessary. If completion is independently guaranteed, e=1 is fixed and a single truth bit suffices. This is F16's nonempty-fibre requirement made concrete, not a claim of actual completion from legality.

If two active branches can occur, XOR is not OR; an all-zero case and an even-overlap case can collide. Exclusivity is load-bearing. Do not introduce duplication or reinterpret nonoccurrence as false. A physical realization may need to pay for the acquisition of p_i and for maintaining the unique-output promise, separately from the zero paid Boolean products in this merge.

## 3. Theorem B — exact semantic compositional quotient, and its boundary

A branch forest is composed with a successor by allowing a logical operand to refer to the *unique available candidate phase*. Assume the declared future menu asks only phase-defined G operations, their availability, and subsequent logical values. It neither names nor reads the identity of a candidate source. Then two completed candidate records with the same phase, even if their source positions differ, have identical answers and definedness for all such successive operations. Proof: for any other operand phase j, G(i,j) is a partial function solely of i,j, including its refusal, so equality propagates under every legal operation, recursively through every finite word and forest. This is a direct F21/F22 continuation criterion for the actual six-phase geometry. A logical operand may refer to the class of the available expression, and the class has exactly the required phase. If a future operation can address one physical candidate role but not another, the proof no longer applies: equality of source-blind phase may conceal an attainable future distinction, and that addressing must be part of X and its required record.

There is a physical **implementation** question left. A semantic logical reference is not automatically a joint physical port. The obtainable implementations include:
- querying/targeting one known live candidate (requires an available selection/reference);
- trying every appropriate candidate contact under a declared nonconsuming service, observing whether one occurs;
- providing an actual common physical path/interface whose exclusive alternatives preserve the phase.
The theorem does not grant any of those. On the same-grade stock a single K-only term cannot implement the union of the two false witness supports: that union has three cases, not a subcube. Thus an unconditional straight-line product alone is provably insufficient; the original Force/cover mechanism and permitted phase-only addressing are the substantive reduction. This is not an extra canonical native word.

If one uses no coalescing/selector at all and explicitly addresses every ordered candidate pair, exact accounting is simple: with m and n possible live addresses in the two inputs and every pair jointly possible and required, a fixed pair-only contact panel must contain all mn pairs (each omitted pair has an admissible case whose only live input pair is never contacted). One live pair suffices logically; the available source binding decides the real price. Adaptive queries or genuine shared address mechanisms fall under different contracts. This explains why semantic optimal generation of one output is not equivalent to equally cheap executable allocation.

## 4. A linear-size compiler into the six-phase geometry
Given a conventional Boolean circuit of s gates from AND and NOT, use the following two fixed gate templates, preserve inputs for fan-out as a declared permitted reuse, and after each gate take the source-blind exclusive-output relation of §3. Every actual logical input/output is phase 0 or3, i.e. it has the same native grade and different sheet. Therefore the gate templates compose uniformly with no change of encoding or external phase bit.

AND(A,B): the seven geometric product nodes of GEOMETRIC-LOGIC, unique admitted result F0,F1,T. Merge the two false candidate flags by other; completion is their XOR with the true flag. 
NOT(X):
- true branch G(X,Z4), then G(previous,Z3), then G(previous,Z2); on X=Z0 the successive phases are 5,4,3; on X=Z3 the branch is refused.
- false branch G(X,Z1), then G(previous,Z0), then G(previous,Z5); on X=Z3 the successive phases are 2,1,0; on X=Z0 the branch is refused.
Exactly one branch returns a canonical phase; each has three contacts and no supplied numerical normalization.

Induction over a circuit's topological order now proves exact logical computation for all inputs. At most seven listed product nodes per AND and six per NOT, plus the exclusive merges and actual acquisitions/address costs separately. On each valid input the AND template requires at most three positive productions (all attempted guards and missing branches remain part of the work contract), NOT three. The compilation is explicit and uniform linear in circuit size for fixed arity. It still represents the dataflow as a semantic source-blind interface; it is not a linear-time physical circuit simulator before real selection, observation, fan-out and merge costs are proven.

**This is the architectural reduction:** universal Boolean *semantic* computation in the synchronized regenerative six-phase geometry follows by permitted products and an exclusive logical quotient expressible with original `other`/Force alone. A circuit does not need a separate real-number normalization instruction or externally supplied Boolean AND to compute its permitted answer. The earlier exponential parity separation was for constant-output product witness forests with no interstage quotient; the compiler with reusable source-blind cover interface evades that limitation by composition. That is precisely where a reusable computational substrate must be stronger than a fixed collection of static distinctions.

The original typed `.obl` compiler and actual real/native contact implementation are still to be linked. A physical memory architecture has to accomplish the declared shared addressing, protected regeneration and output observation. Do not equate a correct semantic circuit, an available action and an enacted event. No claim of quantum universality, finite-energy hypercomputation, or an actual device.

## 5. Exact verification
[exclusive-compiler-verify.js](exclusive-compiler-verify.js) checks the canonical AND/NOT cases, generates 256 deterministic 64-gate networks of independent input and previously generated wires, and compares every output to ordinary Boolean evaluation across 4,096 complete input assignments and 262,144 gate evaluations. Fixed seed and all logic explicit. Every merge requires exactly one actual result in the finite model; failure or multiple candidates causes an error. These checks test the semantic cover implementation, not physical output delivery or a newly compiled native engine. The general inductive proof, necessary phase-only menu condition and impossibility of a pure product merge are the exact claims.

Next: use native interpreter/Lean where available to verify compilation of the finite guard and flags, then try deriving genuine readable output occurrence and source-blind port reuse from the original contact/control mechanisms. Overlay the actual two-path gravitational-wave manuscript only with an explicitly valid comparison of its gate, restoration and timing interfaces. Share this with Blueprint, entropy, hidden return, Origin, the Claude framework/language lines and the existing original complexity work as a common proof target, preserving their stronger independent objectives.
