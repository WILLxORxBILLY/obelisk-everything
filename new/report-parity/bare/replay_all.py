"""Replay every bare-pair proof from fresh Lean search paths."""
from concurrent.futures import ThreadPoolExecutor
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


def replay(file, expected, *args, env=None, local=False):
    run = subprocess.run([sys.executable, "-B" if local else "-IB", file, *args],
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
    for name in ("seed", "round", "fourth", "tags", "flags", "local"):
        path = "native/" + name
        results.append(replay(path + ".py", path + ".log", wd, binary))
    return results


def main(binary, lean415):
    old = dict(os.environ, PATH=str(lean415.parent) + os.pathsep + os.environ["PATH"])
    with TemporaryDirectory(prefix="bare-all-") as wd, ThreadPoolExecutor(2) as pool:
        up = pool.submit(native, binary, wd)
        proofs = pool.submit(replay, "verify.py", "logs/all.txt", env=old)
        results = []
        for name in ("census", "fourth", "probes", "suite", "cycle_suite", "local_seed", "seed_bound"):
            results.append(replay(name + ".py", "logs/" + name + ".txt"))
        results.append(replay("suite.py", "comparisons.tsv", "--tsv"))
        results.append(replay("make_rows.py", "Rows.lean", local=True))
        results.append(replay("make_seed.py", "SeedTable.lean", local=True))
        for line in [proofs.result(), *results, *up.result()]:
            print(line)
    print("PASS")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit("usage: python3 -IB replay_all.py /path/to/obelisk-lang /path/to/4.15/bin/lean")
    main(*(Path(p).absolute() for p in sys.argv[1:]))
