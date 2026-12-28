"""Fail-closed research-package verifier; never a whole-theory truth detector."""

from __future__ import annotations

import argparse
import copy
import hashlib
import json
import os
import re
import subprocess
import sys
import tarfile
import tempfile
import time
from collections import Counter
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parent
REQUIRED = (
    "CONJECTURE.md",
    "INCORPORATION.json",
    "proofs/height-composition.md",
    "proofs/HeightComposition.lean",
    "checks/height_cases.py",
    "checks/reference_cases.py",
    "checks/sealed_cases.py",
    "checks/check_incorporation.py",
    "sources/reconciliation/FINAL-ADJUDICATIONS.json",
    "sources/reconciliation/new-delta-records.json",
    "sources/reconciliation/snapshot-reconstruction-map.json",
    "checks/reconciliation-readback.json",
    "checks/reconciliation-final-readback.json",
    "checks/reconciled-parent-primary-readback.json",
    "README.md",
    "SOURCE_CONTRACT.md",
    "REVISION_LEDGER.md",
    "MODEL.md",
    "PROOF.md",
    "OBLIGATIONS.json",
    "sources/INDEX.json",
    "sources/finite-milestone-ruling.json",
    "sources/commitments.json",
    "sources/dialogue.json",
    "checks/spec.json",
    "checks/dependencies.json",
    "checks/claims.json",
    "checks/model.py",
    "checks/test_model.py",
    "checks/coupling.py",
    "checks/joined.py",
    "checks/reproduce.py",
    "checks/measure_packet.py",
    "proofs/Core.lean",
    "proofs/Dynamics.lean",
    "proofs/Cone.lean",
    "proofs/Semantics.lean",
    "reviews/source-fidelity.md",
    "reviews/source-fidelity.json",
    "reviews/mathematics.md",
    "reviews/mathematics.json",
    "reviews/RESOLUTION.md",
    "verification.json",
    "REPORT.html",
    "MANIFEST.json",
    "EVIDENCE.json",
    "evidence.tar.gz",
    "proofs/Joined.lean",
    "proofs/joined.md",
    "proofs/general.md",
    "proofs/temporal.md",
    "proofs/axiom-allowance.md",
    "MANUSCRIPT.md",
    "manuscript.py",
    "checks/check_render_math.py",
    "checks/general_cases.py",
    "checks/temporal_cases.py",
    "checks/surface_cases.py",
    "proofs/surface.md",
    "proofs/applications.md",
)
ATOMIC = {
    "grounding-direction",
    "material-energy-scope",
    "physical-reconciliation-open",
    "surface-semantics",
    "apex-falsifiability",
    "observation-subject",
    "higher-axiom-identification",
    "falsifiability-height",
    "grounding-deltas",
    "balanced-adoption-hypothesis",
    "surface-apex-closure",
    "fixed-cone-analogy",
    "cone-comparison-problem",
    "finite-admissibility",
    "contact-feasibility",
    "constructive-preservation",
    "semantic-resolution-family",
    "continuous-adoption-family",
    "historical-throughput-ratio",
    "mediator-non-equivalence",
    "holdout-selection",
    "L1-operativity",
    "L1-identity",
    "L1-tenet",
    "L1-local",
    "L2-adoption",
    "L2-distribution",
    "L2-coadoption",
    "L2-clustering",
    "L2-readout-family",
    "L2-missingness",
    "L3-law",
    "L3-readout",
    "L3-normalization",
    "V-chain",
    "V-undefined",
    "V-unsigned",
    "V-zero",
    "V-negative",
    "gap-positive",
    "scaffold-latest",
    "nonrejection",
    "joint-compatibility",
    "apex-loss",
    "density-input",
    "coupling-conditional",
    "zeros-branches",
    "current-temporal-admissibility",
    "approved-finite-stage",
    "geometric-referents",
    "axiom-allowance-bridge",
    "simultaneous",
    "metric-poles-choice",
    "strong-adoption-hypothesis",
    "apex-retained-status",
    "joined-semantics",
    "joined-bridge",
    "joined-observation",
    "uniform-family",
}


def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read_json(path: Path) -> Any:
    return json.loads(path.read_text())


def require(condition: bool, message: str) -> None:
    if not condition:
        raise ValueError(message)


def validate_spec(spec: dict[str, Any]) -> None:
    core = spec["core"]
    require(set(core) == {"L1", "L2", "L3", "V"}, "missing or substituted core variable")
    require(
        core["L1"]
        == {
            "role": "operativity",
            "domain": [0, 1],
            "identity": "immutable",
            "predicate": "conscious_receptor_observes_as_tenet",
            "scope": "one_local_axiom_per_invocation",
        },
        "L1 semantics changed",
    )
    require(
        core["L2"]["role"] == "epistemic_activation_of_commitment",
        "L2 must record activation of commitment",
    )
    require(
        set(core["L2"]["retained"])
        == {
            "distribution",
            "dispersion",
            "co_adoption",
            "clustering",
            "participant_association",
            "missingness",
            "coalitions",
            "holdings",
            "history",
            "tenet_evidence",
        },
        "L2 information omitted",
    )
    require(
        core["L2"]["scalar_domain"] == [0, 1] and core["L2"]["scalar_readout"] == "declared_family",
        "L2 scalar silently selected",
    )
    require(
        core["L2"]["operative_domain"] == "0 < L2 <= 1"
        and core["L2"]["compatibility"] == "L1 == 1 iff available_system_L2 > 0"
        and core["L2"]["zero"] == "known_inoperative_boundary_not_missing",
        "operative activation boundary changed",
    )
    require(
        set(core["L2"]["forbidden_estimators"]) == {"morale", "progress", "historical_fidelity"},
        "stale or circular adoption estimator",
    )
    require(
        core["L3"]
        == {
            "role": "governing_dynamics",
            "law": "parameterized_transition",
            "readout_domain": [-1, 1],
            "normalization": "declared_bridge",
            "T3_identity": "confirmed_L3_H34516",
            "zero_policy": "zero_intervals_allowed",
            "observation_timescale": "instantaneous_not_window_average",
        },
        "L3 law/readout conflated",
    )
    require(
        core["V"]
        == {
            "formula": "L2_s * L3_n",
            "precondition": "L1 == 1",
            "unavailable": ["absent", "inoperative", "unsigned"],
            "zero": "measured_zero_with_cause",
        },
        "undefined/zero or inherited chain changed",
    )
    require(
        spec["auxiliary"]
        == {
            "gap": "aggregate_nonattainment_hypothesis_zero_local_rim_allowed",
            "scaffolding": "latest_thinking",
            "ideal": "applied_observed_commitment_mapped_to_axiom",
            "axiomatic_cone": "axiom_derived_theoretical_allowance_boundaries",
            "ideal_representation": "perfect_axiomatic_cone_surface",
            "scaffold": "observed_imperfect_representation_of_ideal",
            "membership": "nonrejection",
            "joint": "intersection_before_collapse",
            "density": "required_input_per_removed_measure",
        },
        "auxiliary semantics substituted",
    )
    require(
        spec["whole_model_proved"] is False
        and spec["application_parameters"]
        == [
            "compatible_activation_readout_and_population_bridge",
            "L3_transition_observation_normalization",
            "semantic_placement_metric_potency",
        ]
        and spec["authorial_interpretations"] == [],
        "unsupported whole-model completion",
    )

    require(
        spec["stage_scope"]
        == {
            "author_approved": "general_finite_case_first",
            "beliefs": "arbitrary_finite",
            "participants": "arbitrary_finite",
            "geometry": "continuous_3d",
            "time": "continuous",
            "infinite_collections": "unfinished_later_stage",
            "whole_theory": "open",
        },
        "approved finite-stage scope altered",
    )

    require(
        spec["surface_revision"]
        == {
            "interior": "theoretical_comprehensive_context_not_modeled_subsystem",
            "surface": "quasiformal_contours_not_entailment_only",
            "apex_falsifiability": "inapplicable",
            "apex_membership": "no_universal_ban_branch_criteria",
            "height": "inverse_falsifiability_distance_below_apex_h1_formulas_unchanged",
            "base_axes": "concrete_abstract_x_instrumental_terminal_adopted_qq_tabled",
            "subject": "denoted_by_observation_of_axiom",
            "axiom_change": "misidentification_or_scaffold_divergence_contention",
            "grounding": "distinct_deviation_no_unratified_sum_or_law",
            "maximal_determinism": "founder_contention_not_theorem",
        },
        "two-lane source correction substituted",
    )

    require(
        spec["rolling_revision"]
        == {
            "grounding_direction": "warp_decreases_with_narrowness",
            "specificity_bridge": "proposed_not_geometry_derived",
            "material_scope": "natural_and_artificial_share_material_grounding",
            "energy_inference_exhaust": "distinct_roles_no_identity",
            "physical_bridge": "electromagnetism_energy_unreconciled_future_test",
            "imaginary_examples": "examples_outside_formalized_models_not_apex_policy",
            "cone_optimality": "founder_hypothesis_significance_unproved",
            "lane_status": "concluded_sources_assistant_closing_drafts_not_blanket_approval",
        },
        "rolling source correction substituted",
    )

    require(
        spec["reconciled_composition"]
        == {
            "policies": "representatives_or_all_occurrence_optional",
            "falsifiers": "full_sets_retained_weak_height_not_exact_incomparability",
            "feasibility": "merged_sites_and_joint_allowed_height_intersections",
            "transport": "height_preserving_cylinder_profile_historical_homothety_separate",
            "population": "same_records_positive_score_bridge_zero_preserving_readout",
            "time": "optional_profile_logistic_law_observer_zero_allowed",
            "residual": "positive_aggregate_in_nonflush_family_not_local_separation",
            "authority": "parent_adjudications_not_author_axioms",
        },
        "reconciled composition substituted",
    )

    require(
        spec["l3_revision"]
        == {
            "cylinder": "label_withdrawn_shape_retained_as_applied_bolt_on",
            "endpoints": "shared_apex_bottom_pin_withdrawn_s9_class_retains_rim",
            "congruence": "same_registered_apex_height_flush_limit",
            "net_readout": "provisional_assent_no_universal_denominator",
            "opportunity": "feasible_paths_distinct_from_net_direction",
            "maintenance": "avoided_loss_not_extra_actual_shrinkage",
            "activation": "no_double_counting",
            "interior_scope": "theoretical_reference_no_required_state_or_L3_law_C_F443",
            "center": "comprehensive_joint_relationships_not_signed_cancellation",
            "objectives": ["author_effort", "argument_salience", "reader_clarity"],
            "shared_map": "finite_common_approximation_empty_regions_retained",
            "normalization": "shape_correction_distinct_from_semantic_measure",
            "comparison": "relative_order_proposed_metric_deliberately_deferred",
            "confidence": "possible_auxiliary_not_certificate",
        },
        "L3 source correction substituted",
    )
    require(
        spec["connected_reconciliation"]
        == {
            "axes": "concrete_abstract_x_instrumental_terminal_qq_tabled",
            "activation": "per_capita_distinct_from_total_input_no_universal_law",
            "c3": "conditional_auxiliary_not_sign_reversed",
            "bottom_pin": "withdrawn_s9_rim_remains_premise_of_that_class",
            "cylinder": "bolt_on_label_withdrawn_study_did_not_crown_a_winner",
            "pyramid": "height_volume_matched_envelope_and_shell_unselected",
            "centroids": "candidate_family_not_a_failure_law",
            "significance": "higher_departure_more_significant_formula_unselected",
            "timescale": "lower_update_frequency_hypothesis",
            "study": "limited_signal_with_defects_not_empirical_acceptance",
        },
        "connected reconciliation substituted",
    )
    require(
        spec["six_lane_frontier"]
        == {
            "map": "primary_object_readouts_are_consequences",
            "height": "inverse_falsifiability_formulas_unchanged",
            "unbuilt": "base_plane_placement_and_surface_derivation",
            "testing": "instrument_limits_codification_not_axiom_no_ascent_classifier",
            "last_mile": "no_position_to_cost_law_ceiling_not_promoted",
            "l3": "objectives_distinguished_no_universal_quarter_floor_no_gate_law",
            "cone": "local_45_degree_primitive_outline_variation_historical",
            "nisan": "candidate_bridge_correspondence_open_no_certificate",
            "capacity": "open_no_redefinition_cumulative_v_withdrawn",
        },
        "six-lane frontier substituted",
    )
    require(
        spec["geometry_20260930"]
        == {
            "ideal": "local_45_degree_right_cone_primitive_allowance_unbuilt",
            "height": "statement_property_inverse_falsifiability_apex_inapplicable",
            "floor": "atomic_context_light_descriptive_is_not_a_placement_scale",
            "comparison_frame": "deferred_future_applied_value_not_a_current_instrument",
            "corners": "adjacent_joint_context_not_a_hardcoded_bulge",
            "residual": "idiosyncrasy_author_choice_no_imposed_objective",
            "anchored_envelope": "same_apex_min_volume_right_cone_angle_free",
            "free_envelope": "proposal_apex_not_below_not_a_higher_ought_proof",
            "cylinder": "label_withdrawn_bolt_on_radius_max_axial_distance",
            "mapping": "deterministic_replicable_edges_mechanism_unbuilt",
            "population": "L2_per_capita_V_equals_L2_times_L3_residual_distinct",
        },
        "September 30 geometry substituted",
    )
    require(
        spec["axiom_scaffold_20261001"]
        == {
            "scaffold": "contradictory_essay_stays_observed_and_does_not_revise_A",
            "package": "compatible_package_is_not_the_observed_scaffold",
            "distance": "contradiction_supplies_no_numerical_radial_formula",
            "guess": "machine_method_open_corpus_fit_not_adopted",
            "geometry": "noninterior_placement_is_declared_instruments_unbuilt",
        },
        "October 1 scaffold policy substituted",
    )
    require(
        spec["primitive_axes_corpus_20261001"]
        == {
            "apex": "operative_axiom_ruled",
            "vertical": "material_constitutive_relabels_inverse_falsifiability",
            "scope": "local_global_inside_operative_universe",
            "role": "input_output_process_not_boundary",
            "labels": "expression_content_instance",
            "time": "medium_stated_horizon_moves_falsifiers_clock_does_not",
            "difficulty": "open_no_combined_scalar",
            "sampling": "corpus_samples_fixed_surface_does_not_fit_or_fill",
            "conclusions": "full_height_not_forced_constitutive",
            "capture": "separate_expression_spans_and_content_no_shared_coordinate",
            "blinding": "proposed_safeguard_not_a_ruling",
            "exhaustiveness": "conjecture_failure_signal_not_a_proof",
            "instruments": "unbuilt_no_mapper_no_metric",
        },
        "primitive axes and corpus sampling substituted",
    )


def evidence_files(root: Path) -> dict[str, bytes]:
    index = read_json(root / "EVIDENCE.json")
    require(
        digest(root / index["archive"]) == index["sha256"], "historical evidence archive changed"
    )
    with tarfile.open(root / index["archive"]) as archive:
        members = archive.getmembers()
        require(len({m.name for m in members}) == len(members), "duplicate historical member")
        require(
            {m.name for m in members} == set(index["members"]), "historical membership mismatch"
        )
        result = {}
        for member in members:
            require(
                member.isfile()
                and not Path(member.name).is_absolute()
                and ".." not in Path(member.name).parts,
                "unsafe historical member",
            )
            stream = archive.extractfile(member)
            require(stream is not None, "missing historical payload")
            assert stream is not None
            data = stream.read()
            require(
                hashlib.sha256(data).hexdigest() == index["members"][member.name],
                "historical member changed",
            )
            result[member.name] = data
        return result


def source_texts(root: Path) -> dict[str, str]:
    index = read_json(root / "sources/INDEX.json")
    historical = evidence_files(root)
    result = {}
    for source in index["sources"]:
        if "path" in source:
            path = root / source["path"]
            data = path.read_bytes()
        elif "archive_member" in source:
            data = historical[source["archive_member"]]
        else:
            continue
        require(
            hashlib.sha256(data).hexdigest() == source["sha256"],
            "source hash mismatch: " + source["id"],
        )
        if not source.get("path", "").endswith(".pdf"):
            result[source["id"]] = data.decode()
    for row in read_json(root / "sources/dialogue.json"):
        require(
            hashlib.sha256(row["content"].encode()).hexdigest() == row["sha256"],
            "dialogue content altered: " + row["id"],
        )
        require(
            not row["content"].startswith(("[ASYNC", "[Your active task")),
            "synthetic notification used as primary",
        )
        result[row["id"]] = row["content"]
    for prefix, name in [
        ("IA", "applications-source.json"),
        ("IC", "axiomatic-cone-source.json"),
        ("IC", "axiomatic-cone-followup.json"),
        ("IA", "applications-refresh.json"),
        ("IC", "axiomatic-cone-refresh.json"),
    ]:
        for row in read_json(root / "sources/two-lane" / name)["records"]:
            result[prefix + str(row["id"])] = row["content"]
    for item in read_json(root / "sources/reconciliation/new-delta-records.json"):
        prefix = "IA" if item["lane"] == "applications" else "IC"
        row = item["record"]
        result[prefix + str(row["id"])] = row["content"]
    for line in (
        (root / "sources/l2-closure/visible-session-records.jsonl").read_text().splitlines()
    ):
        row = json.loads(line)
        require(
            hashlib.sha256(row["content"].encode()).hexdigest() == row["content_sha256"],
            "L2 retained content altered",
        )
        if row["record_kind"] == "visible_dialogue":
            result["L2R" + str(row["id"])] = row["content"]
    for line in (
        (root / "sources/l3-closure/visible-session-records.jsonl").read_text().splitlines()
    ):
        row = json.loads(line)
        require(
            hashlib.sha256(row["content"].encode()).hexdigest() == row["content_sha256"],
            "L3 retained content altered",
        )
        if row["classification"] == "visible-dialogue":
            result["L3R" + str(row["id"])] = row["content"]
    for lane, prefix in [("base-axes", "BA"), ("single-essay", "SE"), ("local-axiom", "LA")]:
        for line in (
            (root / "sources/sealed-20260923" / lane / "visible-records.jsonl")
            .read_text()
            .splitlines()
        ):
            row = json.loads(line)
            require(
                hashlib.sha256(row["content"].encode()).hexdigest() == row["content_sha256"],
                "sealed source altered",
            )
            result[prefix + str(row["id"])] = row["content"]
    return result


def validate_sources(root: Path) -> dict[str, int]:
    texts = source_texts(root)
    commitments = read_json(root / "sources/commitments.json")
    require(len({x["id"] for x in commitments}) == len(commitments), "duplicate commitments")
    for item in commitments:
        text = texts[item["source"]]
        lo, hi = item["span"]
        require(
            isinstance(lo, int) and isinstance(hi, int) and 0 <= lo < hi <= len(text),
            "invalid source span",
        )
        require(
            hashlib.sha256(text[lo:hi].encode()).hexdigest() == item["quote_sha256"],
            "quotation span altered: " + item["id"],
        )
        require(
            hashlib.sha256(text.encode()).hexdigest() == item["source_sha256"],
            "stale quotation source: " + item["id"],
        )
        for name in ["SOURCE_CONTRACT.md", "REVISION_LEDGER.md"]:
            require(
                item["id"] in (root / name).read_text(), "generated source view omitted commitment"
            )
    return {
        "dialogue_rows": len(read_json(root / "sources/dialogue.json")),
        "source_commitments": len(commitments),
        "ideate_retained_rows": len(
            read_json(root / "sources/reconciliation/new-delta-records.json")
        )
        + sum(
            len(read_json(root / "sources/two-lane" / name)["records"])
            for name in [
                "applications-source.json",
                "axiomatic-cone-source.json",
                "axiomatic-cone-followup.json",
                "applications-refresh.json",
                "axiomatic-cone-refresh.json",
            ]
        ),
        "clarification_tool_records": sum(
            row.get("kind") == "human clarification-tool record"
            for row in read_json(root / "sources/INDEX.json")["sources"]
        ),
    }


def expanded_obligations(root: Path) -> list[dict[str, Any]]:
    data = read_json(root / "OBLIGATIONS.json")
    commitments = {r["id"]: r for r in read_json(root / "sources/commitments.json")}
    return [
        dict(data.get("row_defaults", {}), **(commitments.get(row["id"], {}) | row))
        for row in data["obligations"]
    ]


def validate_obligations(root: Path) -> dict[str, int]:
    obligations = expanded_obligations(root)
    ids = [x["id"] for x in obligations]
    require(len(set(ids)) == len(ids), "duplicate obligations")
    commitments = {x["id"] for x in read_json(root / "sources/commitments.json")}
    require(commitments <= set(ids), "omitted source commitment")
    require(ATOMIC <= set(ids), "omitted atomic core obligation")
    claim_rows = read_json(root / "checks/claims.json")["claims"]
    claims = {x["id"] for x in claim_rows}
    require(claims == {"P" + str(i) for i in range(1, 18)}, "missing proof claim family")
    for claim in claim_rows:
        require(bool(claim["files"]), "missing proof files")
        for name in claim["files"]:
            require((root / name).is_file(), "missing claimed proof file: " + name)
        require("## " + claim["id"] in (root / "PROOF.md").read_text(), "missing proof statement")
    for row in obligations:
        require(
            bool(row["sources"])
            and bool(row["formal_location"])
            and bool(row["disposition"])
            and bool(row["reviewer_evidence"]),
            "incomplete mapping: " + row["id"],
        )
        require(set(row["proofs"]) <= claims, "unknown proof claim: " + row["id"])
        require(set(row["sources"]) <= commitments, "unknown requirement source: " + row["id"])
        file, _, anchor = row["formal_location"].partition("#")
        require((root / file).is_file(), "missing formal location")
        if anchor:
            require("## " + anchor.upper() in (root / file).read_text(), "missing model section")
        require(
            row["status"]
            in {
                "definition",
                "conditional_theorem",
                "historical",
                "empirical_hypothesis",
                "unresolved_mathematical_hypothesis",
                "unresolved_mathematical_interface",
                "authorial_interpretation",
                "application_parameter",
                "excluded_with_reason",
                "counterexample",
                "research_scope",
            },
            "unknown obligation status",
        )
    return dict(Counter(x["status"] for x in obligations))


def validate_reviews(root: Path) -> None:
    for kind in ["source-fidelity", "mathematics"]:
        review = read_json(root / f"reviews/{kind}.json")
        require(review["status"].startswith("PASS"), "review does not pass: " + kind)
        require(review["reviewer"] != "/root", "self-certifying review")
        require(not review["unresolved_blocking_findings"], "unresolved review blocker")
        for name, sha in review["file_hashes"].items():
            require(digest(root / name) == sha, "stale review hash: " + kind + ":" + name)
        essential = {
            "reviews/edition-1.9/DISPOSITION.md",
            "sources/founder-correction-443.md",
            "reviews/correction-443/DISPOSITION.md",
            "sources/l3-closure/visible-session-records.jsonl",
            "sources/l3-closure/published-seal.md",
            "sources/l3-closure/RECONCILIATION.md",
            "sources/l3-closure/classification.json",
            "checks/reconciliation-final-readback.json",
            "checks/reconciled-parent-primary-readback.json",
            "CONJECTURE.md",
            "INCORPORATION.json",
            "proofs/height-composition.md",
            "proofs/HeightComposition.lean",
            "checks/height_cases.py",
            "checks/reference_cases.py",
            "checks/sealed_cases.py",
            "research/sealed-20260923/semantic-v1/check.py",
            "research/sealed-20260923/semantic-v2/check_confirmation.py",
            "research/sealed-20260923/semantic-source-erratum/check.py",
            "checks/check_incorporation.py",
            "sources/reconciliation/FINAL-ADJUDICATIONS.json",
            "sources/reconciliation/new-delta-records.json",
            "sources/reconciliation/snapshot-reconstruction-map.json",
            "checks/reconciliation-readback.json",
            "sources/two-lane/applications-refresh.json",
            "sources/two-lane/axiomatic-cone-refresh.json",
            "checks/rolling-readback.json",
            "proofs/surface.md",
            "proofs/applications.md",
            "checks/surface_cases.py",
            "sources/two-lane/applications-source.json",
            "sources/two-lane/axiomatic-cone-source.json",
            "sources/two-lane/axiomatic-cone-followup.json",
            "sources/two-lane/row-classification.json",
            "MANUSCRIPT.md",
            "REPORT.html",
            "manuscript.py",
            "checks/check_render_math.py",
            "proofs/general.md",
            "proofs/temporal.md",
            "proofs/axiom-allowance.md",
            "checks/general_cases.py",
            "checks/temporal_cases.py",
            "MODEL.md",
            "SOURCE_CONTRACT.md",
            "OBLIGATIONS.json",
            "PROOF.md",
            "checks/spec.json",
            "checks/claims.json",
            "proofs/Core.lean",
            "proofs/Cone.lean",
            "proofs/Semantics.lean",
            "proofs/Dynamics.lean",
            "proofs/Joined.lean",
            "proofs/joined.md",
            "EVIDENCE.json",
            "build.py",
            "proofs/coupling.md",
            "checks/model.py",
            "checks/test_model.py",
            "checks/coupling.py",
            "checks/joined.py",
            "checks/reproduce.py",
            "checks/measure_packet.py",
            "verify.py",
            "sources/INDEX.json",
            "sources/finite-milestone-ruling.json",
            "sources/dialogue.json",
            "sources/commitments.json",
        }
        essential.update(
            str(path.relative_to(root))
            for folder in ["sources/sealed-20260923", "research/sealed-20260923"]
            for path in (root / folder).rglob("*")
            if path.is_file() and "__pycache__" not in path.parts
        )
        require(essential <= set(review["file_hashes"]), "incomplete final review scope")


def validate_manifest(root: Path) -> None:
    manifest = read_json(root / "MANIFEST.json")
    files = manifest["files"]
    for name, sha in files.items():
        require(
            not Path(name).is_absolute() and ".." not in Path(name).parts, "unsafe manifest member"
        )
        require(
            (root / name).is_file() and not (root / name).is_symlink(), "missing regular member"
        )
        require(digest(root / name) == sha, "manifest hash mismatch: " + name)
    excluded = {"MANIFEST.json", "source.tar.gz", "checks/delivery.json"}
    actual = {
        str(p.relative_to(root))
        for p in root.rglob("*")
        if p.is_file() and "__pycache__" not in p.parts and ".ruff_cache" not in p.parts
    }
    require(actual - excluded == set(files), "manifest membership mismatch")
    require(
        set(REQUIRED) - {"MANIFEST.json"} <= set(files), "required artifact omitted from manifest"
    )


def mutation_checks(root: Path) -> dict[str, str]:
    spec = read_json(root / "checks/spec.json")
    mutations: list[tuple[str, dict[str, Any]]] = []
    x = copy.deepcopy(spec)
    del x["core"]["L1"]
    mutations.append(("remove_L1", x))
    x = copy.deepcopy(spec)
    x["core"]["L2"]["role"] = "gap"
    mutations.append(("replace_L2_by_gap", x))
    x = copy.deepcopy(spec)
    x["core"]["V"]["unavailable"] = ["measured_zero_with_cause"]
    mutations.append(("collapse_undefined_into_zero", x))
    x = copy.deepcopy(spec)
    x["auxiliary"]["membership"] = "entailment"
    mutations.append(("replace_nonrejection_by_entailment", x))
    for field, value in [
        ("role", "adoption"),
        ("operative_domain", "0 <= L2 <= 1"),
        ("compatibility", "optional_mean_only"),
        ("zero", "missing_or_inoperative"),
    ]:
        x = copy.deepcopy(spec)
        x["core"]["L2"][field] = value
        mutations.append(("restore_stale_L2_" + field, x))
    for name, section, field, value in [
        ("restore_unidentified_T3", "core", "T3_identity", "unresolved"),
        ("restore_persistent_L3_zero_ban", "core", "zero_policy", "no_nontrivial_zero_interval"),
        ("require_all_zeros_isolated", "core", "zero_policy", "every_zero_is_isolated"),
        ("substitute_window_mean_for_L3", "core", "observation_timescale", "window_average"),
        ("confuse_ideal_with_cone", "auxiliary", "ideal", "fixed_cone"),
        (
            "restore_scaffold_as_perfect_representation",
            "auxiliary",
            "ideal_representation",
            "enveloping_scaffolding_obelisk",
        ),
    ]:
        x = copy.deepcopy(spec)
        target = x["core"]["L3"] if section == "core" else x["auxiliary"]
        target[field] = value
        mutations.append((name, x))
    for name, field, value in [
        ("replace_general_finite_by_examples", "beliefs", "bounded_examples"),
        ("replace_continuous_time_by_grid", "time", "discrete_grid"),
        ("claim_infinite_collection_completion", "infinite_collections", "proved"),
    ]:
        x = copy.deepcopy(spec)
        x["stage_scope"][field] = value
        mutations.append((name, x))
    for field in spec["rolling_revision"]:
        x = copy.deepcopy(spec)
        x["rolling_revision"][field] = "superseded_or_unratified_substitution"
        mutations.append(("substitute_rolling_" + field, x))
    for field in spec["reconciled_composition"]:
        x = copy.deepcopy(spec)
        x["reconciled_composition"][field] = "unratified_or_incompatible_substitution"
        mutations.append(("substitute_composition_" + field, x))
    for field in spec["l3_revision"]:
        x = copy.deepcopy(spec)
        x["l3_revision"][field] = "superseded_or_unratified_substitution"
        mutations.append(("L3_" + field, x))
    for field in spec["connected_reconciliation"]:
        x = copy.deepcopy(spec)
        x["connected_reconciliation"][field] = "unratified_or_incompatible_substitution"
        mutations.append(("substitute_connected_" + field, x))
    for field in spec["six_lane_frontier"]:
        x = copy.deepcopy(spec)
        x["six_lane_frontier"][field] = "unratified_or_incompatible_substitution"
        mutations.append(("substitute_frontier_" + field, x))
    for field in spec["geometry_20260930"]:
        x = copy.deepcopy(spec)
        x["geometry_20260930"][field] = "unratified_or_incompatible_substitution"
        mutations.append(("substitute_geometry_" + field, x))
    for field in spec["axiom_scaffold_20261001"]:
        x = copy.deepcopy(spec)
        x["axiom_scaffold_20261001"][field] = "unratified_or_incompatible_substitution"
        mutations.append(("substitute_axiom_scaffold_" + field, x))
    for field in spec["primitive_axes_corpus_20261001"]:
        x = copy.deepcopy(spec)
        x["primitive_axes_corpus_20261001"][field] = "unratified_or_incompatible_substitution"
        mutations.append(("substitute_primitive_axes_" + field, x))
    for field in spec["surface_revision"]:
        x = copy.deepcopy(spec)
        x["surface_revision"][field] = "superseded_or_unratified_substitution"
        mutations.append(("substitute_surface_" + field, x))
    results = {}
    for name, mutated in mutations:
        try:
            validate_spec(mutated)
        except (ValueError, KeyError) as error:
            results[name] = "rejected: " + str(error)
        else:
            raise ValueError("semantic mutation escaped: " + name)
    return results


def command(args: list[str], env: dict[str, str] | None = None) -> dict[str, Any]:
    started = time.time()
    proc = subprocess.run(args, capture_output=True, text=True, env=env, timeout=240)
    return {
        "command": args,
        "started_unix": started,
        "elapsed_seconds": time.time() - started,
        "exit": proc.returncode,
        "stdout": proc.stdout,
        "stderr": proc.stderr,
    }


def compile_proofs(root: Path) -> list[dict[str, Any]]:
    pins = read_json(root / "checks/dependencies.json")
    lean = Path(os.environ.get("OBELISK_LEAN", pins["default_lean"]))
    mathlib = Path(os.environ.get("OBELISK_MATHLIB", pins["default_mathlib"]))
    runs = [
        command([str(lean), "--version"]),
        command(["git", "-C", str(mathlib), "rev-parse", "HEAD"]),
    ]
    require(
        runs[0]["exit"] == 0
        and pins["lean_version"] in runs[0]["stdout"]
        and pins["lean_commit"] in runs[0]["stdout"],
        "compiler pin mismatch",
    )
    require(
        runs[1]["exit"] == 0 and runs[1]["stdout"].strip() == pins["mathlib_commit"],
        "mathlib pin mismatch",
    )
    require(
        digest(mathlib / "lake-manifest.json") == pins["mathlib_manifest_sha256"],
        "mathlib dependency manifest changed",
    )
    manifest = read_json(root / "proofs/lake-manifest.json")
    libs = [mathlib / ".lake/build/lib/lean"]
    for dep in manifest["packages"]:
        path = mathlib / ".lake/packages" / dep["name"]
        check = command(["git", "-C", str(path), "rev-parse", "HEAD"])
        runs.append(check)
        require(
            check["exit"] == 0 and check["stdout"].strip() == dep["rev"],
            "dependency revision mismatch: " + dep["name"],
        )
        libs.append(path / ".lake/build/lib/lean")
    with tempfile.TemporaryDirectory(prefix="obelisk-lean-") as directory:
        env = os.environ.copy()
        env["LEAN_PATH"] = os.pathsep.join([directory] + [str(x) for x in libs])
        for source in ["Core", "Cone", "Semantics", "Dynamics", "Joined", "HeightComposition"]:
            path = root / "proofs" / (source + ".lean")
            code = path.read_text()
            require(
                not re.search(
                    r"\b(sorry|admit|unsafe|native_decide)\b|^\s*axiom\s", code, flags=re.MULTILINE
                ),
                "proof escape: " + source,
            )
            require("#print axioms" in code, "missing axiom inspection: " + source)
            run = command(
                [
                    str(lean),
                    "--root=" + str(root / "proofs"),
                    "-o",
                    str(Path(directory) / (source + ".olean")),
                    str(path),
                ],
                env=env,
            )
            runs.append(run)
            require(
                run["exit"] == 0,
                "proof failed: " + source + "\n" + run["stdout"] + run["stderr"],
            )
            require("sorryAx" not in run["stdout"], "sorry axiom dependency")
            reports = re.findall(r"depends on axioms:\s*\[([^]]*)\]", run["stdout"])
            empty = re.findall(r"does not depend on any axioms", run["stdout"])
            require(bool(reports or empty), "empty axiom report: " + source)
            for report in reports:
                names = {s.strip() for s in report.replace("\n", "").split(",") if s.strip()}
                require(names <= set(pins["allowed_axioms"]), "unexpected axioms: " + str(names))
    return runs


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, help="write telemetry outside accepted source files")
    parser.add_argument("--require-whole-model", action="store_true")
    parser.add_argument(
        "--development", action="store_true", help="pre-review checks only; never PASS"
    )
    args = parser.parse_args()
    result: dict[str, Any] = {"started_unix": time.time(), "whole_model_proved": False, "runs": []}
    try:
        if not args.development:
            for name in REQUIRED:
                require((ROOT / name).is_file(), "missing required artifact: " + name)
            validate_manifest(ROOT)
            validate_reviews(ROOT)
        validate_spec(read_json(ROOT / "checks/spec.json"))
        result["source_counts"] = validate_sources(ROOT)
        result["obligation_counts"] = validate_obligations(ROOT)
        result["mutations"] = mutation_checks(ROOT)
        from manuscript import validate as validate_render

        result["render"] = validate_render(ROOT)
        pins = read_json(ROOT / "checks/dependencies.json")
        require(sys.version.split()[0] == pins["python"], "Python pin mismatch")
        env = os.environ.copy()
        env["PYTHONDONTWRITEBYTECODE"] = "1"
        for script in [
            "checks/test_model.py",
            "checks/check_render_math.py",
            "checks/coupling.py",
            "checks/joined.py",
            "checks/general_cases.py",
            "checks/temporal_cases.py",
            "checks/surface_cases.py",
            "checks/height_cases.py",
            "checks/reference_cases.py",
            "checks/sealed_cases.py",
            "checks/interfaces.py",
            "checks/frontier.py",
            "checks/geometry_20260930.py",
            "checks/axiom_scaffold_20261001.py",
            "checks/primitive_axes_corpus_20261001.py",
            "research/sealed-20260923/semantic-v1/check.py",
            "research/sealed-20260923/semantic-v2/check_confirmation.py",
            "research/sealed-20260923/semantic-source-erratum/check.py",
            "checks/check_incorporation.py",
        ]:
            run = command([sys.executable, str(ROOT / script)], env=env)
            result["runs"].append(run)
            require(run["exit"] == 0, "check failed: " + script + "\n" + run["stderr"])
        result["runs"].extend(compile_proofs(ROOT))
        require(
            not args.require_whole_model,
            "empirical validity and unique authorial specialization are not established by conditional structural proofs",
        )
        result["status"] = "DEVELOPMENT_CHECKS_ONLY" if args.development else "PASS_QUALIFIED_SCOPE"
        result["exit"] = 0
    except (ValueError, KeyError, OSError, subprocess.TimeoutExpired, tarfile.TarError) as error:
        result["status"] = "FAIL"
        result["error"] = str(error)
        result["exit"] = 1
    result["elapsed_seconds"] = time.time() - result["started_unix"]
    if args.output:
        args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))
    return int(result["exit"])


if __name__ == "__main__":
    raise SystemExit(main())
