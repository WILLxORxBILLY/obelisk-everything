"""Replay the archived theorem with a NEW panel dependency in a clean directory."""
import hashlib
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile


HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
PIN = "5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d"
MATHLIB = "fc4f59e577feb1a4956671bc04ac18aaaf8cd842"
LEAN = "611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9"
STANDARD_SHA = "7b1b7806a58b39cd222d7d33cf8dc3445041cdd996af3e6da463e075636e87f4"
CORE = "2-core-and-proofs/20261222-repo-obelisk-v6/core/"
FUND = "1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/"
RECORD = "3-studies/memory-and-records/earlier/minimum-recovery/"
OTHER = "3-studies/otherness/earlier/"
EXTRA = {
    "Other": OTHER + "one-law/Other.lean",
    "Cohen": OTHER + "forcing/Cohen.lean",
    "Perp": RECORD + "perp/Perp.lean",
    "Calculus": RECORD + "calculus/Calculus.lean",
    "Asymptotic": RECORD + "asymptotic/Asymptotic.lean",
}


def source(path):
    return subprocess.check_output(["git", "show", PIN + ":" + path], cwd=REPO)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def replay(mathlib, build):
    version = subprocess.check_output(["lean", "--version"], text=True).strip()
    ref = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=mathlib, text=True).strip()
    if LEAN not in version or ref != MATHLIB:
        raise SystemExit("Use the Lean and mathlib versions in README.md.")
    packages = sorted((mathlib / ".lake/packages").glob("*/.lake/build/lib/lean"))
    paths = [build, mathlib / ".lake/build/lib/lean", *packages]
    env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, paths)))
    print(version, "mathlib " + ref, "source " + PIN, sep="\n")
    print("INDEPENDENT REPLAY. PanelCost import replaced by new PanelReplay.")
    original = source(FUND + "StandardComplexity.lean")
    line, rest = original.split(b"\n", 1)
    if digest(original) != STANDARD_SHA or line != b"import ObeliskV6.Analysis.Record.PanelCost":
        raise SystemExit("Unexpected StandardComplexity source or first line.")
    print("StandardComplexity.lean SHA256", digest(original))
    print("Unchanged lines 2 to EOF SHA256", digest(rest))
    print("Original lines 1456-1461")
    print("\n".join(original.decode().splitlines()[1455:1461]))
    done = set()
    cached = set()
    local = {"PanelReplay", "StandardReplay", "AllPanels"}
    roots = [Path(path) for path in os.environ.get("REPLAY_CACHE", "").split(os.pathsep) if path]

    def build_module(name):
        if name in done or name.split(".")[0] in {"Mathlib", "Std", "Init", "Lean"}:
            return
        rel = Path(*name.split(".")).with_suffix(".lean")
        if name in {"PanelReplay", "AllPanels"}:
            data = (HERE / rel).read_bytes()
        elif name == "StandardReplay":
            data = b"import PanelReplay\n" + rest
        else:
            path = EXTRA.get(name, (CORE if "." in name else FUND) + str(rel))
            data = source(path)
        for imported in re.findall(r"^(?:public )?import ([\w.]+)", data.decode(), re.M):
            build_module(imported)
        (build / rel).parent.mkdir(parents=True, exist_ok=True)
        (build / rel).write_bytes(data)
        # Explicit, trusted local dependencies only. Always recheck the last three sources.
        if name not in local:
            for root in roots:
                obj = (root / rel).with_suffix(".olean")
                if obj.is_file() and (root / rel).read_bytes() == data:
                    shutil.copyfile(obj, (build / rel).with_suffix(".olean"))
                    print("Cached dependency", rel, "source SHA256", digest(data))
                    done.add(name)
                    cached.add(name)
                    return
        print("lean -j2 -DwarningAsError=true", rel, "SHA256", digest(data), flush=True)
        result = subprocess.run(["lean", "-j2", "-DwarningAsError=true",
                                 "-o", rel.with_suffix(".olean"), rel],
                                cwd=build, env=env, text=True,
                                stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        if result.returncode or name in local:
            print(result.stdout, end="")
        result.check_returncode()
        done.add(name)

    build_module("AllPanels")
    print("Lean exit 0.", len(done) - len(cached), "compiled modules and",
          len(cached), "trusted cached dependencies with matching sources.")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("Usage: python3 replay.py /path/to/built/mathlib4")
    with tempfile.TemporaryDirectory(prefix="obelisk-standard-") as tmp:
        replay(Path(sys.argv[1]).resolve(), Path(tmp))
