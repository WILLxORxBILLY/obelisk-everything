#!/usr/bin/python3
"""Dependency-free research fixture CLI. Run with /usr/bin/python3 tools/research.py --help."""
import sys
sys.dont_write_bytecode = True
import argparse
from datetime import datetime, timezone
import json
import os
from pathlib import Path
import platform
import re
import subprocess
import time
import uuid

from fixtures import STUDIES
from verify_repository import digest, local_path, verify

ROOT = Path(__file__).resolve().parent.parent
SCOPE = 'Finite mathematical/instrument fixtures only; not empirical validation, universal proofs, activation definitions or novelty claims.'


def encoded(value):
    return (json.dumps(value, sort_keys=True, indent=2) + '\n').encode('utf-8')


def save(path, value):
    # Exclusive creation: completed records are never overwritten or extended.
    with path.open('xb') as stream:
        stream.write(encoded(value))
        stream.flush()
        os.fsync(stream.fileno())


def study_spec(root, ident):
    if not re.fullmatch(r'[a-z][a-z0-9-]*', ident) or ident not in STUDIES:
        raise ValueError('unknown or unsafe study ID')
    spec = json.loads(local_path(root, 'studies/' + ident + '/spec.json').read_text(encoding='utf-8'))
    if (spec.get('schema_version') != 1 or spec.get('id') != ident
            or not spec.get('expected') or spec.get('seed', None) is not None):
        raise ValueError('invalid study spec')
    return spec


def code_hashes(root):
    hashes = {}
    for area in ('tools', 'tests', 'studies'):
        base = local_path(root, area)
        for folder, dirs, files in os.walk(str(base), followlinks=False):
            if any((Path(folder) / d).is_symlink() for d in dirs):
                raise ValueError('symlink in instrument tree')
            dirs[:] = [d for d in dirs if d != '__pycache__']
            for name in sorted(files):
                if name.endswith(('.py', '.json', '.md')):
                    path = local_path(root, str((Path(folder) / name).relative_to(root)))
                    hashes[str(path.relative_to(root))] = digest(path)
    return hashes


def run_root(root):
    current = root
    for name in ('.arkenos', 'runs'):
        current = current / name
        if current.is_symlink():
            raise ValueError('symlink run root refused')
        current.mkdir(exist_ok=True)
    return current


class Record:
    def __init__(self, root, config, expected):
        self.path = run_root(root) / ('research-' + datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%S%fZ') + '-' + uuid.uuid4().hex[:8])
        self.path.mkdir()
        self.started = time.monotonic()
        self.events = (self.path / 'events.jsonl').open('x', encoding='utf-8')
        save(self.path / 'config.json', config)
        save(self.path / 'expected.json', expected)
        self.event('started')

    def event(self, kind, **fields):
        self.events.write(json.dumps(dict(event=kind, time=datetime.now(timezone.utc).isoformat(), **fields), sort_keys=True) + '\n')
        self.events.flush()
        os.fsync(self.events.fileno())

    def finish(self, result):
        save(self.path / 'results.json', result)
        save(self.path / 'metrics.json', dict(elapsed_seconds=time.monotonic() - self.started,
                                            **result.get('metrics', {})))
        self.event('finished', status=result['status'])
        self.events.close()
        manifest = {p.name: digest(p) for p in self.path.iterdir() if p.is_file()}
        save(self.path / 'manifest.json', manifest)
        for p in self.path.iterdir():
            p.chmod(0o444)
        self.path.chmod(0o555)


def cached(root, config):
    """Reuse only sealed, hash-verified successful runs with identical instruments."""
    for path in sorted(run_root(root).glob('research-*'), reverse=True):
        if path.is_symlink() or not path.is_dir():
            continue
        try:
            # Only known direct child files; no paths supplied by cached metadata.
            names = ('config.json', 'expected.json', 'events.jsonl', 'results.json', 'metrics.json')
            if any((path / n).is_symlink() for n in names + ('manifest.json',)):
                continue
            if json.loads((path / 'config.json').read_text()) != config:
                continue
            manifest = json.loads((path / 'manifest.json').read_text())
            if any(manifest.get(n) != digest(path / n) for n in names):
                continue
            result = json.loads((path / 'results.json').read_text())
            if result.get('status') == 'passed':
                return result, path.name
        except (OSError, ValueError, TypeError, AttributeError):
            continue
    return None, None


def investigation_listing(root):
    """Read scientific questions as status data, never as executable studies."""
    try:
        path = local_path(root, 'research/registry.json')
        raw = path.read_bytes()
        registry = json.loads(raw)
        rows = registry['investigations']
        if registry.get('schema_version') != 1 or not isinstance(rows, list):
            raise ValueError('registry schema')
        keys = ('id', 'title', 'kind', 'status', 'question')
        if any(not isinstance(row, dict) or not all(isinstance(row.get(k), str) for k in keys) for row in rows):
            raise ValueError('registry entries')
        return {'registry_status': 'available', 'registry_sha256': digest(path),
                'scientific_investigations': [{k: row[k] for k in keys} for row in rows]}
    except (OSError, ValueError, TypeError, KeyError):
        return {'registry_status': 'unavailable_or_invalid', 'scientific_investigations': [],
                'registry_note': 'Registry is not ready; runnable fixtures remain independent.'}


def execute(root, args):
    identifiers = sorted(STUDIES) if args.command == 'run' and args.all else ([args.study_id] if args.command == 'run' else [])
    specs = {ident: study_spec(root, ident) for ident in identifiers}
    config = {'schema_version': 1, 'command': args.command, 'studies': specs,
              'source_sha256': code_hashes(root), 'seed': None,
              'python': platform.python_version(), 'executable': sys.executable,
              'platform': platform.platform(), 'scope': SCOPE}
    # Check/list always execute; only deterministic study results can be reused.
    prior, lineage = cached(root, config) if args.command == 'run' else (None, None)
    record = Record(root, config, {'status': 'passed', 'scope': SCOPE,
                                  'studies': {k: v['expected'] for k, v in specs.items()},
                                  'check': 'unittest discovery and canonical repository verification pass' if args.command == 'check' else None})
    result = None
    try:
        if prior is not None:
            record.event('reused', source_run=lineage)
            result = dict(prior, reused_from=lineage)
        elif args.command == 'list':
            result = {'status': 'passed', 'scope': SCOPE,
                      'interpretation': 'A passing instrument fixture does not close or validate a scientific investigation.',
                      'instrument_fixtures': [{'id': ident, 'title': study_spec(root, ident)['title'],
                                               'kind': 'mathematical-instrument-fixture'} for ident in sorted(STUDIES)],
                      **investigation_listing(root)}
        elif args.command == 'run':
            rows = {}
            for ident in identifiers:
                record.event('study_started', study=ident)
                rows[ident] = STUDIES[ident]()
                record.event('study_passed', study=ident)
            result = {'status': 'passed', 'scope': SCOPE, 'seed': None, 'studies': rows,
                      'metrics': {'studies_passed': len(rows), 'fixtures': rows}}
        else:
            record.event('tests_started')
            completed = subprocess.run([sys.executable, '-B', '-m', 'unittest', 'discover', '-s', 'tests', '-v'],
                                       cwd=str(root), stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                       text=True, timeout=60)
            with (record.path / 'tests.log').open('x', encoding='utf-8') as stream:
                stream.write(completed.stdout)
            record.event('tests_finished', returncode=completed.returncode)
            repository = verify(root)
            result = {'status': 'passed' if completed.returncode == 0 and repository['status'] == 'passed' else 'failed',
                      'tests_returncode': completed.returncode, 'repository': repository,
                      'metrics': repository['metrics']}
    except (Exception, KeyboardInterrupt) as exc:
        # No arbitrary exception text: dependencies/specs could contain secrets.
        result = {'status': 'failed', 'error_type': type(exc).__name__,
                  'error': 'execution failed; inspect configuration and study implementation'}
        record.event('execution_failed', error_type=type(exc).__name__)
    finally:
        record.finish(result)
    print(json.dumps(dict(result, run_path=str(record.path.relative_to(root))), indent=2, sort_keys=True))
    return 0 if result['status'] == 'passed' else 1


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__, epilog=SCOPE)
    commands = parser.add_subparsers(dest='command', required=True)
    commands.add_parser('list', help='list runnable instrument fixtures separately from scientific investigation statuses')
    commands.add_parser('check', help='run unittest discovery plus bounded repository verification')
    run = commands.add_parser('run', help='execute one study or all; preserve expected/config/events/results under .arkenos/runs')
    run.add_argument('study_id', nargs='?', help='one ID from list (no filesystem paths)')
    run.add_argument('--all', action='store_true', help='run every curated study')
    args = parser.parse_args(argv)
    if args.command == 'run' and (bool(args.study_id) == args.all):
        parser.error('supply exactly one study-id or --all')
    if args.command == 'run' and args.study_id and args.study_id not in STUDIES:
        parser.error('unknown or unsafe study ID; use list')
    try:
        return execute(ROOT, args)
    except (OSError, ValueError, TypeError, AttributeError):
        print('research: refused unsafe or invalid configuration/run root', file=sys.stderr)
        return 2


if __name__ == '__main__':
    sys.exit(main())
