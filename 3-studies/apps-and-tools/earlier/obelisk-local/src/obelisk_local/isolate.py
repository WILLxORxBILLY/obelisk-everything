"""Trusted parent. The process argv and working directory are independent of tool inputs."""

import json
import os
import signal
import subprocess
import sys

from .boundary import MAX_REQUEST, MAX_RESULT, TIMEOUT, Invalid, encode

ENV = {
    "PATH": "/usr/bin:/bin",
    "LANG": "C",
    "OPENBLAS_NUM_THREADS": "1",
    "OMP_NUM_THREADS": "1",
    "MKL_NUM_THREADS": "1",
    "VECLIB_MAXIMUM_THREADS": "1",
    "NUMEXPR_NUM_THREADS": "1",
}


def _run_kernel(command, payload, timeout):
    # Kill the entire worker group even when the interpreter is interrupted mid-check.
    with subprocess.Popen(
        command,
        stdin=subprocess.PIPE,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        close_fds=True,
        cwd="/",
        env=ENV,
        start_new_session=True,
    ) as child:
        try:
            stdout, _ = child.communicate(payload, timeout=timeout)
        finally:
            try:
                os.killpg(child.pid, signal.SIGKILL)
            except ProcessLookupError:
                pass
        return subprocess.CompletedProcess(command, child.returncode, stdout)


def isolated(name, params):
    from .boundary import check_tree
    from .repeat import repeat

    check_tree(params)
    return repeat(_once, name, params)


def _once(name, params):
    payload = encode({"tool": name, "input": params})
    if len(payload) > MAX_REQUEST:
        raise Invalid("Encoded request exceeds 128 KiB.")
    if name in ("native_replay", "study_run"):
        from .registry import dispatch

        return dispatch(name, params)
    timeout = 70 if name in ("lean_declaration", "lean_supplement", "lean_corpus_check") else TIMEOUT
    command = [sys.executable, "-I", "-B", "-m", "obelisk_local.worker"]
    try:
        if name in {"lean_declaration", "lean_trials", "lean_check", "lean_supplement", "lean_corpus_check"}:
            proc = _run_kernel(command, payload, timeout)
        else:
            proc = subprocess.run(
                command,
                input=payload,
                capture_output=True,
                check=False,
                close_fds=True,
                env=ENV,
                cwd="/",
                timeout=TIMEOUT,
            )
        if proc.returncode or len(proc.stdout) > MAX_RESULT + 1024:
            raise Invalid("Calculation worker failed or exceeded its resource limits.")
        reply = json.loads(proc.stdout)
    except subprocess.TimeoutExpired:
        raise Invalid(f"Calculation exceeded {timeout} seconds.") from None
    except (OSError, json.JSONDecodeError):
        raise Invalid("Cannot run the installed calculation worker.") from None
    if (
        type(reply) is not dict
        or type(reply.get("ok")) is not bool
        or (reply["ok"] and type(reply.get("result")) is not dict)
        or (not reply["ok"] and type(reply.get("error")) is not str)
    ):
        raise Invalid("Unexpected response from calculation worker.")
    if not reply["ok"]:
        raise Invalid(reply["error"])
    return reply["result"]
