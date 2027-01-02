"""An attained rank-12 scalar circuit, a missing-corner test and exact support."""
from pathlib import Path
import sys,json
from collections import Counter
from itertools import product
sys.path.insert(0,str(Path.cwd()))
from core import D,present,cell,support,target
sys.path.insert(0,str(Path('../closure21').resolve()))
from native import run,array
from hashlib import sha256
def store(name,w):
    p=Path(name)
    s=json.dumps(w,separators=(',',':'),sort_keys=True)+'\n'
    if '--write'in sys.argv:p.write_text(s)
    assert p.read_text()==s
def runfile(name,X,reads,ops,goals,paid):
    Y=['model '+name+' { case '+str(len(X))+' }']
    Y+=['read '+k+' = '+array(a)for k,a in reads.items()]
    Y+=['read '+k+' = '+a for k,a in ops]+goals
    v,info=run(Path(sys.argv[1]).resolve(),name,'\n'.join(Y)+'\n')
    assert info['cost']['checker']==info['cost']['change']==paid
    return v,info
def xor(*a):
    if len(a)==1:return a[0]
    return 'other('+a[0]+','+xor(*a[1:])+')'
def mul(a,b):return 'change('+a+','+b+')'
def circuit(x):
    i,j,u,b,v,d,e,f,g,k,m,n=[x>>a&1 for a in range(12)]
    a=u^j;c=v^j
    A=(a^c)&(a^b^d);B=(a^A)&(b^c^A)
    C=(i^c^d^A^B)&(j^a^b^c^B)
    return [A,B,C,e&f,g&k,m&n,A^B^C^a^b^(e&f)^(g&k)^(m&n)]
raw=[4^16,4^2^8^32,4^2,8^16^2,1^16^2^32,2^4^8^16,64,128,256,512,1024,2048]
span={0}
for a in raw:span|={a^x for x in span}
assert len(span)==4096
X=list(present(D[3]));answers=[target(x>>2,0)for x in X]
names=['x'+str(i) for i in range(12)]
R={a:[x>>j&1 for x in X] for j,a in enumerate(names)}
R.update(unit=[1]*len(X),goalbit=answers)
hit=json.loads(Path('core.json').read_text())
p,q,_=next(r for r in hit if r['id']==3)['hits'][0]
R.update(split=[int(x in (p,q))for x in X],fixed=[int(x==p)for x in X])
A=[('a',xor('x2','x1')),('c',xor('x4','x1')),
 ('ga',mul(xor('a','c'),xor('a','x3','x5'))),
 ('gb',mul(xor('a','ga'),xor('x3','c','ga'))),
 ('gc',mul(xor('x0','c','x5','ga','gb'),xor('x1','a','x3','c','gb'))),
 ('gd',mul('x6','x7')),('ge',mul('x8','x9')),('gf',mul('x10','x11')),
 ('answer',xor('ga','gb','gc','a','x3','gd','ge','gf'))]
v,n=runfile('Installed',X,R,A,[
 'prove force(unit,1,other(goalbit,answer),0)',
 'prove derive('+array(names[2:])+',answer)',
 'refute derive('+array(names[:2]+names[3:])+',answer)',
 'prove force(split,1,answer,"free")',
 'prove force(fixed,1,answer,'+str(target(p>>2,0))+')',
 'prove force(unit,0,answer,"infeasible")'],6)
assert len(X)==7776 and len(set(X))==1984
assert all([v[n][i]for n in ['ga','gb','gc','gd','ge','gf','answer']]==circuit(x) for i,x in enumerate(X))
assert answers==v['answer']
distinct=Counter(X)
bad=[x for x in range(4096)if target(x>>2,0)!=circuit(x)[-1]]
assert len(bad)==22*64 and not set(bad)&set(X)
print('profile 3 full line',len(X),len(distinct),'first split',p,q,'off-support disagreements',len(bad))
def odd(x):return int(x%4==0)^int((x>>2)%4==0)^int(x>>4==0)
small=[(1,0),(2,0),(3,0),(0,1),(0,2),(0,3)]
def idx(a,b):return (small[a][0]<<4)|(small[b][0]<<2)|(small[a][1]^small[b][1])
witness=[[[cell[i],cell[j]]for i,j in product(range(6),repeat=2)if idx(i,j)==x]for x in range(64)]
# Odd presentation set c may not be substituted for the attained set E.
assert all(len(w)%2==odd(x)and bool(w)==(support(D[3])[x]!='.')for x,w in enumerate(witness))
extra=[x for x,w in enumerate(witness)if w and not odd(x)]
assert extra==[1,2,3]
ys=[idx(i,j)for i,j in product(range(6),repeat=2)]
rr={'unit':[1]*36,'trial':[int(bool(x)and x<4)for x in ys]}
for k in range(6):rr['m'+str(k)]=[x>>k&1 for x in ys]
v,z=runfile('Multiplicity',ys,rr,[
 ('ma',mul(xor('m0','unit'),xor('m1','unit'))),
 ('mb',mul(xor('m2','unit'),xor('m3','unit'))),
 ('mc',mul(xor('m4','unit'),xor('m5','unit'))),('odd',xor('ma','mb','mc'))],
 ['prove force(odd,1,trial,0)','prove force(unit,1,trial,"free")',
  'prove force(odd,0,trial,1)','refute force(unit,1,trial,0)'],3)
assert all(v['odd'][i]==odd(x)for i,x in enumerate(ys))
print('pair support',len(ys),'presentations',sum(map(bool,witness)),'distinct',sum(map(odd,range(64))),'odd, extras',extra)
# In the singular crossing test all 16 cross polar blocks are possible a priori.
def linear(cols,x):
    s=0
    for i,z in enumerate(cols):
        if x>>i&1:s^=z
    return s
cross=[]
for r in range(16):
    cols=[sum(1<<(j^1) for j in range(4)if j//2!=i//2 and (r>>(2*min(i,j)+max(i,j)-2))&1)for i in range(4)]
    err=[a^linear(cols,a) for a in cols]
    cross.append([cols,err])
assert [i for i,(_,e) in enumerate(cross) if not any(e)]==[0]
print('cross idempotents',1,'of',len(cross))
store('cross.json',dict(witness=witness,extra=extra,cross=cross,raw=raw,native=[n,z],split=[p,q]))
