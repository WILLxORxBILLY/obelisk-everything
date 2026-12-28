"""Synthetic structural continuity fixtures; not semantic or empirical support."""
import copy
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
import operating_state as state
from verify_repository import verify


class OperatingStateTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.put('README.md', '# Synthetic fixture\n[Current](CURRENT.md)\n')
        self.put('AGENTS.md', '# Synthetic fixture\n[Current](CURRENT.md)\n')
        self.put('theory/current.md', '# Synthetic fixture\n')
        self.put('research/system-spec.md', '# Synthetic fixture\n')
        for path in ('research/architecture.md', 'research/programme.md'):
            self.put(path, 'Historical proposal; not current operating instructions.\n')
        self.put('.arkenos/runs/fixture/config.json', '{}')
        self.put('.arkenos/runs/fixture/results.json', '{"fixture": true}')
        self.manifest = {
            'schema_version': 1, 'as_of': '2026-11-06', 'owner': 'fixture',
            'scope': 'Synthetic structural fixture, not adopted directions.',
            'decisions': [dict(id=ident, status='confirmed_direction', summary='Synthetic direction.',
                               evidence_path='.arkenos/runs/fixture/results.json',
                               evidence_locator='Fixture only', integration_paths=['AGENTS.md'],
                               disposition='integrated') for ident in sorted(state.CRITICAL_DECISIONS)],
            'documents': [dict(path=path, standing='historical_proposal',
                               notice='Historical proposal; not current operating instructions.',
                               superseded_by='research/system-spec.md')
                          for path in ('research/architecture.md', 'research/programme.md')],
            'readiness': dict(production_ready=False, meaning='Synthetic fixture, not readiness evidence.',
                              gates=[dict(id=ident, status='unverified', requirement='Fixture requirement.',
                                          evidence_path='.arkenos/runs/fixture/config.json',
                                          next_action='Obtain independent evidence.')
                                     for ident in sorted(state.REQUIRED_GATES)])}
        self.save()

    def put(self, path, content):
        target = self.root / path
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_text(content, encoding='utf-8')
        return target

    def save(self):
        self.put(state.MANIFEST, json.dumps(self.manifest))

    def cli(self, command, optimized=False):
        return subprocess.run([sys.executable, '-B'] + (['-O'] if optimized else []) +
                              [str(ROOT / 'tools/operating_state.py'), command, '--root', str(self.root)],
                              capture_output=True, text=True)

    def reject(self, pattern):
        with self.assertRaisesRegex((ValueError, OSError), pattern):
            state.validate(self.root, self.manifest)

    def test_cli_render_check_and_determinism(self):
        self.assertEqual(self.cli('render').returncode, 0)
        actual = (self.root / 'CURRENT.md').read_bytes()
        self.assertEqual(self.cli('render').returncode, 0)
        self.assertEqual((self.root / 'CURRENT.md').read_bytes(), actual)
        self.assertEqual(self.cli('check').returncode, 0)
        content = actual.decode()
        self.assertIn('Production ready: no', content)
        self.assertIn('[research/system-spec.md](research/system-spec.md)', content)
        for decision in self.manifest['decisions']:
            self.assertIn(decision['id'], content)
        self.assertIn('not validate decision meaning', content)

    def test_stale_current_cli_fails_without_rewriting(self):
        self.assertEqual(self.cli('render').returncode, 0)
        self.put('CURRENT.md', 'stale\n')
        result = self.cli('check')
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('stale CURRENT.md', result.stderr)
        self.assertEqual((self.root / 'CURRENT.md').read_text(), 'stale\n')

    def test_entry_points_must_link_current(self):
        self.assertEqual(self.cli('render').returncode, 0)
        for entry in ('README.md', 'AGENTS.md'):
            original = (self.root / entry).read_text()
            self.put(entry, '`[Current](CURRENT.md)`\n')
            result = self.cli('check')
            self.assertNotEqual(result.returncode, 0)
            self.assertIn(entry + ' must link CURRENT.md', result.stderr)
            self.put(entry, original)
        self.assertEqual(self.cli('check').returncode, 0)

    def test_manifest_change_invalidates_current(self):
        self.assertEqual(self.cli('render').returncode, 0)
        self.manifest['decisions'][0]['summary'] = 'Updated fixture direction.'
        self.save()
        with self.assertRaisesRegex(ValueError, 'stale'):
            state.check(self.root)

    def test_missing_decision(self):
        self.manifest['decisions'].pop()
        self.reject('missing critical decision')

    def test_missing_portable_workflow_decision(self):
        self.manifest['decisions'] = [item for item in self.manifest['decisions']
                                      if item['id'] != 'direction-portable-workflow']
        self.reject('missing critical decision IDs: direction-portable-workflow')

    def test_missing_architecture_standing(self):
        self.manifest['documents'] = [item for item in self.manifest['documents']
                                      if item['path'] != 'research/architecture.md']
        self.reject(r'missing required document paths: research/architecture\.md')

    def test_missing_programme_standing(self):
        self.manifest['documents'] = [item for item in self.manifest['documents']
                                      if item['path'] != 'research/programme.md']
        self.reject(r'missing required document paths: research/programme\.md')

    def test_duplicate_ids(self):
        self.manifest['decisions'].append(copy.deepcopy(self.manifest['decisions'][0]))
        self.reject('duplicate ID')

    def test_cross_section_duplicate_id(self):
        self.manifest['readiness']['gates'][0]['id'] = self.manifest['decisions'][0]['id']
        self.reject('duplicate ID')

    def test_missing_gate(self):
        self.manifest['readiness']['gates'].pop()
        self.reject('missing required readiness gates')

    def test_wrong_notice(self):
        self.manifest['documents'][0]['notice'] = 'This notice is not present.'
        self.reject('historical notice missing')

    def test_duplicate_document(self):
        self.manifest['documents'] *= 2
        self.reject('duplicate document')

    def test_false_readiness(self):
        self.manifest['readiness']['production_ready'] = True
        self.reject('every gate verified')

    def test_verified_gate_needs_non_config_evidence(self):
        self.manifest['readiness']['gates'][0]['status'] = 'verified'
        self.reject('non-config evidence')

    def test_all_verified_with_non_config_evidence_structurally_allowed(self):
        for gate in self.manifest['readiness']['gates']:
            gate.update(status='verified', evidence_path='.arkenos/runs/fixture/results.json')
        self.manifest['readiness']['production_ready'] = True
        state.validate(self.root, self.manifest)
        # Existence checks cannot determine whether the synthetic evidence is adequate.

    def test_closed_schema_and_enums(self):
        changes = [((), 'surprise', True), ((), 'schema_version', True),
                   (('decisions', 0), 'status', 'adopted'),
                   (('decisions', 0), 'disposition', 'unknown'),
                   (('documents', 0), 'standing', 'current'),
                   (('readiness',), 'production_ready', 'yes'),
                   (('readiness', 'gates', 0), 'status', 'passed')]
        original = copy.deepcopy(self.manifest)
        for path, key, value in changes:
            with self.subTest(path=path, key=key):
                self.manifest = copy.deepcopy(original)
                target = self.manifest
                for part in path:
                    target = target[part]
                target[key] = value
                self.reject('fields|schema_version|enum|boolean')

    def test_invalid_and_missing_paths(self):
        for path in ('../README.md', '/etc/passwd', 'research/../README.md',
                     '.optimus/private.md', 'this-mac/archive.md',
                     '.arkenos/runs/*/results.json', '.arkenos/../README.md',
                     'research/missing.md', 'research/credentials.json',
                     'research/history.md#anchor', 'research//history.md'):
            with self.subTest(path=path):
                self.manifest['decisions'][0]['evidence_path'] = path
                self.reject('path|No such file|sensitive')

    def test_symlink_evidence_parent_and_leaf(self):
        (self.root / 'research/link').symlink_to(self.root / '.arkenos/runs/fixture', target_is_directory=True)
        self.manifest['decisions'][0]['evidence_path'] = 'research/link/results.json'
        self.reject('.*')
        (self.root / '.arkenos/runs/fixture/link.json').symlink_to(self.root / 'README.md')
        self.manifest['decisions'][0]['evidence_path'] = '.arkenos/runs/fixture/link.json'
        self.reject('non-symlink')

    def test_managed_evidence_never_read_or_enumerated(self):
        original = state.inspect_file
        def guarded(root, value, read=False):
            self.assertFalse(value.startswith('.arkenos/') and read)
            return original(root, value, read)
        with patch.object(state, 'inspect_file', side_effect=guarded), \
                patch('os.walk', side_effect=AssertionError('no crawling')), \
                patch('os.listdir', side_effect=AssertionError('no enumeration')):
            state.load(self.root)
        with self.assertRaisesRegex(ValueError, 'existence-only'):
            state.inspect_file(self.root, '.arkenos/runs/fixture/results.json', read=True)

    def test_bounded_notice_read(self):
        self.put('research/architecture.md', 'x' * (state.MAX_BYTES + 1))
        self.reject('bounded read limit')

    def test_symlink_current_and_manifest_cli_refused(self):
        target = self.put('research/untouched.md', 'unchanged')
        (self.root / 'CURRENT.md').symlink_to(target)
        self.assertNotEqual(self.cli('render').returncode, 0)
        self.assertEqual(target.read_text(), 'unchanged')
        (self.root / state.MANIFEST).unlink()
        (self.root / state.MANIFEST).symlink_to(target)
        self.assertNotEqual(self.cli('check').returncode, 0)

    def test_invalid_manifest_does_not_overwrite_current(self):
        self.put('CURRENT.md', 'keep')
        self.manifest['decisions'].pop()
        self.save()
        self.assertNotEqual(self.cli('render').returncode, 0)
        self.assertEqual((self.root / 'CURRENT.md').read_text(), 'keep')

    def test_duplicate_json_keys_refused(self):
        self.put(state.MANIFEST, '{"schema_version":1,"schema_version":1}')
        with self.assertRaisesRegex(ValueError, 'duplicate JSON key'):
            state.load(self.root)

    def test_optimized_cli_still_checks(self):
        self.manifest['readiness']['production_ready'] = True
        self.save()
        result = self.cli('render', optimized=True)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('every gate verified', result.stderr)

    def test_synthetic_opt_out_explicit_and_no_inference(self):
        (self.root / state.MANIFEST).unlink()
        result = verify(self.root)
        self.assertTrue(any('operating-state' in e for e in result['errors']))
        allowed = verify(self.root, allow_missing_operating_state=True)
        self.assertFalse(any('operating-state' in e for e in allowed['errors']))
        self.assertTrue(any('no readiness inferred' in w for w in allowed['warnings']))
        self.save()
        # The opt-out cannot suppress a present manifest with stale/missing CURRENT.
        result = verify(self.root, allow_missing_operating_state=True)
        self.assertTrue(any('operating-state' in e for e in result['errors']))

    def test_verifier_present_valid_state(self):
        self.assertEqual(self.cli('render').returncode, 0)
        result = verify(self.root)
        self.assertFalse(any('operating-state' in e for e in result['errors']))


if __name__ == '__main__':
    unittest.main()
