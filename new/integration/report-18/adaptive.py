"""Two-frame writable-root certification. Integers encode binary columns, bit i*n+j for M_ij."""
from echo import *
def dot(a,b):return parity(a&b)
def outer(r,b,n):return sum(b<<(i*n) for i in range(n) if r>>i&1)
def reducer(rows):
    piv={}
    for j,v in enumerate(rows):
        w=1<<j
        while v:
            i=v.bit_length()-1
            if i not in piv:piv[i]=(v,w);break
            a,b=piv[i];v^=a;w^=b
    return piv
def solve(rows,t):
    p=reducer(rows)
    if not t:return 0
    ans=0
    while t:
        v,w=p[t.bit_length()-1];t^=v;ans^=w
    return ans
def plan(n,R):
    M=n*n;I=sum(1<<(j*n+j)for j in range(n))
    A=[1<<i for i in range(n)]
    nz=range(1,1<<n);unit=(1<<n)-1
    assert all(dot(a,b)==(i==j) for i,a in enumerate(R) for j,b in enumerate(R))
    def co(U,x):return sum(dot(v,x)<<j for j,v in enumerate(U))
    def mul(U,p,c):return evalcols(U,co(U,p)&co(U,c))
    p,q=next((p,q)for p,q in itertools.combinations(A,2) if mul(R,p,q))
    a,h=next((a,h)for a,h in itertools.combinations(R,2) if a&h)
    v=p; w=mul(R,p,q)
    assert v!=w and w and not parity(w)
    b=next(k for k in nz if not dot(k,v) and dot(k,w))
    z=next(k for k in nz if not dot(k,v) and not dot(k,w))
    l=next(k for k in nz if dot(k,v) and not dot(k,w))
    J=next(k for k in nz if dot(k,b) and dot(k,z))
    mask=outer(l,J,n)
    def row(U,t):
        x,y,c=t
        return outer(mul(U,x,c),y,n)
    tests=[];rows=[]
    for c in nz:
        for y in nz:
            if dot(c,y) or dot(c,l)*dot(y,J):continue
            u=outer(c,y,n)
            if len(reducer(rows+[u]))>len(rows):
                rows.append(u);tests.append([unit,y,c])
            if len(rows)==M-2:break
        if len(rows)==M-2:break
    assert len(rows)==M-2
    pivot=[p,b,q^unit]
    finals=[[a,(a&h)&-(a&h),h],[p,z,q^unit]]
    assert [dot(row(U,pivot),I) for U in [A,R]]==[0,1]
    assert row(R,finals[0])==0 and dot(row(A,finals[0]),I)
    assert dot(row(R,finals[1]),I)==0
    assert len(reducer(rows+[row(A,pivot)^row(A,finals[1])]))==M-2
    cases=[]
    for i,U in enumerate([A,R]):
        line=tests+[pivot,finals[i]]
        assert all(row(U,t)==r and not dot(I,r) and not dot(mask,r)for t,r in zip(tests,rows))
        rr=[row(U,t) for t in line]
        assert len(reducer(rr))==M
        # Entire other frame excluded whatever its routing, by a parity witness.
        other=[row([R,A][i],t) for t in line]
        relation=solve(other[:-1],other[-1])|(1<<(M-1))
        expected=sum(dot(I,r)<<j for j,r in enumerate(rr))
        assert dot(expected,relation) and len(reducer(other))<M
        assert add(x for j,x in enumerate(other)if (relation>>j)&1)==0
        cases.append(dict(honest=hex(expected),rival_rank=len(reducer(other)),rival_zero_relation=hex(relation)))
    return dict(n=n,frame=R,rank=M,common=tests,pivot=pivot,finals=finals,cases=cases,
                widths=list([1]+[2]*(M-2)+[3,4]),price=2*M+4)
def gates(M):
    # completion by layer, including the blank. Live/bad point labels.
    layers=[['v']]+[['v','x'] for _ in range(M-2)]+[['a','b','x'],['A','B','x','y']]
    d=sum(map(len,layers));assert d==2*M+4
    idx={(i,s):j for j,(i,s)in enumerate((i,s)for i,L in enumerate(layers)for s in L)}
    def step(s,i,c):
        if s=='x':return 'x' if c==0 else None
        if s=='v' and i<M-2:return ['v','x'][c]
        if s=='v':return ['a','b'][c]
        return {'a':['y','A'],'b':['B','y']}[s][c]
    # Earlier bad and a newly bad cannot both map to x on the same letter.
    perm=[]
    for c in range(2):
        g={}
        for i,L in enumerate(layers[:-1]):
            for s in L:
                t=step(s,i,c)
                if t:g[idx[i,s]]=idx[i+1,t]
        assert len(set(g.values()))==len(g)
        g.update(zip(sorted(set(range(d))-g.keys()),sorted(set(range(d))-set(g.values()))))
        assert all(next(t for (t,q),j in idx.items()if j==g[k])<=i+1 for (i,s),k in idx.items())
        perm.append([g[j] for j in range(d)])
    # identity for loss. Arbitrary junk cannot reach the classifying layer in time.
    return perm
def check(n):
    (A,R),cov,inv,B,turn,raw=bank(n)
    D=plan(n,R);M=n*n
    tests=D['common']+[D['pivot']]+D['finals']
    D['physical']=[[inv[v] for v in q]for q in tests]
    D['gates']=gates(M)
    for i,F in enumerate([A,R]):
        # Assemble the measurement equations independently using actual F18 and all singleton routes.
        rows=[];honest=[]
        for x,y,c in D['physical']:
            def run(H):
                roots=F.copy();trail=[]
                for j,f in enumerate(F):
                    if B(f,y):
                        for k in range(n):
                            if H>>(k*n+j)&1:
                                roots[k]=turn(x,roots[k]);trail.append(k)
                probe=next(t for t in A if B(x,t))
                out=add(f for f,h in zip(F,roots)if B(f,probe)^B(h,probe))
                for k in reversed(trail):roots[k]=turn(x,roots[k])
                assert roots==F
                return B(out,c)
            r=sum(run(1<<k)<<k for k in range(M))
            ident=sum(1<<(j*n+j)for j in range(n))
            assert run(ident)==dot(r,ident)
            rows.append(r);honest.append(run(ident))
        for branch in [0,1]:
            rr=rows[:-2]+[rows[-2+branch]]
            if branch==i:assert len(reducer(rr))==M and honest[:-2]+[honest[-2+branch]]==[0]*(M-2)+[i,1-i]
            else:
                mask=int(D['cases'][branch]['rival_zero_relation'],16)
                assert add(x for j,x in enumerate(rr)if mask>>j&1)==0
    print(n,'scalar calls',M,'installed nonzero challenges',M+1,'reversible points',D['price'],'last physical triples',D['physical'][-3:])
    return D
if __name__=='__main__':
    trial=0
    for R in itertools.permutations([14,13,11,7]):
        plan(4,R);trial+=1
    print('rank-four orthogonal alternatives',trial)
    save('adaptive',[check(n) for n in (6,8)])
