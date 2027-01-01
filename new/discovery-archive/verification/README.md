# Remote verification of cb3963d43f6f302c1e56e9c9477947700c4e5542

A fresh depth-one, blob-filtered GitHub clone of research/force-discovery-d92abba checked out the four archived directories in non-cone sparse mode. The remote head and local commit matched. All 169 SHA-256 entries and the four nested manifests passed. Each ZIP passed CRC checks and every member matched the corresponding loose file (52, 88, 153 and 12 entries). Re-importing the remote STEP with CadQuery 2.7.0 validated 960 solids and all 924 site coordinates and heights against coordinates.csv.

The three commands below ran from this fresh clone using previously built tools. Pinned objects 5a8f6169, 0915b425 and 40b85a58 were fetched separately. The compiled Chain source and its build log were compared with the tracked bytes. Timings are new observations. All three commands exited 0 and matched every deterministic replay artifact. Logs omit the temporary directory line.

```bash
bash new/force-discovery/replay.sh "$build"
python3 -B new/forced-continuation/replay.py "$build"
python3 -B new/discovery-cost/replay.py "$build"
```
