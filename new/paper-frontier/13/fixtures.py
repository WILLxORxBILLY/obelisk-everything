"""Exact pinned source, age path counts, four cross grades, and closed returns."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path.cwd()))
from signed import *
J8=[22,41,73,134,97,146,148,104]
E8=[x<<6 for x in sum(sections(J8),[])]
def pack(n,x):return x if n==6 else lin(E8,x)
def hit(n,x,y):return dot(lin(J if n==6 else J8,x),y)
def T(n,x,y):return y^(hit(n,x,y)*x)
def cross(n,P):return sum(hit(n,x,y)<<i for i,(x,y) in enumerate(product(P[:2],P[2:])))
def charts(n):
    # Fix a positive first pair. Solve exactly for the second.
    I=1<<(n-1)
    x=1;y=next(y for y in base(n) if hit(n,x,y))
    out=[None]*16
    for z,w in combinations(range(1,2*I),2):
        P=[x,y,z,w]
        if not hit(n,z,w) or rank(P)<4:continue
        for L in (P,[x,y,w,z]):out[cross(n,L)]=L
        if all(out):break
    for i,G in enumerate(out):
        p,q,r,s=[pack(n,u) for u in G]
        for a,b,c,e in product((1,-1),repeat=4):
            u,v=contact(p,q,a,b),contact(r,s,c,e)
            A=expand([u,v]);D0=expand([v,u])
            assert len(A)==len(D0)==4 and (A==D0)==(i==0) and (A=={j:-v for j,v in D0.items()})==(i==15)
    return out
def packet13():
    def fetch(f):return subprocess.check_output(['git','show','501948c398fe9a21cdd55bf1f5a75d75e3af059a:new/entropy-geometric-frontier-20261228/'+f])
    src=json.loads(fetch('cycle/native/words.json'));w=src['words'][0]
    assert w['d']==266 and w['r']==265 and len(w['actors'])==527
    def dual(x):
        m=(1<<266)-1
        return ((x&m)<<266)^((x>>266)&m)^(dot(x,4095)<<532)^(4095*(x>>532&1))^((x>>533&1)<<534)^((x>>534&1)<<533)
    L=[(int(a,16),dual(int(a,16))) for a in w['actors']]
    raw=fetch('marked/packet.csv')
    assert hashlib.sha256(raw).hexdigest()=='109816946c239d831c51d0b16342b1e389bd2607bcdd2091d249f1fddd78c034'
    rows=list(csv.DictReader(raw.decode().splitlines()))
    assert len(rows)==4382 and len(w['initial'])==8
    for j,u in enumerate(w['initial']):
        x=int(u,16);cycle=[]
        for _ in range(512):
            cycle.append(x)
            for a,b in L:x^=a*dot(x,b)
        assert x==cycle[0] and len(set(cycle))==512
        for v in reversed(cycle):
            for a,b in reversed(L):x^=a*dot(x,b)
            assert x==v
        s=[dot(x,4095) for x in cycle]
        assert ''.join(map(str,s))==src['trace']
        X=[sum(s[(i+t)%512]<<l for l,t in enumerate((0,4,2,8,6,10,1,3))) for i in range(512)]
        for i,t in enumerate(X):
            r=rows[286+j*512+i]
            assert (286+j,i,t&63,t,(-1)**dot(t,51),1,cycle[i]&4095)==tuple(int(r[k]) for k in ['name','phase','X6','X8','four_slide','weight','leaves'])
    assert len(set(X))==195
    law=lambda L:[[sum(v==a and dot(x,51)==b for v,x in zip(L,X)) for b in (0,1)] for a in sorted(set(L))]
    q=[Q(x&63) for x in X]
    assert law(q)==[[138,138],[118,118]]
    assert law([i%2 for i in range(512)])==[[118,138],[138,118]]
    return X,law([2*i+j for i,j in zip(q,q[1:]+q[:1])])
def banks(n):
    out=[]
    for G in (base(n),[14,13,11,7]+base(n)[4:]):
        d=[7^T(n,v,7) for v in G];c=[39^T(n,x,39) for x in d]
        out.append([G,add(d),add(c),hit(n,add(d),add(c))])
        if n==8:
            for x,y,z in zip([7,39,103,71],[39,103,71,7],[103,71,7,39]):
                legal=[v for v in G if hit(8,v,x) and hit(8,v,y) and all(hit(8,t,x^y^v) for t in [3,35])]
                assert legal==[y^z]
    assert [a[-1] for a in out]==[1,0]
    return out
def store(a,b):
    L=[[(3,1,1),(2,0,1),(2,1,-1),(3,0,-1)],[(i,j,d) for d,V in ((1,[0,2,0,1]),(-1,[1,0,2,0])) for i,j in enumerate(V,1)]]
    return [(5-i,5-j) for u,t in zip((a,b),L) for i,j,d in t if d==2*u-1]
def routes(a,b,t):
    for x,y in store(a,b):
        for w in product(range(4),repeat=t):
            i,j=x,y
            for c in w:
                u=i+(c==1)-(c==0);v=j+(c==3)-(c==2)
                if 0<=u<=5 and 0<=v<=5:i,j=sorted((u,v))
            yield int(j<3)
def fixed():
    # 32 and 64 are the two common resident actors at eight.
    found={}
    for x,y in product(range(1,256),repeat=2):
        G=[x,x^32,y,y^64]
        if not hit(8,x,32) or not hit(8,y,64) or rank(G)!=4:continue
        found.setdefault(cross(8,G),G)
    assert sorted(found)==[0,3,5,6,9,10,12,15]
    return [found[i] for i in sorted(found)]
def main():
    assert all(B(pack(8,x),pack(8,y))==hit(8,x,y) for x,y in product(base(8),repeat=2))
    X,nextMass=packet13()
    W=[list(map(lambda t:sum(routes(a,b,t)),(2,3))) for a,b in product(range(2),repeat=2)]
    assert W==[[3,21],[3,18],[4,21],[4,18]]
    print(json.dumps(dict(X=X,nextMass=nextMass,charts=[charts(6),charts(8)],fixed=fixed(),banks=[banks(6),banks(8)],walk=W)))
if __name__=='__main__':main()
