from pathlib import Path
import hashlib,csv,json
D=Path(__file__).resolve().parent
rec=json.loads(next((Path.home()/'.codex/sessions/2026/11/23').glob('*01a20c18-6021*.jsonl')).read_text())
uid='01a20c18-1e35-7e71-9795-a48eaeb6a15d'
assert uid in [rec['meta'].get(k) for k in ('id','session_id')]
row={int(i['line']):i for i in csv.DictReader(open(D/'public.tsv'),delimiter='\t') if i['thread']==uid}
m=0
for x in rec['msgs']:
 line=x['line']+1
 if line not in row:
  assert 'environments.environment_context' in x['kinds'];continue
 t='\n'.join(p['text'] for p in x['parts']).strip()
 a=row[line]
 assert (hashlib.sha256(t.encode()).hexdigest(),x['ts'],x['phase'] or x['role'])==(a['sha256'],a['utc'],a['role']),line
 m+=1
assert m==len(row)==21
print('PASS legacy duplicate 01a20c18-6021 of',uid, m,'indexed messages, two environment entries')
