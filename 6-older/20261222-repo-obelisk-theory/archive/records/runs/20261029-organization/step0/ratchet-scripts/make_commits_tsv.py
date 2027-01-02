# tracker #104 step 0: commits on main and the head branch whose message cites no '#N'.
import subprocess, re
H = "#104 housekeeping"
M = {
 # Will's words (W rows): issue named by the approval row, its record, or the batch/merge report that carried it
 "c3b3007": ("#97", "W-058; merge record 3 files the real-text close under tracker #97"),
 "9e48f72": ("#92", "W-044, the reader route of the direction check; batch 11 report: '#92 (the run), with W-042 to W-044'"),
 "1c822d0": ("#92", "W-043; approval row cites tracker #91 and 'the run under tracker #92'"),
 "c317a4b": (H, "W-041, the merge authorization for #33-#90 except #79; merge record 1 is filed under the head's bookkeeping"),
 "74c4868": ("#80", "W-040; approval row and batch 7 report cite tracker #80 (TC-025 applies it)"),
 "3d50c2b": (H, "W-039; batch report section 3 item 4 cites no issue (row mentions #30 as evidence only)"),
 "88c397f": (H, "W-038; batch report section 3 item 3 cites no issue (row mentions #15 as evidence only)"),
 "b125030": (H, "W-037; batch report section 3 item 2 cites no issue"),
 "5c663e2": (H, "W-036; batch report section 3 item 1 cites no issue"),
 "a3c8a32": ("#8", "W-031; approval row: 'D6/#8 stays unselected' (the drawing-rule decision)"),
 "77c60c5": ("#21", "W-030; no merge or batch report; the row's record is 20261023-flow-tent-default (tracker #21); also cited by #24"),
 # head reports and memos
 "45aea6b": (H, "memo"), "ba7364e": (H, "memo"), "f33881e": (H, "memo (morning note)"), "542c720": (H, "memo (morning note)"),
 "7e4a048": (H, "batch report"), "ca300ff": (H, "batch report"), "7fcdff4": (H, "batch report"),
 "9a07cd1": (H, "batch report"), "8da4ead": (H, "batch report"),
 "56402b1": (H, "lead handover record"),
 # CLAUDE.md and agent files
 "99a201d": (H, "CLAUDE.md lead paragraph"), "5fa5c9f": (H, "CLAUDE.md lead paragraph"), "e482549": (H, "CLAUDE.md lead paragraph"),
 "2908a14": (H, "CLAUDE.md: Will's plain-words rule"), "1a773e1": (H, "CLAUDE.md: one named lead"),
 "87ee839": ("#11", "CLAUDE.md tracker rule; issue #11 'Make the tracker binding for every session and agent'"),
 "9f2cd84": (H, "CLAUDE.md, predates the tracker"), "e54317e": (H, "working agreement and agents, predates the tracker"),
 "fb0f04d": (H, "working agreement, predates the tracker"), "efadcd5": (H, "agent files, predates the tracker"),
 "599c085": (H, "Lean local setup record, predates the tracker"),
 "26e7948": (H, "merge of the lead's branch (agents, height report, ratification protocol, Lean setup)"),
 "c926833": (H, "record of the integration of the lead's branch and #2's repo-work branch"),
 # dated work with an obvious issue
 "779d15c": ("#12", "records/runs/20261022-l2-recovery; issue #12 'L2 recovery study ... (scope only, unfiled until 2026-10-22)'"),
 "6d93a1f": ("#16", "pplx-triage; issue #16 'Perplexity triage desk'"),
 "aa71d0f": (H, "carry-forward plan; cited by #20-#25 and #36 but serves none alone"),
 "cdbd651": ("#18", "members-or-rules packet; issue #18"),
 "0a681a9": ("#7", "records/runs/20261022-worlds-viewer-cells; issue #7"),
 "e887e9e": ("#7", "merge of the worlds-viewer-cells branch; issue #7"),
 "89ce97d": ("#2", "merge of the CL-121 / RULES E6 fix; issue #2"),
 "45d41b0": ("#2", "CL-121 / RULES E6 fix; issue #2"),
 "cf01050": ("#6", "Will's 2026-10-22 cell decisions (what-occupies, #6); the paused ratification-reader protocol in the same commit is #5"),
 "d5e4ccc": (H, "arkenOS-era baseline, predates the tracker"), "377a2a0": (H, "canonicle refresh, predates the tracker"),
 "9646640": (H, ".gitignore, predates the tracker"), "02536b9": (H, "initial import, predates the tracker"),
}
for p in ("df98298 5d3e54f ead4c8a 884a7a8 3b56449 ae3dbfd d3d12f2 db026fa 06079b3 67c1f7a").split():
    M[p] = ("#16", "pplx-triage round; issue #16 'Perplexity triage desk'")
for p in ("645f944 00e0885 dc78f89 13e2398 b621caa").split():
    M[p] = ("#15", "records/runs/20261022-schreiber-reading; issue #15 (Schreiber reading list packet)")
for p in ("bdfa7ff a26c4e8 21b654b 4826ab5 84d151e 963069d 762f16a 8ec0913 feda49d 659c983 dfce7e5 32b4ce3 8337e13 dfca4be").split():
    M[p] = ("#6", "TC-020 cell work (what-occupies / cell-integration / Lean cell rules); issue #6 'what occupies the state space (cells)'")
log = subprocess.run(["git", "log", "main", "claude/obelisk-head-handover-a8d468", "--format=%H%x00%h%x00%ad%x00%s%x00%B%x01", "--date=short"],
                     capture_output=True, text=True, check=True).stdout
out = ["# tracker #104 (step 0): commits on main and on the head branch whose message cites no '#N'. Columns: hash, date, subject (first 80 characters), issue the head should assign, basis. Never rewrite the commits; this file is the mapping.",
       "hash\tdate\tsubject\tissue\tbasis"]
missing = []
for rec in log.split("\x01"):
    rec = rec.strip("\n")
    if not rec: continue
    full, h, d, s, body = rec.split("\x00", 4)
    if re.search(r"#\d+", body): continue
    if h not in M: missing.append(h); continue
    iss, why = M[h]
    on_main = subprocess.run(["git", "merge-base", "--is-ancestor", full, "main"]).returncode == 0
    out.append("\t".join([h, d, s[:80].replace("\t", " "), iss, why + ("" if on_main else " [head branch only]")]))
if missing: raise SystemExit("unmapped: " + " ".join(missing))
open("records/tracker/COMMITS-WITHOUT-ISSUE.tsv", "w").write("\n".join(out) + "\n")
print(len(out) - 2, "rows")
