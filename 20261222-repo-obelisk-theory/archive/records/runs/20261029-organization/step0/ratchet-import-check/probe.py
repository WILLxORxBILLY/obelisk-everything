# tracker #104 step 0 (ratchet), import check: which obelisk would a script load with no PYTHONPATH?
# Usage: python -B probe.py <script> [args...]; runs the script until its first obelisk import, prints the file it resolves to, stops.
import sys, os, runpy, importlib.machinery, json

# safety: no network, no child processes other than read-only git queries
import socket as _socket, subprocess as _sp
class _NoNet(_socket.socket):
    def __init__(self, *a, **k): raise PermissionError("probe: network blocked")
_socket.socket = _NoNet
_socket.create_connection = lambda *a, **k: (_ for _ in ()).throw(PermissionError("probe: network blocked"))
_RealPopen = _sp.Popen
class _GuardPopen(_RealPopen):
    def __init__(self, args, *a, **k):
        argv = args if isinstance(args, (list, tuple)) else [args]
        prog = os.path.basename(str(argv[0])) if argv else ""
        sub = [str(x) for x in argv[1:]]
        ro = {"rev-parse","log","show","diff","ls-files","status","cat-file","rev-list","hash-object","merge-base","describe","branch"}
        if prog != "git" or not any(x in ro for x in sub[:4]):
            raise PermissionError("probe: child process blocked: %r" % (argv[:4],))
        super().__init__(args, *a, **k)
_sp.Popen = _GuardPopen
os.system = lambda *a, **k: (_ for _ in ()).throw(PermissionError("probe: os.system blocked"))
os.execv = os.execvp = os.execve = os.popen = os.system
class _Stop(BaseException): pass
OUT = os.environ["PROBE_OUT"]
def report(d):
    with open(OUT, "w") as f: json.dump(d, f)
class Probe:
    def find_spec(self, name, path=None, target=None):
        if name == "obelisk" or name.startswith("obelisk."):
            spec = importlib.machinery.PathFinder.find_spec(name, path)
            origin = spec.origin if spec else None
            if origin is None and spec is not None and spec.submodule_search_locations:
                origin = list(spec.submodule_search_locations)[0]
            pre = sys.modules.get("obelisk")
            prepath = list(getattr(pre, "__path__", []) or []) if pre else None
            report({"status": "imported", "name": name, "origin": origin, "stub_path": prepath})
            raise _Stop()
        return None
sys.meta_path.insert(0, Probe())
script = sys.argv[1]
sys.argv = sys.argv[1:]
sys.path[0] = os.path.dirname(os.path.abspath(script))
try:
    runpy.run_path(script, run_name="__main__")
    report({"status": "finished-no-obelisk"})
except _Stop:
    pass
except SystemExit as e:
    report({"status": "exit-before-obelisk", "code": str(e.code)[:200]})
except BaseException as e:
    report({"status": "error-before-obelisk", "error": (type(e).__name__ + ": " + str(e))[:300]})
os._exit(0)
