"""Try the unedited StandardComplexity import in an isolated workspace after replay.py."""
from pathlib import Path
from hashlib import sha256
import io
import os
import subprocess
import sys
import shutil
import zipfile

if not __debug__:
    raise RuntimeError("Assertions required")
base = "5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d"
root = Path(__file__).resolve().parents[3]
built, scratch = (Path(arg).resolve() for arg in sys.argv[1:])
shutil.copytree(built / "tree", scratch)
mathlib = Path(os.environ["MATHLIB"]).resolve()
pin = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=mathlib, text=True).strip()
assert pin == "fc4f59e577feb1a4956671bc04ac18aaaf8cd842"
assert (mathlib / ".lake/build/lib/lean/Mathlib.olean").is_file()
path = subprocess.check_output(["lake", "env", "printenv", "LEAN_PATH"], cwd=mathlib, text=True)
paths = [str((mathlib / p).resolve()) for p in path.strip().split(os.pathsep) if p]
env = dict(os.environ, LEAN_PATH=os.pathsep.join([str(scratch),*paths]))
print("Base", base, "Mathlib", pin, flush=True)
print(subprocess.check_output(["lean", "--version"], text=True).strip())


def git(*args):
    return subprocess.check_output(["git", *args], cwd=root)


def compile_file(module, rel):
    src = git("show", f"{base}:{rel}")
    dest = module.replace(".","/")
    (scratch / dest).parent.mkdir(parents=True, exist_ok=True)
    (scratch / (dest+".lean")).write_bytes(src)
    print(rel, sha256(src).hexdigest())
    return attempt("lean","-j1","-o",dest+".olean",dest+".lean")


def attempt(*args):
    p = subprocess.run(args,cwd=scratch,capture_output=True,env=env,text=True)
    print(" ".join(args), "exit", p.returncode)
    if p.returncode:
        print((p.stdout+p.stderr).splitlines()[0])
    return p.returncode


targets = ("PanelEntropy.lean","PanelEntropy.olean","UnaryOther.lean")
paths = git("ls-tree","-r","--name-only",base).decode().splitlines()
print("Direct entries in the full pinned tree", len(paths))
for target in targets:
    print(target, [p for p in paths if p.split("/")[-1].lower() == target.lower()])
assert compile_file("Obelisk.Readings.OneOther",
    "3-studies/apps-and-tools/obelisk-core/replay/original-complexity/OneOther.lean") == 0
status = compile_file("ObeliskV6.Analysis.Record.PanelCost",
    "4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/"
    "obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean")
status |= compile_file("StandardComplexity",
    "1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/StandardComplexity.lean")
for name in ("Actors","Reentry","Return","Twins"):
    file = name+"Raw.lean"
    data = (built/file).read_bytes()
    print(file,sha256(data).hexdigest())
    (scratch/file).write_bytes(data)
    status |= attempt("lean","-j1","-DwarningAsError=true",file)

for path in (
    "3-studies/memory-and-records/earlier/Obelisk-minimum-recovery.zip",
    "3-studies/apps-and-tools/earlier/Obelisk-Core-Original-Complexity-Replay-arm64.zip",
    "2-core-and-proofs/obelisk-v7-wave8-dossier/obelisk-v7-wave8-part1-core-monograph-dossiers-index.zip",
    "2-core-and-proofs/obelisk-v7-wave8-dossier/obelisk-v7-wave8-part4-rendered-sources-diffs-staged.zip",
):
    data = git("show", f"{base}:{path}")
    with zipfile.ZipFile(io.BytesIO(data)) as z:
        print(path,sha256(data).hexdigest(),len(z.namelist()),"direct matches",
              [n for n in z.namelist() if n.split("/")[-1] in targets],flush=True)
print("Raw import probe status",status)
sys.exit(status)
