"""Rebuild the four sealed arity forecasts and their exact source controls."""
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent


def run(name, *args, **kwargs):
    return subprocess.run(
        [sys.executable, "-B", str(HERE / (name + ".py")), *args],
        cwd=HERE, check=True, **kwargs
    )


def main():
    with TemporaryDirectory() as scratch:
        for name in ("one_pad", "source_side", "source_adjacent", "two_intensities"):
            forecast = Path(scratch) / (name + ".json")
            run(name, "forecast", forecast)
            run(name, "score", forecast)
    for name in ("one_pad_power", "source_two", "source_support", "coarse_mask"):
        run(name)
    powers = run("actuator_placement", stdout=subprocess.PIPE).stdout
    if powers != (HERE / "actuator-powers.csv").read_bytes():
        raise SystemExit("Regenerated actuator placement powers differ from the archived CSV.")


if __name__ == "__main__":
    main()
