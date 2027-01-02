# MERIDIAN independent design/safety review

2026-11-01. Scope: the proposed design, governing note, inventory and inventory generator; not implementation or upload approval. No external services used. Only this report was written by this review.

## Verdict

**The design can satisfy the requirements, with mandatory boundary changes below. It is not yet a verified complete or safe migration.** Flat occurrence-addressed files, retained duplicates, inert symlink representations, explicit provenance, and an unmodified local history bundle are sound foundations. Neither a private repository nor a successful secret scan proves that everything is safe to publish. A local path and hash do not make withheld material accessible to a new repository user.

The original `.arkenos/obelisk-notes/MERIDIAN.md` was opened. It contains the short TRANCENDETALIA / CAUSARUM-COGNITO note ending with `STATE OF THE SYSTEM ≠ CHANGE OF THE SYSTEM`; it does not specify an import algorithm or taxonomy. Preserve its exact bytes and designate that occurrence as governing. Do not infer additional doctrine from it or promote inherited policy files to governing status.

## Evidence checked

- `inventory-summary.json`: 15 declared roots, including source, Developer and the matching Shared paths; `errors: []`.
- Recomputed from `inventory.jsonl`: **313,674 occurrences**, comprising **313,629 files and 45 symlinks**; every row has a hash; no duplicate occurrence IDs. This establishes internal inventory consistency, not completeness of the filesystem or publication safety.
- `inventory.py`: separate directory ledger, no intentional symlink traversal, logical-root-plus-NUL-plus-relative-path IDs, and a size/mtime check around hashing. Root absence is silently skipped. The scanner is a sequential read, not an atomic filesystem freeze.
- Read-only `git worktree list --porcelain` and `git for-each-ref` on the source: main HEAD `55269c9d77cdb2b30f4317445f35c5265f4f9b50`, archive and non-head ref namespaces, and a linked worktree outside the declared roots at `/Users/agent/Library/Application Support/arkenOS/worktrees/Users-agent-Documents-obelisk-obelisk-repo/issue-78b212ea-ratchet-1533f03e/task-3f69ed9e-3a8c-41b7-9c4c-f883780506dd`.
- Output listing contains `source-history.bundle` and `source-snapshot.git`; their existence was observed, but their integrity, completeness and privacy were **not** verified here.

## Mandatory changes / acceptance conditions

### 1. Separate accounted-for, preserved, accessible and publishable

**Problem and effect.** The proposed reference-only handling of generated directories/worktrees and conditional local-only history can produce perfect inventory coverage while losing the promised usable access. Hashes prove identity only when the corresponding bytes can still be obtained. Worktrees can contain unique uncommitted research, not just generated copies. Git also reports the external worktree above, which is outside the current inventory roots. Its tracked commit may be bundled, but that says nothing about its working files.

**Required change.** Give every inventoried occurrence exactly one disposition: imported, retained locally, quarantined, or reference-only; include reason, hash, byte count and retrieval locator. Distinguish a reference to a recoverable retained object from a reference to a mutable original. Review worktrees for unique modified/untracked material before excluding them. Record the discovered external worktree as an explicit coverage exception; inspect it read-only if authorized, otherwise state that its working files are outside verified coverage. Do not silently broaden access.

**Check.** Reconcile inventory to dispositions with zero unexplained omissions and no collapsed duplicates. Report separate counts/bytes for each disposition. Test retrieval of at least one local-only item from the documented route. If remote users cannot obtain quarantined history, describe the result as a vetted remote subset plus a local archive, **not** a self-contained repository with all history accessible. Meeting the stronger requirement then needs an agreed access mechanism, not a softer completion label.

### 2. Make history preservation independently testable

**Problem and effect.** “All-ref bundle” is narrower than every historical trace. Reflogs, unreachable objects, dirty worktrees, submodule repositories and Git LFS payloads are not guaranteed by that phrase. Archive refs and a codex ref actually exist here; scanning only branches/tags would miss part of the declared scope. A flat present-day snapshot cannot substitute for them.

**Required change.** Freeze a ref-name/object-ID manifest covering every namespace and identify HEADs separately. State whether “history” means all ref-reachable Git history or also reflogs/unreachable material. Preserve the latter locally if required; do not claim a bundle contains it by default. Detect nested repositories, submodule gitlinks and LFS pointers, with explicit payload dispositions. Do not rewrite the original bundle to sanitize it. Publish a separate vetted derivative only if clearly labeled as such.

**Check.** In an output-side isolated bare repository, verify the bundle, restore it, compare all promised ref targets and check reachable object integrity. For chunks, verify ordered reconstruction against the whole-bundle hash and perform the same restore. This review did not run those checks. A history privacy review must cover historical blobs, commit/tag messages, ref names and identities, not merely the current tree.

### 3. Do not equate 0644 with inertness

**Problem and effect.** The inventory includes **205 HTML, 29 SVG and 2,113 JavaScript occurrences** (extension counts, not executed or inspected content). Removing the execute bit prevents direct executable launch in some contexts; it does not stop a browser running HTML/SVG script or an interpreter running a supplied script. Renaming governance files prevents conventional automatic discovery, but their text can still be misread as instructions by an agent.

**Required change.** Describe preserved code as non-autostart archival material, not intrinsically inert. Never import source CI, hooks, package tasks or agent instructions into recognized configuration locations. Label inherited instructions as historical data. Generated HTML views must escape all source text, names, targets and paths; never insert imported HTML/SVG into the viewer DOM. Prefer plain-text/download access for active types, with a restrictive viewer content-security policy and no automatic source fetching or execution. If active preview is offered later, isolate it from the viewer origin and network.

**Check.** Use synthetic hostile filenames and content containing markup, script, external resource URLs and instruction-like text. They must render as text without code execution, network requests or tool actions. TSV cells beginning with formula triggers also need a spreadsheet-safe view; retain original values in canonical JSON rather than altering archival bytes.

### 4. Gate the exact upload set, including metadata and archives

**Problem and effect.** “Reviewed first-party” is not a privacy rule. Research artifacts can embed transcripts, third-party comments, credentials or personal data. Provenance paths and symlink targets can themselves disclose private information. Inventory metadata may therefore be inappropriate for upload even when payloads are withheld. Compressed files and history hide content from ordinary text scanning.

**Required change.** Define an explicit upload allowlist and default-deny unknowns. Review payloads, provenance, generated views and bundle chunks as one release set. Keep raw quarantine manifests/private paths local when necessary, with a non-sensitive public status record. Inspect archive members under bounded extraction safeguards without executing them; an uninspected archive cannot pass because its outer filename looks harmless. Do not treat “no scanner findings” as human privacy clearance.

**Check.** Scan and review the final staged blobs, then freeze their hashes; any byte change invalidates that gate. Explicitly prohibit accidental staging of the output's snapshot repository, local bundle, quarantine and scan logs. No actual secret/privacy scan was performed by this review, and this report is not upload clearance.

### 5. Define the snapshot and import-time integrity boundary

**Problem and effect.** The generator calls itself a “freeze”, but reads a live tree sequentially. Its post-read size/mtime comparison cannot prove a single coherent snapshot, detect every same-size replacement, or prevent a file being swapped to a symlink between `lstat` and `open`. A clean inventory does not prove that later imported bytes are the same bytes.

**Required change.** Pin the main commit and say whether tracked content comes from that commit or the live working tree. Capture tracked modifications/deletions as explicit separate occurrences/status where present. At import, require bytes to match the inventoried hash or record a new observation and re-review it; never silently accept drift. Use no-follow descriptor-based reads where supported, checking file identity before/after. Missing required roots must be explicit failures or exceptions, not silently successful skips. Keep all capture writes in output.

**Check.** Final manifest hashes match actual destination bytes, with separately defined hashing for symlink target bytes. Report any drift, unreadability or boundary escape as unresolved rather than counting the item as imported.

### 6. Specify identity, mechanical type and provenance without changing archival content

**Problem and effect.** The inventory's first ID matches `SHA256("source" + NUL + relative_path)`, not the absolute root pathname. That is a useful portable choice, but “root” must be defined. Recomputing from a relocated absolute root would change every ID. Type prefixes/extensions are presentation and may later change; they cannot be the canonical identity. Also, literal removal of source paths from preserved document bodies would contradict verbatim preservation.

**Required change.** Freeze stable logical root IDs and the path-byte encoding (the generator uses UTF-8 with surrogate escape), with test vectors. Keep the digest as canonical occurrence ID independent of filename, physical type, conceptual hierarchy and content revision. Do not merge equal-content occurrences. Define a small mechanical classification rule with an unknown/fallback type; do not infer theory categories. Explain that “source paths only in provenance” governs generated addressing/metadata, not strings already present in original bytes. Preserve original mode/kind and link-target encoding; do not recreate live links automatically.

**Check.** Relocating output and reclassifying a type leaves canonical IDs unchanged. Two identical files at different source occurrences remain two records. Generated root basenames reveal no original path. Final byte comparison verifies the governing MERIDIAN occurrence verbatim. Any current root guide/view must distinguish that governing note from historical Obelisk governance.

## Final assessment

**Conditional yes.** Keep the flat mechanical layout and duplicate-preserving IDs. Before claiming completion, resolve the access-versus-local-retention requirement, account for unique worktree material, verify restoration of the promised history, and gate the exact publication set. Before claiming safety, replace “0644 means inert” with tested non-autostart and safe-viewer boundaries. These are substantive conditions; adding more inventory counts would not satisfy them.
