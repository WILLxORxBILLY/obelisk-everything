"""Check replay inputs, module and declaration coverage and reported dependencies."""
from hashlib import sha256
from pathlib import Path
import re

here = Path(__file__).resolve().parent
base = here.parents[2] / "2-core-and-proofs/20261222-repo-obelisk-v6"
allowed = {"Classical.choice", "propext", "Quot.sound"}
pinned = "fc4f59e577feb1a4956671bc04ac18aaaf8cd842"
archive = {s.removeprefix("core/"): base / s
           for s in (here / "archive.modules").read_text().splitlines()}
assert len(archive) == 66
new = {"Obelisk/Recovery.lean": archive["Obelisk/Recovery.lean"],
       **{f"{s}.lean": here / f"{s}.lean" for s in ("Sharp", "Refinement", "Lower", "Counts")},
       "Reach.lean": here.parent / "native/Reach.lean",
       "Obelisk/Primitives.lean": archive["Obelisk/Primitives.lean"],
       "ObeliskV6/Analysis/Information/FormEntropy.lean":
           archive["ObeliskV6/Analysis/Information/FormEntropy.lean"],
       "Atlas.lean": here / "Atlas.lean"}

for mode, sources in [("new", new), ("archive", {**archive, "ArchiveAudit.lean": here / "ArchiveAudit.lean"})]:
    log = (here / f"{mode}.log").read_text()
    assert log.startswith(f"Mathlib {pinned}\nLean (version 4.36.0,")
    assert log.count("exit 0\n") == len(sources) and log.endswith("exit 0\n")
    assert "error:" not in log and "sorryAx" not in log
    hashes = re.findall(r"^([a-f0-9]{64})  (\S+)\s*$", log, re.M)
    assert hashes == [(sha256(p.read_bytes()).hexdigest(), n) for n, p in sources.items()]
    audited = []
    for src in sources.values():
        text = src.read_text()
        for name in re.findall(r"^#print axioms (\S+)$", text, re.M):
            if "." not in name:
                ns = re.search(r"^namespace (\S+)$", text, re.M)
                name = f"{ns[1]}.{name}"
            audited.append(name)
    assert len(set(audited)) == len(audited)
    for name in audited:
        report = re.search(rf"^'{re.escape(name)}' (?:does not depend on any axioms|depends on axioms:\s*\[([^\]]*)\])", log, re.M)
        assert report, name
        if report[1]:
            assert {a.strip() for a in report[1].split(",")} <= allowed, name
    print(f"{mode}   {len(sources)} sources match   {len(audited)} declarations audited   "
          f"{log.count(': warning:')} compiler warning(s)")
