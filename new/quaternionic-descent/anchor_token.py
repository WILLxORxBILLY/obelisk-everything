"""Private retained token, delayed equality, and the costs of losing a common frame."""
from fractions import Fraction as F
from itertools import product
from collections import Counter
from sys import argv
from bank import axes, actors, here, B, V, q
from occurrence import rpc

assert __debug__

def make():
    # The four original plane positions before/after a challenge, in a
    # wholly unknown common grade shift or with a copied return.
    ids=['zero','a','b','ab']
    cases=list(product(range(4),repeat=3))
    stored=[ids[x^t] for x,y,t in cases]
    current=[ids[y^t] for x,y,t in cases]
    lines=['# Anonymous positions. No hidden trigger is part of a reading.',
           'case stored = ['+', '.join(stored)+']',
           'case current = ['+', '.join(current)+']',
           'read equal = '+str([int(x==y) for x,y,t in cases])]
    for z in ['a','b']:
        lines+= [f'read old{z} = compare({z}, stored)',
                 f'read new{z} = compare({z}, current)',
                 f'read xor{z} = other(old{z}, new{z})',
                 f'read copy{z} = other(new{z}, new{z})']
    lines += ['read mismatch = other(other(xora, xorb), change(xora, xorb))',
              'refute covers([newa, newb], equal)',
              'refute covers([copya, copyb, newa, newb], equal)',
              'refute covers([newa, newb, olda], equal)',
              'refute covers([newa, newb, oldb], equal)',
              'prove covers([xora, xorb], equal)',
              'prove covers(mismatch, equal)',
              'prove force(mismatch, 0, equal, 1)',
              'prove force(mismatch, 1, equal, 0)',
              'refute force(copya, 0, equal)']
    return (here/'native-plane.obl').read_text()+'\n'+'\n'.join(lines)+'\n'

def native(exe):
    src=here/'token.obl'
    assert src.read_text()==make()
    r=rpc(exe,src)
    assert len(r['judgments'])==38
    v=r['values']
    assert v['mismatch']==[int(x!=y) for x,y,t in product(range(4),repeat=3)]
    out=rpc(exe,here/'balanced.obl')['values']
    m=[out[f'm{a}'] for a in V]
    assert all(m[a][x]==B(a,x) for a in V for x in V)
    print('anonymous plane: all 32 words, 38 native judgments, 64 shifted pairs')
    return m

def fresh(m):
    from calibration import pairs,J,X,Z
    assert len(pairs)==4
    # Test the native calibration and all possible grade errors at the slot.
    for i,(u,v) in enumerate(pairs):
        assert all(m[u][g]==((Z[g]>>i)&1) and m[v][g]==((X[g]>>i)&1) for g in V)
    assert all(J[g][i][0]==i^X[g] for g in V for i in range(16))
    for n in [1,2,4,8,16]:
        for c in range(1,18):
            r=min(c,16//n)
            # r orthogonal blocks, same Bell rank n, coherent return on low bits.
            # Partial contraction with the marginal of the retained system.
            # diag[b] is the exact success on an independent basis vector b.
            # Off-diagonal matrix units vanish because the block and low
            # index are orthogonal records in the retained system.
            diag=[F(0)]*16
            for k in range(r):
                for i in range(n):
                    diag[n*k+i]+=F(1,r*n)*F(1,n)
            assert max(diag)==F(1,n*min(c*n,16))
            # Optimal leakage channel on the chosen blocks. Under the uniform
            # independent replacement the block test succeeds with prob 1/N.
            # Conditional on acceptance, that state is the genuine one.
            size=r*n*n
            for lam in [F(0),F(1,17),F(1,2),F(1)]:
                good=lam/F(r)+(1-lam)/F(r*size)
                bad=(1-lam)/F(r*size)
                t=r*good
                assert t==lam+(1-lam)/size
                assert r*(good+(size-1)*bad)==1
                assert good*r*size==t*size
                if size>1:
                    assert bad*r*size==(1-t)*size/(size-1)
            # Physical grade operation contracted through the whole verifier.
            got=[]
            for g in V:
                s=F(0)
                for k in range(r):
                    v=sum(int(J[g][j][0]==j)*J[g][j][1] for j in range(n*k,n*k+n))
                    s+=F(v*v,r*n*n)
                assert s==int(not X[g] and Z[g]%n==0)
                got.append(s)
            assert sum(got)==16//n
    print('85 private memory budgets, all native substitutions, 1..256 effective alternatives')

def echo(m):
    N,d=256,len(actors)
    assert d==120
    # old x and new y reduce to z=x xor y.
    f=[sum(1-2*m[a][z] for a in actors) for z in V]
    assert f[0]==120 and all(abs(c)==8 for c in f[1:])
    assert F(8*8,d*d)==F(1,225)
    # For each s, sum over the old address, conditional on total s.
    paths=[[a for a in actors if q(a^s)] for s in V]
    assert Counter(map(len,paths))=={120:1,56:255}
    for z in V:
        weights=[sum(1-2*m[a][z] for a in path)**2 for path in paths]
        fp=(F(weights[0],120)+F(sum(weights[1:]),56))/(d*d)
        assert fp==(F(47,3375) if z else 1)
        # Coherent double exposure of each side synthesizes a uniform 256-way test.
        assert sum((-1)**(m[path[0]][z]^m[s^path[0]][z])
                   for s,path in enumerate(paths))==N*int(z==0)
    assert F(N*N-d*d,(N-1)*d*d)==F(47,3375)
    print('256 shifts: active 1/225, two snapshots 47/3375, unaligned jointly 113/225, independent 1')

if __name__=='__main__':
    table=native(argv[1])
    fresh(table)
    echo(table)
