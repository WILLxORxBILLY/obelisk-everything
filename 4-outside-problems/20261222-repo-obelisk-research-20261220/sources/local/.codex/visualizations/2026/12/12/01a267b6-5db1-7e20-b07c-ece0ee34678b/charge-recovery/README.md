# Charge and otherness in Obelisk

**Use one charge type with a reversible change. Let expressions share that operation.** In the language below the four distinctions, the two visible exchanges and the eight signed operations can all be reconstructed. The full v6 proof library has a separate recovery cost.

## What is assumed

I use charge for an element of an arbitrary type. Otherness is a unary operation written as a bar. I assume only that applying it twice returns the input and that there is a charge it changes. The second condition excludes the interpretation in which nothing has an opposite. The type can be infinite and can also contain fixed charges. No preferred charge, magnitude, metric, ratio, time or order on charges enters.

Two variables of this same type are available in the expression language. They are placeholders that can be substituted independently when testing an identity. This is the smallest arity that can exhibit the requested two pairs without constants or more primitive operations. It is a condition on the question being asked. It does not assert two independent physical systems.

## Least information for any expression

[Universal.lean](Universal.lean) proves the general result over Lean Init. Let the available variables be any set I. A term is obtained by taking a variable and applying otherness any finite number of times. Keep only its variable and whether the reversal survives cancellation. Every combination occurs. Two terms agree on every assignment exactly when those two pieces of information agree.

To separate different reversal flags, set every variable to the same charge that changes. To separate different variables with the same flag, assign a charge to one and its reverse to the other. So a lossless code for all evaluations must distinguish every one of these possibilities. For n available variables there are exactly 2n possibilities. If the variable is already known, one bit is optimal. The bar operation is the only symbol of the charge algebra. Bits are used here to account for the information after the fact.

The result covers every equation made from variables and otherness. Quantified choices of physical models or relations outside that language have their own content.

## Exactly which distinctions emerge

With one variable, every expression reduces to the variable or its reverse. With two variables, the entire list is

$$
x,\quad \bar x,\quad y,\quad \bar y.
$$

The proof is induction on the expression. Applying the only operation interchanges a variable and its reverse. To show the four expressions are distinct as functions, take any charge a that changes. Evaluate at x = y = a and then at x = a, y = the reverse of a. The four expressions give four different pairs of answers. This proves a complete decision procedure for **all identities in this term language**.

The correspondence in [Terms.lean](Terms.lean) names the first pair is and isn't, and the second neither and both. Reversing one variable exchanges its pair and fixes the other. The names are a translation into the repository's vocabulary. The free terms carry no preferred names.

## Reversible substitution gives the signed operations

A simultaneous substitution specifies the new expressions for x and y. Reversibility requires different underlying variables in the two images. This allows exchanging the variables and reversing either, both or neither. There are precisely eight choices. [Terms.lean](Terms.lean) proves that every reversible substitution has exactly one representation by the existing v6 Word type. The proof also checks composition against its actual multiplication.

Write S for exchanging the variables, T for reversing x, and C for reversing both. Reversing y is STS. The within-pair reversals commute. Exchanging the roles and reversing one input have a different interaction.

$$
ST=C\,TS,\qquad C=(ST)^2.
$$

ST and TS apply the reversal to opposite variables. Reversing both reconciles the two results. C is simultaneously the operation of reversing the output of every expression. Thus the exchange charge can be constructed using the original operation. Composition here means substitution, with no postulate about time.

## Recover the original dualities internally

Look inside this group for the operations that undo themselves and fail to commute with something. [Reflections.lean](Reflections.lean) proves that exactly four qualify. One dictionary is

| Distinction | Operation |
|---|---|
| is | T |
| isn't | CT |
| neither | S |
| both | CS |

Conjugation by S swaps T with CT and fixes the other pair. Conjugation by T swaps S with CS and fixes the first pair. These actions agree exactly with the v6 definitions onIs and onBoth. The distinction between substitution and conjugation matters. S exchanges whole variable roles in the former action and exchanges one pair of names in the latter.

Two operations induce the same conjugation on every distinction **if and only if** they coincide or differ by C. An observation that records only their effect on the four names therefore loses exactly one binary distinction.

## What the minimum measures

A general substitution can be retained as a choice of whether to exchange roles and of whether to reverse each input. This costs three bits at fixed width. The count describes an encoding outside the axioms.

[Charge.lean](Charge.lean) proves a lower bound even when the sole requested output is the central charge of a composite. Write a word in the normal form C^s S^i T^j and let q read its central exponent in this convention. The three binary answers

$$
q(w),\qquad q(Tw),\qquad q(wS)
$$

are s, s exclusive-or i, and s exclusive-or j. They uniquely reconstruct w. All eight words occur, so every summary that must give the charge in **arbitrary left and right contexts** needs eight distinguishable values. A fixed-width three-bit summary attains the bound. A visible action already supplied to the decoder leaves just one bit to provide. This is not a lower bound on the size of an axiom, the number of physical states, or the description length of the full library.

## Verification status

All four new algebra files passed Lean, including the proof of the minimal representation. [Wall coverage](wall.log) checks the current snapshot ceac0e4. All 10,934 live theorem names appear in the three disjoint manifests. All 670 guard modules containing those names have compiled outputs with matching Lake trace and hash metadata. The [project build, guardrails and audit](https://github.com/WILLxORxBILLY/obelisk-v6/actions/runs/48918646574) passed. Its separate kernel job was still in progress at the last check.

I independently replayed the 42 additions in ec80c36. I stopped two additional local checks during heavy memory contention. The large run established complete dependency coverage before I stopped its kernel phase. The 11 additions in ceac0e4 were inventoried but the local replay did not finish. This report claims neither a completed independent replay of all statements nor their unconditional derivation. The checks below are reproducible, with the expensive runs optional.

## Reconstructing the library

The checked target is the live guarded theorem list at revision a1c9250173d3c2802179d8e2067b66eeb194b351. Archived results, simulations and unsolved conjectures are outside that list. [The stated project assumptions](https://github.com/WILLxORxBILLY/obelisk-v6/blob/a1c9250173d3c2802179d8e2067b66eeb194b351/THEORY.md#L31-L65) describe additional choices for the other branches.

For example, the same charge reversal works on two copies constrained to agree and on two copies allowed to vary independently. Applying the reversal to both preserves each possibility. A pair of unequal charges is admissible only in the second. A claim about all joint configurations needs a composition rule. The local charge data cannot decide it. Similarly, realizing the substitutions as linear maps, selecting positive states and interpreting a physical orientation require their respective assumptions.

For recovery, factor out the common term calculus once. Retain the additional definitions and hypotheses where a family of proofs needs them. Keep each shared proof once and follow references. If target statements, definitions and a sound proof verifier are already supplied, arbitrary proof search by dovetailing verifier runs on candidate proofs can in principle replace proof payload for provable statements. That trade can demand prohibitive computation and still needs the target statements. It supplies no missing interpretation.

[roots.py](roots.py) checks the stored dependency graph. If only theorem names can be chosen as handles, 4,015 are necessary and sufficient. Every theorem outside that set is reachable from it, and no theorem in the set is reachable from another theorem. If definitions can also be handles, 4,013 theorem nodes have no incoming edge and must be selected. They miss two theorems. One definition reaches both, yielding a minimum of 4,014 handles. These are indices into previously stored proofs. Keeping that definition also pulls in three more guarded definitions. The handle count does not minimize file size. Of the 10,881 theorem statements, 82 carry an external label in the project inventory. Their hypotheses remain part of their statements.

[Recheck.lean](Recheck.lean) loads compiled declarations to extract the proof bodies and separately builds an environment containing only the external imports. It rejects a project module in that base, unfolds references starting from the mixed handles, rejects new axioms in the resulting project pool, and asks the Lean kernel to check it. The last step compares every target's type and universe parameters to the original. This checks stored arguments with their hypotheses intact. It does not infer those arguments from the charge operation.

### Reproduction

The original run used the compiled checkout at a1c9250 and the matching axiom-backend/data inventory. For reproduction use Lean 4.36.0 with a built checkout of a1c9250, ec80c36 or ceac0e4 and the a1c9250 inventory. The latter two checkouts extend the original set of modules. The original handle counts are for a1c9250 only. Paths default to the local workspace. Set OBELISK_REPO and OBELISK_INDEX to override them.

```sh
bash run.sh algebra
bash run.sh replay
```

For the update at [ec80c36](https://github.com/WILLxORxBILLY/obelisk-v6/commit/ec80c36cc222cb36843d5805430773e7f6811dd6) run `bash delta.sh` on that built revision. [delta.py](delta.py) compares the guarded names at both revisions and verifies the two new source files. No earlier guarded theorem name was removed. [Delta.lean](Delta.lean) replays the 42 additions using their imported modules as the base and excluding both new modules. See [delta.log](delta.log). Neither the branch hypotheses nor the compiled proof data are reconstructed from charge alone.

On ceac0e4, run `python3 audit_wall.py` to check the guard inventory and local compile metadata. Run `python3 extend.py ec80c36 ceac0e4` to reattempt the optional kernel check for the 11 further additions. [extend.py](extend.py) requires an additive change with existing modules unmodified. Kernel replay can take substantial time and memory. Avoid running duplicate checks while another full replay is in progress.

Of the two commands above, the first checks the new algebra proofs. The second rebuilds the handle lists and replays the project declarations. The corresponding logs are [universal identities](universal.log), [terms](terms.log), [substitutions observed by conjugation](reflections.log), [charge](charge.log), [dependency coverage](graph.log) and [kernel replay](replay.log).
