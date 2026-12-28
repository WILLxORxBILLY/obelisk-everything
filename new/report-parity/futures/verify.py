"""Replay the futures proofs using the compiler checks from the six-state study."""
import argparse
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
import tempfile

HERE = Path(__file__).resolve().parent
spec = spec_from_file_location("checks", HERE.parent / "six" / "verify.py")
checks = module_from_spec(spec)
spec.loader.exec_module(checks)
checks.HERE = HERE
if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mathlib", type=Path)
    parser.add_argument("modules", nargs="*")
    parser.add_argument("--record", action="store_true")
    with tempfile.TemporaryDirectory(prefix="futures-") as tmp:
        checks.run(parser.parse_args(), Path(tmp))
