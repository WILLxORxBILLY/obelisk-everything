"""Replay the archived scoring and calibration checks in a temporary directory."""
import hashlib
import json
from math import isclose
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parent
FORECAST_HASH = "07885a66c05e7ae7c62e8e3f2f4f1b644064a6c68a4ac5683146b45e4053357f"
PATTERN_HASH = "560d4c6f4447158b330839f8d6d50e93c2019498b3fc87442078789d04213c1e"


def compare(actual, expected, path):
    if isinstance(expected, dict):
        assert actual.keys() == expected.keys(), f"{path}: keys differ"
        for key, value in expected.items():
            compare(actual[key], value, f"{path}.{key}")
    elif isinstance(expected, list):
        assert len(actual) == len(expected), f"{path}: lengths differ"
        for index, (observed, recorded) in enumerate(zip(actual, expected)):
            compare(observed, recorded, f"{path}[{index}]")
    elif isinstance(expected, float):
        assert isclose(actual, expected, rel_tol=1e-10, abs_tol=1e-10), (
            f"{path}: {actual!r} != {expected!r}"
        )
    else:
        assert actual == expected, f"{path}: {actual!r} != {expected!r}"


def run(*args):
    env = dict(os.environ, OPENBLAS_NUM_THREADS="1", OMP_NUM_THREADS="1",
               VECLIB_MAXIMUM_THREADS="1")
    return subprocess.check_output([sys.executable, "-B", *map(str, args)],
                                   cwd=ROOT, env=env)


def check_report(filename, actual, ignored=()):
    expected = json.loads((ROOT / filename).read_bytes())
    for key in ignored:
        del expected[key], actual[key]
    compare(actual, expected, filename)
    print(f"PASS {filename}", flush=True)


def main():
    for filename, digest in (("forecast.json", FORECAST_HASH), ("mode_frozen.json", PATTERN_HASH)):
        assert hashlib.sha256((ROOT / filename).read_bytes()).hexdigest() == digest, filename
        print(f"PASS frozen {filename}", flush=True)

    with TemporaryDirectory() as tmp:
        forecast, score = (Path(tmp) / name for name in ("forecast.json", "score.json"))
        run("folding_forecast.py", "forecast", "--output", forecast)
        check_report("forecast.json", json.loads(forecast.read_bytes()), ("code_sha256", "runtime"))
        run("folding_forecast.py", "score", "--frozen", "forecast.json",
            "--expected-sha256", FORECAST_HASH, "--output", score)
        check_report("score.json", json.loads(score.read_bytes()))

    for filename, args in (
        ("transient_mode.json", ("transient_mode.py",)),
        ("mode_scores.json", ("mode_holdout.py", "score", "mode_frozen.json", PATTERN_HASH)),
        ("mode_clock.json", ("mode_clock.py",)),
        ("mode_calibrated.json", ("mode_calibrated.py",)),
        ("heat_pad_calibration.json", ("heat_pad_calibration.py",)),
        ("finite_pad_bottleneck.json", ("finite_pad_bottleneck.py",)),
    ):
        check_report(filename, json.loads(run(*args)))


if __name__ == "__main__":
    main()
