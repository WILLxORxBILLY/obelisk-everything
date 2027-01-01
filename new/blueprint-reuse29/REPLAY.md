# Reproduce the combined result

Run inside the extracted `Obelisk-Alpha-30` directory. The archive includes pinned sources and data. Install Linux tools, Python 3.12 with assertions, GNU sha256sum, Bash, Node 24, Swift 6.0.3, Rust/Cargo 1.90 and Lean 4.36.0. Use the locked crates via Cargo or populate the Cargo cache first. No Git checkout is required for replay. For the optional offline UI tests install Python Playwright and Chromium. Set CHROMIUM if needed.

~~~sh
sha256sum --quiet -c SHA256SUMS
cd new/blueprint-reuse29
python3 -Bu replay.py --browser
~~~

Omit `--browser` for the computational run. An unmodified run rebuilds Swift and Rust in temporary storage. It compares the 77 original payload digests with the source baseline, then the later five programs and **adapted** Lean certificates. Raw certification's missing StandardComplexity import is explicitly tested. See [verify_native.py](../blueprint-dec21/verify_native.py). The later controls remove exactly that import from those generated files, never from a foundation. The new Lean checks use Std. If both binaries are already available, `--exe /absolute/path/to/obelisk-lang --finite /absolute/path/to/finite` skips the two builds and original program replays. It still regenerates the new native outputs and all their individual reversed judgments. [Cold run receipt](cold.log) omits compiler progress and transient paths.

## Use the uniform receiver

~~~sh
python3 -B compiler/run.py < compiler/queries.jsonl | diff - compiler/answers.jsonl
python3 -B compiler/fixtures.py
python3 -B compiler/shared.py
python3 -B rust/check.py
python3 -B lean/check.py
lean compiler/Gate.lean
~~~

Each input line is one JSON object. Sites and layer addresses are zero-based. `sites` is the charged width, limited to 24 times the explicit serialized input length. `offset` is the optional known initial word. Each entry of `choices` is a list of local edges `[from,to,weight]` with default weight one. Their indices are the stable occurrence labels for that layer. Start and finish at control zero. Distinct edges remain distinct, including weight zero. For each layer choose once. The program then uses the named labels.

* `["interval",i,l]` enacts a prefix at origin l, length equal to layer i's local label number.
* `["menu",i,l,lengths]` restricts or relabels this placement with an explicit list of stop lengths.
* `["return",i,triples]` replays the complete 0001–0021–0022–0000–0001 return at a prepared base. Supply one trit triple per layer label. The script derives the four translations from the regenerated graph. A second invocation uses the same label. This represents the XOR return, not an assertion that the evaluator physically selects the matching.
* `["tap",site,bit]` adds a persistent observation equation. All earlier observations survive. `alternatives` are optional additional corrected targets as integers, first tap least significant. `forceLast` asks which displacement bit values of the last tap survive all previous taps. Undo the known initial bit translation to report a physical bit. `rank` requests an explicit zero-based witness and receipts. An out-of-range rank is invalid. `cap` bounds the total generated states of each plan. Width exhaustion gives a separate status. It says nothing about support.

The CLI reads well-formed programs, constructs the plans from scratch, returns exact integer outputs and never requests a table of answers. The host index used by `rank` is charged. The examples include a zero-mass survivor, a saved return, correlated transitions, binary elimination, an invalid rank and a width refusal. The test generators also supply explicit local menus directly to Tape. Their legal origins and label restrictions are documented separately.

## Cost and provenance

For machine-specific times run `OBL=/path/to/obelisk-lang python3 -B measure.py`. Each time includes the indicated Python operation or launching the native interpreter and reading its full JSON. Traced Python peak bytes cover a new construction, evaluation and one unrank after creating the tape. Output file size is not workspace size. The [ledger](REPORT-30.md) gives bit and product counts. Timings vary with concurrent load.

[Wiring](wiring/README.md) and [lineage](lineage/README.md) also identify the historical Git objects for the optional source-forensics scripts. Those large recovery ZIPs and the externally cited source paper are not redistributed. The verified numerical and native replay does not fetch them. [Blueprint 29](../blueprint-unary/README.md) documents the polynomial reduction and bounded oracle runs. [Distribution script](dist.py) collects the unpacked code and data from this checkout or extracted tree and excludes delivery directories to avoid recursion.
