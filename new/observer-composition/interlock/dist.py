"""Minimum permissible jump for a decoder agreeing with every calibrated ordered cut."""
from metric import *

def tree(a):
    D={a:()};q=[a]
    for v in q:
        for e in permits(gram(v)):
            z=step(v,*e)
            if z not in D:
                D[z]=D[v]+(e,);q.append(z)
            else:assert D[v] and D[v][-1]==e and D[z]==D[v][:-1]
    return D
def td(p,q):
    k=0
    while k<min(len(p),len(q))and p[k]==q[k]:k+=1
    return len(p)+len(q)-2*k
def neighbors(g):
    for i,x in enumerate(g):
        z=duals[x]
        for j,y in enumerate(g):
            if (z&y).bit_count()&1:yield g[:j]+(x^y,)+g[j+1:],(i,j)
def ball(v,k):
    q=[v];z={v:()}
    for y in q:
        if len(z[y])==k:break
        for u,e in neighbors(y):
            if u not in z:
                z[u]=z[y]+(e,);q.append(u)
    return z
def meet(g,h,k=3):
    A=ball(g,k);Z=ball(h,k)
    w=min((A[x]+Z[x][::-1]for x in A if x in Z),key=lambda x:(len(x),x))
    assert apply(g,w)==h
    return w
def bound(bank):
    a=BANKS[bank]
    D=tree(a);H=defaultdict(list)
    V=[];maxd=max(map(len,D.values()))
    for g,p in D.items():
        for h,e in neighbors(g):H[h].append((p,e))
    r=4 if bank=='E'else 2
    mx=[0]*(r+1);best=[None]*(r+1)
    # Every reached cut is an opening-symmetry translate of the printed prefix.
    # Each such permutation extends linearly to an isometry of the ambient grades.
    ranks=Counter()
    for n,w in words.items():
        if opening(n)!=a:continue
        perms=list(maps(gram(a),gram(a)))
        for k in range(len(w)+1):
            if n=='V'and k==0:continue
            p=w[:k];g=apply(a,p)
            assert D[g]==p
            V.extend(tuple((s[x],s[y])for x,y in p)for s in perms)
            A=ball(g,r-1)
            for h,z in A.items():
                for t,e in H.get(h,()):
                    m=len(z)+1;d=td(p,t)
                    if d>mx[m]:
                        mx[m]=d;best[m]=(p,z+(e,),t)
    assert set(D.values())==set(V)
    assert mx==([0,1,3,4,24]if bank=='E'else [0,5,24])
    print(bank,len(D),'ordered codes, envelope',mx,'diameter',maxd*2)
    for d,(p,b,q) in enumerate(best[1:],1):
        print(d,fmt(p),'/',fmt(b),'/',fmt(q))
        assert apply(a,p+b)==apply(a,q)
    K=max((h+j-1)//j for j,h in enumerate(mx)if j)
    assert (r+1)*K>=2*maxd
    p,z,t=best[-1]
    assert len(z)==r and td(p,t)==r*K
    print('sharp maximum jump',K)
    return dict(bank=bank,jump=K,raw=fmt(z),left=fmt(p),right=fmt(t),profile=mx)
def verify():
    data=[bound(n)for n in BANKS]
    shortcuts={}
    for n,w in words.items():
        g=opening(n);shortcuts[n]=[]
        for p in (w[:-1],w):
            z=meet(g,apply(g,p))
            assert len(z)=={'E':(5,6),'U':(5,5),'V':(6,6)}[n][len(p)==len(w)]
            print(n,len(p),'same ordered endpoint in',len(z),fmt(z))
            shortcuts[n].append(fmt(z))
    save('ordered',dict(data=data,shortcuts=shortcuts))
if __name__=='__main__':verify()
