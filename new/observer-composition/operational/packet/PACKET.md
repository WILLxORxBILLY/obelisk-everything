# The 512-phase packet · When a reusable quotient cannot run in place

[Data](data.json) · [Circuit](gates.txt) · [Native program](Packet.obl) · [Lean](Parity.lean) · [Rebuild](verify.sh)

**A perfect nine-bit quotient needs ten writable wires under a natural reversible gate set.** The obstruction survives arbitrary renaming and unlimited circuit length. One borrowed bit, even with unknown initial value, suffices and is restored. Across the full set of eight active addresses the same gate sequence can borrow an existing address bit if that use is permitted. Thus even the minimum additional storage depends on which variables may temporarily change.

## 1 · Fix the experiment before taking a defect

[F04](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba4/recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md) separates permission, definedness and change. [The recovered Force and F09 passages](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba4/recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md#L186-L279) compare possible answers on a fibre and then compress multiplication by a **signed answer**. [F10–11](https://github.com/WILLxORxBILLY/obelisk-everything/blob/324c6d2d/new/entropy-geometric-frontier-20261228/history/README.md) concern signed directions and simultaneous hidden readings. A time evolution is a separate input. Here is an exact test using those distinctions.

Use the first four columns of the [4,382-row packet](https://github.com/WILLxORxBILLY/obelisk-everything/blob/324c6d2d/new/entropy-geometric-frontier-20261228/signed/atlas/partition1.csv) and retain its 294 original names. Ignore the final column, a different repair experiment. The 286 inactive rows have mass 512 each, 269 positive and 17 negative. Each active name has 512 unit rows, half positive. The resulting signed mean, within-name mean-square residual and sum of its square-mean term and residual are $6/7,\ 4/147,\ 16/21$. These are weighted counts. No physical selection of an initial point is inferred.

Supply [the 512-bit cycle](https://github.com/WILLxORxBILLY/obelisk-everything/blob/324c6d2d/new/entropy-geometric-frontier-20261228/cycle/winner.txt) on each active name. Let $s_i$ be its bits modulo 512. Use sign $(-1)^{s_i}$ and code $Q_i=\sum_{j=0}^8 2^j s_{i+j}$. All 512 codes occur exactly once. The raw code uses the parity bit and eight original leaf readings, as specified in [Report 25, Control §1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/324c6d2d/new/entropy-geometric-frontier-20261228/action/Control.md). We use the packet rank only to index this balanced set of codes within each address. We impose this ordering separately. The required operation is a **command** advancing by one, with exact inverse. Inactive states hold. One common decoder reads the current name and sign. There is no other phase input or automatic clock.

Let $P_t$ project onto the record consisting of the name and the first $t$ bits of that window, $0\le t\le9$. Work initially on one active name with uniform phase. Compare multiplication $M$ by the current sign and pullback $Sf(i)=f(i+1)$ on functions of the phase. The defect of $M$ at $t=0$ is identity on the one visible direction. It vanishes at every $t\ge1$ since the sign is then known. In contrast the advance is unitary of order 512, so its defect is
$$
D_t=P_t-(P_t S P_t)^*(P_t S P_t).
$$

**Window law.** For $1\le t<9$, $D_t$ is the orthogonal projection of rank $2^{t-1}$ onto contrasts between windows that differ only in the last bit. At $t=0,9$ it is zero. For all names the rank is eight times the active-name rank.

**Proof.** On the first $t$ bits the compressed advance deletes the first bit and averages the next unseen bit fairly. This uses all $2^9$ windows occurring exactly once. Cells have equal mass. Its Gram matrix in normalized coordinates consists of independent two-by-two blocks with all entries $1/2$, grouping by the first $t-1$ coordinates of the requested window. Subtract from identity. At the two ends the induced action is a permutation. Name preservation separates the direct summands. [The exact computation](packet.py) builds all ten Gram matrices directly from joint counts.

At $t=0$ the visible name evolves perfectly under advance while the signed answer is completely hidden locally. At $t=1$ the sign is known but its successor is completely free on either current sign. At every $t<9$ each cell has all $2^{9-t}$ continuations of the remaining window, once each. Every nonconstant parity of these remaining answers is fair there by pairing with a bit flip. This realizes the F11 full cube in one specific experiment without assuming independent repeated draws. All later answers are determined at $t=9$.

Each stage $t<9$ has $286+8\cdot 2^t$ cells on the full packet. The semantic minimum under unlimited advance is exactly 512 states in one active address or 4,382 with every name, requiring 9 or 13 ordinary binary coordinates. One exact decoder suffices. Under arbitrary quantum states and a fixed channel for advance with sharp answers, two different classes are perfectly distinguishable after some common delay. The pulled-back two-outcome test is certain on one and impossible on the other, forcing orthogonal supports. Basis encodings and a permutation unitary attain that dimension with a single name-and-sign measurement, given lawful loading and those operations. No approximate, nondestructive multi-observer or arbitrary control claim is needed.

## 2 · An exact implementation condition beyond the operator test

Take $k\ge4$ writable classical bits. A command is a fixed finite sequence of NOT, controlled NOT and Toffoli gates acting on distinct wires, with arbitrary connections. Each target adds respectively a constant, one input, or a product of two inputs by binary disagreement. All $2^k$ physical words count. These are the only internal gate operations for this theorem. No extra scratch cell, external branch on hidden data or clock is permitted. The decoder and initializer must separately be available. A binary operation, if implemented this way, must first declare the **whole** joint input and output register, including any registers kept intact.

**Gate lemma.** Exactly the even permutations of the $2^k$ words are implementable.

Every gate exchanging a target bit under $d=0,1,2$ controls is a product of $2^{k-d-1}$ disjoint swaps, an even number. Conversely one may toggle a target by the product of any $k-2$ controls using a spare wire, restoring its unknown value. To toggle by $uv$ with $v$ a single control, toggle the spare by $u$, add spare times $v$ into the target, and repeat both operations. The net target change is $uv$. The recursive call with fewer controls may itself borrow the target, which it restores. NOT gates let any control test zero. This produces a double transposition on the four points of a coordinate plane. Use the two planes with axes $(1,2)$ and $(3,4)$, all other coordinates zero. They meet exactly at zero. Alternating the two double transpositions twice acts as a three-cycle, since the two disjoint outer transpositions cancel. Any ordered triple of distinct binary points maps to any other by an affine bijection. Translate the first point to zero, then extend the other two independent vectors to a basis. NOT and controlled NOT realize all such maps by elementary operations. Conjugation therefore gives every three-cycle. These generate all even permutations by pairing transpositions, with disjoint pairs expressible as two three-cycles by inserting the same intermediate transposition twice.

[Parity.lean](Parity.lean) proves transposition parity is intrinsic without assuming a permutation library, by peeling the action at one point off a swap word and reducing the identity case to a shorter one. It checks the resulting impossibility of equal even and odd words, and the borrowed-bit identity. Synthesis of all even permutations is the written construction. [hardware.py](hardware.py) checks elementary gate parities, the synthesized three-cycle and the family below through ten wires.

**Corollary for occurrence diagrams.** Fix a candidate partition into physical codes satisfying the shared occurrences, lawful loading, one decoder and all ties. Suppose each physical key acts on that *entire* register by these gates. Reindex any required actual inverse rows as forward graph pairs under the appropriate forward key. Then the exact extra condition is as follows.

1. The number of occupied codes is at most $2^k$ and each key induces a partial injection.
2. Whenever fewer than two input words remain unspecified for that key, the unique permutation completion must be even.

An arbitrary completion on two or more unused inputs can be adjusted by swapping two images. Conjugating a code numbering leaves the parity of a unique completion unchanged. Implement one even completion per key and its literal reversal for its inverse. This proves sufficiency when no equations on unobserved words couple different keys. If coherent identities on all words are required, demand **simultaneous** even completions satisfying those identities. Width in the former model is minimized over closed occurrence partitions satisfying both tests. A local wire restriction or partially observed output preventing specification of the whole register requires additional variables and tests.

### A closed formula including the last spare word

Suppose the observational quotient $Q$ with $m$ classes has a total permutation action for each key. Its distinct classes are distinguishable by common future observations. Permit initialization of one valid code per class, arbitrary common readout, and several codes per class. No other ties are imposed. Then $k$ writable bits suffice exactly when $m\le2^k$ and at least one of the following holds.

* At least two physical words are spare.
* Every induced permutation of $Q$ is even.
* There is one spare word and a class fixed by **every** key.

For the first case use two unused words with an exchange controlled by the sign of the semantic permutation. For the second, use the semantic permutation directly. For the third, duplicate the fixed class, using the sign to exchange its two representatives. Each construction is a group action since sign multiplies, so even full group coherence is attained. In the last construction the decoder identifies both codes with the fixed class. Insisting on the identical physical code whenever that class returns would change the contract.

Conversely the finite reached subset is invariant under each permutation. A reached code cannot represent two distinct classes, by the common distinguishing test. Its projection onto $Q$ has nonempty fibres, and each generator permutes the fibres bijectively. If all are singletons and there is at most one unused word, the physical sign is the semantic sign. With one spare and any multiplicity, exactly one class has two representatives. All generators must fix that class. This proves necessity without assuming canonical representatives.

**Individual synthesis fails even for every word separately.** On $m=2^k-1$ classes take $a(i)=-i$, $b(i)=1-i$ modulo $m$. Every word is a rotation or reflection. Rotations are even by odd cycle lengths. Each reflection has a unique fixed point and $(m-1)/2$ transpositions, hence is odd. Any one word can be implemented with $k$ bits, using its own fixed point if needed. Together there is no common fixed point since $ba$ advances by one. The joint machine needs $k+1$ bits. The first case is 15 logical values on a proposed four-wire register. No smaller logical set can fail at that width under this contract. This is a failure of quantifier exchange even after the observational test passes for every word.

## 3 · Compile the packet with the width bound attained

For the single active address, the advance is a 512-cycle. On nine wires it occupies the whole register and has odd parity. It cannot be built from the specified gates on those wires under any labeling. This obstruction first occurs for a four-bit cycle of length 16 in the same family. On three wires a Toffoli is a single transposition. Affine conjugation supplies all transpositions, and fewer wires have the analogous controlled NOT or NOT.

**An in-place implementation on ten wires.** Take the nine raw code bits as the register and supply one borrowed bit. No external phase is used. Every eight-bit tail $z$ occurs with both possible leading bits $b$. The successor window has those same eight bits at the front, and its last bit must distinguish the two inputs by bijectivity. Thus
$$
 (b,z)\longmapsto(z,b\oplus f(z)).
$$
Determine $f$ from the pinned trace once, before running anything. An exact Boolean Möbius transform gives weight 127, 135 monomials and degree eight. The degree is forced because a coordinate rotation is even on nine bits and the feedback toggle must be odd. Its sign is the parity of the weight of $f$. Only the all-eight monomial can have odd weight. These facts hold for any cycle through all nine-bit windows, apart from the specific counts 127 and 135.

The degree forces at least seven shared products with affine wrappers in this **fixed** code. Indeed a polynomial of total degree one in the input and gate symbols acquires at most one further degree at each substitution in reverse gate order. Reduce to a multilinear polynomial after each step. No gate symbol needs to occur twice within a monomial. For an explicit upper bound split the higher-degree terms into $x_i u+v$, recursively generate the two toggles, and use the borrowed-bit identity of §2. Terms of degree at most two are elementary gates. End with eight adjacent wire swaps. The compiler minimizes its own recursive gate count over pivot choices at each subproblem, without a global gate-optimality claim.

| Task in the prescribed chart | Proven cost or exhibited implementation |
|---|---|
| Acquire an active input from scratch by binary questions | Nine independent answers necessary and sufficient given the authorized original panel |
| Load when present sign is already available | Eight additional binary answers, both by counting and direct readings |
| Exact sign readout | Low bit of the same code on every step |
| Advance in place | Ten writable wires necessary and sufficient, one NOT, 27 controlled NOTs and 1,369 Toffolis in the exhibited sequence |
| Undo the command | Reverse the same sequence, restoring the borrowed bit, with no stored phase or receipt |
| All eight addresses together | Twelve bits, borrowing one of the three charged address bits temporarily, if allowed |
| All names and inactive rows | Thirteen bits under arbitrary lawful installation and common decoding by the gate lemma, from 4,382 distinguishable states |

**Global synthesis.** On thirteen wires use bit 12 as the inactive flag. For active rows keep the raw code in 0–8 and the three address bits in 9–11. For inactive rows store the index 0–285 in the low nine and set 9–11 to zero. A common decoder emits the indexed name and its prescribed sign on inactive rows, and the address name and low sign bit on active ones. Installation of that flag and those indices requires actual access. The construction charges a full 13-bit register and treats the final combinational decoder as supplied. It does not synthesize the external classification of a raw object into that index.

Borrow wire 9 for the ten-wire circuit and enable each gate exactly when the flag is zero. Negate the flag before and after the block. A three-control toggle uses four Toffoli gates by the borrowed identity with wire 11. Thus 5,506 elementary gates (5,503 Toffolis) implement the global advance with literal inverse on the same thirteen wires. [The bit-parallel check](hardware.py) evaluates both directions on all 8,192 inputs, even unused ones. This binds the abstract width bound to a particular whole-register update.

A permanently read-only address cannot be borrowed. With address fixed, every gate respecting it restricts to a gate of arity at most three on the nine remaining wires. The odd cycle obstruction returns. Likewise, a bank allowing only fixed total F18 linear words has another cost. The [independent rank test](hardware.py) closes the sign column under actual binary pullbacks. Its rank is 265 for advance, 511 with the prescribed leaf-9 pulse, and 265 with that pulse on the optimized chart. These are linear orbit dimensions under the assumptions of [Report 25 §3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/324c6d2d/new/entropy-geometric-frontier-20261228/action/Control.md). The 10-wire construction permits nonlinear gates and has a different tariff.

[Packet.obl](Packet.obl) contains the complete straight-line compiled gate sequence and its inverse written as single-assignment `other` and `change` expressions. On 1,024 cases it tests all nine-bit inputs with both values of the borrowed bit. The expected output table appears **after** the forward program, solely in assertions. [gates.txt](gates.txt) specifies target wire followed by zero, one or two distinct controls, one gate per line, with positions numbered from zero. [packet.py](packet.py) separately runs the literal destructive gate updates and reversals and compares every case with the source trajectory. The checker exercises the language's vectorized finite semantics. The ten-wire bound is for the exhibited gate implementation. The interpreter itself allocates immutable arrays and the model still needs an invoked instruction sequence, lawful ports and write rights. No runtime loop, irreversible access to scratch, or physical actuator is inferred from syntax.

## 4 · The same incoming word can make loading impossible

Allow a second possible installation, [the optimized chart of Report 25 §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/324c6d2d/new/entropy-geometric-frontier-20261228/action/Control.md), reconstructed independently in [packet.py](packet.py). For chart $W$ let the optional leaf-9 pulse take phase $i$ to $W^{-1}(W_i\oplus1)$. Both charts assign the same low sign bit to each raw code. Both use the same sign sequence in phase coordinates.

If no implementation identity reaches the loader or subsequent keys, the same raw input 1 demands opposite next answers under the two charts. This violates lawful initialization for every space bound. If the chart is instead supplied at installation, use one implementation for both. The nine-sign response identifies the phase and chart-matched phases agree for every delay, giving exactly 512 classes with advance alone. This requires a chart-aware initializer to place the data into common phase coordinates.

Adding the pulse doubles the exact number of distinguishable states to 1,024. To distinguish matched phases, advance to a phase where the two pulse permutations disagree, pulse, then advance to a differing sign within nine consecutive observations. Such a phase exists by direct calculation. Distinct starting phases are already separated by advance. In the raw coordinates charge nine code bits and the supplied chart bit. The common decoder reads just the low code bit. The joint advance consists of two 512-cycles and the pulse consists of 512 transpositions, hence both are even. The gate lemma realizes these operations on the same ten wires with literal inverse words. If the chart wire must remain read-only throughout every circuit, eleven wires are necessary and sufficient. For sufficiency use the extra wire to complete each chart's advance to an even ten-wire map by duplicating the cycle. Control the resulting circuit for that chart by the chart bit. A three-controlled NOT encountered this way is synthesized with a borrowed data bit and the chart is never a target. The pulse is already a single NOT.

The table counts distinct future profiles as the advance and pulse scripts grow longer.

| Available scripts through length | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Prescribed | 2 | 4 | 8 | 16 | 32 | 64 | 128 | 256 | 512 |
| Optimized | 2 | 4 | 16 | 82 | 198 | 310 | 391 | 463 | 512 |
| Both, chart known only at loading | 2 | 4 | 16 | 84 | 228 | 374 | 519 | 719 | 1,024 |

The cumulative counts start with the current sign. At each refinement take the current class and both successors' previous classes on the **same** underlying point. No independently reloaded sample is used. The counts concern total commanded operations, accepting one final answer. The state already contains every distinction required by their inverses in the stabilized quotient.

## Replay and proof boundary

Run `bash verify.sh` here with the pinned interpreter in `B`, Lean 4.36.0 and Python 3.12. Set `CHECK_REFS=1` in the repository to compare the two preserved inputs to Git as well as their pinned SHA-256 digests in [packet.py](packet.py). The two byte sources are [the cycle](https://github.com/WILLxORxBILLY/obelisk-everything/blob/324c6d2de2f7d851c151a7e967b0858a35eed4bb/new/entropy-geometric-frontier-20261228/cycle/winner.txt) and [the partition](https://github.com/WILLxORxBILLY/obelisk-everything/blob/324c6d2de2f7d851c151a7e967b0858a35eed4bb/new/entropy-geometric-frontier-20261228/signed/atlas/partition1.csv). No Git, mathematical package or network is needed in the default replay. Nine Lean dependencies are printed. The [native runner](../../boundary/native.py) reverses the six judgments one at a time and checks the unique failed index. This verifies the cited instance, with the general closure counts, gate group construction and minimum-width corollaries supplied by the written proofs.
