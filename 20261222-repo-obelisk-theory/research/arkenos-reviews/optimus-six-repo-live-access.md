# Optimus: six-repository live-access dispositions

Updated 5 November 2026 from recorded API response files only. I made no network requests, Git commands or credential reads for this refresh. Earlier anonymous outcomes remain historical observations, not current access dispositions.

**Bottom line:** authenticated repository **metadata** access is established for all six supplied identities. Authenticated branch-list/default-tree and issue/comment-page access is established for **five**, not six: the authenticated capture contains only preview metadata. Preview's branch/tree/issues/comments were separately captured **anonymously**. Source blobs were **NOT retrieved** by these captures. The authenticated result receipt states **“No credential is retained”**; no token was retained. This does not establish that a credential is currently available.

## Recorded API scope

[Authenticated response receipt](../runs/20261105-original-source-audit/access/authenticated-route-capture/result.json), finished 07:42:15 UTC, records 41 HTTP-200 responses. Its overall `passed` is **false**, not a clean end-to-end capture: four next-page URLs were rejected by the repository-scope guard. [Public-preview receipt](../runs/20261105-original-source-audit/access/public-preview-capture/result.json), finished 07:08:15 UTC, records the earlier anonymous capture; its [configuration](../runs/20261105-original-source-audit/access/public-preview-capture/configuration.json) explicitly says `authentication: anonymous`.

| Supplied GitHub repository (`WILLxORxBILLY/…`) | Authenticated metadata | Branch/default-tree evidence | Issue / issue-comment / review-comment pages | Remaining limit |
| --- | --- | --- | --- | --- |
| `obelisk` | HTTP 200; default `main` | Authenticated: 11 branches; 122 tree entries, `truncated: false` | Authenticated page 1: 14 / 30 / 0 records | Commit pagination stopped at scope guard; no blobs or complete history |
| `canonicle` | HTTP 200; default `main` | Authenticated: 52 branches; 51,198 tree entries, **`truncated: true`** | Authenticated page 1: 100 / 100 / 0 records; **issues and issue-comments pagination stopped** | Incomplete tree and issue/comment capture; commit pagination also stopped |
| `oblsk3d` | HTTP 200; default `main` | Authenticated: 1 branch; 503 tree entries, `truncated: false` | Authenticated page 1: 0 / 0 / 0 | Endpoint snapshots, not lifetime absence or source-blob coverage |
| `obelisk-research-preview` | HTTP 200; default `preview` | **Anonymous**, separate capture: 1 branch; 8 tree entries, `truncated: false` | **Anonymous**, separate capture: 0 / 0 / 0 | No authenticated branch/tree/issues/comments request recorded |
| `Obelisk_real` | HTTP 200; default `main` | Authenticated: 1 branch; 54 tree entries, `truncated: false` | Authenticated page 1: 0 / 0 / 0 | Endpoint snapshots, not lifetime absence or source-blob coverage |
| `obelisk-public` | HTTP 200; default `main` | Authenticated: 1 branch; 168 tree entries, `truncated: false` | Authenticated page 1: 0 / 0 / 0 | Endpoint snapshots, not complete remote history or source-blob coverage |

Counts above are response-array entries, not authenticated human statements. GitHub issue lists may include pull requests. Issue/comment response bodies are held; they are not repository source blobs and were not substantively read in this refresh. Branch lists and trees describe the captured endpoints, not all historical refs or every branch's content. Tree blob OIDs/URLs are locators, not retrieved blob bodies. No blob/content download endpoint occurs in either receipt.

## Historical access and transport evidence

The [earlier evidence excerpts](../runs/20261105-optimus-six-repo-live-access/evidence-excerpts.json) preserve the original six anonymous API probes: preview metadata succeeded and the other five returned 404. Those 404s did not establish absence and are superseded for access purposes by the later authenticated metadata. Saved [Safari visible text](../runs/20261105-original-source-audit/access/safari-obelisk-visible.txt) also established earlier private `obelisk` visibility, not Git transport. The noninteractive HTTPS Git attempt and SSH strict-host-key failure did not establish Git authorization. No successful Git transport is established by the API captures, and API commit/tree metadata is not a complete history download.

## Local-history caveats retained

- **GitLab bootstrap is not GitHub history:** developer HEAD `a4e0f13144c5ec34bdf0353f4c38e483ac8770d4` is explicitly the provisional GitLab `canonicle-group/obelisk` bootstrap in its README/BASELINE. It must not stand in for the supplied GitHub `obelisk` lineage or full private history. See [repository dispositions](../runs/20261105-original-source-audit/repositories/git-dispositions.json) and [primary source excerpts](../runs/20261105-original-source-audit/repositories/sources.json).
- **131 retained / 3 reachable:** public-mirror local-object metadata records **131 retained commit objects but only 3 ref-reachable commits**. The other 128 remain inventoried-but-unreachable from those local refs, not covered corpus. Specific targeted searches of a discovered legacy commit do not turn the retained set into full content coverage.
- **Blobless remote-history stores:** `complete-picture-20261019/remote-history/{boyd-corpus,canonicle-build,canonicle-links-research}/.git` retain respectively 29/269, 1,265/4,905 and 3/26 commit/tree objects but **zero blobs**. They establish bounded ancestry/identity metadata, not content. They are not counted as corpus coverage.

## Unknowns and handoff

Unknown: source-blob content and integrity through live APIs; complete histories/all branch contents; complete canonicle recursive tree and paginated issue/comments; authenticated preview branch/tree/issues/comment endpoints; Git transport authorization; exact local-store/current-remote lineage; current credential availability. The receipt's no-retention statement is recorded provenance, not a credential-store inspection. Encrypted local history and unreachable/missing local objects remain separate unresolved routes.

An all-six claim of **authenticated metadata/branch/tree access** would exceed the files currently on disk. The precise combined result is all-six metadata plus branch/tree snapshots, with preview's latter snapshots anonymous. No network retry was performed to close that gap.

Machine-readable counterpart: [optimus-six-repo-live-access.json](optimus-six-repo-live-access.json). Related review: [OB-36 inventory review](ob36-inventory-review.md). This refresh changes only the assigned research artifacts; canonical documents, BOARD and Ratchet's recorded inventory remain untouched. Repository checks establish integrity, not content coverage.
