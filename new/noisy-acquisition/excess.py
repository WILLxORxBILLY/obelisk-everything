"""Complete positive, odd, tied six-site catalogue. Costs use distinct observation menus."""
from native import *
from source.model import close
from itertools import combinations
from collections import Counter
def mul(W,x,y):return total(w for w in W if dot(w,x) and dot(w,y))
def defect(W,x,y):
    p=mul(W,x,y)
    return p^mul(W,x,p)
E=axes(6);B=public(6)
def pop():
    X=set(E)
    while True:
        Y=X|{i^j for i in X for j in X if dot(i,B[j])}
        if X==Y:return sorted(X)
        X=Y
def mon(v):return sum(v<<(6*i) for i in bits(v))
def subsets():
    X=[i for i in pop() if dot(i,i)]
    W=total(map(mon,E));H=defaultdict(list)
    for i in range(1024):H[total(mon(X[j]) for j in bits(i))].append(i)
    L=[]
    for j in range(1024):
        for i in H[W^total(mon(X[10+k]) for k in bits(j))]:
            L.append([X[k] for k in bits(i+1024*j)])
    return sorted(L,key=lambda v:(len(v),v))
def code(W):return pack(dot(mul(W,x,y),z) for x,y,z in combinations(E[:-1],3))
def groups(W):
    a,b,c=[m for m in range(1,256) if not embed(W,m)]
    assert dot(a,b) and c==a^b
    G=[a&b,a&c,b&c]
    assert all(g.bit_count()%2 for g in G)
    for x in range(64):
        F=coord(W,x)
        v=sum(0<(F&g)<g for g in G)
        assert len(extend([defect(W,x,y) for y in E]))==2*int(v>=2)
    return sorted(g.bit_count() for g in G)
def catalogue():
    L=subsets();assert len(L)==len(set(map(code,L)))==32
    D=list(map(code,L))
    assert all(close(B,W)==set(pop()) for W in L)
    assert not total(D) and len(extend(D))==5
    P=pop();A=[B[p] for p in P]
    raw={};repeat={};vector={};whole={}
    for i,x in zip(P,A):
        M=0
        for j,y in zip(P,A):
            a=[mul(W,x,y) for W in L]
            b=[v^mul(W,x,v) for W,v in zip(L,a)]
            hit=pack(int(v!=0) for v in b);M|=hit
            vector.setdefault(hit,(i,j))
            for k,z in zip(P,A):
                key=pack(dot(v,z) for v in a)
                raw.setdefault(min(key,key^0xffffffff),(i,j,k))
                repeat.setdefault(pack(dot(v,z) for v in b),(i,j,k))
        whole.setdefault(M,(i,))
    print('raw partitions',len(raw));assert all(not(h&3) for h in repeat)
    def minpanel(menu,U):
        H={h&U:t for h,t in menu.items()}
        H={h:t for h,t in H.items() if h and not any(h!=k and (h|k)==k for k in H)}
        @cache
        def rec(V):
            if not V:return []
            return min(([t]+rec(V&~h) for h,t in H.items() if h&(V&-V)),key=len)
        return rec(U)
    def tree(U,kind):
        @cache
        def ok(V,d):
            if kind=='know':done=V.bit_count()<2
            else:done=(V&3)==0 or ((V&~3)==0 and (kind=='valid' or V.bit_count()<2))
            if done:return 'leaf'
            if d==0:return False
            for h,t in raw.items():
                if V&h and V&~h:
                    z=ok(V&~h,d-1)
                    if z:
                        o=ok(V&h,d-1)
                        if o:return [t,z,o]
            return False
        for d in range(6):
            v=ok(U,d)
            if v:return [d,v]
        raise AssertionError
    out=[]
    for size in [6,8,10,12,14]:
        n=sum(len(W)<=size for W in L);U=(1<<n)-1
        A0={kind:tree(U,kind) for kind in ['valid','identify','know']}
        tests=[minpanel(menu,U&~3) for menu in (whole,vector,repeat)]
        panel=[]
        for i in range(6):
            panel=next((list(L0) for L0 in combinations(list(raw)[1:],i)
                        if all(any(((h>>j)^(h>>p))&1 for h in L0)
                               for p in range(2) for j in range(2,n))),None)
            if panel!=None:break
        row=dict(m=size,n=n,trees=A0,panel=[raw[h] for h in panel],residual=tests)
        out.append(row)
        print(size,n,'adaptive',*[t[0] for t in A0.values()],'fixed',len(panel),'K',*[len(t) for t in tests])
    entries=[]
    for W in L:
        masks=[sum(defect(W,x,y)!=0 for y in range(64)) for x in range(64)]
        entries.append(dict(W=W,id=code(W),groups=groups(W) if len(W)==8 else [],
                        pairs=sum(masks),basis=all(not masks[x] for x in E),byX=masks))
    assert sorted(v['id'] for v in entries if v['basis'])==[0,75,656,800]
    assert all(v['pairs']>=1728 for v in entries[2:])
    print('Excess two:',Counter((tuple(v['groups']),v['pairs'],v['basis']) for v in entries[2:10]))
    return dict(entries=entries,cost=out)
if __name__=='__main__':
    D=catalogue();Path('data/excess.json').write_text(json.dumps(D,separators=(',',':'))+'\n')
