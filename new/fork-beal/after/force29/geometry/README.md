# From missed futures to the exact price of fault tolerance

[Direct receiver without a state list](Direct.md) · [Native threshold](Vote.obl)

[Core Concordance III](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f86809486d83a35fc0c2828353fcb285ba6edd9/new/joint-acquisition-frontier/core-concordance-v1/STATE-GEOMETRY-THEOREM.md) · [IV](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f86809486d83a35fc0c2828353fcb285ba6edd9/new/joint-acquisition-frontier/core-concordance-v1/QUATERNIONIC-CONTINUUM.md) · [Source](source.py) · [Panel certificates](plans.json) · [Proof checks](verify.py)

## 1. Generate the joint question

Use the supplied **ten cancellation cases**, the signed multiplication convention, eight native actors and the finite projector family of the peer proof. Form the binary code by evaluating each grade on the ten cases. Its overlap parity gives B and half its even weight modulo two gives q. Recover the two odd five-position masks from the perpendicular. The five weight-four supports per block give the permitted starting axes. Match the two fives in increasing grade order. Use four independent diagonal grades with positive generator signs, multiplying by the actual ordered cocycle. Close under the eight signed moves. This generates 4,320 distinct sparse tables of exact coefficients at 270 four-spaces L, with all 16 compatible sign assignments on each. No list of states, demands or turn routes is supplied to the compiler.

Each question asks the exact coefficient at one singular grade, in {−1,0,1}. Pull an axis back through a charged actor a by v↦v+B(a,v)a (F18), correcting the known conjugation sign. The [route table](verified.json) lists the observed local axis, forward actor order and XOR sign correction. Opposite move order matters. [Routes.obl](Routes.obl) executes all 282 pullback turns, testing equality on the eight basis comparisons by nondegeneracy. The external script checks signs by the ordered cocycle and every signed one-step motion. Without access to the actual coefficient the pulled-back question alone returns no answer.

| Maximum depth | locations | distinct records | largest fibre | minimum distance |
|---:|---:|---:|---:|---:|
| 0 | 10 | 101 | 1,920 | 0 |
| 1 | 34 | 2,545 | 272 | 0 |
| 2 | 85 | 4,296 | 2 | 0 |
| 3 | 129 | 4,320 | 1 | 6 |
| 4 | 135 | 4,320 | 1 | 8 |

## 2. All-size theorem

Consider any finite bank of distinct r-dimensional binary linear supports L with a fixed nonzero sign rule on L, multiplied by **all** characters of L. Coefficients off L are zero. These hypotheses apply because products on L fix the cocycle and dividing two allowed signing rules cancels it. Omit the constant identity. A fixed set P of exact coefficient reads has minimum ternary Hamming distance exactly

    min over L, nonzero linear l on L of |P ∩ {v∈L : l(v)=1}|.

Two states on the same L differ precisely on such a half, and every half occurs. For L≠K choose a nonzero linear form on L vanishing on L∩K. That entire half lies outside K, so every hit is a difference. The reverse argument gives a second disjoint half. This proves equality even for panels which fail uniqueness. With target distance one the criterion just says that the selected members span every L. For e arbitrary symbol substitutions and f flagged erasures, unique recovery is equivalent to distance ≥2e+f+1. Disjointness follows from the triangle inequality. Conversely erase up to f differing positions of a closest pair, then split the remaining at most 2e differences between the two possible senders. This includes corruption of an absent coefficient.

The result converts all pair collisions into 270·15=4,050 explicit eight-member demands in this source. Once the identity is recovered, every future deterministic signed move in the declared family is forced. Conversely already at depth three there is a distinguishing future for any two states, so any sufficient continuing record must separate them.

## 3. Exact additional prices

Fix all 85 through depth two as already purchased, **each once**, still vulnerable to faults. Each extra distinct position can be purchased once. Charge one exact ternary answer and its shortest number of original-eight turns, each path starting from a fresh identical preparation. No free measurement reuse. The base already costs 85 such accesses and 126 turns. The following additional prices are simultaneous minima.

| Distance | Extra answers | Extra turns | Deepest required turn | Correctable substitutions with no erasures |
|---:|---:|---:|---:|---:|
| 1 | 2 | 6 | 3 | 0 |
| 2 | 6 | 18 | 3 | 0 |
| 3 | 10 | 30 | 3 | 1 |
| 4 | 15 | 45 | 3 | 1 |
| 5 | 24 | 72 | 3 | 2 |
| 6 | 32 | 96 | 3 | 2 |
| 7 | 41 | 126 | 4 | 3 |
| 8 | 50 | 156 | 4 | 3 |

**Proof.** Each test i requires bᵢ=d−|H∩testᵢ| more hits for the base H, with negative right sides harmless. The certificate assigns nonnegative integer weights yᵢ. Set z=10⁶, and let cⱼ denote unit price through d=6, turn price for d≥7. With wⱼ the sum of weights on tests containing j, multiplying out the inequalities gives

    z · total price ≥ Σ bᵢ yᵢ − Σ max(0, wⱼ−z cⱼ).

Indeed the clipped excess can be charged at most once per location. [Cover.lean](Cover.lean) checks domination of counts and this clipping step after regrouping the sums. [Integer replay](verify.log) evaluates the actual lower bounds, strictly above z times the preceding integer. Each attaining plan passes every test. Thus through distance six the count is minimal and every added location costs at least three turns, attained. Through depth three alone the minimum distance is six, so seven and eight need depth four. Distance eight needs all positions since each lies in a test. At distance seven the omitted grades must pair nontrivially with one another, since the script verifies that every distinct orthogonal pair lies in a test together. Their Gram matrix has all ones off diagonal and zero diagonal, rank at least size minus one, at most eight. At most nine can be omitted, so 126 locations are necessary **even without the base constraint**. The plan attains this bound. No distance beyond eight is possible without changing the one-purchase rule.

[find.py](find.py) uses SciPy integer and linear optimization to discover plans and weighted cuts. The fixed proof uses exact integers and no solver or floating-point tolerances. The weights are inequalities, unrelated to an observation law. Verification costs O(t·N) incidences for t tests, N available locations per plan, with O(t·N) bits for a dense mask table or sparse lists here. Discovery by exhaustive search is finite and exponential in N. The source constructor explicitly traverses every state and eight moves using 16-term tables. On an r-dimensional support the term count is 2^r. A direct executable decoder compares the received symbols with the generated tables, retaining the unique row with at most e discrepancies after erasures. A 4,320×135 ternary table at two bits per entry uses 1,166,400 bits before indexing. A scan needs at most 583,200 symbol comparisons per decode, plus generation, counter and routing work. This is a classical implementation bound. Neither the table nor a nearest-state instruction is a primitive.

## 4. Actual missed pairs and the changed contract

At depth two only three demands are empty. Each accounts for eight unordered pairs. In [Repair.obl](Repair.obl) the old record is the class ID on these 48 rows. Their 24 split fibres require just one bit with arbitrary labelling. None of the 50 individual candidate coefficients suffices, checked by 50 refusals. Locations 125 and 190 do suffice, with their binary positive-sign tests enough on these rows. Outside them H alone already distinguishes. A policy given the old exact class can instead request one distinguishing location on unresolved rows only, at the cost of computing the class and selecting a route. This is a different adaptive job. No policy is assumed for the fixed optimum.

With simultaneous access to multiple outputs from **one** terminal frame, 12 of 512 three-turn words hit all three missed demands. For example actors 1,4,8 bring axes 143 and 231 to locations 130 and 234 respectively after pullback. This costs three common turns with two readouts, optimal at zero faults since all depth-two probes fail. It presupposes simultaneous access. Several turns on one accumulating state, resetting, copying, preparing, and reading exact coefficients are different physical operations.

Under the peer real scalar completion, the full 135-coordinate map separates arbitrary normalized real density operators. A missing coordinate v hides I/16±εJᵥ for sufficiently small positive ε. Even the complete unrestricted operator family therefore has minimum symbol distance **one**. No single erasure can be tolerated for all such operators. Finite-state error correction depends on the actual state family. The equal-radius theorem for pure quaternionic marginals does not make a finite-bit record identify the continuous family. The latter contains continuously many distinguishable states, even just along the diagonal. No probability, simultaneous physical readout or physical implementation follows from the exact coefficient model.

## 5. Native audit

The two original compressed sources at the pin each concatenate two models. Rust rejected the second model. Their extended multi-argument `enact` calls also fail Rust's arity check. [peer.py](peer.py) tests both rejections and splits at model boundaries. It folds the same ordered word products by binary `enact` with no new words, changing no judgment. It confirms all **2,426** original judgments in Rust, each with the opposite polarity failing at identical values and evidence. Every one of the 135 local-bank columns agrees with the regenerated signed rows. [peer.log](peer.log) records the per-model receipts. [The additional native replay](verify.log) has 192 verdict pairs. Replaying these exact algebraic tests neither establishes a preparation mechanism nor assumes physically measurable trace weights.
