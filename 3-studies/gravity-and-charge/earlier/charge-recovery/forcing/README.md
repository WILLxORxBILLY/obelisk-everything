# What otherness forces

**In the four-endpoint model, the same signed exchange rule at the two charges exposes the entire state. Every one of the resulting charge readings is indispensable within this family.** We can check necessity by Cohen forcing. Omitting any reading permits a generic disagreement about it while all the retained responses stay fixed.

There is a smaller answer for Obelisk’s original pair of preparations. Relative coherence is exactly otherness between the answers to a common crossing. Keeping all such comparisons leaves precisely a common reversal of the answer names. An absolute sign requires a reference.

## The construction

Follow [Cohen, pp. 1145–47, Definitions 5–8 and Lemmas 2–5](https://www.pnas.org/doi/pdf/10.1073/pnas.50.6.1143). Use finite compatible assignments, strengthen by extension, and require a generic assignment to meet the specified dense sets. We use the [projection principle, Lemma 5 in these forcing notes](https://sites.math.rutgers.edu/`ds2005/forcing%202.pdf). Our proof of the needed projection is in [Cohen.lean](Cohen.lean).

Fix the permitted realizations, the information retained \(r\), and a target \(t\). Take pairs of realizations that have identical records. Their only new answer is whether their targets are other than each other.

\[
 W_r=\{(u,v): r(u)=r(v)\},\qquad
 \delta_t(u,v)=[t(u)\ne t(v)].
\]

A condition assigns elements of \(W_r\) to finitely many independent copies of the question. The copies have no physical ordering. Their enumeration, the order by information extension and the Boolean coding of answers belong to the proof. They introduce no distance, time, shape or coordinate on the charges.

**Exact dichotomy.**

* If the record recovers the target, every condition forces agreement at every copy. This is exactly the repository’s factorization criterion in [Recovery.lean](/Users/will/Developer/obelisk-v6/core/Obelisk/Recovery.lean#L7).
* Otherwise take a witness \(u,v\) with identical records but different targets. At a fresh copy use \((u,u)\) for agreement or \((u,v)\) for disagreement. These choices even keep the same record \(r(u)\). Applying \(\delta_t\) to finite assignments projects the forcing onto finite partial binary assignments. **Every** extension downstairs lifts without revising an existing commitment upstairs. Thus the preimage of each dense set is dense.

The second case gives a Cohen real over a countable transitive ground model containing the setup when we meet its dense sets. For each ground binary assignment, the conditions disagreeing with it somewhere are dense, since a fresh copy always exists. In Lean, `Cond.generic_projection` and `missing_is_cohen` prove the countable dense-family statement, starting at any condition and avoiding any countable list of old reals. The projection proof works for arbitrary supplied families of dense requirements, individually. This is the partial-function forcing needed here. We do not formalize the entire hierarchy of set-theoretic names or any independence statement about ZFC.

The independent copies are the experimental assumption for this amplification. On a single finite pair, forcing has atoms. Its two alternatives already prove failure of recovery. The new infinite pattern comes from taking independent copies. With additional constraints across copies the extension property has to be proved again.

## How much must be retained?

For a family of questions, identify two realizations exactly when their answers agree on every question. Every adequate record can be decoded to this equivalence class. The class itself suffices. This is the minimum in the sense of information retained, with no choice of units. See `minimal` in [Cohen.lean](Cohen.lean). It does not imply a shortest written axiom or an optimal encoding length.

### The original crossing

Use the preparations and crossing of [the v6 witness](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Information/QuantumMemoryCutCoherence.lean#L484). They have identical initial charge and opposite certain crossed charges. Assign either preparation at each independent copy, using a generic binary assignment \(g\).

* The uncrossed result is constant.
* Two crossed results disagree precisely when their preparations differ.
* Two assignments yield exactly the same pattern of pairwise otherness if and only if they agree everywhere or are opposite everywhere. To see this, compare every answer to any one reference answer. Changing the name of the reference reverses every other name together.
* Both \(g\) and its global reversal can meet the same countable dense requirements. Include each dense set and its inverse image under the reversal. Every absolute crossed result changes, and every relative comparison survives.

These claims are checked in [RecoveryForcing.lean](RecoveryForcing.lean), especially `relative_only` and `opposite_generics`. They concern the two preparations from the witness. A general complex state carries more information.

### Forcing the available charge tests

Start with the [v6 refinement table](/Users/will/Developer/obelisk-v6/core/ObeliskV6/Bridges/RefinementTable.lean#L59). This fixes the four-charge model and its commutator pairing. The matching of that pairing with otherness on distinct non-neutral charges, recovery of fusion, and determination of each refinement by one marked charge are in [ChargeRefinements.lean](ChargeRefinements.lean).

**A stated symmetry requirement** is that each non-neutral charge can be moved by some relabelling preserving the refinement. By `no_preference_iff` in [Lift.lean](Lift.lean), exactly the quaternion row survives. Each dihedral row singles out a non-neutral charge by its square. The charge pairing by itself admits all the rows.

Within that signed multiplication, let a context preserve multiplication, fix the signed charge \(X\), and change the underlying charge of \(Z\). The proof classifies **all** such maps. They send \(Z\) to either \(XZ\) or its negative. Their square sends \(Z\) to its negative. They automatically have inverses. An explicit counterexample shows why fixing the unsigned label of \(X\) alone fails to force that square.

Allow this same exchange rule about \(Z\) as well. With either fixed orientation of each exchange, the original charge, its image, and the image of that image under the other exchange expose \(Z\), \(XZ\), and \(X\), up to signs. The orientations can be chosen independently. These maps act on the observable labels, so the corresponding physical operations on a preparation compose in reverse order.

### What the quantum interpretation buys

In the repository’s complex four-endpoint model, the Hermitian observable of the product charge is \(Y\), with the sign fixed by calibration. [Context.lean](Context.lean) checks the actual matrix conjugations of the repository crossing and the second exchange. It proves the equality test works for **every** fixed pair of admitted orientations. Applying distinct unknown calibrations to the two states would change the question.

For any complex two-by-two matrix \(A\), the initial reading gives the diagonal. In the repository calibration the crossed charge gives the trace and the difference \(A_{01}-A_{10}\). The other context gives the trace and the sum \(A_{01}+A_{10}\). These determine every entry. For Hermitian states this recovers both components of coherence. These are exact responses to alternative experiments on the same preparation, without a claim of single-shot tomography. See [Quantum.lean](Quantum.lean).

| Retained charge responses | Indistinguishable inputs distinguished by the omitted response |
|---|---|
| \(X,Y\) | Opposite \(Z\) eigenstates |
| \(Z,X\) | Opposite \(Y\) eigenstates, the v6 witness |
| \(Z,Y\) | Opposite \(X\) eigenstates |
| \(Z,Y,X\) | None |

[Minimal.lean](Minimal.lean) proves that deleting any one response admits the Cohen projection already on its indicated preparation pair. [Context.lean](Context.lean) proves that keeping them all recovers every function of this matrix. The minimality is among subsets of these responses. Their values are full charge readings that can carry more than a bit.

## Scope and replay

The generic test applies to any specified family of readings. Recovering all state-dependent predictions of this sector is narrower than deriving every theorem of Obelisk. The [v6 dependency chart](/Users/will/Developer/obelisk-v6/THEORY.md#L2184) still supplies further inputs for other branches, including composition and the identification with the sandwich. This proof uses a fixed charge table, the explicit symmetry requirement, availability of both signed contexts, and the stated complex interpretation. Cohen forcing separates what these commitments decide from what remains variable.

Run `./check.sh /path/to/obelisk-v6` against a built checkout at `ceac0e4a57cbd69af78431688a9c2bbad9e34909`. The script checks the seven modules with Lean 4.36.0 and warnings as errors, using a temporary output directory. See [verification log](check.txt). These are independent study files outside main.

