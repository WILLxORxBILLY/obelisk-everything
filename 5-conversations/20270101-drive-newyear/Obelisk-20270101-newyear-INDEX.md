# Obelisk New Year custody delta

Fixed source snapshot around 2027-01-01 01:40 UTC. Compared against the actual 2026-12-31 19:45 UTC evening archive, SHA256 8488004d8e828af301912ff7d32dde88dd7868b52cb13ceca18278cff092ac6a. This is the newer delta, not native Dec 21 gap recovery.

## Contents and exact accounting

- 47 named refs (43 advertised public Obelisk repository branches and 4 separately checked private repository refs); 23 changed or newly discovered branches. All four private refs unchanged.
- 319 exact immutable raw Git commit objects and 31,934 per-branch version receipts, including all changed preimages, postimages and final-path maps. Every requested blob hashed against Git SHA-1 and SHA-256.
- 5,477 unique source blobs: 3,816 new payloads, 288,968,746 raw bytes; 1,661 exact prior objects with matching SHA-256 and byte length, 14,681,392 raw bytes. Missing 0, LFS pointer-only 0. Zero gitlinks in source receipts.
- 13 exact visible Codex research transcripts, 641 visible items total, 629 new items and 12 prior overlap items verified against the actual prior archive bytes. The new Review attached file history contains all 152 connector-visible items, including its inherited starting context. No direct attachment file IDs were exposed; textual links retained. Direct Claude native transcripts are not exposed: the published Claude branch sources are preserved.
- 113 known Dot-originated research deliverable paths covered; matching source bytes referenced, other local artifact bytes preserved in a content-addressed bank. No source scripts executed.

## How to use

`TRANSCRIPT-INDEX.json` and `transcripts/` are the transcript inventory and exact Markdown/JSON. The preceding archive remains the baseline. `ALL-REMOTE-REFS.json` and `BRANCH-COMMITS.json` pin all heads and commits. `VERSION-RECEIPTS.json` includes exact commit/preimage/postimage paths; `FINAL-MAPS.json` records each branch's final changed path list. `OBJECT-MANIFEST.json` points each blob at an exact archive and member. `objects/` stores new immutable bytes; any reused object is named with the exact prior archive, member, hash and size. `commits/` is the raw commit byte bank. `DOT-DELIVERABLE-MANIFEST.json` maps local research artifacts to exact stored bytes. `MEMBER-SHA256.json` enables integrity checks. Archived source is inert data; do not execute unreviewed scripts.

Latest parent publication fixed at `8dfdc649bb62e8e2a3e82062dee3bf76f96f97f0`; `PARENT-LATE-DELIVERABLES.json` indexes parent final changed paths. Nine-role joint gate, odd-girth native return and post-19:45 parent publications are included as exact Git version bytes where available. The separate historical 121 visual boundaries and 44 index-only entries remain unresolved; no original Mini access or native context reconstruction is claimed. No repositories, running sessions, CI or permissions were altered.

## Exact transcript table

| Session | New items | Exact prior overlap | Newest item |
|---|---:|---:|---|
| go ahead and boot up and familiarize with the obelisk work | 38 | 1 | `msg_0ad1071665e6187f016b36f369515c87d1895b008f99eb867e` |
| obl research | 40 | 1 | `msg_0d63451b425ac60a016b36f14c1db887d29c09ad2807a036c1` |
| entropy | 53 | 1 | `msg_0c0eea1013b3f393016b36f362e5dc87d180fb84d32f5ed4f0` |
| Explain current state and priorities | 39 | 1 | `msg_0ac745235854d351016b36f2a4fec487d1878100c2bfb16680` |
| Check What to Pursue Next | 29 | 1 | `msg_05760fbea28a5df8016b36f176c23c87d1853e122393190808` |
| hidden return | 39 | 1 | `msg_0aee2b92214b2c79016b36f3b447ac87d2af4907e7ab272792` |
| Review math and physics plugins | 34 | 1 | `msg_0fbfda7c92142115016b36f2cc41a487d2a4421da197bb288e` |
| Review Codex Sessions | 37 | 1 | `msg_0205b93ca8c6e346016b36f408598c87d19fc75f747f68c325` |
| Chat casually in this fork | 66 | 1 | `msg_09910ded122aa2b4016b36f37c2a8c87d2b844065bdac32048` |
| Ground in Obelisk research | 29 | 1 | `msg_0b9de9790ae17013016b36ef8a3fcc87d2a716fbdcfb311798` |
| Review Symmetry and Entropy Papers | 35 | 1 | `msg_011b0a4306a84887016b36f0da084c87d2a4e457de3c5807ce` |
| Papers | 38 | 1 | `msg_0e5100ba1cb6da95016b36f1b2d1ac87d282b0ff17c507acdc` |
| Review attached file | 152 | 0 | `msg_028fdb6d27abed20016b36f2e2ba5887d18dc4dff7366964c1` |

## Ref index

| Repository | Ref | Head | Relationship |
|---|---|---|---|
| obelisk-everything | claude/charming-lamport-jwhw0a | `90f560d8b65d5b2833646e6e72648d052691fd6c` | fast-forward |
| obelisk-everything | claude/ellis-least-gap-20270101 | `909fc24f6d7cef2e5e22a2ffe0958412080334d3` | fast-forward |
| obelisk-everything | claude/finster-ten-words | `b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00` | same |
| obelisk-everything | claude/great-clarke-ndze9b | `0b49eb63260b413613f7b46c55c70ae35fd457d9` | same |
| obelisk-everything | claude/lincoln-primitive-closure-20270101 | `da6a43160dfbb095c5590543bfa7fd011a880a1d` | fast-forward |
| obelisk-everything | claude/modest-ramanujan-xt1cwm | `e4e5eb7b8aae571dfd8e168b372a6f1edca23668` | fast-forward |
| obelisk-everything | claude/obelisk-algorithm-walkthrough | `aa0f78587aa9491747b20323474ee28d2847b773` | fast-forward |
| obelisk-everything | claude/obelisk-framework-walkthrough | `91bdcb0e7a6f25b4ea2a128ec029f24a42a75146` | fast-forward |
| obelisk-everything | claude/obl-language-walkthrough | `6f099f1d6ccdcd28563750d0020c6578afaec34a` | fast-forward |
| obelisk-everything | claude/turok-files | `e29bc42fc2ff748560002f1c8f942edc15d2ff65` | fast-forward |
| obelisk-everything | claude/vibrant-mccarthy-nh87j8 | `a05821e6f8f8ae3a91f13b50fdab879ec0693452` | same |
| obelisk-everything | codex/consolidated-20261228 | `d92abba426b55635cc47e15e88d22c280556e9bf` | same |
| obelisk-everything | codex/entropy-geometric-frontier-20261228-5d1b7f0 | `7f329118e444c91b55654374a6a1e1d0b84abd25` | fast-forward |
| obelisk-everything | codex/fork-beal-saturation-24d3d68 | `b2f02922558bfaf4bf1c8ac11f0aa12c6337d578` | fast-forward |
| obelisk-everything | codex/open-exploration-20261228-0df33de0 | `a6b90b8ccd88a65dbddfc581d110c80fc9ab1f21` | fast-forward |
| obelisk-everything | codex/report-parity-20261228-24d3d68 | `bedf8ac9baff6e9af5736346cb8a198bada58865` | same |
| obelisk-everything | main | `243185caaf5a09a96cb0eba3c5782907bdcf5c40` | same |
| obelisk-everything | research/apex-intrinsic-d92abba-77babc3 | `78cc9c69eaba7d1d61f6d39f283bf2037586ce49` | same |
| obelisk-everything | research/correspondences-d92abba-9cb43c | `b9f1523535e8c6813282af284471b22cc8d225cf` | fast-forward |
| obelisk-everything | research/deterministic-acquisition-4b1e1e26-6cc3 | `906b027e0ab2a9d23849a20e2f9049f567698cbd` | fast-forward |
| obelisk-everything | research/dynamical-grounding-91eb665a-4b9d2 | `1de3bbdb966de3ddeae707baa2409192584df6bf` | same |
| obelisk-everything | research/elementary-action-1de3bbdb-67c3e | `2e806f80c737fadbe5e996ffe7695914e4a476c0` | same |
| obelisk-everything | research/endpoint-transfer-92eb7d63 | `8c95d95bc14fc9c6fee22a826e8e57540a87ff93` | same |
| obelisk-everything | research/frontier-symmetry-permanent-a7402301 | `2897ceb24b1e52a15bebc1cf2aa8135db8b0d153` | fast-forward |
| obelisk-everything | research/geometry-identifiability-2f48b45-a6d9c | `205315ff8f069cc7f62ba44630e46e5d85cb8e47` | same |
| obelisk-everything | research/hidden-return-d92abba-7c41 | `e2c9311eec12c417ed7aeb086eb431ac062f5f0d` | fast-forward |
| obelisk-everything | research/integrative-20261229-d92abba | `faa8ce1c17350e3719e9f104de58c28114996b73` | fast-forward |
| obelisk-everything | research/joint-acquisition-frontier-20261231 | `8dfdc649bb62e8e2a3e82062dee3bf76f96f97f0` | fast-forward |
| obelisk-everything | research/network-holonomy-78cc9c6-a2e71 | `2f48b453b4edbb04413d2e150b329df182f49ff0` | same |
| obelisk-everything | research/noisy-acquisition-6f95c3d9-901be | `4b1e1e26273c38be3e051f0f6b493ca8972523ed` | same |
| obelisk-everything | research/obelisk-shared-boundary-5d1b7f0-7e7d98cd | `5ec21ea5e56d0d3033bd7d0eaf99e1c52af72cce` | fast-forward |
| obelisk-everything | research/observer-composition-d92abba-86cfa9 | `72a4c563a3008d73b047ea812d95b0d016271c62` | fast-forward |
| obelisk-everything | research/operational-geometry-205315ff-4a61e | `6e20066f17a1100b3145adb66fe0b80022305eda` | same |
| obelisk-everything | research/pairfold-acquisition-8c95d95b | `5e321d414edfab3c9485c40e4e714b1594592055` | same |
| obelisk-everything | research/pairfold-arithmetic-eab1758a | `468dae888d29851fe535d6260d106aad5ba5ef1b` | fast-forward |
| obelisk-everything | research/pairfold-cancellations-5e321d41 | `eab1758a1b502b39b4dc5149404ce096115be01c` | same |
| obelisk-everything | research/paper-frontier-d92abba-31dec | `a7402301342978c36ee6fc815b5619374eb77fa6` | same |
| obelisk-everything | research/papers-cross-977036ea-9cb43c | `1bf0a661dee7c8644ffff73bb9ca1530dcb3c9ad` | fast-forward |
| obelisk-everything | research/positive-receipt-certificate-20261231 | `8b5b4bdb234542f75713589fe2141f1613ded792` | same |
| obelisk-everything | research/relational-origin-d92abba-d0e2bb | `313e6bcb20ce43f92383f0ecee45dab0935adbb4` | fast-forward |
| obelisk-everything | research/reuse-rigidity-2e806f80-67c3e | `6f95c3d986176a3e70dc7fa84e260a01eb521373` | same |
| obelisk-everything | research/shared-evidence-906b027e-8f42 | `cf2eac38bae8aa5ce4afc9d37e02a7310ed98fb9` | fast-forward |
| obelisk-everything | research/site-binding-6e20066f-61c4b | `91eb665ace07d58bde5d238b1f445ea17c336891` | same |
| obelisk-observatory-context | main | `8ea4f859e64a16667fcc2433e91c791af9d86094` | same |
| obelisk-research-20261220 | main | `9eed5b7df6c1671d54a2aa519ee54ca25883cee5` | same |
| obelisk-research-20261220 | recovery/recorded-boundaries-handoff-20261223 | `6173af25ebc6f41b1e102afda6ea5c6789431779` | same |
| obelisk-obl-foundations | main | `1f8ecf3d1ff15afabab3995205295d5f676c64f0` | same |
