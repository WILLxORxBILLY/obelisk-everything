# Evidence, scope and replay

## Reproduce

Check the release checksum in the release directory, unzip the archive, enter Obelisk-31 and run the following with Python 3.12.14. The offline path needs only the standard library. Assertions must be enabled. Scripts compare outputs to existing records before rebuilding.

~~~sh
sha256sum -c SHA256SUMS
python -IB replay.py
~~~

Set LEAN to the absolute Lean 4.24.0 executable, OBELISK to the Rust obelisk-lang reader from [27](../27/Replay.md) and REPO to a clone with the historical objects for the three optional checks. Run replay.py again. Each absent dependency reports SKIP. This pass used reader SHA-256 2c5b851da6d42f8bc592162f5541f6a03eaa8c0b44d48a1b5d93e1401e528603. For separate checks and a deterministic repack on the same Python and zlib installation use a clean extraction.

~~~sh
"$LEAN" --trust=0 -DwarningAsError=true Fair.lean
python -IB native.py --run
python -IB browser.py
python -IB pack.py
~~~

The separate browser smoke test needs Playwright and Chromium on PATH. Tested with Playwright 1.62 and Chromium 156.0.8078.79. The HTML and SVG are self-contained. Relative links to earlier research directories require the repository.

## What is checked

* [protocol](protocol.py) enumerates all 1,953 independent normalized actions, the state invariants, actual live-set histories without stutters, bank and depth searches. [supplement](supplement.py) includes 63 binary hit tests and the 3,906 remaining binary mergers of the ternary answers, checks a three-frame trap, timing transitions and full-signature menus. A constant output adds no progress. The binary impossibility itself uses a general proof.
* [deadline](deadline.py) checks the two-step masks over all second questions and the delay examples through W=100. The extension to every W is by periodic padding. [square](square.py) tests the twelve charts, all 288 permutations and the repeated-state cases.
* [separate](separate.py) tests paired separators through dimension four and the pure construction in normalized coordinates through five. [wide](wide.py) checks exact finite-field reconstruction with delayed, mixed visits, including two n=11 trials. It uses smaller fields meeting the explicit inequalities. The source selects columns. The decoder gets evaluation bits. These are simulated controls. There is no noise or substitution tolerance in the decoding theorem.
* [Fair.lean](Fair.lean) proves the abstract recurrence implication and checks the finite transition and palette certificate by kernel reduction. See [axioms](lean.txt). No analytic width bounds, optimality searches, physical claims or all-rank inverses are claimed as Lean results.
* [Visits.obl](Visits.obl) calculates the three bits of the successor for 5 states × 3 visitor slots × 28 alternatives. The fixed-coverage test checks the three-symbol set on all frames. The last negative judgment rejects sufficiency of one slot. [native.py](native.py) also aligns the Lean rows, regenerates the program and tests two mutations, a changed input probe and a collapsed second comparison. Both must exit 2. See [receipt](native.txt). Native arrays are test cases. They supply neither occurrence nor identity.
* [browser.py](browser.py) tests 168 cyclic schedules, 48 rotations on the parent cases, the W=5 tight trace and mobile controls. The default replay regenerates both figures independently of any browser.

## Dependency ledger

[sources.tsv](sources.tsv) carries forward the 45 entries of [30](../30/Replay.md) and adds eight pins. Local mirror commits 76983efc and a1f7e10d can substitute for 7ccb1c6e and 92efb2c0 only after complete tree matching. Each source path is checked by Git blob and SHA-256. [prior30.py](prior30.py) is byte-identical to 30/frame.py. [First publication in this pass](https://github.com/WILLxORxBILLY/obelisk-everything/tree/c93dd9ad91226f2389139106441c55ac6e9c8610/new/correspondences/31).

* Reg, Dict, Guide, F1–F22 and [27 Register](../27/Register.md) identify the inherited 32 words and force laws. F2 otherness, F7 addition, F8 comparison and F18 turn give the sensor identity. F9 handles Boolean products, F15–16 decide force on fibres and F20–22 motivate testing all permitted continuations. The compound turn and pairing language also includes F19 in the signature obstruction. S12 §4.1 and S14 supply the December 21 reduction and assumption discipline. The controller is classical logic over these operations.
* S0, S1, Six11, Fixed0–6 and 21/Shared distinguish execution, contact, calibration and locator assumptions. Actor recurrence, the pairing chart, probe preparation and one bound return are supplied. No probability, external label, Hilbert interpretation or native occurrence scheduler is derived. The older hidden-qubit contact model has different operations.
* 29/Orbit, Repair, Resident and incidence files specify the finite target. The indexed flag motivation from [gln](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/ChargedBits/Defs.lean#L10-L32) is upstream. No assumption about its arithmetic conclusions enters the proof. 30/Acquisition, Echo and Rigidity supply the earlier sweep and ordered signature inverse. 11/Square, Cross and Controls supply the distinct four-parent model and separate signed-lift conditions.

## External comparison

These are targeted prior-art checks against primary records and abstracts, not an exhaustive review or priority certificate. All arguments needed for the new acquisition claims are given in the four proof files, with finite computations as indicated.

* [Dong, Gao, Yin and Li](https://arxiv.org/abs/2204.02617) study nondeterministic observations with output fairness. [FOND planning with explicit fairness assumptions](https://jair.org/index.php/jair/article/view/13599) studies fair planning. Here an actor must recur globally and may always avoid a particular command. Assuming every actor-command pair recurs would change the lower bound. The stalling witness exploits this distinction.
* [Generalized Framework for Group Testing](https://arxiv.org/abs/2112.01340) considers adversarial feedback and expressiveness. Our selector returns a single visitor's answer, with global recurrence and the binary primal-dual basis constraint. The saturation count uses that constraint.
* [Ar, Lipton, Rubinfeld and Sudan](https://doi.org/10.1137/S0097539796297577) study mixed polynomial data. [Goldreich, Rubinfeld and Sudan](https://doi.org/10.1137/S0895480198344540) study highly noisy polynomial learning. [Roth and Ruckenstein](https://doi.org/10.1109/18.817522) give the classical decoding and polynomial-root machinery. Credit these methods for interpolation and root recovery. The application here combines a rank-increasing guard, one-visitor binary evaluation, arbitrary mixtures and a deterministic check excluding spurious agreements.
* [Janusz, Theorem 19](https://doi.org/10.1016/j.ffa.2006.05.001) is prior work on the binary orthogonal group and the weight-four operation used in 30. Its use here makes an ordered collision persist even under recurrent observations and arbitrary relational registers.
