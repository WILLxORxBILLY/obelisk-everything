# Core concordance XXXVII — an end-to-end sign-clean native Boolean circuit compiler

2027-01-02. This closes an important precise gap in [XXXIV–XXXVI](SIGNED-NATIVE-PRODUCT-AND-TRIT-MEMORY.md): the original-eight signed product is no longer an isolated prepared-input primitive. We derive explicit common native transports between its slot encodings and a sign-clean NAND macro that composes into arbitrary finite Boolean circuits. The input/slot architecture and true inverse access remain supplied; this is a mathematical native grade-and-sign execution model, not a physical device or an autonomous scheduler.

## 1. A unified Boolean expression-state encoding

Encode bit zero by original grade48, bit one by grade49. This is the first transition of XXXVI's sign-clean conditional trit. The sign of an input can be arbitrary; fresh computed output is canonical under a known calibrated reference. The role-encoded inputs of the six-quarter product are (1,2) for the first operand and (192,8) for the second. We now synthesize common fixed signed quarter sequences transporting the ordered pairs, not case-dependent external selectors.

A word lists chronological signed actors, minus means the true inverse quarter, and each canonical grade actor is given its stated sign. Exact transport:

| map | chronological signed actors | source and target pair |
|---|---|---|
| W_A | +1, −2, +48 | (48,49) -> (1,2) |
| W_B | +3, +58, −202 | (48,49) -> (192,8) |
| W_N | +1, +2, +2 | (48,49) -> (49,48) |

Each transports both original E/U grade values with their original sign bit unchanged. The last is exact NOT in the standard encoding. In particular the second branch of R_1 alone acquires a negative sign; the two quarters by actor2 flip that sign on grade48 without affecting grade49. This is why using only the grade swap would not be a clean signed NOT.

The constant catalogue is generated from the original eight by eight positive production steps. Known signed words are:
- 48 from 16,32; 50 from 2,48; 58 from 8,50.
- 10 from 2,8; 138 from 128,10; 202 from 64,138.
- 3 from 1,2; 192 from 64,128.

All these pairs compare positively in both charts. In the original signed order the supplied 58 and 202 have negative orientation, 3,48,192 positive; orient the quarter relative to that known sign. A specified true inverse is separately charged. The chosen words use common positive-produced grade directions, not arbitrary introduced actors.

Synthesis: enumerate the positive production closure requiring matching nonzero cross comparison and matching sign product in E/U. It contains 88 common grades. Breadth-first search on the ordered pair and their four chart/branch sign bits gives the three-quarter transports. For minimality, independently enumerate all 124,256 one- and two-quarter possibilities from this entire 88-grade common supply, even permitting different actor signs in the two charts and intermediate divergent grades; none transports either source pair to either requested target or exact signed NOT as specified. Thus these three lengths are sharp inside the stated common actor supply. This is not global minimality over arbitrary externally supplied grades or operations.

## 2. Full signed NAND macro with restored operands

For two standard-encoded bits x,y on distinct accessible input slots, and initialized output slot grade48:

1. W_A on the x slot, W_B on the y slot (six signed quarter attempts).
2. Run XXXVI's six-quarter product with the known positive e=1 reference, using the two converted slots and the fresh output. It writes grade48 or49 according to xy, independent of the two operand sign bits; both converted inputs return exactly.
3. Apply W_N on the output (three attempts) to obtain NAND.
4. Apply W_A^-1 and W_B^-1 to the converted inputs (six attempts). The input slots return to their exact original signed standard encodings.

All operations are fixed chronological native turns on the specified slots; the input values influence only which comparisons hit. There is no external Boolean branch or classical readout deciding the formula. The attained macro cost is **21 signed quarter attempts per NAND** under the stated initialized-output, fixed-supply, source-addressed and inverse-available interface. This is an upper bound for this full macro; only the individual transports were proved shortest. Effective hits vary by input. The product without final NOT costs 18 attempts.

Since every output is in the same standard encoding, arbitrary finite Boolean NAND circuits can now be compiled gate-by-gate to these actual native operations. Inputs can fan out by subsequent reuse because each gate restores its operands. When a circuit has a repeated identical input slot, compute a fresh NOT by copying the bit through an AND with a separately initialized constant-one slot and then applying W_N; this costs at most the same 21 attempts. The constant-one slot is made by W_N on a blank grade48. No copying of an arbitrary quantum state is being assumed; this is a reversible logical map on admitted basis labels.

Given a circuit of N NANDs and m designated outputs, a reversible clean compute-copy-uncompute implementation uses at most 42N+18m native attempts after the fixed catalogue setup and separate initialization of the required output/scratch slots: evaluate all gates, copy each chosen output via AND with the constant-one slot, reverse every gate macro in reverse order to reset scratch, and keep the designated outputs. All actual inverse operations and slot existence are hypotheses; no scheduler or physical enactment follows from the formula.

Thus ordinary finite Boolean circuits have constant per-gate overhead in this precise native grade-and-sign machine. Conversely a specified fixed-rank-eight native turn on addressed slots is a fixed finite Boolean truth function (signed comparison and conditional XOR), so a prescribed finite turn program also translates into Boolean circuits of size linear in its gate count, at fixed local rank. This gives a genuine **polynomial-overhead classical circuit equivalence** for this declared slot architecture. It is not a resolution of P versus NP, not a complexity claim for unrestricted physical source acquisition, and not an autonomous or coherent quantum universality theorem. Global grade/port preparation, slot count, coherent phases and actual execution remain separately priced.

## 3. Exact verification

Host signed arithmetic directly verifies the eight shared setup steps, three pair transports/NOT under both unknown sign choices, inversion, all NAND inputs and arbitrary operand signs, and the complete four-NAND XOR circuit. Original inputs restored and every fresh output canonical. The transport lower-bound census checks 124,256 (one or two quarter) candidates including chart sign alternatives. Two actual original B-table grade fixtures implement the whole 21-turn NAND macro with both input returns; archived dictionary evaluator passes 24 force judgments and rejects all 24 independently flipped negatives, no skips. Positive and inverse signed quarter orientations are resolved by the host signed replay, while the grade-only evaluator uses the same grade turn for inverse. No new native Rust/hardware run is claimed here.

The concrete circuit now gives a route for the previous optimal one-layer AND product masks of XXXIV and joint masks of XXXV: encode input wires in fresh standard slots, compute linear Boolean forms by the verified NAND composition, perform the clean product macro, combine into updated high digits, then uncompute auxiliaries. This is a principled compiler, not externally supplied multiplication tables. Optimizing product sharing, XOR network length, scratch and actual physically realizable contacts remains a distinct resource optimization.

## 4. Cross-session consequences

This realizes the exact local abstract computational substrate that the signed trit and phase-control branch previously lacked. The **native executable proof must be kept separate from the physical source question**: [Blueprint 37](https://github.com/WILLxORxBILLY/obelisk-everything/tree/7e788800e64a9be2bdbeb560af560cbd4e20ebd9) now synthesizes a local expression where a hit enables its successor without a mutable selector, but silent attempts can still prevent progress. Our fixed circuit schedule does not prove autonomous installation. Papers 25's six-contact coherent comparator may be the physical primitive needed to realize these quarters/products, with finite hidden-state and calibration prerequisites. The current exact query/phase distinction of XXXI–XXXIII remains binding: coherent circuits can only query superposed center labels if the genuine carrier exposes them and phases are calibrated. Boolean basis functionality does not prove that coherent oracle.

The user-requested canonical main now includes a runnable bootstrap and source registry, and the integration owner can ingest this additive proof package. Exact scripts and original-eight fixture sources are included. No existing canon or main touched by this research branch.
