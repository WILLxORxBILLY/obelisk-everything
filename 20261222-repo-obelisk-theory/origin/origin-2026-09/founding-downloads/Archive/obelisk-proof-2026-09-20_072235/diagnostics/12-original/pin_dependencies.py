#!/usr/bin/env python3
import json
import pathlib
import subprocess
import sys

manifest_path = pathlib.Path(sys.argv[1])
packages_dir = pathlib.Path(sys.argv[2])
manifest = json.loads(manifest_path.read_text())
for package in manifest["packages"]:
    checkout = packages_dir / package["name"]
    revision = package["rev"]
    subprocess.run(["git", "-C", str(checkout), "checkout", "--detach", revision], check=True)
    actual = subprocess.check_output(["git", "-C", str(checkout), "rev-parse", "HEAD"], text=True).strip()
    if actual != revision:
        raise SystemExit(f"dependency pin mismatch for {package['name']}: {actual} != {revision}")
    print(f"pinned {package['name']} {actual}")
