"""Replay five research packages stored with session visualizations."""
import concurrent.futures
import os
import shutil
import subprocess
import tempfile
from pathlib import Path
from zipfile import ZipFile

here = Path(__file__).resolve().parent
workspace = here.parent
visualizations = Path.home() / ".codex/visualizations/2026/12/11"
quantum = visualizations / "01a2673d-bbc7-7640-b742-a53d189e8783"
gravity = visualizations / "01a26755-3b88-7052-9831-51a316a56b57"
repo = Path(os.environ.get("V6", workspace.parent / "obelisk-v6"))
plans = {
    "Coexistence": (quantum / "universal", [["bash", "replay.sh", str(repo)]],
                    quantum / "Obelisk-Coexistence.zip"),
    "Otherness-Geometry": (quantum / "otherness-geometry", [["bash", "replay.sh"]],
                           quantum / "Obelisk-Otherness-Geometry.zip"),
    "Exchange-Backreaction": (gravity / "exchange-backreaction", [["bash", "replay.sh"]],
                              gravity / "Obelisk-Exchange-Backreaction.zip"),
    "Trace-Selection": (gravity / "trace-selection", [["python3", "-B", "check.py"]], None),
    "Transport": (quantum / "transport", [
        ["lean", "-DwarningAsError=true", "Transport.lean"],
        ["python3", "-B", "verify.py"], ["python3", "-B", "recover.py"]],
        quantum / "Obelisk-Transport.zip"),
}


def verify(item):
    label, (source, commands, archive) = item
    with (here / ("session-" + label + ".log")).open("w") as out, \
         tempfile.TemporaryDirectory(prefix="obelisk-session-replay-") as temp:
        if archive:
            with ZipFile(archive) as bundle:
                issue = bundle.testzip()
                if issue:
                    return label, "corrupt member " + issue
                print(archive.name, "container CRC passed", file=out, flush=True)
        target = Path(temp) / source.name
        shutil.copytree(source, target, ignore=shutil.ignore_patterns(
            "previews", "plates", ".lake", "node_modules"))
        for command in commands:
            try:
                proc = subprocess.run(command, cwd=target, stdout=out, stderr=subprocess.STDOUT,
                                      timeout=240)
                if proc.returncode:
                    return label, proc.returncode
            except subprocess.TimeoutExpired:
                return label, "TIMEOUT"
    return label, 0


with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
    for row in pool.map(verify, plans.items()):
        print(*row, sep="\t", flush=True)
