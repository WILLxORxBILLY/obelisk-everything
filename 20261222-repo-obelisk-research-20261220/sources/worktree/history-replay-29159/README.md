# One executable history on the original four profiles

[One turn](Trace1.obl) · [Five turns](Trace5.obl) · [Core request](Trace5.core.json) · [Digests](verified.json) · [Proof](Machine.lean) · [Kernel log](Machine.log) · [Checker](check.py) · [Closure](closure.json)

## Contract

The existing [policy](../concord-29159/Policy.obl) permits ab, bc, ac, ab on 00, 01, 10, 11. The previous [history](../concord-29159/History.obl) gives the updates as columns. Use the supplied constant one, two initial readings x,y and one external selector s per tick, zero for A and one for B. The output is one bit, one for b and zero for a. The policy never needs c. The environment executes A(x,y)=(x,x+y), B(x,y)=(x+y,y). Addition is XOR.

## Execution

Encode memory 1,2,3 as (u,v)=00,10,01. Initialize v=xy and u=x+v. At every observation expose a=u+v and b=1+a. Reuse a as an input to the next update. Simultaneously set

    u' = v + s a
    v' = u + s (1+v)

At s=0 this swaps u and v. At s=1 it gives (u,1+u+v). Applied to valid codes these are precisely the transpositions (2 3) and (1 3). Both right sides use old wires. A sequential overwrite of u before computing v' would change the machine.

Each generated .obl file and Core request comes from one ordered list of wires. Only the checker receives the reference columns. The raw graph including output at time zero costs 1 AND and 3 XOR initially, then 2 AND and 5 XOR through the next output per tick. The constant is an input. At time zero a=x, so replacing u+v by x saves one XOR. The recorded graphs retain the unsimplified expression. These are implementation counts. Host I/O, hashing, truth-table enumeration, proof checking, and recovering the design are outside the gate count.

For a word of length L the streaming implementation uses two persistent memory bits and constant temporary workspace, with L updates and L+1 outputs. Keeping a trace on disk takes linear space. The finite truth-table tests enumerate 4 times 2^L input words. They are not the streaming implementation.

## Construction and proof

Start with four world-memory pairs. Breadth-first closure adds (00,3) and (00,2). It visits six pairs and checks two successors each. Group by memory to obtain {00,01}, {00,10}, {00,11}. The procedure reconstructs the cover of this policy given its initialization and updates. It does not search for an optimal policy. A running instance stores a code and never enumerates the cover.

Machine.lean incorporates the existing reachCover theorem and instantiates it with the actual Boolean equations. The invariant is a valid code and either world 00 or the code assigned at initialization to the current world. The proof checks initial inclusion, allowed output, and preservation under both letters. Induction extends this to every finite word. The Lean file proves these formulas, with correspondence to the generated graphs tested separately.

## What the observation preserves

From 00 compare histories AA and BA. Both end in 00. AA ends in memory 1 with output b. BA ends in memory 2 with output a. The present profile annihilates this pair in the sense of perp. The action separates it. At the same world histories BA and AB end in 2 and 3 with the same action a. One more A preserves that equality of actions, whereas B sends them to 2 and 1, separating them. The current output therefore cannot replace memory.

With equal probability on AA and BA conditioned on initial 00, the final world has zero Shannon entropy and the action has one bit. Under a fixed history both are deterministic. Force records support without these weights. In particular the fixed world permits both a and b even when one particular execution chooses a definite action.

[Light inquiry](../Obelisk-light-and-cell/light-inquiry/INQUIRY.md) separates material arrangement, illumination and appearance. Here world, supplied word and observed action are independently declared. [Backreaction](../observatory-20261219/reconstruction/derivations/horizon/counterreading.md) requires an explicit coupling and an observable calibration. Here the world update has no memory or output input. Changes to the memory alone cannot change the next world at fixed selector. Return at 00 with different memory is evidence of history dependence. This model contains no metric, propagation law or physical curvature observable.

## Language audit

[All 32 definitions](../concord-29159/Lexicon.md). The actual trace programs use model, case, read, other, change, prove and force. The initial profile coordinates derive from port and compare in Policy. The supplied unit realizes bit(1). The two updates implement the effect of branch on the turn permutation of the three labels. The History reference uses covers. The induction checks reuse of the memory under the two letters. Both permutations are reversible. The world partition targeted by compile would require a single memory for each world, which fails at 00. The remaining vocabulary is defined in the linked dictionary. No additional signed, physical or asymptotic operations are implicit in the circuit.

Run python3.12 -B check.py from this folder. Check the proof with ELAN_TOOLCHAIN=leanprover/lean4:v4.36.0 lean -j1 -DwarningAsError=true Machine.lean. The Core requests include expected digests for replay with ../obelisk-core/obelisk run on standard input.
