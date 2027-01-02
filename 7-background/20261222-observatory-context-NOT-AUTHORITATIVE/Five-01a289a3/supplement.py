from pathlib import Path
import json
m=json.load(open('manifest.json'))
for k in 'OCB':
 s=m['sessions'][k];f,n,h=s['sources'][-1];target=Path('source/'+k+'-close.json')
 if target.exists():continue
 a=json.load(open('source/'+k+'.json'))[-1][-1]['turn'];extra=[]
 for i,line in enumerate(open(f)):
  if i<n:continue
  r=json.loads(line);p=r['payload']
  if p.get('turn_id')!=a:continue
  if p.get('type')=='item_completed' and p['item']['type']=='AgentMessage':
   item=p['item'];extra.append(dict(o=r['ordinal'],time=r['timestamp'],turn=a,role='A' if item.get('phase')=='final_answer' else 'C',text='\n'.join(c['text'] for c in item['content'])))
   if extra[-1]['role']=='A':
    target.write_text(json.dumps(extra,ensure_ascii=False));target.with_suffix('.txt').write_text('\n'.join(str(y['o'])+' '+y['text'] for y in extra))
    print(k,len(extra),extra[-1]['time']);break
