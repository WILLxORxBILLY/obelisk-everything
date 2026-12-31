"""Actual profile membership and armed-contact replay for Report 30."""
from pathlib import Path
from itertools import product
from collections import Counter
from fractions import Fraction as Q
from hashlib import sha256
import json,csv,sys
if not __debug__:raise RuntimeError("enable assertions")
study=Path(__file__).resolve().parents[2]
samples=("Capture",)

def load(key,h):
    data=(study/key).read_bytes()
    assert sha256(data).hexdigest()==h
    return data.decode()
def bit(x):return x.bit_count()&1
def bits(x):
    while x:
        yield (x&-x).bit_length()-1
        x&=x-1
def sum2(xs):
    v=0
    for x in xs:v^=x
    return v
def act(a,x):return x^(a if B(a,x) else 0)
def apply(word,x):
    for a in word:x=act(a,x)
    return x
c,H,T=[1<<j for j in [532,533,534]]
def listener(i):return 1<<(266+i)
def form(x):
    lo=(1<<266)-1
    return (x&lo)<<266 ^ ((x>>266)&lo) ^ (4095 if x&c else 0) ^ (c if bit(x&4095)else 0) ^ (T if x&H else 0) ^ (H if x&T else 0)
def B(a,x):return bit(form(a)&x)
e0=1<<13
f=sum(listener(i)for i in [1,3,5,11,13])
m0=1<<9
u,v,t=[m0^(1<<(6+j))for j in range(3)]
k,l,o=[sum(listener(j+d)for d in (0,3,6)) for j in range(3)]
def state(q,a,z):
    w=((q>>1)&63)^((q>>7)<<10)
    w^=((a^w^(w>>3))&7)<<6
    w^=(bit(w)^(q&1))<<9
    return c|w|T|((z&((1<<254)-1))<<12)|(H*(z>>254))

def loadraw():
    table=load('signed/atlas/partition1.csv','b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb')
    rows=[tuple(map(int,r[:4])) for r in list(csv.reader(table.splitlines()))[1:]]
    S=list(map(int,load('cycle/winner.txt','940fa34b84d2bba77faed1aad98008f34def1240d54e73c8dfa8d3f15422b65c').strip()))
    prep=json.loads(load('prepare/install.json','2502d8e3937b9d3de67f0abf11ef7667f1ba3dbb3cc9dce2b2ce36c77ceeae79'))
    cycle=json.loads(load('cycle/native/words.json','d487c75e0bf21b5f06f79de00a30e6721fca28e353a77d16d557e998593ff0d8'))
    W=prep['phase'];Z=[int(x,16)for x in prep['private']]
    assert len(rows)==4382 and sum(r[-1]for r in rows)==150528
    assert rows[:286]==[(j,0,1-2*int(j>=269),512)for j in range(286)]
    assert W==[sum(S[(i+j)%512]<<j for j in range(9))for i in range(512)] and sorted(W)==list(range(512))
    X=[[state(q,a,z)for q,z in zip(W,Z)]for a in range(8)]
    F=[sum(S[(i+j)%512]for j in [0,4,6,10])%2 for i in range(512)]
    word=[int(p,16)for p in cycle['words'][0]['actors']]
    assert len(word)==527 and sum(F)==256
    for a,line in enumerate(X):
        for i,x in enumerate(line):
            assert rows[286+a*512+W[i]]==(286+a,W[i],1-2*S[i],1)
            assert apply(word,x)==line[(i+1)%512]
            assert [B(h,x) for h in (f,k,l,o,c,m0,e0)]==[F[i],a&1,a>>1&1,a>>2,S[i],1,0]
    print("Verified 4382 raw rows, phase assignment, 4096 advances and signed comparisons.")
    return X,F,W

def local(g,m,e,native):
    axes=[g,e,m,c,u,k,v,l,t,o]
    assert all(B(a,b)==(i^j==1)for i,a in enumerate(axes)for j,b in enumerate(axes))
    def encode(x):return sum(B(p,x)<<(j^1)for j,p in enumerate(axes))
    def pair(i,r):
        return (g^((1-i)*m)^(r*t),g^((1-i)*m)^(r*t)^[u,v][i])
    columns={}
    coords=dict(z=0,h=encode(c^e),b=encode(g^m),d=encode(g^v),at=encode(g^t),bt=encode(g^m^t),gt=encode(g^u^m^t),dt=encode(g^v^t),g=encode(g^m^u),j=encode(c^l),q=encode(c^l^e),gate=encode(k^l))
    for idx,(i,r,w) in enumerate([(-1,0,0)]+list(product([0,1],[0,1],range(4)))):
        x=[c,c^e,0][i];a=pair(0,r)+pair(1,r)
        ops=[p for j,p in enumerate(a)if i!=j//2 or w>>(j%2)&1]
        y=apply(ops,x);diff=x^y
        cred=diff^e^act(diff,e)
        call=act(cred,k^l)
        coords.update({'dif'+str(idx):encode(diff),'cred'+str(idx):encode(cred),'call'+str(idx):encode(call)})
        assert apply(reversed(ops),y)==x and act(cred,call)==k^l
        assert B(apply(ops,k),y)==B(apply(ops,l),y)==0
        L,R=[apply(ops,p)for p in [k,l]]
        kw=dict(alias=r,keptfirst=w&1,keptlast=w>>1,bothleft=int(i==0 and w==3),bothright=int(i==1 and w==3),
            site=int(i==1),active=int(i!=-1),scratch=B(e,diff),left=B(k,diff),right=B(l,diff),third=B(o,diff),
            internal=int(bool(w&1 and r)),one=int(w in (1,2)),either=int(w==3),firstquery=B(c^l,diff),adaptive=int(w==3),
            xr=B(c,L),xl=B(e,L),yr=B(c,R),yl=B(e,R),carriedone=0,carriedtwo=0,firstok=B(k,cred),lastok=B(l,cred),
            zero=0,cleanone=B(k,cred),cleantwo=B(l,cred),cleanthird=0,cleanpulse=0,firstaction=B(k,call),lastaction=B(l,call),
            undoneone=0,undonetwo=0)
        kw.update({'undo'+p:0 for p in 'aemcukvlto'})
        for name,value in kw.items():columns.setdefault(name,[]).append(value)
    if native:
        actual=native['Capture']
        assert columns=={k:v for k,v in actual.items() if isinstance(v,list)}
        assert coords=={k:v['coord'] for k,v in actual.items()if isinstance(v,dict) and 'coord'in v}
        print('Native projection agrees on',len(columns),'reads and',len(coords),'profiles')

def vectors(X,F,W):
    def seq(y):return sum(x<<i for i,x in enumerate(y))
    def rank(z):
        n=0
        while z:
            z^=(z>>1)^((z&1)<<511);n+=1
        return n
    g=seq(F)
    assert rank(g)==259
    old=seq(int(16<=q%128<=23 or q%128==31) for q in W)
    assert old.bit_count()==36 and (old^g).bit_count()==256
    assert rank(old)>265
    print('Report 29 error and output ranks',rank(old),rank(old^g),'| four-slide rank',rank(g))
    # Construct the actual fixed listeners for all 129 noise levels.
    # Use the N^9,...,N^264 coordinates of the installed word.
    bank=[listener(12+i)for i in range(254)]+[T^c,m0]
    piv={}
    for a in bank:
        x=seq(B(a,p) for p in X[0])
        while x:
            n=x.bit_length()
            if n not in piv:
                piv[n]=x,a;break
            p,s=piv[n];x^=p;a^=s
    assert len(piv)==256
    def compile(z):
        a=0
        while z:
            x,y=piv[z.bit_length()];z^=x;a^=y
        return a
    pairs=[i for i in range(256) if F[i]!=F[i+256]]
    assert len(pairs)==128
    for j in range(129):
        flag=[int((i%128 in range(7,16)) if j==18 else (i%256 in pairs[:j])) for i in range(512)]
        mask=seq(flag);G=compile(mask)^f
        assert rank(mask)<=256 and rank(mask^g)==259
        # Choose a common public silent displacement as dual even if a
        # generic mask has a listener-13 coefficient of its own.
        e=(1<<11)^m0 if j not in (0,18) else e0
        m=m0^(e*B(m0,G))
        assert B(e,G)==1 and B(e,m)==B(m,G)==0
        assert all(B(z,a)==0 for a in (u,v,t)for z in (G,e,m))
        assert all(B(e,x)==0 and B(m,x)==1 for x in X[0])
        assert all(B(G,x)==(F[i]^flag[i])for i,x in enumerate(X[0]))
        counts=Counter(zip(F,[F[i]^flag[i]for i in range(512)]))
        assert [counts[x,y]for x,y in product([0,1],repeat=2)]==[256-j,j,j,256-j]
        if j==18:
            assert m==m0 and rank(mask)==128
            assert (G^f)==sum(listener(12+i)for i in [128,135,136,159,166,167,171,172,173,175,179,180,181,183,184,189,197,200,204,205,207,209,210,215,216,218,220,222,223,224,227,230,231,232,240,241,242,246,247,248,249,252,253])
            print('Optimum error listener',hex(G^f),'weight',(G^f).bit_count(),'rank',rank(mask))
        yield j,G,m,e,flag

def capture(X,F,W,native):
    settings=[]
    for j,g,m,e,flag in vectors(X,F,W):
        left=g^m
        healthy=[left,left^u,g,g^v]
        assert apply(healthy,0)==0
        for i,x in enumerate(X[0]):
            assert apply(healthy,x)==X[1<<(F[i]^flag[i])][i]
        for a in range(8):
            delta=X[0][0]^X[a][0]
            assert all(z^delta==x for z,x in zip(X[0],X[a]))
            assert all(B(v,delta)==0 for v in healthy)
        p=Q(128-j,128)
        settings.append(dict(j=j,mean=str(p),U=str(Q(4,147)*(1-p*p)),selector=hex(g),marker=hex(m),
            witness=hex(e),turns=list(map(hex,healthy)),mistakes=[i for i,y in enumerate(flag) if y]))
        if j not in (0,18):continue
        local(g,m,e,native)
        checked=0
        obs=Counter()
        for a,line in enumerate(X):
            for i,x in enumerate(line):
                site=F[i]^flag[i]
                assert B(g,x)==site and B(m,x)==1 and B(e,x)==0
                for r in range(2):
                    word=[p^(r*t)for p in healthy]
                    assert [B(p,x) for p in word]==[1-site]*2+[site]*2
                    assert apply(word,x)==X[a^(1<<site)][i]
                    assert B(o,x^act(word[2*site],x))==r
                    assert all(B(apply(word,probe),apply(word,x))==B(probe,x) for probe in (k,l))
                    for w in range(4):
                        ops=[p for n,p in enumerate(word)if site!=n//2 or w>>(n%2)&1]
                        y=apply(ops,x)
                        assert apply(reversed(ops),y)==x
                        diff=x^y
                        ticket=diff^e^act(diff,e)
                        assert ticket==([u,v][site]if w==3 else 0)
                        assert B((l^c^e if B(l^c,diff) else k),diff)==int(w==3)
                        assert (B(l^c,diff) if w==3 else site)==site
                        assert B(e,y)==int(w in (1,2))
                        assert act(ticket,k^l)==k^l^ticket
                        checked+=1
                obs[F[i],site]+=1
        print('Per-sign errors',j,'both aliases, all armed omission patterns',checked,'site table',sorted(obs.items()))
        # The one-site activity mode uses m0 and a different witness c.
        for a,line in enumerate(X):
            for i,x in enumerate(line):
                for w in range(4):
                    y=apply([p for n,p in enumerate([m0,m0^u]) if w>>n&1],x)
                    diff=x^y
                    assert diff^c^act(diff,c)==(u if w==3 else 0)
    target=Path(__file__).with_name('selectors.json')
    data=json.dumps(settings,separators=(',',':'))+'\n'
    if '--build' in sys.argv:target.write_text(data)
    assert target.read_text()==data
    print('All 129 constant-bias levels on address zero with full address covariance. Activity-only arm passed.')

def decision():
    # Coordinates [d0,d1,p0,p1,d2], including both aliases.
    alts=[(0,0),(1,1),(2,2)]+[(4*(1<<s)^r*16^(j<<s),0)for s,r,j in product(range(2),repeat=3)]
    def good(l,p,q):
        out={}
        for x,y in alts:
            h=bit(x&l);z=h,bit(x&(q if h else p))
            if out.setdefault(z,y)!=y:return False
        return True
    assert not any(good(a,b,b)for a,b in product(range(32),repeat=2))
    assert good(6,1,10)
    print('1024 fixed two-probe lists rejected, adaptive tree 6 / 1 / 10 passed.')
def replay(native=None):
    X,F,W=loadraw();capture(X,F,W,native);decision()
    print('PASS')
if __name__=='__main__':replay()
