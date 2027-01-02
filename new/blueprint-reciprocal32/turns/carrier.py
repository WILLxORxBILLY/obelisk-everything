"""Two exact encodings of the live request permutations. Read only the packed relation."""
import struct,hashlib
from pathlib import Path
from math import lcm,isqrt
from rail import *
from live import unfold
def source():
    raw=(Path(__file__).resolve().parents[1]/'raw.bin').read_bytes()
    dest=[(x>>48)&1023 for x in struct.unpack('<8192Q',raw)]
    keys=[i for i in range(1024) if any(y!=i for y in dest[8*i:8*i+8])]
    ids=[8*k+j for k in keys for j in range(8)]
    index={t:j for j,t in enumerate(ids)}
    R=[]
    for i in ids:
        s=i>>3;z=dest[i]
        if s==z:R.append(index[i]);continue
        q,=[8*z+j for j in range(8) if dest[8*z+j]==s]
        R.append(index[q])
    assert len(R)==1848 and all(R[R[i]]==i for i in range(1848))
    A=[i^1 for i in range(len(ids))]
    B=[(i&~7)|(((i<<1)&7)^(3 if i&4 else 0)) for i in range(len(ids))]
    return {'R':R,'A':A,'B':B}

def two(P):
    """Rank-two, m=N-2 ternary slots. Number a negative actor -1-i means fixed pi."""
    m=len(P)-2;assert m>=1 and len(P)%3==0
    def swap(i,j):
        if j<i:i,j=j,i
        if i>=m:
            s=swap(0,m);return s+swap(0,m+1)+s
        if j<m:return [(i,j),(j,i),(i,j)]
        if j==m:
            # z_i <- 1-sum(z)
            return [(-1,i),(-2,i),(-1,i)]+[c for k in range(m) if k!=i for c in ((-1,i),(k,i))]
        # Gauge shift. z_j <- z_j - z_i, z_i <- -z_i.
        return [c for k in range(m) if k!=i for c in ((-1,k),(i,k))]+[(-1,i)]
    # Move the images of the two exceptional coordinates into place first.
    Q=list(P);adj=[]
    for k in (m+1,m):
        j=Q[k]
        if j!=k:
            adj.append(swap(k,j))
            Q=[k if x==j else j if x==k else x for x in Q]
    assert Q[m:]==[m,m+1]
    return [op for i,j in cycles(Q) for op in swap(i,j)]+[op for w in adj[::-1] for op in w]

def two_columns(P):
    # code(x)=unit(x), zero, or constant two in F3, with p0=0, p1=1, p0+p1=2.
    inv=[P.index(j) for j in range(len(P))]
    m=len(P)-2;ones=(1<<len(P))-1
    return [(ones^(1<<inv[j]),(1<<inv[j])|(1<<inv[m+1])) for j in range(m)]

def four_columns(slots,n):
    m=(1<<len(slots))-1
    r=[]
    for k in range(n):
        bits=sum(((x>>k)&1)<<j for j,x in enumerate(slots))
        r.append((m^bits,bits,0,0))
    return r
def apply(P,word,lanes):
    """Issue every F18 turn on packed profiles in the original basis p0,p1[,p2,p5]."""
    r=list(P);m=(1<<lanes)-1
    if len(P[0])==2:
        fixed=((m,0),(0,m))
        for a,z in word:
            x,y=fixed[-a-1] if a<0 else r[a]
            u,v=r[z];hit=(x&v)^(y&u);r[z]=(u^(x&hit),v^(y&hit))
    else:
        fixed=((m,0,0,0),(0,m,0,0),(0,0,m,0),None,None,(0,0,0,m))
        for a,z in word:
            x,y,h,j=fixed[-a-1] if a<0 else r[a]
            u,v,p,q=r[z]
            hit=(x&(v^p))^(y&(u^q))^(h&u)^(j&v)
            r[z]=(u^(x&hit),v^(y&hit),p^(h&hit),q^(j&hit))
    return r
def sha(word):
    return hashlib.sha256(b''.join(struct.pack('<hh',a,b) for a,b in word)).hexdigest()
def generators():
    A=complement(0)
    def swap(i,j):return add(i,j)+add(j,i)+add(i,j)
    B=swap(1,2)+swap(0,1)+add(0,1)
    slots,_,ledger=layout(source()['R'])
    print('routing initial conflicts, swaps, remaining',ledger)
    for tag,p in source().items():
        w=two(p)
        start=two_columns(list(range(len(p))))
        end=apply(start,w,len(p))
        assert end==two_columns(p) and apply(end,reversed(w),len(p))==start
        print(tag,'rank2',len(w),'turns',sha(w))
        labels,word,blocks=compact(p) if tag=='R' else (slots,A if tag=='A' else B,0)
        assert slots==labels
        x=four_columns(slots,11)
        y=apply(x,word,len(slots))
        assert y==four_columns([slots[i] for i in p],11) and apply(y,reversed(word),len(slots))==x
        print(tag,'rank4 E,U',len(word),sum(1 for _ in unfold('U',word)),'turns',blocks,'doubled swaps',sha(word))
    return slots
def lower():
    def prime(t):return t>=2 and all(t%q for q in range(2,isqrt(t)+1))
    def primitive(b,p):
        return all(pow(b,(p-1)//k,p)!=1 for k in range(2,p) if not (p-1)%k and prime(k))
    p,q=next((p,1848-p) for p in range(5,924) if prime(p) and prime(1848-p)
             and all(primitive(b,s) for b,s in product([2,3],[p,1848-p])))
    print('simultaneous primitives',p,q,'order minima',p+q-2,lcm(p-1,q-1))
    assert (p,q)==(101,1747) and lcm(p-1,q-1)>1846

if __name__=='__main__':lower();generators()

def tuned(P):
    """Change ternary basis once. R becomes exactly one sign flip per accepted edge."""
    m=len(P)-2
    assert all(P[P[i]]==i for i in range(len(P))) and P[-2:]==[m,m+1]
    neg=[];transform=[]
    for i,j in enumerate(P):
        if i<j:
            transform+=[(i,j),(-1,j),(j,i)]
            neg.append((-1,i))
    read=neg[0][1]
    for _,j in neg[1:]:
        transform.extend([(j,read),(-1,read)])
    return transform,neg,read
def optimal():
    g=source();t,w,s=tuned(g['R']);n=len(g['R'])
    allmask=(1<<n)-1
    P=list(range(n));x=apply(two_columns(P),t,n)
    success=sum((i!=j)<<i for i,j in enumerate(g['R']))
    assert x[s][1]==success and success.bit_count()==460
    print('basis',len(t),'turns; success via comparison with p0 at slot',s)
    for name,f in g.items():
        y=apply(two_columns(f),t,n)
        c=w if name=='R' else t[::-1]+two(f)+t
        assert apply(x,c,n)==y and apply(y,reversed(c),n)==x
        print('tuned',name,len(c),'turns',sha(c))
    for j,(actor,z) in enumerate(w):
        assert actor==-1 and x[z]!=apply(x,[w[j]],n)[z]
    print('Every R turn necessary, accepted endpoints',success.bit_count())
if __name__=='__main__':optimal()

def compact_sensor():
    """One destructive comparison is not assumed. Return the probes and the exact undo."""
    P=source()['R'];n=len(P)
    slots,D,_=layout(P)
    # x3 xor x7 picks exactly 115 active key labels, x0 cuts every block in half.
    ready=lambda x: bool((x>>3^x>>7)&x&1)
    wanted=[slots[i] for i,j in enumerate(P) if i!=j and not ready(slots[i])]
    filler=[slots[i] for i,j in enumerate(P) if i==j and ready(slots[i])]
    assert len(wanted)==len(filler)
    @lru_cache(None)
    def helper(a,b):
        return next((8*u for u in sorted(D) if u^((a^b)>>3) in D),None)
    w=[];pairs={}
    def augment(a,seen):
        for b in filler:
            if b in seen or helper(a,b)==None:continue
            seen.add(b)
            if b not in pairs or augment(pairs[b],seen):
                pairs[b]=a
                return True
        return False
    for a in wanted:assert augment(a,set())
    for b,a in pairs.items():w+=doubled(11,a,b,helper(a,b))
    # Search for two input columns with pairing table AND.
    d={(1,2):[]};q=list(d)
    for u,v in q:
        if [pair(a,b) for a in (u,v) for b in (1,2)]==[0,0,0,1]:break
        for i in sorted(path()):
            t=turn(1<<i,u),turn(1<<i,v)
            if t not in d:d[t]=d[u,v]+[(-1-i,3)];q.append(t)
    else:raise ValueError('no product sensor')
    w+=add(7,3)+d[u,v]
    x=four_columns(slots,11);y=apply(x,w,n)
    p,q,r,s=y[3];a,b,c,e=y[0]
    response=(p&(b^c))^(q&(a^e))^(r&a)^(s&b)
    assert response==sum((j!=i)<<i for i,j in enumerate(P))
    assert apply(y,reversed(w),n)==x
    print('11-bit success read slot 3 vs 0, alignment',d[u,v],'exchanges',len(pairs),'E,U turns incl undo',2*len(w),2*sum(1 for _ in unfold('U',w)),sha(w))
    return w,(3,0),w[::-1]
if __name__=='__main__':compact_sensor()
