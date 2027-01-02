"""Replay the opening Master XII comparison against pinned local Git objects."""
from functools import cache
from graphlib import TopologicalSorter
from hashlib import sha256
import json
import os
from pathlib import Path
import re
from subprocess import check_output
import sys

if not __debug__ or sys.argv[1:] not in ([], ["--write"]):
    raise SystemExit("Run python3 -B check.py [--write] with assertions enabled")
os.chdir(Path(__file__).resolve().parent)
os.environ.update(GIT_NO_LAZY_FETCH="1", GIT_NO_REPLACE_OBJECTS="1", GIT_OPTIONAL_LOCKS="0")


def git(*args):
    return check_output(["git", "--no-lazy-fetch", *args]).decode("utf-8")


def digest(s):
    return sha256(s.encode("utf-8")).hexdigest()


def refs(path, checksum):
    raw = Path(path).read_bytes()
    assert sha256(raw).hexdigest() == checksum, path
    result = {}
    for line in raw.decode("utf-8").splitlines():
        tip, name = line.split("\t")
        assert name.startswith("refs/heads/") and name not in result
        assert re.fullmatch("[0-9a-f]{40}", tip)
        result[name] = tip
    return result


def check(path, data):
    raw = (json.dumps(data, ensure_ascii=False, indent=1) + "\n").encode("utf-8")
    if sys.argv[1:]:
        Path(path).write_bytes(raw)
    assert Path(path).read_bytes() == raw, path


old = refs("../../matching/intake/closing.tsv",
           "bf22466696b4418b6bc03777f6a7089ef19e68f57e5c1be6b5e516dc4cb38764")
new = refs("refs.tsv", "2483beefb99feda2d2a2c4bddd96cd0d441938e3bbd23d4ff69fa62397a7d8e8")
assert old.keys() < new.keys()
for tip in set(old.values()) | set(new.values()):
    assert git("cat-file", "-t", tip).strip() == "commit", tip

changes = []
paths = {}
for head, tip in sorted(new.items()):
    base = old.get(head) or git('merge-base', old['refs/heads/main'], tip).strip()
    if base == tip:
        continue
    git("merge-base", "--is-ancestor", base, tip)
    names = sorted(filter(None, git("diff", "--no-renames", "--name-only", "-z",
                                    base, tip, "--").split("\0")))
    commits = sorted(git("rev-list", base + ".." + tip).splitlines())
    added = sorted(git("rev-list", tip, "--not", *old.values()).splitlines())
    assert set(added) <= set(commits)
    paths[head] = names
    changes.append(dict(newly_reachable=added, head=head, old=old.get(head), comparison_base=base, new=tip, commits=commits,
                        subject=git("log", "-1", "--format=%s", tip).strip(),
                        net_path_count=len(names), sorted_paths_sha256=digest("\0".join(names))))

fresh = {c for row in changes for c in row["newly_reachable"]}
assert fresh == set(git("rev-list", *new.values(), "--not", *old.values()).splitlines())
interval = {c for row in changes for c in row["commits"]}
check("changes.json", changes)

check("commits.json", {c: git("log", "-1", "--format=%s", c).rstrip() for c in sorted(fresh)})
print(len(new), "heads,", len(new)-len(changes), "fixed,", len(changes)-len(new)+len(old),
      "fast-forwards,", len(new)-len(old), "added, no deletions")
print(len(interval), "distinct interval commits,", len(fresh), "newly reachable,",
      sum(map(len, paths.values())), "net paths counted by head")


@cache
def blob(tip, path):
    return git("cat-file", "blob", tip + ":" + path)


prefix = "xii-peer-"
url = "https://github.com/WILLxORxBILLY/obelisk-everything/blob/"
pins, nodes, edges = [], [], []
graph = TopologicalSorter()
tips = {row["new"] for row in changes}
for row in Path("passages.txt").read_text(encoding="utf-8").splitlines():
    place, key, title, statement = row.split("|", 3)
    short, path, lo, hi = place.split()
    # Resolve abbreviations only among the pinned advances, never in a live ref namespace.
    tip, = (t for t in tips if t.startswith(short))
    heads = [r["head"] for r in changes if r["new"] == tip]
    if key not in {"empty"}:
        assert any(path in paths[h] for h in heads), key
    text = blob(tip, path)
    first, last = int(lo), int(hi)
    lines = text.splitlines()
    assert 1 <= first <= last <= len(lines)
    passage = "\n".join(lines[first-1:last])
    assert passage.strip()
    source = url + tip + "/" + path + f"#L{first}-L{last}"
    pins.append(dict(key=key, heads=heads, commit=tip, path=path, first=first, last=last,
                     source_sha256=digest(text), passage_sha256=digest(passage)))
    status = "Selected source claim. No independent replay of the full proof here."
    if key in {"arf", "hit", "lift", "words", "scalar"}:
        status = "Selected source claim. XII independently checks finite examples only."
    if key in {"wire", "bias"}:
        status = "Master XI paper proof at the previous tip."
    nodes.append(dict(id=prefix+key, title=title, statement=statement, source=source, status=status))
    graph.add(prefix+key)
assert digest(blob(next(t for t in tips if t.startswith("3a5ed908")),
                   "new/unpointed-history/README.md")) in blob(
                       next(t for t in tips if t.startswith("3a5ed908")),
                       "new/unpointed-history/CONTENTS.sha256").splitlines()[33]
assert {h for p in pins for h in p["heads"]} == set(paths)
assert len({n["id"] for n in nodes}) == len(nodes)
check("pins.json", pins)

for row in Path("local.txt").read_text(encoding="utf-8").splitlines():
    key, title, statement = row.split("|")
    nodes.append(dict(id=prefix+key, title=title, statement=statement,
                      source="SELECTION.md",
                      status="XII written proof and finite controls under uniform sampling."))
    graph.add(prefix+key)
assert len({n["id"] for n in nodes}) == len(nodes)
for row in Path("links.txt").read_text(encoding="utf-8").splitlines():
    x, y, kind, claim = row.split(" ", 3)
    assert kind in {"construction", "resource", "obstruction", "instantiation", "shared-lemma", "unresolved"}
    edges.append({"from": prefix+x, "to": prefix+y, "type": kind, "claim": claim})
    graph.add(prefix+y, prefix+x)
assert len(list(graph.static_order())) == len(nodes)
check("graph.json", dict(nodes=nodes, edges=edges))
print(len(pins), "passages across", len(tips), "distinct new or moving tips,", len(nodes), "nodes,", len(edges), "acyclic links PASS")
