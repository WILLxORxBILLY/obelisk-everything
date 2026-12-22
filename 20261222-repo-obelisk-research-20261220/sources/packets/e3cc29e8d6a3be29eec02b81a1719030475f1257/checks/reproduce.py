"""Cold source-archive reproduction and genuine negative controls; output is external."""

from __future__ import annotations

import argparse
import hashlib
import importlib
import json
import os
import shutil
import subprocess
import sys
import tarfile
import tempfile
import time
from collections.abc import Callable
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
v = importlib.import_module("verify")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument(
        "--development",
        action="store_true",
        help="reproduce author checks; independent review remains pending",
    )
    args = parser.parse_args()
    outputs: dict[str, str] = {}
    runs: list[dict[str, Any]] = []
    tests: list[dict[str, Any]] = []

    def retain(text: str) -> str:
        key = hashlib.sha256(text.encode()).hexdigest()
        outputs[key] = text
        return key

    def run(
        command: list[str], env: dict[str, str] | None = None
    ) -> subprocess.CompletedProcess[str]:
        start = time.time()
        result = subprocess.run(command, env=env, text=True, capture_output=True, timeout=240)
        runs.append(
            dict(
                command=command,
                started_unix=start,
                elapsed_seconds=time.time() - start,
                exit=result.returncode,
                stdout_sha256=retain(result.stdout),
                stderr_sha256=retain(result.stderr),
            )
        )
        return result

    def reject(name: str, operation: Callable[[], Any]) -> None:
        try:
            operation()
        except (ValueError, KeyError, FileNotFoundError) as error:
            tests.append(dict(test=name, status="rejected", reason=str(error)))
        else:
            raise ValueError("deliberate defect escaped: " + name)

    manifest = v.read_json(ROOT / "MANIFEST.json")
    expected = {ROOT.name + "/" + name for name in manifest["files"]} | {
        ROOT.name + "/MANIFEST.json"
    }
    original_archive = v.digest(ROOT / "source.tar.gz")
    # Build from accepted payload without re-rendering or mutating its source files.
    result = run([sys.executable, "-B", str(ROOT / "build.py"), "--archive"])
    assert result.returncode == 0 and v.digest(ROOT / "source.tar.gz") == original_archive
    with tempfile.TemporaryDirectory(prefix="obelisk425-cold-") as directory:
        tmp = Path(directory)
        with tarfile.open(ROOT / "source.tar.gz") as archive:
            members = archive.getmembers()
            assert {m.name for m in members} == expected and len(members) == len(expected)
            assert all(
                m.isfile() and not Path(m.name).is_absolute() and ".." not in Path(m.name).parts
                for m in members
            )
            archive.extractall(tmp, filter="data")
        cold = tmp / ROOT.name
        for name in manifest["files"]:
            assert v.digest(cold / name) == v.digest(ROOT / name)
        v.validate_manifest(cold)
        mode = ["--development"] if args.development else []
        result = run([sys.executable, "-B", str(cold / "verify.py"), *mode])
        assert result.returncode == 0, result.stdout + result.stderr
        # Independent expression oracle: regeneration alone once accepted this corruption.
        math_render = importlib.import_module("checks.check_render_math")
        report = (cold / "REPORT.html").read_text()
        assert math_render.CRITERION in report
        # The same bound also appears in the proof-status overview. Mutate
        # the actual theorem rather than the first document-wide occurrence.
        heading = f'<h3 id="{math_render.T6_ID}">'
        before, theorem = report.split(heading, 1)
        corrupted = (
            before + heading + theorem.replace(math_render.CRITERION, math_render.CORRUPTED, 1)
        )
        reject("corrupted_published_T6_absolute_bound", lambda: math_render.validate_t6(corrupted))
        accepted = json.loads(result.stdout)
        assert accepted["status"] == (
            "DEVELOPMENT_CHECKS_ONLY" if args.development else "PASS_QUALIFIED_SCOPE"
        )
        result = run(
            [sys.executable, "-B", str(cold / "verify.py"), *mode, "--require-whole-model"]
        )
        assert result.returncode == 1 and "empirical validity" in result.stdout
        tests.append(dict(test="whole_theory_overclaim", status="rejected"))
        (cold / "README.md").unlink()
        result = run([sys.executable, "-B", str(cold / "verify.py")])
        assert result.returncode == 1 and "missing required artifact" in result.stdout
        tests.append(dict(test="missing_required_artifact", status="rejected"))
        shutil.copyfile(ROOT / "README.md", cold / "README.md")
        data = v.read_json(cold / "OBLIGATIONS.json")
        data["obligations"] = [row for row in data["obligations"] if row["id"] != "C-D344"]
        (cold / "OBLIGATIONS.json").write_text(json.dumps(data))
        reject("omitted_source_obligation", lambda: v.validate_obligations(cold))
        shutil.copyfile(ROOT / "OBLIGATIONS.json", cold / "OBLIGATIONS.json")
        if args.development:
            # Old seals are deliberately unretargeted. Demonstrate that strict
            # review validation rejects the unmodified new draft itself.
            reject("historical_seals_not_current_approval", lambda: v.validate_reviews(cold))
        else:
            data = v.read_json(cold / "reviews/source-fidelity.json")
            data["file_hashes"]["MODEL.md"] = "0" * 64
            (cold / "reviews/source-fidelity.json").write_text(json.dumps(data))
            reject("stale_source_review", lambda: v.validate_reviews(cold))
            shutil.copyfile(
                ROOT / "reviews/source-fidelity.json", cold / "reviews/source-fidelity.json"
            )
        data = v.read_json(cold / "sources/commitments.json")
        data[0]["span"][0] += 1
        (cold / "sources/commitments.json").write_text(json.dumps(data))
        reject("altered_exact_source_span", lambda: v.validate_sources(cold))
        shutil.copyfile(ROOT / "sources/commitments.json", cold / "sources/commitments.json")
        data = v.read_json(cold / "sources/dialogue.json")
        data[0]["content"] += " deliberate alteration"
        (cold / "sources/dialogue.json").write_text(json.dumps(data))
        reject("altered_primary_source", lambda: v.validate_sources(cold))
        shutil.copyfile(ROOT / "sources/dialogue.json", cold / "sources/dialogue.json")
        (cold / "extra.txt").write_text("unlisted")
        reject("unexpected_member", lambda: v.validate_manifest(cold))
        (cold / "extra.txt").unlink()
        (cold / "MODEL.md").write_text((cold / "MODEL.md").read_text() + "\nchanged\n")
        reject("changed_manifest_member", lambda: v.validate_manifest(cold))
        shutil.copyfile(ROOT / "MODEL.md", cold / "MODEL.md")
        renderer = importlib.import_module("manuscript")
        (cold / "REPORT.html").write_text(
            "<html><p>Overview only; follow links for proofs.</p></html>"
        )
        reject("overview_substituted_for_manuscript", lambda: renderer.validate(cold))
        shutil.copyfile(ROOT / "REPORT.html", cold / "REPORT.html")
        original_general = (cold / "proofs/general.md").read_text()
        (cold / "proofs/general.md").write_text(
            original_general.replace("**Theorem G6", "**Omitted theorem G6", 1)
        )
        reject("stale_render_after_proof_change", lambda: renderer.validate(cold))
        shutil.copyfile(ROOT / "proofs/general.md", cold / "proofs/general.md")
        pins = v.read_json(cold / "checks/dependencies.json")
        mathlib = Path(os.environ.get("OBELISK_MATHLIB", pins["default_mathlib"]))
        libs = [mathlib / ".lake/build/lib/lean"] + [
            mathlib / ".lake/packages" / dep["name"] / ".lake/build/lib/lean"
            for dep in v.read_json(cold / "proofs/lake-manifest.json")["packages"]
        ]
        env = os.environ.copy()
        env["LEAN_PATH"] = os.pathsep.join(str(path) for path in libs)
        source = cold / "proofs/Core.lean"
        source.write_text(
            source.read_text() + "\ntheorem deliberate_false_claim : False := by trivial\n"
        )
        result = run(
            [
                os.environ.get("OBELISK_LEAN", pins["default_lean"]),
                "--root=" + str(cold / "proofs"),
                "-o",
                str(tmp / "invalid.olean"),
                str(source),
            ],
            env,
        )
        assert result.returncode != 0 and "error" in result.stdout
        tests.append(dict(test="genuine_false_theorem", status="rejected", exit=result.returncode))
    result_data = dict(
        status="PASS_REPRODUCTION_REVIEW_PENDING",
        whole_model_proved=False,
        archive_sha256=original_archive,
        manifest_sha256=v.digest(ROOT / "MANIFEST.json"),
        archive_members=len(expected),
        deterministic_archive=True,
        independent_review_pending=args.development,
        cold_status=accepted["status"],
        source_counts=accepted["source_counts"],
        obligation_counts=accepted["obligation_counts"],
        semantic_mutations=v.mutation_checks(ROOT),
        negative_controls=tests,
        runs=runs,
        outputs=outputs,
        normal_review="Historical transport evidence in DELIVERY.md; current exact-head review pending, no Doriot verdict",
    )
    args.output.write_text(json.dumps(result_data, indent=2) + "\n")
    print(
        json.dumps(
            {k: value for k, value in result_data.items() if k not in {"outputs", "runs"}}, indent=2
        )
    )


if __name__ == "__main__":
    main()
