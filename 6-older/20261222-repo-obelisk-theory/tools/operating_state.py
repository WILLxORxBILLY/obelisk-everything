"""Structural continuity gates, not semantic validation or readiness certification.

Only explicit named paths are inspected. Managed evidence is existence-only;
no archive enumeration, content reads or symlink following is permitted.
"""
import argparse
from contextlib import contextmanager
from datetime import date
import json
import os
from pathlib import Path
import re
import stat
import sys
from urllib.parse import quote

MANIFEST = 'research/operating-state.json'
MAX_BYTES = 1024 * 1024
CRITICAL_DECISIONS = frozenset({
    'direction-fundamentals', 'direction-organization-first',
    'direction-concurrent-modes', 'direction-compiling-scope',
    'direction-external-knowledge', 'direction-continuity-repair',
    'direction-portable-workflow'})
REQUIRED_DOCUMENTS = frozenset({'research/architecture.md', 'research/programme.md'})
REQUIRED_GATES = frozenset({
    'current-authority', 'repository-integrity', 'semantic-compiler-contract',
    'compiler-implementation', 'recovery-and-portability', 'operating-burden'})
ROOT_FILES = {'README.md', 'AGENTS.md', 'CURRENT.md'}
AREAS = {'archive', 'theory', 'research', 'sources', 'studies', 'tools', 'tests',
         'formal', 'models', 'papers', 'origin', '.arkenos'}
# Directories that are part of the tree but are not citation targets: they hold
# run data, licensing boilerplate or the dependency environment rather than the
# evidence this tool verifies. Listed explicitly so that adding a directory
# without deciding what it is fails the coverage test instead of slipping past.
STRUCTURAL = {'records', 'design', 'package', 'LICENSES'}
BLOCKED = {'.optimus', 'this-mac', '.git', '__pycache__'}


def path_parts(value):
    if (not isinstance(value, str) or not value or len(value) > 1024
            or any(c in value for c in '\\?#*[]<>\x00\r\n')
            or value.startswith('/') or any(c.isspace() for c in value)):
        raise ValueError('invalid literal local path')
    parts = value.split('/')
    if (any(p in {'', '.', '..'} or p.casefold() in BLOCKED for p in parts)
            or (parts[0] not in AREAS and value not in ROOT_FILES)
            or '.arkenos' in parts[1:]):
        raise ValueError('path outside permitted workspace areas')
    if any(p.startswith('.') and p != '.arkenos' for p in parts):
        raise ValueError('hidden path refused')
    if any(p.casefold() in {'credentials.json', 'password', 'passwords',
                           'passwords.txt', 'id_rsa', 'id_ed25519'}
           or p.casefold().endswith(('.key', '.p12', '.pfx')) for p in parts):
        raise ValueError('sensitive path refused')
    return parts


@contextmanager
def named_parent(root, value):
    """Open only literal parent components using no-follow descriptors."""
    parts = path_parts(value)
    flags = os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW
    fd = os.open(str(root), flags)
    try:
        for part in parts[:-1]:
            next_fd = os.open(part, flags, dir_fd=fd)
            os.close(fd)
            fd = next_fd
        yield fd, parts[-1]
    finally:
        os.close(fd)


def inspect_file(root, value, read=False):
    parts = path_parts(value)
    if read and parts[0] == '.arkenos':
        raise ValueError('managed evidence is existence-only')
    with named_parent(root, value) as (parent, name):
        info = os.stat(name, dir_fd=parent, follow_symlinks=False)
        if not stat.S_ISREG(info.st_mode):
            raise ValueError('named target must be a regular non-symlink file')
        if not read:
            return None
        fd = os.open(name, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK, dir_fd=parent)
        with os.fdopen(fd, 'rb') as stream:
            if not stat.S_ISREG(os.fstat(stream.fileno()).st_mode):
                raise ValueError('read target is not a regular file')
            data = stream.read(MAX_BYTES + 1)
        if len(data) > MAX_BYTES:
            raise ValueError('text exceeds bounded read limit')
        return data.decode('utf-8')


def fields(obj, expected, label):
    if not isinstance(obj, dict) or set(obj) != set(expected.split()):
        raise ValueError(label + ': missing or unknown fields')


def text(value, label):
    if (not isinstance(value, str) or not value.strip() or len(value) > 4096
            or any(ord(c) < 32 for c in value)):
        raise ValueError(label + ': expected nonempty single-line text')


def records(value, label):
    if not isinstance(value, list) or not value or len(value) > 100:
        raise ValueError(label + ': expected 1..100 records')
    return value


def unique_id(item, seen):
    ident = item['id']
    if not isinstance(ident, str) or not re.fullmatch(r'[a-z][a-z0-9-]{0,79}', ident):
        raise ValueError('invalid ID')
    if ident in seen:
        raise ValueError('duplicate ID: ' + ident)
    seen.add(ident)


def enum(value, choices, label):
    if not isinstance(value, str) or value not in choices:
        raise ValueError(label + ': invalid enum')


def validate(root, state):
    fields(state, 'schema_version as_of scope owner decisions documents readiness', 'manifest')
    if type(state['schema_version']) is not int or state['schema_version'] != 1:
        raise ValueError('unsupported schema_version')
    text(state['as_of'], 'as_of')
    if date.fromisoformat(state['as_of']).isoformat() != state['as_of']:
        raise ValueError('as_of must be ISO date')
    for key in ('scope', 'owner'):
        text(state[key], key)
    for path in ('README.md', 'AGENTS.md', 'research/system-spec.md', 'theory/current.md'):
        inspect_file(root, path)
    seen = set()
    for item in records(state['decisions'], 'decisions'):
        fields(item, 'id status summary evidence_path evidence_locator integration_paths disposition', 'decision')
        unique_id(item, seen)
        enum(item['status'], {'confirmed_direction'}, 'decision status')
        enum(item['disposition'], {'integrated', 'pending_integration'}, 'disposition')
        for key in ('summary', 'evidence_locator'):
            text(item[key], key)
        inspect_file(root, item['evidence_path'])
        paths = records(item['integration_paths'], 'integration_paths')
        if any(not isinstance(p, str) for p in paths) or len(set(paths)) != len(paths):
            raise ValueError('duplicate or invalid integration path')
        for path in paths:
            inspect_file(root, path)
    if not CRITICAL_DECISIONS <= seen:
        raise ValueError('missing critical decision IDs: ' + ', '.join(sorted(CRITICAL_DECISIONS - seen)))
    documents = set()
    for item in records(state['documents'], 'documents'):
        fields(item, 'path standing notice superseded_by', 'document')
        enum(item['standing'], {'historical_proposal'}, 'document standing')
        text(item['notice'], 'notice')
        path = item['path']
        content = inspect_file(root, path, read=True)
        if path in documents:
            raise ValueError('duplicate document path')
        documents.add(path)
        if item['notice'] not in content:
            raise ValueError('historical notice missing: ' + path)
        inspect_file(root, item['superseded_by'])
    if not REQUIRED_DOCUMENTS <= documents:
        raise ValueError('missing required document paths: ' +
                         ', '.join(sorted(REQUIRED_DOCUMENTS - documents)))
    ready = state['readiness']
    fields(ready, 'production_ready meaning gates', 'readiness')
    if type(ready['production_ready']) is not bool:
        raise ValueError('production_ready must be boolean')
    text(ready['meaning'], 'readiness meaning')
    gate_ids = set()
    for gate in records(ready['gates'], 'gates'):
        fields(gate, 'id status requirement evidence_path next_action', 'gate')
        unique_id(gate, seen)
        gate_ids.add(gate['id'])
        enum(gate['status'], {'unverified', 'open', 'not_implemented', 'verified'}, 'gate status')
        for key in ('requirement', 'next_action'):
            text(gate[key], key)
        inspect_file(root, gate['evidence_path'])
        name = Path(gate['evidence_path']).name.casefold()
        if gate['status'] == 'verified' and (name.startswith(('config', 'configuration'))
                or name in {'operating-state.json', 'current.md'}):
            raise ValueError('verified gate requires non-config evidence')
    if not REQUIRED_GATES <= gate_ids:
        raise ValueError('missing required readiness gates')
    if ready['production_ready'] and any(g['status'] != 'verified' for g in ready['gates']):
        raise ValueError('production_ready requires every gate verified')
    return state


def no_duplicate_keys(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError('duplicate JSON key')
        result[key] = value
    return result


def load(root):
    return validate(root, json.loads(inspect_file(root, MANIFEST, read=True),
                                     object_pairs_hook=no_duplicate_keys))


def escaped(value):
    return re.sub(r'([\\`*{}\[\]()<>_#|!])', r'\\\1', value)


def link(path):
    return '[' + escaped(path) + '](' + quote(path, safe='/.-_') + ')'


def render(state):
    lines = ['# Current operating state', '',
             '<!-- Generated by python3 tools/operating_state.py render; edit research/operating-state.json instead. -->', '',
             'As of ' + state['as_of'] + '. Owner: ' + escaped(state['owner']) + '.', '',
             escaped(state['scope']), '',
             'Start: ' + ' · '.join(link(p) for p in ('README.md', 'AGENTS.md', 'research/system-spec.md', 'theory/current.md', MANIFEST)), '',
             '## Directions', '']
    # tracker #228 (2026-11-14): directions whose id ends in a date (YYYYMMDD) are listed newest first, so the
    # page a new session reads first opens on the latest direction; undated ones follow, by id.
    def newest_first(d):
        m = re.search(r'(\d{8})$', d['id'])
        return (0, -int(m.group(1)), d['id']) if m else (1, 0, d['id'])
    for item in sorted(state['decisions'], key=newest_first):
        lines += ['- **' + escaped(item['id']) + '** (' + escaped(item['disposition']) + '): ' + escaped(item['summary']),
                  '  Evidence: ' + link(item['evidence_path']) + ' — ' + escaped(item['evidence_locator']) + '. Integrated in: ' + ', '.join(link(p) for p in item['integration_paths']) + '.']
    lines += ['', '## Document standings', '']
    for item in sorted(state['documents'], key=lambda d: d['path']):
        lines += ['- ' + link(item['path']) + ': ' + escaped(item['notice']) + ' Current replacement: ' + link(item['superseded_by']) + '.']
    ready = state['readiness']
    lines += ['', '## Readiness gates', '',
              '**Production ready: ' + ('yes' if ready['production_ready'] else 'no') + '.** ' + escaped(ready['meaning']), '',
              'Structural checks do not validate decision meaning or certify readiness evidence.', '']
    for gate in sorted(ready['gates'], key=lambda g: g['id']):
        lines += ['- **' + escaped(gate['id']) + ': ' + escaped(gate['status']) + '.** ' + escaped(gate['requirement']),
                  '  Next: ' + escaped(gate['next_action']) + ' Evidence: ' + link(gate['evidence_path']) + '.']
    return '\n'.join(lines) + '\n'


def check(root):
    state = load(root)
    for entry in ('README.md', 'AGENTS.md'):
        content = inspect_file(root, entry, read=True)
        # Ignore code examples so a quoted command/link is not navigation.
        content = re.sub(r'(?ms)^\s*(`{3,}|~{3,}).*?^\s*\1\s*$', '', content)
        content = re.sub(r'`[^`\n]*`', '', content)
        if not re.search(r'(?<!!)\[[^\]\n]+\]\(<?(?:\./)?CURRENT\.md>?(?:#[^\s)]*)?\)', content):
            raise ValueError(entry + ' must link CURRENT.md')
    if inspect_file(root, 'CURRENT.md', read=True) != render(state):
        raise ValueError('stale CURRENT.md; run python3 tools/operating_state.py render')
    return state


def write_current(root, content):
    # Refuse even an existing symlink; O_NOFOLLOW protects the actual open too.
    with named_parent(root, 'CURRENT.md') as (parent, name):
        fd = os.open(name, os.O_WRONLY | os.O_CREAT | os.O_NOFOLLOW | os.O_NONBLOCK,
                     0o644, dir_fd=parent)
        with os.fdopen(fd, 'wb') as stream:
            if not stat.S_ISREG(os.fstat(stream.fileno()).st_mode):
                raise ValueError('CURRENT.md must be regular')
            stream.truncate(0)
            stream.write(content.encode('utf-8'))


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('command', choices=('render', 'check'))
    parser.add_argument('--root', type=Path, default=Path(__file__).absolute().parent.parent)
    args = parser.parse_args(argv)
    try:
        if args.command == 'render':
            write_current(args.root, render(load(args.root)))
        else:
            check(args.root)
    except (ValueError, OSError, UnicodeError, RecursionError) as exc:
        # Do not echo filesystem errors containing potentially sensitive paths.
        print('operating-state: ' + (str(exc) if isinstance(exc, ValueError) else 'bounded file inspection failed'), file=sys.stderr)
        return 1
    print('operating-state: ' + args.command + ' passed (structural checks only)')
    return 0


if __name__ == '__main__':
    sys.exit(main())
