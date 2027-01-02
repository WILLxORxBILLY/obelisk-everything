"""Native counterexamples and recoder synthesis with a returned panel."""
from pathlib import Path
exec(Path('../reset/native.py').read_text().split("pin8=")[0])
def add(xs):return functools.reduce(lambda a,b:'other('+a+','+b+')',xs)
def encode(rows):return sum(np.array(x,dtype=np.int64)<<i for i,x in enumerate(rows))
def span(xs):
    r=[0]
    for x in xs:r+= [v^x for v in r]
    return r
def independent(L):
    gs=[]
    for a in L:
        if a not in span(gs):gs.append(a)
    assert sorted(span(gs)[1:])==sorted(L)
    return gs
def split(N):
    # Integer doubly stochastic matrix. Split each even degree in half by
    # alternating along closed even trails, recursively down to permutations.
    if N.sum()==256:
        assert np.all(N.sum(0)==1) and np.all(N.sum(1)==1)
        return [np.argmax(N,axis=1)]
    A=N//2
    odd=N%2
    neighbors=[list(np.flatnonzero(row)+256) for row in odd]+[list(np.flatnonzero(row)) for row in odd.T]
    for i in range(256):
        while neighbors[i]:
            j=i
            while neighbors[j]:
                z=neighbors[j].pop()
                neighbors[z].remove(j)
                if j<256:A[j,z-256]+=1
                j=z
            assert j==i
    return split(A)+split(N-A)
def exact(y,R):
    D=1+max(y)
    T=np.bincount(R)
    return np.all(np.bincount(D*R+y,minlength=D*len(T)).reshape(-1,D)*D==T[:,None])
def inner(a,b):return np.array([i.bit_count()%2 for i in range(16)])[a&b]
def coord(B,F,G):
    Z=independent(F)
    X=[next(g for g in G if sum(int(B[g,h])<<i for i,h in enumerate(Z))==1<<j) for j in range(4)]
    return encode(B[Z]),encode(B[X])
def profile(N,R):
    for r in set(R):
        V=N[R==r].sum(0)
        if not (V==V[0]).all():return False
    return True
summary={}
for k in 'EU':
    S=json.loads(Path('../matching/data/spread.json').read_text())['panels'][k]
    base=(dst/('Cells'+k+'.obl')).read_text().split('prove force(u0')[0]
    for g in sum(S,[]):base+=f'read lc{g} = compare(p{g},bank)\n'
    base+='read allq = other(change(u0,v0),other(change(u1,v1),other(change(u2,v2),change(u3,v3))))\n'
    base+='prove covers(allq,q)\n'
    for F in S:
        base+='prove covers('+line(['lc'+str(h) for h in independent(F)])+',q)\n'
    menus=[]
    for mask in range(16):
        names=[]
        for i in range(3):
            terms=[f'v{i+1}']+[a for j,a in enumerate([f'u{i}',f'v{i}',f'change(u{i},v{i})',f'u{i+1}']) if mask>>j&1]
            name=f'w{mask}r{i}'
            base+='read '+name+' = '+add(terms)+'\n';names.append(name)
        menus.append(names)
        base+='prove covers('+line(names)+',q)\n'
    raw,tests=panel('Leak'+k,base)
    q=np.array(raw['q'])
    rows=np.array(json.loads((dst/('stock'+k+'.json')).read_text())['rows'])
    B=((np.arange(256)[:,None]>>np.arange(8))&1)@rows%2
    for g in sum(S,[]):assert np.array_equal(raw['lc'+str(g)],B[g])
    assert sorted([0]+sum(S,[]))==list(np.flatnonzero(1-q))
    assert all(not np.any(B[F][:,F]) for F in S)
    assert [j['satisfied'] for j in tests]==[True]+[False]*25
    panels=[encode(B[independent(F)])*2+q for F in S]
    U,V=[[np.array(raw[p+str(i)]) for i in range(4)] for p in 'uv']
    def record(t,c):
        return 2*encode(U[:t]+V[:t]+[(V if c>>i&1 else U)[i] for i in range(t,4)])+q
    W=[encode(raw[j] for j in names) for names in menus]
    ok=[mask for mask,y in enumerate(W) if all(exact(y,record(0,c)) for c in range(16))]
    print(k,'terminal collision',tests[1]['evidence']['collision'],'all transversals',ok)
    assert ok==[15]
    for t in range(5):
        r=max(0,3-t)
        w=W[ok[0]]>>t
        Y=encode(U+V[:4-r])+(w<<(8-r))
        assert sorted(Y)==list(range(256))
        for c in range(0,16,1<<t):
            R=record(t,c)
            assert exact(w,R)
            assert np.gcd.reduce(np.bincount(R))==1<<r
        for a in range(r+1):
            # Shift every coordinate except the last a.
            n=1<<(8-a)
            A=np.repeat(np.eye(1<<a,dtype=int),n,axis=1)[Y//n]
            assert profile(A,record(t,0))
    f=np.flatnonzero(1-q)
    H=1-2*B[f][:,f]
    assert np.array_equal(H@H,128*np.eye(136,dtype=int)+8*H)
    witnesses=[]
    for j,F in enumerate(S):
        x,z=coord(B,F,S[(j+1)%9])
        assert np.array_equal(q,inner(x,z))
        # In each pair of bits apply (p,r) -> (r,p+r).
        a=x&5
        b=(x>>1)&5
        odd=inner(b+2*(a^b),z)
        assert all(exact(odd[q==1],R[q==1]) for R in panels)
        y=np.arange(256);r=y%16
        even=np.where(x[:,None]==0,4*((z[:,None]==r)*1+(r==0)),inner(x[:,None],r))
        N=np.where(q[:,None]==0,even,(odd[:,None]==(y>>7))*1)
        assert N.min()==0 and N.max()==8
        assert np.all(N.sum(0)==128) and np.all(N.sum(1)==128)
        assert [profile(N,R) for R in panels]==[i!=j for i in range(9)]
        perm=np.array(split(N))
        assert np.array_equal(np.sort(perm,axis=1),np.tile(y,(128,1)))
        assert np.array_equal(N,np.array([np.bincount(p,minlength=256) for p in perm.T]))
        witnesses.append(hashlib.sha256(perm.astype('uint8').tobytes()).hexdigest())
    # If 64 seeds suffice, a repeated triple of nonzero first coordinates
    # would have no common nonzero orthogonal vector. Check every triple.
    assert all(any(not (inner(a,z)|inner(b,z)|inner(c,z)) for z in range(1,16))
               for a,b,c in itertools.combinations_with_replacement(range(1,16),3))
    print(k,'all 31 canonical panel models, 9 omissions, 1152 reversible seeds, 136-square inverse and 680 triples PASS')
    summary[k]=dict(permutationDigests=witnesses,rule=ok,collision=tests[1]['evidence']['collision'])
save('panels',summary)
save('panels-receipts',receipts)
