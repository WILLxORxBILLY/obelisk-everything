#!/usr/bin/env python3
"""Compare the recovery's map of sources (CUMULATIVE-SOURCE-MAP-CROSSWALK.csv of one unpacked Drive archive) with the repository, by checksum.
usage: dr_map_gaps.py <reading folder under scratch>   -> drive-live-20261223/SOURCE-MAP-FILES-NOT-IN-THE-REPO.tsv, and counts on the screen
The map has two checksum columns: sha256 (the content that a session declares) and audit_sha256. Both are compared."""
import sys, csv, glob, collections, os
csv.field_size_limit(10**9)
S='/tmp/claude-0/s/359679107335/scratchpad'; R='/home/user/obelisk-everything/deep-pass-20261222/second-session'
known=set()
for r in csv.DictReader(open(S+'/all_labels.tsv',encoding='utf8'), delimiter='\t'):
    if not r['label'].startswith('drive-live'): known.add(r['sha256'])
f=glob.glob(f'{S}/{sys.argv[1]}/x/*/CUMULATIVE-SOURCE-MAP-CROSSWALK.csv')[0]
rows=list(csv.DictReader(open(f,encoding='utf8')))
out=[]; c=collections.Counter()
decl=set(r['sha256'] for r in rows if r['sha256'])
c['distinct declared checksums']=len(decl); c['of them in the repository']=sum(1 for h in decl if h in known)
for r in rows:
    a=r['sha256']; b=r['audit_sha256']
    if a and a not in known:
        kind='declared checksum: no file with it in the repository'
    elif a and b and b!=a and b not in known:
        kind='two checksums: the declared one is in the repository, the second one is not (the map calls the row: '+r['status']+')'
    elif not a and b and b not in known:
        kind='audit checksum only: no file with it in the repository'
    elif not a and b:
        c['rows with an audit checksum only that are in the repository']+=1; continue
    elif not a and not b:
        kind='no checksum in the map: not compared'
    else: continue
    c[kind.split(':')[0]]+=1
    out.append((r['source'], r['status'], a, b, kind))
out.sort(key=lambda x:(x[4], x[0]))
w=csv.writer(open(R+'/drive-live-20261223/SOURCE-MAP-FILES-NOT-IN-THE-REPO.tsv','w',encoding='utf8',newline=''), delimiter='\t', lineterminator='\n')
w.writerow(['path_that_the_map_declares','status_in_the_map','sha256_that_the_map_declares','audit_sha256_in_the_map','in_the_repo'])
for o in out: w.writerow(o)
print('map rows', len(rows), '| rows written', len(out))
for k,v in c.items(): print(' ', v, k)
ext=collections.Counter(os.path.splitext(o[0])[1].lower() or '(none)' for o in out if o[4].startswith('audit checksum only'))
print('  audit only, not here, by kind of file:', dict(ext.most_common()))

# The raw session files that the map only indexes: is a copy of the session in the repository under another form?
import re, json
U=re.compile(r'[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}')
RR='/home/user/obelisk-everything'
raw=[r for r in rows if r['status']=='index only' and r['source'].endswith('.jsonl')]
named=collections.defaultdict(list)
want=set()
for r in raw:
    m=U.findall(r['source'])
    if m: want.add(m[-1])
for r in csv.DictReader(open(S+'/all_labels.tsv',encoding='utf8'), delimiter='\t'):
    l=r['label']
    if l.startswith('drive-live') or '!' in l: continue
    for u in U.findall(os.path.basename(l)):
        if u in want: named[u].append(l)
G='7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150'
seg={}; segsha={}
for row in json.load(open(f'{RR}/{G}/close.json',encoding='utf8'))['rows']:
    for s in row.get('segments',[]):
        for u in U.findall(s[0]): seg.setdefault(u, row['i']); segsha[u]=s[2] if len(s)>2 else ''
# excerpts of answers in the register of the snapshot, by the path of the raw file
REG='4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-integrated-20261220/register.csv'
exc=collections.Counter()
for row in csv.reader(open(f'{RR}/{REG}',encoding='utf8',errors='replace')):
    for c in row:
        if c.endswith('.jsonl') and c.startswith('/'): exc[c]+=1
w=csv.writer(open(R+'/drive-live-20261223/RAW-SESSION-FILES-INDEXED-ONLY.tsv','w',encoding='utf8',newline=''), delimiter='\t', lineterminator='\n')
w.writerow(['path_that_the_map_declares','audit_sha256_in_the_map','session_id_in_the_file_name','copy_of_the_session_in_the_repo'])
k=collections.Counter(); same=0; lines=[]
for r in raw:
    m=U.findall(r['source']); u=m[-1] if m else ''
    if (r['audit_sha256'] in known) or (r['sha256'] and r['sha256'] in known): how='in the repository by checksum'; k['in the repository by checksum']+=1
    elif not u: how='no session id in the file name; not looked up'; k['no id']+=1
    elif u in named: how='a file named by this id: '+sorted(named[u], key=len)[0]; k['a file named by the id']+=1
    elif u in seg:
        how=f'a part of the session copy {G}/src/{seg[u]}, by {G}/close.json'; k['a part of a session copy of Grand150']+=1
        if segsha.get(u) and segsha[u]==r['audit_sha256']: same+=1
    else:
        ne=exc.get(r['source'],0); k['no copy found']+=1; k['no copy found, with excerpts in the register']+=(1 if ne else 0); k['excerpt rows']+=ne
        how=f'none found: tables of the snapshot name the session; its register holds {ne} excerpts of answers from this file ({REG})'
    lines.append((how.split(':')[0], r['source'], r['audit_sha256'], u, how))
for l in sorted(lines): w.writerow(l[1:])
print('raw session files that the map only indexes:', len(raw), dict(k), '| checksum of the Grand150 segment equal to the map:', same)
only=[l for l in lines if l[0].startswith('none found')]
print('  no copy found, by place and day:', sorted(collections.Counter((('codex '+l[1].split('/.codex/sessions/')[1][:10]) if '/.codex/sessions/' in l[1] else l[1].split('/')[3]) for l in only).items()))
