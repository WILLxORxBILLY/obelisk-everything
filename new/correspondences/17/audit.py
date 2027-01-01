"""Exact lift and proof certificates, with zero-based phases, addresses and actors."""
from pathlib import Path
import os,sys,json,hashlib
os.chdir(Path(__file__).resolve().parent)
sys.path.insert(0,os.getcwd())
from orbit import *
from itertools import product
from collections import Counter

def bits(x):
    while x:
        k=x&-x
        yield k.bit_length()-1
        x^=k
def fold(values):return reduce(xor,values,0)
def mask(seq):return fold(1<<i for i in seq)
def rank(values):
    piv={}
    for v in values:
        while v:
            k=v.bit_length()
            if k not in piv:piv[k]=v;break
            v^=piv[k]
    return len(piv)
def rep(a,i):return 512*a+i
def lap(L):
    for i in range(L):
        yield i
def cyclic(b,M,jump):
    # No wrap at the cut. Each list specifies one chronological target.
    if jump==0:
        return [[i+x+y for y in (0,M) for x in (0,1,b,b+1)]for i in range(M-b-1)]
    R=[[i+x+y for y in (0,M) for x in (0,2*b)]for i in range(M-2*b)]
    return R+[[i+x+y for y in (0,M) for x in ([0,1,b,b+1] if jump==1 else [0,b,b+1,2*b+1])]for i in range(b-1)]
def links():
    return [[i,rep(a,i),i+1,rep(a,i+1)]for a in range(1,8) for i in range(511)]
def planes():return [[rep(i,0)for i in l]for l in [(0,1,2,3),(0,1,4,5),(0,2,4,6),(1,2,4,7)]]
def powdiff(i):return mask(j for j in range(i+1) if j&i==j)
def families():
 for B,M in [(2,8),(4,16),(8,32),(4,64),(8,256),(16,256),(32,512)]:
    m=M-B-1
    for kind in range(3):
        R=cyclic(B,M,kind)
        assert len(R)==rank(map(mask,R))==m
        assert max(t[-1]-t[0] for t in R)==M+[B+1,2*B,2*B+1][kind]
        assert sum(map(len,R))==[8*m,4*M-8,4*M-8][kind]
        assert rank(map(mask,R+cyclic(B,M,0)))==m
        if kind==2:
            for t in R:
                for i,j in enumerate(t):assert sum((j^k)&1 for k in t[:i])%2==0
 return True

def construct():
    Y,A,F,d,probes=carrier()
    starts=list(map(lambda s:int(s,16),json.load(open('words.json'))['words'][0]['initial']))
    delta=[v^Y[0] for v in starts]
    D=[delta[i] for i in (1,2,4)]
    assert delta==[lin(D,i)for i in range(8)]
    assert delta==[0,576,640,192,768,320,384,960]
    assert not any(par(row(x,d)&y) for x in D for y in A+D)
    assert rank(F+list(map(lambda v:row(v,d),D)))==530
    n,decode=span(A)
    assert len(A)==n==527 and rank(A+Y)==527
    G=[mask(i for i,u in enumerate(A) if par(u&f)) for f in F]+[0]*3
    assert rank(G)==526 and G[0]==G[1] and rank(Y+D)==268
    # In actor coordinates the strictly lower part records inversions.
    L=[(r&((1<<i)-1))^((1<<i) if i<527 else 0)for i,r in enumerate(G)]
    def form(x):return fold(L[i]for i in bits(x))
    def B(x,y):return par(fold(G[i]for i in bits(x))&y)
    def mul(a,b):
        x,s=a;y,t=b
        return x^y,s^t^par(form(x)&y)
    X=[decode(v)[1]for v in Y]
    c=X[0]^X[8]^X[256]^X[264]
    assert c==3 and X[0].bit_count()==253
    assert all(par(x&form(x)) for x in X)
    assert not par(c&form(c)) and not any(par(g&c)for g in G)
    # For every input phase issue all 527 signed turns, even on misses.
    Z=[];s=0;hits=[];x=X[0]
    for i in range(512):
        assert x==X[i]
        Z.append(s);h=0
        for j,g in enumerate(G[:527]):
            if par(x&g):
                h^=1<<j;s^=par(L[j]&x);x^=1<<j
        hits.append(h)
    assert (x,s)==(X[0],0)
    assert rank(hits)==264
    # Hit string as a linear function of actor signs.
    cols=[mask(i for i,m in enumerate(hits) if m>>j&1) for j in range(527)]
    assert all(par(m)==0 for m in cols)
    prefixes=[];z=0
    for h in hits:prefixes.append(z);z^=h
    assert z==0
    sig=[mask(i for i,m in enumerate(prefixes)if m>>j&1)for j in range(527)]+[(1<<512)-1]
    assert rank(sig)==265
    def word(k):
        a,i=divmod(k,512)
        return X[i]^(a<<527),Z[i]
    def act(R,y):
        p=(y,0)
        for j in R:
            q=word(j)
            assert B(q[0],p[0])==1,(j,R)
            p=mul(q,p)
        assert p==(y,0),(R,p)
    # The 256 witnesses of the hidden direction are signed-equal before faults.
    lifts=[]
    for i in range(256):
        v=(0,0)
        for j in (i,i+8,i+256,(i+264)%512):v=mul(v,word(j))
        lifts.append(v)
    assert len(set(lifts))==1 and lifts[0][0]==c
    samples=[]
    _,probe=span([mask(i for i,x in enumerate(Y)if par(x&f)) for f in F])
    three=[]
    for r in range(3):
        onset=mask(i for i in range(256) if i%3==r or (i-9)%3==r)
        rem,y=probe(onset^(onset<<256))
        assert not rem
        three.append(y)
    U=1<<526
    assert all(B(U,x)==1 for x in X)
    assert all(par(F[526]&x)for x in Y)
    reference=cyclic(8,256,0)
    assert rank([mask(t)for t in reference]+list(sector_basis()))==247
    assert all(not par(z&mask(t)) for z in sig for t in reference)
    for kind in range(3):
        R=cyclic(8,256,kind)
        for ids in R:
            if kind==0:y=three[ids[0]%3]
            elif kind==2:y=U
            elif len(ids)==4:y=mask([510,524])^(U if ids[0]%16 in (0,2,4,6,9,11,13,15) else 0)
            elif ids[0]%2==0:y=mask([510,524,526])
            else:y=mask([510,524])
            act(ids,y)
        samples.append((len(R),sum(map(len,R)),max(z[-1]-z[0] for z in R)))
    allrows=cyclic(8,256,2)+links()+planes()
    for r in allrows:act(r,U)
    rr=[mask(t) for t in allrows]
    assert rank(rr[:-4])==3824 and rank(rr)==3828
    assert sum(map(len,allrows))==15340
    # Inverse synthesis of the 527 sign choices for arbitrary admissible words
    # checked on every generating column and on a non-stationary one.
    _,solve=span(cols)
    def diff(z):return z^((z>>1)|((z&1)<<511))
    for z in sig:
        rem,m=solve(diff(z))
        assert not rem and fold(cols[j] for j in bits(m))==diff(z)
    assert solve(diff(1))[0]
    twisted=mask(i for i in range(512) if i&265==265)
    assert all(par(twisted&mask(t))for t in reference) and rank(sig+[twisted])==266
    # Compute the missing direction's dual twist by the actual sign reader.
    srow=row(1<<(2*d),d)
    sc=mask(i for i,v in enumerate(Y) if par(srow&v))
    assert sc==mask(i for i,t in enumerate(packet()[0]) if t)
    assert rank(cols+[sc])==265 and par(sc)==0
    tw=0;f=0
    for i in range(512):
        tw|=f<<i;f^=sc>>i&1
    assert f==0 and rank(sig+[tw,twisted])==266
    # Actual syndrome example where one incompatible endpoint passes 246 of 247 checks.
    rm=mask(t[0] for t in reference)
    assert rm.bit_count()==247
    lag=[len([r for r in allrows if len(r)==q]) for q in (4,8)]
    data=dict(sign=Z,rows=reference,short=allrows[:247],twist=list(bits(tw)),G=[list(bits(g))for g in G[:527]],
              hit=[h.bit_count() for h in hits],central=lifts[0][1],seeds=[list(bits(X[0]))],
              probes=[list(bits(x))for x in three],schedules=samples,counts=lag)
    return data,(G,L,form,mul,B,word,act,U)
if __name__=='__main__':
    assert families()
    data,_=construct()
    print('A 527, pairing 526, W 265, full roster 268, c = a0 + a1, q(x0) = 1')
    print('signed hits',sum(data['hit']),'baseline minus',sum(data['sign']),'c sign',data['central'])
    print('chronological',data['schedules'])
    print('test counts by length 4,8',data['counts'],'all affine',3828,15340,'free starts',3824,15324)
    s=json.dumps(data,separators=(',',':'))+'\n'
    if '--write' in sys.argv:Path('atlas.json').write_text(s)
    assert Path('atlas.json').read_text()==s
    print('atlas',hashlib.sha256(s.encode()).hexdigest())
