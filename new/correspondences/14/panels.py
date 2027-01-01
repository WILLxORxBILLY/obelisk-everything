"""Compiled short panels. Low d bits are closed product syndromes.
High b bits are paired orientation checks. Fault labels -1 none, -2-j carry j."""
import os,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from core import *
# order E/U. Two-digit entries address the already installed bank.
menus={
 'E':[
 ('',[1]), ('02',[1,2]), ('02 67',[1,2,4]),
 ('02 05 36',[1,2,4,7]), ('02 35 37 46',[1,10,2,4,8]),
 ('02 04 35 38 46',[1,2,4,8,13,10]),
 ('02 04 38 67 37 02',[1,2,4,8,7,13,5]),
 ('02 04 35 37 37 46 78',[1,2,4,8,23,10,15,13])],
 'U':[
 ('',[1]), ('03',[1,2]), ('03 07',[1,2,4]),
 ('03 05 12',[1,2,4,7]), ('03 07 12 45',[1,12,2,4,8]),
 ('02 03 12 45 46',[1,2,4,8,12,15]),
 ('67 03 58 27 24 78',[1,2,4,8,7,13,14]),
 ('03 07 12 24 27 45 67',[1,2,20,8,7,10,12,14])]}
fragile={
 'E':[('',[1]),('67',[1,2]),('45 67',[3,1,2]),('04 23 37',[1,2,4,7]),('04 67 58 37',[5,4,1,2,3]),('02 04 38 67 37',[1,2,4,8,7,13])],
 'U':[('',[1]),('67',[1,2]),('27 02',[1,3,2]),('02 67 3a',[1,2,4,7]),('15 07 02 67',[2,1,5,7,3]),('27 78 07 45 35',[1,2,4,8,7,5])]}
bits=[[4,3,2,2,1,1,1,0],[4,3,3,2,2,1,1,0]]
def prepare(tag,k,bad=0):
 b=bits[bad][k];d=5-b
 names,weights=(fragile if bad and k<=5 else menus)[tag][k]
 edges=[tuple(int(x,16) for x in h) for h in names.split()]
 V=enter(tag,0)
 C=[weights[0]*int(x in H) for x in grades(V)]
 for a,(i,j) in zip(weights[1:],edges):
    born(V,i,j);C[i]^=a;C[j]^=a;C.append(a)
 assert len(C)==9+k and max(C)<1<<d
 t=C[7]
 # t=0 gives the extra split by a target colour, chosen all ones.
 r=0 if t else (1<<b)-1
 if not t:assert b and (not bad or b>=3)
 used={0:{0}};temporal=[0]*len(V)
 key=lambda a:min(a,a^r)
 if bad:
    for i in range(b):
        assert key(1<<i) not in used[0];used[0].add(key(1<<i))
 for i,c in enumerate(C):
    if i==7:temporal[i]=r;continue
    S=used.setdefault(min(c,c^t),set())
    col=next(y for y in range(1<<b) if key(y) not in S)
    S.add(key(col));temporal[i]=col
 if (k,bad) in [(2,0),(3,1)]:
    first={('E',2):[1,0,0,2,3,2,0,1,3],('U',2):[0,0,2,0,3,1,2,1,3],
           ('E',3):[1,0,0,0,2,1,2,3,3],('U',3):[2,0,3,0,3,2,0,1,3]}
    temporal=first[tag,k]+[0]*k
 col=[x+(y<<d) for x,y in zip(C,temporal)]
 lookup={}
 for a,y in [(-1,0)]+[(i,x) for i,x in enumerate(col) if i!=7]+[(-2-j,1<<(d+j)) for j in range(b*bad)]:
    for f in [0,1]:
        key0=y^(f*col[7]);assert key0 not in lookup
        lookup[key0]=(a,f)
 rows=[[i for i,c in enumerate(col) if c>>j&1] for j in range(5)]
 base=[reduce(mul,(V[i] for i in R),0) for R in rows[:d]]
 assert all(x in [0,256] for x in base)
 return dict(tag=tag,k=k,bad=bad,b=b,d=d,edges=edges,rows=rows,base=base,cols=col,lookup=lookup)
def pre(V,p):
 return reduce(xor,((x>>8)*(c>>p['d']) for x,c in zip(V,p['cols'])),0)
def read(V,p,carry):
 v=(carry^pre(V,p))<<p['d']
 for j,(idx,b0) in enumerate(zip(p['rows'],p['base'])):
    w=reduce(mul,(V[i] for i in idx),0)^b0
    assert w in (0,256)
    v^=(w>>8)<<j
 return v
def demo():
 out=[]
 for tag,k,bad in product(tags,range(8),range(2)):
    p=prepare(tag,k,bad)
    s=sum(c>>p['d']!=0 for c in p['cols'])
    print(tag,k,bad,'bits',p['b'],'steps',22+2*k,'support',s,'closed lengths',list(map(len,p['rows'][:p['d']])),len(p['lookup']))
    for m in range(256):
        V=enter(tag,m)
        for i,j in p['edges']:born(V,i,j)
        carry=pre(V,p)
        for v,(a,f) in p['lookup'].items():
            U=V[:];r=carry
            if a>=0:U[a]^=256
            elif a<-1:r^=1<<(-2-a)
            U[7]^=256*f
            y=read(U,p,r);assert y==v
            l,g=p['lookup'][y]
            if l>=0:U[l]^=256
            elif l<-1:r^=1<<(-2-l)
            U[7]^=256*g
            assert U==V and r==pre(U,p)
            for i,j in reversed(p['edges']):close(U,i,j)
            exitbank(tag,U);assert U==roots(tag,m)
    out.append(p)
 return out
if __name__=='__main__':
 s=json.dumps(demo(),separators=(',',':'))+'\n'
 if '--write' in sys.argv:open('panels.json','w').write(s)
 assert open('panels.json').read()==s
