import json,re,hashlib,collections
from pathlib import Path
base=Path.home()/'.letta/transcripts'
out=[];C=collections.Counter();seen=set()
for p in sorted(base.rglob('transcript.jsonl')):
 msgs=[];tags=collections.Counter()
 for j,l in enumerate(open(p),1):
  a=json.loads(l);kind=a['kind']
  if kind not in ['user','assistant']:continue
  C[kind]+=1
  t=a.get('text','');tags['literal']+=int('obelisk'in t.lower())
  if re.search('cryptograph|cryptanaly|ECDLP|ML-KEM|P vs NP|factorization attack|sk-[a-zA-Z0-9_-]{20}',t,re.I):t='[withheld]'
  for key,regex in [('math','eta3|shared.setpoint|three.mode|metric.free|finite.contact|onset coefficient|sharp onset|obelisk-v|Rulio|Obeliskal|\\.obl\\b'),('product','observatory|participat|two.field|geometry|evolutionary game')]:
   tags[key]+=int(bool(re.search(regex,t,re.I)))
  msgs.append([j,kind,a.get('source_message_id'),hashlib.sha256(t.encode()).hexdigest()])
 if tags['literal'] or tags['math']:
  out.append(dict(file=str(p),tags=tags,rows=msgs))
  seen.update(x[3] for x in msgs)
print(C,len(out),sum(len(r['rows'])for r in out),len(seen))
json.dump(out,open('letta.json','w'))
print(collections.Counter(a['file'].split('/')[-3][:14]for a in out).most_common(16))
