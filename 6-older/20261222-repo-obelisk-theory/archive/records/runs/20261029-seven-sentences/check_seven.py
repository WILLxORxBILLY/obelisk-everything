# tracker #104 (W-079): read-only check of the seven current sentences of theory/CURRENT-POSITION.md
# that have no register row of their own (lines 25, 31, 140, 273, 275, 277, 279), against the approval
# records, and a scratch simulation of the candidate register rows in CHECK.md.
#
# Usage:  python3 -B check_seven.py <exported-tree> [--simulate]
#   <exported-tree> is a clean export of a commit, e.g.
#       git archive HEAD | tar -x -C <scratch>/head
#   (CHECK.md used HEAD b894c53, whose CURRENT-POSITION.md and CLAIMS.jsonl are byte-identical to main f9faf05).
#   Without --simulate nothing is written anywhere. With --simulate the tree is copied to a fresh
#   temporary directory, the candidate rows are inserted into that copy's CLAIMS.jsonl only, and the
#   copy's own claims_register.py runs 'check --statements' and 'check --citations' on it. The
#   exported tree and the repository are never written. `build` is never run as a command.
import json, re, shutil, subprocess, sys, tempfile
from pathlib import Path

root = Path(sys.argv[1]).resolve()
simulate = "--simulate" in sys.argv
sys.path.insert(0, str(root / ".github/scripts"))
import claims_register as cr  # noqa: E402

CP = "theory/CURRENT-POSITION.md"
LINES = (25, 31, 140, 273, 275, 277, 279)
cp = (root / CP).read_text(encoding="utf-8").splitlines()
committed = cr.load_register(root)
live = [r for r in committed if r.get("status") in cr.LIVE]
appr = {}
for line in (root / "theory/APPROVALS.jsonl").read_text(encoding="utf-8").splitlines():
    if line.strip():
        r = json.loads(line)
        appr[r["key"]] = r
tc020 = (root / "theory/changes/TC-020-cells-are-the-fundamental-units.md").read_text(encoding="utf-8")

print(f"CURRENT-POSITION sha256 {cr.sha256_text((root / CP).read_text(encoding='utf-8'))}")
print(f"CLAIMS.jsonl sha256 {cr.sha256_file(root / cr.REGISTER_PATH)}  rows {len(committed)}")

# Builder's in-memory view (never written): which lines it refuses and the row it would mint.
refused = []
rebuilt, _errors = cr.build(root, committed, refused=refused)
ref_rows = {e["refs"][0][1]: e for e in refused if e["kind"] == "carrier" and e["refs"][0][0] == CP}

QUOTE = re.compile(r'["“]([^"”]{1,120})["”]')
for n in LINES:
    text = cp[n - 1]
    print(f"\n=== {CP}:{n}")
    print("text:", text)
    naming = [r["id"] for r in live if (CP, n) in cr.carrier_refs(r)]
    holding = [r["id"] for r in live if r.get("kind") == "carrier" and len(cr.collapse(r["statement"])) > 30
               and cr.collapse(r["statement"]) in cr.collapse(text)]
    print("live rows naming this line:", naming or "-", "| live rows whose whole statement it holds:", holding or "-")
    for rid in naming:
        r = next(x for x in live if x["id"] == rid)
        found = [ln for ln, t in enumerate(cp, 1) if cr.collapse(r["statement"])[:60] in cr.collapse(t)]
        print(f"  {rid} ({r['status']}, {(r.get('approval') or {}).get('key')}) statement now at line(s) {found or 'not found word for word'}")
    e = ref_rows.get(n)
    if e:
        print(f"builder: refused ({'; '.join(e['reasons'])}); would mint {e['row']['status']} under "
              f"{(e['row'].get('approval') or {}).get('key')}, key {e['row']['key']}")
    else:
        mint = [r for r in rebuilt if (CP, n) in cr.carrier_refs(r) and r.get("status") in cr.LIVE]
        print("builder: not refused; rebuilt live rows at this line:",
              [(r["id"], r["status"], (r.get("approval") or {}).get("key")) for r in mint])
    keys = sorted(set(re.findall(r"W-0\d\d", text)))
    for k in keys:
        a = appr.get(k)
        print(f"  {k}: {'MISSING from APPROVALS' if a is None else repr(a.get('verbatim'))}")
    for q in QUOTE.findall(text):
        where = [k for k, a in appr.items() if q in (a.get("verbatim") or "")]
        in_tc020 = q in tc020
        print(f"  quote {q!r}: in APPROVALS verbatim of {where or '-'}; in TC-020 record: {in_tc020}")

# The candidate rows of CHECK.md, exactly. Keys are recomputed with the builder's own match_key
# and must equal the key the builder gives the refused line.
def approval(key, line):
    a = appr[key]
    return {"key": key, "date": a["date"], "source": a["source"], "quote": a["verbatim"],
            "quote_match": "opening", "basis": "cited ruling", "carrier": {"path": CP, "line": line}}

def carriers(line, section):
    return [{"path": CP, "lines": [line, line], "section": section}]

S2, S4, S12 = "2. What the formal representation contains", "4. Signed change and the product", "12. What this edition leaves open"
NOTES = {
    "CL-211": "not yet verified (W-079). The second sentence quotes W-016 word for word and states its binding (nothing is placed inside the cone). The first sentence ('A cell is both what persists and what is placed; ... one point per moment at which it is present.') is TC-020's warranted consequence of W-018 (TC-020, superseded-rulings table: 'dissolved: a cell is both what persists and what is placed'), written into the carrier by the lead on 2026-10-22 and made to stand alone by TC-029 (W-069: organization only). No ruling of Will's states or approves it; 'one point per moment' in particular was never put to him. Its predecessor, S47's sentence (CL-006), is retired with CL-005 (W-018) as successor.",
    "CL-212": "verified (W-079): plain statement of W-038. Will answered 'No' to a question that read 'No means a reading belongs to its stretch and is never added to another'; the first clause is those words, the second is W-038's binding ('no additivity requirement on readings'). Added under W-067; W-069-note: it states W-038 and stays on W-038 and W-067.",
    "CL-213": "verified (W-079): plain statement of rulings. Each item settled is a ruling in APPROVALS (W-018 the unit; W-017, W-024, W-025 height and azimuth; W-020 the occupant domain; W-022, W-023 the frame; W-019, W-027 L2; W-026 identity). The items left open quote Will's answers word for word from TC-020's table (W-029; D8, D11, D13-D15, which have no APPROVALS rows). The answered items quote W-054 and W-055. The last two sentences are W-055's binding text, the head's reading recorded with W-055, not Will's own words. Approval key W-055, the latest ruling the block states; the builder's trailing-tag rule would give W-029, which approves none of the settled items. Placed by TC-029 under W-067 and W-069 (organization only).",
    "CL-214": "verified (W-079): plain statement of W-050. The first sentence is the opening of W-050's binding word for word; the second restates the option Will chose ('stay silent and treat that motion as our hypothesis under test'). The row records the theory's silence and enters no motion rule (W-050: 'No motion rule enters CURRENT-POSITION, RULES or CLAIMS'). Added under W-067.",
    "CL-215": "verified (W-079) for its rulings: W-021 (fan or conic rule excluded), W-028 (hull dropped), W-040 ('The four'; the reach not a candidate; nothing chosen), W-031 (tent the working default), W-052 (the fin listed but unbuilt). Not yet verified (W-079): the clause 'and stays as a witness inside the proofs (...)', which W-040's own binding records as the head's integration reading, not Will's words ('Will may reverse either'); the Lean containment it cites is proved, which does not adopt the clause. 'The package draws three of the four (tent, sector, sweep)' reports the software, not the theory. Moved and trimmed by TC-029 (W-069; W-051).",
    "CL-216": "verified (W-079): plain statement of W-052; the two sentences are W-052's binding parts (1) and (2) word for word, cross-references dropped. Added under W-067.",
}
CANDIDATES = [
    # (id, line, section, status, approval key or None, source_keys)
    ("CL-211", 25, S2, "unapproved", None, ["W-016", "W-018"]),
    ("CL-212", 140, S4, "approved", "W-038", ["W-038"]),
    ("CL-213", 273, S12, "approved", "W-055", ["W-016", "W-017", "W-018", "W-019", "W-020", "W-021", "W-022", "W-023",
                                              "W-024", "W-025", "W-026", "W-027", "W-028", "W-029", "W-054", "W-055"]),
    ("CL-214", 275, S12, "approved", "W-050", ["W-050"]),
    ("CL-215", 277, S12, "approved", "W-040", ["W-021", "W-028", "W-031", "W-040"]),
    ("CL-216", 279, S12, "approved", "W-052", ["W-052"]),
]
rows = []
for rid, line, section, status, akey, skeys in CANDIDATES:
    stmt = ref_rows[line]["row"]["statement"]
    row = {"id": rid, "key": cr.match_key("carrier", stmt), "kind": "carrier", "statement": stmt,
           "carriers": carriers(line, section), "status": status}
    if akey:
        row["approval"] = approval(akey, line)
        row["supersedes"] = []
    else:
        row["source"] = {"line": line, "path": CP}
    row["source_keys"] = skeys
    row["note"] = NOTES[rid]
    assert row["key"] == ref_rows[line]["row"]["key"], (rid, row["key"], ref_rows[line]["row"]["key"])
    rows.append(row)
print("\n=== candidate rows (exact JSON lines; keys equal the builder's keys for the same text)")
for row in rows:
    print(json.dumps(row, ensure_ascii=False))

if simulate:
    def run(tree, *args):
        p = subprocess.run([sys.executable, "-B", str(tree / ".github/scripts/claims_register.py"), *args],
                           capture_output=True, text=True, cwd=tree)
        return p.returncode, p.stdout + p.stderr

    def summary(out):
        keep = [l for l in out.splitlines() if re.search(r"FAIL|PASS|differences|Refused|refused|INCOMPLETE|statement|status|approval|gone|added|citations|dangling", l)
                and not l.startswith("    ")]
        tail = [l for l in out.splitlines()[-12:] if l not in keep[:40]]
        return "\n".join(keep[:40] + ["  (last lines)"] + tail)

    with tempfile.TemporaryDirectory() as tmp:
        for label, add in (("baseline", False), ("with candidates", True)):
            tree = Path(tmp) / label.replace(" ", "-")
            shutil.copytree(root, tree)
            if add:
                path = tree / cr.REGISTER_PATH
                lines = path.read_text(encoding="utf-8").splitlines()
                at = next(i for i, l in enumerate(lines) if json.loads(l)["id"] == "CL-209") + 1
                lines[at:at] = [json.dumps(r, ensure_ascii=False) for r in rows]
                path.write_text("\n".join(lines) + "\n", encoding="utf-8")
                print(f"\n[simulation copy] register sha256 {cr.sha256_file(path)}; committed map {cr.map_sha(cr.load_register(tree))}")
            else:
                print(f"\n[simulation copy] register sha256 {cr.sha256_file(tree / cr.REGISTER_PATH)}; committed map {cr.map_sha(cr.load_register(tree))}")
            for args in (("check", "--statements"), ("check", "--citations")):
                code, out = run(tree, *args)
                print(f"--- {label}: {' '.join(args)} exit {code}")
                print(summary(out))
                if args[1] == "--statements":
                    for l in out.splitlines():
                        if "CURRENT-POSITION.md:" in l and any(f"CURRENT-POSITION.md:{n} " in l or f"CURRENT-POSITION.md:{n}:" in l or l.rstrip().endswith(f"CURRENT-POSITION.md:{n}") for n in LINES):
                            print("   ", l.strip()[:220])
                        if any(f"CL-21{d}" in l for d in "0123456"):
                            print("   ", l.strip()[:220])
