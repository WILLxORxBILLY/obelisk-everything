OBELISK PROOF PACKAGE

Start with PROOF.html. It combines the core proof, distribution/axes extensions, the coupled realization, certificate scope, and audit resolution.

Result
  A precise, non-vacuous conditional formalization and constructive realization of the clarified framework, with written proofs and independently recompiled Lean certificates for the documented core.

Not claimed
  Empirical validation, a universal social trajectory, a canonical semantic metric, truth/potency from proximity, or a settled interpretation of the historical token T3. Domain choices are explicit parameters, not undiscovered universal primitives.

Primary documents
  PROOF.md                         Core written proof
  EXTENSIONS.md                    L2 distributions, axes, and limit distinctions
  workstreams/22-unified-realization/REPORT.md
                                   Coupled typed-frontier/3D-volume realization
  CERTIFICATE_MAP.md               Exact kernel vs written-proof boundaries
  AUDIT_RESOLUTION.md              Findings, repairs, and review dispositions
  verification.json               Final actual run with hashes and exit codes
  TELEMETRY.json                   Workstream budgets and available telemetry

Re-run the complete verification on this Mac
  uv run --with sympy==1.14.0 python verify_all.py

Acceptance test (includes proof-escape checks)
  uv run --with sympy==1.14.0 python test_delivery.py

The runner independently checks the Mathlib commit, original manifest and toolchain file, every dependency HEAD, and Lean version before compiling. It does not change permissions or global configuration. Stylistic warnings are preserved in logs.

Dependencies
  Lean 4.34.0 and pinned Mathlib are present in the live directory but excluded from the compact ZIP. The archive is not an offline self-contained compiler distribution. Its bootstrap currently targets arm64 macOS; other platforms need the matching Lean toolchain explicitly supplied through LEAN_HOME.

To acquire the pinned dependency tree after extracting the archive
  /bin/sh workstreams/12-real-analysis-certificate/bootstrap.sh

Then run the verification commands above. The bootstrap's environment propagation was exercised RED/GREEN in a relocated source tree with an independent Mathlib checkout and a reused, verified Lean distribution.

Archive integrity
  python verify_archive.py /absolute/path/to/the/package.zip

Manifest verification does not claim to re-prove mathematics. It proves that the archive contains the same bytes as the hashed payload. Actual compiler and checker runs are recorded separately.

Navigation and evidence
  Workstreams are independently assigned research/audit/certificate tasks. Their reports are workpapers; historical statements superseded by AUDIT_RESOLUTION.md are not revived by appearing in the archive.
  The legacy 07 active interface was vacuous. Its diagnostic proof is intentional; use repaired10 for signed-interaction claims.
  The actual cone certificate is21. The ball used inside that proof establishes an interior point; it is not substituted for the cone.
  integrated_witness.py and its SVG trace match core theorem10 exactly. The unified realization lifts the same scalar history into an anisotropic 3D scaffold through an exact volume polynomial.
  Numerical examples are synthetic mathematical witnesses, not observed social data. Samples and algebra checks are not counted as independent theorems.
