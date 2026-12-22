"""Proof-status corrections must cite their later source, not the old adoption."""
import unittest

import claims_register as cr


class ReconciliationBindingsTests(unittest.TestCase):
    def test_explicit_e4_ruling_supersedes_inherited_interior_approval(self):
        text = cr.read(cr.RULES_PATH)
        original = next(line for line in text.splitlines()
                        if line.startswith('- **The circle-segment formula f**'))
        revised = '- **The circle-segment formula f** is proved; adoption is separate. [W-915]'
        claims = cr.rules_claims(text.replace(original, revised))
        changed = next(c for c in claims if 'adoption is separate' in c['statement'])
        self.assertEqual(changed['approval'], 'W-915')
        unchanged = next(c for c in claims if c['statement'].startswith('**ι is never a reading.**'))
        self.assertEqual(unchanged['approval'], 'INTERIOR')


if __name__ == '__main__':
    unittest.main()
