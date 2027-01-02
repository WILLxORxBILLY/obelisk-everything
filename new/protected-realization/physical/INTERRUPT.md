# The intermediate stop theorem

**A continuous path for one original turn suffices.** No specified fractional angle, known Hamiltonian, extra gate alphabet, phase reference for i, or routing conditioned on an unknown quantum label is needed. Access to the path is a new physical premise. Merely knowing its endpoint gives a sharp obstruction.

## Exact service and free apparatus

Retain the [signed service](../closure/ACTION.md) and [protection model](../REALIZATION.md). A charged controller address x has hit bit j=B(1,x)B(7,x). K applies turn 1 then turn 7 on the controller, common signed reference and data when j=1, and identity otherwise. It must preserve relative amplitudes on arbitrary legal superpositions with spectators. The primitive calculations start at the original eight comparison rows, positive production, and ordered signs in [bank.py](../bank.py). Linear state spaces, amplitudes and measurement probabilities enter only in this physical implementation.

Allow fresh zero sites, computational read and reset, classical feed-forward, placement of an ordered four-site data aperture on chosen sites, and the eight positive calibrated turns on that aperture. Two temporary sites suffice for a two-site operation, three for a one-site operation. They can be reused. This assumes selectable locality within a processing region. A closed device acting forever on four fixed sites is a different model. If the ordinary controller and reference always accompany a turn, provide them as independent known basis dummies, reset or classically track them. They factor from the data on whole ordinary turns. The stop experiment below needs a pure output on its four sites. No unknown label is read as a classical control.

### Lemma 1. No separate Clifford gate supply

Write J for XZ on one site, R(P)=(I+P)/√2 for a signed skew Pauli P. A positive word for each R(±J_a) is obtained by the eight signed conjugations, using seventh powers as inverses. The signed orbit has 240 members. Squares and fourth powers generate every signed Pauli. In chronological order R(J) then X gives H. For P=X or Z on target 1 and control 0, take J on borrowed site 2. The four commuting rotations have axes

    J,  −J Z₀,  −J P₁,  J Z₀ P₁.

Their product is exp(π J (I−Z₀)(I−P₁)/4). On the joint negative eigenspace it is −I, elsewhere I. This is controlled P and returns the borrowed sites exactly. The actual original mask for each axis includes the section sign. [aperture.py](aperture.py) checks all 240 integer matrices and the five words on the full 16-dimensional space. The gate lengths in positive turns are H 33, X 8, Z 8, CX 52, CZ 36. They are bounds, with no shortest-word claim.

### Lemma 2. Why whole turns cannot work

Every whole data turn is Clifford by the signed conjugation law. The existing 74-wire ordinary interface and the 4,440-wire all-affine interface have affine basis-label actions. Thus even unlimited adaptive stabilizer processing starting clean cannot create a pure nonstabilizer state. This obstruction allows all Clifford gates for free, arbitrary clean stabilizer ancillas, Pauli measurements, postselection and discards. Every successful pure branch would have to be a stabilizer.

One use of K **does** produce a CCZ state. Choose two computational labels with j=0,1 (addresses 1 and 4, both markers and the signed reference zero). Make their equal superposition using X and CX. This requires no arbitrary chart loader. In the H basis on data site 0 let that bit d be in plus, set sites 2,3 to zero and leave site 1 zero. The [signed product identity](../REALIZATION.md) gives Q^(jd) with Q=(XZ)₃ X₂. On these targets it writes jd twice, with positive sign. The two output labels are distinct. Decode that pair to j by an affine permutation and clear the duplicate by CX. The result is the uniform superposition of (j,d,jd). Its computational support is not affine. H on the product bit gives CCZ|+++⟩. Consequently no clean whole-turn protocol implements K even probabilistically. This argument also excludes a simulation using only a classical random choice of words. At the level of words alone the stronger elementary obstruction is a common data operator for every address.

## Theorem 1. One interruptible actor

On fresh |0000⟩ allow repeatable stops t in [0,1] of actor 1, with a continuous pure output ray ψ(t). Assume independent identical preparations at each specified t. The endpoints are |0000⟩ and R₁|0000⟩. The latter has squared zero amplitude 1/2 because J₁=(XZ)₃ X₂. No other information about the path is used. Then **an exact heralded K can be prepared offline and applied deterministically once ready**. A finite menu suffices given any finite upper bound L on the Lipschitz constant of p(t)=|⟨0000|ψ(t)⟩|². In the absence of a bound, a fixed expanding schedule terminates almost surely with finite expected work for each such path.

### Construction

1. Pick a nonzero four-bit mask i. With its lowest set bit as pivot use at most three CX to clear all its other ones. Accept three zero reads off the pivot. This filters the pair of basis amplitudes (a,b)=(ψ₀,ψᵢ). Apply to six fresh copies, same time and mask. Reject the batch if a filter fails.
2. Name the six surviving bits u,v,d,g,e,f. Add u,v,d into g and e into f. Read g,f, requiring 1,0. Add d into u and v. Apply H on d and e. Add d into e, measure e and require 1. Keep u,v,d.
3. On the odd first quartet, the four weight-one words map to (x,y,xy), the four weight-three words to (x,y,1+xy). The even last pair contributes a² and b². With the two H factors, each retained amplitude is

       (−1)^(x y z) · a b (a⁴−b⁴) / 2.

   Hence the output is exactly CCZ|+++⟩ up to one common scalar. The **unconditional** batch probability, including filter failures, is 2|ab(a⁴−b⁴)|². The final phase need not be known. [concentrate.py](concentrate.py) computes the polynomials from the circuit and checks the complete eight-outcome norm identity. This implements the established six-copy concentration principle of [Rizzo and Leone](https://arxiv.org/abs/2608.13376). We use it inside a stop-search theorem for this bank.
4. Encode successes. Inject CCZ by three CX from computational inputs to resource, measure the resource in Z and correct the quadratic and linear differences of the cubic phase by CZ and Z. The outcome-dependent constant is common to the full computation. Conjugating the target by H gives CCX. [The measured K schedule](../closure/COST.md) consumes one success on the all-affine chart, or 20 on the narrow one. The one-resource price is optimal on the all-affine chart by Lemma 2. Preparation costs are separate below.

### Finding a useful stop without learning it

For p in [3/4,7/8], every |b|²≤1−p. The reverse triangle inequality gives |a⁴−b⁴|≥p²−(1−p)²=2p−1. Sum over all fifteen rivals. The batch probabilities sum to at least

    2 p (1−p) (2p−1)² ≥ 2 p³ (1−p) (2p−1)² ≥ 27/1024.

The weaker final constant keeps the rational certificate simple. No single predesignated rival is required. With n=⌈8L⌉, some grid point k/n lies in the window. Take the first value at most 7/8. The preceding value and the Lipschitz bound give the lower end. Try one fresh batch per rival at each interior point. A sweep costs at most 15(n−1) batches and fails with probability at most exp(−27/1024), by independence. Repeat until ready. The expected batches per success are at most 15(n−1)/(1−exp(−27/1024)). This conservative design never consults a measured estimate of p. A known bound on amplitude speed suffices, for example L=2 sup ||H(t)|| for unit duration and ℏ=1 under Schrödinger evolution.

Without L use grids n=2,4,8,… with **64 sweeps per grid**. By continuity the window contains an open subinterval and eventually every grid meets it. From then on the probability of reaching the next level is at most exp(−64·27/1024)<1/2. This beats the doubling in work, giving finite expectation with no uniform bound over paths. Any fixed finite menu can be defeated by a continuous path completing its whole transition between adjacent queried times, constant at Clifford endpoints elsewhere. The unknown-duration guarantee is therefore meaningfully different.

### Optimality and scope

For an unknown normalized pair (a,b), any fixed exact successful stabilizer branch producing CCZ from m identical copies has output amplitudes homogeneous of degree m. Refine discarded systems by computational measurement. The seven relative-amplitude identities holding on an open real arc hold as polynomial identities over the complex numbers. At the six projective stabilizer rays 0,∞,±1,±i the success vector must vanish. Thus a nonzero branch requires m≥6, even for a promise of real angles. This also holds if the target is one usable K by Lemma 2. For a black-box timed family it applies to six identical samples at one setting, or to the one-parameter subfamily with all nontrivial samples equal. It is not a lower bound on applications of arbitrary known unitaries with coherent control. The successful polynomial saturates degree six. At fixed m there is no probability floor as the input approaches a forbidden ray.

For the natural path exp(θJ₁) an interior stop with 0<θ<π/4 uses only rival 12. The probability is sin²(4θ)/8, reaching 1/8 at half duration for uniform speed. One expected triple then costs 48 interrupted starts on this schedule. If those starts carry an uncontrolled environment, the pure-ray premise can fail. For example, complete dephasing in the preparation basis leaves only mixtures of stabilizers. More strongly, no finite exact success branch can take an identical full-rank mixed input to a pure magic state by stabilizer processing. Its whole support would have to map into that pure ray, including every computational basis vector. Each must instead map to zero. Independent drift also matters. With input bits (1,0,0,0,0,0) the circuit accepts with probability 1/2 and leaves a stabilizer. Heralding alone does not certify identical copies.

### Physical bill

Before encoding, one six-start batch takes at most 18 filter CX, 18 filter reads, seven factory CX, two H and three further reads. In the positive aperture words that is at most 1,366 whole turns plus six interrupted starts. Use 24 zero sites for direct parallel storage, reuse measured sites as borrowed sites or reserve three more. Allow computational reset after rejection and after consumption. Classical scheduling and factory operations are trusted in this theorem. Failure never interacts with unknown data. A stable sign convention for the whole-turn matrices is required. Interruption needs no inter-run global phase reference.

For each accepted triple add three encoders in place of the earlier trusted CCZ preparation. The same resource supplies the 55 CCX of a narrow chart load, or the 12,056 of the stated wide load, before service. Those unencoded injections cost two H, three CX, three Z reads, up to three CZ and three Z per CCX. Invert a load with the same budget if unloading. For protected use retain the [previous block, read and cut counts](../closure/COST.md), [noisy recovery conditions](../closure/RECOVERY.md) and the exact table of five gate substitutions above. A transversally applied aperture word must borrow within its own column. A fixed one-site or two-site elementary gate is replaced as a whole, using isolated workspace, and an aperture fault can then affect that column. Do not substitute a four-site interaction spanning data columns into a two-operand fault model for recovery. Supply isolated borrowed sites per contact, reset before reuse, and confine an elementary contact failure to the intended operands. The passive cost of holding a live unknown state during an offline retry is avoided by stockpiling first. More detailed budgets appear in the handoff.

## Calibrated option. A fixed deterministic unitary

If actor 1 evolves uniformly as exp(tπJ₁/4), use its **midpoint** eight times. No rejected batch, ancilla phase standard or adaptive measurement is required for this CCZ circuit. Confirm the generator, since an arbitrary square root of the endpoint need not work.

Conjugating the midpoint by CX from site 3 to 2 cancels X₂ in the axis, giving exp(π(XZ)₃/8). For the eight subsets S of sites 0,1,2 multiply the commuting rotations with axes

    (−1)^|S| (XZ)₃ ∏_{i in S} Z_i.

Conjugating by CZ(3,i) adds Z_i and Z₃ changes the sign. Cycle through 0,1,3,2,6,7,5,4,0 in binary Gray order. After each rotation toggle the changed CZ and Z₃. All conjugations commute and the last frame returns to identity. The total angle on site 3 is π times the Boolean product of the first three bits. This gives CCZ with site 3 returned for *any* spectator state. [midpoint.py](midpoint.py) verifies the entire 16 by 16 operator in exact radicals. The explicit list uses eight midpoint starts plus 16 CX, eight CZ and eight Z, hence 1,184 whole positive turns. Add three H (99 turns) for a fresh CCZ state. Or surround by two H for a coherent CCX. With the restored-work narrow schedule this makes the unencoded logical K a fixed unitary list. For protection operate this source offline and inject, retaining the factory trust boundary.
