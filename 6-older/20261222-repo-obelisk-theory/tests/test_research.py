"""Behavioral, differential and end-to-end verification using Python stdlib only."""
import contextlib
from fractions import Fraction as Q
import hashlib
import importlib
import io
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
import fixtures
import research
import verify_repository
from verify_repository import digest, local_path, markdown_targets, verify


class FixtureTests(unittest.TestCase):
    def test_import_is_side_effect_free(self):
        with tempfile.TemporaryDirectory() as tmp:
            result = subprocess.run([sys.executable, '-B', '-c',
                'import sys; sys.path.insert(0, ' + repr(str(ROOT / 'tools')) + '); import fixtures'],
                cwd=tmp, capture_output=True, text=True)
            self.assertEqual(result.returncode, 0)
            self.assertEqual(result.stdout + result.stderr, '')
            self.assertEqual(list(Path(tmp).iterdir()), [])

    def test_geometry_exact(self):
        metrics = fixtures.geometry()
        self.assertEqual(metrics['pairing_and_klein_cases'], 1836)
        self.assertEqual(metrics['spacelike_normalization'], ['5/4', '0', '3/4'])
        self.assertEqual(metrics['sign_consensus_cases'], 7)
        self.assertTrue(metrics['null_normalization_excluded'])

    def test_normalization_boundaries(self):
        for vector, norm in [((Q(1), Q(0), Q(1)), Q(0)),
                             ((Q(0), Q(0), Q(1)), Q(1)),
                             ((Q(1), Q(0), Q(0)), Q(-1)),
                             ((Q(1), Q(0), Q(0)), Q(2))]:
            with self.assertRaises(ValueError):
                fixtures.normalize_spacelike(vector, norm)

    def test_consensus_missing_empty_zero_are_distinct(self):
        self.assertEqual(fixtures.consensus([]), 'empty_class')
        self.assertEqual(fixtures.consensus([None]), 'missing')
        self.assertEqual(fixtures.consensus([0, 0]), 'zero')
        self.assertEqual(fixtures.consensus([0, 1]), 'unidentified')
        self.assertEqual(fixtures.consensus([-1, -2]), 'negative')

    def test_composition_exhaustive_oracle(self):
        result = fixtures.composition()
        self.assertEqual(result['exhaustive_systems'], 256)
        self.assertEqual(result['oracle_comparisons'], 1024)
        rows = {row['fixture']: row for row in result['fixtures']}
        self.assertEqual(rows['conflict']['joint_kernel'], [])
        self.assertEqual(rows['conflict']['individual_kernels'], [['a', 's'], ['b', 's']])
        self.assertEqual(rows['compatible']['joint_kernel'], ['s'])
        self.assertEqual(rows['cascade_dead_end']['joint_kernel'], [])
        self.assertEqual(rows['nondeterministic']['joint_kernel'], ['s', 't'])

    def test_universal_successors_and_iterated_pruning(self):
        graph = {'s': {'a': ['s', 'bad']}, 'bad': {'a': ['bad']}}
        self.assertEqual(fixtures.preservation_kernel(graph, {'s'}), set())
        graph = {'s': {'a': ['t']}, 't': {'a': ['u']}, 'u': {}}
        self.assertEqual(fixtures.preservation_kernel(graph, set(graph)), set())
        self.assertEqual(fixtures.preservation_kernel({'s': {'a': []}}, {'s'}), set())

    def test_checks_survive_optimization(self):
        result = subprocess.run([sys.executable, '-B', '-O', '-c',
            'import sys; sys.path.insert(0, ' + repr(str(ROOT / 'tools')) + '); '
            'from fixtures import require; require(False, "expected")'], capture_output=True)
        self.assertNotEqual(result.returncode, 0)


class SyntheticRepository(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        for relative in ('README.md', 'theory/README.md', 'research/README.md', 'sources/README.md'):
            self.put(relative, '# synthetic fixture\n')
        self.put('sources/snapshot.txt', 'non-sensitive synthetic snapshot\n')
        self.catalog = {'schema_version': 1, 'sources': [
            {'id': 'snapshot', 'kind': 'local', 'path': 'sources/snapshot.txt',
             'scope': 'test', 'required': True,
             'sha256': digest(self.root / 'sources/snapshot.txt')}]}
        self.put('sources/catalog.json', self.catalog)
        self.put('research/spec.json', {'question': 'fixture'})
        self.registry = {'schema_version': 1, 'investigations': [
            {'id': 'test', 'title': 'Test', 'kind': 'fixture', 'status': 'planned',
             'question': 'Does the verifier behave?', 'spec_path': 'research/spec.json',
             'source_refs': ['snapshot'], 'methods': ['exact'], 'study_id': None}]}
        self.put('research/registry.json', self.registry)

    def put(self, relative, content):
        path = self.root / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(json.dumps(content) if isinstance(content, (dict, list)) else content)
        return path

    def errors(self):
        return verify(self.root, allow_missing_operating_state=True)['errors']


class RepositoryTests(SyntheticRepository):
    def test_valid_contract_and_links(self):
        self.put('README.md', '[theory](theory/README.md) ![image](sources/snapshot.txt)\n'
                 '[research][r]\n[r]: research/README.md "title"\n'
                 '[remote](https://example.invalid/a) [anchor](#not-crawled)\n'
                 '`[code](missing.md)`\n```md\n[code](also-missing.md)\n```\n')
        result = verify(self.root, allow_missing_operating_state=True)
        self.assertEqual(result['errors'], [])
        self.assertEqual(result['metrics']['local_links'], 3)

    def test_parent_relative_and_encoded_links(self):
        self.put('research/README.md', '[home](../README.md) [space](<../sources/a b.txt>)')
        self.put('sources/a b.txt', 'fixture')
        self.assertEqual(self.errors(), [])
        self.put('README.md', '[encoded](sources/a%20b.txt)')
        self.assertEqual(self.errors(), [])

    def test_broken_links_and_missing_requirements(self):
        self.put('README.md', '[broken](missing.md)')
        (self.root / 'theory/README.md').unlink()
        errors = self.errors()
        self.assertTrue(any('broken local link' in e for e in errors))
        self.assertTrue(any('missing required' in e for e in errors))

    def test_explicit_managed_artifact_exists_without_content_scan(self):
        self.put('.arkenos/runs/example/results.json', 'not JSON; existence only')
        self.put('.arkenos/runs/example/private.md', '[broken](absent.md)')
        self.put('README.md', '[result](.arkenos/runs/example/results.json)')
        original = Path.read_bytes

        def canonical_read(path):
            self.assertNotIn('.arkenos', path.parts)
            return original(path)

        with patch.object(Path, 'read_bytes', canonical_read):
            self.assertEqual(self.errors(), [])

    def test_managed_relative_encoded_and_directory_targets(self):
        self.put('.arkenos/runs/example/a b.json', 'fixture')
        self.put('research/README.md',
                 '[result](../.arkenos/runs/example/a%20b.json) '
                 '[directory](../.arkenos/runs/example/)')
        self.assertEqual(self.errors(), [])

    def test_missing_managed_artifact_is_broken_not_unsafe(self):
        self.put('README.md', '[missing](.arkenos/runs/absent/results.json)')
        self.assertEqual(self.errors(), ['broken local link in README.md'])

    def test_managed_parent_traversal_and_globs_refused(self):
        self.put('.arkenos/runs/results.json', 'fixture')
        for target in ('.arkenos/runs/../runs/results.json',
                       '.arkenos/runs/%2e%2e/runs/results.json',
                       '.arkenos/../README.md', '.arkenos/runs/*.json',
                       '.arkenos/runs/result?.json', '.arkenos/runs/[r].json'):
            with self.subTest(target=target):
                self.put('README.md', '[unsafe](' + target + ')')
                self.assertEqual(self.errors(), ['unsafe local link in README.md'])

    def test_managed_symlinks_are_never_followed(self):
        self.put('.arkenos/runs/real/results.json', 'fixture')
        for relative, dest in (('.arkenos/runs/alias', 'real'),
                               ('.arkenos/runs/file.json', 'real/results.json'),
                               ('alias', '.arkenos/runs/real')):
            with self.subTest(relative=relative):
                link = self.root / relative
                link.symlink_to(dest)
                suffix = '/results.json' if relative != '.arkenos/runs/file.json' else ''
                self.put('README.md', '[unsafe](' + relative + suffix + ')')
                with patch.object(verify_repository.os, 'stat', wraps=os.stat) as calls:
                    self.assertEqual(self.errors(), ['unsafe local link in README.md'])
                    # Managed stats must be descriptor-relative and no-follow.
                    for call in calls.call_args_list:
                        if 'dir_fd' in call.kwargs:
                            self.assertIs(call.kwargs.get('follow_symlinks'), False)
                link.unlink()

    def test_managed_root_symlink_and_escape_refused(self):
        with tempfile.TemporaryDirectory() as outside:
            Path(outside, 'result.json').write_text('fixture')
            (self.root / '.arkenos').symlink_to(outside, target_is_directory=True)
            self.put('README.md', '[unsafe](.arkenos/result.json)')
            self.assertEqual(self.errors(), ['unsafe local link in README.md'])

    def test_managed_descriptors_use_no_follow_and_no_enumeration(self):
        self.put('.arkenos/runs/example/results.json', 'fixture')
        self.put('README.md', '[result](.arkenos/runs/example/results.json)')
        with patch.object(verify_repository.os, 'open', wraps=os.open) as calls:
            with patch.object(Path, 'iterdir', side_effect=AssertionError('no listing')):
                self.assertEqual(self.errors(), [])
            self.assertTrue(calls.call_args_list)
            for call in calls.call_args_list:
                self.assertTrue(call.args[1] & os.O_NOFOLLOW)
                self.assertTrue(call.args[1] & os.O_DIRECTORY)

    def test_hard_blocked_links_still_unsafe_when_present(self):
        for area in ('.optimus', 'this-mac', '.git'):
            self.put(area + '/result.json', 'fixture')
            for target in (area + '/result.json', '.arkenos/' + area + '/result.json'):
                with self.subTest(target=target):
                    self.put('README.md', '[unsafe](' + target + ')')
                    self.assertEqual(self.errors(), ['unsafe local link in README.md'])

    def test_external_http_links_remain_exempt(self):
        self.put('README.md', '[http](http://example.invalid/.arkenos/missing) '
                 '[https](https://example.invalid/.optimus/missing)')
        result = verify(self.root, allow_missing_operating_state=True)
        self.assertEqual(result['errors'], [])
        self.assertEqual(result['metrics']['local_links'], 0)

    def test_managed_escapes_and_file_urls(self):
        for target in ('../outside.md', '%2e%2e/outside.md', 'this-mac/anything',
                       '.arkenos/anything', '.optimus/anything', 'file:///etc/passwd'):
            with self.subTest(target=target):
                self.put('README.md', '[unsafe](' + target + ')')
                self.assertTrue(self.errors())

    def test_managed_paths_are_case_insensitive(self):
        for target in ('THIS-MAC/private', '.ARKENOS/private', '.OPTIMUS/private', '.GIT/private'):
            with self.subTest(target=target):
                with self.assertRaises(ValueError):
                    local_path(self.root, target)

    def test_symlink_directories_and_files_not_followed(self):
        with tempfile.TemporaryDirectory() as outside:
            (self.root / 'sources/link').symlink_to(outside, target_is_directory=True)
            self.assertTrue(any('symlink' in e for e in self.errors()))
            with self.assertRaises(ValueError):
                local_path(self.root, 'sources/link/secret')
            (self.root / 'sources/link').unlink()
            (self.root / 'sources/symlink.md').symlink_to(Path(outside) / 'nonexistent')
            self.assertTrue(any('symlink' in e for e in self.errors()))

    def test_hash_mismatch_and_missing_hash(self):
        self.put('sources/snapshot.txt', 'changed')
        self.assertTrue(any('hash mismatch' in e for e in self.errors()))
        del self.catalog['sources'][0]['sha256']
        self.put('sources/catalog.json', self.catalog)
        self.assertTrue(any('needs sha256' in e for e in self.errors()))

    def test_optional_external_is_flagged_never_opened(self):
        self.catalog['sources'].append({'id': 'external', 'kind': 'external',
            'path': '/unreachable/private/archive', 'scope': 'test', 'required': False})
        self.put('sources/catalog.json', self.catalog)
        result = verify(self.root, allow_missing_operating_state=True)
        self.assertEqual(result['errors'], [])
        self.assertTrue(result['warnings'])
        self.catalog['sources'][-1]['required'] = True
        self.put('sources/catalog.json', self.catalog)
        self.assertTrue(any('local workspace snapshot' in e for e in self.errors()))

    def test_registry_refs_spec_schema_and_study(self):
        row = self.registry['investigations'][0]
        for field, value in [('source_refs', ['unknown']), ('spec_path', '../escape.json'),
                             ('methods', 'not-a-list'), ('study_id', 'not-curated')]:
            original = row[field]
            row[field] = value
            self.put('research/registry.json', self.registry)
            self.assertTrue(self.errors(), field)
            row[field] = original
        self.catalog['schema_version'] = 2
        self.put('sources/catalog.json', self.catalog)
        self.assertTrue(self.errors())

    def test_scientific_spec_is_not_the_instrument_spec(self):
        row = self.registry['investigations'][0]
        row['spec_path'] = 'research/question.md'
        row['study_id'] = 'geometry-correspondence'
        self.put('research/question.md', '# An open scientific question\n')
        self.put('studies/geometry-correspondence/spec.json',
                 {'schema_version': 1, 'id': 'geometry-correspondence'})
        self.put('research/registry.json', self.registry)
        self.assertEqual(self.errors(), [])
        self.put('studies/geometry-correspondence/spec.json', {'schema_version': 1, 'id': 'wrong'})
        self.assertTrue(any('instrument spec mismatch' in e for e in self.errors()))

    def test_duplicate_ids_and_invalid_shapes(self):
        self.catalog['sources'].append(self.catalog['sources'][0])
        self.put('sources/catalog.json', self.catalog)
        self.assertTrue(any('duplicate' in e for e in self.errors()))
        self.put('sources/catalog.json', [])
        self.assertTrue(self.errors())

    def test_historical_snapshot_links_require_integrity(self):
        path = self.put('sources/primary/history.md', '[historical](original/context.md)')
        self.assertTrue(any('historical-link exemption' in e for e in self.errors()))
        self.catalog['sources'].append({'id': 'historical', 'kind': 'snapshot',
            'path': 'sources/primary/history.md', 'scope': 'test', 'required': True,
            'sha256': digest(path)})
        self.put('sources/catalog.json', self.catalog)
        result = verify(self.root, allow_missing_operating_state=True)
        self.assertEqual(result['errors'], [])
        self.assertEqual(result['metrics']['historical_local_links_exempt'], 1)
        self.put('sources/primary/history.md', '[changed](original/other.md)')
        self.assertTrue(any('historical-link exemption' in e for e in self.errors()))
        self.assertTrue(any('hash mismatch' in e for e in self.errors()))
        self.put('sources/primary/history.md', '[unsafe](../../.arkenos/runs/../secret)')
        self.assertTrue(any('unsafe local link' in e for e in self.errors()))
        self.assertTrue(any('hash mismatch' in e for e in self.errors()))
        self.put('sources/other.md', '[not historical](missing.md)')
        self.assertTrue(any('broken local link' in e for e in self.errors()))

    def test_declared_historical_root_covers_every_file(self):
        self.catalog['historical_link_roots'] = ['research/arkenos-reviews/']
        path = self.put('research/arkenos-reviews/review.md',
                        '[absent evidence](missing.md#full-anchor)')
        self.catalog['sources'].append({
            'id': 'review', 'kind': 'historical_review', 'required': True,
            'path': 'research/arkenos-reviews/review.md', 'scope': 'historical only',
            'sha256': digest(path)})
        self.put('sources/catalog.json', self.catalog)
        result = verify(self.root, allow_missing_operating_state=True)
        self.assertEqual(result['errors'], [])
        self.assertEqual(result['metrics']['historical_local_links_exempt'], 1)
        # Directory declarations never conceal a newly added or modified file.
        self.put('research/arkenos-reviews/new.md', '[new](missing.md)')
        self.assertTrue(any('coverage of every file' in e for e in self.errors()))
        (self.root / 'research/arkenos-reviews/new.md').unlink()
        self.put('research/arkenos-reviews/review.md', '[changed](elsewhere.md)')
        errors = self.errors()
        self.assertTrue(any('hash mismatch' in e for e in errors))
        self.assertTrue(any('historical-link exemption' in e for e in errors))
        # A pathological policy fails rather than turning into an implicit pass.
        self.catalog['historical_link_roots'] = ['research/']
        self.put('sources/catalog.json', self.catalog)
        self.assertTrue(any('invalid historical-link policy' in e for e in self.errors()))
        self.catalog['historical_link_roots'] = ['research/arkenos-reviews/']
        self.catalog['unavailable_target_sources'] = ['research/architecture.md', 'research/architecture.md']
        self.put('sources/catalog.json', self.catalog)
        self.assertTrue(any('invalid historical-link policy' in e for e in self.errors()))

    def unavailable_fixture(self, source='research/architecture.md', text=None):
        text = text if text is not None else (
            '[old](../.arkenos/research/review.md#part) '
            '[old again](../.arkenos/research/review.md#part) '
            '[ordinary missing](missing.md) [home](../README.md)')
        path = self.put(source, text)
        self.catalog['unavailable_target_sources'] = [source]
        self.put('sources/catalog.json', self.catalog)
        counts = {}
        try:
            for target in verify_repository.unavailable_targets(self.root, path):
                counts[target] = counts.get(target, 0) + 1
        except ValueError:
            # Unsafe synthetic citations must reach verify(), which catches the
            # rejection at the ledger boundary and emits a bounded diagnostic.
            counts = {}
        ledger = {'schema_version': 1, 'records': [{
            'source': source, 'sha256': digest(path),
            'unavailable_targets': [{'verbatim_target': target, 'occurrences': count}
                                    for target, count in sorted(counts.items())]}]}
        self.put('sources/unavailable-targets.json', ledger)
        return path, ledger

    def test_unavailable_ledger_is_exact_and_preserves_anchors(self):
        path, ledger = self.unavailable_fixture()
        result = verify(self.root, allow_missing_operating_state=True)
        self.assertEqual(result['errors'], [])
        self.assertEqual(result['metrics']['recorded_unavailable_local_links'], 3)
        self.assertEqual(next(row['occurrences'] for row in ledger['records'][0]['unavailable_targets']
                              if row['verbatim_target'].endswith('#part')), 2)
        # Another broken link in the same file is not hidden by ledger membership.
        self.put(path.relative_to(self.root).as_posix(),
                 path.read_text() + ' [new](unlisted.md)')
        self.assertTrue(any('record mismatch' in e for e in self.errors()))
        self.catalog['sources'].append({
            'id': 'availability', 'kind': 'availability_record', 'required': True,
            'path': 'sources/unavailable-targets.json', 'scope': 'availability only',
            'sha256': digest(self.root / 'sources/unavailable-targets.json')})
        self.put('sources/catalog.json', self.catalog)
        (self.root / 'sources/unavailable-targets.json').unlink()
        self.assertTrue(any('missing source snapshot' in e for e in self.errors()))

    def test_unavailable_ledger_detects_restoration_and_drift(self):
        for change in ('restore', 'omit', 'count', 'hash', 'duplicate'):
            with self.subTest(change=change):
                path, ledger = self.unavailable_fixture()
                if change == 'restore':
                    self.put('.arkenos/research/review.md', 'evidence returned')
                elif change == 'omit':
                    ledger['records'][0]['unavailable_targets'].pop(0)
                elif change == 'count':
                    ledger['records'][0]['unavailable_targets'][0]['occurrences'] += 1
                elif change == 'hash':
                    ledger['records'][0]['sha256'] = '0' * 64
                else:
                    ledger['records'].append(ledger['records'][0])
                self.put('sources/unavailable-targets.json', ledger)
                self.assertTrue(any('record mismatch' in e for e in self.errors()))

    def test_unavailable_ledger_requires_historical_source_and_safe_target(self):
        path, ledger = self.unavailable_fixture(
            source='research/RECORD.md', text='[escape](../outside.md)')
        del self.catalog['unavailable_target_sources']
        self.put('sources/catalog.json', self.catalog)
        self.assertTrue(any('record mismatch' in e for e in self.errors()))
        for target in ('.arkenos/runs/../secret', '.arkenos/.git/config',
                       '../../../outside.md', '.ARKENOS/research/x'):
            with self.subTest(target=target):
                path, ledger = self.unavailable_fixture(text='[unsafe](' + target + ')')
                errors = self.errors()
                self.assertTrue(any('record mismatch' in e for e in errors), errors)
                if target != '.ARKENOS/research/x':
                    self.assertTrue(any('unsafe local link' in e for e in errors), errors)
                else:
                    # Mixed-case managed names are missing, never a read alias.
                    self.assertTrue(any('broken local link' in e for e in errors), errors)

    def test_historical_managed_citation_does_not_read_content(self):
        path = self.put('sources/primary/history.md',
                        '[old](../../.arkenos/research/missing.md)')
        self.catalog['sources'].append({
            'id': 'history', 'kind': 'snapshot', 'path': 'sources/primary/history.md',
            'scope': 'historical', 'required': True, 'sha256': digest(path)})
        self.put('sources/catalog.json', self.catalog)
        original = Path.read_bytes

        def canonical_read(candidate):
            self.assertNotIn('.arkenos', candidate.parts)
            return original(candidate)

        with patch.object(Path, 'read_bytes', canonical_read):
            self.assertEqual(self.errors(), [])

        marker = '-----BEGIN ' + 'PRIVATE KEY-----\nFAKE-SENTINEL\n'
        self.put('this-mac/id_rsa', marker)
        self.put('.arkenos/old/id_rsa', marker)
        self.put('.optimus/secret', marker)
        self.assertEqual(self.errors(), [])
        self.put('sources/innocent.md', marker + '[leak](FAKE-SENTINEL)')
        output = json.dumps(verify(self.root, allow_missing_operating_state=True))
        self.assertIn('redacted', output)
        self.assertNotIn('FAKE-SENTINEL', output)
        self.assertNotIn('innocent.md', output)

    def test_credential_names_and_assignment(self):
        self.put('research/passwords.txt', 'synthetic only')
        self.assertTrue(any('redacted' in e for e in self.errors()))
        (self.root / 'research/passwords.txt').unlink()
        self.put('sources/config.txt', 'pass' + 'word=FAKE-SENTINEL')
        self.assertTrue(any('redacted' in e for e in self.errors()))

    def test_oversize_fails_closed(self):
        with patch('verify_repository.MAX_FILE', 1):
            self.assertTrue(any('size limit' in e for e in self.errors()))

    def test_run_output_is_not_graded_as_repository_integrity(self):
        """Deliberately untracked run output must not mask real breakage.

        research/run-reports/ holds agent run *output* that .git/info/exclude
        keeps untracked. Scanning it reported thousands of broken links in
        material version control does not track, hiding the genuine defects.
        """
        self.put('research/run-reports/20260101-example/REPORT.md',
                 '[missing](absent-evidence.json)\n')
        self.put('research/run-reports/20260101-example/results.json', '{}')
        # This fixture is not a git repository, so declare the tracking state the
        # real checkout provides: the run output is untracked, the README is not.
        with patch.object(verify_repository, 'tracked_paths',
                          return_value={'research/run-reports/README-WHY-UNTRACKED.md'}):
            self.assertEqual(self.errors(), [])
        # A tracked file inside the exempt directory is still verified: the
        # exemption is about run output, not a place to hide committed content.
        self.put('research/run-reports/README-WHY-UNTRACKED.md',
                 '[missing](absent.md)\n')
        with patch.object(verify_repository, 'tracked_paths',
                          return_value={'research/run-reports/README-WHY-UNTRACKED.md'}):
            self.assertEqual(self.errors(),
                             ['broken local link in research/run-reports/README-WHY-UNTRACKED.md'])

    def test_untracked_draft_is_not_graded_when_tracking_is_known(self):
        """tracker #214: an untracked draft anywhere in a canonical area is not
        repository content when git can say what it tracks; a tracked file with
        the same defect still fails, and so does the draft if tracking is unknown."""
        self.put('theory/conjectures/C-998-draft.md', '[missing](absent.md)\n')
        tracked = {p.relative_to(self.root).as_posix() for p in self.root.rglob('*')
                   if p.is_file() and p.name != 'C-998-draft.md'}
        with patch.object(verify_repository, 'tracked_paths', return_value=tracked):
            self.assertEqual(self.errors(), [])
        with patch.object(verify_repository, 'tracked_paths',
                          return_value=tracked | {'theory/conjectures/C-998-draft.md'}):
            self.assertEqual(self.errors(), ['broken local link in theory/conjectures/C-998-draft.md'])
        with patch.object(verify_repository, 'tracked_paths', return_value=None):
            self.assertEqual(self.errors(), ['broken local link in theory/conjectures/C-998-draft.md'])

    def test_unknown_tracking_state_does_not_hide_committed_content(self):
        """If git cannot say what is tracked, keep scanning rather than skip.

        Returning an empty set here would silently exempt any committed file
        under a run-output directory, so failure must mean "scan anyway".
        """
        self.put('research/run-reports/README-WHY-UNTRACKED.md', '[missing](absent.md)\n')
        self.put('research/run-reports/20260101-example/REPORT.md', '[missing](absent.md)\n')
        with patch.object(verify_repository, 'tracked_paths', return_value=None):
            errors = self.errors()
        self.assertTrue(any('README-WHY-UNTRACKED.md' in e for e in errors))
        self.assertTrue(any('REPORT.md' in e for e in errors))

    def test_run_output_symlink_is_still_refused(self):
        """Exempting run output must not exempt it from symlink refusal."""
        with tempfile.TemporaryDirectory() as outside:
            Path(outside, 'REPORT.md').write_text('[missing](absent.md)')
            (self.root / 'research/run-reports').symlink_to(
                outside, target_is_directory=True)
            errors = self.errors()
        self.assertTrue(any('symlink' in e for e in errors), errors)

    def test_verifier_script_actually_verifies(self):
        """The documented invocation must verify, not exit 0 doing nothing.

        There was no __main__ block, so `python3 tools/verify_repository.py`
        printed nothing and always exited 0 while the Makefile, TESTING.md and
        SETUP.md cited it as the repository check. An exit code that cannot
        fail is not a check.
        """
        script = ROOT / 'tools/verify_repository.py'
        # The production CLI has no missing-state bypass, so the exit-0 case is
        # exercised on the real repository rather than by relaxing verification.
        self.put('README.md', '[broken](missing.md)')
        broken = subprocess.run([sys.executable, '-B', str(script), '--root', str(self.root)],
                                capture_output=True, text=True, timeout=60)
        self.assertEqual(broken.returncode, 1, broken.stdout + broken.stderr)
        self.assertIn('broken local link', broken.stderr)
        # main() must actually return 1 for a failing repository when called
        # in-process too: the CLI and the library must not disagree.
        with contextlib.redirect_stderr(io.StringIO()):
            self.assertEqual(verify_repository.main(['--root', str(self.root)]), 1)

    def test_verifier_script_reports_pass_on_a_valid_repository(self):
        """Exit 0 must be reachable, with the report actually printed."""
        import operating_state
        self.put('README.md', '[Current](CURRENT.md)\n')
        self.put('AGENTS.md', '[Current](CURRENT.md)\n')
        self.put('theory/current.md', '# Synthetic fixture\n')
        self.put('research/system-spec.md', '# Synthetic fixture\n')
        self.put('research/operations.md', '# Synthetic fixture\n')
        for path in ('research/architecture.md', 'research/programme.md'):
            self.put(path, 'Historical fixture; not current instructions.\n')
        state = {
            'schema_version': 1, 'as_of': '2026-11-06', 'scope': 'Synthetic fixture.',
            'owner': 'fixture',
            'decisions': [dict(id=ident, status='confirmed_direction', summary='Fixture only.',
                               evidence_path='research/spec.json', evidence_locator='Fixture only',
                               integration_paths=['AGENTS.md'], disposition='integrated')
                          for ident in sorted(operating_state.CRITICAL_DECISIONS)],
            'documents': [dict(path=path, standing='historical_proposal',
                               notice='Historical fixture; not current instructions.',
                               superseded_by='research/system-spec.md')
                          for path in ('research/architecture.md', 'research/programme.md')],
            'readiness': dict(production_ready=False, meaning='Synthetic fixture.',
                              gates=[dict(id=ident, status='unverified', requirement='Fixture only.',
                                          evidence_path='research/spec.json', next_action='Review evidence.')
                                     for ident in sorted(operating_state.REQUIRED_GATES)])}
        self.put('research/operating-state.json', state)
        operating_state.validate(self.root, state)
        self.put('CURRENT.md', operating_state.render(state))
        result = subprocess.run(
            [sys.executable, '-B', str(ROOT / 'tools/verify_repository.py'),
             '--root', str(self.root)],
            capture_output=True, text=True, timeout=60)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertIn('passed', result.stdout)



class RunnerTests(SyntheticRepository):
    def setUp(self):
        super().setUp()
        for area in ('tools', 'studies'):
            shutil.copytree(ROOT / area, self.root / area, ignore=shutil.ignore_patterns('__pycache__'))
        # A real discovery test, not this suite itself (avoids recursive CLI checks).
        self.put('tests/test_minimal.py', 'import unittest\nclass T(unittest.TestCase):\n def test_ok(self): self.assertTrue(True)\n')
        # The real check CLI has no missing-state bypass. Install a synthetic
        # contract rather than relaxing the production verification path.
        import operating_state
        self.put('README.md', '[Current](CURRENT.md)\n')
        self.put('AGENTS.md', '[Current](CURRENT.md)\n')
        self.put('theory/current.md', '# Synthetic fixture\n')
        self.put('research/system-spec.md', '# Synthetic fixture\n')
        self.put('research/operations.md', '# Synthetic fixture\n')
        for path in ('research/architecture.md', 'research/programme.md'):
            self.put(path, 'Historical fixture; not current instructions.\n')
        state = {
            'schema_version': 1, 'as_of': '2026-11-06', 'scope': 'Synthetic runner fixture.',
            'owner': 'fixture',
            'decisions': [dict(id=ident, status='confirmed_direction', summary='Fixture only.',
                               evidence_path='research/spec.json', evidence_locator='Fixture only',
                               integration_paths=['AGENTS.md'], disposition='integrated')
                          for ident in sorted(operating_state.CRITICAL_DECISIONS)],
            'documents': [dict(path=path, standing='historical_proposal',
                               notice='Historical fixture; not current instructions.',
                               superseded_by='research/system-spec.md')
                          for path in ('research/architecture.md', 'research/programme.md')],
            'readiness': dict(production_ready=False, meaning='Synthetic fixture; no readiness inferred.',
                              gates=[dict(id=ident, status='unverified', requirement='Fixture only.',
                                          evidence_path='research/spec.json', next_action='Review evidence.')
                                     for ident in sorted(operating_state.REQUIRED_GATES)])}
        self.put('research/operating-state.json', state)
        operating_state.validate(self.root, state)
        self.put('CURRENT.md', operating_state.render(state))
        self.addCleanup(self.unseal)

    def unseal(self):
        runs = self.root / '.arkenos/runs'
        if runs.exists():
            for p in runs.glob('research-*'):
                if p.is_dir() and not p.is_symlink():
                    p.chmod(0o755)
                    for f in p.iterdir():
                        f.chmod(0o644)

    def cli(self, *args):
        return subprocess.run([sys.executable, '-B', str(self.root / 'tools/research.py'), *args],
                              cwd=str(self.root), capture_output=True, text=True, timeout=15)

    def records(self):
        return sorted((self.root / '.arkenos/runs').glob('research-*'))

    def test_help_and_unsafe_arguments(self):
        for args in [(), ('run',), ('run', '../escape'), ('run', '/absolute'),
                     ('run', 'geometry-correspondence', '--all'), ('run', '--all', 'unknown')]:
            result = self.cli(*args)
            self.assertEqual(result.returncode, 2, (args, result.stderr))
        result = self.cli('--help')
        self.assertEqual(result.returncode, 0)
        self.assertIn('not empirical', result.stdout)
        self.assertEqual(self.records(), [])

    def test_list_and_record_integrity(self):
        result = self.cli('list')
        self.assertEqual(result.returncode, 0, result.stderr)
        output = json.loads(result.stdout)
        self.assertEqual(len(output['instrument_fixtures']), 2)
        self.assertEqual(output['scientific_investigations'][0]['status'], 'planned')
        self.assertIn('does not close', output['interpretation'])
        path = self.root / output['run_path']
        manifest = json.loads((path / 'manifest.json').read_text())
        self.assertTrue(all(digest(path / name) == value for name, value in manifest.items()))
        self.assertEqual((path.stat().st_mode & 0o222), 0)
        self.assertEqual((path / 'results.json').stat().st_mode & 0o222, 0)
        self.assertLessEqual((path / 'expected.json').stat().st_mtime_ns,
                             (path / 'results.json').stat().st_mtime_ns)
        with self.assertRaises(FileExistsError):
            research.save(path / 'results.json', {})

    def test_list_remains_independent_when_registry_unavailable(self):
        (self.root / 'research/registry.json').unlink()
        result = self.cli('list')
        self.assertEqual(result.returncode, 0)
        output = json.loads(result.stdout)
        self.assertEqual(output['registry_status'], 'unavailable_or_invalid')
        self.assertEqual(len(output['instrument_fixtures']), 2)
        self.assertEqual(output['scientific_investigations'], [])

    def test_run_all_cache_and_hash_invalidation(self):
        first = self.cli('run', '--all')
        self.assertEqual(first.returncode, 0, first.stderr)
        first_data = json.loads(first.stdout)
        self.assertEqual(first_data['metrics']['studies_passed'], 2)
        second = self.cli('run', '--all')
        self.assertEqual(second.returncode, 0, second.stderr)
        second_data = json.loads(second.stdout)
        self.assertEqual(second_data['reused_from'], Path(first_data['run_path']).name)
        self.assertNotEqual(first_data['run_path'], second_data['run_path'])
        self.put('studies/project-composition/README.md', 'changed fixture documentation')
        third = self.cli('run', '--all')
        self.assertEqual(third.returncode, 0, third.stderr)
        self.assertNotIn('reused_from', json.loads(third.stdout))

    def test_individual_study_and_invalid_spec(self):
        self.assertEqual(self.cli('run', 'geometry-correspondence').returncode, 0)
        self.put('studies/geometry-correspondence/spec.json', {'schema_version': 1, 'id': 'wrong'})
        self.assertEqual(self.cli('run', 'geometry-correspondence').returncode, 2)

    def test_failure_is_sealed_with_expectations(self):
        # Patch only this process's fixture dispatch table; real runner lifecycle.
        args = type('Args', (), dict(command='run', all=False, study_id='geometry-correspondence'))()
        with patch.dict(research.STUDIES, {'geometry-correspondence': lambda: 1 / 0}):
            with contextlib.redirect_stdout(io.StringIO()) as output:
                status = research.execute(self.root, args)
        self.assertEqual(status, 1)
        result = json.loads(output.getvalue())
        self.assertEqual(result['status'], 'failed')
        path = self.root / result['run_path']
        self.assertTrue((path / 'expected.json').exists())
        events = [json.loads(line) for line in (path / 'events.jsonl').read_text().splitlines()]
        self.assertEqual(events[-1]['status'], 'failed')
        self.assertIn('execution_failed', [e['event'] for e in events])
        self.assertEqual(path.stat().st_mode & 0o222, 0)

    def test_real_check_pass_and_test_failure(self):
        result = self.cli('check')
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertEqual(json.loads(result.stdout)['tests_returncode'], 0)
        self.put('tests/test_minimal.py', 'import unittest\nclass T(unittest.TestCase):\n def test_bad(self): self.fail("expected synthetic failure")\n')
        result = self.cli('check')
        self.assertEqual(result.returncode, 1)
        self.assertNotEqual(json.loads(result.stdout)['tests_returncode'], 0)

    def test_real_check_repository_failure(self):
        (self.root / 'sources/catalog.json').unlink()
        result = self.cli('check')
        self.assertEqual(result.returncode, 1)
        self.assertEqual(json.loads(result.stdout)['repository']['status'], 'failed')

    def test_symlink_run_root_and_study_refused(self):
        with tempfile.TemporaryDirectory() as outside:
            (self.root / '.arkenos').symlink_to(outside, target_is_directory=True)
            result = self.cli('run', '--all')
            self.assertEqual(result.returncode, 2)
            self.assertEqual(list(Path(outside).iterdir()), [])
            (self.root / '.arkenos').unlink()
            path = self.root / 'studies/geometry-correspondence/spec.json'
            path.unlink()
            path.symlink_to(Path(outside) / 'unknown.json')
            self.assertEqual(self.cli('run', 'geometry-correspondence').returncode, 2)

    def test_symlink_source_hash_refused(self):
        (self.root / 'tools/link.py').symlink_to('/not/read')
        self.assertEqual(self.cli('list').returncode, 2)

    def test_corrupt_cache_not_reused(self):
        first = self.cli('run', 'geometry-correspondence')
        self.assertEqual(first.returncode, 0)
        p = self.root / json.loads(first.stdout)['run_path']
        # Simulate external corruption; runner itself never edits completed records.
        (p / 'results.json').chmod(0o644)
        (p / 'results.json').write_text('{}')
        second = self.cli('run', 'geometry-correspondence')
        self.assertEqual(second.returncode, 0, second.stderr)
        self.assertNotIn('reused_from', json.loads(second.stdout))


if __name__ == '__main__':
    unittest.main()
