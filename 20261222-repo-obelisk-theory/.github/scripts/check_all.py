#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
"""Offline local checks. No installs, builds of CLAIMS.jsonl, or live Context calls.

Run: python3 .github/scripts/check_all.py [--output NEW_DIRECTORY]
Exit: 0 all pass; 1 any failure; 2 unavailable coverage, without other failures.
See LOCAL_CHECKS.md for lane boundaries and existing-runtime overrides.
"""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
import hashlib
import json
import math
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[2]
HERE = ROOT / ".github/scripts"
EXTERNAL_INDEXES = ("../experiments/register/hypotheses/README.md",
                    "../experiments/register/lessons/README.md")

# tracker #62: the register-tests lane runs every test in test_claims_register.py (including #57's
# statement-snapshot tests, re-pinned under #61). These named outcomes are the pre-existing ones at
# 55b12ea; each is accepted only with its exact exception text, anything else fails the lane.
REGISTER_TESTS = dict(
    # tracker #211 (P3): none. test_committed_register_is_current passes now that a rebuild reproduces the register,
    # and test_every_claim_map_id_has_a_row_or_a_reason has passed since the claim-map rows were added; either one
    # failing again fails the lane (records/runs/20261113-register-sync/RESULTS.md).
    known_failures={},
    # Accepted only while ../experiments/register is absent, and only as FileNotFoundError for that path.
    external_tree="../experiments/register",
    # The exact reason the fixture skips with when that tree is absent; a skip with any other
    # reason stays unexpected, so the exemption cannot silently absorb a different failure.
    external_skip_text="canonicle-era sibling layout absent: ../experiments/register is not part of this repository",
    known_external_errors=["test_claims_register.FixtureTests." + name for name in (
        "test_build_is_deterministic", "test_changed_carrier_makes_register_stale",
        "test_changed_claim_gets_new_id_and_old_id_retires", "test_claim_map_id_without_binding_fails",
        "test_cp_proof_status_span_uses_w015_only_for_both_sentences",
        "test_cp_span_carrier_drift_and_duplicate_match_fail_closed", "test_fixture_copy_passes",
        "test_invalid_cp_span_bindings_fail_closed", "test_line_only_ref_to_split_cp_block_is_rejected",
        "test_missing_header_field_fails", "test_quote_must_be_verbatim", "test_record_header_index_links_and_reuse",
        "test_section_without_approval_binding_fails", "test_session_ruling_on_unknown_id_fails",
        "test_session_rulings_approve_reject_revise", "test_unknown_explicit_rules_approval_is_rejected",
        "test_unmatched_cp_span_fails_without_rewriting_register")],
    # The #57 statement-snapshot classes must each run at least one test (any non-pass is already unexpected).
    required_classes=["test_claims_register.StatementCheckRepositoryTests",
                      "test_claims_register.StatementCheckFixtureTests",
                      # tracker #219, review-219-GR finding 8: the declared-rewording class must run.
                      "test_claims_register.DeclaredRewordingTests",
                      # tracker #219, review-219-GR2 finding 4: the rule on new approved rows must run.
                      "test_claims_register.NewApprovedRowTests",
                      # tracker #219 after review-219-GR3 (points D and F) and tracker #224 (claims that leave).
                      "test_claims_register.OpenMergeTests",
                      "test_claims_register.FailClosedTests",
                      "test_claims_register.DeclaredRetirementTests",
                      # tracker #219, review-219-GR4: the made-up rejection, the edited approval, the base without a
                      # ref named main, the HTML comment and the retirement note.
                      "test_claims_register.GR4Tests"],
    # tracker #214: the register tests required by name, so renaming or deleting one fails the lane rather than
    # shrinking it (#62 review F1). The pin tests they replace (the pinned snapshot, the pinned register hash) are
    # gone with the pins; these check what is true of the register itself.
    required_tests=["test_claims_register.StatementCheckRepositoryTests."
                    "test_current_repository_differs_from_its_rebuild_only_by_refused_lines",
                    "test_claims_register.StatementCheckRepositoryTests.test_statement_check_never_changes_the_committed_register",
                    "test_claims_register.StatementCheckFixtureTests.test_fixture_copy_matches_the_repository",
                    # tracker #68: the builder guard and the citation check.
                    "test_claims_register.StatementCheckRepositoryTests.test_scratch_rebuild_refuses_the_noted_lines",
                    "test_claims_register.StatementCheckRepositoryTests.test_build_refuses_and_writes_nothing",
                    "test_claims_register.StatementCheckRepositoryTests.test_repository_citations_resolve",
                    "test_claims_register.StatementCheckFixtureTests.test_forged_citations_fail",
                    # tracker #68 review M1, L1: the reviewer's planted cases.
                    "test_claims_register.StatementCheckFixtureTests.test_reviewers_forged_builder_field_keys_fail",
                    "test_claims_register.StatementCheckFixtureTests.test_reviewers_planted_notes_are_refused",
                    # tracker #211 (P3): the rebuild reproduces the register, and the approved words bind again.
                    "test_claims_register.StatementCheckRepositoryTests.test_build_reproduces_the_register_byte_for_byte",
                    "test_claims_register.StatementCheckRepositoryTests.test_plain_check_passes_and_never_writes",
                    "test_claims_register.StatementCheckRepositoryTests."
                    "test_approved_words_bind_again_and_tagged_sentences_are_registered",
                    # tracker #214: positions move without a hand step; bindings quote words and still must resolve.
                    "test_claims_register.StatementCheckRepositoryTests.test_lines_added_above_change_only_positions",
                    "test_claims_register.StatementCheckRepositoryTests.test_the_stop_holds_when_lines_were_added_above",
                    "test_claims_register.StatementCheckRepositoryTests.test_a_binding_whose_words_are_gone_fails",
                    "test_claims_register.StatementCheckRepositoryTests.test_no_binding_names_a_line",
                    "test_claims_register.StatementCheckRepositoryTests.test_an_untracked_record_draft_is_not_read",
                    # tracker #214, simulation run 1: the tests' scratch copies take only the tracked records.
                    "test_claims_register.StatementCheckRepositoryTests."
                    "test_scratch_copies_hold_only_the_tracked_records",
                    # tracker #214, review of the pin removal: finding 1 (the register's history rules), finding 2
                    # (refused entries by their words; a new one fails until a person settles it), finding 3 (a quote
                    # binds only the block it starts).
                    "test_claims_register.StatementCheckFixtureTests.test_forged_retired_row_fails_the_history_rules",
                    "test_claims_register.StatementCheckFixtureTests.test_id_swap_fails_the_history_rules",
                    "test_claims_register.StatementCheckFixtureTests.test_id_rename_fails_the_history_rules",
                    "test_claims_register.StatementCheckFixtureTests.test_retired_row_deleted_fails_the_history_rules",
                    "test_claims_register.StatementCheckFixtureTests."
                    "test_forged_retired_row_appended_fails_the_history_rules",
                    "test_claims_register.StatementCheckFixtureTests."
                    "test_retired_and_live_ids_swapped_fail_the_history_rules",
                    "test_claims_register.StatementCheckRepositoryTests."
                    "test_make_pins_twice_never_retires_an_uncommitted_row",
                    # tracker #214, the recheck of the review fixes (R2-1 to R2-3, R2-5, R2-6): a retired row stays
                    # retired and keeps its fields, hand fields are only added to, rows minted or retired on a branch
                    # are held against HEAD, a committed forged retired row fails, the refused-entry remedy by carrier.
                    "test_claims_register.StatementCheckRepositoryTests."
                    "test_history_rules_allow_revisions_and_keep_retired_rows_retired",
                    "test_claims_register.StatementCheckRepositoryTests.test_history_rules_keep_hand_fields",
                    "test_claims_register.StatementCheckRepositoryTests."
                    "test_history_rules_hold_rows_minted_or_retired_since_the_base",
                    "test_claims_register.StatementCheckRepositoryTests."
                    "test_refused_entry_remedy_names_cp_span_approvals_only_for_current_position",
                    "test_claims_register.StatementCheckFixtureTests."
                    "test_a_retired_row_flipped_to_approved_fails_the_history_rules",
                    "test_claims_register.StatementCheckFixtureTests."
                    "test_every_row_retired_at_the_base_fails_when_flipped",
                    "test_claims_register.StatementCheckFixtureTests.test_a_retired_rows_provenance_note_is_kept",
                    "test_claims_register.StatementCheckFixtureTests.test_claim_map_ids_swapped_fail_the_history_rules",
                    "test_claims_register.StatementCheckFixtureTests.test_a_hand_edit_of_a_hand_revised_statement_fails",
                    "test_claims_register.StatementCheckFixtureTests."
                    "test_ids_of_two_revised_rows_swapped_never_name_make_pins",
                    "test_claims_register.StatementCheckFixtureTests."
                    "test_a_new_approval_keeps_what_a_hand_revision_replaced",
                    "test_claims_register.StatementCheckFixtureTests.test_rows_minted_and_retired_on_a_branch_are_held",
                    "test_claims_register.StatementCheckFixtureTests."
                    "test_a_committed_forged_retired_row_fails_until_removed_by_hand",
                    "test_claims_register.StatementCheckRepositoryTests."
                    "test_a_new_refused_entry_fails_until_a_person_settles_it",
                    "test_claims_register.StatementCheckRepositoryTests."
                    "test_the_refused_entries_file_is_the_rebuilds_and_names_no_line",
                    "test_claims_register.StatementCheckRepositoryTests."
                    "test_a_quote_found_inside_another_block_does_not_bind",
                    "test_claims_register.StatementCheckRepositoryTests.test_every_quote_is_the_start_of_its_block",
                    # tracker #219: the declared path for a reworded refused entry (theory/claims-bindings.json,
                    # refused_rewordings), every case of DeclaredRewordingTests, among them the review's plants A, B,
                    # B2, D2 and E (records/runs/20261113-stable-refs/review-219-GR.md), each of which must fail.
                    "test_claims_register.DeclaredRewordingTests.test_the_tree_as_committed_on_main_passes_with_its_declarations_spent",
                    "test_claims_register.DeclaredRewordingTests.test_a_declared_rewording_passes_and_make_pins_writes_its_provenance_idempotently",
                    "test_claims_register.DeclaredRewordingTests.test_the_same_rewording_undeclared_fails",
                    "test_claims_register.DeclaredRewordingTests.test_a_from_text_not_known_at_the_base_fails",
                    "test_claims_register.DeclaredRewordingTests.test_the_old_entry_still_present_fails",
                    "test_claims_register.DeclaredRewordingTests.test_a_missing_approval_key_fails",
                    "test_claims_register.DeclaredRewordingTests.test_an_approval_that_does_not_cite_the_change_record_fails",
                    "test_claims_register.DeclaredRewordingTests.test_a_missing_change_record_fails",
                    "test_claims_register.DeclaredRewordingTests.test_a_new_kind_of_refusal_reason_fails",
                    "test_claims_register.DeclaredRewordingTests.test_one_old_entry_declared_twice_fails",
                    "test_claims_register.DeclaredRewordingTests.test_equal_old_and_new_words_fail",
                    "test_claims_register.DeclaredRewordingTests.test_a_brand_new_sentence_in_place_of_a_known_one_fails",
                    "test_claims_register.DeclaredRewordingTests.test_a_change_record_not_added_on_this_branch_fails",
                    "test_claims_register.DeclaredRewordingTests.test_an_approval_already_at_the_base_fails_even_with_a_new_change_record",
                    "test_claims_register.DeclaredRewordingTests.test_inserted_words_not_quoted_in_the_change_record_fail",
                    "test_claims_register.DeclaredRewordingTests.test_complete_words",
                    # tracker #219, review-219-GR2 (records/runs/20261113-stable-refs/review-219-GR2.md): its plants
                    # N1, N2, N4, N5b and N8 on the declared path, each of which must fail.
                    "test_claims_register.DeclaredRewordingTests.test_plant_n1_a_deleted_word_fails",
                    "test_claims_register.DeclaredRewordingTests.test_plant_n2_one_word_inserted_into_his_own_words_fails",
                    "test_claims_register.DeclaredRewordingTests.test_plant_n4_a_long_insertion_split_into_short_runs_fails",
                    "test_claims_register.DeclaredRewordingTests.test_plant_n5b_an_approved_change_record_amended_on_the_branch_fails",
                    "test_claims_register.DeclaredRewordingTests.test_plant_n8_words_that_occur_elsewhere_in_the_record_fail",
                    "test_claims_register.DeclaredRewordingTests.test_plant_a_words_after_a_declared_entry_fail",
                    "test_claims_register.DeclaredRewordingTests.test_plant_a_words_after_a_spent_entry_fail",
                    "test_claims_register.DeclaredRewordingTests.test_plant_b_an_unrelated_sentence_under_an_unrelated_approval_fails",
                    "test_claims_register.DeclaredRewordingTests.test_plant_b2_the_reverse_of_a_ruling_elsewhere_fails",
                    "test_claims_register.DeclaredRewordingTests.test_plant_d2_a_spent_declaration_revived_fails",
                    "test_claims_register.DeclaredRewordingTests.test_a_declaration_at_the_base_that_is_not_spent_fails",
                    "test_claims_register.DeclaredRewordingTests.test_plant_e_an_unknown_key_fails",
                    "test_claims_register.DeclaredRewordingTests.test_a_key_from_nowhere_fails",
                    "test_claims_register.DeclaredRewordingTests.test_a_declaration_with_missing_or_extra_fields_fails",
                    "test_claims_register.DeclaredRewordingTests.test_reason_kinds",
                    # tracker #219, review-219-GR2 finding 4: a row new since the base that is approved needs a new
                    # approval citing a new change record that covers its words (plant N3 must fail; a legitimate new
                    # approval and a moved line must pass).
                    "test_claims_register.NewApprovedRowTests.test_plant_n3_a_reworded_rules_line_under_its_old_approval_fails",
                    "test_claims_register.NewApprovedRowTests.test_a_reworded_approved_line_under_its_old_section_approval_fails",
                    "test_claims_register.NewApprovedRowTests.test_a_new_approval_whose_record_is_at_the_base_fails",
                    "test_claims_register.NewApprovedRowTests.test_a_new_approval_whose_record_lacks_the_words_fails",
                    "test_claims_register.NewApprovedRowTests.test_a_legitimate_new_approval_with_a_new_record_that_quotes_the_words_passes",
                    "test_claims_register.NewApprovedRowTests.test_a_moved_line_is_unaffected",
                    # tracker #219 after review-219-GR3: claims judged by content (statement, approval, and the id of
                    # a claim-map or record row), the complete statement in the record, the ledger tie, the plants
                    # P2, P3, P4, P7, P8 and P9, the open merge (finding 4) and failing closed (finding 8).
                    "test_claims_register.NewApprovedRowTests.test_a_succession_owes_the_successors_complete_statement",
                    "test_claims_register.NewApprovedRowTests.test_plant_p9_an_untracked_change_record_is_named_as_untracked",
                    "test_claims_register.NewApprovedRowTests.test_a_new_approval_not_tied_to_the_ledger_fails",
                    "test_claims_register.NewApprovedRowTests.test_the_approvals_tied_on_main_would_pass_the_ledger_rule",
                    "test_claims_register.NewApprovedRowTests.test_a_malformed_approvals_row_is_a_plain_error",
                    "test_claims_register.NewApprovedRowTests.test_plant_p3_a_record_given_an_old_approval_and_new_words_fails",
                    "test_claims_register.NewApprovedRowTests.test_plant_p4_a_claim_map_row_bound_to_approved_words_fails",
                    "test_claims_register.NewApprovedRowTests.test_plant_p2_a_fragment_cut_from_an_approved_sentence_fails",
                    "test_claims_register.NewApprovedRowTests.test_plant_p8_refused_words_entering_an_approved_row_must_be_quoted",
                    "test_claims_register.NewApprovedRowTests.test_plant_p7_one_sentence_changed_names_its_neighbours_honestly",
                    "test_claims_register.NewApprovedRowTests.test_the_rule_judges_claims_not_ids",
                    "test_claims_register.OpenMergeTests.test_main_merged_into_an_older_branch_is_not_judged_as_the_branch",
                    "test_claims_register.FailClosedTests.test_no_git_stops_check_build_and_statements",
                    # tracker #224 part A: claims approved at the base that leave (plants P1 to P8 of its brief).
                    "test_claims_register.DeclaredRetirementTests.test_plant_p1_a_deleted_approved_rules_paragraph_fails",
                    "test_claims_register.DeclaredRetirementTests.test_plant_p2_a_change_record_already_at_the_base_fails",
                    "test_claims_register.DeclaredRetirementTests.test_plant_p3_the_kept_words_must_be_kept",
                    "test_claims_register.DeclaredRetirementTests.test_plant_p4_ruling_reason_and_duplicates",
                    "test_claims_register.DeclaredRetirementTests.test_plant_p5_an_approved_row_made_unapproved_by_the_bindings_fails",
                    "test_claims_register.DeclaredRetirementTests.test_plant_p5_a_section_approval_removed_fails",
                    "test_claims_register.DeclaredRetirementTests.test_plant_p6_a_declared_retirement_passes_idempotently_and_is_spent_on_main",
                    "test_claims_register.DeclaredRetirementTests.test_plant_p7_a_legitimate_succession_still_passes",
                    "test_claims_register.DeclaredRetirementTests.test_plant_p8_a_whole_section_moved_with_one_declaration_each",
                    "test_claims_register.DeclaredRetirementTests.test_a_claim_map_row_bound_to_a_retired_row",
                    "test_claims_register.DeclaredRetirementTests.test_a_new_reject_ruling_accounts_for_its_row",
                    "test_claims_register.DeclaredRetirementTests.test_a_retired_row_keeps_its_own_ruling_and_build_says_so",
                    "test_claims_register.DeclaredRetirementTests.test_a_succession_to_a_row_already_at_the_base_fails",
                    "test_claims_register.GR4Tests.test_plant_d4_a_made_up_reject_ruling_fails",
                    "test_claims_register.GR4Tests.test_a_licensed_reject_ruling_passes",
                    "test_claims_register.GR4Tests.test_plant_b5c_an_approval_row_at_the_base_is_never_edited",
                    "test_claims_register.GR4Tests.test_changed_approval_rows_ignores_order_and_spacing",
                    "test_claims_register.GR4Tests.test_plant_e6_no_ref_named_main_never_falls_back_to_the_last_commit",
                    "test_claims_register.GR4Tests.test_plant_c1_a_statement_only_in_an_html_comment_licenses_nothing",
                    "test_claims_register.GR4Tests.test_the_retirement_note_says_what_was_checked",
                    "test_claims_register.GR4Tests.test_the_ledger_tie_takes_whole_sentences_or_lines_of_one_quote",
                    "test_claims_register.GR4Tests.test_w103_w104_w105_meet_the_ledger_tie_as_they_stand"],
)
# tracker #214 (agent-written; ratchet for the head session b7231f99, 2026-11-13). The register lane holds no pin. Until
# #214 it pinned the register file's sha256, the statement check's difference count and fingerprint, and both map
# hashes (REGISTER_SNAPSHOT, re-pinned by hand after every approved edit from tracker #63 to #211; the history is in git).
# Now: plain `check` must pass (the register is its own rebuild; when it is stale, `make pins` rebuilds it, and the
# failure says so); `check --citations` must pass; `check --statements` passes on exit 0, and on exit 1 only when every
# difference is a refused line, which is reported as a known state with the count (each refused line is listed with
# its reasons in the log, for a person to settle; tracker #68). Any other difference fails. After review (findings 1
# and 2, records/runs/20261113-stable-refs/review.md): plain `check` also fails when the register breaks its history
# rules against the merge-base with main, and the known state holds only while every refused entry is in
# theory/CLAIMS-refused.jsonl as it is at that base (a new one fails both `check` and the statements lane). After the
# recheck (R2-1 to R2-3): the rules hold against HEAD's register (and MERGE_HEAD's during a merge) as well, a retired row
# stays retired and keeps its fields, hand fields are only added to, and plain `check` fails, without naming
# `make pins`, when the rebuild would break them.
# tracker #220: the State Law formula check's tests, run like the register's (REGISTER_SUITE) so that each test named
# here must run and pass; renaming or deleting one fails the lane. No known failures and no external tree are accepted.
STATE_LAW_TESTS = dict(
    known_failures={},
    known_external_errors=[],
    required_classes=["test_check_state_law.RepositoryTests", "test_check_state_law.PlantedTests",
                      "test_check_state_law.SyntheticTests"],
    required_tests=["test_check_state_law." + name for name in (
        "RepositoryTests.test_current_tree_passes",
        "RepositoryTests.test_approved_text_yields_every_formula",
        "PlantedTests.test_planted_sum_in_theory_fails",
        "PlantedTests.test_planted_change_of_the_l3_formula_in_rules_fails",
        "PlantedTests.test_latex_respelling_of_the_same_formula_passes",
        "PlantedTests.test_carrier_with_no_formula_passes",
        "PlantedTests.test_theory_must_state_the_v_formula",
        "PlantedTests.test_planted_formula_in_a_quotation_or_archived_passage_still_fails",
        "PlantedTests.test_approved_text_without_a_formula_fails",
        "SyntheticTests.test_agreeing_documents_pass",
        "SyntheticTests.test_failure_names_file_formula_both_sides_and_remedy")],
)
REGISTER_STALE_LINE = "theory/CLAIMS.jsonl is stale: run `make pins` (python3 .github/scripts/claims_register.py build)"
# tracker #214, review findings 1 and 2: the refused-entries file is generated with the register; plain `check` also
# fails on a row that breaks the register's history rules, and both `check` and `check --statements` fail on a refused
# entry that is not in the known set at the base. The statements lane is a known state only when its summary says 0.
REFUSED_STALE_LINE = ("theory/CLAIMS-refused.jsonl is stale: run `make pins` "
                      "(python3 .github/scripts/claims_register.py build)")
HISTORY_PREFIX = "REGISTER HISTORY:"
NEW_REFUSED_PREFIX = "NEW REFUSED ENTRY:"
# tracker #219: an invalid declaration in refused_rewordings; plain `check` and `check --statements` both fail on it.
REWORDING_PREFIX = "REWORDING DECLARATION REFUSED:"
REWORDING_REASON = ("REWORDING DECLARATION REFUSED: a declaration in refused_rewordings (theory/claims-bindings.json) "
                    "fails a condition (see log, which names the declaration and each condition, (a) to (j)); "
                    "`make pins` writes nothing until it is corrected or removed")
NEW_REFUSED_COUNT = "refused entries not known at the base: "
NEW_REFUSED_REASON = ("a refused entry not in the known set at the base (see log, which names its remedy): tag the "
                      "sentence with the W- key of its approval, or, for a CURRENT-POSITION span, bind it in "
                      "cp_span_approvals in theory/claims-bindings.json; `make pins` does not settle it")
GUARDS_TIMEOUT = 600
# tracker #224 (2026-11-14): the known state is read from the statement check's own count, never pinned here. It went
# from 19 refused entries to 6 when TC-046 moved RULES.md's section E and its dated notes (A10, D9, D10, T27 to T32, the
# E3 notes, E5's locus note) word for word to theory/history/: those 13 lines are history and in no carrier, so no
# rebuild refuses them. The 6 left are CURRENT-POSITION lines, each for a person to settle.
REGISTER_REFUSED_REASON = ("{count} refused entries listed in the log: carrier lines (and claim-map rows bound to them) "
                           "the builder will not register, each with its reason (tracker #68); a person settles each. "
                           "No other difference")
# tracker #62: the research render tests may use an already-installed node_modules outside this checkout,
# through #41's resolve hook (archive/records/runs/20261027-checker-scope/RESULTS.md). Nothing is copied or installed.
NODE_MODULES_VARIABLE = "OBELISK_NODE_MODULES"
NODE_MODULES_HOOK = ROOT / "archive/records/runs/20261027-checker-scope/resolve_external_modules.mjs"
NODE_SKIP = ("SKIP: node tests (set OBELISK_NODE_MODULES="
             " to a folder holding markdown-it, katex and github-slugger,"
             " or run `npm ci --prefix .github/scripts`)")

# Real installed metadata and source, not a fabricated version or PYTHONPATH shim.
PACKAGE_PROBE = r'''
import hashlib, importlib.metadata as m, importlib.util, pathlib, sys
print(sys.version)
missing = []
if sys.version_info < (3, 12): missing.append('Python >=3.12 required')
try: print('obelisk', m.version('obelisk'))
except m.PackageNotFoundError: missing.append('Obelisk is not installed in this interpreter')
if missing:
    print('; '.join(missing)); sys.exit(2)
spec = importlib.util.find_spec('obelisk')
if spec is None: print('Obelisk module unavailable'); sys.exit(2)
installed = pathlib.Path(spec.origin).parent
source = pathlib.Path(sys.argv[1])
for p in source.rglob('*.py'):
    target = installed / p.relative_to(source)
    if not target.is_file() or hashlib.sha256(p.read_bytes()).digest() != hashlib.sha256(target.read_bytes()).digest():
        print('Installed source differs from checkout:', p.relative_to(source)); sys.exit(2)
import obelisk
print('Installed Python source matches checkout:', installed)
'''
SDK_PROBE = r'''
import importlib.util, sys
missing = []
for name in ('context.dev', 'httpx'):
    try: found = importlib.util.find_spec(name)
    except ModuleNotFoundError: found = None
    if found is None: missing.append(name)
print('Missing SDK dependencies:', missing)
sys.exit(2 if missing else 0)
'''
WORLDS_PROBE = r'''
import importlib.metadata as m, importlib.util, re, sys
for name, low, high in [('numpy', (2, 0), (3, 0)), ('scipy', (1, 14), (2, 0))]:
    if importlib.util.find_spec(name) is None:
        print('Missing [worlds] dependency:', name); sys.exit(2)
    version = m.version(name)
    parts = tuple(int(x) for x in re.match(r'^(\d+)\.(\d+)', version).groups())
    if not low <= parts < high:
        print('Unsupported [worlds] dependency:', name, version); sys.exit(2)
    print(name, version)
import numpy, scipy
'''
TEST_SUITE = r'''
import pathlib, sys, unittest
folder, *patterns = sys.argv[1:]
suite = unittest.TestSuite()
for pattern in patterns:
    selected = unittest.defaultTestLoader.discover(folder, pattern=pattern)
    if not selected.countTestCases():
        raise RuntimeError('No tests matched: ' + pattern)
    suite.addTests(selected)
result = unittest.TextTestRunner(verbosity=2).run(suite)
sys.exit(0 if result.wasSuccessful() and result.testsRun and not result.skipped else 1)
'''
CONTEXT_SUITE = r'''
import os, pathlib, sys
# The existing tests inject fake keys and MockTransport. Fail closed if they regress.
protected = pathlib.Path(sys.argv[1]).resolve()
def offline(event, args):
    if event in ('socket.connect', 'socket.getaddrinfo', 'socket.sendto', 'urllib.Request'):
        raise RuntimeError('Live network forbidden in Context offline lane')
    if event == 'open' and isinstance(args[0], (str, bytes, os.PathLike)):
        path = pathlib.Path(os.fsdecode(args[0])).resolve()
        if path.parent == protected and path.name.startswith('.env'):
            raise RuntimeError('Real Context credential files forbidden in offline lane')
sys.addaudithook(offline)
del sys.argv[1]
'''+TEST_SUITE
REGISTER_SUITE = r'''
import json, pathlib, sys, unittest
folder, pattern, config = sys.argv[1], sys.argv[2], json.loads(sys.argv[3])
suite = unittest.defaultTestLoader.discover(folder, pattern=pattern)
outcomes = {}
class Result(unittest.TextTestResult):
    def addSuccess(self, test):
        super().addSuccess(test); outcomes[test.id()] = ('pass', None)
    def addFailure(self, test, err):
        super().addFailure(test, err); outcomes[test.id()] = ('failure', f'{err[0].__name__}: {err[1]}')
    def addError(self, test, err):
        super().addError(test, err); outcomes[test.id()] = ('error', f'{err[0].__name__}: {err[1]}')
    def addSkip(self, test, reason):
        super().addSkip(test, reason); outcomes[test.id()] = ('skip', reason)
    def addExpectedFailure(self, test, err):
        super().addExpectedFailure(test, err); outcomes[test.id()] = ('expected-failure', None)
    def addUnexpectedSuccess(self, test):
        super().addUnexpectedSuccess(test); outcomes[test.id()] = ('unexpected-success', None)
    def addSubTest(self, test, subtest, err):
        # A failing subtest suppresses its parent's addSuccess; record it under its own id (never a known name).
        super().addSubTest(test, subtest, err)
        if err is not None:
            kind = 'failure' if issubclass(err[0], test.failureException) else 'error'
            outcomes[subtest.id()] = (kind, f'{err[0].__name__}: {err[1]}')
result = unittest.TextTestRunner(verbosity=2, resultclass=Result).run(suite)
counted = sum(1 for kind, _ in outcomes.values() if kind in ('failure', 'error'))
if counted != len(result.failures) + len(result.errors):
    print('UNEXPECTED: failures and errors not all attributed:', counted, len(result.failures), len(result.errors))
    sys.exit(1)
tree = (pathlib.Path(folder).resolve().parents[1] / config.get('external_tree', ''))
tree_absent = not tree.exists()
external_text = 'FileNotFoundError: ' + str(FileNotFoundError(2, 'No such file or directory', str(tree)))
known, external, unexpected, recovered = [], [], [], []
for name, (kind, text) in sorted(outcomes.items()):
    if kind == 'pass':
        if name in config['known_failures'] or name in config['known_external_errors']:
            recovered.append(name)
    elif kind == 'failure' and config['known_failures'].get(name) == text:
        known.append(name)
    elif kind == 'error' and tree_absent and name in config['known_external_errors'] and text == external_text:
        external.append(name)
    elif (kind == 'skip' and tree_absent and name in config['known_external_errors']
          and text == config.get('external_skip_text')):
        # The fixture skips when a sibling tree it needs is absent. Accepted only under the same
        # conditions as the error form: the same declared names, the same absent tree, and the
        # exact declared reason. A skip for any other cause stays unexpected.
        external.append(name)
    else:
        unexpected.append((name, kind, text))
for cls in config['required_classes']:
    ran = [n for n in outcomes if n.rsplit('.', 1)[0] == cls]
    if not ran:
        unexpected.append((cls, 'missing', 'required class ran no tests'))
for name in config.get('required_tests', []):  # a non-pass outcome is already unexpected above
    if name not in outcomes:
        unexpected.append((name, 'missing', 'required pin test did not run'))
missing = sorted(set(config['known_failures']) - set(outcomes)) + sorted(set(config['known_external_errors']) - set(outcomes))
passed = sum(1 for kind, _ in outcomes.values() if kind == 'pass')
print(f'register tests: {len(outcomes)} run, {passed} passed, {len(known)} known failures, '
      f'{len(external)} known external errors ({config.get("external_tree") or "no external tree"} absent: {tree_absent}), '
      f'{len(unexpected)} unexpected')
for name in recovered: print('NOTE: known failure now passes:', name)
for name in missing: print('NOTE: known failure no longer exists:', name)
for name, kind, text in unexpected: print('UNEXPECTED:', kind, name, '--', repr(text))
sys.exit(0 if passed and not unexpected else 1)
'''
DOCS_PROBE = r'''
import json, pathlib, shutil, subprocess, sys
if shutil.which('git') is None:
    print('Git is required for document enumeration'); sys.exit(2)
root = pathlib.Path(sys.argv[1]).resolve()
git_root = pathlib.Path(subprocess.check_output(['git', 'rev-parse', '--show-toplevel'], cwd=root, text=True).strip()).resolve()
scope = json.loads((root / '.github/scripts/program_scope.json').read_text())
missing = []
for prefix in scope['external']:
    path = (root / prefix).resolve()
    if not path.is_relative_to(git_root):
        missing.append(prefix + ': external document scope outside this Git worktree')
    elif not path.exists():
        missing.append(prefix + ': missing external document input')
print('\n'.join(missing) if missing else 'Full document scope is available')
sys.exit(2 if missing else 0)
'''


def status_code(statuses):
    """Failures dominate unavailable coverage; incomplete is never success. A labelled known state (tracker #63)
    is neither: it counts toward a lane's pass and is listed separately in the summary."""
    return 1 if "fail" in statuses else 2 if "unavailable" in statuses else 0


def node_test_environment(environment, dependencies, here=HERE, external=None, hook=NODE_MODULES_HOOK):
    """tracker #62: (environment, source) for the render tests, or (None, reason) when they are skipped.

    Local node_modules wins and runs with the environment unchanged, as before. Otherwise an absolute
    OBELISK_NODE_MODULES holding every dependency runs them through #41's resolve hook.
    """
    if all((here / "node_modules" / p / "package.json").is_file() for p in dependencies):
        return environment, "local node_modules"
    if not external:
        return None, NODE_SKIP
    folder = Path(external)
    absent = [p for p in dependencies if not (folder / p / "package.json").is_file()]
    if not folder.is_absolute() or absent or not hook.is_file():
        problem = ("not an absolute path" if not folder.is_absolute() else
                   f"missing {absent}" if absent else f"resolve hook missing: {hook}")
        return None, f"SKIP: node tests ({NODE_MODULES_VARIABLE}={external}: {problem})"
    return dict(environment, **{NODE_MODULES_VARIABLE: str(folder),
                                "NODE_OPTIONS": "--import " + hook.as_uri()}), f"{NODE_MODULES_VARIABLE}={folder}"


def register_statements(code, text):
    """tracker #214: (status, reason) for `check --statements`: exit 0 passes; exit 1 whose every difference is a
    refused line is the known state (counted, listed in the log); anything else fails. No pin is compared."""
    lines = text.splitlines()
    unchanged = any(l.startswith("register sha256 after: ") and l.endswith("(unchanged)") for l in lines)
    new = [l.strip()[len(NEW_REFUSED_COUNT):] for l in lines if l.strip().startswith(NEW_REFUSED_COUNT)]
    if any(l.strip().startswith(REWORDING_PREFIX) for l in lines):
        return "fail", REWORDING_REASON
    if any(l.strip().startswith(NEW_REFUSED_PREFIX) for l in lines) or (new and new[-1] != "0"):
        return "fail", NEW_REFUSED_REASON if new and new[-1].isdigit() else (
            "the refused entries could not be compared with the known set at the base (see log)")
    if code in (0, 1) and new != ["0"]:
        return "fail", "the statement check printed no count of refused entries new since the base (see log)"
    if code == 0 and unchanged:
        return "pass", "no difference"
    summary = next((l for l in lines if l.startswith("FAIL: ") and " differences (" in l), None)
    if code == 1 and unchanged and summary:
        counts = {}
        for part in summary[summary.index("(") + 1:summary.rindex(")")].split(", "):
            number, _, name = part.partition(" ")
            counts[name] = int(number) if number.isdigit() else -1
        total = summary[len("FAIL: "):].split(" ", 1)[0]
        refused = counts.get("refused", 0)
        if (total.isdigit() and int(total) == refused > 0
                and all(value == 0 for name, value in counts.items() if name != "refused")):
            return "known", "KNOWN STATE, not a pass of the statement check: " + REGISTER_REFUSED_REASON.format(
                count=refused)
    return "fail", "the register differs from its rebuild in more than refused lines (see log)"


def register_plain(code, text):
    """tracker #214: (status, reason) for plain `check`: it must pass. Stale is a failure that names the one command
    that fixes it; there is no pinned known state (missing-index closure is handled first)."""
    if code == 0:
        return "pass", "completed"
    lines = text.strip().splitlines()
    if code != 0 and any(l.strip().startswith(REWORDING_PREFIX) for l in lines):
        return "fail", REWORDING_REASON
    if code == 1 and any(l.startswith(NEW_REFUSED_PREFIX) for l in lines):
        return "fail", NEW_REFUSED_REASON
    if code == 1 and any(l.startswith(HISTORY_PREFIX) for l in lines):
        return "fail", ("theory/CLAIMS.jsonl, or the rebuild `make pins` would write, breaks the register's history "
                        "rules (an id gone, a CL- or retired statement changed, a retired row live again or changed, a "
                        "hand field changed or removed, or a row retired that was never live; see log, which names "
                        "each row): restore it from git (HEAD), then `make pins`; if the rebuild itself breaks them, "
                        "a person settles it")
    if code == 1 and (REGISTER_STALE_LINE in lines or REFUSED_STALE_LINE in lines):
        return "fail", "theory/CLAIMS.jsonl or theory/CLAIMS-refused.jsonl is stale: run `make pins`, then check again"
    return "fail", "see log"


def register_external(code, text, root=ROOT):
    """Recognize only the known external-closure diagnostic, never arbitrary errors."""
    missing = [p for p in EXTERNAL_INDEXES if not (root / p).is_file()]
    required = {p + ": missing index" for p in missing}
    allowed = required | {REGISTER_STALE_LINE}
    lines = set(text.strip().splitlines())
    return code == 1 and bool(required) and required <= lines <= allowed


class Runner:
    def __init__(self, output, timeout, environment):
        self.output, self.timeout, self.environment = output, timeout, environment
        self.rows = []
        self.skipped = []
        self.known = []

    def record(self, lane, name, status, code, reason, command=None, log=None):
        row = dict(lane=lane, check=name, status=status, exit_code=code,
                   reason=reason, command=command, log=log)
        self.rows.append(row)
        if status == "known":
            self.known.append(f"{lane}/{name}: {reason}")
        # Write as we go: an interruption must not erase completed checks.
        with (self.output / "events.jsonl").open("a", encoding="utf-8") as stream:
            stream.write(json.dumps(row) + "\n")
        print(f"{lane}/{name}: {status.upper()} exit={code} — {reason}", flush=True)
        return row

    def unavailable(self, lane, name, reason):
        return self.record(lane, name, "unavailable", None, reason + " (not executed)")

    def skip(self, lane, name, reason):
        """A check deliberately not run: unavailable (never green) and listed as skipped in the summary."""
        self.skipped.append(f"{lane}/{name}")
        return self.unavailable(lane, name, reason)

    def run(self, lane, name, command, cwd=ROOT, probe=False, register=False, env=None, classify=None, timeout=None):
        """classify(code, output) -> (status, reason) replaces the plain exit-code reading (tracker #63).
        timeout (seconds) overrides --timeout for this one command, never lowering it (tracker #214, review finding 5)."""
        command = [str(x) for x in command]
        limit = self.timeout if timeout is None else max(timeout, self.timeout)
        log = self.output / f"{lane}-{name}.log"
        header = f"cwd: {cwd}\ncommand: {json.dumps(command)}\n"
        if env is not None:
            added = {k: v for k, v in env.items() if self.environment.get(k) != v}
            header += f"environment additions: {json.dumps(added, sort_keys=True)}\n"
        log.write_text(header, encoding="utf-8")
        try:
            with log.open("a", encoding="utf-8") as stream:
                result = subprocess.run(command, cwd=cwd, env=self.environment if env is None else env, stdout=stream,
                                        stderr=subprocess.STDOUT, timeout=limit, check=False)
            code = result.returncode
            status = "pass" if code == 0 else "unavailable" if probe and code == 2 else "fail"
            reason = "completed" if code == 0 else "see log"
            output = log.read_text(encoding="utf-8")[len(header):]
            if register and register_external(code, output):
                status, reason = "unavailable", "external: missing sibling hypothesis/lesson indexes; register not rebuilt"
            elif classify is not None:
                status, reason = classify(code, output)
        except FileNotFoundError as error:
            code, status, reason = None, "unavailable", str(error)
        except subprocess.TimeoutExpired:
            code, status, reason = 124, "fail", f"timeout after {limit}s"
        except OSError as error:
            code, status, reason = 1, "fail", str(error)
        with log.open("a", encoding="utf-8") as stream:
            stream.write(f"\nstatus: {status}; exit_code: {code}; reason: {reason}\n")
        return self.record(lane, name, status, code, reason, command, log.name)

    def gated(self, lane, name, command, prerequisites, **kwargs):
        if any(row["status"] != "pass" for row in prerequisites):
            return self.unavailable(lane, name, "prerequisite not ready (see probe logs)")
        return self.run(lane, name, command, **kwargs)

    def summary(self):
        lanes = {}
        for row in self.rows:
            lanes.setdefault(row["lane"], []).append(row)
        result = {}
        for lane, rows in lanes.items():
            code = status_code([r["status"] for r in rows])
            result[lane] = dict(status={0: "pass", 1: "fail", 2: "unavailable"}[code], exit_code=code)
        code = status_code([r["status"] for r in result.values()])
        summary = dict(exit_code=code, lanes=result, checks=self.rows, skipped=self.skipped, known=self.known)
        (self.output / "summary.json").write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
        for lane, row in result.items():
            print(f"{lane}: {row['status'].upper()} exit={row['exit_code']}", flush=True)
        if self.skipped:
            print(f"SKIPPED (not run, not a pass): {', '.join(self.skipped)}", flush=True)
        for line in self.known:
            print(f"KNOWN STATE (accepted, not a pass of that check): {line}", flush=True)
        print(f"Overall exit={code}; evidence: {self.output}", flush=True)
        return code


def default_package_python(root=ROOT):
    """tracker #149: the package's own virtualenv (the one `make check` uses) when it exists, else the invoking
    interpreter. One fixed path, no search; the probe still decides whether it satisfies the lane."""
    venv = root / "package/.venv" / ("Scripts/python.exe" if os.name == "nt" else "bin/python3")
    return venv if venv.exists() else Path(sys.executable)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--output", type=Path, help="new evidence directory; never overwrite a run")
    parser.add_argument("--python", default=str(default_package_python()),
                        help="existing Python >=3.12 with this Obelisk installed (default: package/.venv's "
                             "interpreter if it exists, else the invoking interpreter)")
    context = ROOT / "tools/context/.venv" / ("Scripts/python.exe" if os.name == "nt" else "bin/python")
    parser.add_argument("--context-python", default=str(context), help="existing Context SDK interpreter")
    parser.add_argument("--node", default="node", help="existing Node >=22 executable")
    parser.add_argument("--timeout", type=float, default=180, help="maximum seconds per command")
    args = parser.parse_args(argv)
    if not math.isfinite(args.timeout) or args.timeout <= 0:
        parser.error("--timeout must be finite and positive")
    output = (args.output or ROOT / ".arkenos/runs" / datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%S%f-local-checks")).resolve()
    output.mkdir(parents=True, exist_ok=False)
    # Resolve runtime arguments before changing child working directories.
    def executable(value):
        return str(Path(value).absolute()) if Path(value).exists() else shutil.which(value) or value
    python, node, context_python = map(executable, (args.python, args.node, args.context_python))
    config = dict(root=str(ROOT), started=datetime.now(timezone.utc).isoformat(), python=python,
                  checker_python=sys.executable, context_python=context_python, node=node,
                  timeout=args.timeout, seed=None, checker_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                  scope="offline checks, no installation or Lean/browser execution")
    (output / "config.json").write_text(json.dumps(config, indent=2) + "\n", encoding="utf-8")
    with tempfile.TemporaryDirectory(prefix="obelisk-local-checks-") as temporary:
        # Do not pass credentials, PYTHONPATH, user homes, or package-manager configuration.
        env = {k: os.environ[k] for k in ("PATH", "SYSTEMROOT", "WINDIR") if k in os.environ}
        env.update(HOME=temporary, USERPROFILE=temporary, TMPDIR=temporary, TEMP=temporary, TMP=temporary,
                   PYTHONDONTWRITEBYTECODE="1", PYTHON=python, OBELISK_CHECK_PYTHON=sys.executable,
                   ELECTRON_RUN_AS_NODE="1", CI="1", GIT_CONFIG_NOSYSTEM="1")
        r = Runner(output, args.timeout, env)
        py = [sys.executable, "-I", "-B"]
        package_py = [python, "-I", "-B"]
        package = r.run("core-python", "runtime", package_py + ["-c", PACKAGE_PROBE, ROOT / "package/src/obelisk"], probe=True)
        r.gated("core-python", "tests", package_py + ["-c", TEST_SUITE, ROOT / "package/tests",
                "test_cli.py", "test_geometry.py", "test_window.py", "test_installed.py"], [package])
        worlds = r.run("worlds", "dependencies", package_py + ["-c", WORLDS_PROBE], probe=True)
        r.gated("worlds", "tests", package_py + ["-c", TEST_SUITE, ROOT / "package/tests",
                "test_drawing.py", "test_worlds.py"], [package, worlds])

        viewer = ROOT / "package/viewer"
        node_probe = r.run("viewer", "node", [node, "-e", "console.log(process.version); process.exit(Number(process.versions.node.split('.')[0]) >= 22 ? 0 : 2)"], probe=True)
        r.run("viewer", "auditor", py + ["-c", TEST_SUITE, viewer / "tests", "test_*.py"])
        r.gated("viewer", "entry", [node, "--test", "tests/entry.test.mjs"], [node_probe], cwd=viewer)
        r.gated("viewer", "reading", [node, "--test", "tests/reading.test.mjs"], [node_probe, package], cwd=viewer)
        build_inputs = ["node_modules/typescript/bin/tsc", "node_modules/vite/bin/vite.js", "node_modules/three/package.json"]
        if all((viewer / p).is_file() for p in build_inputs):
            types = r.gated("viewer", "types", [node, build_inputs[0], "--noEmit"], [node_probe], cwd=viewer)
            r.gated("viewer", "build", [node, build_inputs[1], "build", "--outDir", output / "viewer-dist"], [node_probe, types], cwd=viewer)
        else:
            r.unavailable("viewer", "build", "missing local Node dependencies; no install attempted")

        r.run("proofs-structure", "check", py + [HERE / "check_proofs.py"])
        # tracker #214, review finding 5: these 73-odd tests took 160 s on a quiet machine and 195 to 198 s at load
        # average 13 to 21 (records/runs/20261113-stable-refs/review.md), past the 180 s default, so check_all failed for
        # reasons unrelated to the work. This one command gets GUARDS_TIMEOUT (600 s); --timeout still bounds the rest.
        r.run("proofs-structure", "guards", py + ["-c", TEST_SUITE, HERE, "test_check_proofs.py", "test_package_workflow.py", "test_check_all.py"],
              timeout=GUARDS_TIMEOUT)
        # tracker #214: plain `check` and citations must pass; the statement check's refused lines are a known state.
        register_cli = py + [HERE / "claims_register.py", "check"]
        r.run("register", "statements", register_cli + ["--statements"], classify=register_statements)
        r.run("register", "citations", register_cli + ["--citations"])
        r.run("register", "check", register_cli, register=True, classify=register_plain)
        # tracker #62: the register's own tests, including the #57 statement snapshot. Never runs build.
        # tracker #219 (2026-11-14): with the new-approval rule's tests this suite takes 58 to 141 s alone and timed out
        # once at 180 s at load average 13 to 15 (records/runs/20261113-stable-refs/RESULTS.md), so it gets
        # GUARDS_TIMEOUT like the guards above; --timeout still bounds the rest.
        r.run("register-tests", "unittest", py + ["-c", REGISTER_SUITE, HERE, "test_claims_register.py",
              json.dumps(REGISTER_TESTS)], timeout=GUARDS_TIMEOUT)

        # tracker #214 (review note 7): without the pins, the approved text (CURRENT-POSITION, THEORY, RULES, APPROVALS)
        # may differ from the merge-base with main only together with a change record (theory/changes/TC-*) or a new
        # approval row. Exit 2 (git cannot say) is unavailable, never a pass.
        r.run("governance", "guards", py + ["-c", TEST_SUITE, HERE, "test_check_governance.py"])
        r.run("governance", "approved-text", py + [HERE / "check_governance.py"], probe=True)
        # tracker #220: the State Law's formulas in the companion documents must equal CURRENT-POSITION's. No pin: the
        # approved formulas are read from the approved text on every run.
        r.run("state-law", "guards", py + ["-c", REGISTER_SUITE, HERE, "test_check_state_law.py",
              json.dumps(STATE_LAW_TESTS)])
        r.run("state-law", "formulas", py + [HERE / "check_state_law.py", "--report"])

        r.run("docs", "guards", py + ["-c", TEST_SUITE, HERE, "test_check_docs.py"])
        docs_scope = r.run("docs", "scope", py + ["-c", DOCS_PROBE, ROOT], probe=True)
        r.gated("docs", "links", py + [HERE / "check_docs.py"], [docs_scope])
        # tracker #214: records/runs/INDEX.md is generated from what git tracks; out of date, `make pins` rewrites it.
        r.run("docs", "index", py + [HERE / "records_index.py", "--check"],
              classify=lambda code, text: ("pass", "completed") if code == 0 else
              ("fail", "records/runs/INDEX.md missing or out of date: run `make pins`"))
        dependencies = json.loads((HERE / "package.json").read_text(encoding="utf-8"))["dependencies"]
        node_env, node_source = node_test_environment(env, dependencies, external=os.environ.get(NODE_MODULES_VARIABLE))
        if node_env is not None:
            print(f"docs: node tests use {node_source}", flush=True)
            js_tests = sorted(HERE.glob("test_*.mjs"))
            r.gated("docs", "render-guards", [node, "--test", *js_tests], [node_probe], env=node_env)
            r.gated("docs", "render", [node, HERE / "check_research.mjs"], [node_probe, docs_scope], env=node_env)
        else:
            print(node_source, flush=True)
            r.skip("docs", "render-guards", node_source + "; no install attempted")
            r.skip("docs", "render", node_source + "; no install attempted")

        context_root = ROOT / "tools/context"
        if (context_root / "tests/test_context_tools.py").is_file():
            sdk = r.run("context-offline", "sdk", [context_python, "-I", "-B", "-c", SDK_PROBE], probe=True)
            r.gated("context-offline", "tests", [context_python, "-I", "-B", "-c", CONTEXT_SUITE,
                    context_root, context_root / "tests", "test_context_tools.py"], [sdk])
        else:
            r.unavailable("context-offline", "tests", "optional tools/context offline suite not present")
        # tracker #229: the baseline. Pages that state the current model may not state a picture a ruling has ended
        # (theory/superseded-pictures.json, records/HISTORY-CONVENTION.md); entry pages point to the current pages;
        # CURRENT.md and STATUS.md's top are not older than the newest approval. Required; no pin.
        r.run("baseline", "guards", py + ["-c", TEST_SUITE, HERE, "test_check_baseline.py"])
        r.run("baseline", "check", py + [HERE / "check_baseline.py"])
        return r.summary()


if __name__ == "__main__":
    raise SystemExit(main())
