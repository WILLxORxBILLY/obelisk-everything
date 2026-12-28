from pathlib import Path
from collections import defaultdict, Counter
import csv, hashlib, json, re
from code_audit import REC, FOCUS

def read(path):
    with open(path) as f:
        return list(csv.DictReader(f, delimiter='\t' if str(path).endswith('.tsv') else ','))

def write(path, headings, rows):
    with open(path, 'w') as f:
        table = csv.writer(f, delimiter='\t', lineterminator='\n')
        table.writerow(headings.split())
        table.writerows(rows)

def masked(value):
    return hashlib.sha256(value.encode()).hexdigest()[:18]

def distinct(seq):
    return ';'.join(sorted(set(x for x in seq if x)))

uid = r'[0-9a-f]{8}(?:-[0-9a-f]{4}){3}-[0-9a-f]{12}'
rx_root = re.compile(r'/(' + uid + r')\.jsonl(?:$|[ |!])', re.I)
rx_child = re.compile(r'/(' + uid + r')/subagents/(?![^\n|]*?/\.git/)', re.I)
version_store = {x['sha256']: x for x in read(REC/'coding-transcript-catalog.csv')}
store_files = read('code-sessions.tsv')
main, child, reference = (defaultdict(list) for _ in range(3))
canonical_ids = {}

def remember(key):
    if key:
        canonical_ids[masked(key)] = key
    return masked(key)

for x in store_files:
    relevant = x['relevant'] == '1'
    known = version_store.get(x['catalog_digest'], {})
    loc = known.get('originalSourceLocations', '') + ' | ' + x['relevant_path']
    if x['kind'] == 'auxiliary':
        continue
    attributed = {remember(y) if relevant else y for y in x['session_ids'].split(';') if y}
    if x['kind'] == 'subagent':
        owners = {remember(y) for y in rx_child.findall(loc)} if relevant else set()
        for c in owners:
            child[c].append(x)
        for c in attributed - owners:
            reference[c].append(x)
    else:
        roots = {remember(y) for y in rx_root.findall(loc)} if relevant else set()
        if not roots and len(attributed) == 1:
            roots = attributed
        for rid in roots:
            main[rid].append(x)
        for rid in attributed - roots:
            reference[rid].append(x)

metadata = read('desktop-metadata.tsv')
metadata_by_id = defaultdict(list)
desktop_to_cli, parent_links = {}, defaultdict(set)
for k in metadata:
    rel = k['relevant'] == '1'
    cid = (remember(k['cli_id']) if rel else k['cli_id']) if k['cli_id'] else ''
    if cid == masked(''):
        cid = ''
    did = k['desktop_id']
    if not cid:
        continue
    metadata_by_id[cid].append(k)
    desktop_to_cli[did if not rel else masked(did)] = cid
    pid = k['spawning_session']
    if pid and pid != masked(''):
        parent_links[cid].add(masked(pid) if rel else pid)

archive_by_id = defaultdict(list)
archive = json.loads((REC/'recovery-evidence/desktop-baseline-reconciliation.json').read_bytes())
for x in archive['sessions']:
    archive_by_id[masked(x['cliSessionId'])].append(x)

actual_metadata_ids = len(metadata_by_id)
actual_metadata_views = sum(len(x) for x in metadata_by_id.values())
all_ids = set(main) | set(child) | set(reference) | set(metadata_by_id) | set(archive_by_id)
rows = []
for cid in sorted(all_ids):
    a, b, c, d = main[cid], child[cid], reference[cid], metadata_by_id[cid]
    roots = Counter(x['source'] for x in a)
    if a:
        state = 'main transcript located'
    elif b or c:
        state = 'main missing; subagent or inherited reference located'
    else:
        state = 'metadata only in inspected inputs'
    labels = distinct(k['desktop_id'] for k in d if k['relevant'] == '1')
    live = any(k['source'] == 'live desktop' for k in d)
    rec = any(k['source'] == 'recovered desktop' for k in d)
    ds = distinct(k['source'] for k in d)
    h = defaultdict(set)
    for x in a:
        h[x['file_sha256']].add(x['source'])
    recovered_only = sum(s == {'recovered-code'} for s in h.values())
    backup_only = sum(s == {'backup-code'} for s in h.values())
    shared = sum(len(s) > 1 for s in h.values())
    legacy = archive_by_id[cid]
    parents = [desktop_to_cli.get(x, '') for x in parent_links[cid]]
    notes = ' ; '.join(x['relevant_path'] for x in a if x['relevant_path'])
    rows.append([canonical_ids.get(cid, cid), cid, state, ds, labels, len(d), int(live), int(rec), distinct(canonical_ids.get(x,x) for x in parents), sum(not x for x in parents),  len(a), len(h), roots['local-code'], roots['backup-code'], roots['recovered-code'], recovered_only, backup_only, shared, len(b), len({x['file_sha256'] for x in b}), len(c), min((x['source_start'] for x in a if x['source_start']),default=''), max((x['source_end'] for x in a if x['source_end']),default=''), sum(int(x['fork_parent_nodes']) for x in a), sum(int(x['parent_refs_outside_file']) for x in a), sum(bool(x['mainTranscriptLocations']) for x in legacy),sum(bool(x['subagentReferenceLocations']) for x in legacy),notes])
write('code-session-joins.tsv','cli_id_if_relevant id_digest status metadata_sources desktop_labels metadata_rows live_desktop recovered_desktop known_parent_cli unknown_parent_count root_occurrences root_byte_versions local_roots backup_roots recovered_roots recovery_only_bytes backup_only_bytes shared_bytes child_occurrences child_byte_versions inherited_only_references first_root_event last_root_event root_fork_node_occurrences file_external_parent_occurrences dec04_baseline_main_evidence dec04_baseline_subagent_evidence root_locators_if_relevant',rows)

origin_rows=[]
relevant_catalog_digests = {x['catalog_digest'] for x in store_files if x['relevant']=='1'}
for h, cat in version_store.items():
    if h not in relevant_catalog_digests:
        continue
    for path in cat['originalSourceLocations'].split(' | '):
        visible = FOCUS.search(path) and not re.search(r'(?i)job.hunt|tax.forms|medical.record|password|credentials',path)
        origin_rows.append([h,str(REC/cat['fileWithinRecovery']),cat['method'],path if visible else '',masked(path)])
write('recovery-origins.tsv','sha256 recovery_file method relevant_original_location original_location_digest',origin_rows)

by_export = defaultdict(list)
for x in read('export-bodies.tsv'):
    sid = x['session_id']
    if not sid:
        continue
    key = masked(sid) if x['relevant']=='1' else sid
    by_export[key].append(x)
web=[]
for key, vs in sorted(by_export.items()):
    loc=distinct(x['session_id'] for x in vs if x['relevant']=='1')
    web.append([loc or key,key,distinct(x['source'] for x in vs),len(vs),len({x['text_sequence_digest'] for x in vs}),max(int(x['message_rows']) for x in vs),max(int(x['user_text']) for x in vs),max(int(x['assistant_text']) for x in vs),sum(int(x['missing_parent_refs']) for x in vs),distinct(x['source_if_relevant'] for x in vs)])
write('export-session-joins.tsv','session_if_relevant identity_digest source_kinds views retained_sequence_versions max_rows max_user_text max_assistant_text missing_parent_refs_in_views visible_paths',web)

print('code rows',len(rows),Counter(x[2] for x in rows))
print('Desktop views',len(metadata),'unique CLI identities',actual_metadata_ids,'ambiguous/unavailable',len(metadata)-actual_metadata_views)
for x in ['live_desktop','recovered_desktop']:
    i=6 if x=='live_desktop' else 7
    print(x,Counter(v[2] for v in rows if v[i]))
print('Exports',len(web),'origin locators',len(origin_rows))
