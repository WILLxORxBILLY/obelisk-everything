"""Re-run a recorded MatAgent experiment without touching the submodule.

MatAgent (external/MatAgent) is an archive of agent runs: each "Experiment N"
folder holds the dataset, the scripts the agents wrote, logs and reports. Some
scripts were saved with escaped newlines ("\\n" literals). This tool copies an
experiment to a work directory, decodes such scripts, disables plt.show(), and
runs the chosen script with the shared .venv.

    uv run python tools/matagent_rerun.py 1 model_training_and_evaluation.py
    uv run python tools/matagent_rerun.py 4 optimize_model.py --workdir /tmp/exp4
"""
from __future__ import annotations

import argparse
import codecs
import os
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1] / "external" / "MatAgent"


def decode(src: str) -> str:
    if "\n" not in src.strip() and "\\n" in src:
        src = codecs.decode(src, "unicode_escape")
    return re.sub(r"\bplt\.show\(\)", "pass", src)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("experiment", type=int)
    ap.add_argument("script")
    ap.add_argument("--workdir", type=Path)
    a = ap.parse_args()
    exp = ROOT / f"Experiment {a.experiment}"
    work = a.workdir or Path(tempfile.mkdtemp(prefix=f"matagent{a.experiment}_"))
    shutil.copytree(exp, work, dirs_exist_ok=True)
    for py in work.glob("*.py"):
        py.write_text(decode(py.read_text(encoding="utf-8")), encoding="utf-8")
    print(f"workdir: {work}", flush=True)
    env = dict(os.environ, MPLBACKEND="Agg")
    sys.exit(subprocess.call([sys.executable, a.script], cwd=work, env=env))


if __name__ == "__main__":
    main()
