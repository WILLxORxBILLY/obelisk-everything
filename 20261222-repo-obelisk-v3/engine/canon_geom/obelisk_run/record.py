"""Deterministic JSON spec hashing and immutable run-record serialization (stdlib only)."""

import dataclasses
from fractions import Fraction
import hashlib
import json
from pathlib import Path
import platform
import subprocess
from typing import Any, Dict, Optional, Tuple

from .contract import RunSpec


def _normalize_json(value: Any) -> Any:
    if isinstance(value, Fraction):
        if value.denominator == 1:
            return int(value.numerator)
        return {"__fraction__": [int(value.numerator), int(value.denominator)]}
    if isinstance(value, complex):
        return {"__complex__": [_normalize_json(value.real), _normalize_json(value.imag)]}
    if (
        hasattr(value, "value")
        and hasattr(value, "reasons")
        and isinstance(getattr(value, "reasons", None), (set, frozenset))
    ):
        return {
            "value": _normalize_json(value.value),
            "reasons": sorted(str(r) for r in value.reasons),
        }
    if dataclasses.is_dataclass(value) and not isinstance(value, type):
        return {f.name: _normalize_json(getattr(value, f.name)) for f in dataclasses.fields(value)}
    if hasattr(value, "tolist") and callable(value.tolist):
        return _normalize_json(value.tolist())
    if hasattr(value, "item") and callable(value.item) and not isinstance(value, (bytes, bytearray)):
        return _normalize_json(value.item())
    if isinstance(value, dict):
        return {str(k): _normalize_json(v) for k, v in value.items()}
    if isinstance(value, (list, tuple)):
        return [_normalize_json(v) for v in value]
    if isinstance(value, (set, frozenset)):
        return sorted(
            (_normalize_json(v) for v in value),
            key=lambda item: json.dumps(item, sort_keys=True, separators=(",", ":"), ensure_ascii=False, allow_nan=False),
        )
    return value


def canonical_json_bytes(obj: Any) -> bytes:
    """Serialize normalized Python values into deterministic UTF-8 JSON bytes."""
    normalized = _normalize_json(obj)
    return json.dumps(
        normalized,
        sort_keys=True,
        separators=(",", ":"),
        ensure_ascii=False,
        allow_nan=False,
    ).encode("utf-8")


def sha256_json(obj: Any) -> str:
    return hashlib.sha256(canonical_json_bytes(obj)).hexdigest()


def sha256_spec(spec: RunSpec) -> str:
    """Hash only the execution fields of `spec` so editing `notes`/`metadata` preserves record linkage."""
    return sha256_json(spec.execution_dict())


def load_spec(path: Path) -> Tuple[RunSpec, str]:
    """Load and validate an experiment RunSpec JSON file and return (RunSpec, spec_sha256)."""
    raw_obj = json.loads(Path(path).read_text("utf-8"))
    if not isinstance(raw_obj, dict):
        raise ValueError(f"spec {path} must be a JSON object")
    spec = RunSpec.from_dict(raw_obj)
    return spec, sha256_spec(spec)


def _current_git_head(cwd: Path) -> Optional[str]:
    target = cwd if cwd.exists() else cwd.parent
    if not target.exists():
        return None
    try:
        proc = subprocess.run(
            ["git", "rev-parse", "HEAD"],
            cwd=str(target),
            capture_output=True,
            text=True,
            timeout=2,
        )
    except (OSError, subprocess.SubprocessError):
        return None
    if proc.returncode == 0:
        sha = proc.stdout.strip()
        return sha or None
    return None


def save_run_record(runs_dir: Path, spec_id: str, spec_sha256: str,
                    payload: Dict[str, Any], *, tag: str = "") -> Path:
    """Write a deterministic, self-hashed JSON run record; refuse silent mutation on rerun."""
    runs_dir = Path(runs_dir)
    runs_dir.mkdir(parents=True, exist_ok=True)
    body = dict(payload)
    body["spec_id"] = spec_id
    body["spec_sha256"] = spec_sha256
    body.setdefault("python_version", platform.python_version())
    body.setdefault("git_head", _current_git_head(runs_dir))
    body.pop("record_sha256", None)
    normalized_body = _normalize_json(body)
    rec_sha = sha256_json(normalized_body)
    full_record = dict(normalized_body)
    full_record["record_sha256"] = rec_sha

    suffix = f"_{tag}" if tag else ""
    out_path = runs_dir / f"{spec_id}_{spec_sha256[:8]}{suffix}.json"
    rendered = json.dumps(full_record, indent=2, sort_keys=True, ensure_ascii=False, allow_nan=False) + "\n"
    if out_path.exists():
        existing = out_path.read_text("utf-8")
        if existing != rendered:
            raise FileExistsError(
                f"run record {out_path} already exists with different content (immutable log violation)"
            )
        return out_path
    out_path.write_text(rendered, "utf-8")
    return out_path


def verify_run_record(record_path: Path, specs_dir: Optional[Path] = None) -> Tuple[bool, str]:
    """Verify a run record's internal hash and, when a committed spec exists, its execution hash."""
    obj = json.loads(Path(record_path).read_text("utf-8"))
    rec_sha = obj.get("record_sha256")
    spec_sha = obj.get("spec_sha256")
    if not rec_sha or not spec_sha:
        return (False, "missing record_sha256 or spec_sha256")

    payload = {k: v for k, v in obj.items() if k != "record_sha256"}
    if sha256_json(payload) != rec_sha:
        return (False, "record_sha256 mismatch")

    if specs_dir is not None and Path(specs_dir).is_dir():
        by_sha: Dict[str, str] = {}
        by_id: Dict[str, Tuple[str, str]] = {}
        for sp in sorted(Path(specs_dir).glob("*.json")):
            spec_obj, sp_sha = load_spec(sp)
            by_sha[sp_sha] = sp.name
            by_id[spec_obj.spec_id] = (sp.name, sp_sha)
        if spec_sha in by_sha:
            return (True, f"matched spec {by_sha[spec_sha]}")
        spec_id = obj.get("spec_id")
        if spec_id in by_id:
            return (False, f"spec_sha256 mismatch for spec {spec_id} ({by_id[spec_id][0]})")

    return (True, "record_sha256 valid")
