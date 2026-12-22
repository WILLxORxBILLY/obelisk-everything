# Capacity argument and finite checks

Self-review of [Capacity](Capacity.md) and its dependencies. This is a study record. It does not add a theorem to the live Lean registry. The reference checkout is a876894371a9f56a1a0670d20734fbb2b49933cf. The study files are local additions.

## Claim under review

For every finite instrument in the [eight-charge contract](README.md#what-is-supplied) attaining optimal common interval visibility at independent noise 1/5, the unassisted quantum capacity of the entire retained channel is 2.866564814914… qubits per independent use. The input is the 128-dimensional complex space spanned by even error-free charges. The output is a direct sum of quantum registers of dimension at most eight, labeled by the public report and private flags. Errors are bitwise XOR. Relative signs use Hermitian swaps. Entropy uses log base two.

The universal quantifier concerns the channel before readout. The optimizing prior in a capacity problem can differ from the prior in a visibility test. The nontrivial obligation is to show that the uniform prior maximizes the entropy for **every** common optimizer, including nonsymmetric ones.

| Step | Evidence | Review |
|---|---|---|
| Exact recovery implies orthogonal supports within each branch | Internal argument in [Proof §1](Proof.md) | Correct-guess effects have eigenvalues one or zero on the respective supports. The hidden index stays outside the reader. |
| All active branches are coherent filters on eight levels | Internal argument in [Proof §§2–4](Proof.md) plus [finite determinants](supports.py) | Sorting preserves the public error layers. Equality fills the dimension bound. Connected supported edges force collinear hidden rays by saturation. The extra weight-four shape has zero mass in the regime under review. |
| The complement is classical and can be simulated by discarding the quantum system | Internal construction in [Capacity](Capacity.md) | One Kraus operator per flag suffices. Copying the flag to a complementary register removes off-diagonal terms in that register. Orthogonal levels remove the remaining input cross terms. |
| Quantum capacity equals maximized single-use coherent information | External theorem | [Devetak, Proposition 7](https://arxiv.org/pdf/quant-ph/0304127#page=14) gives the regularized formula. [Devetak and Shor, Appendix B](https://arxiv.org/pdf/quant-ph/0311131#page=13) give the reduction for degradable channels. The channel here has finite input and output and is used independently. No decoding side information beyond its output is assumed. |
| It suffices to optimize ordinary conditional entropy | Internal deduction | For fixed input diagonal, dephasing is a mixture of sign unitaries at output, preserving the complement. It maximizes the output entropy at that diagonal by concavity. Conditional orthogonality gives H(X given F). |
| Uniform input is optimal | Internal argument plus [integer checks](audit_capacity.py) | Nonnegative relative entropy against the uniform-prior posteriors bounds the objective by the expectation of a cost per input. The common entry equations remove the only possible nonconstant components of this cost. |
| Reported decimal prefix | [Exact enclosure](capacity.py) and separate [decimal calculation](audit_capacity.py) | Positive intervals permit division. The logarithm series is enclosed by a geometric tail. The alternate route obtains the same prefix and is a cross-check only. |

### Checks on the asymmetry argument

* Frequencies on the even subgroup identify a character and its complement. On odd centers those two characters differ by sign. The code tests all 70 balanced characters, including these redundant representatives.
* At odd frequencies the two complementary error contributions cancel. At weight four the sum of coordinate signs is zero. At weight zero or eight the zero sum of the singleton perturbations is essential.
* At a weight-two frequency A, choose exactly that shift. The two orientations of its contribution have the same sign. Odd reports contribute zero to the difference because the odd error prices are constant and their center perturbations have only weight-four frequencies.
* The remaining multiplier vanishes at s=1/8. The argument treats that case separately by uniform posteriors. At the lower switch, a formally singular extra shape does not give another active row because its required total probability is zero. Below the switch this review does not establish an asymmetric capacity formula.
* A maximum of mean contrast alone does not supply the pointwise shift equations. The result would not follow from symmetrizing a single proposed optimizer.

### Computation record

The [contract](audit-contract.json) names the only execution input, [audit_capacity.py](audit_capacity.py). The [Mathbox manifest](audit-run/manifest.json) records CPython 3.9.6 and a completed deterministic run with no random seed. The [result](audit-run/result.json) covers 1,960 exact quadratic identities by three integer evaluations each and 14,000 vanishing character sums. The alternate calculation constructs the moments on all 256 strings, solves the scalar equation by decimal bisection and eliminates center weights from the highest error layer. It verifies each incidence sum before computing the entropies. It imports no study modules.

**Verdict.** Implementation and finite assertions verified in the stated range. The channel conclusion uses the written reductions and cited coding results. Independent arithmetic does not replace those steps or an independent referee. The recorded digits beyond the rational enclosure in [checks.txt](checks.txt) are numerical.

Reproduce the finite checks with `python3 -B audit_capacity.py`. To record another Mathbox run, set `skill` to the computation-audit skill directory and use a fresh output directory. Keep the child version in the contract consistent with the local interpreter.

    python3 "$skill/scripts/run_experiment.py" --root "$PWD" --contract "$PWD/audit-contract.json" \
      --input audit_capacity.py --output new-run --result new-run/result.json \
      --timeout 45 --max-output-bytes 1048576 --max-cpu-seconds 30 --max-threads 1 \
      -- /usr/bin/python3 -B audit_capacity.py new-run/result.json
    python3 "$skill/scripts/validate_manifest.py" new-run/manifest.json --root "$PWD"

The initial batch wrapper passed the script name as a result argument. The hash check caught the overwritten checker. The source was recovered against its original SHA-256, then hardened to create only a fresh JSON result. The wrapper now strips its own argument. The recorded run uses the corrected source.

### Reviewed file hashes

    edb7ac17ca0814ff4c53d70454a769f8d441b61e3a877850c93631bdab296973  Proof.md
    189494d8b020e3384303469e058e63369828ba0434fcba9f9a71f1e04175994e  Capacity.md
    1e76e50a24bda93fda8fd2a68cafb9308a838bec2c3324e068da0c3f24de7421  capacity.py
    c43ee947f67ec7f09ff0e9d0cd164aab5aaf185aa4328a62b7322fbba4709dae  audit_capacity.py
