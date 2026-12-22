# One history, no restart

[Original experiment](../Scaling.md) · [Local Lean results](Fold.lean) · [In-place algorithms](verify.py) · [Routed circuit compiler](gates.py) · [Circuit results](gate.log)

## What is being acquired?

Fix a finite list of m binary generators of length d. Its span W is the installed structure. A complete description determines whether any proposed difference belongs to W, hence also whether adding any S completes the space. It need not recover the order in which actions occurred. The machine has a fixed transition rule, internal addressing and a specified starting phase. There is no outside choice of experiments, second preparation or readout during the run. No claim concerns an arbitrary unknown quantum state, the origin of the wiring, or a system predicting all its own future behavior.

There are two different access rules. The first fails even with unlimited blank memory. The second works in the original generator cells with no blank data cells. It processes information already present in the system.

## Impossibility with completion alone

For d at least two, follow the machine while the readout is no. If it never adds a nonzero vector it cannot distinguish proper subspaces. Otherwise let v be the first such vector. Zero and the line spanned by v both yield no until then. Immediately after this addition their installed structures coincide, even if the operation also installed other vectors. The internal controller has the same record because it saw the same answers. By induction every later state and answer agrees. The initial structures require different answers on some future tests, for example adding a hyperplane complementary to v. This rules out exact identification. Fixing the random tape reduces a zero-error protocol on finitely many inputs to the same contradiction. At d = 1 the initial bit suffices.

More generally deterministic exact recovery on the reachable inputs requires each update to be injective on the distinctions still required, accounting for all retained records. Conversely injectivity of the composed state map gives a set-theoretic decoder. Availability of that decoder as an internal operation needs a construction.

**Sharp price of a blind merge.** Fix a nonzero addition v and a possible output U of dimension k containing v. Its predecessors are U and the hyperplanes of U missing v. Each such hyperplane is the kernel of one functional sending v to 1. The remaining k−1 basis values are free. Thus 1 + 2^(k−1) different inputs can coalesce. If the prior completion bit is retained, U = V is separated from its proper predecessors. The largest remaining collision for d ≥ 2 is exactly 2^(d−1), attained at U = V. Hence d−1 additional bits are necessary and sufficient for just this single merge given the output and prior bit, by indexing each fiber locally. This is a per-step coding statement. It does not grant access to that index.

## Constructive theorem from raw generators

Start with an arbitrary binary m by d array, allowing repeated, zero and dependent rows. Process columns from low to high. Earlier columns are frozen. At column j take the first still active row p containing a one, if any. Freeze that row. For every other active row with a one at j, XOR the suffix of p strictly after j into its suffix. Leave column j itself untouched.

**Invariant.** Treat earlier entries of active rows as logical zeros. For a row selected at j, ignore all its entries before j forever. The resulting logical rows are exactly forward elimination. Indeed, only rows with a one at j need elimination. XOR of the pivot cancels this bit and acts on the suffix exactly as the physical update does. The retained bit no longer contributes to the logical vector. No earlier pivot changes. Induction proves the remaining pivot rows are independent and span W, since the final active rows are logically zero.

**No history register.** Earlier pivot choices are functions of frozen columns alone. Replay the selection rule on those columns as combinational logic, without replaying any physical encounter. The same pivot and target set remain selected after a stage, so repeating its suffix XORs inverts it. The entire array update is a permutation. It preserves even the redundant information about the generator list. The pivot basis is a function of the final array, not a second array fabricated beside it.

Example in low-bit-first elimination, with binary numerals printed conventionally. The rows 011, 110, 101 end as 011, 110, 011. Only the first two are pivots. The last physical 011 contains the two elimination decisions, logical 000. This system recognizes precisely the even-parity differences.

**Internal use.** A difference q already in the system can be reduced in the same way. At pivot j with q_j set, XOR the pivot suffix into the query suffix and retain q_j. The bits at nonpivot positions are the residual. They are all zero exactly for q in W, since the retained pivot bits are the unique coefficients used in elimination. This also gives coordinates for every coset modulo W. The compiled action exchanges two motor wires exactly on a nonzero residual. Equal motor values make the swap invisible. Opposite values display the decision. The machine can use the result without a person evaluating a transcript. No claim is made that this action is spontaneously selected. An additional fixed reverse query circuit would restore q while keeping the motor action, without undoing acquisition.

## What comes from Obelisk

[The live research circuit](../../../obelisk-v7/research/v7/topological-twist/Circuit.lean) has a write xrd. On the 0,1 subalphabet it toggles the target by the product of two controls. Fold.lean imports that implementation through Orders and checks this identity. We assume fixed routing of this primitive across sites and a fixed finite schedule. A program counter can be internal. Four permanently wired cells with no routing are not covered.

For m ≥ 3 and d ≥ 2 the raw acquisition can use just the md data wires. Express each pivot/target selection predicate as a binary multilinear polynomial in columns through j. It vanishes at zero. Each monomial is multiplied by the source suffix bit, giving at least two controls. The target is distinct. A third row at the same suffix position supplies an arbitrary borrowed wire. To toggle t by P Q, toggle t by u Q, toggle u by P, and repeat both. The two contributions in u cancel and u returns unchanged. Splitting the controls recursively reduces each gate to product writes. Each recursive call can borrow an unused wire because its control count decreases. This is a fixed schedule independent of the input. No assumption of a blank borrow is needed.

The same construction compiles query reduction. For motor control, the nonzero-residual predicate vanishes at all-zero input. Multiply each monomial by the other motor bit to implement a guarded XOR. Three such guarded XORs exchange the two motor bits when required. One arbitrary additional borrow suffices for this part. The compiler is an existence demonstration and can be exponentially expensive. The algorithm uses familiar binary Gaussian elimination and reversible logic. No literature priority is claimed.

## Alternative if the system stores a membership table

At each coordinate pair opposite cells l,h. The pivot p is the membership of the unit vector and the zero address is always 1. Skip that anchor pair. Closure implies l=h when p is set, and forbids both being set otherwise. Three routed writes implement

    low = l XOR (h AND NOT p)
    code = h XOR (p AND low).

On legal inputs low is l OR h, precisely the quotient after adding this direction. Retire the high cells as internal labels. An old address with head a belonged exactly when low holds and either p holds or a equals code. For the skipped pair membership is simply a = 0 or p. Recurse on low cells. Their projection remains a subspace. This directly implements a lossless refinement of the earlier destructive additions. The raw-array construction above removes the need to start with this table.

## Verification

From this folder run python3 -B verify.py, python3 -B gates.py and bash replay.sh. The latter uses the adjacent built v7 checkout or V7 set to its path. The gate files list target and two controls, indexed from zero. Acquisition and query schedules are saved. The larger action is generated in memory and hashed. The verifier's copies and expected spans are external test instrumentation only.

[Lean output](lean.log) covers nine local facts, including the actual gates, projection, decoding, closure and the consequence of a collision. The general induction and resource bounds above are written proofs. [Exhaustive checks](run.log) cover all table subspaces through dimension six and all generator matrices in four small shapes. The [gate simulation](gate.log) checks every 3 by 3 matrix, every query, both motor bits and either borrowed value. It checks the resulting action, unchanged acquired array and restored borrow.
