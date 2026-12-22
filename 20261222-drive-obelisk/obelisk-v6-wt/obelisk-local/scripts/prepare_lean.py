"""Stage trusted Lean sources, theorem catalogues and local artifact copies. No network."""

import argparse
import concurrent.futures
import contextlib
import graphlib
import hashlib
import io
import json
import os
import re
import subprocess
import sys
import tarfile
import tempfile
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RUNTIME = ROOT / ".runtime"
CACHE = RUNTIME / "obelisk-lean"
REPO = Path.home() / "Developer/obelisk-v6"
PIN = "b52ee00427ee9f7ac1e694f1b616ac3aac4450c8"
TOOLCHAIN = Path.home() / ".elan/toolchains/leanprover--lean4---v4.36.0"
LEAN = TOOLCHAIN / "bin/lean"
LEAN_SHA = "a4c5d3dfc1672faf014e59bd17724035259ff0d22a4ffbdf5a75e142f564817e"
ZIP_SHA = "a18292776180f318b4447d825bb1fa21c6929f7452f20bd9a93bea71b1d1c57e"
PREBUILT = ROOT / "research/obelisk-lean-arm64.tar.xz"
PREBUILT_SHA = "e91ca192bdc797c731785a175c21edc9f1a428fa345d8d771a881ae22a1d6e76"
PROOFS = {
    "Obelisk/Recovery": "7596cfaa27edf380c6372fd710030b8bda5627ea85ca3b1c3e47ca382ac57d41",
    "Otherness": "143e391d2a42696721767040a2cb3c0ff567c06cec94d2487b9ad86a2257cffb",
    "Trials": "a6e63e0b9b06e1bc859ae1071b335fc72abd0f1cb1fbb36bc16a11c683c416ef",
}
DEPS = (
    "mathlib",
    "physlib",
    "aesop",
    "Qq",
    "batteries",
    "proofwidgets",
    "plausible",
    "LeanSearchClient",
    "importGraph",
    "checkdecls",
)


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


@contextlib.contextmanager
def lock():
    # Never remove another process's lock. CLI preparation fails closed when busy.
    guard = REPO / ".git/obelisk-check.lock"
    if not guard.parent.is_dir() or (guard.parent / "obelisk-push.lock/owner").is_file():
        raise SystemExit("Lean checkout unavailable or busy.")
    try:
        guard.mkdir()
    except FileExistsError as exc:
        raise SystemExit("Lean build in progress. Retry after it finishes.") from exc
    try:
        (guard / "owner").write_text(f"{os.getpid()} {ROOT}\n")
        yield
    finally:
        (guard / "owner").unlink(missing_ok=True)
        guard.rmdir()


def git(*args):
    return subprocess.check_output(
        ["/usr/bin/git", "--no-optional-locks", "-c", "core.fsmonitor=false", *args],
        cwd=REPO,
        text=True,
        env={"PATH": "/usr/bin:/bin", "LANG": "C"},
    ).strip()


def current_repo():
    stamp = REPO / ".lake/obelisk-check-passed"
    return (
        stamp.exists()
        and stamp.read_text().strip() == PIN
        and not REPO.is_symlink()
        and (REPO / ".git").is_dir()
        and git("rev-parse", "HEAD") == PIN
        and not git("status", "--porcelain", "--untracked-files=no")
    )


def build(module, content, output, dependencies):
    with tempfile.TemporaryDirectory() as tmp:
        source = Path(tmp) / (module + ".lean")
        source.parent.mkdir(parents=True, exist_ok=True)
        source.write_bytes(content)
        dest = output / (module + ".olean")
        dest.parent.mkdir(parents=True, exist_ok=True)
        p = subprocess.run(
            [
                str(LEAN),
                "-j1",
                "-DautoImplicit=false",
                "-DrelaxedAutoImplicit=false",
                "-o",
                str(dest),
                module + ".lean",
            ],
            env={
                "PATH": "/usr/bin:/bin",
                "LANG": "C",
                "LEAN_PATH": os.pathsep.join(str(p) for p in dependencies),
            },
            cwd=tmp,
            capture_output=True,
            timeout=200,
            check=False,
        )
        if p.returncode:
            dest.unlink(missing_ok=True)
            raise RuntimeError(module + " failed: " + (p.stdout + p.stderr).decode()[:1100])


def compile_supplements(z):
    main = CACHE / "supplement"
    fresh = CACHE / "fresh"
    cache_deps = [CACHE / "live"] + [CACHE / key for key in DEPS]
    for is_fresh in [False, True]:
        dest = fresh if is_fresh else main
        deps = ([fresh, main] if is_fresh else [main]) + cache_deps
        sources = {}
        for key in z.namelist():
            if not key.startswith("supplemental/") or not key.endswith(".lean"):
                continue
            if key.startswith("supplemental/Obeliskal-Theory/") != is_fresh:
                continue
            name = Path(key).stem
            if name in sources and sources[name] != z.read(key):
                raise RuntimeError("Ambiguous supplemental dependency")
            sources[name] = z.read(key)
        dag = graphlib.TopologicalSorter()
        for name, raw in sources.items():
            imports = re.findall(r"^import ([\w.]+)", raw.decode(), re.MULTILINE)
            dag.add(name, *(dep for dep in imports if dep in sources))
        for name in dag.static_order():
            if not (dest / (name + ".olean")).exists():
                print("Prepare", name, flush=True)
                build(name, sources[name], dest, deps)


def compile_archive(z):
    output = CACHE / "archive"
    deps = [output] + [CACHE / key for key in DEPS]
    prefix = "obelisk-v6/archive/"
    sources = {
        k[len(prefix) : -5]: z.read(k)
        for k in z.namelist()
        if k.startswith(prefix + "ObeliskArchive/") and k.endswith(".lean")
    }
    dag = graphlib.TopologicalSorter()
    for name, raw in sources.items():
        imports = [
            m.replace(".", "/")
            for m in re.findall(r"^import (ObeliskArchive\.[\w.]+)", raw.decode(), re.MULTILINE)
        ]
        dag.add(name, *imports)
    dag.prepare()
    done = 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=3) as pool:
        tasks = {}
        while dag.is_active():
            for key in dag.get_ready():
                if (output / (key + ".olean")).exists():
                    dag.done(key)
                    done += 1
                else:
                    tasks[pool.submit(build, key, sources[key], output, deps)] = key
            if not tasks:
                continue
            for job in concurrent.futures.wait(tasks, return_when=concurrent.futures.FIRST_COMPLETED).done:
                job.result()
                key = tasks.pop(job)
                dag.done(key)
                done += 1
                if done % 10 == 0:
                    print(f"Archive {done}/{len(sources)}", flush=True)
    print("Compiled", done, "archived modules", flush=True)


def clone_cache():
    # Clone the checked cache on APFS. Never resolve runtime paths through the research checkout.
    if (CACHE / "staged").exists():
        return
    rows = {
        "live": REPO / ".lake/build/lib/lean",
        **{d: REPO / ".lake/packages" / d / ".lake/build/lib/lean" for d in DEPS},
    }
    for name, source in rows.items():
        if (CACHE / name).exists():
            continue
        with tempfile.TemporaryDirectory(dir=CACHE) as tmp:
            dest = Path(tmp) / name
            subprocess.run(["/bin/cp", "-cR", "-P", str(source), str(dest)], check=True)
            for folder, subdirs, files in os.walk(dest):
                if any(os.path.islink(os.path.join(folder, f)) for f in subdirs + files):
                    raise SystemExit("Unexpected symbolic link in dependency cache.")
            dest.rename(CACHE / name)
    (CACHE / "staged").write_text(PIN)


def index(z):
    rows = {}
    modules = {}
    for path in sorted(z.namelist()):
        if not path.endswith(".lean") or "Guardrails/" not in path:
            continue
        module = None
        archive = "/ArchiveGuardrails/" in path
        for line in z.read(path).decode().splitlines():
            if line.startswith("/-! ## "):
                heading = re.search(r"`([\w/]+)\.lean`", line)
                if heading is None:
                    raise RuntimeError("Unrecognized guard file heading")
                module = heading[1].removeprefix("archive/").removeprefix("core/").replace("/", ".")
                source = module.replace(".", "/") + ".lean"
                for candidate in ["archive/"] if archive else ["core/", ""]:
                    member = "obelisk-v6/" + candidate + source
                    if member in z.NameToInfo:
                        modules[module] = member
                        break
                else:
                    raise RuntimeError("Missing Lean source")
            if line.startswith("#print "):
                name = line.split()[-1]
                if module is None or not re.fullmatch(r"[\w'.]+", name):
                    raise RuntimeError("Unexpected declaration in the pinned guard catalogue")
                kind = "theorem" if line.startswith("#print axioms ") else "definition"
                rows[name] = [module, kind]
    if len(rows) != 25079:
        raise RuntimeError("Incomplete guard catalogue")
    payload = json.dumps(
        {"rows": rows, "modules": modules}, ensure_ascii=False, sort_keys=True, separators=(",", ":")
    ).encode()
    (CACHE / "catalogue.json").write_bytes(payload)
    print("Lean catalogue", len(rows), sha(payload), flush=True)
    for key, pin in PROOFS.items():
        source = (ROOT / "proofs" / (key + ".lean")).read_bytes()
        if sha(source) != pin:
            raise SystemExit("The standalone proof bundle has changed.")
        (CACHE / (key.split("/")[-1] + ".lean")).write_bytes(source)


def prebuilt_members(z):
    prefix = "obelisk-v6/archive/"
    names = set()
    for key in z.namelist():
        if not key.endswith(".lean"):
            continue
        if key.startswith(prefix + "ObeliskArchive/"):
            names.add("archive/" + key[len(prefix) : -5] + ".olean")
        elif key.startswith("supplemental/"):
            folder = "fresh/" if key.startswith("supplemental/Obeliskal-Theory/") else "supplement/"
            names.add(folder + Path(key).stem + ".olean")
    if len(names) != 205:
        raise RuntimeError("Unexpected Lean artifact inventory.")
    return names


def restore_prebuilt(z):
    # Never extract arbitrary paths, links, permissions or other metadata from tar.
    if PREBUILT.is_symlink():
        raise SystemExit("Unexpected compiled archive symlink.")
    blob = PREBUILT.read_bytes()
    if sha(blob) != PREBUILT_SHA:
        raise SystemExit("The pinned Lean artifacts have changed.")
    expected = prebuilt_members(z)
    for name in expected:
        parent = CACHE
        for part in Path(name).parts:
            parent = parent / part
            if parent.is_symlink():
                raise SystemExit("Symbolic link in compiled cache.")
    ready = CACHE / "archive-staged"
    if ready.is_file() and ready.read_text() == PREBUILT_SHA and all((CACHE / n).is_file() for n in expected):
        return
    with tarfile.open(fileobj=io.BytesIO(blob), mode="r|xz") as archive:
        for member in archive:
            if not member.isfile() or member.name not in expected or not 0 < member.size <= 64 * 2**20:
                raise SystemExit("Unexpected compiled artifact.")
            expected.remove(member.name)
            target = CACHE / member.name
            target.parent.mkdir(parents=True, exist_ok=True)
            content = archive.extractfile(member).read()
            if len(content) != member.size:
                raise SystemExit("Incomplete compiled artifact.")
            if target.is_file() and target.read_bytes() == content:
                continue
            with tempfile.NamedTemporaryFile(dir=target.parent, delete=False) as tmp:
                tmp.write(content)
            os.replace(tmp.name, target)
    if expected:
        raise SystemExit("Missing compiled artifacts.")
    ready.write_text(PREBUILT_SHA)
    print("Installed 153 archived and 52 supplemental Lean modules.")


def prepare_orthogonality():
    # Preserve each module's original imports and tactic environment.
    from obelisk_local.snapshot import CHAIN, extensions

    target = CACHE / "supplement"
    env = {
        "PATH": "/usr/bin:/bin",
        "LANG": "C",
        "LEAN_PATH": os.pathsep.join(str(CACHE / k) for k in ("live", "archive", *DEPS, "supplement")),
    }
    with extensions() as z, tempfile.TemporaryDirectory(dir=CACHE) as tmp:
        for name in CHAIN[:2]:
            src = Path(tmp) / Path(name).name
            src.write_bytes(z.read(name))
            out = src.with_suffix(".olean")
            dest = target / out.name
            ready = dest.with_suffix(".checked")
            if dest.is_symlink() or ready.is_symlink():
                raise SystemExit("Unexpected link in proof cache.")
            stamp = sha(src.read_bytes())
            if dest.is_file() and ready.is_file() and ready.read_text() == stamp + sha(dest.read_bytes()):
                continue
            proc = subprocess.run(
                [str(LEAN), "-j2", "-DwarningAsError=true", "-o", out.name, src.name],
                cwd=tmp,
                env=env,
                capture_output=True,
                timeout=120,
                check=False,
            )
            if proc.returncode or b"sorryAx" in proc.stdout:
                raise SystemExit(
                    "Lean dependency check failed for " + src.name + " " + proc.stdout.decode()[:800]
                )
            os.replace(out, dest)
            ready.write_text(stamp + sha(dest.read_bytes()))


def prepare_logic():
    from obelisk_local.snapshot import LOGIC

    raw = (ROOT / "research/logic-arm64.zip").read_bytes()
    if sha(raw) != "710d991248d91aa856deabf8bfecae7ecd87361cbba7628c3802775f655b323d":
        raise SystemExit("Unexpected logic archive.")
    names = {Path(p).stem + ".olean" for p in LOGIC}
    directory = CACHE / "supplement"
    if directory.is_symlink() or not directory.is_dir():
        raise SystemExit("Unexpected proof directory.")
    with zipfile.ZipFile(io.BytesIO(raw)) as z:
        if sorted(z.namelist()) != sorted(names):
            raise SystemExit("Unexpected logic modules.")
        for name in sorted(names):
            dest = directory / name
            if dest.is_symlink():
                raise SystemExit("Unexpected proof link.")
            content = z.read(name)
            if dest.is_file() and dest.read_bytes() == content:
                continue
            with tempfile.NamedTemporaryFile(dir=directory, delete=False) as tmp:
                tmp.write(content)
            os.replace(tmp.name, dest)


def prepare():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--archive", action="store_true")
    args = parser.parse_args()
    if not sys.flags.isolated or Path(sys.prefix).resolve() != RUNTIME:
        raise SystemExit("Use .runtime/bin/python -I -B scripts/prepare_lean.py")
    os.umask(0o077)
    if os.pathsep in str(CACHE) or CACHE.is_symlink() or RUNTIME.is_symlink():
        raise SystemExit("Unexpected Lean cache symlink")
    CACHE.mkdir(exist_ok=True)
    if (
        CACHE.stat().st_uid != os.getuid()
        or CACHE.stat().st_mode & 0o022
        or any(p.is_symlink() for p in CACHE.iterdir())
    ):
        raise SystemExit("Unsafe Lean cache permissions or symlink.")
    raw = (ROOT / "research/obelisk-v6-source.zip").read_bytes()
    if sha(raw) != ZIP_SHA:
        raise SystemExit("The pinned research archive has changed.")
    with zipfile.ZipFile(io.BytesIO(raw)) as z:
        index(z)
        (CACHE / "sources.zip").write_bytes(raw)
        staged = CACHE / "staged"
        if staged.exists() and staged.read_text() != PIN:
            raise SystemExit("The Lean cache revision has changed.")
        if sys.platform == "darwin" and not staged.exists() and current_repo():
            with lock():
                if not current_repo():
                    raise SystemExit("The checked donor has changed.")
                clone_cache()
        if not LEAN.is_file() or sha(LEAN.read_bytes()) != LEAN_SHA:
            print("Pinned arm64 Lean 4.36.0 is unavailable.")
            return
        if PREBUILT.is_file() and staged.exists():
            restore_prebuilt(z)
            prepare_orthogonality()
            prepare_logic()
        elif args.archive:
            ready = CACHE / "archive-staged"
            if ready.is_file() and ready.read_text() in (PIN, PREBUILT_SHA):
                return
            if not staged.exists() or not current_repo():
                raise SystemExit("Archive preparation requires the local pinned v6 dependency cache.")
            with lock():
                compile_archive(z)
                compile_supplements(z)
                ready.write_text(PIN)


if __name__ == "__main__":
    prepare()
