# Joint Majorana records

Read [the proof](output/pdf/joint-records.pdf). Pages 2 and 3 give a short counterexample. Pages 4 and 5 improve the constant. Page 6 computes the limiting Bell degree. The theorem concerns the specified monomials simultaneously in one fixed Majorana basis. It makes no promise for arbitrary linear combinations with the same error, or for a record order growing with the system size.

## Reproduce the checks

- Run `python3 check.py --constant` with the Python standard library for rational enclosures of the stronger savings ratio and its reciprocal. It bounds each logarithm using the positive series for twice the inverse hyperbolic tangent and a geometric remainder.
- Run `python3 -W error check.py` with NumPy for the certificate and matrix checks. Run with assertions enabled. The saved output is in [verification.txt](verification.txt). Floating-point residuals can depend on the machine.
- Run `python3 build.py` with Tectonic on PATH and Python packages reportlab and pypdf for the typeset note. The mathematical text is in [joint-records.tex](joint-records.tex).

## Scope of the checks

For each parity and each of 8 and 10 endpoints the script constructs Jordan-Wigner matrices, three interlaced pairs and one spare endpoint. It checks damping and its occupation law, all flips, the full list of eight Bernoulli centers without the typical window, and an explicit encoder and decoder with a cutoff of one excitation. The coherence identity is checked before the cutoff on every test avoiding the spare endpoint and hitting each selected pair at most once. The Bell transform is checked after the cutoff on one representative of every complementary pair of even sets.

These finite runs check the algebra. They use a fixed placement and a full list of centers. The short list's existence, uniform truncation bound, placement averaging, and limit statements follow from the analytic proof. The note is a mathematical argument and has no Lean certification.
