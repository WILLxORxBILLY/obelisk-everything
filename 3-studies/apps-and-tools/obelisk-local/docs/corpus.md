# Corpus audit and executable encodings

The release accounts for each of the 1,910 files marked source-only in Obelisk Local 1.5. The input is the same digest-pinned extensions archive. The [file ledger](corpus-coverage.tsv) lists a path, source hash and disposition for every file.

| Source language | Files audited | Result |
|---|---:|---|
| Lean | 917 | 686 original modules compiled. 358 can be rechecked on demand with the installed dependency order. |
| Python | 421 | 845 original function bodies from 237 files translated to a sealed instruction format. |
| JavaScript and CommonJS | 79 | Two mathematical adaptations. The rest include 53 browser or mixed files, 14 build/test or mixed files, one generated data file and nine other unported source files. |
| C++ | 3 | Three data-oriented tools for the menu test, finite-field Krylov minor and six-strand braid evaluation. |
| Markdown and TeX | 490 | Source and heading index. Prose includes hypotheses, proofs, experiment notes and material dependent on other sources. |

Use corpus_search with a path fragment, function name or exact source ID. Each Python ID lists the original function range, argument names and optional parameters. Deferred functions include the first syntax or binding obstacle detected. Tools for reviewed numerical adaptations appear on their source records. A translation status alone says which source bodies passed the supported-language checks. Specific comparison tests establish the execution evidence.

Use corpus_run with the source ID, function name, positional args and optional kwargs. The runtime accepts only JSON data. Use {"rational":["5","3"]} for 5/3 or {"complex":[3,4]} for a floating complex value. It returns the source hash, line and JSON result. This interpreter covers selected untangled function bodies and their resolvable same-file helpers. It omits module setup, unsupported libraries, I/O, format interpolation, and arbitrary dispatch. Set iteration uses a deterministic order. A source statement that relied on incidental traversal order may choose a different witness. Work and operand sizes are bounded.

For Lean, corpus_search returns the diagnostic status and local dependency paths. The audit ran the original source bytes against the pinned compiler in a sandbox. The two dependency resolvers prioritize enclosing directories, with a second attempt using the closest unambiguous archived candidate. Compiled modules needed their resolved import closure. Of the unfinished modules, 70 have unresolved imports, 136 depend on an uncompiled module, 19 failed to elaborate, two have cycles or blocked imports and four require source review. The [recorded outcomes](lean-corpus-evidence.json.gz) include a report digest for each successful module. The runtime command lean_corpus_check re-elaborates only the 358 successful modules that fit its installed dependency order with no additional staged local modules. The remaining 328 successful modules have build evidence.

## Extensions of binary × sign

| Tool | Original source | Executable representation |
|---|---|---|
| [core_terms](../examples/core_terms.json) | minimum-recovery/recursive-otherness/Terms.lean | Compacts recursive common-probe disagreement into binary atom masks, preserves the supplied form and checks the signed commutator for each requested comparison. |
| [core_gram](../examples/core_gram.json) | one-law/Scalar.lean, Gram.lean and Counts.lean | Signed binary counts give rational amplitudes. Gram records, invariant removal, exact rational effects and signed-word quantum transport use separate explicit fields. |
| [core_interpolation](../examples/core_interpolation.json) | exchange-memory/interpolate.py | Runs the translated original compiler on a finite injective table of rational ports and verifies every row through the resulting gates. The gate list is reusable on new ports. |
| [core_link_transport](../examples/core_link_transport.json) | gravity-record-dynamics/links.py | Exact Gaussian-rational matrix product, determinant duality, order reversal and Hermitian transport for supplied links. |
| [core_grid](../examples/core_grid.json) and [core_turn](../examples/core_turn.json) | otherness/grid.js and cell-and-milieu/turn.js | Rectangular endpoint mismatch and parity, and the original phase-dependent illumination with optional sign retention. |
| [core_beta_menu](../examples/core_beta_menu.json) | beta-relations/census.cpp | Mask intersections and both feasibility closures on supplied menus and witnesses. |
| [core_krylov](../examples/core_krylov.json) | Otherness-Discoveries-2006/krylov/verify.cpp | Pooled rank and certified minor over a prime field. Supports the original ring-pair generator and caller-supplied generators and sensors. |
| [core_fibonacci](../examples/core_fibonacci.json) | categorical-overlap/fibonacci_three_search.cpp | Two modular evaluations of supplied signed braid words in the same six-strand representation. Zero in both evaluations leaves exact vanishing open. |

Feed records from core_terms, core_gram or core_grid into core_compile via problem_flow. Compose the resulting state transitions and table using core_apply. Projective interpolation gates also work with problem_flow. Each operation preserves its own input conventions. The archived C++ search drivers used fixed censuses and bounds. The new operations generalize individual calculations inside those drivers to caller data.

## Premises and completeness

The original binary exchange and conditional mark sign generate the signed word law. The [core derivation](logic.md) gives the normal form and preserves the factor of i that distinguishes the real quarter-turn from the Hermitian operator.

The Gram construction uses a separate rational scalar system and outer-product formation. The measurement operation also accepts an effect and uses the trace rule. The original reverse analysis gives a concrete ambiguity. At unit-direction overlap 1/2, both the linear probability response (1+t)/2 and cubic response (1+t³)/2 respect reversal, complementation and unit endpoints. Their predictions are 3/4 and 9/16. Specifying the signed algebra and those symmetries leaves the response ambiguous. Full calibration supplies further constraints. See minimum-recovery/reverse/BinarySign.md in the extensions archive.

Original source IDs and premises stay visible. The 1,442 deferred Python entries, 77 unported JavaScript files and 231 unfinished Lean modules are listed in the audit. This release supplies arbitrary data within the declared formats and limits. Encoding additional numerical algorithms or establishing additional derivations still requires their original mathematics.

## Reproduction

For an installed checkout, run the maintainer commands under the local runtime.

```sh
.runtime/bin/python -IB scripts/audit_lean_corpus.py
.runtime/bin/python -IB scripts/audit_lean_corpus.py --retry
.runtime/bin/python -IB scripts/merge_corpus_proofs.py
.runtime/bin/python -IB scripts/compile_corpus.py
```

The first two commands use temporary directories, the local pinned Lean, a write-scoped sandbox and fixed timeouts. The last two freeze the verified outcome ledger and translate original Python functions without importing or executing the source files. Maintainers regenerating a release must reseal and reinstall after building changes. The local MCP never invokes these maintenance commands.
