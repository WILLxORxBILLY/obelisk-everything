import pathlib,sys
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent))
from compile_sign import *
def face(a,b,c,d):
    return [(1,b,c,d),(-1,M[a][b],c,d),(1,a,M[b][c],d),(-1,a,b,M[c][d]),(1,a,b,c)]
def row(z):
    w=Counter()
    for k,a,b,c in z:
        if a*b*c:w[idx[a,b,c]]+=k
    return {i:x for i,x in w.items() if x}
def minor(rows):
    W=[row(z) for z in rows]
    C=[set() for _ in entries]
    for j,r in enumerate(W):
        for i in r:C[i].add(j)
    for step in range(len(W)):
        best=None
        for i,S in enumerate(C):
            if not S:continue
            for j in S:
                if abs(W[j][i])!=1:continue
                key=((len(S)-1)*(len(W[j])-1),len(S),i,j)
                if best is None or key<best:best=key
            if best and best[1]==1:break
        if best is None:
            print('stuck',step,len(W)-step,[r for r in W if r][:1])
            return
        _,_,i,j=best
        r=W[j]
        for a in r:C[a].remove(j)
        for l in list(C[i]):
            w=W[l]
            k=w[i]*r[i]
            for a,b in r.items():
                w[a]=w.get(a,0)-k*b
                if not w[a]:
                    del w[a]
                    C[a].remove(l)
                else:C[a].add(l)
        W[j]={}
    print('unimodular minor',len(W))
    return True
def adversary(tests):
    # A seventh-root phase table invisible to the naive binary rank selection.
    basis={}
    rows=[face(*z) for z in tests]+cycles[:3]+[[(1,8,8,8)]]
    for z in rows:
        r={a:b%7 for a,b in row(z).items() if b%7}
        while r:
            i=max(r)
            k=r[i]
            if i not in basis:
                basis[i]={a:pow(k,-1,7)*b%7 for a,b in r.items()}
                break
            for a,b in basis[i].items():
                r[a]=(r.get(a,0)-k*b)%7
                if r[a]==0:del r[a]
    print('naive circle schedule rank mod 7',len(basis))
    def read(z,w):return sum(w.get(a,0)*b for a,b in row(z).items())%7
    for i in range(len(entries)):
        if i in basis:continue
        w={i:1}
        for j in sorted(basis):
            w[j]=-sum(w.get(a,0)*b for a,b in basis[j].items())%7
        if read(face(1,2,1,1),w):
            assert not any(read(z,w) for z in rows)
            print('false acceptance at free column',i,'replacement sees exponent',read(face(1,2,1,1),w),'mod 7')
            return ''.join(str(w.get(i,0)) for i in range(len(entries)))
    raise AssertionError
def cost(z):return sum(map(abs,row(z).values()))
if __name__=='__main__':
    basis={}
    tests=[]
    for z in sorted(product(N,repeat=4),key=lambda z:cost(face(*z))):
        if insert(pent(*z),basis):tests.append(z)
    assert len(tests)==3161
    print('minimum pentagon tap cost by mod 2 rank',sum(cost(face(*z)) for z in tests))
    witness=adversary(tests)
    if '--embed' in sys.argv:
        p=Path('atlas.html')
        p.write_text(p.read_text().replace('TERNARY_PLACE',witness))
    assert ("const roots7='"+witness+"'") in Path('atlas.html').read_text()
    assert tests[3075]==(1,1,2,5) and cost(face(*tests[3075]))==cost(face(1,2,1,1))==5
    tests[3075]=(1,2,1,1)
    rows=[face(*z) for z in tests]+cycles[:3]+[[(1,8,8,8)]]
    text=''.join(' '.join(map(str,z))+'\n' for z in tests)
    if '--write' in sys.argv:Path('circle.txt').write_text(text)
    assert Path('circle.txt').read_text()==text
    print('cost including final four',sum(map(cost,rows)))
    assert minor(rows)
