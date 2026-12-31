"""Explicit linear functionals and contact words in the existing installation."""
from pathlib import Path
import hashlib,json,sys,runpy,os
from collections import Counter
from fractions import Fraction as Q
from math import sqrt,log2
if not __debug__:raise RuntimeError("use assertions")
here=Path(__file__).resolve().parent
os.chdir(here)
def save(name,data):
    txt=json.dumps(data,default=str,separators=(',',':'))+'\n'
    path=here/(name+'.json')
    if '--build' in sys.argv:path.write_text(txt)
    assert path.read_text()==txt
def readfile(path,digest):
    text=Path(path).read_bytes()
    assert hashlib.sha256(text).hexdigest()==digest
    return json.loads(text)
def bit(x):return x.bit_count()%2
N=512;I=range(N);J=range(256)
equ=readfile('../receipt/equilibrium.json','bae78be863c43c82426b7076dd4cf6f5cda9d33414d15684850bb8b2c83740de')
init=readfile('../prepare/install.json','2502d8e3937b9d3de67f0abf11ef7667f1ba3dbb3cc9dce2b2ce36c77ceeae79')
prog=readfile('../cycle/native/words.json','d487c75e0bf21b5f06f79de00a30e6721fca28e353a77d16d557e998593ff0d8')
w=init['phase'];s=list(map(int,prog['trace']))
assert w==equ['phaseWords']==[sum(s[(i+j)%512]<<j for j in range(9))for i in I]
h=[s[i]^s[(i+4)%512]^s[(i+6)%512]^s[(i+10)%512] for i in I]
assert h==equ['minus']
Z=equ['receipt']
ALL=(1<<N)-1
def pack(x):return sum(a<<i for i,a in enumerate(x))
def expand(x):return [(x>>i)&1 for i in I]
def rot(x,j=1):return ((x>>j)|(x<<(512-j)))&ALL
def rank(x):
    c=0
    while x:c+=1;x^=rot(x)
    return c
def basis(columns):
    B={}
    for t,tag in columns:
        while t:
            n=t.bit_length()
            if n not in B:
                B[n]=(t,tag)
                break
            y,z=B[n];t^=y;tag^=z
    return B
def solve(B,t):
    a=0
    while t:
        v,k=B[t.bit_length()];t^=v;a^=k
    return a
F=pack(h)
assert rank(F)==259 and rank(pack(Z))==511
SPLIT=[j for j in J if h[j]!=h[j+256]]
PLUS=[j for j in J if h[j]==h[j+256]==0]
MINUS=[j for j in J if h[j]==h[j+256]==1]
assert SPLIT==[j for j in J if j%4<2] and len(PLUS)==len(MINUS)==64
def make(n,same):
    assert same%2==0 and 0<=same<=n<=128
    pairs=set(PLUS[:same//2]+MINUS[:same//2]+SPLIT[:n-same])
    G=pack([h[i]^(i%256 in pairs) for i in I])
    assert (G^F).bit_count()==2*n and G.bit_count()==256 and rank(G)==259
    return G
def grid(n):return make(n,2*((n+1)//4))
def table(G):return [[sum(a==x and b==y for a,b in zip(h,expand(G)))for x in [0,1]]for y in [0,1]]
def density(x):
    return -sum(p*log2(p)for p in ((1+float(x))/2,(1-float(x))/2)if p)
def score(b,a=Q(4,147),d=Q(6,7)):
    U=a*(1-b*b);t=d*d+U
    C=float(a)*density(b);S=density(sqrt(t))
    return dict(b=b,U=U,t=t,C=C,S=S,total=C+S,residual=3*t*t-64*U)
# Read a column directly by the pairing with a prepared point.
leaf=(1<<266)-1
hub,H,T=[1<<j for j in (532,533,534)]
m=1<<9;d=(1<<6)^m
def listener(j):return 1<<(266+j)
k=listener(0)^listener(3)^listener(6)
def dual(x):
    return ((x&leaf)<<266)^((x>>266)&leaf)^(hub*bit(x&4095))^(4095*bit(x&hub))^(H*bit(x&T))^(T*bit(x&H))
def B(x,y):return bit(dual(x)&y)
def start(i,A):
    q=w[i];p=int(init['private'][i],16)
    a=((q>>1)&63)|((q>>7)<<10)
    a|=((A^a^(a>>3))&7)<<6
    a|=(bit(a)^(q&1))<<9
    return hub|a|T|((p&((1<<254)-1))<<12)|(H*(p>>254))
X=[[start(i,A)for i in I]for A in range(8)]
def trace(a):return pack(B(a,x)for x in X[0])
axes=[m,hub]+[listener(i)for i in [*range(6),*range(10,266)]]+[T]
piv=basis((trace(a),a) for a in axes)
layout=basis((rot(F,i),1<<i)for i in range(259))
assert len(piv)==265 and len(layout)==259
assert all(B(a,d)==0 and rank(trace(a))<=265 for a in axes)
assert len(basis((x,0)for x in X[0]))==265
assert all(B(d,x)==0 and B(m,x)==1 for row in X for x in row)

def step(W,x):
    for a,b in W:x^=a*bit(b&x)
    return x
def shifts(g):
    mask=solve(layout,g)
    out=[i for i in range(259) if mask>>i&1]
    v=0
    for i in out:v^=rot(F,i)
    assert v==g
    return out
v=(1<<7)^m
l=listener(1)^listener(4)^listener(7)
def device(a):
    e=(1<<11)^m if B((1<<11)^m,a) else next((1<<j) for j in range(12,266) if B(1<<j,a))
    M=m^(B(a,m)*e)
    assert B(M,a)==0 and B(a,e)==1 and B(M,e)==0
    assert all(not B(r,x) for r in [e,d,v] for x in X[0])
    assert all(not B(r,t) for r in [a,M,e,d,v] for t in [d,v])
    return [(p,dual(p)) for p in [a^M,a^M^d,a,a^v]],e
def capture(W,e,x,site,u,i,more=True):
    y=step(W,x)
    change=x^y
    win=change^e^step([(change,dual(change))],e)
    assert win==change==[d,v][site] and y==X[u^(1<<site)][i]
    assert (B(k,change),B(l,change))==(1-site,site)
    assert step(reversed(W),y)==x
    assert B(win,k^l)==1 and step([(win,dual(win))],k^l)==k^l^win
    assert B(step(W,k),y)==B(k,x) and B(step(W,l),y)==B(l,x)
    if more:
        assert step(W[2:] if not site else W[:2],x)==x
        for idx in (2*site,2*site+1):
            diff=x^step(W[:idx]+W[idx+1:],x)
            assert diff and B(e,diff) and diff^diff*B(e,diff)==0
def check(n):
    G=grid(n);a=solve(piv,G);acts,e=device(a)
    assert trace(a)==G and B(a,d)==0
    assert table(G)==[[256-n,n],[n,256-n]]
    for u in range(8):
        for i,x in enumerate(X[u]):
            capture(acts,e,x,(G>>i)&1,u,i)
    assert step(acts,0)==0
    return dict(n=n,actor=hex(a),turns=[hex(p) for p,b in acts],witness=hex(e),
                weight=a.bit_count(),slides=shifts(G),bits=expand(G),**score(Q(128-n,128)))
if __name__=='__main__':
    walk=[(a,dual(a))for a in map(lambda x:int(x,16),prog['words'][0]['actors'])]
    assert len(walk)==527
    for row in X:
        for i,x in enumerate(row):
            y=step(walk,x)
            assert y==row[(i+1)%512] and step(reversed(walk),y)==x
    print('Verified prescribed advance and inverse on 4096 installed starts. Rank',len(piv),len(layout))
    axes8=[X[0][0]^X[i][0]for i in range(8)]
    assert all(not B(l,u)for l in axes for u in axes8)
    assert all(X[0][i]^X[A][i]==axes8[A]for i in I for A in range(8))
    series=[check(n) for n in range(129)]
    assert max(series,key=lambda x:x['total'])['n']==18
    for n in [0,17,18,128]:
        r=series[n]
        print('n',n,'active bias',r['b'],'U',r['U'],'t',r['t'],'S+C %.12f'%r['total'],'actor weight',r['weight'],'slide count',len(r['slides']))
    assert all(r['residual']>0 for r in series[:-1]) and series[-1]['residual']==0
    save('rig',dict(series=series,mask=hex(d),probe=hex(k),activity=hex(m),sign=h,phase=w))
    print('129 x 4096 captures checked, skips, carried controls and inverse. Flats project to zero.')
