"""Any number of adaptive queries of arbitrary unions in a fixed layer.
ANF is used only for a compact, exact test. Witnesses check the raw reply directly."""
from alphabet import *
def polynomial(H,v,i,m):
    x,p,q,X=gather(H,v,i,'pqx')
    A={(c,)for c in p}
    B={(c,)for c in q}|set(X)
    Z=set()
    for a in A:
        for b in B:Z^={tuple(sorted(set(a+b)))}
    # Use detectors for each non-null output, also for nonbinary m.
    def component(k):
        a,b,c=[int(j==k)for j in m[1:]]
        r=set()
        if a:r^=A
        if b:r^=B
        if a^b^c:r^=Z
        return tuple(sorted(r))
    return x,tuple(component(str(k))for k in range(1,int(max(m))+1))
def aggregate(f,V,i,S):
    J=[j for j in bits(f['H'][i])if V[j]in S]
    p=len(J)%2
    q=p^(sum(hit(f['H'][a],b)for a,b in combinations(J,2))%2)
    return p+2*q
def verify(m,w,states,initial):
    # Enumerate every subset of classes present at either of the two roots.
    R=defaultdict(list);out=[]
    for a,i,j,V in w:
        t,k,f=states[a]
        assert hit(f['H'][i],j)
        out.append((V[i],V[j],(i,j)==(f['src'],f['dst'])))
        for u in P:R[V[u]].append((initial[a][u],f,V,u))
    assert out[0][:2]==out[1][:2] and out[0][2] and not out[1][2]
    checked=0
    for group in R.values():
        e,g,U,r=group[0]
        for e2,f,V,i in group[1:]:
            assert e==e2
            L={V[j]for j in bits(f['H'][i])}|{U[j]for j in bits(g['H'][r])}
            for n in range(len(L)+1):
                for S in combinations(L,n):
                    assert m[aggregate(f,V,i,S)]==m[aggregate(g,U,r,S)]
                    checked+=1
    return checked
def run(m,states=states,initial=initial):
    V=initial;old=len(set(sum(V,[])));arr=[]
    while True:
        d={}
        V=[[d.setdefault(polynomial(f['H'],v,i,m),len(d))for i in P]for v,(_,_,f)in zip(V,states)]
        g,u=score(V,states)
        arr.append([len(d),len(u)])
        if not u:return dict(depth=len(arr),stats=arr)
        if old==len(d):
            x=min(u,key=lambda x:(x[0][0]!=x[1][0],x))
            w=[(a,i,j,V[a]) for a,i,j in x]
            n=verify(m,w,states,initial)
            return dict(depth=None,stats=arr,checked=n,witness=[[states[a][0],states[a][1],i,j,v]for a,i,j,v in w])
        old=len(d)
        assert len(arr)<20
if __name__=='__main__':
    out={}
    for m in partitions():
        d=out[m]=run(m)
        print(m,d['depth'],d['stats'][-1],'|',*[r[:4]for r in d.get('witness',[])])
        if int(max(m))<2:assert d['depth']is None
    assert out['0123']['depth']==4
    save('unions.json',enc(out)+'\n')
