"""Replay all selected maker proofs using the shared six-state verifier."""
import argparse
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
import tempfile

HERE = Path(__file__).resolve().parent
spec = spec_from_file_location("checks", HERE.parent / "six" / "verify.py")
checks = module_from_spec(spec)
spec.loader.exec_module(checks)
checks.HERE = HERE
checks.PINNED["CarryPair"] = (
    "e8262d06e74bb46f4cb543e4614e8700e7a109e7:new/report-parity/six/CarryPair.lean"
)
checks.PINNED["Incidence"] = (
    "e8262d06e74bb46f4cb543e4614e8700e7a109e7:new/report-parity/six/Incidence.lean"
)

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mathlib", type=Path)
    parser.add_argument("modules", nargs="*")
    parser.add_argument("--record", action="store_true")
    with tempfile.TemporaryDirectory(prefix="makers-") as tmp:
        checks.run(parser.parse_args(), Path(tmp))
