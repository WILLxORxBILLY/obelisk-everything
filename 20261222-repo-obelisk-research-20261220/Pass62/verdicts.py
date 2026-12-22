from check import *
import re,collections
def study(i):
 p=Path(f'studies/{i}.obl')
 if not p.exists():return
 item=run(p)
 if not item:return
 out=subprocess.run([kernel.EXE,'run',str(p.resolve())],capture_output=True,check=True)
 a=json.loads(out.stdout);assert item['receipt']==a['sha256']
 j=a['payload']['result']['judgments']
 src=p.read_text()
 labels=re.findall(r'\bcase\s*\[([^\]]*)\]',src)
 labels=[t.strip()for t in labels[0].split(',')] if labels else []
 c=[]
 for r in j:
  e=r['evidence']
  if 'collision' in e and e['collision'] and 'supplement_labels' in e:
   q=e['collision'];assert len(q)==2
   c.append(dict(goal=r['index'],answers=e.get('answers'),positions=q,labels=[labels[t] for t in q] if labels else [],cost=e['supplement_labels']))
 (Path('receipts')/f'judgment{i}.json').write_bytes(out.stdout)
 return dict(**item,n=i,judgments=len(j),collisions=c)
if __name__=='__main__':
 b=[r for r in (study(i)for i in range(1,63)) if r]
 Path('proofs.json').write_text(json.dumps(b,indent=1))
 print('verified',len(b),'judgments',sum(r['judgments']for r in b),'without collisions',[r['n']for r in b if not r['collisions']])
