"""Fixed source and sandbox. Only a bounded opaque frame can reach the study child."""

import hashlib
import json
import os
import signal
import subprocess
import sys
import tempfile
from pathlib import Path

from .boundary import Invalid
from .isolate import ENV
from .native import JOBS, NOTES, PATCHES
from .snapshot import REVISION, ROOT, archive, sanitized


def profile(kind, **options):
    if sys.platform != "darwin" or not Path("/usr/bin/sandbox-exec").is_file():
        raise Invalid("A working macOS sandbox is required.")
    args = ["/usr/bin/sandbox-exec"]
    for k, v in {
        "RUNTIME": Path(sys.prefix).resolve(),
        "BASE": Path(sys.base_prefix).resolve(),
        "PYTHON_BIN": Path(sys.executable).resolve(),
        **options,
    }.items():
        args.extend(["-D", f"{k}={v}"])
    return args + ["-f", str(ROOT / (kind + ".sb")), sys.executable, "-I", "-B"]


def stage(work, job):
    with archive() as z:
        for member in z.namelist():
            if not member.startswith(
                (
                    "obelisk-v6/engine/",
                    "obelisk-v6/research/",
                    "obelisk-v6/core/ObeliskV6/Bridges/OmegaExtension.lean",
                    "supplemental/Obeliskal-Theory/checks/",
                )
            ):
                continue
            name = member.removeprefix("obelisk-v6/")
            out = work / name
            if not out.resolve().is_relative_to(work):
                raise Invalid("Invalid pinned member.")
            out.parent.mkdir(parents=True, exist_ok=True)
            data = z.read(member)
            for old, new in PATCHES.get(name, ()):
                if old.encode() not in data:
                    raise Invalid("Preset does not match the pinned source.")
                data = data.replace(old.encode(), new.encode())
            out.write_bytes(data)
    target = work / JOBS[job][0]
    if not target.is_file() or not target.resolve().is_relative_to(work):
        raise Invalid("Preset unavailable in pinned snapshot.")
    return hashlib.sha256(target.read_bytes()).hexdigest()


def execute(job, payload=None):
    if type(job) is not str or job not in JOBS:
        raise Invalid("Unknown native job.")
    if not sys.flags.isolated or sys.prefix == sys.base_prefix:
        raise Invalid("Use the installed isolated launcher for native jobs.")
    path = JOBS[job][0]
    with tempfile.TemporaryDirectory(prefix="ob-run-") as base:
        work = Path(base).resolve()
        digest = stage(work, job)
        env = {
            **ENV,
            "TMPDIR": str(work),
            "HOME": str(work),
            "EXACTC_OUT": str(work / "exactc"),
            "MPLCONFIGDIR": str(work / "mpl"),
            "MPLBACKEND": "Agg",
        }
        (work / "exactc").mkdir()
        command = profile("native", JOB=work) + ["-m", "obelisk_local.replay_entry", job]
        if payload is not None:
            if type(payload) is not bytes or not 0 < len(payload) <= 60000:
                raise Invalid("Bad study frame.")
            command.append("study")
        with subprocess.Popen(
            command,
            cwd=work,
            env=env,
            start_new_session=True,
            stdin=subprocess.PIPE if payload is not None else subprocess.DEVNULL,
            stdout=subprocess.PIPE,
            stderr=subprocess.DEVNULL,
            close_fds=True,
        ) as proc:
            try:
                raw, _ = proc.communicate(input=payload, timeout=130)
            except subprocess.TimeoutExpired:
                os.killpg(proc.pid, signal.SIGKILL)
                proc.communicate()
                return {"job": job, "status": "timeout", "source": path}
            finally:
                try:
                    os.killpg(proc.pid, signal.SIGKILL)
                except ProcessLookupError:
                    pass
        if proc.returncode or len(raw) > 90 * 1024:
            raise Invalid("Isolated job runner failed or exceeded a limit.")
        report = json.loads(raw)

        # All output is treated as data. Never return absolute temporary or user paths.
        def clean(text):
            return sanitized(text.replace(str(work), "<job>"))

        report["output_tail"] = clean(report["output_tail"])
        for item in report["generated"]:
            for key in ("text", "name"):
                if key in item:
                    item[key] = clean(item[key])
        if payload is not None:
            return {
                "job": job,
                "source": path,
                "revision": REVISION,
                "base_sha256": digest,
                "preset_note": NOTES.get(job),
                "scope": "Experimental source run on changed numerical inputs. Historical labels, assertions, captions and reference values may no longer apply. This run issues no certificate.",
                **report,
            }
        return {
            "job": job,
            "source": path,
            "revision": REVISION,
            "executed_sha256": digest,
            "preset_note": NOTES.get(job),
            "entry_adjusted": path in PATCHES,
            "scope": "One fixed preset. Completion alone is not a proof.",
            **report,
        }
