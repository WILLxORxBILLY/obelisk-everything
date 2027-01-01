"""Build common-shift proof with fresh modules using Lean 4.36.0."""
from pathlib import Path
import tempfile, os, subprocess, shutil, sys

here = Path(__file__).resolve().parent
lean = os.environ.get("LEAN", "lean")
with tempfile.TemporaryDirectory(prefix="rail-") as tmp:
    work = Path(tmp)
    files = [here.parent / "lean" / "Signs.lean", here / "Rail.lean"]
    for path in files:
        shutil.copyfile(path, work / path.name)
        cmd = [lean, "-j2", "-o", path.stem + ".olean", path.name]
        r = subprocess.run(cmd, cwd=work, env=dict(os.environ, LEAN_PATH=tmp),
                           stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        if r.returncode:
            sys.exit(r.stdout)
        if "sorryAx" in r.stdout:
            sys.exit("Invalid proof")
    if r.stdout != (here / "axioms.txt").read_text():
        sys.exit("Unexpected Lean output\n" + r.stdout)
    print("PASS  Rail.lean  11 theorem receipts, E and U, arbitrary axis words")
