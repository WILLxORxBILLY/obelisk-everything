# Joint Majorana memory through one common encoder and decoder

Start with [the shared-cut paper](output/pdf/shared-cut.pdf). The analytic results are research proofs, without a Lean certification. The unrestricted multiplier is characterized variationally and bounded. Its numerical optimum is undetermined. The occupation-basis result applies when some decoder Kraus representation has each branch output diagonal in a pairing basis on maximally mixed input. This includes the explicit code.

## Reading guide

- Pages 1 to 3 give the exact rate formula, both-marginal inequality and converse, including the matching-parity convention. The 36 independent occupation bits in one translated-filter block use 37 physical modes in a parity sector.
- Pages 4 and 5 construct a trace-preserving code from any admissible state. Page 6 gives a concrete counterexample. The earlier companion note in the parent folder gives more detail on the measurement step at slightly different parameters.
- Pages 7 and 8 prove the restricted converse and express the unrestricted constant as the optimal entropy inequality on even matrices. Pages 9 and 10 improve its upper bound. Page 11 certifies the scalar optimization.

## Verification

Run with Python assertions enabled. The exact numerical certificate needs only the Python standard library. The finite algebra check uses NumPy. The PDF build uses Tectonic on PATH along with Python packages reportlab and pypdf.

    python3 -W error certify.py
    python3 -W error check_identities.py
    python3 build.py

[Saved output](verification.txt) records the checks. The small numerical examples check both Choi marginals and every Bell label at D=8, k=3. They also check reversion and the derivative formulas on deterministic complex test matrices with two, three and four modes. These tests are separate from the analytical arguments. The numerical derivative differences are finite-difference truncation and rounding errors.

## External inputs checked on December 11, 2026

- [Ruskai, Inequalities for Quantum Entropy, arXiv quant-ph/0205064v2](https://arxiv.org/abs/quant-ph/0205064v2), equation (3) and section 4. Strong subadditivity for the encoder environment, reference and classical decoder outcome gives the conditional entropy bound on page 3. Finite dimensions allow passage to singular states by continuity.
- [Tropp, User-Friendly Tail Bounds for Sums of Random Matrices, arXiv 1004.4389v7](https://arxiv.org/abs/1004.4389v7), theorem 6.1(ii). Taking both signs of the centered self-adjoint summands on page 4 with variance at most MK and norm at most 2K gives the stated bound. The scalar case controls the list on page 6.
- [Carlen and Lieb, Optimal Hypercontractivity for Fermi Fields and Related Non-Commutative Integration, arXiv hep-th/9209053v1](https://arxiv.org/abs/hep-th/9209053v1), theorem 4. The normalized-trace inequality with target exponent 2 recovers the baseline finite constant on page 8. The stronger upper bound on pages 9 and 10 uses a separate argument.

The external results are used for the indicated steps. The checks do not establish any claim of literature priority.
