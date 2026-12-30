"""Time order goes left to right. A last-bit companion differs by 1."""
import json,sys,os
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise RuntimeError('Enable assertions')

# Order-eight prefixes from Etzion and Lempel (1984), Example 1.
BASE={3:[2],4:[2],5:[2,28],6:[2,34,38,44],7:[2,20,22,24,26,30,86,118],
      8:[2*int(w,2) for w in '0111111 0110111 1110111 1110011 0100111 0100101 1010111 0100110'.split()]}
def lift(k):
    if k in BASE:return sorted(v^b for v in BASE[k] for b in (0,1))
    if not k&(k-1):
        n=k//2
        Y=[*range(1,1<<(n-1)),(1<<n)-1]
        return sorted((y<<n)|(x^y) for x in lift(n) for y in Y)
    def inverse(x,b):
        y=b
        for m in reversed(range(k-1)):
            b^=x>>m&1
            y=y*2+b
        return y
    return sorted(inverse(x,b) for x in lift(k-1) for b in (0,1))

def nxt(x,k):
    return (x<<1 & ((1<<k)-1))|(1^((x & kb(k)).bit_count() & 1))
def kb(k):
    return sum(1<<(k-1-i) for i in range(k) if not i&~k)
def phase(k):
    masks=[1];x=1
    for _ in range((1<<k.bit_length())-1):
        x=(x<<1 & ((1<<k)-1))|((x & kb(k)).bit_count()&1)
        masks.append(x)
    return masks
def orbits(k):
    L=1<<k.bit_length()
    rep={}
    for i in range(1<<k):
        if i in rep:continue
        x=i
        for _ in range(L):
            assert x not in rep
            rep[x]=i
            x=nxt(x,k)
        assert x==i
    return rep
def check(k):
    if k<3:return ("01" if k==1 else "0011"),{}
    X=lift(k)
    L=1<<k.bit_length()
    O=orbits(k)
    assert sorted(O[x] for x in X)==sorted(set(O.values()))
    T=set(X)
    assert all(x^1 in T for x in T)
    A=[min(X)]
    seen={min(X),min(X)^1}
    edges=[]
    masks=phase(k)
    for x in A:
        for j in range(1,L):
            y=x^masks[-j]
            if y in T and y not in seen:
                edges.append((x,y,j))
                A.append(y)
                seen.update((y,y^1))
    assert seen==T
    nxts=[nxt(x,k) for x in range(1<<k)]
    prevs={y:x for x,y in enumerate(nxts)}
    def advance(x,j):
        for z in range(j):x=nxt(x,k)
        return x
    def swap(x,y):
        assert x^y==1
        i=prevs[x];j=prevs[y]
        assert nxts[i]==x and nxts[j]==y
        nxts[i],nxts[j]=y,x
    for x,y,j in edges:
        swap(advance(x,j),advance(y,j))
        swap(advance(x^1,j),advance(y^1,j))
    x0=x=A[0]
    swap(x,x^1)
    words=[]
    for i in range(1<<k):
        words.append(x)
        x=nxts[x]
    assert x==x0
    assert sorted(words)==list(range(1<<k))
    assert words[1<<(k-1)]==x0^1
    s=''.join(str(w>>(k-1)) for w in words)
    twice=s+s
    assert sorted(int(twice[i:i+k],2) for i in range(1<<k))==list(range(1<<k))
    w=int(s,2); h=1<<(k-1)
    assert w^(w>>h) !=0
    z=(w^(w>>h))&((1<<h)-1)
    for t in range(k):
        assert z
        z^=((z<<1)&((1<<h)-1))|(z>>(h-1))
    assert not z
    owner={}
    for a in X:
        b=a
        for j in range(L):
            owner[b]=(a,j)
            b=nxt(b,k)
    for i in range(h):
        a,j=owner[words[i]]
        assert j==i%L and owner[words[i+h]]==(a^1,j)
    return s,dict(L=L,mask=kb(k),root=x0,tree=edges,A=A,states=words,owners=[owner[x][0] for x in words])

def rank(bits):
    n=len(bits)
    assert n and not n&(n-1)
    if n==1:return int(bits[0])
    m=n//2
    if bits[:m]==bits[m:]:return rank(bits[:m])
    return m+rank([int(x)^int(y) for x,y in zip(bits,bits[m:])])

def minimum(k):return [None,2,3][k] if k<=2 else (1<<(k-1))+k

def suite():
    data=[]
    for k in range(1,18):
        s,info=check(k)
        r=rank(s)
        twice=s+s
        assert len({twice[i:i+k] for i in range(len(s))})==len(s)==2**k and r==minimum(k)
        m=len(s)//2
        h=[int(x)^int(y) for x,y in zip(s,s[m:])]
        assert rank(h)==r-m
        print('k',k,'signs',2*m,'distinct',len(set(info.get('states',range(2*m)))),'rank',r,'half-difference',rank(h))
        d=dict(k=k,rank=r,halfRank=rank(h),phases=2*m)
        if k<=12:d.update(bits=s,**info)
        data.append(d)
    for p,s in [(Path('winner.txt'),data[8]['bits']+'\n'),(Path('cycles.json'),json.dumps(data,separators=(',',':'))+'\n')]:
        if '--build' in sys.argv:p.write_text(s)
        assert p.read_text()==s
if __name__=='__main__':suite()
