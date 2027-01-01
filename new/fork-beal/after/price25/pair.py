"""The two independent triples on the calibrated path, costed together."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'bank24'))
from four import *
path25=route([(0,1)]*3+[(1,2)]*3)
C,R=scan(path25)
assert C==[11]*3+[14]*3 and R==[7,63]
assert json.loads((base/'defect.json').read_text())['twoTriples']==[path25,[1656,1658,1659]]
def compiler():
    raw=[[4*i+j for j in range(4)]for i in range(6)]
    gs=[]
    def gate(l,r):
        assert l and r
        j=24+len(gs);assert max(l+r)<j
        gs.append([l,r]);return j
    local=[]
    for x in raw:
        u=x[:]
        for a,b in net:u.append(gate([u[j]for j in indices(a)],[u[j]for j in indices(b)]))
        local.append(u)
    cross={}
    for i in range(3):
        for j in range(3,6):
            for s,t in product(range(13),repeat=2):cross[i,j,s,t]=gate([local[i][s]],[local[j][t]])
    # Columns of the binary generator are 10 10 01 11 11, using A then B.
    slots=[[0,4],[1,5],[2,3],[2,4],[5]]
    D=[]
    for J in slots:
        w=[gate([raw[i][0]for i in J],[raw[i][3]for i in J])]
        if len(J)==2:w+=[cross[*J,0,3],cross[*J,3,0]]
        D.append(w)
    side=[]
    for G,M in [(range(3),[0,1,3,4]),(range(3,6),[2,3,4])]:
        q=sum([D[i]for i in M],[])+[local[i][j] for i in G for j in indices(c)]
        assert sorted(i for i,x in Counter(i for t in M for i in slots[t]).items() if x%2)==list(G)
        side.append([[]]+[[j]for i in G for j in local[i]]+[q])
    A,B0=side
    out=[]
    for i,j in product(range(41),repeat=2):
        if i==j==0:continue
        if i*j==0:w=A[i]or B0[j]
        elif max(i,j)==40:w=[gate(A[i],B0[j])]
        else:
            v,s=divmod(i-1,13);u,t=divmod(j-1,13)
            w=[cross[v,3+u,s,t]]
        out.append(w)
    assert len(gs)==1659 and len(out)==1680
    return gs,out,slots
gs,out,slots=compiler()
def reference(v):
    z=[v>>(4*i)&15 for i in range(3)]
    return [1]+[t>>x&1 for x in z for t in B.cols]+[sum(effective(x) for x in z)%2]
def calibration():
    b=Span();p=[]
    for x in range(4096):
        if b.add(pack(reference(x))):p.append(x)
    assert len(b)==41
    return p
def columns25(x):
    a,b=reference(x&4095),reference(x>>12)
    return [u&v for u in a for v in b][1:]
def name(i):return 'w'+str(i)
def native25(exe):
    p=calibration()
    X=[x+4096*y for x in p for y in p]
    length=len(X)
    lines=['model TwoTriples { case %d }'%length]
    for i in range(24):lines.append('read w%d = '%i+array(v>>i&1 for v in X))
    for i,(a,b) in enumerate(gs):lines+=['read w%d = change('%(24+i)+plus(map(name,a))+','+plus(map(name,b))+')']
    for j,y in enumerate(out):lines+=['read y%d = '%j+plus(map(name,y))]
    lines+=['read zero = other(w0,w0)','read target = '+array(reference(v&4095)[-1]&reference(v>>12)[-1]for v in X),
        'prove force(zero,0,other(target,y1679),0)','prove force(zero,0,y1679,"free")','prove force(zero,1,y1679,"infeasible")',
        'refute derive([y39],y1679)','refute covers(y1639,y1679)','prove derive([y39,y1639],y1679)']
    data,rec=run(exe,'TwoTriples','\n'.join(lines)+'\n')
    assert rec['cost']['checker']==len(gs)
    Y=[data['y%d'%i]for i in range(len(out))]
    for j,v in enumerate(X):assert [a[j]for a in Y]==columns25(v)
    assert rank([pack(row)for row in Y]+[(1<<length)-1])==length
    print('native rank with unit',length,'output bits',len(Y)*length,'all checked')
    save('certificate.json',dict(path=path25,C=C,R=R,pivots=p,native=rec,slots=slots,stages=[54,1521,5,79]))
def full():
    # 256 chunks indexed by the last two cells. Each bitset runs through 16^4 cells.
    length=1<<16
    unit=(1<<length)-1
    raw=[unit//(1+(1<< (1<<k)))<<(1<<k)for k in range(16)]
    def bitcol(i,h):
        t=1<<(4*i)
        return (unit//((1<<(t*16))-1))*sum((((1<<t)-1)<<(j*t))for j in indices(h))
    low=[[bitcol(i,h)for h in B.cols+[F[0]]] for i in range(4)]
    def side(T):return [unit]+sum([t[:-1]for t in T],[])+[reduce(xor,(t[-1]for t in T))]
    a=side(low[:3])
    seen=0
    for x in range(256):
        U=raw+[unit if x>>i&1 else 0 for i in range(8)]
        b=side([low[3]]+[[unit if h>>z&1 else 0 for h in B.cols+[F[0]]]for z in [x&15,x>>4]])
        def linear(idx):
            if len(idx)==1:return U[idx[0]]
            return reduce(xor,(U[i]for i in idx))
        for l,r in gs:U.append(linear(l)&linear(r))
        for k,w in enumerate(out,1):
            i,j=divmod(k,41)
            assert linear(w)==a[i]&b[j],(x,i,j)
        seen+=length
    print('independent bit-parallel replay',seen,'cases',seen*len(out),'output bits')
    p=calibration()
    for i in range(5):
        for x,y in product(p,repeat=2):
            z=x+4096*y;U=[z>>j&1 for j in range(24)]
            def f(L):return sum(U[j]for j in L)&1
            for k,(l,r) in enumerate(gs):U.append(0 if k==1575+i else f(l)&f(r))
            bad=next((j for j,v in enumerate(columns25(z)) if v!=f(out[j])),None)
            if bad is not None:
                print('deletion control',i,'cells',[(z>>(4*j))&15 for j in range(6)],'output',bad);break
        else:raise AssertionError(i)
if __name__=='__main__':
    print('switch path',path25,'columns',C,'basis',R,'products',len(gs))
    if sys.argv[1]=='full':full()
    elif sys.argv[1]=='native':native25(Path(sys.argv[2]).resolve())
    else:raise SystemExit('full or native CLI')
