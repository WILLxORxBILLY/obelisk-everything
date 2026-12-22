# Reproducing the report

Work inside this new study. The read-only sibling studies and existing Lean 4.36 Mathlib cache are inputs. Run from the directory containing this file. No Lake build, downloads or external submissions are needed.

~~~sh
python3.12 -B verify_sources.py
python3.12 -B check_graph.py
python3.12 -B menus.py
python3.12 -B return_check.py
python3.12 -B lifts.py
python3.12 -B tripod/verify.py
python3.12 -B frontier/frontier_check.py
bash logic/check.sh
bash frontier/check.sh
bash recheck/verify.sh
python3.12 -B compose.py
export NODE_PATH="$PWD/../frontier-audit-20261220/work/node_modules"
node render.cjs
node validate.cjs
python3.12 -B checks.py
~~~

The export replay needs the installed leanexport, leanchecker, leanchecker-paranoid and nanoda_bin. Its temporary export is removed at exit. The HTML rendering uses the existing marked, KaTeX and jsdom installation. The lookup CSV files include private local paths. Historical timing and query receipts are preserved. Run the earlier recent.py only in a fresh directory if refreshing the live interval. Verify a preserved edition with the local manifest before regenerating any of its outputs.

The all-input sharp quantum result, stationary extension, phase comparison, and return theorems are written proofs. The graph and future-row Lean statements have explicit narrower scopes. For the construction in Problem 6.2 inspect the PK and HLL parameters of the theorem in recheck/Gauge/Result.lean. In this study "Ready" means the scoped mathematical submission has a complete written argument or a specified finite certificate, subject to ordinary author review. It does not imply every assertion was checked in Lean.
