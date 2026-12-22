# SPDX-License-Identifier: MIT
"""Read-only scaffold checks; not scientific verification or a privacy audit."""
import argparse
import json
from pathlib import Path
import sys

REFERENCE_COMMIT = "f76ab3482cea0d3ac1419cf6d18f64fcbe52a43b"
REMOTE = "https://gitlab.com/canonicle-group/obelisk.git"
FILES = (
    ".gitignore", "README.md", "BASELINE.json", "LICENSE.md", "LICENSES/MIT.txt",
    "theory/README.md", "software/README.md", "research/README.md", "sources/README.md",
    "tools/verify_bootstrap.py", "tools/test_verify_bootstrap.py",
)


def validate_record(data):
    errors = []
    if not isinstance(data, dict):
        return ["BASELINE.json must contain an object"]
    if data.get("record_type") != "initial-local-bootstrap":
        errors.append("Unexpected provenance record type")
    reference = data.get("reference_source", {})
    if not isinstance(reference, dict) or reference.get("commit") != REFERENCE_COMMIT:
        errors.append("Reference must identify the selected immutable source commit")
    if not isinstance(reference, dict) or reference.get("role") != "reference-only":
        errors.append("Source role must remain reference-only for this bootstrap record")
    if data.get("status_at_creation") != "provisional-local":
        errors.append("This initial record must not claim an authoritative cutover")
    imports = data.get("initial_imports", {})
    if not isinstance(imports, dict):
        imports = {}
    for key in ("legacy_implementation", "legacy_theory_or_proofs", "legacy_private_history"):
        if imports.get(key) is not False:
            errors.append("Initial import boundary missing or changed: " + key)
    for key in ("authoritative_cutover_authorized_by_this_record",
                "old_private_history_export_authorized_by_this_record"):
        if data.get(key) is not False:
            errors.append("This record must not grant: " + key)
    if data.get("selected_remote") != REMOTE:
        errors.append("Remote declaration differs from the selected project")
    return errors


def verify(root):
    root = Path(root).resolve()
    errors = []
    for name in FILES:
        path = root / name
        try:
            if not path.is_file():
                errors.append("Missing file: " + name)
            elif path.is_symlink() or root not in path.resolve().parents:
                errors.append("Required file is linked or outside this checkout: " + name)
        except OSError as error:
            errors.append("Cannot inspect " + name + ": " + str(error))
    try:
        data = json.loads((root / "BASELINE.json").read_text(encoding="utf-8"))
        errors.extend(validate_record(data))
    except (OSError, ValueError) as error:
        errors.append("Cannot read baseline record: " + str(error))
    try:
        rules = set((root / ".gitignore").read_text(encoding="utf-8").splitlines())
        for rule in ("/.local/", ".arkenos/", ".optimus/", ".env"):
            if rule not in rules:
                errors.append("Required local exclusion missing: " + rule)
    except OSError as error:
        errors.append("Cannot read ignore rules: " + str(error))
    return {"ok": not errors, "root": str(root), "required_files_checked": len(FILES),
            "scope": "Structure and declared initial boundaries only; not a privacy audit, scientific check or publication permission",
            "errors": errors}


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[1])
    args = parser.parse_args(argv)
    result = verify(args.root)
    print(json.dumps(result, indent=2))
    return 0 if result["ok"] else 1


if __name__ == "__main__":
    sys.exit(main())
