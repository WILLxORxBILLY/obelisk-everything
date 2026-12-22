from pathlib import Path
import json,hashlib,collections
p=next((Path.home()/'.codex/sessions/2026/12/20').glob('*01a29580-eb43-7032-baef-a5c4079e66b5.jsonl'))
c=collections.Counter(); turns=[];b=p.read_bytes()
for i,l in enumerate(b.splitlines(),1):
 r=json.loads(l);x=r['payload'];c[r['type'],x.get('type','')]+=1
 if r['type']=='response_item' and x.get('type')=='message' and x['role'] in ['user','assistant']:
  t='\n'.join(a.get('text','') for a in x['content'])
  turns.append((i,x['role'],x.get('phase'),t))
  if x['role']=='user' or x.get('phase')=='final_answer':print(i,x['role'],len(t),t[:210])
print(i,hashlib.sha256(b).hexdigest(),c,len(turns))
Path('tmp/turns.json').write_text(json.dumps(turns))
