# TOML parser

Run: python3.11 /project/toml_parser.py < input.toml

Standard-library-only recursive-descent TOML parser. Reads UTF-8 stdin and
writes one tagged JSON document on success. Invalid input produces a diagnostic
on stderr and a nonzero exit status, with no JSON on stdout.

Tables and table arrays track implicit, explicit, dotted-key, and sealed inline
table definitions. Scalars retain tagged string values; dates and times are
normalized to RFC 3339 separators. Floating-point numbers use Python binary64.

Local checks: python3.11 /project/test_local.py
No external conformance suite or hidden checks were run.

Additional local suites:
- python3.11 /project/test_extended.py: 289 edge-case checks covering
  namespace redefinitions, controls, Unicode, numeric grammar, and dates.
- python3.11 /project/test_generated.py: 1000 deterministic generated tagged
  value comparisons and 50 independent table-array checks.

All three suites passed under Python 3.11 after the namespace-tracking fix.
