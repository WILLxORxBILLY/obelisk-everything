"""Resolve source candidates for direct Lean imports in each pinned Git tree."""
import argparse
from collections import Counter, defaultdict
from functools import lru_cache
import gzip
import hashlib
import json
import re
from pathlib import Path
import tempfile

from evidence import stream
from intake import ORIGIN, PINS, compressed, dump, git
from kernel import imp, opaque

OID = re.compile(rb'[0-9a-f]{40}')
REGULAR = b'100'
EXTERNAL = {b'Init', b'Lean', b'Std', b'Mathlib'}
COMMENT = re.compile(rb'/-|-/|--')
IMPORT_LINE = re.compile(rb'(?:(?:public|meta)\s+)*import(?:\s|$)')
IDENT = r'(?:«[^»]+»|[^\W\d][\w\']*)'
MODULE = re.compile(IDENT + r'(?:\.' + IDENT + r')*')
COMPONENT = re.compile(IDENT)


def source_imports(data):
    """Read the leading import header, with nested comments and import all."""
    header = []
    depth = 0
    pending_name = False
    for raw_line in data.splitlines():
        chunks = []
        cursor = 0
        while marker := COMMENT.search(raw_line, cursor):
            if not depth:
                chunks.append(raw_line[cursor:marker.start()])
            op = marker.group()
            cursor = marker.end()
            if op == b'/-':
                if not depth:
                    chunks.append(b' ')
                depth += 1
            elif op == b'-/' and depth:
                depth -= 1
            elif op == b'--' and not depth:
                cursor = len(raw_line)
                break
        if not depth:
            chunks.append(raw_line[cursor:])
        line = b''.join(chunks).strip()
        if not line:
            continue
        if line in (b'module', b'prelude') and not pending_name:
            continue
        if IMPORT_LINE.match(line):
            header.append(line)
            pending_name = line.split()[-1] in (b'import', b'all')
        elif pending_name:
            header[-1] += b' ' + line
            pending_name = line == b'all'
        else:
            break
    imports = set()
    for payload in imp.findall(b'\n'.join(header)):
        for name in MODULE.finditer(payload.decode('utf-8', errors='replace')):
            name = name.group()
            if name == 'all':
                continue
            parts = [x.removeprefix('«').removesuffix('»').encode()
                     for x in COMPONENT.findall(name)]
            if parts[0] in EXTERNAL:
                continue
            if any(b'/' in part or part in (b'.', b'..') or b'\0' in part for part in parts):
                continue
            imports.add((name.encode(), b'/'.join(parts) + b'.lean'))
    return tuple(sorted(imports))


def log_history(tips):
    # Keep no-op commits even though only the relevant path deltas are emitted.
    raw = git('--no-lazy-fetch', 'log', '--stdin', '--reverse', '--topo-order',
              '--full-history', '--sparse', '--root', '--diff-merges=first-parent',
              '--format=%%%H %P', '--no-renames', '--no-abbrev', '--raw', '-z',
              '--', ':(icase)*.lean', ':(icase,literal)lean',
              data=('\n'.join(sorted(tips)) + '\n').encode())
    events = []
    changes = None
    paths = {}
    oids = {}
    items = iter(raw.split(b'\0'))
    for item in items:
        token = item.strip()
        if not token:
            continue
        if token.startswith(b'%'):
            commit, *parents = token[1:].split()
            if not OID.fullmatch(commit) or not all(OID.fullmatch(p) for p in parents):
                raise ValueError('Malformed history header')
            changes = []
            events.append((commit, tuple(parents), changes))
        else:
            if changes is None or not token.startswith(b':'):
                raise ValueError('Malformed raw history')
            old_mode, mode, old_oid, oid, status = token[1:].split()
            path = next(items)
            # A pathspec can also match a directory with a Lean-looking name.
            if path.rsplit(b'.', 1)[-1].lower() != b'lean':
                continue
            changes.append((paths.setdefault(path, path), old_mode, mode,
                            oids.setdefault(old_oid, old_oid), oids.setdefault(oid, oid), status))
    return events


def validate_history(events, ledger, history):
    expected_parents = {}
    with gzip.open(history, 'rb') as rows:
        for row in rows:
            commit, _, _, _, parents = row.rstrip(b'\n').split(b'\t')
            expected_parents[commit] = tuple(parents.split(b',')) if parents else ()
    observed_parents = {commit: parents for commit, parents, _ in events}
    if len(observed_parents) != len(events) or observed_parents != expected_parents:
        raise ValueError('History graph differs from the pinned census')
    old = set()
    expected_blobs = set()
    with gzip.open(ledger, 'rb') as rows:
        for row in rows:
            *delta, kind = row.rstrip(b'\n').split(b'\t')
            if kind != b'lean':
                continue
            old.add(tuple(delta))
            mode, oid = delta[2], delta[4]
            if mode.startswith(REGULAR):
                expected_blobs.add(oid.decode())
    seen = {(commit, *record[1:]) for commit, _, deltas in events for record in deltas}
    if seen != old:
        raise ValueError('Lean history deltas differ from lineage')
    observed = {row[4].decode() for _, _, rows in events for row in rows
                if row[2].startswith(REGULAR)}
    if observed != expected_blobs:
        raise ValueError('Lean blob set differs from lineage')
    return observed


@lru_cache(None)
def ancestors(path):
    folders = path.split(b'/')[:-1]
    return tuple(b'/'.join(folders[:n]) + b'/' for n in range(len(folders), 0, -1)) + (b'',)


def location_index(events, imports):
    # Import names are keyed by their Lean suffix. The original text is hashed
    # on output, including where multiple equivalent spellings share a suffix.
    module_suffixes = {suffix for names in imports.values() for _, suffix in names}
    destinations = defaultdict(set)
    sources = defaultdict(set)
    path_suffixes = {}
    for _, _, delta in events:
        for path, _, mode, _, oid, _ in delta:
            if path not in path_suffixes:
                parts = path.split(b'/')
                matches = {b'/'.join(parts[i:]) for i in range(len(parts))}
                path_suffixes[path] = tuple(sorted(matches & module_suffixes))
                for suffix in path_suffixes[path]:
                    destinations[suffix].add(path)
            if mode.startswith(REGULAR):
                for _, suffix in imports[oid]:
                    sources[suffix].add(path)
    return (path_suffixes, {key:tuple(sorted(value)) for key,value in destinations.items()},
            {key:tuple(sorted(value)) for key,value in sources.items()})


def resolve(path, suffix, tree, destinations):
    for folder in ancestors(path):
        target = folder + suffix
        if target in tree:
            return 'ancestor', ((target,tree[target][1]),)
    matches = tuple((target,tree[target][1]) for target in destinations.get(suffix, ())
                    if target in tree)
    if not matches:
        return 'missing', ()
    return ('suffix' if len(matches) == 1 else 'ambiguous'), matches


def edges(path, location, tree, imports, destinations):
    if not location:
        return ()
    return tuple((name, *resolve(path, suffix, tree, destinations))
                 for name, suffix in imports[location[1]])


@lru_cache(maxsize=40000)
def key(text):
    return opaque(text)


def small_json(value):
    return json.dumps(value, separators=(',', ':'))


def route_rows(events, imports, report):
    path_suffixes, destinations, references = location_index(events, imports)
    uses = Counter(parents[0] for _, parents, _ in events if parents)
    snapshots = {}
    events_total = Counter()
    states = Counter()
    routed = set()
    complete = set()
    incomplete = set()
    routed_with_import = set()
    latest = {}
    peak_frontier = 0

    for commit, parents, changes in events:
        if parents:
            parent = parents[0]
            previous = snapshots[parent]
            uses[parent] -= 1
            if not uses[parent]:
                snapshots.pop(parent)
        else:
            parent = b'-'
            previous = {}

        changed = {row[0] for row in changes}
        affected = changed.copy()
        suffixes = {suffix for path in changed for suffix in path_suffixes[path]}
        for suffix in suffixes:
            for user in references[suffix]:
                if user in previous and any(s == suffix for _,s in imports[previous[user][1]]):
                    affected.add(user)
        # Keep only what will be used after mutating the first-parent snapshot.
        prior = {}
        for path in affected - changed:
            location = previous[path]
            prior[path] = edges(path, location, previous, imports, destinations)

        # Reuse a parent dictionary after its final child instead of copying
        # unchanged repository trees for the whole ancestry.
        current = previous.copy() if parents and uses[parent] else previous
        deltas = {}
        for path, old_mode, mode, old_oid, oid, status in changes:
            if old_mode.startswith(REGULAR):
                if current.pop(path, None) != (old_mode, old_oid):
                    raise ValueError('Incorrect first-parent path state')
            elif path in current:
                raise ValueError('Incorrect first-parent add state')
            if mode.startswith(REGULAR):
                current[path] = (mode,oid)
            deltas[path] = (old_mode,mode,old_oid,oid,status)
        if uses[commit]:
            snapshots[commit] = current
            peak_frontier = max(peak_frontier,len(snapshots))

        for path in sorted(affected):
            location = current.get(path)
            local_edges = edges(path, location, current, imports, destinations)
            if path in deltas:
                before, after, old, new, status = deltas[path]
                event = 'file'
            else:
                if prior[path] == local_edges:
                    continue
                before, old = current[path]
                after, new = before, old
                status = b'-'
                event = 'context'
            events_total[event] += 1
            if location:
                source = location[1].decode()
                routed.add(source)
                if local_edges:
                    routed_with_import.add(source)
                    if all(state in ('ancestor', 'suffix') for _, state, _ in local_edges):
                        complete.add(source)
                        latest[source] = [commit.decode(), key(path)]
                    else:
                        incomplete.add(source)
            states.update(state for _,state,_ in local_edges)
            yield [commit.decode(),parent.decode(),key(path),event,status.decode(),
                   before.decode(),after.decode(),old.decode(),new.decode(),
                   small_json([[key(name),state,[[key(p),o.decode()] for p,o in candidates]]
                               for name,state,candidates in local_edges])]
    report.update(events=events_total, imports=states, source_objects=len(routed),
                  project_import_sources=len(routed_with_import),
                  fully_resolved_somewhere=len(complete),
                  always_unresolved=len(routed_with_import - complete),
                  resolution_depends_on_context=len(complete & incomplete),
                  peak_live_snapshots=peak_frontier)
    report['_candidate_examples'] = latest
    if len(routed) != len(imports) or snapshots:
        raise ValueError('Incomplete source coverage or unreleased tree state')


def correlate_batch(path, candidates):
    totals = Counter()
    examples = {}
    if not path.is_file():
        return totals, examples
    with gzip.open(path, 'rt') as rows:
        for line in rows:
            oid, earlier, _, outcome, _ = line.rstrip('\n').split('\t')
            if oid not in candidates:
                continue
            totals[outcome] += 1
            # Publish at most five opaque examples per relevant category.
            if outcome in ('error', 'pending', 'project', 'review'):
                cases = examples.setdefault(outcome, [])
                if len(cases) < 5:
                    cases.append([oid,*candidates[oid]])
    return totals, examples


def hydrate(ids):
    """Retrieve only missing Lean blobs from the existing partial clone origin."""
    listed = git('--no-lazy-fetch', 'cat-file', '--batch-check=%(objectname) %(objecttype)',
                 data=('\n'.join(sorted(ids)) + '\n').encode())
    missing = [line.split()[0] for line in listed.splitlines() if line.endswith(b' missing')]
    if not missing:
        return
    if git('remote', 'get-url', 'origin').decode().strip().removesuffix('.git').lower() != ORIGIN.lower():
        raise ValueError('Lean object hydration requires the verified public origin')
    for start in range(0,len(missing),128):
        git('-c', 'fetch.negotiationAlgorithm=noop', 'fetch', '--filter=blob:none',
            '--quiet', '--no-tags', '--no-write-fetch-head', '--refmap=', '--stdin', 'origin',
            data=b'\n'.join(missing[start:start+128]) + b'\n')


def generate(directory, fetch_missing=False):
    manifest_file = directory/'manifest.json'
    manifest_data = manifest_file.read_bytes()
    manifest = json.loads(manifest_data)
    lineage = json.loads((directory/'lineage.json').read_text())
    if manifest['cutoff_utc'] != lineage['cutoff']:
        raise ValueError('Manifest and lineage cutoffs differ')
    ledger_file = directory/'lineage.tsv.gz'
    lineage_hash = hashlib.sha256(ledger_file.read_bytes()).hexdigest()
    if lineage_hash != lineage['sha256']:
        raise ValueError('Lineage checksum differs from the pinned inventory')
    tips = {obj['peeled'] for obj in manifest['refs'].values() if obj['kind'] == 'commit'}
    events = log_history(tips)
    ids = validate_history(events, ledger_file, directory/'history.tsv.gz')
    if fetch_missing:
        hydrate(ids)
    imports = {oid.encode(): source_imports(data) for oid,data in stream(ids)}
    report = {
        'cutoff': manifest['cutoff_utc'],
        'commits': len(events),
        'manifest_sha256': hashlib.sha256(manifest_data).hexdigest(),
        'lineage_sha256': lineage['sha256'],
        'columns': ['commit', 'first_parent', 'path_key', 'event', 'status',
                    'old_mode', 'new_mode', 'old_oid', 'new_oid', 'import_routes'],
        'scope': 'Direct source import candidates from the pinned regular Lean trees. This is not a build or proof receipt.',
    }
    batch = directory.parent/'batch.tsv.gz'
    if batch.is_file():
        report['batch_sha256'] = hashlib.sha256(batch.read_bytes()).hexdigest()
    with tempfile.TemporaryDirectory(dir=directory) as folder:
        data = Path(folder)/'module-routes.tsv.gz'
        meta = Path(folder)/'module-routes.json'
        report['sha256'] = compressed(data, route_rows(events, imports, report))
        candidates = report.pop('_candidate_examples')
        if batch.is_file():
            totals, examples = correlate_batch(batch,candidates)
            report['earlier_batch_outcomes_with_resolved_imports'] = totals
            report['earlier_batch_candidate_examples'] = examples
        if (manifest_file.read_bytes() != manifest_data or
                json.loads((directory/'lineage.json').read_text()) != lineage or
                hashlib.sha256(ledger_file.read_bytes()).hexdigest() != lineage_hash):
            raise ValueError('Source cutoff advanced while resolving modules')
        if batch.is_file() and hashlib.sha256(batch.read_bytes()).hexdigest() != report['batch_sha256']:
            raise ValueError('Batch receipts changed while resolving modules')
        dump(meta,report)
        data.replace(directory/data.name)
        meta.replace(directory/meta.name)
    print(json.dumps(report,indent=2,sort_keys=True))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', type=Path, default=PINS/'current', nargs='?')
    parser.add_argument('--fetch-missing', action='store_true', help='hydrate only missing Lean blobs from the verified origin')
    args = parser.parse_args()
    generate(args.directory, args.fetch_missing)
