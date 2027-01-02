"""Tests for the repository-document link checker, not the Obelisk model."""

import contextlib
import hashlib
import io
import tempfile
import types
import unittest
from pathlib import Path
from unittest.mock import patch

import check_docs
from check_docs import check_document


class DocumentLinkTests(unittest.TestCase):
    def setUp(self):
        self.directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.directory.cleanup)
        self.root = Path(self.directory.name)
        self.document = self.root / "README.md"

    def test_existing_relative_file(self):
        (self.root / "docs").mkdir()
        (self.root / "docs/README.md").write_text("# Documentation\n")
        self.document.write_text("[Documentation](docs/README.md)\n")
        self.assertEqual(check_document(self.document, self.root), [])

    def test_missing_relative_file(self):
        self.document.write_text("[Missing](missing.md)\n")
        errors = check_document(self.document, self.root)
        self.assertEqual(len(errors), 1)
        self.assertIn("missing.md", errors[0])

    def test_external_links_are_not_network_checks(self):
        self.document.write_text("[Source](https://example.org/file.md)\n")
        self.assertEqual(check_document(self.document, self.root), [])

    def test_relative_link_from_nested_document(self):
        (self.root / "docs").mkdir()
        self.document.write_text("# Root\n")
        nested = self.root / "docs/README.md"
        nested.write_text("[Root](../README.md)\n")
        self.assertEqual(check_document(nested, self.root), [])

    def test_link_cannot_escape_repository(self):
        self.document.write_text("[Outside](../outside.md)\n")
        errors = check_document(self.document, self.root)
        self.assertEqual(len(errors), 1)
        self.assertIn("outside the repository", errors[0])

    def test_fragment_does_not_hide_missing_file(self):
        self.document.write_text("[Missing](missing.md#section)\n")
        self.assertEqual(len(check_document(self.document, self.root)), 1)

    def _declared_copy(self, text):
        # tracker #149: a run-folder copy of theory text keeps theory-relative links (no sha256 pin since #214).
        (self.root / "theory/changes").mkdir(parents=True)
        (self.root / "theory/changes/TC-1.md").write_text("# TC-1\n")
        run = self.root / "records/runs/x"
        run.mkdir(parents=True)
        (run / "own.md").write_text("# Own\n")
        copy = run / "COPY.md"
        copy.write_text(text)
        scope = {"linkBases": [{"file": "records/runs/x/COPY.md", "linksRelativeTo": "theory/"}]}
        return copy, scope

    def test_declared_copy_resolves_against_its_declared_folder(self):
        copy, scope = self._declared_copy("[TC-1](changes/TC-1.md) [Own](own.md)\n")
        bases, errors = check_docs.link_bases(self.root, scope)
        self.assertEqual(errors, [])
        self.assertEqual(check_document(copy, self.root, bases[copy.resolve()]), [])
        # Undeclared, the same theory-relative link is missing.
        self.assertEqual(len(check_document(copy, self.root)), 1)

    def test_declared_copy_still_fails_when_target_missing_in_declared_folder(self):
        copy, scope = self._declared_copy("[Gone](changes/TC-2.md) [Out](../../../../outside.md)\n")
        bases, _ = check_docs.link_bases(self.root, scope)
        errors = check_document(copy, self.root, bases[copy.resolve()])
        self.assertEqual(len(errors), 2, errors)
        self.assertIn("also missing relative to theory/", errors[0])

    def test_changed_declared_file_keeps_its_folder_and_every_link_must_resolve(self):
        # tracker #214: replaces test_changed_declared_file_fails_its_pin. No pin: a link added later is checked like
        # every other, against the file's own folder and then the declared one, and fails if it resolves in neither.
        copy, scope = self._declared_copy("[TC-1](changes/TC-1.md)\n")
        (self.root / "theory/README.md").write_text("# Theory\n")
        copy.write_text("[TC-1](changes/TC-1.md) [r](README.md) [x](nothing.md)\n")
        bases, errors = check_docs.link_bases(self.root, scope)
        self.assertEqual(errors, [])
        found = check_document(copy, self.root, bases.get(copy.resolve()))
        self.assertEqual(len(found), 1, found)
        self.assertIn("nothing.md", found[0])

    def test_stale_or_outside_declarations_are_errors(self):
        self._declared_copy("# Copy\n")
        for entry in ({"file": "records/runs/x/ABSENT.md", "linksRelativeTo": "theory/"},
                      {"file": "records/runs/x/COPY.md", "linksRelativeTo": "nowhere/"},
                      {"file": "records/runs/x/COPY.md", "linksRelativeTo": "../"},
                      {"file": "../outside.md", "linksRelativeTo": "theory/"},
                      {"file": "records/runs/x/COPY.md"}):
            with self.subTest(entry=entry):
                bases, errors = check_docs.link_bases(self.root, {"linkBases": [entry]})
                self.assertEqual(bases, {})
                self.assertEqual(len(errors), 1)

    def test_declared_elision_is_skipped_in_that_file_only(self):
        text = "`[TC-1](...)` [TC-1](changes/TC-1.md) [Gone](changes/TC-2.md)\n"
        copy, scope = self._declared_copy(text)
        scope["linkBases"][0]["elided"] = ["..."]
        other = copy.with_name("OTHER.md")
        other.write_text(text)
        bases, _ = check_docs.link_bases(self.root, scope)
        elisions, errors = check_docs.link_elisions(self.root, scope)
        self.assertEqual(errors, [])
        # The listed file skips '...' only; its other missing target still fails.
        listed = check_document(copy, self.root, bases[copy.resolve()], elisions[copy.resolve()])
        self.assertEqual(len(listed), 1, listed)
        self.assertIn("TC-2.md", listed[0])
        # The same '...' in a file with no such entry still fails.
        self.assertNotIn(other.resolve(), elisions)
        unlisted = check_document(other, self.root, None, elisions.get(other.resolve(), frozenset()))
        self.assertTrue(any(e.endswith("missing local target: ...") for e in unlisted), unlisted)
        # Without the elided list, the listed file fails on '...' too.
        self.assertEqual(len(check_document(copy, self.root, bases[copy.resolve()])), 2)

    def test_elided_accepts_only_elision_marks(self):
        # Review finding 3: a real target cannot be silenced by naming it in 'elided'.
        copy, scope = self._declared_copy("`[a](...)` `[b](\u2026)` [bad](changes/TC-099.md)\n")
        for elided in ("...", [], [""], [1], ["...", None], {"...": True}, ["changes/TC-099.md"], ["..", "...."]):
            with self.subTest(elided=elided):
                entry = dict(scope["linkBases"][0], elided=elided)
                elisions, errors = check_docs.link_elisions(self.root, {"linkBases": [entry]})
                self.assertEqual(elisions, {})
                self.assertEqual(len(errors), 1)
        entry = dict(scope["linkBases"][0], elided=["...", "\u2026"])
        elisions, errors = check_docs.link_elisions(self.root, {"linkBases": [entry]})
        self.assertEqual(errors, [])
        self.assertEqual(elisions[copy.resolve()], frozenset({"...", "\u2026"}))

    def test_elided_target_must_occur_in_its_file(self):
        copy, scope = self._declared_copy("`[a](...)`\n")
        entry = dict(scope["linkBases"][0], elided=["\u2026"])
        elisions, errors = check_docs.link_elisions(self.root, {"linkBases": [entry]})
        self.assertEqual(elisions, {})
        self.assertEqual(len(errors), 1)
        self.assertIn("does not occur", errors[0])

    def test_real_scope_elisions_are_valid(self):
        root = Path(check_docs.__file__).resolve().parents[2]
        _, errors = check_docs.link_elisions(root)
        self.assertEqual(errors, [])

    def test_real_scope_declares_existing_files_only(self):
        # Every real entry names an existing file and folder (no count and no pin since tracker #214).
        root = Path(check_docs.__file__).resolve().parents[2]
        bases, errors = check_docs.link_bases(root)
        self.assertEqual(errors, [])
        self.assertEqual(len(bases), len(check_docs.SCOPE.get("linkBases", [])))

    def test_main_reads_tracked_files_only(self):
        # tracker #214: the listing asks git for the index only, never for untracked files on disk.
        listed = types.SimpleNamespace(stdout="", returncode=0)
        with patch.object(check_docs.subprocess, "run", return_value=listed) as run, \
                contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(io.StringIO()):
            check_docs.main()
        for call in run.call_args_list:
            self.assertNotIn("--others", call.args[0])

    def test_main_rejects_a_deleted_tracked_document(self):
        # Auditor A3's control: the missing file is in both the index and --deleted.
        missing = "AUDIT-SYNTHETIC-MISSING-DOCUMENT.md"
        self.assertFalse((Path(check_docs.__file__).resolve().parents[2] / missing).exists())
        listed = types.SimpleNamespace(stdout=missing + "\0", returncode=0)
        output, errors = io.StringIO(), io.StringIO()
        with patch.object(check_docs, "SCOPE", {"external": [], "included": [], "excluded": []}), \
                patch.object(check_docs.subprocess, "run", return_value=listed), \
                contextlib.redirect_stdout(output), contextlib.redirect_stderr(errors):
            result = check_docs.main()
        self.assertEqual(result, 1)
        self.assertIn("Missing tracked document:", errors.getvalue())
        self.assertIn(missing, errors.getvalue())
        self.assertNotIn("PASS:", output.getvalue())


if __name__ == "__main__":
    unittest.main()
