# Working with Obelisk

Original explanatory prose, CC BY 4.0. See [license scope](LICENSE.md).

Start at [README](README.md), [theory](theory/THEORY.md), [research status](docs/RESEARCH.md), then the relevant code or [formal guide](theory/proofs/README.md). A reader or Claude agent should be able to explain the project from these public files without a private session history.

## What an explanation must preserve

Cells can move in height and azimuth; the historical fixed-ray model is not the unrestricted current model. A, the reference cone, the drawn region, configuration, full state and observation are different objects. Activation is not progress; a missing result is not numerical zero. The drawing and dynamics are not selected by a passing simulation. Formal correctness is conditional, not empirical validation.

## Reproduce before changing

Use the runnable commands in [verification](docs/VERIFICATION.md). Write a failing regression test before changing behavior. Test the installed package as well as source imports, and the rendered viewer as well as pure geometry. Record actual failures and skipped conditions.

Do not make a test green by replacing a geometric quantity with an easier proxy while retaining its scientific label. Preserve historical mathematical statements and add explicitly scoped successors when semantics change. Do not add a universal measurement method, causal law or fin implementation by editorial implication.

## Contributions

A contribution should identify its question, source edition, changed interfaces, assumptions, tests and limitations. Label synthetic fixtures and model-generated measurements. Public documentation must be self-contained, with functioning local links and no dependency on an unavailable private sibling repository.

Never commit credentials, private dialogue, native hidden reasoning, personal records or third-party material without appropriate publication rights. License original code MIT and original public theory prose/diagrams CC BY 4.0 under the existing material-specific scopes. A repository contribution is not independent scientific confirmation.
