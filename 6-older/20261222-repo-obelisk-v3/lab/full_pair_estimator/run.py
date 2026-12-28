"""Explore-status comparison. Writes results.json next to this file."""
from __future__ import annotations

import json
from pathlib import Path

from lab.full_pair_estimator.compare import run_comparison, table


def main() -> None:
    rows = run_comparison()
    text = table(rows)
    print(text)
    out = Path(__file__).resolve().parent / "results.json"
    out.write_text(json.dumps(rows, indent=2) + "\n")


if __name__ == "__main__":
    main()
