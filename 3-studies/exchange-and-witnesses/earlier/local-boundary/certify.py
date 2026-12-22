"""Two size-sharp witnesses. Direct operator product checks use integer Pauli phases."""
from frontier import *
from comm import test
def independent_check(M,r,g):
    # Verify the concrete table, independent of how its form was selected.
    assert sorted(g)==list(range(1<<r)) and not g[0]
    assert all(g[x^y]==g[x]^g[y] for x in range(1<<r) for y in range(1<<r))
    # Check that a Pauli shift for each basis offset gives the native character on every x.
    T=[]
    for j in range(r):
        d=1<<j
        t=next(t for t in range(1<<r) if all(B(g[1<<i],t)==B(1<<i,d) for i in range(r)))
        T.append(t)
    for x in range(1<<r):
        for d in range(1<<r):
            assert B(g[x],fold(T[j] for j in bits(d)))==B(x,d)
    return T
def run(n):
    r=2*n;m=1<<r;d=r*(r-1)//2
    M=[canonical(l,r) for l in json.loads(Path(f'sharp{m-1-r}.json').read_text())]
    assert len(set(M))==len(M)==m-1-r
    basis,eq,dep=rows_for(M,r)
    assert len(basis)==len(M)-2 and len(dep)==2
    assert rank(eq)==d
    L=[wedge(a,b) for a,b,c in M]
    assert rank(L)==d-2
    assert rank(constraints(M,range(m),dep))==d
    forms=list(span(kernel(L,d)))[1:]
    assert all(rank(matrix(k,r))==r for k in forms)
    print('Cells',n,'lines',len(M),'incidence rank',len(basis),'wedge rank',d-2,'total rank',rank(eq))
    groups=[];single=[];counts=Counter();assigned={}
    for k in forms:
        g=coordinates(matrix(k,r));f=[g(i) for i in range(m)]
        T=independent_check(M,r,f)
        v=[phase(f[x],f[y])//2 for x,y,z in M]
        assert all(f[x]^f[y]==f[z] and phase(f[x],f[y]) in (0,2) for x,y,z in M)
        synd=[fold(v[i] for i in bits(u)) for u in dep]
        assert any(synd)
        which=[]
        for i in range(len(M)):
            if [(u>>i)&1 for u in dep]!=synd:continue
            assert i not in assigned;assigned[i]=k;which.append(i+1)
            signs=solve([line_mask(t) for t in M],[w^(i==j) for j,w in enumerate(v)])
            assert not signs&1
            for j,(x,y,z) in enumerate(M):
                exponent=(phase(f[x],f[y])+2*parity(line_mask(M[j])&signs))%4
                assert exponent==(2 if j==i else 0)
            single.append(dict(omit=i+1,k=k,minus=list(bits(signs))))
        print('  form',k,'syndrome',synd,'deletions',len(which))
        groups.append(dict(k=k,syndrome=synd,ids=which,labels=f,shifts=T))
    assert len(assigned)==len(M)
    assert test(M,m)[0]==m*m
    print('All',len(single),'deletion devices and',m*m,'ordered commutations verified.')
    # Test the next-line oracle on every one of these deletions by reinserting the omitted line.
    U=universe(n)
    for i in range(len(M)):
        A=M[:i]+M[i+1:]
        base,rows,_=rows_for(A,r);K,_=affine(rows,n)
        assert K==[assigned[i]]
        h,kind=query(A,base,M[i]);assert kind=='sign' and parity(K[0]&h)
    print('Every reunion is a one-row sign obstruction. Compatible triples in the ambient space',len(U))
    return dict(n=n,lines=M,groups=groups,devices=sorted(single,key=lambda x:x['omit']),dependencies=[ids(u) for u in dep])
if __name__=='__main__':
    assert __debug__
    data=[run(n) for n in (3,4)]
    Path('devices.json').write_text(json.dumps(data,separators=(',',':'))+'\n')
