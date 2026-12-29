"""One reproducible run, using a freshly compiled dictionary for native certificates."""
from concurrent.futures import ThreadPoolExecutor
from contextlib import redirect_stdout
from io import StringIO
import os
from pathlib import Path
import runpy
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
verify = runpy.run_path(str(HERE / "verify.py"))


def compare(data, expected):
    if data != (HERE / expected).read_bytes():
        raise RuntimeError("Replay mismatch in " + expected)
    print("MATCH", expected, flush=True)


def replay(src, log, *args, env=None):
    proc = subprocess.run([sys.executable, "-B", src, *args], cwd=HERE,
                          stdout=subprocess.PIPE, env=env)
    if proc.returncode != 0:
        print(proc.stdout.decode(), file=sys.stderr)
        proc.check_returncode()
    compare(proc.stdout, log)


def main(binary, lean415):
    with TemporaryDirectory(prefix="crossed-full-") as wd:
        out = StringIO()
        with redirect_stdout(out):
            verify["main"](Path(wd), [])
        compare(out.getvalue().encode(), "logs/all.txt")
        old = dict(os.environ, PATH=str(lean415.parent) + os.pathsep + os.environ["PATH"])
        new = dict(os.environ, LEAN415=str(lean415))
        with ThreadPoolExecutor(2) as pool:
            tasks = [
                pool.submit(replay, "state/verify.py", "state/build.txt", env=old),
                pool.submit(replay, "live/verify.py", "live/build.txt", env=new)]
            for name in ("squares", "returns"):
                tasks.append(pool.submit(replay, name + ".py", "logs/" + name + ".txt"))
            for name in ("census", "all_triples"):
                tasks.append(pool.submit(replay, "state/" + name + ".py", "state/" + name + ".txt"))
            for name in ("crossed", "worlds", "wordcross", "net", "tworeturns", "path"):
                f = "native/" + name
                tasks.append(pool.submit(replay, f + ".py", f + ".log", wd, binary))
            for task in tasks:
                task.result()
    print("PASS")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit("usage: python3 -IB replay_all.py /path/to/obelisk-lang /path/to/4.15/bin/lean")
    main(*(Path(p).absolute() for p in sys.argv[1:]))
