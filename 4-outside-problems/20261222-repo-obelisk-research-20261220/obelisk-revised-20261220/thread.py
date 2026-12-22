from pathlib import Path
import json,collections
id='01a2957e-0b95-73c0-9c72-8750afbe6954'
f=next(Path.home().glob('.codex/sessions/2026/12/20/*'+id+'.jsonl'))
print(f.name,f.stat().st_size);by=collections.Counter();out=[]
for i,t in enumerate(f.open(),1):
 r=json.loads(t);v=r['payload'];by[r['type'],v.get('type','')]+=1
 if v.get('type')=='message' and v['role'] in ('user','assistant'):
  s='\n'.join(x.get('text','')for x in v['content'])
  if s.startswith('# AGENTS.md'):continue
  a=v['role']+' '+str(v.get('phase',''))
  out.append((i,a,s))
  if v['role']=='user' or v.get('phase')=='final_answer':print(i,a,len(s),s[:169])
print('totals',by.most_common(9));print('messages',len(out),'last',out[-1][0],out[-1][2][:180])
Path('tmp/Thread.json').write_text(json.dumps(out,ensure_ascii=False))
