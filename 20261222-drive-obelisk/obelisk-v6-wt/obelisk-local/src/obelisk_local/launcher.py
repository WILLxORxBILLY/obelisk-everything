"""Supervise the read-only stdio endpoint and a bounded job pipe."""

import os
import re
import signal
import subprocess
import sys
from pathlib import Path

from .boundary import Invalid, encode
from .broker import execute, profile
from .isolate import ENV
from .native import JOBS


def server_argv():
    lean = Path.home() / ".elan/toolchains/leanprover--lean4---v4.36.0"
    return profile("local", LEAN=lean, LEAN_BIN=lean / "bin/lean")


def main():
    if not sys.flags.isolated or sys.prefix == sys.base_prefix:
        raise SystemExit("Use the installed isolated interpreter.")
    if sys.platform != "darwin":
        raise SystemExit("The configured server requires the macOS sandbox.")
    read, send = os.pipe()
    receive, write = os.pipe()
    argv = server_argv() + ["-m", "obelisk_local", *sys.argv[1:]]
    env = {**ENV, "OBELISK_SEND": str(send), "OBELISK_RECEIVE": str(receive)}
    with subprocess.Popen(argv, env=env, cwd="/", pass_fds=(send, receive)) as child:
        os.close(send)
        os.close(receive)

        def stop(*_):
            child.terminate()
            raise SystemExit(1)

        signal.signal(signal.SIGTERM, stop)
        try:
            with os.fdopen(read, "rb") as commands, os.fdopen(write, "wb") as replies:
                while line := commands.readline(60200):
                    token, sep, opaque = line[:-1].partition(b" ")
                    if (
                        not line.endswith(b"\n")
                        or len(opaque) > 60000
                        or not re.fullmatch(rb"[a-z0-9_]{1,120}", token)
                    ):
                        raise Invalid("Malformed job ID.")
                    job = token.decode("ascii")
                    if job not in JOBS:
                        raise Invalid("No such job.")
                    try:
                        body = encode(execute(job, opaque if sep else None))
                    except (ValueError, RuntimeError, OSError, subprocess.SubprocessError):
                        body = encode({"job": job, "status": "runner_failed"})
                    replies.write(body + b"\n")
                    replies.flush()
        except (Invalid, BrokenPipeError):
            child.terminate()
        return child.wait()


def serve():
    sys.argv[1:] = ["serve"]
    return main()


if __name__ == "__main__":
    raise SystemExit(main())
