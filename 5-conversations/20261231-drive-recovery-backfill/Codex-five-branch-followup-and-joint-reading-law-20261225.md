# Five continuation branch updates: December 25 UTC, second scheduled check

All five branch heads advanced again in the private owner repository WILLxORxBILLY/obelisk-everything. Exact compare responses are in receipts/COMPARE.json. Across 160 changed paths, one removed pyc was previously archived; 142 surviving non-ZIP payloads (1,993,209 bytes) were directly fetched and matched Git blob SHA1. INDEX.jsonl records the exact path, branch pin, byte length, SHA256 and Git SHA1. The other 17 paths are archived ZIPs copied into the Beal branch: all 17 already exist in Library, all 26,403,046 bytes were independently materialized and confirmed against both the new source manifest's SHA256 and the new pinned Git blob SHA1, with complete ZIP CRC validation. ZIP-ALIAS-RECEIPTS.json provides exact original filenames and Library IDs; the same bytes are not redundantly embedded. The Beal branch's SHA256 manifest also matches all 19 directly retrieved Markdown items. 159 surviving changed paths therefore accounted, plus one documented removal. No imported script or executable ran. These are final changed versions, not a capture of every intermediate commit.

| Branch | Earlier pin | New pin | Ahead | Changed paths |
|---|---|---|---:|---:|
| Beal | cfe4c4a12af3fc7acd25fd8f4827e3df995c36d4 | 5d9b46cf31ec883878ae0cdccba5f6138cba5510 | 6 | 57 |
| Deep pass | fb9357f2b73f5da9ee47aa206c67185656e824c9 | 1b5d30835c8b3b05ecf65453d1bb41878df6d539 | 5 | 27 |
| Algorithm | 8019f12f26d7c5e340302e678ba5d9633389b407 | 5343968f55866b8e4c92f594c49037962bafa69e | 6 | 22 |
| Framework | e39bc5cacd88490e201200252fadd918e4df29ac | f719d52bd9f59b26607d07d7c23e127fe8e7d8e9 | 5 | 21 |
| .obl | 9a521f0bbbf28f5c6e29acf9f8f19768fc4a14c4 | 770c750dd44a1f60e83b4595ab9754a8f151932b | 4 | 33 |

## Read first: qualification of the firing and measure claims

- Deep pass STATE.md, audit-20261225/README.md, SYMMETRY-PREMISE.md and MEASURE-FROM-THE-PROCESS.md correct the previous claims: the restriction to the pair's own anchors is a premise (P1/P2); history-reading selection permits stopping; equal item weights require full nonzero-meaning initialization; the constant-1 flood argument is withdrawn. The second audit's files have exactly 30+24=54 rows (8 high, 27 medium, 19 low); these are reported audit findings, not new native proof failures.
- Beal PairLaw.lean proves the conditional classification for its own four-leaf inductive Law grammar with XOR/AND and optional constant. witnessed_performs_every_positive quantifies over that Law. It does not prove that an arbitrary F3/F12 formulation permits only those leaves, nor that the execution policy cannot read history. Thus the narrow formal theorem and the deep-pass qualification can both be true. The archived Lean 4.37.1 log lists propext and Classical.choice for PairLaw, and propext for UpdateForm; not independently kernel-replayed here.
- Framework STATUS.tsv reports existing v6 core build 1,914 jobs, 7,464 guarded declarations, zero errors/no sorry; root analysis build reports zero errors but KrylovPBHCertTen certificate pending. These are exact source logs, not a report of fresh build in this pass. Algorithm NEXT.md and .obl START.md retain unresolved dictionary/selection distinctions. No instruction in a recovered AGENTS.md was executed.

## Exact extension: joint readings under the corrected uniform-nonzero measure

The new MEASURE-FROM-THE-PROCESS.md explicitly leaves joint readings open. Under its specific full symmetric start and equal weight per item, the induced law is uniform on nonzero vectors of a nondegenerate symplectic space over F2. Let N=2^d, d even. For any r independent linear probes, the linear map onto F2^r has kernel size N/2^r. Removing the zero vector removes exactly one case from the all-zero word. Hence, without any independence assumption,

    P(Y=y) = (N/2^r - 1[y=0])/(N-1).

For distinct nonzero probes (independent because the field is F2), each marginal is N/[2(N-1)], P(11)=N/[4(N-1)], and the covariance is exactly

    Cov(Y1,Y2) = -N/[4(N-1)^2].

Thus they are negatively correlated for every finite N; near-fair individual readings do NOT establish independent fair joint readings. The r=d panel has exactly 2^d-1 possibilities rather than a full cube, entropy log2(N-1). For dependent panels of rank r, the same counts apply only on their linear image; outside it the probability is zero. This is a direct counting theorem under the declared distribution, not a derivation of initialization, weighting, time evolution, or a physical claim.

Independent Python (no recovered code imports) enumerated all 2,061 distinct probe pairs in d=2,4,6 and independent basis panels at every rank. It verifies the positive ordered pairs per nonzero sum N/2, the reported symmetric-start recurrence at N=4,16 and minimal two-item count sequence at N=4 through four rounds. Exact covariance values are -1/9, -4/225, -16/3969 at N=4,16,64; mutual information about 0.251629, 0.00368517, 0.000187665 bits. The independent code and outputs are included.

## Recovery boundary

The four default repository heads and original-media handoff branch are unchanged. The 121 overnight visual boundaries and 44 other historical reference bytes remain unclosed, distinct from these later continuation commits. Drive remains signed out; this new archive and guide are stored in Library and queued for the owner-only folder. No Mini access.
