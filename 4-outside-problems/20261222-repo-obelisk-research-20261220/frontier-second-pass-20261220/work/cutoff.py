from fractions import Fraction as F
import sys,json,csv
from pathlib import Path
sys.dont_write_bytecode=True
sys.path.insert(0,str(Path.home()/'Developer/obelisk-frontier/lanes/evenclifford'))
import model_n9 as m
t=json.loads(Path(sys.path[0],'cover_n9.json').read_text())
f=open('Cutoff.csv','w');w=csv.writer(f);w.writerow(['leaf','block','multiplier','old residual','new residual','increase exact','new sign fails'])
extra=set()
for r in csv.DictReader(open('Nine.csv')):
 if int(r['cubic multiplier']):continue
 node=t
 for c in r['branch']:node=node['left' if c=='L' else 'right']
 a,b,gam,N=node['cert'];box=tuple(F(*p) for p in node['box'])
 for i in range(3):
  fs,eq,ge,p=m.block(box,i)
  idx=[j for j,d in enumerate(ge) if d.get(0)==-F(686,1000) and d.get(4)==2*box[7] and d.get(20)==18*box[7]]
  assert idx==[19]
  combos=[(s,y) for s,y in zip(a,fs) if s]+[(b[i],eq[0])]+[(s,ge[t%len(ge)]) for t,s in gam if t//len(ge)==i]
  co=[sum(s*y.get(j,0) for s,y in combos) for j in range(29)]
  diff=sum(s*F(343,1000) for t,s in gam if t==i*len(ge)+19)
  old=co[0]+32*sum(map(abs,co[1:]))+F(9,10)*N
  assert old<0
  if old+diff>=0:extra.add(int(r['leaf']))
  w.writerow([r['leaf'],i,diff*1000/343,float(old/N),float((old+diff)/N),str(diff),int(old+diff>=0)])
print(sorted(extra))
