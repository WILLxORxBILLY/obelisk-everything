"""Rebuild the study in isolation. The native and archive replays are separate."""
import os
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
MATHLIB = "fc4f59e577feb1a4956671bc04ac18aaaf8cd842"
modules = """Protected Blocks Indexed Display Algorithm Cube Dual Degree Fano
Gates Expansion Joint Last Half Translate Bound Polar Uniform Omission""".split()


def check(test, msg):
    if not test:
        raise RuntimeError(msg)


def run(*cmd, env=None):
    r = subprocess.run(cmd, cwd=HERE, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, env=env)
    if r.returncode:
        raise RuntimeError((cmd, r.stdout.decode()[-2500:]))
    return r.stdout


def main(math):
    check(run("git", "-C", math, "rev-parse", "HEAD").decode().strip() == MATHLIB, "mathlib pin")
    version = run("lean", "--version").decode().strip()
    check("611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9" in version, "Lean pin")
    print(version, MATHLIB, sep="\n")
    check(set(modules) == {p.stem for p in HERE.glob("*.lean")}, "unlisted source")
    reports = 0
    with TemporaryDirectory() as t:
        path = [t, math/".lake/build/lib/lean", *sorted((math/".lake/packages").glob("*/.lake/build/lib/lean"))]
        env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, path)))
        flags = ["lean", "-j2", "-DwarningAsError=true"]
        for m in modules:
            source = (HERE/(m+".lean")).read_text()
            check(not re.search(r"\b(sorry|admit|native_decide|axiom|unsafe|run_cmd)\b", source), m)
            log = run(*flags, "-o", Path(t)/(m+".olean"), m+".lean", env=env)
            check(log == (HERE/"logs"/(m+".log")).read_bytes(), m+" dependency output")
            lists = re.findall(rb"depends on axioms: \[([^]]*)\]", log)
            for names in lists:
                check(set(names.split(b", ")) <= {b"propext", b"Quot.sound", b"Classical.choice"}, m)
            n = len(lists) + log.count(b"does not depend on any axioms")
            check(n == source.count("#print axioms ") > 0, m)
            reports += n
            print(m, n, "reports", flush=True)
        all_in_one = Path(t)/"Together.lean"
        all_in_one.write_text("".join("import "+m+"\n" for m in modules))
        check(run(*flags, all_in_one, env=env) == b"", "joint import")
    print(len(modules), "modules and joint import,", reports, "reports")
    print(run(sys.executable, "-IB", "algorithm.py").decode().strip())
    for script,log in [("sharp.py","logs/sharp.txt"),("joint.py","logs/joint.txt"),
                       ("native/Size.py","native/Size.log")]:
        check(run(sys.executable, "-IB", script) == (HERE/log).read_bytes(), script)
        print(script, "matches", log)
    polar = run(sys.executable, "-IB", "polar/verify.py")
    check((HERE/"polar/verify.log").read_bytes().startswith(polar.removesuffix(b"PASS\n")), "polar")
    program = (HERE/"FANO.md").read_text().split("```python\n")[1].split("```")[0]
    out = run(sys.executable, "-IB", "-c", program).decode().strip()
    check(out == "c [64] inputs 16384 quiet words 8", out)
    print("polar tables and Fano execution passed")
    print("PASS")


if __name__ == "__main__":
    main(Path(sys.argv[1]).resolve())
