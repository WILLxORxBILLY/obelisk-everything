"""No refusal input, no rejection label. Compute least closed identifications."""
from machine import *
def merge(cols,x,y):
    n=len(cols);p=list(range(n));reps=cols[:];stack=[(x,y)];k=n
    def root(i):
        while p[i]!=i:
            p[i]=p[p[i]];i=p[i]
        return i
    while stack:
        a,b=map(root,stack.pop())
        if a==b:continue
        p[b]=a;k-=1
        stack.extend((u,v) for u,v in zip(reps[a],reps[b]) if u>=0 and v>=0)
        reps[a]=tuple(max(u,v) for u,v in zip(reps[a],reps[b]))
    return k,classes([root(i) for i in range(n)])
def check(Y,A):
    for col in A:
        q={}
        for i,z in enumerate(col):
            if z>=0 and q.setdefault(Y[i],Y[z])!=Y[z]:return False
    return True
def independent(A,x,y):
    # Repeated whole-table scans. No pending stack or class representatives.
    ids=list(range(len(A[0])));ids[y]=x
    while True:
        changed=False
        for col in A:
            seen={}
            for i,j in enumerate(col):
                if j<0:continue
                if ids[i] in seen and ids[seen[ids[i]]]!=ids[j]:
                    v=ids[seen[ids[i]]];u=ids[j]
                    ids=[v if z==u else z for z in ids]
                    changed=True
                    break
                seen[ids[i]]=j
            if changed:break
        if not changed:return classes(ids)
def binary(names,A):
    # Up to complement fix the root to zero. Every state has a unique push history.
    par=[len(w)%2 for w in names];r=[]
    for ops in itertools.product(range(4),repeat=5):
        v=[0]
        for i in range(1,len(names)):
            v.append((ops[ord(names[i][-1])-65]>>v[A[5][i]])&1)
        if any(v) and check(v,A):
            assert v==par
            r.append(ops)
    assert r and check(par,A)
    assert all(not check(par,[a]) for a in complete(A,'stay'))
    return r
def main():
    start=time.perf_counter()
    names,A,_=load();n=len(names);C=list(zip(*A))
    laws=binary(names,A)
    counts=collections.Counter();pairs=[];sample=0;witness={}
    for i,j in itertools.combinations(range(n),2):
        k,Y=merge(C,i,j)
        assert Y[i]==Y[j] and len(set(Y))==k
        if k==1:
            assert abs(len(names[i])-len(names[j]))==1
            counts[min(len(names[i]),len(names[j]))]+=1
        else:assert check(Y,A)
        if (i*n+j)%223==0 or (k==1 and 'forced' not in witness):
            assert Y==independent(A,i,j);sample+=1
        tag='forced' if k==1 else 'optional'
        witness.setdefault(tag,dict(x=i,y=j,ids=Y))
        pairs.append([i,j,k])
    # test that equality of some admissible record need not be transitive
    forced={(i,j) for i,j,k in pairs if k==1}
    possible=lambda x,y: (min(x,y),max(x,y)) not in forced
    triple=next((a,b,c) for a,c in sorted(forced) for b in range(n) if possible(a,b) and possible(b,c))
    z=dict(total=len(pairs),required=len(forced),depth=dict(counts),samples=sample,laws=laws,
        witness=witness,triple=triple)
    dump('partial.json',z)
    dump('all.json',pairs)
    print(len(forced),counts,laws,triple,sample,time.perf_counter()-start,flush=True)
if __name__=='__main__':main()
