# GitHub automation

## Purpose

This folder holds automation that checks changes to the repository.
Workflows call verification commands; they do not implement a second model.

## Accepted automation boundary

Workflows call the same repository verification commands that contributors
can run locally. Checks must not exist only inside workflow definitions.
Applications do not require GitHub access unless a specific application declares
that requirement. CI results do not establish empirical measurement validity.

## Intended coverage

- Software tests.
- Included machine-checkable proofs.
- Documentation and links.
- Installation and execution of the included runnable application.

## Active checks in this revision

[architecture.yml](workflows/architecture.yml) runs:

1. [Document-checker tests](scripts/test_check_docs.py) and
   [package workflow scope tests](scripts/test_package_workflow.py), plus
   [selected constructed research examples](scripts/test_research_examples.py).
2. [Relative Markdown file-link checks](scripts/check_docs.py), and the
   [claims register check](scripts/claims_register.py) with its
   [tests](scripts/test_claims_register.py): a stale `theory/CLAIMS.jsonl`,
   a bad record header, a reused identifier, an unresolved typed link or an
   unbound proof claim id fails CI.
3. [Research checker tests](scripts/test_research.mjs) and
   [rendering, privacy, coverage, and local heading checks](scripts/check_research.mjs).
4. Whitespace checks against the empty repository baseline.

The Python utilities use the standard library. The research check uses Node.js
22 and locked Markdown, heading, and KaTeX development dependencies. These are
not Obelisk runtime dependencies. Local commands and limits are in the
[integration note](../theory/RESEARCH-INTEGRATION.md).

The original Python link check covers simple inline relative file links.
The research check also covers local heading fragments and rendered Markdown
links, including reference links and URL parentheses. Neither checks external
URL availability. The [editorial contract](scripts/research_contract.json)
fixes the checked source numbers, exact URLs, core theory text, and scope markers.
An intentional contract change needs its own source and scope explanation.

[package.yml](workflows/package.yml) calls
[check_package.py](scripts/check_package.py) to build both distribution types,
check archive contents and the MIT license, and test clean installations.
It covers macOS, Windows, and Linux with Python 3.12, 3.13, and 3.14. Package
metadata checks run separately. No release is uploaded.

The package matrix runs when package code, tests, build inputs, licenses,
applications, or CI files change. Documentation-only and source-audit-only
changes do not start that matrix. The architecture workflow still runs on every
pull request and push to `main`, including its workflow scope tests.

Keep the package path lists aligned with new build inputs. No branch rule
currently requires a package matrix check on documentation-only changes.
If required checks are added, account for path-filtered workflows: GitHub can
leave a required check pending when its workflow does not run.

There is no model, proof, or application check yet. Those require real
verification targets. Their absence is not represented as success.
Issue templates, automated releases, and other GitHub features remain optional.

See [architecture](../design/ARCHITECTURE.md).
