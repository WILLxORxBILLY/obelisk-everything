# State for a rebuild of the thread

Agent-written, 2027-01-02, second deep-pass session. These files stood only in the session's scratch folder. A new container does not have that folder, so they are saved here. Billy approved this save on 2027-01-02.

- `evidence-index.json.gz`: the index of evidence records that the tools read (`tools/e_show.py`, `tools/t_build.py`; scratch path `bw/d/evidence.json`). 65,682 of 66,192 records. Left out: 482 records whose text holds a slur, and 28 records of one older collected file at the lines where message previews look like pasted sign-in codes, or with no line number. Cited ids of `THE-THREAD.md` and `PROGRAMS.md` that are left out: 0. On 2027-01-02, 2 more records were taken out because their quoted text holds a personal mail address; the thread cites none of them.
- `all_labels.tsv.gz`: label, checksum, size, date and path of every file of the collection and of the Drive reading copies (scratch path `all_labels.tsv`).
- `late-texts.json`, `T-pub.specs.json`, `plan.json`: inputs of the apply chain (scratch paths `bw/t/v5/` and `bw/dr/`).

The other inputs are in the repository already: the part files of version 4 (`../thread-parts/v4/`, which the chain reads as `bw/t/v5/pre-apply/`), `../drive-fold-v5/`, `../thread-evidence/`, `../../studies/programs/`, `../../briefs/` and `../../tools/`.

Not saved here: the reading copies of the files of the live Drive folder. `../../drive-live-20261222/` and `../../drive-live-20261223/` list them with their checksums.
