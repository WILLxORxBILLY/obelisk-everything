"""Replay the portable evidence and optionally verify the private audio archive."""

import argparse
import hashlib
import json
import math
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent
PREDICTION_HASHES = {
    "primary": "bf0497c234eb97fca0230eb85625eb52ffa4d7eb60991c3ffc23becdd4fb2902",
    "repeat": "4e70874e7f23873961b7a9eb3ec2e53c6ce9ee5fea6e18b03d4acca7a4e4ae73",
}


def digest(path):
    result = hashlib.sha256()
    with path.open("rb") as source:
        for chunk in iter(lambda: source.read(1024 * 1024), b""):
            result.update(chunk)
    return result.hexdigest()


def check_hashes(directory):
    for line in (directory / "SHA256SUMS").read_text().splitlines():
        expected, relative = line.split("  ", 1)
        assert digest(directory / relative) == expected, relative


def python(directory, script, *args, expected_status=0):
    command = [sys.executable, "-B", script, *map(str, args)]
    process = subprocess.run(command, cwd=directory, text=True, capture_output=True,
                             env={**os.environ, "PYTHONDONTWRITEBYTECODE": "1"})
    if process.returncode != expected_status:
        raise RuntimeError(f"{command}: {process.returncode}\n{process.stdout}{process.stderr}")
    return process.stdout + process.stderr


def check_exact(folder, receipt, script):
    directory = ROOT / folder
    manifest = json.loads((directory / receipt / "manifest.json").read_text())
    for entry in manifest["input_artifacts"] + manifest["outputs"]:
        actual = digest(directory / entry["path"])
        assert actual == entry["sha256"], entry
    assert python(directory, script) == (directory / receipt / "stdout.txt").read_text()


def check_reader():
    directory = ROOT / "reader"
    output = python(directory, "reader.py", "calibration", "mid", "fine", "finest")
    bounds = [float(value) for value in re.findall(r"noise-inclusive cap error bound (\S+)", output)]
    assert len(bounds) == 4 and all(0 < bound < 1 / 7776 for bound in bounds)
    assert math.isclose(bounds[-1], 6.881797738790772e-05, rel_tol=1e-8)
    assert digest(directory / "reference.csv") == digest(ROOT / "blind/public/reference.csv")
    print(f"Archived 16-chip response, finest-grid bound {bounds[-1]:.8g}")


def check_blind():
    with tempfile.TemporaryDirectory() as temp:
        directory = Path(temp) / "blind"
        shutil.copytree(ROOT / "blind", directory)
        for tag, commitment in PREDICTION_HASHES.items():
            archived = directory / "public" / f"{tag}-predictions.json"
            assert digest(archived) == commitment
            archived.unlink()
            python(directory, "predict.py", tag)
            assert digest(archived) == commitment
            output = python(directory, "judge.py", tag)
            assert output.rstrip().endswith("PASS")
            print(f"Blind {tag}, 4/4 PASS, prediction hash matched")


def check_audio(archive):
    physical = ROOT / "physical"
    check_hashes(archive)
    paths = {}
    for record in json.loads((physical / "recordings.json").read_text()):
        recording = archive / record["archive_path"]
        assert recording.stat().st_size == record["bytes"]
        assert digest(recording) == record["sha256"]
        paths[record["id"]] = recording

    phone = paths["phone-source"]
    preflight = phone.parents[1]
    verdict = (physical / "verdict.txt").read_text()
    assert python(preflight, "preflight.py", phone, expected_status=1) == verdict
    pilot = json.loads(python(phone.parent, "phase_pilot.py"))
    recorded = json.loads((physical / "phase_pilot.json").read_text())
    for section, value in recorded.items():
        if isinstance(value, dict):
            assert all(math.isclose(pilot[section][k], v, abs_tol=1e-10) for k, v in value.items())
        else:
            assert math.isclose(pilot[section], value, abs_tol=1e-10)
    assert python(phone.parent, "phase_margin.py") == (physical / "phase_margin.txt").read_text()

    frozen = preflight.parent / "frozen"
    for row in json.loads((physical / "beats.json").read_text()):
        if row["status"] == "no-input":
            status = preflight.parent / "runs" / row["id"] / "status.txt"
            assert status.read_text().startswith("NO CAPTURE")
            continue
        output = python(frozen, "-c",
                        "from score import load, markers; import sys; markers(load(sys.argv[1]))",
                        paths[row["id"]], expected_status=1)
        expected = f"ValueError: found {row['valid_timing_marks']} of {row['required_timing_marks']} timing marks"
        assert expected in output
    print("Private audio hashes, Beats marker failures and phone pilot diagnostics reproduced")


def main():
    if not __debug__:
        raise RuntimeError("Run without Python optimization to enable evidence checks.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--archive", type=Path, help="Private obelisk-exterior-evidence directory")
    args = parser.parse_args()
    check_hashes(ROOT)
    check_exact("exact", "verified", "certify.py")
    check_exact("coherent-control", "audit", "check.py")
    print("Exact arithmetic and zero-reference matched control reproduced")
    check_reader()
    check_blind()
    if args.archive:
        check_audio(args.archive.resolve())


if __name__ == "__main__":
    main()
