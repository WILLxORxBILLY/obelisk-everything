"""Keep verbatim source whitespace without disabling lint for ordinary text.

The exempt paths are the byte-pinned upstream copies and the verbatim founder
texts declared in .gitattributes. This test asserts that the exemption applies
to exactly those paths and not to ordinary repository text.

It previously referenced paths under oversight/, a Canonicle-era sibling tree
that is not part of this repository, and computed ROOT one directory too high
(parents[4] resolves to the user's home, which is not a git repository), so the
check errored with 'not a git repository' rather than testing anything.
"""

import subprocess
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]

# A byte-pinned upstream copy: .gitattributes sets `-whitespace` on it.
EXEMPT = "theory/proofs/upstream/ONTOLOGY.md"
# A verbatim founder text matched by the TC-008-sources glob.
EXEMPT_GLOB = "theory/changes/TC-008-sources/THEORY-9273ff30.txt"
# Ordinary repository text: no exemption.
ORDINARY = "README.md"


class PreservedSourceWhitespaceTests(unittest.TestCase):
    def check_attr(self, *paths):
        result = subprocess.run(
            ["git", "check-attr", "whitespace", "--", *paths],
            cwd=ROOT,
            check=True,
            capture_output=True,
            text=True,
        )
        return result.stdout.splitlines()

    def test_only_the_declared_paths_are_exempt(self):
        self.assertEqual(
            self.check_attr(EXEMPT, ORDINARY),
            [f"{EXEMPT}: whitespace: unset", f"{ORDINARY}: whitespace: unspecified"],
        )

    def test_verbatim_glob_is_exempt(self):
        self.assertEqual(
            self.check_attr(EXEMPT_GLOB),
            [f"{EXEMPT_GLOB}: whitespace: unset"],
        )

    def test_exempt_paths_exist(self):
        # An exemption on a path that does not exist is dead configuration: it
        # silently stops protecting the bytes it was written for.
        for path in (EXEMPT, EXEMPT_GLOB, ORDINARY):
            with self.subTest(path=path):
                self.assertTrue((ROOT / path).is_file(), f"missing: {path}")


if __name__ == "__main__":
    unittest.main()
