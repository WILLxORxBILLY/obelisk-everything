"""Six products on all four-site presentations, plus a deletion control."""
from pathlib import Path
from itertools import product
import sys
sys.path.insert(0,str(Path('../../closure21').resolve()))
from native import run,array
G=[0,1,2,4,8,15]
rows=list(product(G,repeat=4))
target=[sum(x==0 for x in row)%2 for row in rows]
out=['model PairDrop { case 1296 }','read one = '+array([1]*len(rows)),
     'read target = '+array(target)]
def read(name,v):
    out.append('read '+name+' = '+v)
    return name
words=[]
for a,b,z in [('x','y','z'),('u','v','w')]:
    for j in range(4):
        for name in (a,b):
            i='xyuv'.index(name)
            read(name+str(j),array([r[i]>>j&1 for r in rows]))
        words.append(read(z+str(j),'other(%s%d,%s%d)'%(a,j,b,j)))
    # Coupled decoder in Report 29, Spectral §4, used on the disclosed bits.
    for line in [
       'read Za = change(other(one,Z2),other(one,Z3))',
       'read Ze = other(Z1,other(Z2,Z3))',
       'read Zb = change(other(Za,other(Z0,Z2)),other(one,Ze))',
       'read Zc = change(other(Za,Ze),other(Zb,other(Z1,Z2)))',
       'read Zanswer = other(other(Zb,Zc),other(Z0,other(Z1,Z3)))']:
        out.append(line.replace('Z',z))
out+=['read answer = other(zanswer,wanswer)',
      'read omit = other(answer,wc)',
      'read blank = other(one,one)',
      'prove force(blank,0,target,"free")',
      'prove force(blank,1,target,"infeasible")',
      'prove derive('+array(words)+',target)',
      'refute derive('+array(words[:-1])+',target)',
      'prove derive([answer],target)',
      'prove force(one,1,other(answer,target),0)',
      'refute force(one,1,other(omit,target),0)',
      'refute derive([omit],target)']
exe=Path(sys.argv[1]).resolve()
v,r=run(exe,'PairDrop','\n'.join(out)+'\n')
assert v['answer']==target and r['cost']['checker']==6
print('Errors after omitting the sixth term',sum(x!=y for x,y in zip(v['omit'],target)))
out=['model Feed { case 8 }']
for i,x in enumerate(['t','g','r']):
    read(x,array([j>>i&1 for j in range(8)]))
out+=['read one = '+array([1]*8),
      'read before = other(change(t,r),change(r,g))',
      'read after = change(other(t,g),r)',
      'read bad = other(change(t,r),change(other(one,r),g))',
      'prove force(one,1,other(before,after),0)',
      'prove force(g,1,other(bad,after),1)',
      'refute force(one,1,other(bad,after),0)']
v,r=run(exe,'Feed','\n'.join(out)+'\n')
assert v['after']==v['before'] and sum(x!=y for x,y in zip(v['bad'],v['after']))==4
