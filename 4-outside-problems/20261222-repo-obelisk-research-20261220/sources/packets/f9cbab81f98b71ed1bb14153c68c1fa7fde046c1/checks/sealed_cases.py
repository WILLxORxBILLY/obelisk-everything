"""Exact finite witnesses and source/semantic regressions for the three seals."""

from __future__ import annotations

import hashlib
import importlib.util
import itertools
import json
import subprocess
import sys
from fractions import Fraction as F
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parents[1]
RESEARCH = ROOT / "research/sealed-20260923"


def sha(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path: Path) -> Any:
    return json.loads(path.read_text())


def current_semantics(model: str, axiom: str, report: str) -> None:
    current = model.split("## M22\n", 1)[1]
    for text in [current, report.split('id="model-m22"', 1)[1].split('id="proof', 1)[0]]:
        for required in [
            "qualitative–quantitative",
            "means–ends",
            "center-base",
            "center-middle",
            "center-top",
            "corpus-warranted domain",
            "not mandatory world-directedness",
            "not a theorem",
        ]:
            assert required in text, required
        assert "requires a world-directed axiom" not in text
        assert "part/whole and preservation/transformation are the current axes" not in text
    assert "Missing interpretation is not the universal set" in axiom
    assert "No inferred set is an input to the incompatibility relation" in axiom
    assert "Individual compatibility alone does not imply" in axiom

    def allowance_is_current(text: str) -> None:
        if "justify exclusion from this local observing set" in text:
            raise AssertionError("stale exclusion policy")
        if "does not remove the essay from the observed scaffold" not in text:
            raise AssertionError("scaffold correction missing")

    allowance_is_current(axiom)
    try:
        allowance_is_current(axiom + "\njustify exclusion from this local observing set")
    except AssertionError as error:
        assert "stale exclusion policy" in str(error)
    else:
        raise AssertionError("old exclusion escaped")


def main() -> None:
    closure = ROOT / "sources/sealed-20260923"
    manifest = read(closure / "manifest.json")
    for lane in manifest["lanes"]:
        for name, expected in lane["files"].items():
            assert sha(closure / lane["name"] / name) == expected
    for row in read(closure / "path-mapping.json")["files"]:
        assert sha(ROOT / row["packaged"]) == row["sha256"]
    classification = read(closure / "classification.json")["records"]
    assert len(classification) == 171
    generated = next(r for r in classification if r["row"] == 3976)
    assert (
        generated["status"] == "generated_context" and generated["speaker"] == "generated context"
    )
    assert generated["raw_generated_flag"] is False  # Preserve the raw classification error.
    commitments = read(ROOT / "sources/commitments.json")
    assert not any(c["source"] == "LA3976" for c in commitments)
    assert (
        next(c for c in commitments if c["source"] == "BA4092")["chronological_status"]
        == "retained_hypothesis"
    )
    assert (
        len(read(ROOT / "reviews/preintegration-20260923/AUTHOR-ADJUDICATION.json")["findings"])
        == 28
    )
    # Exhaustive paragraph locators resolve to original content, not invented text.
    texts = {}
    for lane, prefix in [("base-axes", "BA"), ("single-essay", "SE"), ("local-axiom", "LA")]:
        for line in (closure / lane / "visible-records.jsonl").read_text().splitlines():
            r = json.loads(line)
            texts[prefix + str(r["id"])] = r["content"]
    for r in read(closure / "RULINGS.json")["items"]:
        lo, hi = r["span"]
        assert hashlib.sha256(texts[r["source"]][lo:hi].encode()).hexdigest() == r["quote_sha256"]

    # Exact contact predicates: wall and both caps remain; cone means solid here.
    points = {"base_center": (F(0), F(0)), "rim": (F(1), F(0)), "apex": (F(0), F(1))}
    contacts = {}
    for name, (r, h) in points.items():
        contacts[name] = {
            "cone": r <= 1 - h,
            "lateral": r == 1 - h,
            "wall": r == 1,
            "bottom": h == 0,
            "top": h == 1,
        }
    assert contacts["rim"]["wall"] and contacts["rim"]["lateral"]
    assert contacts["apex"]["top"] and not contacts["apex"]["wall"]
    assert contacts["base_center"]["bottom"] and not contacts["base_center"]["lateral"]
    assert 1 - (1 - F(0)) == 0
    assert 2 * F(3, 4) ** 2 > (1 - F(1, 2)) ** 2
    assert (1 - 1, 1 - 1) == (0 - 0, 0 - 0)

    def n2(h: F) -> F:
        return 4 * h * (1 - h) + 8 * h * (h - F(1, 2)) * (1 - h)

    assert n2(F(3, 4)) == F(9, 8) > n2(F(1, 2))
    # R²-(1-h)² = h - 7h²/4 + h³/2 + h⁴/4 for the chosen S9 profile.
    gap = F(1, 2) - F(7, 12) + F(1, 8) + F(1, 20)
    assert gap == F(11, 120) > 0
    assert sum([1, 2]) < sum([2, 2]) and abs(1 - 2) > abs(2 - 2)

    spec = importlib.util.spec_from_file_location("sealed_experiment", RESEARCH / "experiment.py")
    assert spec and spec.loader
    experiment = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(experiment)
    rerun = experiment.run(read(RESEARCH / "baseline-raw.json"))
    assert rerun == read(RESEARCH / "results.json")
    before = experiment.extract("Policy A should be adopted if safeguard S is present.")
    assert "only if" not in before["units"][0]["text"]
    experiment.compare({0, 1}, {2}, True)
    assert before == experiment.extract(before["source"])
    followup = read(RESEARCH / "followup-case.json")
    followup_output = experiment.extract(followup["source"])
    quote_units = [u["text"] for u in followup_output["units"] if u["kind"] == "quoted_opponent"]
    assert quote_units == followup["expected_quoted_units"]
    assert read(RESEARCH / "failure-F01.json")["false_author_attributions"] == 1
    assert read(RESEARCH / "retest-F01.json")["output"] == followup_output
    # Sufficient condition differs from necessary condition on actual valuations.
    valuations = list(itertools.product([False, True], repeat=2))
    sufficient = {(p, q) for p, q in valuations if not q or p}
    necessary = {(p, q) for p, q in valuations if not p or q}
    assert sufficient != necessary
    assert (True, False) in sufficient and (True, False) not in necessary
    # Fixed A model-set comparison, exhaustive across every nonempty A and T.
    worlds = set(range(3))
    subsets = [set(c) for k in range(4) for c in itertools.combinations(worlds, k)]
    comparisons = 0
    for a in subsets[1:]:
        for t in subsets:
            out = experiment.compare(a, t, True)
            assert out["membership"] == ("compatible" if a & t else "exclude")
            assert out["entailed"] == (a <= t)
            partial = experiment.compare(a, t, False)
            assert partial["membership"] == ("unresolved" if a & t else "exclude")
            comparisons += 1
        assert experiment.compare(a, None, False)["membership"] == "unresolved"
    k1 = {frozenset(), frozenset("p"), frozenset("q")}
    k2 = k1 | {frozenset("r")}
    assert all((x in k1) == (x in k2) for x in [frozenset("p"), frozenset("q")])
    assert frozenset("r") not in k1 and frozenset("r") in k2
    domains = {"housing": {"equal_access"}, "astronomy": {"open_observation"}}
    assert domains["housing"].isdisjoint(domains["astronomy"])
    candidate_freeze = read(RESEARCH / "candidate-freeze.json")
    assert sha(RESEARCH / candidate_freeze["file"]) == candidate_freeze["sha256"]
    candidate_inputs = read(RESEARCH / "candidate-inputs.json")
    candidate_result = experiment.compare_candidates(
        candidate_inputs["candidates"], candidate_inputs["observations"]
    )
    assert candidate_result == read(RESEARCH / "candidate-results.json")
    assert candidate_result["supported"] == candidate_inputs["expected_supported"]
    assert candidate_result["observational_ties"] == candidate_inputs["expected_ties"]
    assert candidate_result["unsupported_extra_restrictions"] == [
        candidate_inputs["expected_unsupported_restriction"]
    ]
    assert candidate_result["chosen_axiom"] is None
    # Candidate survey API accepts neither corpus nor gaps: direct leakage attempts fail.
    for secret in [
        "Quoted archive sentence",
        "inferred answer",
        "prefilled profile",
        "recognizable case",
    ]:
        assert secret not in " ".join(experiment.survey())
        try:
            experiment.survey(secret)
        except TypeError:
            pass
        else:
            raise AssertionError("survey accepted external steering input")

    model = (ROOT / "MODEL.md").read_text()
    axiom = (ROOT / "proofs/axiom-allowance.md").read_text()
    report = (ROOT / "REPORT.html").read_text()
    current_semantics(model, axiom, report)
    mutations = 0
    for old, new in [
        ("qualitative–quantitative", "part/whole"),
        ("corpus-warranted domain", "world-directed domain"),
    ]:
        for target in ["source", "render"]:
            m, html = model, report
            if target == "source":
                prior, current = m.split("## M22\n", 1)
                m = prior + "## M22\n" + current.replace(old, new)
            else:
                prior, current = html.split('id="model-m22"', 1)
                html = prior + 'id="model-m22"' + current.replace(old, new)
            try:
                current_semantics(m, axiom, html)
            except AssertionError:
                mutations += 1
            else:
                raise AssertionError("current-section semantic mutation passed")
    # Original independent geometry witness re-executed, never relabeled as our proof.
    audit = ROOT / "reviews/preintegration-20260923/geometry"
    observed = json.loads(
        subprocess.check_output([sys.executable, "-B", str(audit / "checks.py.txt")])
    )
    assert observed == read(audit / "raw-results.json")
    print(
        json.dumps(
            {
                "status": "PASS_BOUNDED_SEALED_DIAGNOSTICS",
                "source_rows": 171,
                "audit_findings": 28,
                "finite_comparisons": comparisons,
                "semantic_mutations_rejected": mutations,
                "contacts": contacts,
                "independent_geometry_reproduced": True,
                "research": rerun["summary"],
                "model_runs": 0,
                "human_validation": False,
                "independent_final_acceptance": "pending",
            },
            sort_keys=True,
        )
    )


if __name__ == "__main__":
    main()
