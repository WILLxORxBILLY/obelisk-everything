import json,collections,math
from pathlib import Path
import sys
sys.path.insert(0,'../house-29203/network/sovereign')
import kernel
a=[];Path('groups').mkdir(exist_ok=True)
for i,r in enumerate(json.load(open('return.json')),1):
 s=open(f'return/{i}.obl').read();v,h=kernel.run(s,'.');assert h==r['receipt']
 cells={}
 for d in range(len(r['demands'])):cells.setdefault(tuple(v['returnCode'+str(d)]),[]).append(d)
 code=['model ExactGrouping { case ['+','.join('c'+str(x)for x in range(len(v['afterLoss'])))+'] }']
 for d in range(len(r['demands'])):code.append(kernel.col('q'+str(d),v['returnCode'+str(d)]))
 for x in range(len(r['demands'])):
  for y in range(x):
   for m,n in [(x,y),(y,x)]:
    u=v['returnCode'+str(m)];w=v['returnCode'+str(n)]
    code.append(('prove' if len(set(zip(u,w)))==len(set(u))else 'refute')+f' covers(q{m},q{n})')
 if len(r['demands'])==1:code.append('prove covers(q0,q0)')
 p=Path(f'groups/{i}.obl');p.write_text('\n'.join(code)+'\n')
 a.append(dict(i=i,groups=list(cells.values()),bits=sum((len(set(u))-1).bit_length()for u in cells),checks=sum('covers('in t for t in code),receipt=kernel.run(p.read_text(),'.')[1]))
print(collections.Counter(len(x['groups'])for x in a),sum(len(x['groups'])for x in a),sum(x['bits']for x in a),sum(x['checks']for x in a))
Path('groups.json').write_text(json.dumps(a,indent=1))
