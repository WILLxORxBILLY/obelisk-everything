"""The actual bank, full history fibre, signed decision and clean read circuit."""
from collections import Counter,defaultdict
from functools import lru_cache,reduce
from operator import xor
import itertools as it,json,sys
from pathlib import Path
assert __debug__
def save(name,obj):
    p=Path('data',name+'.json')
    s=json.dumps(obj,sort_keys=True,indent=1)+'\n'
    if '--write' in sys.argv:p.write_text(s)
    assert p.read_text()==s,name
def load(path):return json.loads(Path(path).read_text())
M=(22,41,73,134,97,146,148,104)
H=(36,96,67,99,100)
@lru_cache(None)
def B(x,y):return sum((r&y).bit_count()for i,r in enumerate(M)if x>>i&1)%2
def T(h,x):return x^(h*B(h,x))
def rank(V):
    D={}
    for x in V:
        while x:
            i=x.bit_length()
            if i not in D:D[i]=x;break
            x^=D[i]
    return len(D)
L=load('inputs/simultaneous-axis-replay.json')['simultaneous']
Z=[z for z in range(256) if not any(B(z,h)for h in H)]
Z0=[z for z in Z if not B(z,128)]
def begin(r,z=0):
    return ([1,2,4,8]if r['tag']=='E'else[14,13,11,7])+[16,32,64,128,r['h']^z]
def turn(v,i,j,hit=1):
    assert i!=j and B(v[i],v[j])==hit
    v[j]=T(v[i],v[j])
    assert rank(v)==8
def act(v,ops):
    for i,j in ops:turn(v,i,j)
def layout(r,z):
    v=begin(r,z);act(v,r['ops'])
    assert v==[x^z if x in H else x for x in r['final']]
    return v
def numbers(w):return [ord(a)-65 for a in w]
def inversion(w):return sum(a>b for i,a in enumerate(w)for b in w[i+1:])%2
def effect(w,p):
    for i in numbers(w):p=T(H[i],p)
    return p
def data(w):
    g=[128];m=[0]
    for i in numbers(w):
        if not B(g[-1],H[i]):return
        g.append(g[-1]^H[i]);m.append(m[-1]^1<<i)
    assert not B(g[4],100) and g[8]==128
    p=inversion(w);effects=[]
    for e in ('','E'):
        a=w[:4]+e+w[4:];t=list('*ABCDE')
        for i in numbers(a):t[0],t[i+1]=t[i+1],t[0]
        assert p==(t[1]=='C') and B(64,effect(a,64))==(p^int(bool(e)))
        effects.append(dict(permutation=''.join(t),columns=[effect(a,1<<i)for i in range(8)],probe=effect(a,64)))
    return dict(w=w,g=g,p=p,mask=m,distinct=len(set(w[:4]))==4,effects=effects)
W=sorted(filter(None,(data(''.join(x))for x in sorted(set(it.permutations('AABBCCDD'))))),key=lambda a:not a['distinct'])
assert len(W)==44 and sum(w['distinct']for w in W)==16
def read(v,z):
    a=lambda i,j:B(H[i]^z,v[j])
    u,t,b,c=a(0,1),a(0,4),a(1,3),a(3,2)
    return (u,t,b,c)
O=[[1,96,100,8,16,99,36,128,67],[14,96,11,100,16,99,36,128,67]]
def roster(v,z):
    return [a^z if a in H else a for a in v]
def population(n):return W[2:4] if n==2 else W[:n]
