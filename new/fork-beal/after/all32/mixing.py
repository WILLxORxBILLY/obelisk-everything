"""Derive the route coordinates and verify the shared product layer symbolically."""
import sys,json
from pathlib import Path
from itertools import combinations,product
from functools import reduce
from operator import xor
from math import prod
here=Path(__file__).resolve().parent
sys.path.insert(0,str(here.parent/'bank24'))
import four as lib

def bits(v):return [i for i in range(v.bit_length()) if v>>i&1]
def lin(U,x):return reduce(xor,(U[i] for i in bits(x)),0)
def rank(W):
    piv={}
    for x in W:
        while x:
            i=x.bit_length()
            if i not in piv:piv[i]=x;break
            x^=piv[i]
    return len(piv)
def pack(S):return sum(1<<i for i in S)
def mat(a,b):return pack(3*i+j for i in bits(a)for j in bits(b))
def dot(x,y):return (x&y).bit_count()%2
def calibrate():
    E=list(combinations(range(6),2))
    path=lib.route([e for e in E for _ in range(3)],3)
    m,ops,cuts=lib.parse(path)
    C=lib.columns(path)
    assert m==48 and sum(cuts)==7 and rank(C)==6
    H=[((v>>1)&31)|((v>>7)<<5)for v in C]
    assert all(v==((h&31)<<1|((h&31).bit_count()%2)|128) for v,h in zip(C,H))
    types=list(dict.fromkeys(H))
    assert H==[v for v in types for _ in range(3)]
    assert set(types)=={32+x for x in range(32)if x.bit_count()<=2}
    return path,ops,C,H,types,E+[(6,6)]
def census(types,k):
    A=[0]*7;N=A.copy()
    for d in range(7):
        for S in combinations(range(16),d):
            if rank(types[i]for i in S)==d:
                A[d]+=1;N[d]+=prod(k[i] for i in S)
    pure=[n*13**j for j,n in enumerate(N)]
    W=[n*2**(6-j) for j,n in enumerate(pure)]
    L=sum(W)-1-4*sum(k)
    return dict(types=A,sites=N,pure=pure,W=W,B=sum(W),L=L,
                prefix=sum(pure)-1-4*sum(k),tail=sum(W)-sum(pure)-6)
def build():
    path,ops,C,H,types,E=calibrate()
    w=json.loads(Path('fraction/witness.json').read_text())
    F,U,X=w['F'],w['labels'],w['points']
    T=[f^F[0]for f in F[1:]]+[F[0]]
    Y=[lin(T,v) for v in range(64)]
    assert len(set(Y))==64
    V=[Y.index(u) for u in U]
    rows=[]
    for i,h in enumerate(types):
        c=lin(T,h)
        r=next(v for v in w['rows'] if v['h']==c)
        diag=r['eleven']
        assert all(lin(V+[32],s)==h for s in diag)
        assert not any(x&y for x,y in combinations(diag,2))
        assert tuple(r['edge'])==E[i] or h==32
        rows.append(dict(edge=E[i],raw=C[3*i],h=h,c=c,pairs=r['factors'],diag=diag))
    gates=[]
    for j in range(10):
        L,R=[sorted(3*i+s for i,row in enumerate(rows)for s in bits(row['pairs'][j][side]))for side in range(2)]
        gates.append(dict(slot=X[j],u=U[j],v=V[j],left=L,right=R))
    tally=census(types,[3]*16)
    return dict(path=path,swaps=len(ops),T=T,rows=rows,gates=gates,bill=tally)

def audit(model):
    rows=model['rows'];G=model['gates']
    total=[[0]*48 for _ in range(48)]
    cross={}
    for g in G:
        for i,j in product(g['left'],g['right']):
            total[i][j]^=g['v']
            if i//3!=j//3:cross[i,j]=total[i][j]
    cross={k:v for k,v in cross.items()if v}
    for (i,j),v in cross.items():
        assert rows[i//3]['h']!=rows[j//3]['h']
        total[i][j]^=v
    assert all(total[i][j]==(rows[i//3]['h'] if i==j else 0) for i,j in product(range(48),repeat=2))
    vectors=[pack(9*i+k for i,row in enumerate(rows) for k in bits(mat(*row['pairs'][j])))for j in range(10)]
    assert rank(vectors)==10
    assert len(lib.F)==60 and len(lib.B)==13 and lib.c==4975
    assert all((lib.cell['signs'][z]^((z&1)&(z>>3)))==(lin(lib.B.cols,lib.c)>>z&1)for z in range(16))
    assert model['bill']['prefix']+10+model['bill']['tail']==model['bill']['L']+4
    return [[i,j,c]for (i,j),c in sorted(cross.items())]
def save(name,d):
    s=json.dumps(d,sort_keys=True,separators=(',',':'))+'\n'
    if '--write'in sys.argv:Path(name).write_text(s)
    assert Path(name).read_text()==s

if __name__=='__main__':
    d=build()
    d['cross']=audit(d)
    save('witness.json',d)
    print('bits',len(d['path']),'swaps',d['swaps'],'basis map',d['T'])
    print('slot / grid label / route label',[(g['slot'],g['u'],g['v']) for g in d['gates']])
    print('triples',len(d['rows']),'loop diagonal masks',d['rows'][-1]['diag'])
    print('PASS 2304 ordered coefficients, 16 cell corrections, nonzero cross terms',len(d['cross']))
    print(d['bill'])
    print('shared <=',d['bill']['L']+4,'diagonal =',d['bill']['L']+5)
