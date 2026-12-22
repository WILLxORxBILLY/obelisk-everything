#!/usr/bin/env python3
"""Read-only retained-history accounting. Standard library; never follows symlinks.

scan --source-root ROOT --output NEW_DIRECTORY [--previous MANIFEST]
check --snapshot DIRECTORY [--source-root ROOT]
render-index --snapshot DIRECTORY [--output NEW_FILE]

Snapshots are exclusive-create, not updated in place. Text is historical evidence,
not current authority. User role does not authenticate a human. Unknown branches,
context edits and malformed/duplicate-key lines remain explicit uncertainties.
"""
import argparse
import collections
import datetime
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import sys

LIMIT = 25000
KNOWN_TYPES = {'session', 'session_info', 'message', 'custom_message', 'custom',
               'compaction', 'context_edit', 'model_change', 'thinking_level_change'}
KNOWN_AGENTS = {'optimus', 'alpha-trion', 'amalgamous-prime', 'blackout', 'megatron',
                'onyx-prime', 'prowl', 'quintus-prime', 'ratchet', 'soundwave',
                'starscream', 'arcee', 'mainframe', 'rewind', 'shockwave',
                'skyfire', 'solus-prime', 'vector-prime', 'wheeljack'}
# scan writes 2; check reads what this tool has written, so the existing v1 snapshots stay readable.
SUPPORTED_SCHEMA_VERSIONS = (1, 2)
SENSITIVE_RX = re.compile(r'-----BEGIN (?:[A-Z0-9 ]*PRIVATE KEY|PGP PRIVATE KEY BLOCK)-----[\s\S]*?(?:-----END [A-Z0-9 ]+-----|$)|\b(?:sk-[A-Za-z0-9_-]{16,}|AKIA[A-Z0-9]{16}|gh[pousr]_[A-Za-z0-9]{20,})\b|(?im:(?:password|passwd|api[_ -]?key|access[_ -]?token|secret[_ -]?key)\s*[:=]\s*[\"\']?[^\s\"\'<>]{6,})')


def digest(data):
    return hashlib.sha256(data).hexdigest()


def safe(text):
    return SENSITIVE_RX.subn('[REDACTED: credential/private-key pattern]', text)


def bounded_path(root, name):
    """Reject traversal and every symlink component before reading snapshot paths."""
    rel = Path(name)
    if rel.is_absolute() or '..' in rel.parts:
        raise ValueError('unsafe relative path')
    target = Path(root)
    if target.is_symlink():
        raise ValueError('symlink root rejected')
    for part in rel.parts:
        target = target / part
        if target.is_symlink():
            raise ValueError('symlink path rejected')
    return target


def visible_fields(obj, mode):
    """Allowlisted fields, also used by the independent source-prefix audit."""
    if not isinstance(obj, dict):
        return
    if mode == 'run':
        for field in ('task', 'output'):
            if isinstance(obj.get(field), str):
                yield field, obj[field], 'generated' if field == 'task' else 'assistant'
    elif obj.get('type') == 'message':
        msg = obj.get('message', {})
        if not isinstance(msg, dict) or msg.get('role') not in ('user', 'assistant'):
            return
        content = msg.get('content')
        if isinstance(content, list):
            for i, item in enumerate(content):
                if isinstance(item, dict) and item.get('type') == 'text' and isinstance(item.get('text'), str):
                    yield f'content-{i}', item['text'], msg['role']
    elif obj.get('type') == 'custom_message' and obj.get('display') is True:
        content = obj.get('content')
        if isinstance(content, str):
            yield 'custom-content', content, 'generated'
        elif isinstance(content, list):
            for i, item in enumerate(content):
                if isinstance(item, dict) and item.get('type') == 'text' and isinstance(item.get('text'), str):
                    yield f'custom-content-{i}', item['text'], 'generated'


def dump(path, value):
    with Path(path).open('x', encoding='utf-8') as f:
        json.dump(value, f, ensure_ascii=False, indent=2)
        f.write('\n')


def load(path):
    return json.loads(Path(path).read_text(encoding='utf-8'))


def unique_pairs(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError('duplicate_json_key')
        result[key] = value
    return result


def discover(root):
    """Only root JSONL and specialists' session trees / _runs JSON records."""
    found = []
    def walk(folder, mode):
        for base, dirs, files in os.walk(folder, followlinks=False):
            dirs[:] = sorted(d for d in dirs if not (Path(base) / d).is_symlink())
            for name in sorted(files):
                p = Path(base) / name
                if name.endswith('.jsonl') and not p.is_symlink():
                    found.append((p, mode))
    for p in sorted(root.iterdir()):
        if p.is_file() and not p.is_symlink() and p.suffix == '.jsonl':
            found.append((p, 'excluded_usage_ledger' if p.name == '_ledger.jsonl' else 'session'))
    specialists = root / 'specialists'
    if specialists.is_dir() and not specialists.is_symlink():
        for base, dirs, files in os.walk(specialists, followlinks=False):
            dirs[:] = sorted(d for d in dirs if not (Path(base) / d).is_symlink())
            if Path(base).name == 'sessions':
                walk(Path(base), 'specialist_session'); dirs[:] = []
            elif Path(base).name == '_runs':
                for name in sorted(files):
                    p = Path(base) / name
                    if p.suffix == '.json' and not p.is_symlink():
                        found.append((p, 'run'))
                dirs[:] = []
    return sorted(found)


def kind_for(session_id, mode):
    if mode != 'session':
        return mode
    for marker in ('issue', 'task', 'page', 'channel'):
        if re.search(r'(?:^|[_-])' + marker + r'(?:[_-]|$)', session_id):
            return marker
    return 'main_chat_authorship_unverified'


def delta(previous, sources):
    old = {s['path']: s for s in previous['sources']}
    new = {s['path']: s for s in sources}
    return { 'missing': sorted(old.keys() - new.keys()),
             'new': sorted(new.keys() - old.keys()),
             'changed': sorted(p for p in old.keys() & new.keys() if
                               (old[p]['size'], old[p]['sha256']) != (new[p]['size'], new[p]['sha256'])),
             'unchanged': sorted(p for p in old.keys() & new.keys() if
                                 (old[p]['size'], old[p]['sha256']) == (new[p]['size'], new[p]['sha256'])) }


def real_dir(path, label):
    """Reject symlink roots and swapped symlink ancestors (fail loudly, never follow).

    Pure operator aliases that only prepend components when resolved (such as
    macOS /var -> /private/var) are tolerated; any alias that removes or
    replaces a path component silently retargets the tree and is refused.
    """
    lex = Path(path).absolute()
    if lex.is_symlink() or not lex.is_dir():
        raise ValueError(label + ' must be a real directory')
    resolved = lex.resolve()
    if resolved != lex and not str(resolved).endswith(str(lex)):
        raise ValueError(label + ' has symlink ancestor resolving to: ' + str(resolved))
    # A suffix match alone is not proof of a pure prefix alias: an ancestor link to a
    # replica at <elsewhere>/<same lexical path> also ends with the lexical string.
    # Walk every component; only a top-level link resolving to <prefix>/<same name>
    # (e.g. /var -> /private/var) may prepend. Any other symlink ancestor is refused.
    real = Path(lex.anchor)
    for part in lex.parts[1:]:
        candidate = real / part
        if part == '..':
            real = real.parent
            continue
        if candidate.is_symlink():
            target = candidate.resolve()
            if real != Path(lex.anchor) or target.name != part:
                raise ValueError(label + ' has symlink ancestor resolving to: ' + str(target))
            real = target
        else:
            real = candidate
    if real.resolve() != resolved:
        raise ValueError(label + ' has symlink ancestor resolving to: ' + str(resolved))
    return lex


def scan(root, output, previous=None, chunk_chars=LIMIT):
    root, output = real_dir(root, 'source root'), Path(output)
    if chunk_chars < 256 or chunk_chars > LIMIT:
        raise ValueError('chunk size must be 256..25000')
    if root == output.absolute() or root in output.absolute().parents:
        raise ValueError('output must be outside read-only source root')
    # Containment must also hold once symlinks are followed on every component, so a
    # symlinked output ancestor cannot smuggle the snapshot into the read-only root.
    # An output that merely lives under a symlinked path outside the root stays legal,
    # and a pure prefix alias such as macOS /var -> /private/var remains tolerated.
    resolved_output, resolved_root = output.resolve(), root.resolve()
    if resolved_root == resolved_output or resolved_root in resolved_output.parents:
        raise ValueError('output must be outside read-only source root')
    # A prior manifest is only comparable against the root it was recorded from; a
    # cross-root comparison would class unrelated files as changed/missing history.
    if previous:
        prior_root = load(previous).get('source_root')
        if not isinstance(prior_root, str) or Path(prior_root).resolve() != root.resolve():
            raise ValueError('previous manifest source root differs from source root: ' +
                             str(prior_root) + ' vs ' + str(root))
    output.mkdir(parents=True, exist_ok=False)
    try:
        return _scan_into(root, output, previous, chunk_chars)
    except BaseException:
        # A failed scan must not poison the output path: drop the partial snapshot.
        shutil.rmtree(output, ignore_errors=True)
        raise


def _scan_into(root, output, previous=None, chunk_chars=LIMIT):
    started = datetime.datetime.now(datetime.timezone.utc).isoformat()
    # Capture denominator and byte cutoffs before any parsing.
    inputs = [(p, mode, p.stat().st_size) for p, mode in discover(root)]
    dump(output / 'config.json', dict(source_root=str(root), started_at=started,
         chunk_chars=chunk_chars, previous=str(previous) if previous else None,
         expectation='Every captured source byte hashed; every allowlisted visible text field mapped to bounded packets or explicit exclusion; no authority or authorship inferred.'))
    sources, records, chunks = [], [], []
    text_seen = collections.defaultdict(list)
    old = load(previous) if previous else None
    old_by_path = {s['path']: s for s in old['sources']} if old else {}
    (output / 'packets').mkdir()
    for source_no, (path, mode, size) in enumerate(inputs):
        relative = path.relative_to(root).as_posix()
        entry = dict(path=relative, size=size, mode=mode, parsed=0, malformed=0,
                     exclusions=[], types={}, session_id=None, title=None, agent=None,
                     kind=mode, visible_records=0, text_fields=0, redactions=0)
        if 'specialists/' in relative and '/sessions/' in relative:
            entry['agent'] = relative.split('/sessions/')[0].split('/')[-1]
        if entry['agent'] is None:
            for agent in sorted(KNOWN_AGENTS, key=len, reverse=True):
                if path.stem.endswith(('_' + agent, '-' + agent)):
                    entry['agent'] = agent
                    break
        entry['agent_basis'] = 'path/run metadata; not human identity' if entry['agent'] else 'unavailable'
        hasher = hashlib.sha256(); nodes = {}; last_id = None; local_records = []; ids = collections.Counter()
        line_hash = None
        prefix_hasher = hashlib.sha256()
        prefix_left = old_by_path[relative]['size'] if relative in old_by_path else 0
        def exclude(line, reason, count=1):
            entry['exclusions'].append(dict(line=line, reason=reason, count=count))
        def emit(text, obj, line, field, role):
            if not isinstance(text, str):
                exclude(line, 'non_string_visible_field'); return
            entry['text_fields'] += 1
            clean, redactions = safe(text)
            entry['redactions'] += redactions
            if redactions:
                entry['exclusions'].append(dict(line=line, field=field, reason='credential/private-key pattern redacted', count=redactions))
            rid = f's{source_no:04d}-l{line}-{field}'
            rec = dict(record=rid, source=relative, line=line, message_id=obj.get('id'),
                       parent_id=obj.get('parentId'), source_line_sha256=line_hash, field=field, role=role,
                       attribution=('generated/system' if role == 'generated' else
                                    'assistant/agent' if role == 'assistant' else 'user-role; human identity unverified'),
                       sha256=digest(text.encode('utf-8')), safe_sha256=digest(clean.encode('utf-8')),
                       chars=len(clean), redactions=redactions, chunks=[], branch='unknown')
            text_seen[rec['sha256']].append(rid)
            # Empty text is still one accounted field.
            for part, offset in enumerate(range(0, max(1, len(clean)), chunk_chars)):
                name = f'packets/{rid}-{part:04d}.json'
                packet = dict(record=rid, source=relative, line=line, message_id=obj.get('id'),
                              field=field, role=role, attribution=rec['attribution'],
                              offset=offset, text=clean[offset:offset+chunk_chars])
                dump(output / name, packet)
                md = name[:-5] + '.md'
                with (output / md).open('x', encoding='utf-8') as f:
                    f.write(f'# Historical text · {rid} · part {part}\n\nSource: {relative}:{line}; field: {field}; {rec["attribution"]}. Not current authority.\n\n')
                    f.write(packet['text']); f.write('\n')
                rec['chunks'].append(name)
                chunks.append(dict(path=name, md=md, sha256=digest((output / name).read_bytes()),
                                   md_sha256=digest((output / md).read_bytes()), chars=len(packet['text'])))
            records.append(rec); local_records.append(rec)
            entry['visible_records'] += 1
        def process(obj, line):
            nonlocal last_id
            if not isinstance(obj, dict):
                exclude(line, 'non_object_json'); return
            raw_type = obj.get('type')
            typ = raw_type if isinstance(raw_type, str) and raw_type in KNOWN_TYPES else 'unknown'
            entry['types'][typ] = entry['types'].get(typ, 0) + 1
            ident = obj.get('id')
            parent = obj.get('parentId')
            if isinstance(ident, str):
                ids[ident] += 1; nodes[ident] = parent if isinstance(parent, str) else None; last_id = ident
            if (ident is not None and not isinstance(ident, str)) or (parent is not None and not isinstance(parent, str)):
                exclude(line, 'non_string_id_or_parent_excluded_from_ancestry')
            if typ == 'session':
                if isinstance(ident, str) or ident is None:
                    entry['session_id'] = ident
                else:
                    # Counted reason, not a crash: a non-string id cannot drive kind_for().
                    exclude(line, 'non_string_session_id')
            elif typ == 'session_info':
                name = obj.get('name')
                if isinstance(name, str):
                    entry['title'], n = safe(name)
                    if n:
                        entry['redactions'] += n
                        exclude(line, 'title credential pattern redacted', n)
            elif typ == 'message':
                msg = obj.get('message', {})
                if not isinstance(msg, dict): exclude(line, 'invalid_message'); return
                role = msg.get('role'); content = msg.get('content', [])
                if role not in ('user', 'assistant'):
                    exclude(line, 'non_visible_role'); return
                if isinstance(content, list):
                    for i, item in enumerate(content):
                        if isinstance(item, dict) and item.get('type') == 'text':
                            emit(item.get('text'), obj, line, f'content-{i}', role)
                        else: exclude(line, 'non_text_content_block')
                else: exclude(line, 'invalid_content')
            elif typ == 'custom_message' and obj.get('display') is True:
                content = obj.get('content')
                if isinstance(content, str): emit(content, obj, line, 'custom-content', 'generated')
                elif isinstance(content, list):
                    for i, item in enumerate(content):
                        if isinstance(item, dict) and item.get('type') == 'text':
                            emit(item.get('text'), obj, line, f'custom-content-{i}', 'generated')
                        else: exclude(line, 'non_text_custom_block')
                else: exclude(line, 'invalid_custom_content')
            else:
                exclude(line, 'non_visible_record:' + str(typ))
        with path.open('rb') as f:
            remaining = size; line = 0
            if mode == 'run':
                raw = f.read(size); hasher.update(raw); remaining -= len(raw)
                take = min(len(raw), prefix_left); prefix_hasher.update(raw[:take]); prefix_left -= take
                line_hash = digest(raw)
                try:
                    obj = json.loads(raw.decode('utf-8'), object_pairs_hook=unique_pairs)
                    if not isinstance(obj, dict): raise ValueError('non_object_json')
                    entry['parsed'] = 1
                    entry['agent'] = obj.get('agentId'); entry['session_id'] = obj.get('sessionId')
                    entry['session_file'] = obj.get('sessionFile'); entry['output_truncated'] = obj.get('outputTruncated')
                    for field in ('task', 'output'):
                        if isinstance(obj.get(field), str): emit(obj[field], {}, 1, field, 'generated' if field == 'task' else 'assistant')
                    exclude(1, 'run nonallowlisted fields excluded')
                except (ValueError, UnicodeError):
                    entry['malformed'] += 1; exclude(1, 'malformed_or_duplicate_key_run')
            else:
                while remaining:
                    raw = f.readline(remaining)
                    if not raw: break
                    remaining -= len(raw); hasher.update(raw); line += 1
                    line_hash = digest(raw)
                    take = min(len(raw), prefix_left); prefix_hasher.update(raw[:take]); prefix_left -= take
                    if mode == 'excluded_usage_ledger': continue
                    try:
                        obj = json.loads(raw.decode('utf-8'), object_pairs_hook=unique_pairs)
                    except (ValueError, UnicodeError) as exc:
                        entry['malformed'] += 1
                        exclude(line, 'duplicate_json_key' if str(exc) == 'duplicate_json_key' else
                                'malformed_utf8_or_json' + ('_cutoff_tail' if not raw.endswith(b'\n') else ''))
                        continue
                    entry['parsed'] += 1; process(obj, line)
                if mode == 'excluded_usage_ledger': exclude(None, 'usage ledger content excluded', line)
            if remaining: raise ValueError('source shrank while reading: ' + relative)
        entry['sha256'] = hasher.hexdigest()
        if old:
            prior = old_by_path.get(relative)
            if prior is None:
                entry['change_class'] = 'new_source'
            elif (prior['size'], prior['sha256']) == (entry['size'], entry['sha256']):
                entry['change_class'] = 'unchanged'
            elif (entry['size'] >= prior['size'] and not prefix_left and
                  prefix_hasher.hexdigest() == prior['sha256']):
                entry['change_class'] = 'appended_prefix_preserved'
            else:
                entry['change_class'] = 'changed_prior_bytes'
        entry['kind'] = kind_for(entry['session_id'] or path.stem, mode)
        entry['duplicate_message_ids'] = sorted(k for k, n in ids.items() if n > 1)
        chain = set(); cursor = last_id
        while cursor in nodes and cursor not in chain:
            chain.add(cursor); cursor = nodes[cursor]
        entry['branch_limit'] = 'Last retained node ancestry only; not UI current-branch/deletion/reset authority. Context edits not applied.'
        for rec in local_records:
            mid = rec['message_id'] if isinstance(rec['message_id'], str) else None
            rec['branch'] = ('duplicate_id_uncertain' if mid is not None and mid in entry['duplicate_message_ids'] else
                             'last_retained_ancestry_candidate' if mid is not None and mid in chain else
                             'offbranch_or_unknown_historical')
            rec['kind'] = entry['kind']; rec['agent'] = entry['agent']
        sources.append(entry)
    manifest = dict(schema_version=2, source_root=str(root), cutoff_started_at=started,
                    finished_at=datetime.datetime.now(datetime.timezone.utc).isoformat(),
                    limits=['Retained bytes only, not deleted or unretained history.',
                            'Role user is not proof of Will authorship; main chats separate from generated/task/issue/page/channel.',
                            'Branch is a candidate ancestry, not runtime current state; all retained variants preserved.',
                            'Pattern redaction is conservative, not a guarantee of detecting every possible secret.',
                            'Record and session identifiers are structural locators exported verbatim from source bytes; redaction applies to visible text and titles only.',
                            'Malformed/duplicate-key lines excluded with locators, never silently interpreted.'],
                    sources=sources, records=records, chunks=chunks,
                    duplicate_text_groups=[v for v in text_seen.values() if len(v) > 1])
    manifest['totals'] = dict(sources=len(sources), bytes=sum(s['size'] for s in sources),
         parsed=sum(s['parsed'] for s in sources), malformed=sum(s['malformed'] for s in sources),
         visible_records=len(records), packets=len(chunks), redactions=sum(s['redactions'] for s in sources))
    if old:
        d = delta(old, sources)
        manifest['delta'] = d
        old_recs, new_recs = {}, {}
        for r in old['records']: old_recs.setdefault(r['source'], []).append(r['record'])
        for r in records: new_recs.setdefault(r['source'], []).append(r['record'])
        cls = {s['path']: s['change_class'] for s in sources}
        manifest['record_delta'] = dict(
            pending_reconciliation=True, adopted=False,
            semantics=('Every listed record is pending renewed reconciliation and is never '
                       'auto-adopted into authority or decisions; the prior snapshot remains append-only and unchanged.'),
            new_sources_new_records=[dict(source=p, records=new_recs.get(p, [])) for p in d['new']],
            missing_sources_missing_records=[dict(source=p, records=old_recs.get(p, [])) for p in d['missing']],
            changed_sources_records_pending=[dict(source=p, change_class=cls[p],
                prior_records=old_recs.get(p, []), current_records=new_recs.get(p, [])) for p in d['changed']])
    dump(output / 'manifest.json', manifest)
    render_index(output, output / 'INDEX.md')
    dump(output / 'events.json', [{'event':'snapshot_complete', 'at':manifest['finished_at'], 'totals':manifest['totals']}])
    return manifest


def render_index(snapshot, target):
    m = load(Path(snapshot) / 'manifest.json')
    lines = ['# Retained history inventory', '', 'Historical evidence only; not current authority or authenticated human authorship.', '',
             'Cutoff: ' + m['cutoff_started_at'], '', 'Totals: ' + json.dumps(m['totals']), '',
             'Read JSON/Markdown packets in manifest record order. All fields have exact source line, message and text hash.', '',
             '| Source | Kind | Agent | Parsed / malformed | Visible fields |', '|---|---|---|---|---|']
    for s in m['sources']:
        lines.append(f'| {s["path"]} | {s["kind"]} | {s["agent"] or "unverified"} | {s["parsed"]} / {s["malformed"]} | {s["visible_records"]} |')
    lines += ['', '## Reading packets', '']
    for r in m['records']:
        lines.append(f'- {r["source"]}:{r["line"]} · {r["field"]} · {r["attribution"]} · {r["branch"]}: ' +
                     ' '.join(f'[{i+1}]({p[:-5]}.md)' for i,p in enumerate(r['chunks'])))
    lines += ['', '## Limits', ''] + ['- ' + v for v in m['limits']]
    with Path(target).open('x', encoding='utf-8') as f: f.write('\n'.join(lines) + '\n')


def audit_prefix(root, source, records):
    """Re-read exactly the captured byte prefix; enumerate fields independently.

    Appends after cutoff are drift, not failures. Mutations within the captured
    prefix fail. No text or provider fields leave this audit.
    """
    expected = {(r['line'], r['field']): r for r in records}
    seen = set(); errors = []; parsed = malformed = 0
    h = hashlib.sha256(); path = bounded_path(root, source['path'])
    remaining = source['size']; line = 0
    with path.open('rb') as f:
        while remaining:
            raw = f.read(remaining) if source['mode'] == 'run' else f.readline(remaining)
            if not raw: break
            remaining -= len(raw); h.update(raw); line += 1
            if source['mode'] == 'excluded_usage_ledger': continue
            try:
                obj = json.loads(raw.decode('utf-8'), object_pairs_hook=unique_pairs)
                if source['mode'] == 'run' and not isinstance(obj, dict):
                    raise ValueError('non_object_json')
            except (ValueError, UnicodeError):
                malformed += 1; continue
            parsed += 1
            for field, text, role in visible_fields(obj, source['mode']):
                key = (line, field); seen.add(key); rec = expected.get(key)
                clean, redactions = safe(text)
                ident = obj.get('id') if source['mode'] != 'run' else None
                if not rec:
                    errors.append('source visible field omitted: ' + source['path'] + ':' + str(line) + ':' + field)
                elif (rec['sha256'] != digest(text.encode('utf-8')) or
                      rec['safe_sha256'] != digest(clean.encode('utf-8')) or
                      rec['redactions'] != redactions or rec['message_id'] != ident or
                      rec['role'] != role or (rec.get('source_line_sha256') is not None and
                                             rec['source_line_sha256'] != digest(raw))):
                    errors.append('source field mismatch: ' + source['path'] + ':' + str(line) + ':' + field)
    prefix_intact = not remaining and h.hexdigest() == source['sha256']
    if not prefix_intact:
        errors.append('captured source prefix changed: ' + source['path'])
    if parsed != source['parsed'] or malformed != source['malformed']:
        errors.append('source parse accounting mismatch: ' + source['path'])
    if seen != set(expected): errors.append('source field denominator mismatch: ' + source['path'])
    return dict(errors=errors, prefix_intact=prefix_intact)


def check(snapshot, source_root=None):
    snapshot = real_dir(snapshot, 'snapshot'); m = load(snapshot / 'manifest.json'); errors = []
    version = m.get('schema_version')
    if type(version) is not int or version not in SUPPORTED_SCHEMA_VERSIONS:
        raise ValueError('unsupported manifest schema_version: ' + json.dumps(version) +
                         '; supported: ' + ', '.join(map(str, SUPPORTED_SCHEMA_VERSIONS)))
    mapping = {c['path']: c for c in m['chunks']}; used = []
    if len(mapping) != len(m['chunks']): errors.append('duplicate packet paths')
    for r in m['records']:
        parts = []; offset = 0
        for name in r['chunks']:
            used.append(name); c = mapping.get(name)
            if not c: errors.append('unmapped packet: ' + name); continue
            p = load(bounded_path(snapshot, name))
            if (p['offset'] != offset or any(p[k] != r[k] for k in
                    ('record', 'source', 'line', 'message_id', 'field', 'role', 'attribution'))):
                errors.append('packet locator mismatch: ' + name)
            if len(p['text']) > LIMIT or len(p['text']) != c['chars']:
                errors.append('packet size mismatch: ' + name)
            for file, key in ((name, 'sha256'), (c['md'], 'md_sha256')):
                if digest(bounded_path(snapshot, file).read_bytes()) != c[key]: errors.append('packet hash mismatch: ' + file)
            parts.append(p['text']); offset += len(p['text'])
        if digest(''.join(parts).encode('utf-8')) != r['safe_sha256'] or offset != r['chars']:
            errors.append('text reconstruction mismatch: ' + r['record'])
    if collections.Counter(used) != collections.Counter(mapping.keys()): errors.append('packet accounting mismatch')
    for s in m['sources']:
        count = sum(r['source'] == s['path'] for r in m['records'])
        if count != s['visible_records'] or count != s['text_fields']: errors.append('source record accounting: ' + s['path'])
    expected_totals = dict(sources=len(m['sources']), bytes=sum(s['size'] for s in m['sources']),
        parsed=sum(s['parsed'] for s in m['sources']), malformed=sum(s['malformed'] for s in m['sources']),
        visible_records=len(m['records']), packets=len(m['chunks']), redactions=sum(s['redactions'] for s in m['sources']))
    if expected_totals != m['totals']:
        errors.append('total accounting mismatch')
    if len({s['path'] for s in m['sources']}) != len(m['sources']): errors.append('duplicate source paths')
    if len({r['record'] for r in m['records']}) != len(m['records']): errors.append('duplicate record identifiers')
    if any(r['source'] not in {s['path'] for s in m['sources']} for r in m['records']):
        errors.append('record refers to unknown source')
    drift = reconciliation = None
    if source_root:
        root = real_dir(source_root, 'source root')
        current = []
        for p, mode in discover(root):
            h = hashlib.sha256(); size = 0
            with p.open('rb') as f:
                for block in iter(lambda: f.read(1024*1024), b''): h.update(block); size += len(block)
            current.append(dict(path=p.relative_to(root).as_posix(), size=size, sha256=h.hexdigest()))
        current_by = {c['path']: c for c in current}
        rec_sources, new_sources = [], []
        missing_ids, changed_ids = [], []
        for source in m['sources']:
            cur = current_by.get(source['path'])
            recs = [r for r in m['records'] if r['source'] == source['path']]
            try:
                audit = audit_prefix(root, source, recs)
                errors.extend(audit['errors'])
                prefix_ok = audit['prefix_intact']
            except FileNotFoundError:
                errors.append('captured source missing: ' + source['path'])
                prefix_ok = None
            if cur is None:
                cls, tail = 'missing', None
                missing_ids.extend(r['record'] for r in recs)
            elif not prefix_ok:
                cls, tail = 'changed_prior_bytes', None
                changed_ids.extend(r['record'] for r in recs)
            elif cur['size'] == source['size']:
                cls = 'closed'
                tail = dict(bytes_unread=0, read=False,
                            status='no bytes beyond the captured cutoff observed at rescan')
            else:
                cls = 'active'
                tail = dict(bytes_unread=cur['size'] - source['size'], read=False,
                            status='unread live tail; not claimed read; reconcile via scan --previous into a new snapshot')
            rec_sources.append(dict(path=source['path'], classification=cls,
                captured_bytes=source['size'], captured_prefix_sha256=source['sha256'],
                current_size=None if cur is None else cur['size'], prefix_verified=prefix_ok,
                pending_reconciliation=cls != 'closed', adopted=False, tail=tail))
        known = {s['path'] for s in m['sources']}
        for c in current:
            if c['path'] not in known:
                new_sources.append(dict(path=c['path'], size=c['size'], sha256=c['sha256'],
                    classification='new_source', pending_reconciliation=True, adopted=False))
        drift = delta(m, current)
        reconciliation = dict(
            generated_at=datetime.datetime.now(datetime.timezone.utc).isoformat(),
            cutoff_started_at=m['cutoff_started_at'],
            captured_coverage='per-source byte prefix [0, captured_bytes), bound at the recorded cutoff; sha256 over captured bytes only',
            tail_policy='live tails beyond the captured prefix are never read here and never claimed read',
            sources=rec_sources, new_sources=new_sources,
            visible_record_delta=dict(
                pending_reconciliation=True, adopted=False,
                new_records=dict(enumerated=False,
                    reason='new records live in unread tails or new sources; bounded enumeration requires scan --previous into a new snapshot'),
                changed_records=sorted(changed_ids), missing_records=sorted(missing_ids)),
            semantics='candidate work queue only; never auto-adopted into authority; prior snapshots remain append-only')
    return dict(ok=not errors, errors=errors, source_prefix_audited=bool(source_root), drift=drift,
                reconciliation=reconciliation)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest='command', required=True)
    p = sub.add_parser('scan'); p.add_argument('--source-root', required=True); p.add_argument('--output', required=True); p.add_argument('--previous'); p.add_argument('--chunk-chars', type=int, default=LIMIT)
    p = sub.add_parser('check'); p.add_argument('--snapshot', required=True); p.add_argument('--source-root')
    p = sub.add_parser('render-index'); p.add_argument('--snapshot', required=True); p.add_argument('--output', required=True)
    args = parser.parse_args()
    try:
        if args.command == 'scan':
            result = scan(args.source_root, args.output, args.previous, args.chunk_chars)['totals']
        elif args.command == 'render-index':
            render_index(args.snapshot, args.output); result = {'ok': True}
        else: result = check(args.snapshot, args.source_root)
        print(json.dumps(result, ensure_ascii=False, indent=2))
        return 1 if result.get('ok') is False else 0
    except (OSError, ValueError, KeyError, TypeError) as exc:
        print('session history failed: ' + str(exc), file=sys.stderr); return 1


if __name__ == '__main__':
    sys.exit(main())
