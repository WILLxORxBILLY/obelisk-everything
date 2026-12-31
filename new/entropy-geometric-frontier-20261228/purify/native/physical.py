"""Replay the joint return of three real packet contacts against a reference."""
import hashlib,runpy,json
from pathlib import Path
from itertools import product
from collections import Counter
from fractions import Fraction as Q
if not __debug__:raise RuntimeError('enable assertions')
study=Path(__file__).resolve().parents[2]
def pin(path,h):
    p=study/path
    assert hashlib.sha256(p.read_bytes()).hexdigest()==h
    return p
past=runpy.run_path(str(pin("capture/native/physical.py","453dc602a5cec9ba46a39d4bbec35f8a533cb8cf67648a44491434ce8509324b")))
opt=json.loads(pin('capture/native/selectors.json','4d3137ff9c0c6fff2fec79e10c188f67840d0c0cca66df61acc9f2408cae85cb').read_text())[18]
assert opt['j']==18
c,f,g=past['c'],past['f'],int(opt['selector'],16)
a=1<<13
tests=[(c,1<<9),(f,a),(g,a)]
samples=('Shadow',)

def projected(native):
    table={}
    for u,w,y,b in product(range(2),repeat=4):
        src=(u,w,y,b,u,w)
        dst=(u^b,w,y^w^b,b,u,w)
        reads=dict(zero=0,flag=w,effect=w,path=w,fixed=w^b,shift=b,mismatch=b,blind=b)
        for tag,row in [('init',src),('after',dst),('again',src)]:
            for col,bit in zip('faderh',row):
                reads[tag+col]=bit
        for k,v in reads.items():table.setdefault(k,[]).append(v)
    if native:
        assert table=={k:v for k,v in native['Shadow'].items() if isinstance(v,list)}
        print(len(table),'native columns on 16 inputs agree')

# The historical active dictionary has 535 coordinates before quotient.
N=535
M=(1<<N)-1
D=[1<<(N+2*i) for i in range(3)]
E=[d<<1 for d in D]
R=N+6
def B(x,y):
    sys=past['B'](x&M,y&M)
    flag=past['bit'](((x&sum(D))<<1 ^ (x&sum(E))>>1)&y)
    ref=past['B'](x>>R,y>>R)
    return sys^flag^ref
def pulse(u,x):return x^B(u,x)*u
def act(word,x):
    for u in word:x=pulse(u,x)
    return x
def pack(bank,mask):
    return sum(d for i,d in enumerate(bank) if mask>>i&1)
def receipt(fs):
    return [actor for t,d in zip(fs,D) for actor in (t,t^d)]

def coins(F,W):
    # Sign-only purification, reversible basis extension of the site read.
    G=[v^int(i%128 in range(7,16))for i,v in enumerate(F)]
    assert all(sum(1 for i in range(512)if F[i]==x and G[i]!=x)==18 for x in range(2))
    raw=[F[W.index(i)]for i in range(512)]
    assert not any(all(F[(i+h)%512]!=F[i] for i in range(512)) for h in range(512))
    assert not any(all(raw[i^h]!=raw[i]for i in range(512))for h in range(512))
    classes={(x,y):[i for i in range(512)if (F[i],G[i])==(x,y)]for x,y in product(range(2),repeat=2)}
    levels=[]
    for t in range(19):
        # A slot pairs an F=0 and an F=1 start. Both wrong on t slots.
        decisions=[(1,0)]*t+[(0,0)]*(18-t)+[(1,1)]*(18-t)+[(0,1)]*(220+t)
        bank={k:v.copy()for k,v in classes.items()}
        pairs=[]
        for ja,jb in decisions:
            pair=bank[0,ja].pop(),bank[1,jb].pop()
            pairs.append(pair)
            for x,i in enumerate(pair):
                # Two supplied actors selected by this slot, reversible per slot.
                s=x*a^ja*D[0]
                ctrl=(ja^jb)*f
                word=[ctrl,ctrl^D[0]]
                q=act(word,s)
                assert (q&M)==x*a and B(q,E[0])==G[i]
                assert act(word[::-1],q)==s
        assert len(pairs)==256 and not any(bank.values())
        same=sum(G[i]==G[j] for i,j in pairs)
        # Equal coefficients. Each matched branch contributes 4/1024,
        # each unmatched slot 2/1024 after projection onto the old Bell vector.
        joint=Q(4*same+2*(256-same),1024)
        assert joint==Q(146-t,256)
        levels.append(joint)
    assert levels[0]==Q(73,128) and levels[-1]==Q(1,2)
    assert (2*levels[0]-1)**2 < 1-Q(55,64)**2
    assert sum(Q(n,512)**2 for n in Counter(G).values())==Q(1,2)
    print('Sign lift, 19 matching levels',list(map(str,levels)))
    print('No common time shift or raw XOR flips F. Full address-conditional phase lift returns 1/2.')

def replay(native=None):
    projected(native)
    X,F,W=past['loadraw']()
    coins(F,W)
    seq=list(map(int,(study/'cycle/winner.txt').read_text().strip()))
    fs=[c,f,g]
    assert all(B(t,h) for t,h in tests)
    assert all(not B(t,h) for t in fs for h in fs)
    # The 286 disjoint flat profiles keep their names and signs off this bus.
    for i in range(286):
        assert act(receipt(fs),0)==0
    data=Counter()
    totals=Counter()
    for address,line in enumerate(X):
        for i,x in enumerate(line):
            assert x<=M
            observed=[seq[i],F[i],F[i]^int(i%128 in range(7,16))]
            data[tuple(observed)]+=1
            v=sum(w<<j for j,w in enumerate(observed))
            start=x|(x<<R)
            for (t,h),w in zip(tests,observed):
                assert B(t,x)==w
                val=pulse(t,start)^start
                assert val==w*t and pulse(val,h)==h^val
                assert pulse(val,pulse(val,h))==h
                word=receipt([t])
                for y,b in product(range(2),repeat=2):
                    s=start|D[0]*y|E[0]*b
                    q=act(word,s)
                    assert q==s^(b*t)^((w^b)*D[0])
                    assert (q>>R)==x and (q&M==x)==(b==0)
                    assert B(h,q)^B(h<<R,q)==b
                    assert act(word[::-1],q)==s
                    assert B(act(word,E[0]),q)==y
            # All three packet answers on one reversible word. Every hidden
            # dual mask is exercised. The prepared mask is zero.
            word=receipt(fs)
            for b in range(8):
                s=start|pack(E,b)
                q=act(word,s)
                kick=past['sum2'](h for j,h in enumerate(fs) if (b>>j)&1)
                assert q==s^kick^pack(D,v^b)
                assert (q>>R)==x and act(word,q)==s
                assert (not past['form'](kick))==(b==0)
                totals[int((q&M)==x)]+=1
    assert totals=={0:4096*7,1:4096}
    assert len(data)==8
    assert sum(z for (i,j,k),z in data.items() if j!=k)==8*36
    for h in range(2):
        assert sum(z for (i,j,k),z in data.items() if j==h)==2048
        assert sum(z for (i,j,k),z in data.items() if k==h and k!=j)==144
    print('Chronological S, four-slide F, optimum G active triples',sorted(data.items()))
    print('All 4096 active starts, 286 inert control summands, 3 single flags and the rank-three word passed')
    print('Whole source coordinate return over 8 dual masks',sorted(totals.items()))
    for q in [0,Q(55,64),1]:
        v=Q(4,147)*q*q
        print('Active absolute bias',q,'innovation',v,'residual',Q(4,147)-v,'free squared quantum return given active cell',(1+(1-q*q)**Q(1,2))/2)
    # Single word extensions, source basis all two-bit profiles.
    def survey():
        for a0 in [0,1]:
            for b0 in [0,1]:
                for c0 in [0,1]:
                    for d0 in [0,1]:
                        yield a0*f^b0*a^c0*D[0]^d0*E[0]
    V=list(survey())
    I=[f,a,D[0],E[0]]
    for k in (0,1):
        goal=[f,a^D[0],D[0],E[0]^f^(k*D[0])]
        for n in range(4):
            if any([act(w,x)for x in I]==goal for w in product(V,repeat=n)):
                assert n==3-k
                print('Ambient shear K =',k,'minimum turns in 4D',n)
                break
        else:raise AssertionError
    for duals,period in [([f,g],2),([f,a],4)]:
        word=receipt(duals)
        assert next(j for j in range(1,5)if all(act(j*word,x)==x for x in [f,a,D[0],D[1],E[0],E[1]]))==period
    print('Both order two and forced order four on dual inputs passed')
    print('PASS')
if __name__=='__main__':replay()
