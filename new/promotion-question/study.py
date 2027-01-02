"""Independent finite audits. State labels and linear forms use binary masks."""
import json,itertools as it,collections
from functools import reduce
from operator import xor
from pathlib import Path
assert __debug__
def save(k,d):Path('evidence/'+k+'.json').write_text(json.dumps(d,separators=(',',':'),sort_keys=True)+'\n')
def span(g):
 out=[0]
 for a in g:out.extend([b^a for b in out])
 return out
def dot(a,b):return (a&b).bit_count()%2
class Bank:
 def __init__(self,rows):
  self.r=len(rows)
  self.E=[1<<i for i in range(self.r)]
  self.V=range(1<<self.r)
  self.mat=span(rows)
  self.B=[[dot(self.mat[x],y) for y in self.V]for x in self.V]
  self.q=[(x.bit_count()+sum(self.B[a][x&(a-1)]for a in self.E if x&a))%2 for x in self.V]
  assert len(set(self.mat))==len(self.V)
  assert all(self.q[x^y]==self.q[x]^self.q[y]^self.B[x][y] for x in self.V for y in self.V)
 def T(self,a,x):return x^(self.B[a][x]*a)
 def P(self,a,x):return (a^x)*self.B[a][x]
 def hot(self,a):return [x for x in self.V if self.B[a][x]]
 def pairs(self,a):return [[x,x^a]for x in self.hot(a)if x<x^a]
 def read(self,x,R):return sum(self.B[x][b]<<i for i,b in enumerate(R))
small=Bank([2,1])
four=Bank([2,1,8,4])
cube=Bank([22,41,73,134,97,146,148,104])
def rank(U):
 piv={}
 for x in U:
  while x:
   if x.bit_length()not in piv:piv[x.bit_length()]=x;break
   x^=piv[x.bit_length()]
 return len(piv)
def gain(M,x,y):return M.T(x,y)^y
def route(M,x,y,z):
    u=gain(M,x,y)
    v=gain(M,y^z,u)
    return gain(M,z^v,u)^v
def demo(M,a,b):
    B=M.B;V=M.V
    assert B[a][b]
    t=next((i for i in V if i and B[a][i]==B[b][i]==0),None)
    h=a^b
    p=[B[a][x] for x in V];q=[B[b][x]for x in V];f=[i&j for i,j in zip(p,q)]
    c=[gain(M,b,gain(M,x,a)) for x in V]
    s=[gain(M,b,gain(M,a,x)) for x in V]
    assert c==[b*i for i in f] and s==[b*i for i in p]
    assert f==[B[x][c[x]]for x in V]==[B[x][s[x]]for x in V]
    assert all(any(B[i][x]!=f[x]for x in V)for i in V)
    assert [f[a],f[b],f[h]]==[0,0,1]
    # Direct feedback on the same positive pair loses injectivity.
    direct=[M.T(c[x],x) for x in V]
    assert direct[a]==a==direct[h]
    assert all(M.T(c[x],M.T(c[x],y))==y for x in V for y in V)
    assert all(B[a][M.T(c[x],a)]==f[x]for x in V)
    D=dict(r=M.r,a=a,b=b,h=h,t=t,p=p,q=q,f=f,c=c,s=s,direct=direct,
           grid=[[B[z][y] for y in [0,a,b,h]] for z in [0,a,b,h]])
    if t is not None:
        g=[x^gain(M,t,gain(M,gain(M,x,a),b)) for x in V]
        assert g==[M.T(t,x) if f[x] else x for x in V]
        assert all(g[g[x]]==x and f[g[x]]==f[x] for x in V)
        moved=[x for x in V if x!=g[x]]
        assert len(moved)==len(V)//8
        D.update(g=g,moved=moved,cycles=len(moved)//2)
    print("Rank",M.r,"signals",len(V),"two-slot inverse trials",len(V)**2,"in-place swaps",D.get("cycles",0))
    return D
def checkMenus():
    # All 2^15 zero-at-zero functions on rank four. Exhaust menus and independent linear restrictions.
    M=four; full=(1<<15)-1
    masks=[sum(v<<j for j,v in enumerate(r[1:]))for r in M.B]
    counts={}
    for k in range(1,6):
        for C in it.combinations(masks,k):
            agree=full
            for c in C[1:]:agree&=~(c^C[0])
            free=full^agree
            j=free
            while True:
                counts.setdefault((agree&C[0])|j,k)
                if not j:break
                j=(j-1)&free
        if len(counts)==1<<15:break
    assert len(counts)==1<<15
    spaces={frozenset([0])}
    for d in range(4):
        spaces.update([A|{a^i for a in A}for A in list(spaces)for i in M.V])
    assert len(spaces)==67
    linear={}
    for H in sorted(spaces,key=len,reverse=True):
        mask=sum(1<<(i-1)for i in H if i)
        free=full^mask
        for low in {a&mask for a in masks}:
            j=free
            while True:
                linear.setdefault(low|j,6-len(H).bit_length())
                if not j:break
                j=(j-1)&free
    assert counts==linear
    totals=sorted(collections.Counter(counts.values()).items())
    for bits in it.product([0,1],repeat=6):
        g=0
        for b,(i,j) in zip(bits,it.combinations(M.E,2)):
            if b:g^=masks[i]&masks[j]
        ev=[0]+[(g>>i)&1 for i in range(15)]
        r=rank([sum((ev[x^y]^ev[x]^ev[y])<<j for j,y in enumerate(M.E)) for x in M.E])
        assert all(counts[g^m]==1+r//2 for m in masks)
    print('Rank four all 32768 zero-preserving functions. Minimum menu histogram',totals)
    return totals
if __name__=='__main__':
    for M in (small,four):
        assert all(route(M,x,y,z)==M.B[x][y]*z for x,y,z in it.product(M.V,repeat=3))
    print('Three-turn masks',4**3+16**3)
    D=[demo(M,1,2)for M in [small,four,cube]]
    save('cases',dict(demo=D,menus=checkMenus()))
