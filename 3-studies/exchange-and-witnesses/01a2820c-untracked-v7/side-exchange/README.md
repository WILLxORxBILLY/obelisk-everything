# From the two fields to the Ising path representation

**The boundary gives a canonical pair of alternatives. What a record forgets can force their quantum exchange.** There are two independent derivations, one starting with measurements and one starting with subdivision. Both keep the choice of physical access visible.

[Rotate the eight sections](index.html) · [Derive 50–50](detector.html) · [Change the third detector](memory.html) · [Hide a phase](probe.html)

## From recorded comparisons to a required number of qubits

Mark four depths in order. Compare consecutive field choices, including the two equal outer caps. Start with four plus signs. Read each of the three intervening gaps once and forget its answer. Read the four comparisons again. In the balanced model, the result

    + + + +     →     − + + −

has probability **1/8**. Only the two ends changed. Successive products from the left tell us that every one of the three sides changed. Even the possibility of this event certifies a minimum of three coherent qubits if all seven sharp questions must remain available for later, however much classical memory is allowed. This is a conditional mathematical prediction for ideal projective updates.

* [Why half is forced](Records.md). Start with ordinary finite quantum probabilities, simultaneous binary comparisons of fixed total product, no constant comparison and at least three joint profiles. Require a binary test per gap with spanning certain preparations. Require pairwise compatibility between gap tests and with nonincident comparisons. Among all preparations predicting the **same** gap answer suppose each neighboring comparison has fixed statistics, with their values left unknown. The two neighboring statistics must each be 50–50 for either answer. The detector signs are the Ising path exchanges in one basis. No subdivision law or candidate flip is needed.
* [How much memory is forced](Acquisition.md). Drop the condition of fixed neighboring statistics. On a path the largest supported number of changed sides on full rank input is the exact number of qubits required. With arbitrary compatible interval questions the cost is the maximum over sectors of the number of tilted edges plus the forest rank of the full exchanges. A signed statistic reveals it. A three-edge example keeps every visible transition possible and changes the cost from two qubits to three. A single record distribution determines the coherent cost for every subset of the installed questions.
* [How much survives with less memory](Error.md). Keep comparisons exact and minimize the worst probability error for later gap tests. For zero, one or two qubits there is an exact formula even with different tilts at every gap. Three balanced gaps and two qubits force error 1/6. The encoder attaining it chooses uniformly which two gap sides stay coherent. [Move the target inside the achievable region](memory.html#rates).
* [Why cutting an interval constrains its action](Proof.md). Begin instead with local reversible moves. When the two pieces of a subdivided interval agree on their side, moving both pieces must leave them in agreement. This extra requirement forces a conserved binary choice for reflections. In one sector every move preserves the side. In the other every move exchanges it.

## How far the geometry reaches

Take one meridian and any two distinct boundary depths a<b, with 0<a and b≤1. Use the [actual pair coordinates](../../../core/Obelisk/Pairs.lean). Forget which setpoint plays which role. The two lifts of the same unordered pair are

    p = (b, θ, 1−a)     exterior
    q = (a, θ, 1−b)     interior.

The [native swap](../../../core/Obelisk/Geometry.lean) interchanges them and fixes the coincident boundary point. No spacing or probability is used. A strict cell has one exterior representative. Its partner is an interior point. Calling both admissible exterior cells would double the wrong object.

Take n ordered depths and inspect the m=n−1 successive gaps. The set of sections of these two-element fibers is canonical once we ask to choose one lift over each gap. A section is just a binary word. A coarse section has a unique refinement that stays in the same field on every subgap. Removing a cut is possible exactly where both sides agree. The comparison at a cut is therefore intrinsic to this construction. It is also the only nonconstant binary comparison invariant under exchanging both field names, up to output relabeling.

The physical decision to retain a section is additional. A world that retains only the unordered setpoints has the very same two fields. Even a world that retains all the sections can implement just the identity. Thus the geometry supplies a definite operation on its set of lifts. It does not enforce its physical execution.

## The alternative derivation from subdivision

| Assumptions added in succession | Consequence |
|---|---|
| Distinguishable sides and reversible moves confined to one gap, with the cut condition above | For deterministic moves on sections there are only identity and exchange for the whole connected chain. Independent gap bits need not be postulated if any section is accessible and exchange is active. |
| Orthogonal side readings on a finite complex Hilbert space and local Hermitian involutions, with the same cut condition | The two possibilities become conserved sectors. Even the most general hidden register cannot interpolate the side change inside either sector. |
| Choose the active sector, one system per ordered size and copy embeddings agreeing up to scalar. Require channel agreement of the split and spectator operations on copied inputs | Exactly two phase parameters survive in the operator relations at all resolutions. One couples successive gaps. The other couples the two ends. All classical side changes are the same. |
| Require two local repeat experiments to have zero disturbance, or preserve the signed reflections exactly on refinement | Every gap move is the ordinary bit exchange in one common basis, up to an unused multiplicity. No commutation, Pauli matrices, loop weight or representation dimension need to be given. |
| Read the equality comparisons with equal fixed exterior caps at the two ends | The alternating comparisons and moves give the vacuum Ising path representation. Straightening forces its positive loop weight to be √2. Opposite caps give the other sector. |
| Apply one move over a whole interval by refining it into its parts | Exactly its two endpoints change. Each newly connected pair of components converts one central bit into one coherent qubit of minimum exact storage. |

The [classical input tests](Basis.md) give sharp leakage thresholds even for arbitrary local unitaries when every word has a single line. The [marked subdivision theorem](Positions.md) allows location-dependent systems and gives exactly m(m−1)/2 independent square phases and a matching minimum number of pair tests.

The third row concerns relations at each resolution up to a change of basis. It does not classify all of the embedding maps themselves. The theorem requires at least three gaps for both phase tests. A chain of two gaps needs just the first test. A single gap has no internal cut and must be read using a refinement or a separately supplied activity test.

## What the result removes

The [earlier derivation](../cover-fusion/README.md) starts with a binary equality filter and a sum over a forgotten bit, or starts with a loop rule and a dimension bound. The [record calculation](../record-future/README.md) chooses adjacent gap flips. In the subdivision derivation the elementary move starts as an unknown local reflection. In the measurement derivation it starts as a binary effect. The sum over a forgotten bit, the adjacent flips, the dimension of the active irreducible block and the loop parameter follow. The allowed tests and the physical meaning of coherent refinement still have to be specified.

The [three-qubit memory result](../record-optimum/README.md) consequently applies on eight selected depths when that experiment is implemented. The present argument supplies no crossover probability, clock, budget of three qubits, demand for all intervals, or instruction to acquire a particular interval next. The algebra fixes how adding an available interval changes the memory requirement. It does not restore a record that was already erased.

## Status and replay

This is a standalone written deduction with exact finite checks and selected Lean lemmas, outside the live theorem registry. It reconstructs the generators and the fusion graph. It does not derive a full braided category, a unique associator, spacetime dynamics or the Born rule. These are predictions under an explicit operational model. The [existing closed routes](../../../OPEN.md) on forcing a sign by field symmetry and on inferring memory from a fusion table remain closed.

From this directory run `bash replay.sh` for the six exact studies and the standalone [Lean declarations](Cut.lean). The HTML experiments run offline. The Lean command reads the existing cache only. [Scope, sources and controls](Checks.md) separate the derivation from established representation theory.
