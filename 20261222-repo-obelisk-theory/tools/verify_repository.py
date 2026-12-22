"""Bounded verification of canonical workspace content, never managed archives.

Secret findings contain only a generic diagnostic, not matching lines or paths.
Local Markdown file targets are checked; URL/heading semantics are not crawled.

Invoked as a script this performs verification and exits nonzero on failure.
Running it used to do nothing at all: there was no ``__main__`` block, so the
invocation documented in the Makefile, TESTING.md and SETUP.md exited 0 without
verifying. An exit code that cannot fail is not a check.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import stat
import sys
from urllib.parse import unquote, urlsplit

CANONICAL = ('README.md', 'theory', 'research', 'sources', 'studies', 'tools', 'tests',
             'formal', 'models', 'papers')
BLOCKED = {'.arkenos', '.optimus', 'this-mac', '.git', '__pycache__'}
# Dependency trees are not canonical workspace content. They are excluded from
# version control, and walking them would report vendored source as repository
# problems — site-packages ships files containing lines like `password = ...`.
# Kept separate from BLOCKED because BLOCKED also governs local_path(), which
# must keep refusing these names as link targets.
# `.lake` is Lean's package and build tree (Mathlib and its dependencies,
# about 145,000 files under theory/proofs/lean/.lake once Lean has been built).
# It is gitignored and is a dependency tree in the same sense as node_modules.
SKIPPED_DIRS = {'.venv', 'venv', 'node_modules', '.pytest_cache', '.lake'}
# Per-run report *output* is not canonical workspace content. research/run-reports/
# holds ~1,668 files of agent run output that .git/info/exclude deliberately keeps
# untracked (see research/run-reports/README-WHY-UNTRACKED.md); its conclusions are
# recorded in records/runs/*/RESULTS.md and research/history/. Grading it as
# repository integrity reported thousands of broken links in material git does not
# track, and buried the genuine breakage in tracked documents.
#
# Only this exact directory is exempt. The exemption is a declared constant, not a
# git query: .git/info/exclude is machine-local and absent from a clone, so deriving
# scope from it would make verification machine-dependent. Tracked files inside the
# directory are still verified, the directory's own README is still verified, and a
# symlink standing in for the directory is still an error. Refusing to descend is a
# scope decision about run output, not a way to hide tracked content: anything git
# tracks here would still be checked by the tracked-file pass below.
RUN_OUTPUT_DIRS = (('research', 'run-reports'),)
# Frozen copies of theory carriers inside the system-cycle packet. Their
# relative links were written for theory/ and are part of the snapshot. They
# are tracked, so the run-output exemption would not skip them. The link scan
# skips this directory only; the files stay in the canonical walk.
FROZEN_THEORY_INPUTS = ('research', 'experiments', 'system-cycles-20261031',
                        'inputs', 'theory')
# Handoff dossiers are held corpora. Their math uses bracket notation such as
# [i←j](s), which the markdown link scanner reads as a link. The link scan
# skips this tree only; the files stay in the canonical walk. This is not a
# content exclusion: the canonical walk and the secret scan still see them.
HANDOFF_DOSSIERS = ('research', 'handoffs')
MAX_FILE = 8 * 1024 * 1024
# Files above MAX_FILE that a decision names, each by its path and the sha256 of
# its exact bytes. Only that path with those bytes is exempt from the size refusal;
# any other large file, or this one with any change, still fails. An exempt file is
# not read by the secret scan below, so each entry says what checked it instead.
# 2026-11-13 (agent-written, session e13cf057, tracker #199): the measurement
# session's packed export, which Will directed be held in full (ledger
# dec-20261113-include-transcript-scratch-and-address, and his answer "Exempt that
# one file", dec-20261113-exempt-transcript-export). It is a zip of 188 members; a
# byte scan of compressed data would not find secrets anyway. Every member was
# tested, true or false only, for his API key and with a pattern scan before it
# was copied (research/handoffs/measurement-pass-20261112/PROVENANCE.md).
SIZE_EXEMPT = {
    ('research', 'handoffs', 'measurement-pass-20261112', 'transcript', 'session-export-20261112.zip'):
        '1844d67a244ca8b2c860f5cfa66cbbd58a7a5bdfda424f99cd329fb7894d7b97',
}


def size_exempt(root, path):
    """True only for a declared path whose bytes have the declared sha256."""
    try:
        rel = path.relative_to(root).parts
    except ValueError:
        return False
    want = SIZE_EXEMPT.get(tuple(rel))
    if want is None or path.is_symlink():
        return False
    import hashlib
    h = hashlib.sha256()
    with open(path, 'rb') as f:
        for chunk in iter(lambda: f.read(1 << 20), b''):
            h.update(chunk)
    return h.hexdigest() == want


def local_path(root, value):
    """Only canonical local targets; reject symlinks before resolving or reading."""
    if not isinstance(value, str) or not value or '\x00' in value:
        raise ValueError('invalid local path')
    p = Path(value)
    if p.is_absolute():
        raise ValueError('absolute local path')
    # Normalize .. lexically, then inspect every remaining component for symlinks.
    candidate = Path(os.path.abspath(str(root / p)))
    try:
        parts = candidate.relative_to(root).parts
    except ValueError:
        raise ValueError('path escapes workspace')
    if any(part.casefold() in BLOCKED for part in parts):
        raise ValueError('managed/archive path is not a canonical local target')
    cursor = root
    for part in parts:
        cursor = cursor / part
        if cursor.is_symlink():
            raise ValueError('symlink local target')
    return candidate


def markdown_link_exists(root, parent, target):
    """Existence only for explicit .arkenos links; all other policy stays local_path.

    Leading ../ components may locate the workspace from an authored document.
    Once .arkenos is named, require a literal path with no parent traversal.
    Walk only the named components with no-follow directory descriptors: never
    enumerate, read content, or resolve a symlink in the managed tree.
    """
    value = unquote(urlsplit(target).path)
    parts = Path(value).parts
    managed = next((i for i, part in enumerate(parts)
                    if part.casefold() == '.arkenos'), None)
    if managed is None:
        return local_path(root, str(parent / value)).exists()
    prefix, artifact = parts[:managed], parts[managed:]
    if (Path(value).is_absolute() or any(part != '..' for part in prefix)
            or any(part == '..' or any(c in part for c in '*?[]') for part in artifact)
            or any(part.casefold() in BLOCKED - {'.arkenos'} for part in artifact)
            or '\x00' in value or '?' in target.split('#', 1)[0]):
        raise ValueError('nonliteral managed artifact path')
    base = Path(os.path.abspath(str(root / parent / Path(*prefix))))
    if base != root or artifact[0] != '.arkenos':
        raise ValueError('managed artifact must be explicit and workspace-local')
    flags = os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW
    fd = os.open(str(root), flags)
    try:
        for i, part in enumerate(artifact):
            info = os.stat(part, dir_fd=fd, follow_symlinks=False)
            if stat.S_ISLNK(info.st_mode):
                raise ValueError('symlink managed artifact target')
            if i < len(artifact) - 1:
                next_fd = os.open(part, flags, dir_fd=fd)
                os.close(fd)
                fd = next_fd
        return True
    except (FileNotFoundError, NotADirectoryError):
        return False
    except OSError as exc:
        raise ValueError('managed artifact inspection refused') from exc
    finally:
        os.close(fd)


def digest(path):
    h = hashlib.sha256()
    with path.open('rb') as stream:
        for chunk in iter(lambda: stream.read(65536), b''):
            h.update(chunk)
    return h.hexdigest()


def historical_roots(root, errors, field='historical_link_roots'):
    """Frozen historical corpora, each byte-covered by the source catalog.

    New/unlisted files, changed bytes and unsafe links fail. The root itself is
    a fileset declaration, not an evidence-validity or blanket directory pass.
    """
    try:
        data = json.loads(local_path(root, 'sources/catalog.json').read_text(encoding='utf-8'))
        roots = data.get(field, ['sources/primary/'] if field == 'historical_link_roots' else [])
        if (not isinstance(roots, list)
                or (field == 'historical_link_roots' and not roots)
                or len(roots) != len(set(roots))
                or any(not isinstance(value, str) or
                       (field == 'historical_link_roots' and not value.endswith('/'))
                       or (field == 'unavailable_target_sources' and value.endswith('/'))
                       for value in roots)):
            raise ValueError('invalid historical link roots')
        normalized = set()
        for value in roots:
            path = local_path(root, value)
            relative = path.relative_to(root)
            if ((field == 'historical_link_roots' and len(relative.parts) < 2)
                    or not relative.parts):
                raise ValueError('historical root must be bounded')
            normalized.add(relative.parts)
        return normalized
    except (OSError, ValueError, AttributeError, TypeError):
        errors.append('invalid historical-link policy in sources/catalog.json')
        return set()


def unavailable_ledger(root):
    """Read the bounded, hash-bound record of unavailable authored citations."""
    data = json.loads(local_path(root, 'sources/unavailable-targets.json')
                      .read_text(encoding='utf-8'))
    if data.get('schema_version') != 1 or not isinstance(data.get('records'), list):
        raise ValueError('schema')
    return data['records']


def unavailable_targets(root, path):
    for target in markdown_targets(path.read_text(encoding='utf-8')):
        parsed = urlsplit(target)
        if parsed.scheme or parsed.netloc or not parsed.path:
            continue
        parent = path.parent.relative_to(root)
        # The caller has explicitly classified this source as historical. Keep
        # archive targets literal without reading managed records; reject
        # traversal and all symlink/unsafe paths before recording availability.
        candidate = str(parent / unquote(parsed.path))
        if candidate.startswith('/'):
            raise ValueError('historical link escapes workspace')
        candidate_path = Path(os.path.abspath(str(root / candidate)))
        try:
            parts = candidate_path.relative_to(root).parts
        except ValueError:
            raise ValueError('historical link escapes workspace')
        current = root
        for part in parts:
            current = current / part
            if current.is_symlink():
                raise ValueError('historical link traverses a symlink')
        if not markdown_link_exists(root, parent, target):
            yield target


def tracked_paths(root):
    """Paths version control tracks, or None when that cannot be established.

    Used only to keep verifying tracked files sitting under a run-output
    exemption. Failure must not degrade into "track nothing", which would let a
    committed file become invisible, so every failure returns None and the
    caller keeps scanning the exempt directory instead of skipping it.
    """
    import subprocess
    try:
        result = subprocess.run(['git', '-C', str(root), 'ls-files', '-z'],
                                capture_output=True, timeout=60, check=False)
    except (OSError, ValueError, subprocess.SubprocessError):
        return None
    if result.returncode != 0:
        return None
    try:
        text = result.stdout.decode('utf-8')
    except UnicodeDecodeError:
        return None
    return {name for name in text.split('\0') if name}


def canonical_files(root, errors, tracked=None):
    """Walk explicit roots only. Never follow directory or file symlinks.

    Run-output directories are not descended into; only their tracked files are
    verified. A symlink standing in for such a directory is still refused.
    tracker #214: elsewhere too, only tracked files are verified when git can say
    which those are; when it cannot (tracked is None), every file is, as before.
    """
    files = []
    for area in CANONICAL:
        base = root / area
        if base.is_symlink():
            errors.append('canonical symlink refused: ' + area)
            continue
        if base.is_file():
            files.append(base)
        elif base.is_dir():
            for folder, dirs, names in os.walk(str(base), followlinks=False):
                try:
                    relative = Path(folder).relative_to(root)
                except ValueError:
                    dirs[:] = []
                    continue
                if relative.parts in RUN_OUTPUT_DIRS:
                    if tracked is not None:
                        # Run output is exempt, but a committed file here must
                        # stay visible: only descend-free filtering, not hiding.
                        dirs[:] = []
                        for name in names:
                            if (relative / name).as_posix() not in tracked:
                                continue
                            p = Path(folder) / name
                            if p.is_symlink():
                                errors.append('canonical file symlink refused')
                            elif p.is_file():
                                files.append(p)
                        continue
                    # Tracking state unknown: fall through to the ordinary walk
                    # so a committed file can never become invisible because a
                    # git query failed. Scope must never fail open.
                    pass
                keep = []
                for name in dirs:
                    p = Path(folder) / name
                    if p.is_symlink():
                        errors.append('canonical directory symlink refused')
                    elif (name.casefold() not in BLOCKED
                          and name.casefold() not in SKIPPED_DIRS):
                        keep.append(name)
                dirs[:] = keep
                for name in names:
                    p = Path(folder) / name
                    if tracked is not None and (relative / name).as_posix() not in tracked:
                        # tracker #214: when git can say what it tracks (staged files count),
                        # an untracked file is not repository content: a draft not yet added
                        # cannot fail the check. Unknown tracking state still scans everything.
                        continue
                    if p.is_symlink():
                        errors.append('canonical file symlink refused')
                    elif name != '.DS_Store' and not name.endswith('.pyc'):
                        files.append(p)
    return sorted(files)


def markdown_targets(text):
    # Inline/image links (balanced parentheses) plus reference definitions.
    # Fenced and inline code are not prose links. Titles are not target paths.
    text = re.sub(r'(?ms)^\s*(`{3,}|~{3,}).*?^\s*\1\s*$', '', text)
    text = re.sub(r'`[^`\n]*`', '', text)
    targets = []
    for match in re.finditer(r'!?\[[^\]\n]*\]\(', text):
        start = match.end()
        depth, end = 1, start
        while end < len(text) and depth:
            if text[end] == '(':
                depth += 1
            elif text[end] == ')':
                depth -= 1
            end += 1
        if depth == 0:
            targets.append(text[start:end - 1].strip())
    targets += re.findall(r'(?m)^\s{0,3}\[[^\]]+\]:\s*(.+)$', text)
    for target in targets:
        if target.startswith('<') and '>' in target:
            yield target[1:target.index('>')]
        else:
            yield re.split(r'\s+[\"\'(]', target, maxsplit=1)[0].replace('\\(', '(').replace('\\)', ')')


def verify(root, *, allow_missing_operating_state=False):
    """Missing state is allowed only by explicit synthetic-fixture opt-in.

    This exemption makes no readiness inference and never skips a present state.
    """
    root = Path(root).resolve()
    errors, warnings = [], []
    import operating_state
    try:
        # lstat detects dangling symlinks too; a present unsafe manifest must fail.
        try:
            with operating_state.named_parent(root, operating_state.MANIFEST) as (fd, name):
                os.stat(name, dir_fd=fd, follow_symlinks=False)
        except FileNotFoundError:
            if not allow_missing_operating_state:
                raise ValueError('missing required operating-state manifest')
            warnings.append('synthetic fixture: missing operating state explicitly allowed; no readiness inferred')
        else:
            operating_state.check(root)
    except (ValueError, OSError, UnicodeError, RecursionError):
        errors.append('operating-state validation failed; run python3 tools/operating_state.py check')
    files = canonical_files(root, errors, tracked=tracked_paths(root))
    historical_roots_by_parts = historical_roots(root, errors)
    archive_roots = historical_roots(root, errors, 'unavailable_target_sources')
    for required in ('README.md', 'theory/README.md', 'research/README.md',
                     'sources/catalog.json', 'research/registry.json'):
        try:
            if not local_path(root, required).is_file():
                errors.append('missing required file: ' + required)
        except ValueError:
            errors.append('unsafe required file: ' + required)
    checked_links = historical_links = 0
    historical_files = set()
    recorded_unavailable = 0
    recorded_targets = set()
    try:
        records = unavailable_ledger(root)
    except FileNotFoundError:
        # Independent fixtures may omit the optional ledger. In the real
        # repository its required catalog entry and hash make deletion fail.
        records = []
    except (OSError, ValueError, AttributeError, TypeError, json.JSONDecodeError):
        errors.append('invalid or missing schema: sources/unavailable-targets.json')
        records = []
    seen_records = set()
    for record in records:
        try:
            source = record['source']
            if source in seen_records:
                raise ValueError('duplicate source')
            seen_records.add(source)
            path = local_path(root, source)
            if path.relative_to(root).parts not in archive_roots:
                raise ValueError('source is not an explicitly declared historical file')
            if digest(path) != record['sha256']:
                raise ValueError('source hash')
            targets = record['unavailable_targets']
            if not isinstance(targets, list) or not targets:
                raise ValueError('empty target list')
            expected = {}
            for item in targets:
                target = item['verbatim_target']
                count = item['occurrences']
                if (not isinstance(target, str) or not target or target in expected
                        or not isinstance(count, int) or isinstance(count, bool) or count < 1):
                    raise ValueError('target/count')
                expected[target] = count
            from collections import Counter
            actual = Counter(unavailable_targets(root, path))
            if actual != expected:
                raise ValueError('target availability or count changed')
            recorded_targets.update((path, target) for target in actual)
            recorded_unavailable += sum(actual.values())
        except (OSError, ValueError, AttributeError, TypeError, KeyError):
            errors.append('unavailable-target record mismatch or unsafe source')
    secret_found = False
    for path in files:
        if path.stat().st_size > MAX_FILE:
            if not size_exempt(root, path):
                errors.append('canonical file exceeds scanner size limit')
            continue
        data = path.read_bytes()
        name = path.name.lower()
        # Treat credential filenames conservatively; do not emit the filename.
        sensitive_name = (name in {'id_rsa', 'id_dsa', 'id_ecdsa', 'id_ed25519',
                                  '.env', '.netrc', '.pgpass', 'password', 'passwords',
                                  'passwords.txt', 'credentials.json'}
                          or name.endswith(('.key', '.p12', '.pfx')))
        pem = re.search(rb'-----BEGIN (?:[A-Z0-9]+ )*PRIVATE KEY-----', data)
        assignment = re.search(rb'(?im)^\s*(?:password|passwd|api_key|secret|access_token)\s*[:=]\s*[^\s#]+', data)
        if sensitive_name or pem or assignment:
            secret_found = True
            # Do not send a flagged file through other diagnostics that could
            # echo its filename or content (e.g. a Markdown link target).
            continue
        if path.suffix.lower() != '.md':
            continue
        relative_parts = path.relative_to(root).parts
        if (relative_parts[:len(FROZEN_THEORY_INPUTS)] == FROZEN_THEORY_INPUTS
                or relative_parts[:len(HANDOFF_DOSSIERS)] == HANDOFF_DOSSIERS):
            continue
        text = data.decode('utf-8', errors='replace')
        for target in markdown_targets(text):
            parsed = urlsplit(target)
            if parsed.scheme or parsed.netloc or not parsed.path:
                # file: is a local access attempt, never an exempt remote URL.
                if parsed.scheme.lower() == 'file':
                    errors.append('file URL refused in ' + str(path.relative_to(root)))
                continue
            checked_links += 1
            try:
                value = unquote(parsed.path)
                parent = path.parent.relative_to(root)
                is_historical = any(path.relative_to(root).parts[:len(parts)] == parts
                                    for parts in historical_roots_by_parts)
                if (path, target) in recorded_targets:
                    # Exact target and count matched a hash-bound unavailable
                    # citation record above; it remains explicitly unavailable.
                    pass
                elif is_historical:
                    # Call the ordinary validator for its safety checks and
                    # existence inspection; ignore missing local targets only.
                    # No .arkenos content is read, and unsafe paths still fail.
                    markdown_link_exists(root, parent, target)
                    historical_links += 1
                    historical_files.add(path)
                elif not markdown_link_exists(root, parent, target):
                    errors.append('broken local link in ' + str(path.relative_to(root)))
            except ValueError:
                errors.append('unsafe local link in ' + str(path.relative_to(root)))
    if secret_found:
        errors.append('potential private-key/password file in canonical areas (contents and paths redacted)')

    def load(relative, key):
        try:
            data = json.loads(local_path(root, relative).read_text(encoding='utf-8'))
            if data.get('schema_version') != 1 or not isinstance(data.get(key), list):
                raise ValueError('schema')
            return data[key]
        except (OSError, ValueError, AttributeError):
            errors.append('invalid or missing schema: ' + relative)
            return []

    sources = load('sources/catalog.json', 'sources')
    source_ids = set()
    integrity_snapshots = set()
    for entry in sources:
        if not isinstance(entry, dict):
            errors.append('invalid source entry')
            continue
        sid = entry.get('id')
        if not isinstance(sid, str) or not sid or sid in source_ids:
            errors.append('missing/duplicate source id')
        else:
            source_ids.add(sid)
        if (not all(isinstance(entry.get(k), str) and entry[k] for k in ('kind', 'scope'))
                or not isinstance(entry.get('required'), bool)
                or (('path' in entry) == ('url' in entry))):
            errors.append('invalid source fields')
            continue
        required = entry['required']
        if 'url' in entry:
            if not isinstance(entry['url'], str) or urlsplit(entry['url']).scheme not in ('http', 'https'):
                errors.append('invalid source URL')
            continue
        value = entry['path']
        if not isinstance(value, str) or not value:
            errors.append('invalid source path')
            continue
        if Path(value).is_absolute():
            if required:
                errors.append('required source must be a local workspace snapshot')
            else:
                warnings.append('optional external source root not inspected: ' + str(sid))
            continue
        try:
            target = local_path(root, value)
            if not target.is_file():
                (errors if required else warnings).append('missing source snapshot: ' + str(sid))
                continue
            expected = entry.get('sha256')
            if required and not expected:
                errors.append('required local source needs sha256: ' + str(sid))
            if expected is not None and (not isinstance(expected, str)
                    or not re.fullmatch('[0-9a-f]{64}', expected) or digest(target) != expected):
                errors.append('source snapshot hash mismatch: ' + str(sid))
            if required and isinstance(expected, str) and re.fullmatch('[0-9a-f]{64}', expected) and digest(target) == expected:
                integrity_snapshots.add(target)
        except ValueError:
            errors.append('unsafe source snapshot path')
    if historical_files - integrity_snapshots:
        errors.append('historical-link exemption requires required catalog snapshots with matching sha256')
    for parts in historical_roots_by_parts:
        prefix = len(parts)
        if any(path.relative_to(root).parts[:prefix] == parts
               and path not in integrity_snapshots for path in files):
            errors.append('historical corpus requires hash-verified catalog coverage of every file')
    investigations = load('research/registry.json', 'investigations')
    seen = set()
    for entry in investigations:
        if not isinstance(entry, dict):
            errors.append('invalid investigation entry')
            continue
        ident = entry.get('id')
        if not isinstance(ident, str) or not ident or ident in seen:
            errors.append('missing/duplicate investigation id')
        else:
            seen.add(ident)
        if not all(isinstance(entry.get(k), str) and entry[k]
                   for k in ('title', 'kind', 'status', 'question', 'spec_path')):
            errors.append('invalid investigation fields')
            continue
        for key in ('source_refs', 'methods'):
            if not isinstance(entry.get(key), list) or not all(isinstance(x, str) for x in entry[key]):
                errors.append('invalid investigation ' + key)
        if isinstance(entry.get('source_refs'), list) and any(x not in source_ids for x in entry['source_refs'] if isinstance(x, str)):
            errors.append('unknown investigation source reference')
        try:
            spec_path = local_path(root, entry['spec_path'])
            if not spec_path.is_file():
                raise ValueError('missing investigation spec')
            # An investigation specification can be prose; its linked instrument
            # is independently specified and must never replace the question.
            if spec_path.suffix.lower() == '.json' and not isinstance(json.loads(spec_path.read_text(encoding='utf-8')), dict):
                raise ValueError('JSON spec must be an object')
            study = entry.get('study_id')
            if study is not None:
                from fixtures import STUDIES
                if not isinstance(study, str) or study not in STUDIES:
                    errors.append('unknown registry study_id')
                else:
                    instrument = local_path(root, 'studies/' + study + '/spec.json')
                    spec = json.loads(instrument.read_text(encoding='utf-8'))
                    if not isinstance(spec, dict) or spec.get('schema_version') != 1 or spec.get('id') != study:
                        errors.append('registry instrument spec mismatch')
        except (OSError, ValueError, TypeError):
            errors.append('invalid investigation or instrument spec path/content')
    return {'status': 'failed' if errors else 'passed', 'errors': errors, 'warnings': warnings,
            'metrics': {'canonical_files': len(files), 'local_links': checked_links,
                        'historical_local_links_exempt': historical_links,
                        'recorded_unavailable_local_links': recorded_unavailable,
                        'sources': len(sources), 'investigations': len(investigations)}}


def main(argv=None):
    """Verify and report. Exit 1 on any repository error, 2 on a tool failure.

    Diagnostics name error classes and counts, never offending lines or paths:
    the scanner deliberately redacts credential findings, and echoing filesystem
    errors could disclose sensitive locations.
    """
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', type=Path,
                        default=Path(__file__).absolute().parent.parent)
    parser.add_argument('--json', action='store_true',
                        help='emit the full verification report as JSON')
    args = parser.parse_args(argv)
    try:
        report = verify(args.root)
    except (OSError, UnicodeError, ValueError, RecursionError):
        print('repository: verification could not complete', file=sys.stderr)
        return 2
    if args.json:
        print(json.dumps(report, indent=2, sort_keys=True))
    else:
        counts = {}
        for error in report['errors']:
            # Messages embed only paths; collapse them so output stays bounded.
            key = re.sub(r"'[^']*'", "…", error)
            key = re.sub(r': [^:]*$', ': …', key) if len(report['errors']) > 20 else key
            counts[key] = counts.get(key, 0) + 1
        for key in sorted(counts):
            print(f'repository: {counts[key]} x {key}', file=sys.stderr)
        for warning in report['warnings']:
            print('repository: warning: ' + warning, file=sys.stderr)
        metrics = report['metrics']
        print('repository: ' + report['status'] + ': '
              + f"{len(report['errors'])} errors, "
              + f"{metrics['canonical_files']} canonical files, "
              + f"{metrics['local_links']} local links, "
              + f"{metrics['sources']} sources, "
              + f"{metrics['investigations']} investigations",
              file=sys.stderr if report['errors'] else sys.stdout)
    return 1 if report['errors'] else 0


if __name__ == '__main__':
    sys.exit(main())
