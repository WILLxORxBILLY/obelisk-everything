"""Verify the native examples on the pinned dictionary rebuilt from source."""
from contextlib import redirect_stdout
from io import StringIO
from pathlib import Path
import os
import runpy
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
CROSSED = HERE.parent / "crossed"


def replay(file, expected, *args, env=None):
    run = subprocess.run([sys.executable, "-IB", file, *args],
                         env=env, cwd=HERE, stdout=subprocess.PIPE)
    if run.returncode:
        print(run.stdout.decode(), file=sys.stderr)
        run.check_returncode()
    if (HERE / expected).read_bytes() != run.stdout:
        raise RuntimeError("Output mismatch for " + file)
    return "MATCH " + expected


def native(binary, wd):
    build = runpy.run_path(str(CROSSED / "verify.py"))
    out = StringIO()
    with redirect_stdout(out):
        build["main"](Path(wd), ["Net"])
    log = out.getvalue().splitlines()
    saved = (CROSSED / "logs/all.txt").read_text().splitlines()
    if log[-1] != "PASS" or log[:-1] != saved[:len(log)-1]:
        raise RuntimeError("Upstream build changed")
    results = ["MATCH fresh dictionary, Future.lean and Net.lean"]
    for name in ("sync","gates","last","rounds","counts","waiting"):
        path = "native/" + name
        results.append(replay(path + ".py", path + ".log", wd, binary))
    return results


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("python3 -IB native_replay.py /path/to/obelisk-lang")
    with TemporaryDirectory(prefix="access-") as temp:
        for line in native(Path(sys.argv[1]).absolute(), temp):
            print(line)
    print("PASS")
