import json
from functools import reduce
from operator import xor
def lin(T,m):return reduce(xor,(x for i,x in enumerate(T) if m>>i&1),0)
def par(x):return x.bit_count()%2
def row(x,d):
 mask=(1<<d)-1;s=1<<(d+d);h,t=s*2,s*4
 return ((x&mask)<<d)^(x>>d&mask)^(4095 if x&s else 0)^(s*par(x&4095))^(t if x&h else 0)^(h if x&t else 0)
def span(A):
 piv={}
 def reduce1(x,z=0):
    while x.bit_length() in piv:
        v,c=piv[x.bit_length()];x^=v;z^=c
    return x,z
 for i,a in enumerate(A):
    v,c=reduce1(a,1<<i)
    if v:piv[v.bit_length()]=v,c
 return len(piv),reduce1
def orbit(w):
 d=w['d'];actor=[int(a,16) for a in w['actors']];forms=[row(a,d) for a in actor]
 x=int(w['initial'][0],16);Y=[]
 for i in range(512):
    Y.append(x)
    for a,f in zip(actor,forms):x^=a*par(x&f)
 assert x==Y[0]
 return Y,actor,forms

def sector_basis():
    # Choose a relation basis for the 512 fixed representatives.
    def twin(i):return (1<<i)^(1<<(i+256))
    for i in range(16,256):yield twin(i)^twin(i%16)
    for i in range(1,8):
        j=0 if i%2 else 1
        yield twin(i)^twin(i+8)^twin(j)^twin(j+8)

def packet():
    m=json.load(open('words.json'));t=list(map(int,m['trace']))
    assert len(t)==512
    def tap(i,menu):return sum(t[(i+j)%512]<<k for k,j in enumerate(menu))
    assert len({tap(i,range(9)) for i in range(512)})==512
    X=[tap(i,[0,4,2,8,6,10,1,3]) for i in range(512)]
    assert len(set(X))==195 and len({x%64 for x in X})==64
    return t,X

def carrier(report=False):
    m=json.load(open('words.json'));t,X=packet()
    for w in reversed(m['words']):
        alt=w['mode']=='alternating'
        d=w['d'];Y,A,F=orbit(w);s=1<<(2*d)
        Yf=[row(x,d) for x in Y]
        assert all(par(s&f)==t[i] for i,f in enumerate(Yf))
        assert all(par(f&y)==(int(alt)&(i^j)) for i,f in enumerate(Yf) for j,y in enumerate(Y))
        assert span(Y)[0]==span(Yf)[0]==265
        assert span(F)[0]==len(F)==528-alt
        # Validate each address from the actual initial point. Differences
        # from address zero are fixed by each issued turn.
        for addr,x in enumerate(w['initial']):
            a=int(x,16)^Y[0]
            assert all(not par(a&f) for f in F) and not par(a&row(s,d))
            for i,y in enumerate(Y):
                v=(y^a)&4095
                assert (v^(v>>3)^(v>>6))&7==addr and par(v)==t[i]
        back=Y[0]
        for y in reversed(Y):
            for a,f in zip(A[::-1],F[::-1]):back^=a*par(back&f)
            assert back==y
        # Check the chronological shift code exactly.
        diff=Y[:]
        for _ in range(264):diff=[a^b for a,b in zip(diff,diff[1:]+diff[:1])]
        assert diff[0] and len(set(diff))==1
        seq=[sum(par(f&x)<<i for i,x in enumerate(Y)) for f in F]
        n,decode=span(seq);assert n==264
        c=Y[0]^Y[8]^Y[256]^Y[264]
        assert c==diff[0] and all(not par(c&f) for f in F+Yf) and par(c&row(s,d))
        probes=[]
        for k in [i for j in range(1,9) for i in (1<<j,(1<<j)+1)]:
            rem,z=decode(sum(int(i&k==k)<<i for i in range(512)))
            assert rem==0
            probes.append(z)
        monitors=[lin(F,z) for z in probes]
        L=[sum(par(f&x)<<k for k,f in enumerate(monitors)) for x in Y]
        assert len({a^b for a in L[::2] for b in L[1::2]})==65536
        Z=[Y[j]^Y[j%2] for j in range(2,512)]
        assert span(Z)[0]==span([row(x,d) for x in Z])[0]==263
        chs=[sum(par(x&f)<<i for i,x in enumerate(Z)) for f in F+[row(s,d)]]
        assert span(chs[:-1])[0]==262 and span(chs)[0]==263
        mat=list(sector_basis())
        assert len(mat)==span(mat)[0]==247
        assert all(not lin(Y,x) for x in mat)
        for x in mat:
            lo=[j for j in range(0,512,2) if x>>j&1]
            hi=[j for j in range(1,512,2) if x>>j&1]
            assert sorted([len(lo),len(hi)]) in ([0,4],[4,4])
            edges=list(zip(lo or [0]*4,hi or [1]*4))
            assert reduce(xor,(Y[u]^Y[v] for u,v in edges))==0
        if report:print(w['mode'],'addresses 8, phases',len(Y),'advance',len(F),'rank',n+1,'reader span',n,'keys',len(probes),'build XOR',sum(z.bit_count()-1 for z in probes))
    assert alt
    # All 65536 distinct pairs are admissible as grades. Issuance unspecified.
    assert len({a^b for a in Y[::2]for b in Y[1::2]})==65536
    if report:print('rank of centre 263, relation tests',len(mat),'support 4/8',sum(x.bit_count()==4 for x in mat),sum(x.bit_count()==8 for x in mat))
    return Y,A,F,d,probes
