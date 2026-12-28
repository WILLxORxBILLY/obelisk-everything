# Original recording mirror
Exact original source MP4s, not the short boundary clips or re-encodes. Source media ZIPs 01 and 02 were retrieved and every original media SHA-256 checked against its archived manifest. Git stores raw byte-range parts at most 3,000,000 bytes; all part Git blob hashes match the locally verified chunks. Reassembly verifies length and SHA-256 for each part, Git blob SHA-1, and the final original-file SHA-256. No part is a stand-alone playable MP4.
 
| Source | Bytes | Parts | SHA-256 |
|---|---:|---:|---|
| S06 | 26,848,570 | 9 | 1aab9d0674c4a4cf0c00598aebb8be6c40806e9521b0fdf51afceb14960dfeb8 |
| S07 | 45,063,876 | 16 | 959fafb33eec07dae1b54e678c7a2c8d4a68142cd51c30c8998358114a75d3bf |
| S08 | 188,984,552 | 63 | 76c52ff1822ae4d84a37e17d4513105ee824571853c2e58da52f40cc1cd733a3 |
| S09 | 151,437,355 | 51 | 12fb3e7a6ddbee52c881ed1f780e0ce5c0ace1b63d7ccbb98ac15e51b58b01d8 |
| S10 | 105,673,400 | 36 | 03bb59eb7e4eaac081d3a8ee68c8e55f2e9edb330e6f226eb6b6467d813ea144 |

Use `python REASSEMBLE.py S06.mp4.manifest.json`, etc. Confirm SHA-256 before analysis. S11–S14 will be appended as each exact source is mirrored. Original screen recordings permit re-review of frames, not a guarantee of recovering unseen native messages.

Independent boundary receiver audit: 7,381 target frame placements correspond to 7,344 unique source-frame positions with 37 shared endpoints, no digest conflicts. For S13 156–162s, G01178/G01179/G01181 share endpoint frames and yield 181 distinct positions. No missing text is inferred from frame alignment.
