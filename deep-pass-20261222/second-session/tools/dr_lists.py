#!/usr/bin/env python3
"""Build reading lists of the .obl and Lean files of one Drive archive.
usage: dr_lists.py KEY <zip title> <note title> <reading folder under scratch> [--unread]
Adds the package to bw/dr/plan.json and writes bw/dr/lists/OB-KEY-n.md.
With --unread, a file that already stands on an earlier reading list is left out."""
import sys, json, collections, os, csv, re, glob
csv.field_size_limit(10**9)
S='/tmp/claude-0/s/359679107335/scratchpad'; R='/home/user/obelisk-everything'
key, zipn, note, folder = sys.argv[1:5]
bysha=collections.defaultdict(list)
for r in csv.DictReader(open(S+'/all_labels.tsv', encoding='utf8'), delimiter='\t'):
    if not r['label'].startswith('drive-live'): bysha[r['sha256']].append(r['label'])
CUST=re.compile(r'(^|/)(receipts/|CUMULATIVE-SOURCE-MAP|SOURCE-MAP-CUSTODY|SHA256SUMS|ALIAS-RECEIPTS|SOURCE-RECEIPTS|COVERAGE\.json|.*RECEIPTS\.csv|FILE-INDEX|.*MANIFEST|.*INDEX\.csv)', re.I)
M=json.load(open(f'{S}/{folder}/members.json'))
seen=set(); src=[]; pkg=[]
ALREADY=set()
if '--unread' in sys.argv:
    for f in glob.glob(S+'/bw/dr/lists/*.md'):
        if os.path.basename(f).startswith(f'OB-{key}-'): continue
        for line in open(f,encoding='utf8'):
            mm=re.search(r'label `([^`]+)`', line)
            if mm: ALREADY.add(mm.group(1))
skipped=0
for m in M:
    if m['container']!=zipn: continue
    p=m['path']; ext=os.path.splitext(p)[1].lower()
    if CUST.search(p): continue
    if p.startswith('exact/') or p.startswith('strict/'):
        if ext not in ('.obl','.lean') or m['sha256'] in seen: continue
        seen.add(m['sha256'])
        if ALREADY and any(l in ALREADY for l in bysha.get(m['sha256'],[])): skipped+=1; continue
        labs=[l for l in bysha.get(m['sha256'],[]) if '!' not in l and os.path.exists(R+'/'+l)]
        labs.sort(key=lambda l:(0 if l.startswith('3-studies/') else 1 if l.startswith('2-core') else 2, len(l)))
        lab=labs[0] if labs else None
        src.append(dict(path=p, ext=ext, size=m['size'], disk=(R+'/'+lab) if lab else m['disk'], label=lab or m['label'],
                        study='/'.join(lab.split('/')[:3]) if lab else '/'.join(p.split('/')[:4]), large=m['size']>80000))
    elif ext in ('.json','.log','.txt','.py','.cpp','.md'):
        pkg.append(dict(path=p, size=m['size'], disk=m['disk'], label=m['label']))
src.sort(key=lambda s:(s['study'], s['ext'], s['path']))
lists=[]; cur=[]; tot=0
for s in src:
    w=12000 if s['large'] else s['size']
    if cur and tot+w>230000: lists.append(cur); cur=[]; tot=0
    cur.append(s); tot+=w
if cur: lists.append(cur)
plan=json.load(open(S+'/bw/dr/plan.json'))
notep=f'{S}/{folder}/files/{note}'
plan[key]=dict(zip=zipn, note=notep, note_label='drive-live-20261223/'+note, pkgfiles=pkg, lists=[])
for i,l in enumerate(lists,1):
    lid=f'OB-{key}-{i}'
    L=[f'# Reading list {lid}: exact source files of the Drive package {key} ({zipn})','',
       'These files are programs in the .obl language and Lean files. They belong to studies of the collection. The Drive note of this package names them as the exact sources of its results. No reader has read them before.','',
       f'The note of the package: `{notep}`','']
    cs=None
    for s in l:
        if s['study']!=cs: cs=s['study']; L+=['',f'## STUDY {cs}','']
        L.append(f"- `{s['disk']}`  (label `{s['label']}`; {s['size']/1000:.1f} KB{'; LARGE: read the first 200 lines and the last 40, and say what the file is' if s['large'] else ''})")
    open(f'{S}/bw/dr/lists/{lid}.md','w',encoding='utf8').write('\n'.join(L)+'\n')
    plan[key]['lists'].append(dict(id=lid, files=len(l), kb=sum((12000 if s['large'] else s['size']) for s in l)//1000, obl=sum(1 for s in l if s['ext']=='.obl'), lean=sum(1 for s in l if s['ext']=='.lean'), studies=sorted(set(s['study'] for s in l))))
json.dump(plan, open(S+'/bw/dr/plan.json','w'), indent=1)
print(key, 'unique exact .obl/.lean:', len(src), '| lists:', [(x['id'], x['files'], x['kb'], x['studies']) for x in plan[key]['lists']], '| package files:', len(pkg))
print('not in the collection by checksum among these:', sum(1 for s in src if s['label'].startswith('drive-live')))
if '--unread' in sys.argv: print('left out, already on an earlier reading list:', skipped)
