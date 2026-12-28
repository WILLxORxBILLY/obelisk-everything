"""Reconstructed companion for the attached audit runner.

Run the audit from the repository root. Use a temporary directory to keep
the runner's JSON receipts out of the source tree.
"""

import argparse
import hashlib
import json
from pathlib import Path
import sys

repo_root = Path.cwd()
sys.path.insert(0, str(repo_root / "engine" / "coherent_bridge"))

import critical_quartic_completion
from verify_critical_signed_scalar import verify_source_bindings, verify_support


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", required=True, type=Path)
    args = parser.parse_args()
    verify_source_bindings()
    digest = hashlib.sha256(Path(critical_quartic_completion.__file__).read_bytes()).hexdigest()
    assert digest == "98935ffff302d5a1ef01034cde56850b8091b5bc12c07ff9c503a87500766486"
    verify_support()
    args.output.write_text(json.dumps({
        "status": "PASS",
        "source_sha256": digest,
        "method": "Reconstructed companion: exact feature polynomial and Sturm counts",
    }, indent=2) + "\n")
