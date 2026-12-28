# Research integration

This revision adds a connected research explanation beside the theory explanation.
It does not add a driving law, measurement method, proof package, or application.
Original prose in this note is licensed under [CC BY 4.0](../LICENSES/CC-BY-4.0.txt).

## Reading route

1. [Theory](THEORY.md): objects, geometry, State Law, and application boundary.
2. [Connected research](CONNECTED-RESEARCH.md): explanatory connections and their conditions.
3. [References](REFERENCES.md): external works, exact URLs, passages, and reading limits.

The theory explanation uses the earlier editorial draft as its baseline.
The substantive clarification concerns self-duality: the full 45° cone is
self-dual under the stated Euclidean pairing and common unit. The bounded
reference solid is a truncation of that cone. The supporting result is
[Zhou and Chen, Theorem 2.1(c)](REFERENCES.md#source-79).

Relative to the earlier theory explanation, this revision adds license and
editorial-status notices, reading links, and a research navigation section.
It changes only the self-duality paragraph within the numbered theory sections.
The other numbered sections, including the complete State Law, are retained.
All original mathematical expressions are retained in their original order.

The research companion preserves the developed connections without converting
them into universal laws. This includes the full probability development,
the Deacon correspondences, and the conditional geometric and physical results.
Levin remains foundational as explanation. Mathematical Platonism remains an
intuition, inspiration, or hypothesis. Constructed examples are not observed data.

The accounted interior and its mathematical conditions are existing theory.
Its interpretation remains separate. The interior share is not a reading and
does not enter L3 or V. Hull and shadow remain candidate exterior rules.

## Historical checkpoint

[Issue 1](https://github.com/canonicledaddy/obelisk/issues/1) and the original
[theory-folder checkpoint](README.md) retain the exact earlier
**nothing decided** text. The new work does not rewrite that historical state.
[Issue 8](https://github.com/canonicledaddy/obelisk/issues/8) defines this separate,
bounded integration. It does not approve the remaining folder design or turn
research explanations into new theory statements.

## Checks and their limits

The document checks require Node.js 22 or later and Python 3.9 or later.
Install only the development dependencies:

```sh
npm ci --prefix .github/scripts --ignore-scripts
python3 -B -m unittest discover -s .github/scripts -p 'test_*.py' -v
node --test .github/scripts/test_research.mjs
python3 -B .github/scripts/check_docs.py
node .github/scripts/check_research.mjs
```

The research check parses Markdown, renders mathematical expressions with
strict KaTeX errors, checks local file and heading targets, and checks the
reading documents for private source markers. It checks source-number coverage,
exact bibliography URL identity, and the declared section coverage.
The Python example tests repeat only the constructed calculations used in this
integration. It is not a replay of every source calculation.

The tests inject malformed math, private identifiers, missing content, changed
source URLs, and broken links. These are mechanical checks. A separate editorial
comparison is needed to establish that a source's meaning and qualifications
were preserved. External URL availability, full-paper rereading, Lean proofs,
empirical validation, and Deacon simulation replay are not claimed.

These tools are documentation dependencies, not package runtime dependencies.
They do not select a model or a scientific method. CI uses the same commands.
