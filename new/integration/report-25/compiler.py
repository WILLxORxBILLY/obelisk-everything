"""Produce a polynomial list of runs of keys, compressed matchings and a random-access receipt."""
from inventory import *
def lex(counts,word=None,j=0):
    v=list(counts);out=[];offset=0;num=ways(v)
    assert 0<=j<num
    for pos in range(sum(v)):
        for x,k in enumerate(v):
            if not k:continue
            d=num*k//sum(v)
            if word is not None and x!=word[pos]:offset+=d;continue
            if word is None and j>=d:j-=d;continue
            out.append(x);v[x]-=1;num=d;break
        else:raise ValueError('bad labelling')
    return offset if word is not None else tuple(out)
def access(group,P,ix=0,desc=None):
    a,b,t,c,d,g=group
    n=sum(a)+sum(b);w=ways(b)
    if desc is not None:
        key,o=desc
        return (t.index(o)*ways(a)+lex(a,[v for i,v in enumerate(key)if i in P]))*w+lex(b,[v for i,v in enumerate(key)if i not in P])
    l,v=divmod(ix,g);r,s=divmod(v,w)
    U=iter(lex(a,j=r));V=iter(lex(b,j=s))
    return tuple(next(U if i in P else V) for i in range(n)),t[l]
def heavy(key):
    c,d=counts(key)
    return int(d>c)
def pattern(rows,B,k):
    # Rows are (number of keys, larger orientation size, smaller size).
    R=max(0,sum(n*c for n,c,d in rows)-B*k)
    cheap=min(R,sum(n*(c-d)for n,c,d in rows));dear=R-cheap
    run=[];ix=0
    def give(num,t):
        nonlocal ix
        if num:
            f=max(0,c-t)+max(0,d-t)
            assert 0<=t<=c and t+f<=k
            run.append([ix,num,c,d,t,f])
            ix+=num
    for n,c,d in rows:
        # Spend all cheap reductions first, then double reductions where necessary.
        if cheap>=n*(c-d):
            cheap-=n*(c-d)
            w=d-max(c+d-k,0)
            q,r=divmod(min(dear,n*w),w) if w else (0,0)
            dear-=q*w+r
            give(q,d-w)
            if r:give(1,d-r)
            give(n-q-bool(r),d)
        else:
            assert not dear
            q,r=divmod(cheap,c-d);cheap=0
            give(q,d)
            if r:give(1,c-r)
            give(n-q-bool(r),c)
    assert not cheap and not dear
    assert sum(n*t for i,n,c,d,t,f in run)<=B*k and sum(n*f for i,n,c,d,t,f in run)<=k
    return run
def compress(run,B,k):
    # Adjacent keys grouped without splitting any key.
    bins=[];vol=k
    for i,n,c,d,t,f in run:
        while n:
            if vol+t+f>k:bins.append([]);vol=0
            r=min(n,(k-vol)//(t+f))
            assert r>0
            bins[-1].append([i,r,c,d,t,f])
            n-=r;i+=r;vol+=r*(t+f)
    assert len(bins)<=2*(B+1)+1
    # Slot 0 is fallback. Parallel task edges are addressed by an interval.
    n=max(B+1,len(bins))
    graph=[[0]*n for _ in range(n)];arcs=[];pos=0
    for i,G in enumerate(bins):
        for start,num,c,d,t,f in G:
            for fallback,size in ((True,f),(False,t)):
                lo=0
                while lo<size*num:
                    if fallback:j,take=0,size*num
                    else:
                        j=1+pos//k;take=min(size*num-lo,k-pos%k)
                        pos+=take
                    arcs.append([i,j,graph[i][j],take,start,size,lo,t,c,d])
                    graph[i][j]+=take;lo+=take
    assert all(sum(a)<=k for a in graph+list(zip(*graph)))
    orig=[row[:]for row in graph]
    # Pad to a square regular graph, then peel a whole maximal interval per perfect matching.
    left=[k-sum(a)for a in graph];right=[k-sum(a)for a in zip(*graph)]
    for i in range(n):
        for j in range(n):
            a=min(left[i],right[j]);left[i]-=a;right[j]-=a;graph[i][j]+=a
    assert not any(left+right)
    idx=[[0]*n for _ in range(n)];pos=0;strips=[]
    while pos<k:
        perm=[-1]*n
        def match(i):
            for j,e in enumerate(graph[i]):
                if e and j not in seen:
                    seen.add(j)
                    if perm[j]<0 or match(perm[j]):
                        perm[j]=i;return True
            return False
        for i in range(n):
            seen=set();assert match(i)
        width=min(graph[i][j]for j,i in enumerate(perm))
        strips.append([pos,width,[(i,idx[i][j]) for j,i in enumerate(perm)]])
        for j,i in enumerate(perm):
            idx[i][j]+=width;graph[i][j]-=width
        pos+=width
    assert pos==k and len(strips)<=n*n
    assert all(idx[i][j]>=z for i,row in enumerate(orig)for j,z in enumerate(row))
    return dict(bins=len(bins),segments=arcs,strips=strips)
def packets(comp,label):
    for b,w,matching in comp['strips']:
        if b<=label<b+w:break
    else:raise ValueError(label)
    result={}
    for i,j,o,n,start,size,lo,t,c,d in comp['segments']:
        v,x=matching[j];delta=x+label-b-o
        if v!=i or not 0<=delta<n:continue
        h,z=divmod(lo+delta,size)
        if j:
            picks=[(0,z)]+([(1,z)] if z<d else [])
        else:picks=[(0,t+z)]if z<c-t else [(1,t+z-(c-t))]
        assert j not in result
        result[j]=(start+h,picks)
    assert len({x for x,p in result.values()})==len(result)
    return result
def encode(comp,key,side,rank):
    for i,j,o,n,start,size,lo,t,c,d in comp['segments']:
        z=rank if j else rank-t+(c-t)*side
        if bool(j)!=(rank<t) or not 0<=z<size:continue
        y=(key-start)*size+z-lo
        if 0<=y<n:
            for b,w,m in comp['strips']:
                v,x=m[j]
                if v==i and x<=o+y<x+w:return b+o+y-x
    raise ValueError((key,side,rank))
def staticB(h):
    m=metrics(h);rem=m['H']-m['C'];b=0
    for c,d in sorted(h,key=sum,reverse=True):
        take=min(h[c,d],ceildiv(rem,c+d));b+=take;rem-=take*(c+d)
        if rem<=0:break
    return b
def run():
    out=[]
    for n in (4,8,12,16,24):
        p=n//2;P=set(range(0,n,2))
        h,m=census(p,p,n);groups=list(buckets(p,p,n))
        rows=[(g*len(t),c,d)for a,b,t,c,d,g in groups]
        from bisect import bisect_right
        idx=[0]
        for z,_,_ in rows:idx.append(idx[-1]+z)
        assert idx[-1]==m['U']
        results=[]
        for B in (0,1,m['B']):
            k=K(m,B);run=pattern(rows,B,k);comp=compress(run,B,k)
            visits=0
            for label in sorted({0,k-1,k//3,k//2,k//7}):
                for j,(key,picks) in packets(comp,label).items():
                    assert 0<=j<=B
                    a=bisect_right(idx,key)-1
                    x,t=access(groups[a],P,key-idx[a])
                    assert access(groups[a],P,desc=(x,t))==key-idx[a]
                    lr=witness(x,P,n,t)
                    assert lr is not None
                    for s,v in picks:
                        f=heavy(x)^s;word=address(x,f,j=v)
                        assert signature(word,n)==x and parity(word)==f and address(x,f,w=word)==v
                        l,r=lr;full=l+word[:t]+(n,)+word[t:]+r if t>=0 else l+word+r
                        assert full[n]==n and full.count(n)==1
                        assert signature(full[:n]+full[n+1:],n)==tuple(3+(i not in P)for i in range(n))
                        assert encode(comp,key,s,v)==label
                        visits+=1
            results.append(dict(B=B,K=k,bins=comp['bins'],arcs=len(comp['segments']),matchings=len(comp['strips']),visits=visits))
        out.append(dict(n=n,fixed=staticB(h),checks=results))
        print(out[-1])
    limit=[]
    for n in range(2,27):
        h,m=census(n,0,2*(n//2));b=staticB(h)
        if n>=12:
            from math import factorial as fac
            assert m['B']==21
            assert b==sum(z*fac(n)//(24*fac(n-i)) for i,z in enumerate([24,96,156,136,73])) + ceildiv(m['H']-509*fac(n)//24,fac(n-5))
        limit.append(dict(n=n,H=m['H'],C=m['C'],B=m['B'],fixed=b))
    emit('compile',dict(scale=out,positive=limit))
if __name__=='__main__':run()
