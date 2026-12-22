"""Has the theory track changed since this folder was last reconciled to it? Agent-written 2026-11-09 after Billy's
ruling that the theory session is the authority. Standard library only. Reads the theory files; writes only
THEORY-SNAPSHOT.json in this folder.

  python3 -E -s -B theory_sync.py status      what is new, changed or gone since the snapshot
  python3 -E -s -B theory_sync.py snapshot    record the theory files as they are now (run after reconciling)
  python3 -E -s -B theory_sync.py watch [quiet_seconds] [max_seconds]
        wait until something changes and then stays unchanged for quiet_seconds (default 240), print it and exit 0;
        exit 3 if nothing changed within max_seconds (default 3 hours)

Watched: the theory track's documents and code, and the file of Billy's words. Run outputs (json, png, logs) are not
watched; the documents report them.
"""
import glob
import hashlib
import json
import os
import sys
import time

NOTES = "/Users/wrm/Developer/billy/notes"
SNAP = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "THEORY-SNAPSHOT.json")
PATTERNS = ["model-update-20261109/*.md", "model-update-20261109/py/*.py", "model-update-20261109/wave-pass/*.md",
            "reconciliation-20261107/DECISIONS.md"]


def current():
    out = {}
    for pat in PATTERNS:
        for path in sorted(glob.glob(os.path.join(NOTES, pat))):
            try:
                with open(path, "rb") as f:
                    out[os.path.relpath(path, NOTES)] = hashlib.sha256(f.read()).hexdigest()
            except OSError:
                pass
    return out


def diff(old, new):
    return {"new": sorted(set(new) - set(old)), "gone": sorted(set(old) - set(new)),
            "changed": sorted(k for k in new if k in old and new[k] != old[k])}


def load():
    with open(SNAP) as f:
        return json.load(f)


if __name__ == "__main__":
    cmd = sys.argv[1] if len(sys.argv) > 1 else "status"
    if cmd == "snapshot":
        with open(SNAP, "w") as f:
            json.dump({"taken": time.strftime("%Y-%m-%d %H:%M:%S %Z"), "files": current()}, f, indent=1)
        print("snapshot of", len(current()), "theory files written")
    elif cmd == "status":
        snap = load()
        d = diff(snap["files"], current())
        print("reconciled against the theory track as of", snap["taken"])
        print(json.dumps(d, indent=1) if any(d.values()) else "no theory file has changed since")
    elif cmd == "watch":
        quiet = float(sys.argv[2]) if len(sys.argv) > 2 else 240.0
        limit = float(sys.argv[3]) if len(sys.argv) > 3 else 3 * 3600.0
        base = load()["files"]
        start, last, last_change = time.time(), current(), None
        while time.time() - start < limit:
            time.sleep(20)
            now = current()
            if now != last:
                last, last_change = now, time.time()
            if last_change is not None and last != base and time.time() - last_change >= quiet:
                print("THEORY TRACK CHANGED at", time.strftime("%H:%M:%S"))
                print(json.dumps(diff(base, last), indent=1))
                sys.exit(0)
            if last_change is None and now != base:
                last_change = time.time()
        print("no change to the theory track in", int(limit), "seconds")
        sys.exit(3)
