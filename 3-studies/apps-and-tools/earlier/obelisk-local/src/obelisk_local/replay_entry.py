"""Inside the disposable macOS sandbox. An optional numerical study is validated inside this boundary."""

import hashlib
import json
import resource
import subprocess
import sys
from pathlib import Path

from .boundary import decode, encode
from .native import JOBS
from .presets import CWD, MODULES
from .snapshot import sanitized


def _generated(root, started):
    # Bound size, file type and location. File inspection happens inside the same sandbox.
    found = []
    budget = 4600
    for item in sorted(root.rglob("*"))[:4000]:
        if (
            len(found) >= 16
            or item.is_symlink()
            or not item.is_file()
            or not item.resolve().is_relative_to(root)
        ):
            continue
        st = item.stat()
        if st.st_mtime_ns < started or st.st_size > 12 * 1024 * 1024:
            continue
        if item.suffix.lower() not in {".json", ".csv", ".md", ".txt", ".tsv", ".lean", ".log"}:
            continue
        raw = item.read_bytes()
        record = {
            "name": str(item.relative_to(root))[:160],
            "bytes": len(raw),
            "sha256": hashlib.sha256(raw).hexdigest(),
        }
        if budget > 0:
            record["text"] = sanitized(raw[:budget].decode("utf-8", errors="replace"))
            budget -= len(record["text"])
        found.append(record)
    return found


def run():
    job = sys.argv[1]
    path, args = JOBS[job]
    root = Path.cwd()
    for k, cap in (
        (resource.RLIMIT_CPU, 110),
        (resource.RLIMIT_CORE, 0),
        (resource.RLIMIT_FSIZE, 16 * 1024 * 1024),
        (resource.RLIMIT_NOFILE, 180),
    ):
        soft, hard = resource.getrlimit(k)
        value = min([cap] + [x for x in (soft, hard) if x >= 0])
        resource.setrlimit(k, (value, value))
    cwd = (root / CWD.get(job, ".")).resolve()
    if not cwd.is_relative_to(root):
        raise RuntimeError("Invalid job directory.")
    experiment = len(sys.argv) == 3 and sys.argv[2] == "study"
    fields = {}
    if experiment:
        from .study import prepare

        values = decode(sys.stdin.buffer.read(60001))
        alternate, args, fields = prepare(job, values, root, args)
    modules = {
        **MODULES,
        "engine/unitary/test_topological_polarity.py": "engine.unitary.test_topological_polarity",
    }
    entry = ["-m", modules[path]] if path in modules else [str(root / path)]
    if experiment and alternate:
        entry = [alternate]
    with (root / "job-output").open("w+b") as stream:
        stamp = (root / "job-output").stat().st_mtime_ns
        p = subprocess.run(
            [sys.executable, "-s", "-E", "-B", *entry, *args],
            stdin=subprocess.DEVNULL,
            stdout=stream,
            stderr=subprocess.STDOUT,
            cwd=cwd,
            check=False,
        )
        size = stream.seek(0, 2)
        stream.seek(max(size - 16384, 0))
        text = sanitized(stream.read(16384).decode("utf8", errors="replace"))
    truncated = size > 16384
    while len(encode(text)) > 48 * 1024:
        truncated = True
        text = text[len(text) // 4 :]
    status = "completed" if p.returncode == 0 else "failed"
    if experiment:
        readings = root / "measurements"
        fields["measurements"] = {}
        if readings.is_file():
            size = 0
            for row in readings.read_bytes().splitlines():
                if size + len(row) > 18000:
                    fields["measurements_truncated"] = True
                    break
                key, value = json.loads(row)
                fields["measurements"][key] = value
                size += len(row)
        names = (root / "applied").read_text().splitlines()
        fields["applied"] = sorted(set(names) & values.keys())
        fields["unapplied"] = sorted(values.keys() - set(names))
        if fields["unapplied"]:
            status = "input_not_applied"
    return {
        **fields,
        "status": status,
        "exit_code": p.returncode,
        "output_tail": text,
        "output_bytes": size,
        "truncated": truncated,
        "generated": _generated(root, stamp),
    }


if __name__ == "__main__":
    sys.stdout.buffer.write(encode(run()))
