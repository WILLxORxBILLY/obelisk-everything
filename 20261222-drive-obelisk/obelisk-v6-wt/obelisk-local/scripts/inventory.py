"""Emit one TSV row per pinned research file and verify release replay records."""

import csv
import hashlib
from pathlib import Path

from obelisk_local.native import JOBS, PATCHES
from obelisk_local.snapshot import access, archive

ROOT = Path(__file__).resolve().parents[1]


def main():
    with (ROOT / "docs/replays.tsv").open() as f:
        records = list(csv.DictReader(f, delimiter="\t"))
        assert sorted(r["job"] for r in records) == sorted(JOBS)
        entry = {r["job"]: r for r in records}
    with archive() as z, (ROOT / "docs/inventory.tsv").open("w") as out:
        writer = csv.writer(out, delimiter="\t", lineterminator="\n")
        writer.writerow(("id", "source", "additional_access", "jobs", "sha256"))
        for i, name in enumerate(sorted(z.namelist())):
            data = z.read(name)
            digest = hashlib.sha256(data).hexdigest()
            info = access(name)
            links = info.get("direct_jobs", []) or info.get("related_jobs", [])
            modes = []
            if "direct_jobs" in info:
                modes.extend(("native_replay", "study_schema", "study_run", "problem_schema", "problem_run"))
                for old, new in PATCHES.get(name.removeprefix("obelisk-v6/"), ()):
                    data = data.replace(old.encode(), new.encode())
                for job in links:
                    if hashlib.sha256(data).hexdigest() != entry[job]["entry_sha256"]:
                        raise RuntimeError("Refresh job " + job)
            elif links:
                modes.append("related")
            if "offline_tool" in info:
                modes.append("offline_data")
            if "check_with" in info:
                modes.append("lean_declaration")
            if "index" in info:
                modes.append("lean_graph")
            if name.startswith("supplemental/") and name.endswith(".lean"):
                modes.append("lean_supplement")
            writer.writerow((i, name, ",".join(modes), ",".join(links), digest))


if __name__ == "__main__":
    main()
