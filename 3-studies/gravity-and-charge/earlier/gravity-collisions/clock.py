"""Two readings of permutations. Exact, no energy argument enters the probe."""
import itertools
from pathlib import Path
import sys
import sympy as s

sys.path.insert(0,str(Path(__file__).resolve().parent/'upstream'))
import backend,emit

tensor=s.kronecker_product

def flag(word):
    flags=list(itertools.product((False,True),repeat=2))
    return s.Matrix(4,4,lambda i,j:int(flags[i]==backend.act(word,flags[j])))

def isolated_clock(U):
    """Eigenphase generator in units pi*hbar/tau from the endpoint permutation."""
    d=U.rows
    assert U.H==U and U**2==s.eye(d)
    modes=U.eigenvects()
    states,phase=[],[]
    for value,_,vectors in modes:
        assert value in (1,-1)
        states+=vectors
        phase+=[int(value==-1)]*len(vectors)
    V=s.Matrix.hstack(*states)
    H=V*s.diag(*phase)*V.inv()
    assert H.H==H
    # The alternative clock gives the same isolated endpoint.
    for k in [1,3]:
        end=V*s.diag(*(s.exp(-s.I*s.pi*k*p) for p in phase))*V.inv()
        assert end==U
    return H

def mark(U):
    """Half contrast between the two paths, using no energy data."""
    return (s.eye(U.rows)-U)/2

def propagation(ops,signs):
    d=ops[0].rows
    N=s.Matrix(emit.N)
    eye=s.eye(2*d)
    blocks=[tensor(N,mark(u)) for u in ops]
    basis=[s.Matrix([[a,p-s.I*q],[p+s.I*q,b]]) for a,b,p,q in emit.initial]
    ins=[tensor(h,s.eye(d)) for h in basis]
    outs=[s.zeros(2*d) for _ in basis]
    for word in signs:
        link=eye
        for x,T in zip(word,blocks):
            link=(eye+x*T)*link
        for j,A in enumerate(ins):
            outs[j]+=link*A*link.H
    data=[o/len(signs) for o in outs]
    gain=data[0][:d,:d]-s.eye(d)
    assert gain.H==gain
    for h,a,b in zip(basis,ins,data):
        assert b-a==tensor(s.diag(h[1,1],0),gain)
    return gain,data

def contract(Y,rho):
    d=rho.rows
    return s.Matrix(2,2,lambda i,j:(rho*Y[d*i:d*(i+1),d*j:d*(j+1)]).trace())

def experiment(name,ops):
    d=ops[0].rows
    n=len(ops)
    energies=list(map(isolated_clock,ops))
    H=sum(energies,s.zeros(d))
    alternate=H+2*energies[0]
    ref=list(itertools.product([-1,1],repeat=n))
    walsh=[[(-1)**bin(i&j).count('1') for j in range(1,n+1)] for i in range(8)]
    assert s.Matrix(walsh).T*s.Matrix(walsh)==8*s.eye(n)
    common=[[1]*n,[-1]*n]
    B,symbols=propagation(ops,ref)
    W,other=propagation(ops,walsh)
    D,_=propagation(ops,common)
    erased=s.zeros(d)
    assert W==B==H and symbols==other
    assert H!=alternate and H!=erased and D!=H
    assert ops[0]*ops[1]!=ops[1]*ops[0]
    print(name, 'dimension',d,'gates',n,'sign branches',len(ref),len(walsh))
    print('  rank(B-H), rank(W-H), rank(common-H), rank(B-H_alt), rank(erased-H):',
          *(x.rank() for x in [B-H,W-H,D-H,B-alternate,erased-H]))
    if d==4:
        print('  energy spectrum (pi*hbar/tau):',H.eigenvals())
    states={'mixed':s.eye(d)/d,'uniform':s.ones(d)/d}
    if d==16:
        v=s.Matrix([int(i%5==0) for i in range(16)])/2
        states['paired']=v*v.T
    for label,rho in states.items():
        assert rho.trace()==1
        L=contract((symbols[0]-symbols[1])/2,rho)
        record=L.det()
        meter=(rho*H).trace()
        assert record==meter
        print(' ',label,'energy, gain, common sign, alternate energy:',
              meter,record,(rho*D).trace(),(rho*alternate).trace())
    if d==16:
        print('  five-channel Walsh rank including constant:',
              s.ones(8,1).row_join(s.Matrix(walsh)).rank())

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Assertions must be enabled')
    X=flag((0,1,0))
    Z=flag((0,0,1))
    I=s.eye(4)
    experiment('flag',[X,Z])
    experiment('coupled flags',[tensor(X,I),tensor(Z,I),tensor(I,X),tensor(I,Z),tensor(X,Z)])
    print('All clock checks passed.')

