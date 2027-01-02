#!/usr/bin/env python3
"""Compile and run the adaptive Arf depth census."""
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
BIN = Path("/tmp/arf-adaptive")


def main():
    subprocess.run(["gcc", "-O3", "-o", str(BIN), str(HERE / "adaptive.c")], check=True)
    out = subprocess.check_output([str(BIN)], text=True)
    (HERE / "adaptive.json").write_text(out)
    sys.stdout.write(out)


if __name__ == "__main__":
    main()
