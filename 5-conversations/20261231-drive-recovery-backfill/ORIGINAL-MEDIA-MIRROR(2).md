# Original recording mirror

All nine original iCloud screen-recording MP4s (S06–S14), exact original bytes, not boundary clips or re-encodes. Source media ZIPs 01–03 were retrieved; every original SHA-256 checked against its archived manifest. Git stores raw byte-range parts of at most 3,000,000 bytes. Every uploaded blob returned the expected Git SHA-1; each manifest and a sample part were read back from the branch. Local reassembly of all nine verified part lengths, SHA-256, Git blob SHA-1 and final original SHA-256. Not every remote part was separately re-downloaded. No part is a stand-alone playable MP4.

Total: **766,473,818 bytes across 260 parts**.

| Source | Bytes | Parts | SHA-256 |
|---|---:|---:|---|
| S06.mp4 | 26,848,570 | 9 | 1aab9d0674c4a4cf0c00598aebb8be6c40806e9521b0fdf51afceb14960dfeb8 |
| S07.mp4 | 45,063,876 | 16 | 959fafb33eec07dae1b54e678c7a2c8d4a68142cd51c30c8998358114a75d3bf |
| S08.mp4 | 188,984,552 | 63 | 76c52ff1822ae4d84a37e17d4513105ee824571853c2e58da52f40cc1cd733a3 |
| S09.mp4 | 151,437,355 | 51 | 12fb3e7a6ddbee52c881ed1f780e0ce5c0ace1b63d7ccbb98ac15e51b58b01d8 |
| S10.mp4 | 105,673,400 | 36 | 03bb59eb7e4eaac081d3a8ee68c8e55f2e9edb330e6f226eb6b6467d813ea144 |
| S11.mp4 | 23,224,262 | 8 | c0c50cc11f63e83c354e83af580d1de922bd6c64425bb30ecc0c4d803a8c6295 |
| S12.mp4 | 54,464,996 | 19 | 3bf40a5cf5630da34c842369a644f24d0767f3d1eb1f0fd2b865c6ab2ff8f748 |
| S13.mp4 | 127,726,548 | 43 | 20d3a92dcb086295aea33321806fa02c51c4e7152c3cc9fe7fdce8cdb3cc92c3 |
| S14.mp4 | 43,050,259 | 15 | bdf4cd4a617be570779070fada112537cca381aaa1c9d2c4e8abb612b954a202 |

## Retrieval and verification

Use a single pinned revision. Fetch the manifest and every numbered part for the desired source into the same directory. If text or previews fail, download raw bytes by path or use the GitHub connector file-by-path with `encoding: "base64"`, decode, and verify the length and SHA-256. The blob-by-SHA text path failed on binary data in an independent receiver test; file-by-path successfully returned S06 part 0009 (2,848,570 bytes, SHA-256 0bdea6944af65af08cfe7eb96751fa8861835f76dc7cda0da7ef9cc1171282ed).
Run normal Python 3 (not optimized mode / -O): `python REASSEMBLE.py S06.mp4.manifest.json`, etc. Confirm the complete SHA-256 before analysis.

## Boundary review

The [121-boundary queue](../REMAINING-121-RECOVERY-QUEUE.csv) and [compressed-stream source clips](../clips/) are separate from the full originals. 7,381 target frame placements correspond to 7,344 unique source-frame positions with 37 shared endpoints, no digest conflicts. For S13 156–162s, G01178/G01179/G01181 share endpoint frames and yield 181 distinct positions. For G01178, prior registration aligns S13 156.2s with S09 54.6s, and S13 156.4s with S09 245.4s; both sources are now mirrored. These are distinct alignment anchors, not a continuous bridge or recovered text. The 121 boundaries are evidence limits, not a count of missing native turns. Full footage allows re-review, but cannot guarantee recovery of words that were never displayed.
