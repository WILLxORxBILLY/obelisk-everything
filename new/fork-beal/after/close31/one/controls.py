"""Replay all seven actual records and a positive four-product full-cube control."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path('.').resolve()))
from tables import tags, records, control
sys.path.insert(0,str(Path('../../closure21').resolve()))
from native import run,array
exe=Path(sys.argv[1]).resolve()
def emit(name,rows,ops,answer):
    lines=['model '+name+' { case '+str(len(rows))+' }']
    lines+=['read x'+str(i)+' = '+array([(x>>i)&1 for x,v in rows]) for i in range(8)]
    lines+=['read target = '+array([v for x,v in rows]),'read one = '+array([1]*len(rows))]
    lines+=ops
    lines+=['prove force(one,1,other(out,target),0)','prove derive([out],target)']
    values,meta=run(exe,name,'\n'.join(lines)+'\n')
    assert values['out']==[v for x,v in rows] and meta['cost']['checker']==answer
# Shared S,Z, independent residual readings for each profile.
groups=[records(a,b) for a,b in tags]
rows=[(x,v) for _,_,_,x,v in groups[1]]
ops=['read blank = other(x2,x2)','read d1 = change(x6,x7)']
# Three-product paired decoder (Report 29, Spectral §4).
ops+=['read a = change(other(one,x4),other(one,x5))',
      'read maskE = other(x3,other(x4,x5))',
      'read b = change(other(a,other(x2,x4)),other(one,maskE))',
      'read c = change(other(a,maskE),other(b,other(x3,x4)))',
      'read pair = other(other(b,c),other(x2,other(x3,x5)))',
      'read out = other(d1,pair)',
      'prove derive([x2,x3,x4,x5,x6,x7],target)',
      'refute derive([x3,x4,x5,x6,x7],target)',
      'prove force(blank,0,target,"free")','prove force(blank,1,target,"infeasible")']
for j,g in enumerate(groups,37):
    assert [(k&252,v) for _,_,_,k,v in g]==[(x&252,v) for x,v in rows]
    for bit in range(2):
        ops+=['read z%d%d = '%(j,bit)+array([(k>>bit)&1 for _,_,_,k,v in g])]
    ops+=['prove derive([z%d0,z%d1,x2,x3,x4,x5,x6,x7],target)'%(j,j)]
emit('Paired',rows,ops,4)
rows=[(x,control(x)) for x in range(256)]
ops=['read a = change(x4,x5)','read b = change(other(x6,a),x7)',
     'read c = change(other(x2,a),other(x3,b))','read d = change(other(x0,b),other(x1,c))',
     'read out = other(other(a,c),other(d,other(x3,x6)))',
     'read flipped = '+array([v^(x==47) for x,v in rows]),
     'refute force(one,1,other(out,flipped),0)','refute derive([out],flipped)']
emit('Positive',rows,ops,4)

# Profile 3 on the two full singleton blocks and one inactive one. Two more
# independent inactive singleton products extend this to the actual five.
from itertools import product
full=[(1,0),(2,0),(3,0),(0,1),(0,2),(0,3)]
rows=[]
for (p,r),(q,t),(s,_) in product(full,repeat=3):
    x=64*s+16*q+4*p+(r^t)
    rows.append((x,int(p==3)^int(q==3)^int(s==3)))
def mixed(x,remove=False):
    i,j,a,b,c,d,e,f=[(x>>k)&1 for k in range(8)]
    a^=j
    c^=j
    A=(a^c)&(a^b^d)
    B=(a^A)&(b^c^A)
    C=(i^c^d^(0 if remove else A)^B)&(j^a^b^c^B)
    return C^a^b^A^B^(e&f)
actual=dict(rows)
assert len(rows)==216 and len(actual)==124 and all(mixed(x)==v for x,v in rows)
bad=[x for x in range(256) if mixed(x)!=((x>>2&x>>3&21).bit_count()%2)]
assert len(bad)==88 and not (set(bad)&actual.keys())
print('Profile 3 reduction',len(actual),'occupied words,',len(bad),'wrong unoccupied',
      sum(v!=mixed(x,True) for x,v in rows),'actual errors removing A from one factor')
ops=['read a = other(x2,x1)','read c = other(x4,x1)',
     'read g = change(other(a,c),other(a,other(x3,x5)))',
     'read h = change(other(a,g),other(other(x3,c),g))',
     'read left = other(other(x0,c),other(x5,other(g,h)))',
     'read right = other(other(x1,a),other(x3,other(c,h)))',
     'read k = change(left,right)','read m = change(x6,x7)',
     'read out = other(other(m,k),other(other(a,x3),other(g,h)))',
     'read removed = '+array([mixed(x,True) for x,v in rows]),
     'refute force(one,1,other(removed,target),0)',
     'prove derive([x2,x3,x4,x5,x6,x7],target)']
emit('Coincident',rows,ops,4)
