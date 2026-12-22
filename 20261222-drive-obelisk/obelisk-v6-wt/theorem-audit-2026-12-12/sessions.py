"""Locate delivered answers in the fixed window. Save pointers and hashes only."""
from pathlib import Path
import json,csv,hashlib,collections,sys
lo='2026-12-12T04:07:37.002Z'
hi='2026-12-13T04:07:37.002Z'
import datetime
date=datetime.datetime.fromisoformat(lo[:-1]+'+00:00').timestamp()
home=Path.home()/'.codex'
rows=[]; flags=collections.Counter()
for base in ('sessions','archived_sessions'):
 for file in (home/base).rglob('*.jsonl'):
  if file.stat().st_mtime<date: continue
  with file.open('rb') as f:
   try: meta=json.loads(next(f))['payload']
   except Exception:flags['bad header']+=1;continue
   if 'obelisk' not in meta.get('cwd','').lower(): continue
   if meta.get('timestamp','')>=hi:continue
   for n,l in enumerate(f,2):
    if not (lo.encode()<=l[14:38]<hi.encode()) or b'"response_item"' not in l[:160] or b'"role":"assistant"' not in l[:400]:continue
    try:msg=json.loads(l)
    except:flags['bad message']+=1; continue
    p=msg['payload']
    if p.get('role')!='assistant' or p.get('type')!='message':continue
    flags[p.get('phase')] +=1
    if p.get('phase')!='final_answer':continue
    a='\n'.join(t.get('text','') for t in p['content'] if t.get('type')=='output_text').strip()
    root=meta.get('parent_thread_id') or ''
    rows.append([msg['timestamp'],meta['id'],root,file.name,n,hashlib.sha256(a.encode()).hexdigest(),a])
rows.sort()
seen=set()
with open('answers.tsv','w') as f:
 w=csv.writer(f,delimiter='\t')
 w.writerow(['utc','thread','parent','segment','line','sha256','first_in_window'])
 for i,(*record,a) in enumerate(rows):
  new=record[-1] not in seen
  w.writerow([*record,int(new)])
  seen.add(record[-1])
  if new and (not record[2] or 'all' in sys.argv): print(i,record[0][8:16],record[1][:8],a.replace('\n',' ')[:115])
print('total',len(rows),'unique',len(seen),'threads',len(set(x[1] for x in rows)),flags)
