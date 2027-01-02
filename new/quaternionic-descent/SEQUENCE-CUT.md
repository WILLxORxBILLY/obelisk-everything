# One stream can force two banks without a separated reader

[32-word execution](sequence_cut.obl) · [All trials and classical model](sequence_cut.py) · [Lean checks](SequenceCut.lean) · [Other physical grants](CUT.md)

Use **one uncalibrated device** with two command buttons a,c and one reusable binary meter m. No separate reader, comparator, inverse oracle, calibrated quantum state, preassigned tensor split or upper dimension enters. With the support condition below, a finite list of exact repeat and transport tests forces two 16-level logical factors and the native action on them. The meter implements the projected state update on those factors. The device may change its other memory, including in response to its own measurement.

The support condition is substantive. **Losing a single output direction can invalidate the full-space conclusion.** A second counterexample is a finite classical machine matching all ideal sequential histories, even the ones outside the tests. We give a lower bound on how much support any classical implementation must lose.

## 1. Physical input and target

Apply [Algorithm §4.1](../../algorithm-20261223/ALGORITHM.md#41-the-protocol) to cases consisting of arbitrary finite-dimensional quantum deployments. The record is a chronological stream of issued symbols and actual binary answers. The target is an algebra and dynamics common to all reachable histories. Charge primitive events, time order and support separately. The channels, instruments and support assumptions are adjacent mathematics. The native arithmetic, productions, comparisons, ordered signs and controller are executed below.

Let R denote the least subspace containing the initial support and invariant under all Kraus maps of the three symbols, including both meter outcomes. Include all persistent memory in this account. Each button is one stationary trace-preserving channel. The meter is an arbitrary stationary two-outcome instrument whose sum is trace preserving. Issue symbols one at a time without giving the apparatus future commands, the script boundaries or the setting names. Secure each response before supplying the next symbol. Settings are independent of the preparation. There is no assumption of spatial separation.

For a nonselective channel D, require on R

    D(I_R) positive definite on R.

This means the linear span of **all** Kraus ranges equals R. Equivalently, D sends one, or every, faithful state to a faithful state. Equivalence follows by bounding a faithful state above and below by positive multiples of the identity. This allows nonunital channels, erasure of information and singular individual Kraus maps. Unitality or an invariant faithful state suffices separately for each operation. A faithful state of the **average** operation is not enough. It suffices to require this range condition for each of the 270 complete question instruments below. Requiring it for a,c and the summed meter guarantees it by composition.

Run each test on a preparation faithful on R. This needs no knowledge of the state. With an arbitrary launch one may instead prepend a random finite stream giving every word positive probability, ignoring answers. Its average state is faithful on R because the span of all path images of the starting support is R. For example extend with probability 1/2 and choose a uniform symbol at each step, costing one extra symbol on average. Keep the cut unannounced. This variant has no bounded maximum length. The range condition concerns what happens *after* that preparation.

## 2. Build every question out of the same meter

Use the [two-button compiler](BUTTONS.md). Its ideal nonzero symmetric questions z=(s,x) consist of two slots times 135 grades. For each use a literal script p that pulls the meter at grade 6 back to ±J_z. Apply p, read m and issue the positive-word implementation of the ideal inverse of p. Flip the reported bit for the negative choice. The [controller](sequence_cut.py) chooses the shorter total script including undo. Every actual operation remains unknown. In particular we do not assume that the physical postlude undoes anything. For (0,6) the script is m alone.

A question X below means this whole instrument with the corrected bit. Two questions are compatible when on different slots or when the native b vanishes. Bind negative eigenvalue to bit one. Test each of the following identities with probability one.

| Stream | Required observations | Ordered tests | Maximum primitive events |
|---|---|---:|---:|
| X X | Equal answers | 270 | 330 |
| X Y X for distinct compatible X,Y | First equals last | 55,350 | 495 |
| X Y Z on one commuting line, z=x+y | XOR of the three is η(x,y) | 18,900 | 411 |
| X Y Z X on such a line | First equals last | 18,900 | 576 |
| X l Y where l is a or c, U_l X U_l†=(−1)^f Y | XOR is f | 540 | 331 |

All sums of grades are binary. Test all orders of a line. The fourth row is used for the classical obstruction. There are 93,960 trial types with overlap allowed. No claim is made of minimum length or sample count. The ideal buttons and ordinary projective state update at J₆ pass on every initial state. Positive probability on every test and zero average loss suffice for these exact conclusions. A missing reply is a loss.

## 3. Derive a physical measurement algebra

Let K_{X,i,a} be the maps for question X and outcome i including any hidden alternatives a. Write E_{X,i} for its effect. The state after that outcome on a faithful launch has support precisely the span R_{X,i} of the corresponding ranges. Repetition implies E_{X,i} is identity on R_{X,i} and zero on R_{X,1−i}. This follows from positivity and zero expectation of the forbidden effect. Thus those subspaces are orthogonal. The support condition makes them exhaustive. The effects are exactly their projections P_{X,i}. Each K_{X,i,a} equals P_{X,i} K_{X,i,a} P_{X,i}, by its range and the zero effect on the other input sector.

For compatible questions, X Y X implies every Y map preserves both X sectors. Each offending component has a nonnegative squared norm and their sum vanishes. Hence each Y map commutes with both projections of X, and the reflections X=P_{X,0}−P_{X,1} and Y commute. This establishes commutation using actual histories without assuming nondisturbing measurements.

For a commuting pair the output after X=i then Y=j spans the entire joint eigenspace. Indeed the Y=j ranges span its eigenspace, and projecting them onto X=i gives the same images as applying those maps to the X=i subspace. The latter subspace is spanned by the earlier ranges. The third answer therefore forces the operator relation

    X Y = (−1)^η(x,y) Z

on each joint eigenspace and hence on R. This is stronger than a parity relation on a selected preparation.

[The two signed squares per bank](PACKED.md#1-from-positive-production-to-a-signed-square) give the native anticommuting pairs. The square cancellations are [Lean checked](Packed.lean). All other pairs across the four squares commute by the second test. Splitting each pair by one eigenspace and its image under the other reflection identifies eight two-level factors in one basis. The 18 square readings in each bank, with identity, close by the commuting-line rule to **19 → 100 → 136** raw labels. This fixes every sign in the original section. Accordingly

    R ≅ ℂ¹⁶ ⊗ ℂ¹⁶ ⊗ K,            X = J_z ⊗ I_K

with J_z acting on the indicated slot. The state may be arbitrary. The two factors have been inferred from a single chronological device.

For an actual button Kraus map L the last test now gives

    (U_l X U_l† ⊗ I_K) L = L (X ⊗ I_K),

where X here is the ideal logical reflection. Indeed the first answer prepares a spanning family on each eigenvalue sector and the final effect checks precisely the transported sign. Removing U_l leaves a map commuting with the full matrix algebra. Every button map is U_l⊗D_{l,a}. Their residual maps satisfy the trace-preservation identity. In particular the familiar positive synthesis implements all charged turns and the exchange at arbitrary reachable size.

**The actual binary state update.** The Kraus maps for m commute with every tested question compatible with (0,6). In the first slot the compatible symmetric labels span the seven-dimensional binary perpendicular of 6, checked by the program. Their products therefore give 128 independent matrices. These lie in the commutant of J₆, whose dimension is 8²+8²=128 because the reflection is traceless. The entire second-slot algebra also commutes with this read. The double commutant on the logical slots consists of the two scalars on the two J₆ sectors. Together with the outcome support this forces every m map to have form

    Pᵢ ⊗ Dᵢ,ₐ,              Σₐ Dᵢ,ₐ† Dᵢ,ₐ = I_K,

where Pᵢ is the logical grade-6 projection. This gives the Lüders update after discarding the residual, including when the logical system is entangled with a protected reference. It does not require the residual to forget the answer. Conversely arbitrary maps of this form with the derived buttons satisfy every trial. This identifies the precise logical law in the stated class.

## 4. One missing direction suffices

Take a 256-level ideal specimen H plus a single level e. Start at the completely mixed state on the 257 levels. Each button acts ideally on H and fixes e. The meter first discards the off-diagonal blocks between H and e and sends the e population to I_H/256, then acts ideally in H. Its nonselective image spans exactly 256 levels. Both button channels are unitary.

Every prefix before the first meter preserves the starting mixture. The first meter sees exactly the tracial logical state and all later histories are ideal. This matches the entire stochastic record of the tracial ideal specimen under arbitrary adaptive testing. Yet R has dimension 257 and supports no unital M₂₅₆ factor. Only one elementary channel lost support, by the least nonzero possible amount. The same counterexample works with random preliminary streams since the unobserved prefixes give identical statistics. A claim on all reachable directions requires additional information. This example still has a good recurrent sector.

## 5. A fully classical replica and a support bound

On one bank store the fifteen signed nonidentity commuting singular grades stabilizing a real rank-one ray. They are the nonzero elements of a totally singular four-space with a consistent choice of signs. There are 270 spaces with sixteen sign choices each. A button is a signed conjugation, or a slot exchange followed by such conjugations. To measure grade 6 return its stored sign if present. Otherwise a stabilizer anticommutes with it, so both outcomes are fair. Retain the seven nonidentity commuting stabilizers, adjoin the selected signed grade 6 and multiply it by those seven. This is the exact projected ray for that branch, as the resulting sixteen-element signed group fixes it. A uniform distribution of the sixteen rays in a fixed basis realizes the tracial start.

The [replay](sequence_cut.py) traverses all 4,320 one-bank rays under the original eight turns and checks every meter transition. Independent pairs give 18,662,400 possible classical states. The nonselective image of the meter has only 480×4,320=2,073,600 states. This reproduces **every** adaptive stream of the ideal experiment from that launch using permutations, ordinary random bits and a destructive update. The active logical tensor action is not forced by equality of records alone. For instance a realization dephasing the hidden classical state at every physical step is entanglement breaking. It cannot implement a unitary logical subsystem on any nontrivial tensor code. These are upper costs for a replica, not minimum classical memory claims.

**Every finite classical perfect simulator has a deficit.** Use full support over its reachable states, obtained if necessary by the same random prefix. At a fixed state mark a question good when that state is in the nonselective output range of its instrument. Repetition makes its next answer deterministic there. The two preservation tests ensure that value still holds after one compatible question or the other two members of its line, respectively. To see this, prepend the earlier measurement reaching the state and condition on the positive-probability path to it. The future transitions depend only on this complete state.

For every signed square at least two of its nine questions must be absent from the good set. Otherwise issue the potentially missing question first. The other two on either of its lines must still give their fixed values, by preservation. Each line therefore requires a definite answer to that missing question. All fully good lines also obey their products. This fills a simultaneous table, impossible by the odd product of the six signs. For squares transported by native turns, relabeling and rephasing preserve this contradiction. This uses every ordered line, independent of whether the classical buttons actually transport states by that action.

Let m be the number of absent questions in this bank at this state. Move one square by a uniformly random element of the finite native turn group. The replay verifies transitivity on points and on both types of unordered pairs under the eight axes. Every square point has four commuting and four noncommuting neighbors in the square, against 70 and 64 respectively in the full set. For the number H of absent points in the moved square,

    E H = m/15,        E H(H−1) ≥ 4 m(m−1)/(15·70).

Since 2≤H≤9, H(H−1)≤10H−18. The integer inequalities force **m≥34**. Thus in each slot there is a question whose possible output states omit at least 34/135 of the reachable classical states by averaging. When both buttons are permutations the postlude is a permutation too, so the physical meter itself must lose at least this fraction. This lower bound is not asserted optimal. It is a support count, without an assumed probability or heat cost for the missing states.

## 6. Verification

Run `python3 -B sequence_cut.py "$OBELISK_LANG"` and `lean SequenceCut.lean`. The new program retains the [32 dictionary controls](packed.obl), then executes all 1,575 ordered line representatives in one bank. Rust outputs, the positive scripts, all line signs, pair orbits and the classical transitions are checked. [Lean](SequenceCut.lean) proves the square contradiction, integer deficit and propagation given linear extension. The operator proof and counting derivation remain written arguments. [Sources](CUT-SOURCES.md) distinguishes earlier sequential tests and the previous calibrated sensor. These are prospective physical conditions.
