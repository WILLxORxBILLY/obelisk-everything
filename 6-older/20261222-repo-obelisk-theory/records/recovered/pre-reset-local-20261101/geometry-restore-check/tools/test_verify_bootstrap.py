# SPDX-License-Identifier: MIT
"""Bootstrap-only tests. No old checkout, remote, installation or local receipt is needed."""
from copy import deepcopy
from pathlib import Path
import unittest

import verify_bootstrap as bootstrap


def valid_record():
    return {
        "record_type": "initial-local-bootstrap",
        "reference_source": {"commit": bootstrap.REFERENCE_COMMIT, "role": "reference-only"},
        "status_at_creation": "provisional-local",
        "initial_imports": {"legacy_implementation": False, "legacy_theory_or_proofs": False,
                            "legacy_private_history": False},
        "authoritative_cutover_authorized_by_this_record": False,
        "old_private_history_export_authorized_by_this_record": False,
        "selected_remote": bootstrap.REMOTE,
    }


class BootstrapTests(unittest.TestCase):
    def test_valid_record(self):
        self.assertEqual(bootstrap.validate_record(valid_record()), [])

    def test_wrong_or_abbreviated_reference_is_rejected(self):
        for commit in ("main", "f76ab34", "a" * 40):
            with self.subTest(commit=commit):
                data = valid_record()
                data["reference_source"]["commit"] = commit
                self.assertTrue(bootstrap.validate_record(data))

    def test_initial_import_flags_cannot_silently_change(self):
        for key in valid_record()["initial_imports"]:
            with self.subTest(key=key):
                data = valid_record()
                data["initial_imports"][key] = True
                self.assertTrue(bootstrap.validate_record(data))

    def test_cutover_and_history_export_are_not_granted(self):
        for key in ("authoritative_cutover_authorized_by_this_record",
                    "old_private_history_export_authorized_by_this_record"):
            with self.subTest(key=key):
                data = valid_record()
                data[key] = True
                self.assertTrue(bootstrap.validate_record(data))

    def test_missing_fields_do_not_default_to_permission(self):
        data = valid_record()
        del data["initial_imports"]["legacy_private_history"]
        self.assertTrue(bootstrap.validate_record(data))
        data = valid_record()
        del data["old_private_history_export_authorized_by_this_record"]
        self.assertTrue(bootstrap.validate_record(data))

    def test_changed_remote_or_status_is_rejected(self):
        for key, value in (("selected_remote", "https://example.invalid/other.git"),
                           ("status_at_creation", "authoritative"),
                           ("record_type", "current-approved-theory")):
            with self.subTest(key=key):
                data = valid_record()
                data[key] = value
                self.assertTrue(bootstrap.validate_record(data))

    def test_bad_record_types_are_reported(self):
        for data in (None, [], {"reference_source": []}):
            with self.subTest(data=data):
                self.assertTrue(bootstrap.validate_record(data))

    def test_validation_does_not_mutate_the_record(self):
        data = valid_record()
        before = deepcopy(data)
        bootstrap.validate_record(data)
        self.assertEqual(before, data)

    def test_this_checkout_passes(self):
        result = bootstrap.verify(Path(__file__).resolve().parents[1])
        self.assertTrue(result["ok"], result["errors"])

    def test_missing_checkout_is_not_a_pass(self):
        root = Path(__file__).resolve().parents[1] / "__not_created_by_bootstrap_test__"
        self.assertFalse(bootstrap.verify(root)["ok"])


if __name__ == "__main__":
    unittest.main()
