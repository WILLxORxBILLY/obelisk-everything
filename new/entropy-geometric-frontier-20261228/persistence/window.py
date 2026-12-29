"""The h-only prediction problem. No external data."""
import sys
from collections import Counter
if not __debug__:raise RuntimeError("Use assertions")
def h(x):return (x>>6).bit_count()%2
def label(i,b):return i|((h(i)^b)<<8)
def windows(a,w):return [bytes((a+a)[j:j+w]) for j in range(len(a))]
def shifts(w):return [a^b for a,b in zip(w,w[1:]+w[:1])]

def construction():
    seq=[0]*8
    seen={tuple(seq)}
    for _ in range(255):
        for b in (1,0):
            t=tuple(seq[-7:]+[b])
            if t not in seen:
                seen.add(t)
                seq.append(b)
                break
    d=seq[:256]
    assert len(set(windows(d,8)))==256
    d[7]^=1
    assert sum(d)==129 and len(set(windows(d,9)))==256
    y=[0]
    for bit in d+d:
        y.append(bit^y[-1])
    assert y.pop()==0
    p=[1]
    for _ in range(254):
        n=2*p[-1]
        p.append(n if n<256 else n^285)
    p.append(0)
    assert set(p)==set(range(256))
    w=[label(p[i%256],b) for i,b in enumerate(y)]
    assert set(w)==set(range(512)) and list(map(h,w))==y
    assert all(w[i]^w[i+256]==256 for i in range(256))
    assert len(set(windows(y,10)))==512
    print('change weight',sum(d),'distinct windows at 8,9,10',
          [len(set(windows(y,a))) for a in (8,9,10)])
    return w

def ring(w):
    # The first seven positions after a curve get disjoint groups
    # summing to 30. Every last segment owns a different flat.
    sizes=[5,5,4,4,4,4,4,256]
    dw=shifts(w)
    assert dw[:256]==dw[256:] and len(set(dw))==256
    seen={}
    for b in range(512):
        for t in range(512):
            u=w[t]^b
            r=w[(t+1)%512]^b
            assert seen.setdefault((u,r),(t%256,u))==(t%256,u)
    print('first two words',len(seen),'possible ordered pairs, unique predictors')
    a=[]
    actors=set()
    for t in range(256):
        for j,n in enumerate(sizes):
            f=sum(sizes[:j])+t%n
            count=1+(255-t%n)//n
            reps=256//count+int(t//n<256%count)
            a.append((286+j,w[t]))
            a.extend([(f,w[t])]*reps)
            actors.add((f,286+j,0))
            actors.add((f,286+(j+1)%8,0 if j<7 else dw[t]))
    assert len(actors)==572 and Counter(i for i,r in a)==Counter({i:256 for i in range(294)})
    for (i,r),(j,s) in zip(a,a[1:]+[(286,w[256])]):
        if i==j:assert i<286 and r==s
        else:assert (min(i,j),max(i,j),r^s) in actors
    print('ticks',len(a)*2,'actors',len(actors),'return shift',w[0]^w[256])

def sharp():
    w=[label(t%256,(t//256)%2) for t in range(1024)]
    w[1]=w[0]
    y=list(map(h,w))
    assert all(y[t]!=y[(t+256)%1024] for t in range(1024))
    assert set(w)==set(range(512))
    for width in [255,256]:
        test={}
        fail=0
        for u,s in zip(w,windows(y,width)):
            if test.setdefault(u,s)!=s:fail+=1
        print('window',width,'disagreements',fail)
        assert (fail==0)==(width==255)
    print('word counts',sorted(Counter(Counter(w).values()).items()))
if __name__=='__main__':
    print('Python',sys.version.split()[0])
    ring(construction())
    sharp()
    print('PASS')
