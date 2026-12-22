"""Compiled theorem types and their independent, reviewed SHA-256 pins."""
import hashlib
import json
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
PINS = ROOT / "tools" / "expected-statements.json"


def source_index(data, root=ROOT):
    """Use Lean's full names, declaration ranges and signatures from the same build."""
    out = {}
    modules = {}
    for name, row in data.items():
        if "sourceRange" not in row:
            continue
        path = Path(*row["module"].split(".")).with_suffix(".lean")
        start, column, end, end_column = row["sourceRange"]
        line = row["selectionRange"][0]
        kind = row["sourceKind"]
        if row["kind"] == "theorem":
            body = "theorem " + row["signature"]
        else:
            if path not in modules:
                modules[path] = (root / path).read_text(encoding="utf-8").splitlines()
            lines = modules[path][start - 1:end]
            # Lean Position columns count Unicode code points. Slice the end
            # first so both offsets also work in a single-line declaration.
            lines[-1] = lines[-1][:end_column]
            lines[0] = lines[0][column:]
            body = "\n".join(lines)
        out[name] = (kind, path.as_posix(), line, body)
    return out


def fingerprint(row):
    """Hash the kernel type and its universe arity, independently of display and proof."""
    encoded = json.dumps(row["typeTree"], ensure_ascii=False, separators=(",", ":"))
    return hashlib.sha256(encoded.encode("utf-8")).hexdigest()


def check_pins(data, src, pins=PINS):
    """Return each missing, unreviewed, or changed theorem. Never write the pins."""
    try:
        expected = json.loads(pins.read_text(encoding="utf-8"))
    except (OSError, ValueError) as exc:
        return [f"cannot read statement pins in {pins}: {exc}"]
    if not isinstance(expected, dict) or not expected:
        return [f"expected a nonempty map of theorem names to SHA-256 in {pins}"]

    actual = {name for name in src if data[name]["kind"] == "theorem"}
    failures = []
    for name in sorted(expected.keys() | actual):
        if name not in actual:
            failures.append(f"missing theorem {name}")
        elif name not in expected:
            failures.append(f"unpinned theorem {name}")
        elif "typeTree" not in data[name]:
            failures.append(f"missing compiled type for {name}")
        else:
            digest = fingerprint(data[name])
            if digest != expected[name]:
                failures.append(f"changed statement {name}: expected {expected[name]}, got {digest}")
    return failures
