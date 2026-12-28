"""Check physical signed lifts for every deletion and for the intact upper bound."""
from audit import *
def pairing(x,y):
    return parity((((x&0x155)<<1)|((x&0x2aa)>>1))&y)
def phase(x,y):
    # X Y = i Z, Y Z = i X, Z X = i Y. Binary order I X Z Y.
    p=0
    while x or y:
        a,b=x%4,y%4
        if a*b and a!=b:p+=1 if (a,b) in [(1,3),(3,2),(2,1)] else -1
        x>>=2;y>>=2
    return p%4
def solveeq(rows,b):
    assert len(rows)==len(b)
    R,_=elim([2*a+v for a,v in zip(rows,b)])
    assert 0 not in R
    out=1
    for i,(a,_) in sorted(R.items()):
        if parity(out&a):out|=bit(i)
    return out>>1
def embed(n,K):
    # Extract symplectic planes, updating the coordinates of all original generators.
    basis=[bit(i) for i in range(n)]
    def B(x,y):return sum(parity(K[i]&y) for i in bits(x))%2
    images=[0]*n;rest=basis[:];j=0
    while rest:
        pair=next(((a,b) for a,b in combinations(rest,2) if B(a,b)),None)
        if not pair:break
        a,b=pair
        def strip(x):return x^(a*B(x,b))^(b*B(x,a))
        for i,x in enumerate(basis):images[i]|=B(x,b)*bit(2*j)+B(x,a)*bit(2*j+1)
        rest=[strip(x) for x in rest if x not in pair]
        basis=[strip(x) for x in basis];j+=1
    for i,x in enumerate(basis):
        c=solveeq([sum(bit(t) for t,v in enumerate(rest) if v&bit(b)) for b in range(n)],[(x>>b)&1 for b in range(n)])
        for t in bits(c):images[i]|=bit(2*(j+t))
    assert rank(images)==n
    for i,k in product(range(n),repeat=2):assert pairing(images[i],images[k])==(K[i]>>k&1)
    def apply(v):
        w=0
        for i in bits(v):w^=images[i]
        return w
    return apply
def validate(m,F,k,neg=None):
    assert len(F)==len(set(F))==64 and F[0]==0 and max(F)<4**k
    if neg is None:
        y=[phase(F[a],F[b]) for a,b,c in m]
        assert all(i%2==0 for i in y)
        neg=set(bits(solveeq([bit(a)|bit(b)|bit(c) for a,b,c in m],[i//2 for i in y])))
    assert 0 not in neg
    for a,b,c in m:
        assert F[a]^F[b]==F[c]
        assert (phase(F[a],F[b])+2*len({a,b,c}&neg))%4==0
    dual=[((x&0x155)<<1)|((x&0x2aa)>>1) for x in F]
    T=[solveeq(dual,[pairing(x,d) for x in range(64)]) for d in range(64)]
    assert len(set(T))==64 and max(T)<4**k
    assert all(pairing(F[x],T[d])==pairing(x,d) for x,d in product(range(64),repeat=2))
    return dict(qubits=k,pauli=F,minus=sorted(neg),shift=T)
def run():
    m,f,neg=read()
    # Complete the six rows of the permutation by two native degree bits.
    columns=[sum(bit(i) for i,x in enumerate(f) if x&bit(j)) for j in range(6)]
    added=[]
    for j in range(6):
        a=sum(bit(i) for i in range(64) if i&bit(j))
        if rank(columns+[a])>len(columns):columns.append(a);added.append(j)
    assert len(added)==2
    F=[u+sum(bit(6+2*i) for i,j in enumerate(added) if x&bit(j)) for x,u in enumerate(f)]
    out=[validate(m,F,5,neg)]
    print('Full menu: explicit 5-qubit lift with two extra X coordinates from bits',added)
    ds=json.loads(Path('deletions.json').read_text())
    assert len(ds)==len(m)
    for i,d in enumerate(ds):
        assert d['line']==i+1
        n=d['u'];K=matrix(d['form'],n)
        embedder=embed(n,K)
        F=[embedder(x) for x in d['labels']]
        k=n-rank(K)//2
        assert k<=4
        out.append(validate(m[:i]+m[i+1:],F,k))
    assert sum(e['qubits']==3 for e in out)==8
    print('Verified single deletions by explicit signed Pauli labels and all shifts:',sorted(Counter(e['qubits'] for e in out[1:]).items()))
    print('Deletions reaching three qubits:',[i for i,d in enumerate(out) if d['qubits']==3])
    path=Path('encodings.json')
    if not path.exists():path.write_text(json.dumps(out)+'\n')
    assert json.loads(path.read_text())==out
if __name__=='__main__':
    assert __debug__
    run()
