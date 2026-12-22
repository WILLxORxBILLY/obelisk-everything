# SPDX-License-Identifier: MIT
"""Build distributions and test clean installs outside the source checkout."""
from pathlib import Path
import os
import shutil
import subprocess
import sys
import tarfile
import tempfile
import venv
import zipfile

ROOT = Path(__file__).resolve().parents[2] / "package"


def run(*args, cwd=None):
    environment = os.environ.copy()
    environment.pop("PYTHONPATH", None)
    environment.pop("PYTHONHOME", None)
    subprocess.run([str(arg) for arg in args], cwd=cwd, env=environment, check=True)


def main():
    with tempfile.TemporaryDirectory(prefix="obelisk-package-") as temporary:
        work = Path(temporary)
        artifacts = work / "dist"
        run(sys.executable, "-I", "-m", "build", "--outdir", artifacts, ROOT, cwd=work)
        wheels = list(artifacts.glob("*.whl"))
        sources = list(artifacts.glob("*.tar.gz"))
        if len(wheels) != 1 or len(sources) != 1:
            raise RuntimeError("Expected one wheel and one source archive.")
        with zipfile.ZipFile(wheels[0]) as archive:
            names = archive.namelist()
            allowed = {
                "obelisk/__init__.py", "obelisk/__main__.py", "obelisk/cli.py",
                "obelisk/geometry.py", "obelisk/normalize.py", "obelisk/window.py",
                "obelisk/drawing.py", "obelisk/meg.py",
                "obelisk/cells.py", "obelisk/flow.py", "obelisk/polar.py", "obelisk/regions.py",
                "obelisk/worlds/__init__.py",
                "obelisk/worlds/planted.py", "obelisk/worlds/planted_agents.py", "obelisk/worlds/reading.py", "obelisk/worlds/sorting.py",
                "obelisk/worlds/flow_world.py", "obelisk/worlds/rival_scoring.py", "obelisk/worlds/rivals.py",
                "obelisk/examples/synthetic-window.json",
            }
            if "obelisk/examples/synthetic-window.json" not in names:
                raise RuntimeError("Packaged synthetic example is missing.")
            for name in names:
                if ".dist-info/" in name or name in allowed:
                    continue
                if name.endswith("/") and any(item.startswith(name) for item in allowed):
                    continue
                raise RuntimeError(f"Unexpected file in wheel: {name}")
            licenses = [name for name in names if name.endswith("/licenses/LICENSES/MIT.txt")]
            if len(licenses) != 1 or archive.read(licenses[0]) != (ROOT / "LICENSES/MIT.txt").read_bytes():
                raise RuntimeError("Wheel MIT license is missing or changed.")
        with tarfile.open(sources[0]) as archive:
            allowed = {
                "PKG-INFO", ".gitignore", "pyproject.toml", "LICENSES/MIT.txt", "tests/test_installed.py",
                "src/obelisk/__init__.py", "src/obelisk/__main__.py",
                "src/obelisk/cli.py", "src/obelisk/geometry.py",
                "src/obelisk/normalize.py", "src/obelisk/window.py",
                "src/obelisk/drawing.py", "src/obelisk/meg.py",
                "src/obelisk/cells.py", "src/obelisk/flow.py", "src/obelisk/polar.py", "src/obelisk/regions.py",
                "src/obelisk/worlds/__init__.py", "src/obelisk/worlds/planted.py", "src/obelisk/worlds/planted_agents.py",
                "src/obelisk/worlds/reading.py", "src/obelisk/worlds/sorting.py",
                "src/obelisk/worlds/flow_world.py", "src/obelisk/worlds/rival_scoring.py", "src/obelisk/worlds/rivals.py",
                "src/obelisk/examples/synthetic-window.json",
            }
            seen = set()
            for member in archive.getmembers():
                relative = member.name.split("/", 1)[-1]
                if member.isdir() or relative.endswith("/"):
                    prefix = relative.rstrip("/") + "/"
                    if any(item.startswith(prefix) for item in allowed):
                        continue
                    raise RuntimeError(f"Unexpected source member: {member.name}")
                if not member.isfile() or relative not in allowed:
                    raise RuntimeError(f"Unexpected source member: {member.name}")
                seen.add(relative)
            if "src/obelisk/examples/synthetic-window.json" not in seen:
                raise RuntimeError("Source archive is missing the synthetic example.")
        test_file = work / "test_installed.py"
        shutil.copyfile(ROOT / "tests/test_installed.py", test_file)
        for artifact in [wheels[0], sources[0]]:
            environment = work / ("wheel-env" if artifact.suffix == ".whl" else "source-env")
            # Match the CLI default on POSIX: uv-managed Python needs its library-relative symlink.
            venv.EnvBuilder(with_pip=True, symlinks=os.name != "nt").create(environment)
            python = environment / ("Scripts/python.exe" if os.name == "nt" else "bin/python")
            run(python, "-I", "-m", "pip", "--isolated", "install", "--disable-pip-version-check", "--no-deps", artifact, cwd=work)
            run(python, "-I", test_file, "-v", cwd=work)
            run(
                python, "-I", "-m", "unittest", "discover",
                "-s", ROOT / "tests", "-p", "test_*.py", "-v", cwd=work,
            )
            run(python, "-I", "-m", "pip", "--isolated", "check", cwd=work)
            print(f"PASS: clean install from {artifact.name}", flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
