# Obelisk · Complete edition

Open [the phone PDF](output/pdf/Obelisk-Complete.pdf) or the [offline reader](index.html). Both include the foundations, the 32-word dictionary, the full technical chapters, decision register, implementation audit and 99 historical reviews. The PDF uses linked, precalculated handoff pages. The browser also searches 407 readings and displays their finite evidence. Source links require the local workspace.

[Complete narrative in Markdown](Complete.md) · [Foundations alone](Foundations.md) · [Technical chapters](Blueprint.md) · [Decisions](Decisions.md) · [Implementation](Implementation.md) · [Coverage](Coverage.md)

### What changed

The opening guide incorporates the twelve-part foundational explanation, all 29 numbered concepts, the 18 invariants with operational tests and one example per reserved word. It separates the assumed comparison model from the query calculus, the nonlinear extension, what follows mathematically, and the proposed live system. The 16 technical chapters and the historical evidence retain their own scope.

The [new adder](Adder.obl) presents two circuits with the same outputs and different product counts. [Rust result](Adder.json) · [Lean proof](Adder.lean) · [Proof output](lean.log) · [Companion graph](adder-graph.json). These supplement the [preserved historical projection](../obl-implementation-edition/evidence.sqlite). They do not change its IDs or count as a new production implementation.

### Reproduce

Use a scratch folder with the same sibling paths. Verify this edition with `shasum -a 256 -c SHA256SUMS`. The historical material is validated against the sibling manifest. The additional guide reads the saved public answer in this thread and the local 32-word register. No external upload is required.

~~~sh
mkdir -p tmp/pdfs output/pdf
../fundamental-9d56c052/.local/target/debug/obelisk-lang run Adder.obl > Adder.json
"$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean" -j1 -DwarningAsError=true Adder.lean > lean.log
python3 -B adder.py
python3 -B make.py
node render.mjs
node qa.mjs
"$HOME/.cache/codex-runtimes/codex-primary-runtime/dependencies/python/bin/python" -B phone.py
~~~

The PDF build uses the supplied mock-keychain Chrome flags, a temporary profile and the existing home directory. PDF metadata can vary on regeneration. The validation checks the page links and all displayed successor outcomes. See [browser checks](qa.log) and [PDF checks](phone.log). All records here are private.
