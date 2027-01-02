"""All maximal anonymous reversible domains remembering the reduced contact sequence."""
from shapes import *
from math import prod,isqrt
from subprocess import check_output
from itertools import count
def primes():
    for p in count(1000000007,2):
        assert p<2**31
        if all(p%k for k in range(3,isqrt(p)+1,2)):yield p
def det(M):
    if len(M)==1:return M[0][0]
    n=len(M);bound=prod(M[i][i] for i in range(n))
    assert all(0<M[i][i]<10000 and all(M[i][j]==M[j][i] and -9999<M[i][j]<=0 for j in range(i)) for i in range(n))
    it=primes();ps=[next(it) for _ in range(bound.bit_length()//29+5)]
    data=' '.join(map(str,[n,len(ps)]+ps+sum(M,[])))
    rs=list(map(int,check_output([os.environ["DET"]],input=data.encode()).split()))
    assert len(rs)==len(ps)
    x=0;y=1;extra=0
    for p,r in zip(ps,rs):
        if not r:continue
        if y>bound:
            assert x%p==r;extra+=1
        x+=y*((r-x)*pow(y,-1,p)%p);y*=p
    assert y>bound>=x>0 and extra>=1
    return x
cache={}
def blocks(r,d):
    c=set(d)-set(r);out=[]
    while c:
        v=min(c);q=[v];c.remove(v)
        for u in q:
            for k in D[u]:
                t=O[k][2]
                if t in c and len(A[t])==len(A[v]):q.append(t);c.remove(t)
        L={w:i for i,w in enumerate(q)}
        M=[[0]*len(q) for _ in q];extra=0
        for u in q:
            for k in I[u]:
                w=O[k][0]
                if w not in d:continue
                M[L[u]][L[u]]+=1
                if w in L:M[L[u]][L[w]]-=1
                else:extra+=1
        key=tuple(tuple(row) for row in M)
        if key not in cache:cache[key]=det(M)
        out.append([len(A[v]),len(q),extra,str(cache[key])])
    return out
def domains(starts):
    dist=span(starts);d=set(dist)
    assert not any(O[k][2] in starts for u in d for k in D[u])
    adj=[[O[k][2] for k in row]for row in D]
    must=[];may=[];witness={}
    for v in sorted(d-set(starts)):
        seen=set(starts+[v]);q=starts.copy()
        for u in q:
            for w in adj[u]:
                if w not in seen:seen.add(w);q.append(w)
        ks=[k for k in I[v] if O[k][0] in seen]
        assert ks
        if len(ks)==1:must+=ks
        may+=ks
        witness[v]=next(k for k in ks if dist[O[k][0]]+1==dist[v])
    assert set(may)=={k for u in d for k in D[u]}
    edgepairs={min(k,rev[k]) for k in may}
    b=blocks(starts,d);z=prod(int(t[-1]) for t in b)
    print('roots',starts,'shapes',len(d),'arcs',len(may),'grant pairs',len(edgepairs),'forced',must,'exact count digits',len(str(z)))
    print('blocks',[(a,l,k,len(t)) for a,l,k,t in b])
    assert set(must)==({0} if starts==[0] else {13513} if starts==[590] else {0,13513})
    return dict(vertices=len(d),distance=dist,arcs=len(may),edges=len(edgepairs),forced=must,blocks=b,count=str(z),tree=witness)
def allocation():
    a,b=roots;ea=set(span([a]));ub=set(span([b]));rigid=ea&ub
    assert len(rigid)==500 and rigid=={u for u in range(len(V))if len(A[u])==1}
    L=ea-rigid;C=ub-rigid
    assert len(L)==2 and len(C)==281
    assert sum(len(A[a])//len(A[u])for u in L)==25
    assert sum(len(A[b])//len(A[u])for u in C)==17577
    def restricted(v,allowed):
        q=[v];seen={v}
        for u in q:
            for k in D[u]:
                t=O[k][2]
                if t in allowed and t not in seen:seen.add(t);q.append(t)
        return seen
    assert restricted(a,L)==L and restricted(b,C)==C
    order=[];rem=rigid.copy()
    while rem:
        options={O[k][2] for u in L for k in D[u]}&rem
        for z in sorted(options):
            if restricted(b,C|(rem-{z}))==C|(rem-{z}):
                L.add(z);rem.remove(z);order.append(z);break
        else:raise AssertionError('no extension')
    print('all 501 splits of rigid shapes checked')
    return order
def fork(b,p):
    J=gram(b);M=change(J,*p);u,q=idx(M);old=set(positive(J));live=set(positive(M))
    report=[]
    for e in sorted(live):
        N=change(M,*e);t,r=idx(N)
        sym=list(isos(N,N))
        loses=next((s for s in sym if set(move(s,p))!=set(p)),None)
        k=P[u][move(q,e)]
        if e not in [p,p[::-1]]:
            assert (loses is None)==(k in D[u])
            if b==E:assert (loses is None)==(e not in old)
        if k in D[u]:
            assert all(move(s,p)==p and move(s,e)==e for s in sym)
        report.append([show(e),int(e in old),t,int(k in D[u]),loses,k])
    A1=[a for a,c,t,w,m,k in report if w]
    print('fork','E' if b==E else 'U',show(p),'directed positives',len(live),'gained',len(live-old),'lost',len(old-live),'admissible forward',*A1)
    return dict(word=show(p),grades=b,records=report)
def solve():
    info()
    data=dict(V=V,aut=list(map(len,A)),roots=roots)
    data['arcs']=[[u,show(s[0]),len(s),v,show(e),rev[k]]for k,(u,s,v,e)in enumerate(O)]
    data['forks']=[fork(g,p)for g,p in [(E,(0,1)),(U,(0,1)),(U,(0,7))]]
    data['order']=allocation()
    data['domains']=[domains(r)for r in (roots[:1],roots[1:],roots)]
    save('forest',data)
if __name__=='__main__':solve()
