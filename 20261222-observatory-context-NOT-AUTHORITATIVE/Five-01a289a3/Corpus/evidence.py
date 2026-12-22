import csv,json,hashlib,re
from pathlib import Path
def load(n):return json.load(open('data/'+n+'.json'))
links=load('links');models=load('models');changes={}
def adjust(p):
 original=p
 p=re.sub(r':\d+$','',p)
 if Path(p).exists():return p,'line suffix' if p!=original else 'as linked'
 for old,new in [('/pair-memory/plates/','/pair-memory/plates/'),('/relationship-quotient/amplify.log','/relationship-quotient/scratch/work/amplify.log'),('/saturated/color.','/saturated/exploration/color.')]:
  if old not in p:continue
  q=p.replace(old,new)
  if q.endswith('.png'):q=q[:-4]+'.svg'
  if Path(q).is_file():return q,'vector alternative' if q.endswith('.svg') else 'moved candidate'
 return p,'unresolved'
with open('Artifacts.tsv','w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['entry','reference','path','kind','turns'])
 for p,u in links.items():
  q,mode=adjust(p);a=Path(q)
  if p!=q:changes[p]=q
  w.writerow([mode,p,q,'file' if a.is_file() else 'folder' if a.is_dir() else 'absent',' '.join(u['turns'])])
  if a.is_file() and a.suffix.lower() in ['.svg','.png','.jpg','.gif','.jpeg','.pdf']:
   models[q]=dict(u,type=a.suffix,label=(u['label'] or a.name)+(' · '+mode if mode!='as linked' else ''))
print('model and figure links',len(models),'substitutions',len(changes))
Path('data/media.json').write_text(json.dumps(models));Path('data/relocated.json').write_text(json.dumps(changes))
