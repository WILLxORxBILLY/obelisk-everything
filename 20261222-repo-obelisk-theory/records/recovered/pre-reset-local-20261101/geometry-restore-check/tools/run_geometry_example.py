# SPDX-License-Identifier: MIT
"""Run/reuse one content-identified local geometry record. No network or legacy imports."""
import argparse
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "software"))
from obelisk_slice import geometry, render

for module in (geometry, render):
    if ROOT / "software" not in Path(module.__file__).resolve().parents:
        raise RuntimeError("wrong-checkout geometry import")

EXAMPLE = ROOT / "research/examples/radial-clearance"
SOURCES = ("software/obelisk_slice/__init__.py", "software/obelisk_slice/geometry.py",
           "software/obelisk_slice/render.py", "software/obelisk_slice/view.css",
           "tools/run_geometry_example.py", "research/examples/radial-clearance/provenance.json")
OUTPUTS = ("report.json", "view.html", "display.json")


def encoded(value):
    return (json.dumps(value, sort_keys=True, indent=2, allow_nan=False) + "\n").encode("utf-8")


def digest(payload):
    return hashlib.sha256(payload).hexdigest()


def reject_constant(value):
    raise ValueError("non-finite JSON number is not permitted")


def run_example(input_path=None, output_root=None):
    input_path = Path(input_path or EXAMPLE / "input.json").resolve()
    if ROOT not in input_path.parents:
        raise ValueError("input must remain inside this checkout")
    local = (ROOT / ".local").resolve()
    base = Path(output_root or local / "runs/radial-clearance").resolve()
    if base != local and local not in base.parents:
        raise ValueError("generated runs must stay under this checkout's ignored .local folder")
    payload = input_path.read_bytes()
    data = json.loads(payload.decode("utf-8"), parse_constant=reject_constant)
    provenance = json.loads((EXAMPLE / "provenance.json").read_text(encoding="utf-8"))
    config = {"schema_version": 1, "input_path": input_path.relative_to(ROOT).as_posix(),
              "input_sha256": digest(payload),
              "source_sha256": {name: digest((ROOT / name).read_bytes()) for name in SOURCES},
              "reference_commit": provenance["reference_commit"], "seed": None}
    fingerprint = digest(encoded(config))
    directory = base / fingerprint[:16]
    if directory.exists():
        existing = json.loads((directory / "config.json").read_text(encoding="utf-8"))
        status = json.loads((directory / "status.json").read_text(encoding="utf-8"))
        if existing != config or status.get("status") != "complete" or set(status.get("outputs", {})) != set(OUTPUTS):
            raise RuntimeError("existing record is incomplete or conflicts; it will not be overwritten")
        for name in OUTPUTS:
            if digest((directory / name).read_bytes()) != status["outputs"][name]:
                raise RuntimeError("existing record was changed; it will not be silently regenerated")
        return {"run_directory": str(directory), "fingerprint": fingerprint, "reused": True}
    directory.mkdir(parents=True, exist_ok=False)
    (directory / "config.json").write_bytes(encoded(config))
    event_path = directory / "events.jsonl"

    def event(kind, **fields):
        with event_path.open("a", encoding="utf-8") as stream:
            stream.write(json.dumps(dict(event=kind, time_utc=datetime.now(timezone.utc).isoformat(), **fields), allow_nan=False) + "\n")

    (directory / "status.json").write_bytes(encoded({"status": "running"}))
    event("started", fingerprint=fingerprint)
    try:
        report = geometry.analyse_pair(data)
        report.update(fingerprint=fingerprint, reference_commit=provenance["reference_commit"],
                      input_sha256=config["input_sha256"], source_sha256=config["source_sha256"])
        offline = render.render_offline(report)
        display = {"report": report, "html_fragment": render.render_body(report), "fragment_css": render.FRAGMENT_CSS}
        (directory / "report.json").write_bytes(encoded(report))
        (directory / "view.html").write_text(offline, encoding="utf-8")
        (directory / "display.json").write_bytes(encoded(display))
        hashes = {name: digest((directory / name).read_bytes()) for name in OUTPUTS}
        (directory / "status.json").write_bytes(encoded({"status": "complete", "outputs": hashes}))
        event("completed", outputs=hashes)
    except Exception as error:
        event("failed", error_type=type(error).__name__, message=str(error))
        (directory / "status.json").write_bytes(encoded({"status": "failed", "error_type": type(error).__name__}))
        raise
    return {"run_directory": str(directory), "fingerprint": fingerprint, "reused": False}


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input", type=Path)
    parser.add_argument("--output-root", type=Path)
    args = parser.parse_args(argv)
    print(json.dumps(run_example(args.input, args.output_root), indent=2))


if __name__ == "__main__":
    main()
