"""One calculation per process. No exploratory access to the machine."""

import os
import resource
import sys

from .boundary import MAX_REQUEST, Invalid, decode, encode, request


def _limits(declaration=False):
    for key, cap in [
        (resource.RLIMIT_CPU, 60 if declaration else 12),
        (resource.RLIMIT_CORE, 0),
        (resource.RLIMIT_FSIZE, 0),
        (resource.RLIMIT_NOFILE, 512 if declaration else 96),
    ]:
        old, hard = resource.getrlimit(key)
        ceiling = min([cap] + [v for v in (old, hard) if v != resource.RLIM_INFINITY])
        resource.setrlimit(key, (ceiling, ceiling))
    if sys.platform.startswith("linux"):
        old, hard = resource.getrlimit(resource.RLIMIT_AS)
        limit = min([2**30] + [v for v in (old, hard) if v != resource.RLIM_INFINITY])
        resource.setrlimit(resource.RLIMIT_AS, (limit, limit))


def _restrict(event, args):
    if event == "subprocess.Popen" and _KERNEL:
        executable, argv, cwd, env = args
        if (
            executable == _BINARY
            and argv == [_BINARY, "-j1", "-DwarningAsError=true", "--stdin"]
            and cwd == "/"
            and isinstance(env, dict)
            and set(env) == {"PATH", "LANG", "LEAN_PATH"}
            and env["LEAN_PATH"] in _LEAN_PATH
            and env["PATH"] == "/usr/bin:/bin"
            and env["LANG"] == "C"
        ):
            return
    if event.startswith(
        ("socket.", "subprocess.", "shutil.", "webbrowser.", "urllib.", "os.exec", "os.spawn")
    ) or event in {
        "os.system",
        "os.fork",
        "os.forkpty",
        "os.posix_spawn",
        "os.remove",
        "os.rename",
        "os.mkdir",
        "os.rmdir",
        "os.truncate",
        "os.link",
        "os.symlink",
        "os.chmod",
        "os.kill",
        "os.chdir",
    }:
        raise PermissionError("Blocked operation.")
    if event == "open":
        path, _, flags = args
        if _KERNEL and type(path) is int:
            return  # subprocess pipes, no path resolution
        if flags & (os.O_WRONLY | os.O_RDWR | os.O_CREAT | os.O_TRUNC | os.O_APPEND):
            raise PermissionError("Blocked write.")
        if not isinstance(path, int):
            real = os.path.realpath(os.fsdecode(path))
            if not ((_KERNEL and real == _BINARY) or any(real.startswith(prefix) for prefix in _ROOTS)):
                raise PermissionError("Blocked read.")


_ROOTS = tuple(os.path.realpath(p) + os.sep for p in {sys.prefix, sys.base_prefix})


_KERNEL = False
_BINARY = None
_LEAN_PATH = None


def main():
    global _BINARY, _KERNEL, _LEAN_PATH
    # Import only the installed application and its fixed dependencies before processing any data.
    import scipy.linalg  # noqa: F401

    from . import kernel
    from .registry import dispatch

    _BINARY = kernel._BINARY
    _LEAN_PATH = {
        os.pathsep.join(str(kernel._CACHE / x) for x in deps) for deps in (kernel._DEPS, kernel._FRESH_DEPS)
    }
    sys.addaudithook(_restrict)
    try:
        from .repeat import check_release

        check_release()
        name, data = request(decode(sys.stdin.buffer.read(MAX_REQUEST + 1)))
        _limits(name in ("lean_declaration", "lean_supplement", "lean_corpus_check"))
        _KERNEL = name in (
            "lean_declaration",
            "lean_check",
            "lean_trials",
            "lean_supplement",
            "lean_corpus_check",
        )
        result = {"ok": True, "result": dispatch(name, data)}
    except Invalid as err:
        result = {"ok": False, "error": str(err)[:240]}
    except Exception:  # noqa: BLE001 - the protocol must never expose internal exception text
        result = {
            "ok": False,
            "error": "Computation failed. Check dimensions, numeric range and model assumptions.",
        }
    sys.stdout.buffer.write(encode(result))


if __name__ == "__main__":
    main()
