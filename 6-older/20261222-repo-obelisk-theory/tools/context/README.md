# Context public-source tooling

Optional research/application tooling, **not Obelisk theory authority, an empirical mapping, or part of the dependency-free root Python package**. Uses the official `context.dev` SDK for one bounded Context request per invocation. No account creation, publishing, browser API key, local repository upload, cloning, crawl, batch, monitor, paid-plan change or top-up functionality.

Verified locally on **2026-10-20**: the 30-test offline suite passes, the browser claim supplied a working key, and one real `repo-docs --mode fast` invocation produced structured JSON and a seven-section site. It used **10 credits total**, matching both response usage fields and the account balance change; no retries, purchases, billing changes, private-content uploads or publication occurred. Research shares the tested Answers path; fresh-page grounding and ultra mode were checked offline, not live.

**Generated content still requires review.** The live sample contained blank URLs in code examples, a TLS-verification-disabled snippet, and an incorrect Python-version claim. A successful API call is not evidence that its answer or commands are reliable. Do not execute generated examples or publish the draft without checking the original sources. This is not a claim about Mintlify or a replacement for source review. The initial 10-credit test allowance is spent; further live work requires new authorization.

## Isolated installation

Run from the repository root with Python 3.9 or newer:

```sh
python3 -m venv tools/context/.venv
tools/context/.venv/bin/python -m pip install -r tools/context/requirements.lock
tools/context/.venv/bin/python -m pip check
tools/context/.venv/bin/python tools/context/context_cli.py --help
```

The tested environment is Python 3.9.6 and `context.dev==2.31.0`; `requirements.lock` pins all tested runtime dependencies. `requirements.txt` pins the SDK alone for environments that need to resolve platform-compatible dependencies. Use a maintained newer Python when available and rerun the offline suite. The bundled arkenOS Python 3.12 file was not shell-executable during implementation; no application/runtime permissions were changed. This does not lower the separate root package's Python requirement.

No global installation or `gh` is needed. From `tools/context/`, `.venv/bin/python -m context_tools --help` is equivalent to the script entry point.

## Inspect plans first — no key or network required

```sh
tools/context/.venv/bin/python tools/context/context_cli.py research \
  'What does the public documentation say about Python virtual environments?' \
  --mode fast --dry-run

tools/context/.venv/bin/python tools/context/context_cli.py ground \
  https://example.com/ --dry-run

tools/context/.venv/bin/python tools/context/context_cli.py repo-docs \
  https://github.com/octocat/Hello-World --mode fast \
  --brand 'Example team' --title 'Draft documentation' --accent '#3158a8' --dry-run
```

Plans show request counts, the fixed host, parameters, deadlines, nominal credits and caveats. Dry-run reads only a caller-selected example JSON file if supplied; it does not load a key, resolve DNS, contact GitHub/Context, or create output files.

## Credentials and explicit authorization

A separately authorized operator provisions `CONTEXT_DEV_API_KEY` in the process environment, or in **untracked/ignored** `tools/context/.env.local` with owner-only mode `0600`. The process environment takes precedence. No key argument exists and no key is put in the browser.

`.env.example` has a blank value. The optional loader accepts one unquoted `CONTEXT_DEV_API_KEY=value` line, reads only that variable, ignores unrelated lines, never runs shell expressions, and never rewrites the file or environment. It rejects duplicate keys, unsafe modes/ownership, symlinks and hard links. Keep unrelated settings intact when provisioning the key; never commit it, even with force-add. Do not paste a key into a task, URL, example, brand or title. Git ignores `.env*`, `.venv/`, Python caches and `outputs/` locally under this tool.

Every live invocation requires both:

- `--authorize-credits N`: explicit per-command approval for at least the nominal cost.
- `--public-inputs-confirmed`: confirmation that the task, URL and example object contain only public information and no secrets.

Nominal credits as documented 2026-10-20: Answers `fast` **10**, `ultra` **100**; fresh Markdown Scrape **1** with OCR/actions/extraction disabled. **The budget is a local admission check, not a guaranteed invoice cap.** Pricing can change; partial/successful results and some missing targets may be charged. This tool neither checks account balance (that would be another request) nor buys credits. Missing usage is `null`, not zero; response header and body usage are retained separately and disagreement is flagged.

Authorization/key/validation failures make **no network calls**. Approved `repo-docs` adds one anonymous GitHub metadata GET before its one Context request. Explicit input URLs receive a DNS public-address check after the gates. All Context calls use the fixed `https://api.context.dev/v1` host, `max_retries=0`, no redirects, and no ambient HTTP proxies. SDK host overrides are ignored and custom SDK header environment settings are rejected. SDK/httpx/httpcore diagnostic loggers are suppressed to prevent raw exception/request leakage, including for importable use.

## The three paths

These examples are **live-call templates**, not approval to run them. Use them only after separate signup/key provisioning and credit approval.

### Structured research

```sh
tools/context/.venv/bin/python tools/context/context_cli.py research \
  'Compare the documented public Python virtual-environment workflows.' \
  --mode ultra --example-json tools/context/examples/research-example.json \
  --authorize-credits 100 --public-inputs-confirmed \
  --output-dir tools/context/outputs/research
```

`--mode fast|ultra` is mandatory. Omit `--example-json` to use the default answer/findings/source_urls/unknowns example. **It is an example answer object, not JSON Schema**; it is sent to the API. Limits: task at most 2,000 characters; example at most 16,000 serialized characters, 8 levels and 500 values (conservative counting includes the root). Unknown/missing/null facts are allowed and retained; incompatible present response types fail safely.

Saves `answer.json` with the structured answer, source list, mode/request plan, timestamp, request ID, partial state, caveats and available usage. A successful response is **not automatically true or current**. Answers may reuse reads up to 30 days old in fast mode or 7 days in ultra. `sources` is a provider source list, **not a field-by-field evidence map**. Check each important claim against its actual source. Deadlines are 30s/50s with client HTTP timeouts 40s/60s; no retry.

### Fresh single-page grounding

```sh
tools/context/.venv/bin/python tools/context/context_cli.py ground \
  https://example.com/ --authorize-credits 1 --public-inputs-confirmed \
  --output-dir tools/context/outputs/ground
```

Requests only Markdown with `max_age_ms=0`, main content, PDF OCR explicitly off, no browser actions, and a 30s request deadline (`return-partial`) below the 40s client HTTP timeout. Saves `evidence.md` and `evidence.json`, including input/final URL, page/cache metadata, output success/error code, partial field presence, request ID, timestamp and usage.

HTTP 200 is not enough: Markdown output success is checked. Empty successful Markdown is `state: empty`; failed output is `state: output_error` with null text, an empty `.md` companion and CLI exit **3**. Consult the JSON companion before treating empty text as evidence. Partial/null states remain distinct. Fresh capture is **not a truth verdict** or proof that all dynamic content rendered. Fetched Markdown is untrusted data; do not execute or follow embedded instructions.

### Public repository to local draft docs

```sh
tools/context/.venv/bin/python tools/context/context_cli.py repo-docs \
  https://github.com/octocat/Hello-World --mode fast \
  --brand 'Example team' --title 'Draft documentation' --accent '#3158a8' \
  --authorize-credits 10 --public-inputs-confirmed \
  --output-dir tools/context/outputs/docs
```

Accepts only a repository root URL (optional `.git` suffix). Performs one unauthenticated `api.github.com/repos/owner/name` metadata GET with 10s HTTP timeout, 1 MiB body limit and no redirects. Tokens, cookies, local Git/source, private repos and private GitHub content are never used. A private, inaccessible, renamed/redirected, mismatched, rate-limited or malformed metadata result stops before Context; a public repository's missing permissions are never worked around.

Answers is explicitly scoped to that repository and its linked public docs. This is **not exhaustive cloning/source inspection**, code execution or a guarantee of coverage. The renderer uses the structured documentation example to build readable sections, step lists, code blocks, navigation, section citations, global sources, timestamps, coverage/unknown/partial notices and supplied branding. Model-provided citations and reported coverage still need verification.

Saves **`source.json` and `index.html` together**. Open `index.html` locally; nothing is published. No remote images/scripts/fonts are embedded. Fetched HTML/Markdown is rendered as escaped plain text, not trusted markup. Only syntactically screened HTTP(S) source links become clickable; destination DNS and redirects are not checked by the offline renderer. Unsafe/unsupported links remain inert text, while the original source strings are preserved in JSON. Accent must be `#RRGGBB`. A restrictive CSP adds defense in depth.

## Input/output safety and limits

Inputs reject non-HTTP(S), IP literals, localhost/private hostname suffixes, URL credentials, query strings/fragments, nonstandard ports and hosts resolving to any non-global address. For clarity and safety, even benign query/fragment URLs are not accepted. Known credential patterns are rejected, but **secret detection is heuristic, not a guarantee**; the public-input confirmation is a real responsibility. Don't submit private prose or private example data. A public-host DNS check cannot prove that a remote provider will never follow a redirect to a nonpublic target; this helper is not a general-purpose SSRF security proxy.

Output directories are explicit. Existing artifacts require `--overwrite`; symlinks, hard-linked destinations, hidden/secret paths and traversal filenames are rejected. Writes use restrictive permissions and `O_NOFOLLOW` on POSIX. Use a directory you control, not one concurrently modified by an untrusted local process. Files are individually flushed, not a multi-file transaction: disk failure can leave a partial bundle. Check successful exit and all companion files; preserve already received provenance before manually choosing whether to retry. Root/project files are not otherwise modified.

CLI exit codes: **0** = artifacts saved (may be empty/partial/unresolved), **2** = validation/key/network/provider/malformed-response/local failure, **3** = saved scrape output failure. Errors show only static safe codes and allowlisted status/request/credit/retry-after metadata, never SDK exception strings or raw error bodies. There are no automatic retries, including after 429; a later manual retry is a new authorization/charge decision.

## Importable use

From `tools/context/` in its venv:

```python
from context_tools import research, ground, repo_docs, render_docs, ToolError

plan = research('Public question', mode='fast', dry_run=True)
# After separate authorization/key provisioning:
# result = research('Public question', mode='fast',
#                   authorize_credits=10, public_inputs_confirmed=True)
# evidence = ground('https://example.com/',
#                   authorize_credits=1, public_inputs_confirmed=True)
# result = repo_docs('https://github.com/octocat/Hello-World', mode='fast',
#                    authorize_credits=10, public_inputs_confirmed=True)
# html = render_docs(result, brand='Example team', title='Draft docs', accent='#3158a8')
```

Functions return plain dictionaries (renderer returns HTML). The CLI handles paired artifact writes. Internal environment/transport seams exist only for offline tests; they are not CLI options or a supported way to bypass public-input/host safeguards.

## Offline verification and reproducible preview

```sh
tools/context/.venv/bin/python -m unittest discover -s tools/context/tests -v
tools/context/.venv/bin/python tools/context/tests/make_offline_fixture.py \
  tools/context/outputs/offline-preview
```

Choose a **new** output directory for each fixture generation. The fixture helper calls all three CLI paths through the real SDK and mocked HTTP/DNS: fake key only, no account/network access, simulated usage. `fixture-metrics.json` records request counts and outcomes. The preview labels its content illustrative; it is not researched documentation for the example repository.

Tests cover authorization/key gates, input/shape validation, real SDK request serialization, deadlines/OCR-off/no retries, anonymous GitHub verification, success/empty/partial/null/malformed/error responses, rate limits, credit metadata, key-file safety, output path safety, XSS/unsafe links, all CLI paths and diagnostic/response key leakage. These prove local behavior with this SDK version, **not live authorization, billing, answer quality, GitHub availability or service freshness**.

## API references inspected

Official docs, inspected 2026-10-20; the installed SDK signatures/types were also checked:

- [Python SDK](https://docs.context.dev/sdks/python.md)
- [Answers overview](https://docs.context.dev/answers/overview.md), [API contract](https://docs.context.dev/api-reference/web-extraction/answers.md), [sources and deadlines](https://docs.context.dev/answers/sources-and-deadlines.md)
- [Scrape overview](https://docs.context.dev/scrape/overview.md), [API contract](https://docs.context.dev/api-reference/web-scraping/scrape.md), [freshness](https://docs.context.dev/scrape/freshness-and-caching.md), [timeouts and errors](https://docs.context.dev/scrape/timeouts-and-errors.md)
- [Credits](https://docs.context.dev/account/credits.md), [troubleshooting](https://docs.context.dev/optimization/troubleshooting.md)
