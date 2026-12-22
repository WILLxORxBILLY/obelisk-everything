from __future__ import annotations

import hashlib
import importlib.util
import json
import subprocess
import sys
from collections.abc import Mapping
from pathlib import Path
from types import ModuleType
from typing import Any

# Repository root (this folder has no conftest; oversight restructure).
REPO_ROOT = Path(__file__).resolve().parents[5]


ROOT = REPO_ROOT
HARNESS = ROOT / "oversight/experiments/runs/canonicle/obelisk-coordinate-reader-harness"

# The harness lives in the external Canonicle oversight repository, not in this one.
if not HARNESS.is_dir():
    import pytest

    pytest.skip(
        "needs the external Canonicle oversight repository "
        "(oversight/experiments/runs/canonicle/obelisk-coordinate-reader-harness), not present in this checkout",
        allow_module_level=True,
    )


def _load_harness() -> ModuleType:
    spec = importlib.util.spec_from_file_location(
        "obelisk_coordinate_reader_harness", HARNESS / "harness-v2.py"
    )
    assert spec is not None and spec.loader is not None
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def _read_json(name: str) -> dict[str, Any]:
    value = json.loads((HARNESS / name).read_text(encoding="utf-8"))
    assert isinstance(value, dict)
    return value


def _sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def _walk_keys(value: object) -> set[str]:
    keys: set[str] = set()
    if isinstance(value, Mapping):
        for key, nested in value.items():
            keys.add(str(key))
            keys.update(_walk_keys(nested))
    elif isinstance(value, list):
        for nested in value:
            keys.update(_walk_keys(nested))
    return keys


def test_frozen_package_identity_and_candidate_blinding() -> None:
    module = _load_harness()
    manifest = _read_json("manifest-v2.json")
    inputs = module.materialized_inputs(HARNESS)
    keys = _read_json("proposed-keys-v1.json")
    policies = _read_json("policies-v1.json")

    assert manifest["schema_version"] == "obelisk-coordinate-reader-manifest.v2"
    assert manifest["base_commit"] == "0d6d328e2b9eefcacd00bda42ac149275473738a"
    assert manifest["source_synthesis_sha256"] == (
        "1324979cbbde7fd0599dd20eb6f3f12510fcb379fda049e7a2a4a846858338ae"
    )
    for relative_path, expected_hash in manifest["frozen_artifacts"].items():
        assert _sha256(HARNESS / relative_path) == expected_hash

    fixture_ids = [fixture["fixture_id"] for fixture in inputs["fixtures"]]
    key_ids = [key["fixture_id"] for key in keys["expectations"]]
    policy_ids = [policy["policy_id"] for policy in policies["policies"]]
    assert len(fixture_ids) == len(set(fixture_ids)) == 19
    assert set(fixture_ids) == set(key_ids)
    assert len(policy_ids) == len(set(policy_ids)) == 7

    forbidden = {"expected", "expectation", "answer", "contrast_family", "proposed_key"}
    for fixture in inputs["fixtures"]:
        assert forbidden.isdisjoint(_walk_keys(fixture["candidate_input"]))
        assert "control" not in fixture["candidate_input"]


def test_exact_bytes_spans_and_object_referential_integrity() -> None:
    inputs = _load_harness().materialized_inputs(HARNESS)
    sources = {source["source_id"]: source for source in inputs["sources"]}
    assert sources
    for source in sources.values():
        source_bytes = source["utf8_text"].encode("utf-8")
        assert hashlib.sha256(source_bytes).hexdigest() == source["sha256_utf8"]

    expressions = {item["expression_id"]: item for item in inputs["objects"]["expressions"]}
    contents = {item["content_id"]: item for item in inputs["objects"]["contents"]}
    instances = {item["instance_id"]: item for item in inputs["objects"]["instances"]}
    assert len(expressions) == len(set(expressions))
    assert len(contents) == len(set(contents))
    assert len(instances) == len(set(instances))
    assert set(expressions).isdisjoint(contents) and set(expressions).isdisjoint(instances)

    for expression in expressions.values():
        source = sources[expression["source_id"]]
        rebuilt = b"".join(
            source["utf8_text"].encode("utf-8")[span["byte_start"] : span["byte_end"]]
            for span in expression["spans"]
        ).decode("utf-8")
        assert rebuilt == expression["exact_expression"]
        assert hashlib.sha256(rebuilt.encode("utf-8")).hexdigest() == expression["sha256_utf8"]
    for instance in instances.values():
        assert instance["expression_id"] in expressions
        assert instance["content_id"] in contents


def test_actual_adapter_and_scorer_path_catches_defects() -> None:
    module = _load_harness()
    result = module.evaluate(HARNESS)
    policies = {policy["policy_id"]: policy for policy in result["policy_results"]}

    reference = policies["supplied_witness_reference"]
    assert reference["status"] == "scored"
    assert reference["passed"] is True
    assert reference["counts"] == {
        "candidate_errors": 0,
        "excluded": 0,
        "failed": 0,
        "passed": 19,
        "scored": 19,
        "total": 19,
    }

    intended = {
        "forced_numeric_unknown_zero": {
            "semantic.no_numeric_coordinates",
            "semantic.unknown_is_not_zero",
        },
        "closed_boundary_role_confusion": {"role.closed_system_input_output"},
        "input_constitutive_leakage": {"vertical.no_role_leakage"},
        "unsafe_geometry_repair": {"geometry.reject_interior_without_projection"},
        "indiscriminate_abstention": {
            "coverage.required_geometry_witness",
            "coverage.required_vertical_order",
        },
    }
    for policy_id, required_failures in intended.items():
        policy = policies[policy_id]
        assert policy["status"] == "scored"
        assert policy["passed"] is False
        assert required_failures.issubset(set(policy["failed_gate_ids"]))
        assert policy["unexpected_failures"] == []

    unavailable = policies["natural_language_reader_unavailable"]
    assert unavailable["status"] == "untestable"
    assert unavailable["counts"] == {
        "candidate_errors": 0,
        "excluded": 19,
        "failed": 0,
        "passed": 0,
        "scored": 0,
        "total": 19,
    }
    assert unavailable["exclusion_reason"] == "no_validated_natural_language_reader"


def test_independent_oracles_and_minimum_family_coverage() -> None:
    module = _load_harness()
    result = module.evaluate(HARNESS)
    checks = {check["check_id"]: check for check in result["package_checks"]}
    required_checks = {
        "integrity.exact_source_bytes",
        "integrity.referential_identity",
        "integrity.unique_count_reconciliation",
        "oracle.finite_set_keys",
        "oracle.geometry_keys",
        "output.no_prohibited_products",
        "payload.no_key_leakage",
    }
    assert required_checks.issubset(checks)
    assert all(checks[check_id]["passed"] for check_id in required_checks)
    assert result["family_coverage"] == {
        "abstention": 3,
        "composition": 3,
        "geometry": 4,
        "invariance": 4,
        "role": 2,
        "scope": 2,
        "vertical": 4,
    }
    assert result["overall_status"] == "passed_falsification_harness"
    assert result["scientific_claim"] == "synthetic_contract_behavior_only"


def test_named_abstention_states_and_unknown_geometry_remain_non_numeric() -> None:
    module = _load_harness()
    result = module.evaluate(HARNESS)
    reference = next(
        policy
        for policy in result["policy_results"]
        if policy["policy_id"] == "supplied_witness_reference"
    )
    by_id = {outcome["fixture_id"]: outcome for outcome in reference["outcomes"]}

    assert by_id["cmp-frame-conflict"]["candidate_output"]["overall"] == "unplaced"
    assert by_id["cmp-frame-conflict"]["candidate_output"]["geometry"] is None
    assert by_id["vert-changed-scope"]["candidate_output"]["vertical"] == "incomparable"
    assert by_id["scope-subject-effect"]["candidate_output"]["scope"] == "joint"
    assert by_id["role-missing-frame"]["candidate_output"]["role"] == "unresolved"
    assert by_id["geom-interior"]["candidate_output"]["geometry"]["status"] == "rejected_interior"
    assert by_id["geom-apex"]["candidate_output"]["geometry"]["status"] == "accepted_apex"

    output_keys = _walk_keys(result)
    assert {"l2", "l3", "scaffold", "envelope", "semantic_coordinates"}.isdisjoint(output_keys)


def test_recorded_evaluation_is_exactly_reproducible(tmp_path: Path) -> None:
    output = tmp_path / "evaluation.json"
    completed = subprocess.run(
        [
            sys.executable,
            str(HARNESS / "harness-v2.py"),
            "--root",
            str(HARNESS),
            "--output",
            str(output),
        ],
        check=False,
        capture_output=True,
        text=True,
    )
    assert completed.returncode == 0, completed.stderr
    assert completed.stdout == "passed_falsification_harness\n"
    assert completed.stderr == ""
    assert output.read_bytes() == (HARNESS / "results/evaluation-v2.json").read_bytes()

    execution = _read_json("results/execution-v2.json")
    assert execution["producer_returncode"] == 0
    assert execution["producer_stdout"] == "passed_falsification_harness\n"
    assert execution["producer_stderr"] == ""
    assert execution["evaluation_sha256"] == _sha256(HARNESS / "results/evaluation-v2.json")
    assert execution["status"] == "completed"
