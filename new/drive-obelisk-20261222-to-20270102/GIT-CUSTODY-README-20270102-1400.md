# Obelisk — January 2 afternoon Git custody

Fixed snapshot 2027-01-02 13:39:44 UTC. This is an additive, exact source delta from the verified 08:00 checkpoint, not a full reconstruction of original Mac mini sessions.

## Coverage

- 62 current branch heads: 35 advanced, two new, 25 unchanged; all 60 prior heads present; four independently checked historical refs unchanged.
- Research parent head: `933a36778de08f06deb39e7fb3b687c31aa4f414` (Core XXX).
- New canonical integration branch head: `ad58868817c2bf97a8beebff2210c243b4f2ea06`.
- 452 unique new commits, 8,152 newly reachable objects, 24,136 per-parent source version pairs and 5,718 branch-head net path pairs.
- 11,751 exact canonical Git objects (452 commits, 2,065 trees, 9,234 blobs), zero omissions in this fixed Git scope.
- Full local self-contained raw object custody: 19 ZIP volumes, 4,692,163,610 bytes. All independently verified exact Git SHA1 and payload/canonical SHA256. Full raw pack retained locally, not duplicate uploaded.

## Compact delivery

To avoid reuploading copies of archive bytes previously delivered and exactly verified, compact custody includes every remaining unique object and a reproducible reuse manifest. Only byte-identical previous canonical object records and exact verified prior whole-archive byte ranges are omitted from the new payload. Same-name variants that did not match exact prior SHA remain in the raw/compact archives.

Direct compact objects: 7,784. Reused canonical objects from morning verified archive: 3,569 (99,594,203 payload bytes). Reused previous archive byte ranges: 23 (1,617,119,847 payload bytes); full ZIP SHA256 matched on 15 path versions. Separately delivered current parent volume: 375 objects. Sum = 11,751.

| Artifact | Bytes | SHA256 | Canonical objects |
|---|---:|---|---:|
| Obelisk-20270102-1400-GIT-PARENT-01-of-01.zip | 1,397,417 | `1eee04b32f22af4f84a7cb0cdd7fde167a49725f84eef602ba4ba9bd58fb0079` | 375 |
| Obelisk-20270102-1400-GIT-COMPACT-01-of-12.zip | 232,377,951 | `97fc1899b6190558ef69466260d77e08179e8571639684dd5426122a0d976f9b` | 2,833 |
| Obelisk-20270102-1400-GIT-COMPACT-02-of-12.zip | 286,902,330 | `31aa90412c72a1a73ea57a08a6762d5b10d6cce8169df5fe2b06532575b3cb24` | 845 |
| Obelisk-20270102-1400-GIT-COMPACT-03-of-12.zip | 252,449,728 | `d359eceee4112dc3e33f0e088d4ffa88221a92de0c5ee7011d2441ab35a7215f` | 385 |
| Obelisk-20270102-1400-GIT-COMPACT-04-of-12.zip | 293,626,060 | `3bd387b99ad67d67cf8ea3389ad7233ab6cef35c2a10ee73c2b5b48719c2086f` | 432 |
| Obelisk-20270102-1400-GIT-COMPACT-05-of-12.zip | 249,754,221 | `5def08fd3c8d9189418130ec46f042271c3ac4de6a02204ca966539cd7964192` | 641 |
| Obelisk-20270102-1400-GIT-COMPACT-06-of-12.zip | 297,658,944 | `02c5e433547b99996eaf0e46302b5ec1ce52426deb1f6226e396252655fd438d` | 457 |
| Obelisk-20270102-1400-GIT-COMPACT-07-of-12.zip | 219,936,453 | `2d48083e49b90c1ee6a4ab2203081d4bd53afca8464c7f65bb144a08e2bd746d` | 716 |
| Obelisk-20270102-1400-GIT-COMPACT-08-of-12.zip | 277,985,042 | `4579dd07ad5e7bb3a686c25de8e3fa5cd21ccc67fde2ae73c28512ab7cbe5eaa` | 381 |
| Obelisk-20270102-1400-GIT-COMPACT-09-of-12.zip | 298,940,592 | `c9bb51013239d475ed8a4a25f5e7faf646a9f373241bd458e956555da2b985e4` | 183 |
| Obelisk-20270102-1400-GIT-COMPACT-10-of-12.zip | 292,085,783 | `7398575684d8ed6d09e196bc302c6e92bfc348aaedda32a2a5a1d66af006d05f` | 324 |
| Obelisk-20270102-1400-GIT-COMPACT-11-of-12.zip | 254,633,597 | `969a964608da862a7b02b6e27991e07ef8d1374a009137aec287fdef708de994` | 305 |
| Obelisk-20270102-1400-GIT-COMPACT-12-of-12.zip | 98,075,599 | `2d8a5874db0ade68ded7c765848a9fd103376a74a0970344e4680a06ef59b799` | 282 |

New compact volumes total 3,054,426,300 compressed bytes, 7,838 CRC readback members, 7,826 SHA256 readbacks. Parent included separately.

## Reassembly

Extract or open the first compact volume's global-plan.json, branch-delta.json, snapshot.json and compact-reuse-manifest.json. The reassembly code reassemble-compact.py verifies current compact volume entries and the exact previously delivered archives by filename, whole-file SHA256 and byte count; for reused canonical members or byte ranges, confirms exact payload SHA256 and Git SHA1. It may optionally write canonical objects in a new destination directory. No imported project code runs. Each object has its canonical type/length/NUL prefix; strip it to recover exact source bytes. Plan maps branch/commit/path/version to raw object IDs.

Scope exclusions: uncommitted/staged/unstaged native machine data, original transcript bytes not in Git, LFS payloads external to committed pointer bytes, refs outside this fixed snapshot, unchanged baseline history except explicit preimages. 121 visual boundaries and 44 index-only original references remain distinct and unresolved by this Git delta. No Mini access, repository writes, or CI/native proof replay.
