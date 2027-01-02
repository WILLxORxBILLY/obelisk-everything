"""Recover compressed JSON research records, preserving exact bytes unless privacy filtering is needed."""
import sys,pathlib,json,gzip,collections,hashlib
ROOT=pathlib.Path('/Users/founder/Developer/Obelisk_real');sys.path.insert(0,str(ROOT/'tools'))
from record import Store,digest
from ingest import safe_add,native,clean,encode,note
store=Store(ROOT,'compressed-records');seen=set();counts=collections.Counter()
for l in (ROOT/'coverage/documents.jsonl').open():
 row=json.loads(l);s=row.get('source','')
 if row.get('status')!='compressed_container_pending_safe_expansion' or s in seen:continue
 seen.add(s)
 if not s.endswith(('.json.gz','.jsonl.gz')):continue
 if '/.tooling/' in s:continue
 try:
  p=pathlib.Path(s)
  with gzip.open(p,'rb') as f:data=f.read(220_000_001)
  if len(data)>220_000_000:note('compressed-records',dict(source=s,status='expanded_size_limit'));continue
  rawsha=digest(data);meta=dict(compressed_source_sha256=digest(p.read_bytes()),expanded_source_sha256=rawsha)
  if s.endswith('.jsonl.gz'):
   data,n,bad=native(data);meta['hidden_events_removed']=n
   if bad:note('compressed-records',dict(source=s,status='parse_errors',count=bad))
  else:
   value=json.loads(data);visible=clean(value)
   if value!=visible:data=encode(visible);meta['structured_private_fields_removed']=True
  safe_add(store,data,s+'!expanded','expanded-compressed-json',**meta);counts['records']+=1
 except Exception as e:note('compressed-records',dict(source=s,status='error',error=type(e).__name__));counts['failed']+=1
print(json.dumps(dict(counts),indent=2),flush=True)
