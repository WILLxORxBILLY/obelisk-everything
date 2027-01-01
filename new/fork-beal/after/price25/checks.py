"""Adversarial tests for the retraction, criterion, emitted circuits and native lift."""
from pathlib import Path
import sys,hashlib
sys.path.insert(0,str(Path(__file__).resolve().parent))
from price import *

def polar():
    odds=[t<<1 for t in range(32) if t.bit_count()%2]
    evens=[t<<1 for t in range(32) if not t.bit_count()%2]
    assert set(section(mix(B.cols,j))for j in range(8192))==set(evens)
    assert set(section(F[0]^mix(B.cols,j))for j in range(8192))==set(odds)
    checks=0
    for q in odds:
        for v in evens:
            def phase(w):return 4-w.bit_count()
            for ratio in ([1,3] if v else [1]):
                assert any((phase(q^z)-ratio*phase(q^z^v))%4==0 for z in evens)
                checks+=1
    print('polar checks',checks,'including both odd multiplier ratios for nonzero shifts')
    for i in range(1,6):
        assert any(not((e^section(F[0]))&~(1<<i))for e in evens)
    bad=F[0]^pack(F[0]>>z&1 if z in star else 0 for z in range(16))
    assert B.reduce(bad)[0] and F[0]==pull(F[0])
    print('retraction',pi,'aligned masks',align,'wrong retraction residual',B.reduce(bad)[0])
    gl=sym=0
    for a,b,e,d in product(range(1,16),repeat=4):
        S=[0,a,b,e,d,a^b^e^d]
        if len(set(S))!=6 or rank([a,b,e,d])<4:continue
        gl+=1
        sym+=any({z^t for z in star}==set(S) for t in star)
    assert (gl,sym)==(20160,720)
    print('ordered invertible labelings',gl,'differ by translation of star',sym)

def closure():
    P=[255,170,204,240];Q=[170&(204^240)]
    W=Span(P+Q)
    assert all(W.reduce(u&v)[0] or not Span(P).reduce(u&v)[0] for u,v in combinations(P,2))
    stats=Counter()
    _,X,ops=synth(P,W,Q,0,stats)
    assert len(ops)==1 and X.get(Q[0]) and stats['kernel scans']>0
    print('basis-only reversal',P,Q,'found operand masks',ops)
    classes={frozenset({0})};root=Span(P)
    rem=set(root.reduce(v)[0]for v in range(256))
    for j in range(4):
        classes|={Z|frozenset(z^v for z in Z)for Z in classes for v in rem}
    assert len(classes)==67
    for Z in classes:
        cap=Span(P+sorted(Z));Y=Span(P)
        while True:
            s=len(Y);rows=[vv(Y.cols,t)for t in range(1<<s)]
            for u,v in combinations(rows,2):
                if cap.reduce(u&v)[0]==0:Y.add(u&v)
            if len(Y)==s:break
        X,_=grow(P,[256],Span(cap.cols+[256]),stats)
        assert len(X)==len(Y) and all(not X.reduce(v)[0]for v in Y.cols)
    print('direct vs kernel closure',len(classes),'caps')

def check(path,force=False,native=None):
    C,R=scan(path);m=len(C)
    G,Y,stats=emit(path,force)
    cases=range(16**m) if m<=3 else [int.from_bytes(hashlib.shake_256(str(i).encode()).digest(m),'little')%(16**m) for i in range(256)]
    unit=(1<<len(cases))-1
    def col(i,h):return pack(h>>(x>>(4*i)&15)&1 for x in cases)
    wires=[unit]
    wires.extend(col(i,b)for i in range(m)for b in A)
    for a,b in G:wires.append(vv(wires,a)&vv(wires,b))
    local=[[col(i,h)for h in V.cols+[F[0]]]for i in range(m)]
    for j,(S,f,K,t) in enumerate(codes(C,R)):
        h=unit
        for i,a in zip(S,f):h&=local[i][a]
        for i in indices(t):h&=reduce(xor,(local[k][-1]for k in indices(K[i])))
        assert vv(wires,Y[j])==h,(C,j)
    assert len(Y)==j+1
    if m<=3:assert rank([vv(wires,a)for a in Y]+[unit])==len(Y)+1
    print('sites',m,'columns',C,'tested rows',len(cases),'outputs',len(Y),'products',len(G),stats)
    if not native:return
    assert C==[7,7] and len(G)==20 and len(Y)==27
    def vec(a):return array(a>>i&1 for i in range(len(cases)))
    def ln(t):return plus('w%d'%j for j in indices(t))
    src=['model Lift { case 256 }']
    for i,u in enumerate(wires[:9]):src.append('read w%d = '%i+vec(u))
    for i,(a,b) in enumerate(G,9):src.append('read w%d = change('%i+ln(a)+','+ln(b)+')')
    for i,h in enumerate(Y):src.append('read y%d = '%i+ln(h))
    src+=['read zero = other(w0,w0)','read truth = '+vec(col(0,F[0])^col(1,F[0])),
          'prove force(zero,0,other(truth,y0),0)','prove force(zero,0,y0,"free")',
          'prove force(zero,1,y0,"infeasible")','refute derive([w1,w2,w3,w4],y0)',
          'prove derive([w1,w2,w3,w4,w5,w6,w7,w8],y0)']
    vals,rec=run(native,'Lift','\n'.join(src)+'\n')
    for i,t in enumerate(Y):assert vals['y%d'%i]==[vv(wires,t)>>j&1 for j in range(len(cases))]
    assert rec['cost']['checker']==20
    save('lift.json',rec)
def main(exe):
    polar();closure()
    check(route([(0,1)]*2),True,exe)
    for n in [1,3]:check(route([(0,1)]*n),n==1)
    check(route([(0,1),(1,2)]),True)
    for n,l in [(2,1),(2,2),(3,2),(3,3),(4,3),(4,4),(8,3),(9,4)]:
        check(route([(0,1)]*n+[(1,2)]*l))
    for path in [route([(0,1),(1,2),(2,3)]),route([(0,1),(1,2),(2,3),(3,0)]),route([(0,1)]*2+[(1,2)]*2+[(2,3)]*3)]:
        check(path)
    for n in range(1,33):
        for l in range(1,n+1):
            C,R=scan(route([(0,1)]*n+[(1,2)]*l));g=list(diagonals(C,R))
            assert len(g)==n+(l+1)//2
            for i in range(len(C)):
                assert reduce(xor,(u for J,u in g if i in J))==pack(t>>i&1 for t in R)
    print('PASS 528 rank-two assignment checks, 5 reversed native judgments')
if __name__=='__main__':main(Path(sys.argv[1]).resolve())
