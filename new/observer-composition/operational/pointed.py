"""Charged initial profile, all sizes and receipt schemes. Check the shear realization too."""
import json,sys
from pathlib import Path
from bisect import bisect_right
sys.path.insert(0,'peer/join')
import join as J
from control import B,paths
alphabet={x:[a for a in range(1,16) if B(4,x,a)] for x in range(1,16)}
assert all(len(row)==8 for row in alphabet.values())
def end(x,w):
    for a in w:
        assert a in alphabet[x]
        x^=a
    return x
class Packed:
    def __init__(self,row):
        self.t=[1]+row['T'][1:]
        self.tag=row['patterns']
        self.offset=row['offset']
        self.blocks=[0]
        for i,t in enumerate(self.t):
            self.blocks.append(self.blocks[-1]+15*8**i*t)
    def encode(self,x,w,j=0):
        n=len(w)
        assert 0<=j<self.t[n] and x in alphabet
        i=x-1
        for a in w:
            i=i*8+alphabet[x].index(a)
            x^=a
        return self.blocks[n]+i*self.t[n]+j
    def decode(self,z):
        assert 0<=z<self.blocks[-1]
        n=bisect_right(self.blocks,z)-1
        i,j=divmod(z-self.blocks[n],self.t[n])
        x=u=1+(i>>3*n)
        w=[]
        for p in reversed(range(n)):
            a=alphabet[u][(i>>3*p)&7]
            w.append(a)
            u^=a
        return x,tuple(w),j
    def join(self,L,R):
        x,v,i=self.decode(L)
        y,w,j=self.decode(R)
        n,k=len(v+w),len(v)
        if not v or not w or n>8 or end(x,v)!=y:raise ValueError('join refused')
        return self.encode(x,v+w,self.offset[n][k-1]+i*self.t[len(w)]+j),self.tag[n][k-1]
    def undo(self,z,u):
        x,v,j=self.decode(z)
        n=len(v)
        for k,(a,o) in enumerate(zip(self.tag[n],self.offset[n]),1):
            if a==u and o<=j<o+self.t[k]*self.t[n-k]:
                i,r=divmod(j-o,self.t[n-k])
                return self.encode(x,v[:k],i),self.encode(end(x,v[:k]),v[k:],r)
        raise ValueError('undo refused')
plans=json.load(open('../history/split.json'))
stats=[]
for row in plans:
    p=Packed(row)
    tests=0
    for n,t in enumerate(p.t):
        for z in [p.blocks[n],p.blocks[n+1]-1]:
            assert p.encode(*p.decode(z))==z
        for k in range(1,n):
            for x in alphabet:
                for a in [alphabet[x][0],alphabet[x][-1]]:
                    y=end(x,(a,)*k)
                    for i in range(p.t[k]):
                        for j in range(p.t[n-k]):
                            pair=p.encode(x,(a,)*k,i),p.encode(y,(a,)*(n-k),j)
                            assert p.undo(*p.join(*pair))==pair
                            tests+=1
    size=p.blocks[-1]
    stats.append(dict(states=size,bits=(size-1).bit_length(),checks=tests,
        aaa=[p.join(p.encode(4,(1,)*i),p.encode(end(4,(1,)*i),(1,)*(3-i))) for i in [1,2]]))
assert [s['bits'] for s in stats]==[37,33,31,30,30,30,29]
p=Packed(plans[0])
def compress(tree):
    x,X=tree
    _,a,c=J.peel(4,x,X)
    if c==3:return p.encode(x,(a,))
    return p.join(*map(compress,J.split(4,tree)))[0]
def expand(z):
    x,v,j=p.decode(z)
    if len(v)==1:return J.leaf(4,x,v[0])
    L,R=p.undo(z,0)
    return J.join(4,expand(L),expand(R))
seen=set()
for n in range(1,4):
    for w in paths(4,1,n):
        for t in J.trees(w):
            tree=J.make(4,1,t)
            code=compress(tree)
            assert code not in seen and expand(code)==tree
            assert p.decode(code)[:2]==(1,w)
            if n>1:assert tuple(map(compress,J.split(4,tree)))==p.undo(code,0)
            seen.add(code)
assert len(seen)==1096
for j in [0,p.t[8]-1]:
    z=p.encode(4,(1,)*8,j)
    assert compress(expand(z))==z
print('Pointed archive',[(s['states'],s['bits']) for s in stats],sum(s['checks'] for s in stats),'label tests. Shear to packed and back',len(seen),'rank-four trees from 1 and two depth-eight extremes.')
Path('pointed.json').write_text(json.dumps(stats,indent=2)+'\n')
