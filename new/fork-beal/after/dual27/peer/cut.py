"""Independent binary elimination from the peer's raw 8192-row relation."""
from pathlib import Path
import struct,hashlib,sys,json
from functools import reduce
from operator import xor
from itertools import combinations
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/'price25'))
from price import Span,rank,pack,kernel,vv
raw=Path(__file__).with_name('raw.bin').read_bytes()
assert hashlib.sha256(raw).hexdigest()=='abdcfd707db656ed0541f6b6657d4fe07d382b0d7cb583be5511db1dbf6ff8d5'
Y=struct.unpack('<8192Q',raw)
G={}
for i,v in enumerate(Y):G.setdefault(v,[]).append(i)
diff={a^b for I in G.values()for a in I for b in I}
assert diff==set(range(8))
R=[Y[i::8]for i in range(8)]
idle,={r for r in R if R.count(r)>1}
k,=[k for k in range(55)if all(x>>k&1023==i for i,x in enumerate(idle))]
D=[[x^(i<<k)for i,x in enumerate(r)]for r in R]
I=[i for i in range(1024)if any(r[i]for r in D)]
V=[[pack((r[i]>>j)&1 for i in I)for j in range(64)]for r in D]
P=[(1<<len(I))-1]+[pack(i>>j&1 for i in I)for j in range(10)]
U=sum(V,[]);C=Span(P+U);old=Span(P+V[R.index(idle)])
assert [len(I),rank(U),rank(P),len(C),len(old)]==[231,53,11,58,57]
def envelope(X,C):
    seq=[len(X)]
    while True:
        prods=[x&y for x,y in combinations(X.cols,2)]
        # Span.reduce need not be linear; use a fixed echelon quotient map.
        piv={}
        def clear(w):
            for b in sorted(piv,reverse=True):
                if w>>b&1:w^=piv[b]
            return w
        for v in C.cols:
            w=clear(v);assert w
            piv[w.bit_length()-1]=w
        for h in kernel(list(map(clear,prods))):
            z=vv(prods,h)
            assert not C.reduce(z)[0]
            X.add(z)
        if seq[-1]==len(X):return seq,X
        seq.append(len(X))
if __name__=='__main__':
    print('active',len(I),'shift',k,'idle',R.index(idle),'rank(U,P,U+P,idle+P)',rank(U),rank(P),len(C),len(old))
    print('envelope',envelope(Span(P),C)[0])
    print('old envelope',envelope(Span(P),old)[0])
    # Audit the rank witness and failed continuation with the raw columns.
    keys=[67,76,115,124]
    def parity(v):
        return sum(v>>I.index(i)&1 for i in keys)%2
    assert not any(map(parity,old.cols))
    odd=[pack(map(parity,r)) for r in V]
    assert odd==[0]*5+[0x3c0f000000000000,0,0]
    f=(P[2]^P[9])&P[10]
    assert C.reduce(f)[0]==0 and Span(P).reduce(f)[0]!=0
    X=P+[f]
    S=Span([P[0]])
    degrees=[]
    for j in range(1,7):
        S=Span(a&b for a in S.cols for b in X)
        degrees.append([j,len(S),len(C)+len(S)-rank(S.cols+C.cols)])
    assert degrees==[[1,12,12],[2,57,12],[3,137,12],[4,202,29],[5,227,54],[6,231,58]]
    assert envelope(Span(P),C)[0]==[11,12]
    print('degree,rank,intersection',degrees)
    print('four keys',keys,'odd command masks',list(map(hex,odd)))
    out=dict(active=I,idle=R.index(idle),shift=k,dimensions=dict(P=rank(P),U=rank(U),old=len(old),C=len(C)),
             degree_rank_intersection=degrees,keys=keys,command_masks=list(map(hex,odd)),
             f=[(i>>1^i>>8)&(i>>9)&1 for i in I])
    doc=json.dumps(out,indent=2)+'\n'
    path=Path(__file__).with_name('cut.json')
    if '--write' in sys.argv:path.write_text(doc)
    assert path.read_text()==doc
    # Witness upper bound. Every new basis column is one actual product.
    bank=Span(P)
    ops=[]
    levels=[]
    while len(bank)<len(I):
        before=len(bank)
        for i in range(before):
            for j in range(1,11):
                if bank.add(bank.cols[i]&P[j]):ops.append((i,j))
        assert len(bank)>before
        levels.append(len(bank))
    assert levels==[53,132,201,227,231] and len(ops)==220
    replay=P.copy()
    for i,j in ops:replay.append(replay[i]&replay[j])
    assert all(vv(replay,bank.get(v))==v for v in U)
    print('monomial upper',len(ops),'ranks',levels,'checked columns',len(U))
