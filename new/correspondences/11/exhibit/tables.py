"""Build from the local 11 evidence. Run inside exhibit/."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from geometry import points
import sys,json,hashlib
D=Path(__file__).resolve().parent
sys.path.insert(0,str(D.parent))
from checks import *
from square import S,H,b,examples,mask
for line in Path('SHA256SUMS').read_text().splitlines():
    h,name=line.split('  ')
    assert hashlib.sha256(Path(name).read_bytes()).hexdigest()==h
chartsS=[a for a in permutations(S,4) if b(*a[:2])*b(*a[2:]) and span(a)[0]==4]
assert len(chartsS)==1080
Z=[x for x in range(256) if all(not b(x,y)for y in S)]
u,v=next((x,y) for x,y in product(Z,repeat=2)if b(x,y))
t,w=next((x,y)for x,y in product(Z,repeat=2)if b(x,y) and not any(b(i,j)for i,j in product((x,y),(u,v))))
queries=[(0,0),(0,t),(0,w),(t,0),(w,0),(u,v^u),(v,u)]
checks=[[b(a^x,c^y)^b(a,c) for a,c in queries] for x,y in product(Z,repeat=2)]
assert not any(checks[0]) and all(map(any,checks[1:]))
Y,A,F,d,P=carrier()
E=[(i,j)for i in range(527)for j in range(i)if par(F[i]&A[j])]
hits=[''.join(str(par(f&y)) for y in Y) for f in F]
repairs=[];lag=[]
for i,y in enumerate(Y):
    z=Y[(i+1)%512]
    a,j,k=repair(y,z,A,F,E)
    assert par(F[j]&A[k]) and par(F[a]&(A[j]^A[k]))
    repairs.append([a,j,k,par(F[a]&A[j])])
    lag.append([n for n,(l,r) in enumerate(E) if all(hits[e][q]=='1' for e in [l,r]for q in (i,(i+3)%512))])
assert len(set(sum(lag,[])))==432
def inds(x):return [i for i in range(x.bit_length()) if x>>i&1]
racksData=[]
for r in (6,8):
    for bank in racks(r):
        T=B[r]; hit=lambda x,y:par(lin(T,x)&y)
        edges=[(i,j) for i,j in combinations(range(r),2)if hit(bank[i],bank[j])]
        g=[a*hit(a,7)for a in bank]
        h=[a*hit(a,39)for a in g]
        p,q=reduce(xor,g),reduce(xor,h)
        racksData.append(dict(bank=bank,edges=edges,first=g,second=h,p=p,q=q,bit=hit(p,q),direct=sorted(scan(bank,T))))
def counts(a,b):
    L=[[(3,1,1),(2,0,1),(2,1,-1),(3,0,-1)],[(a,b,w)for w,tbl in [(1,[0,2,0,1]),(-1,[1,0,2,0])]for a,b in enumerate(tbl,1)]]
    W=[[0]*6 for _ in range(6)]
    for tr,x in zip(L,[a,b]):
        for i,j,v in tr:
            if v==2*x-1:W[5-i][5-j]+=1
    ret=[]
    for n in range(4):
        ret.append([int(4**n*v) for v in walk.record(W)])
        W=walk.step(W)
    assert ret[2][2]==3+a and ret[3][2]==21-3*b
    return ret
data=dict(points=points,H=H,S=S,square=examples(),all=sorted(chartsS,key=lambda a:(mask(*a),a)),Z=Z,queries=queries,checks=checks,
          trace=packet()[0],E=E,hits=hits,lag=lag,repairs=repairs,basis=list(map(inds,sector_basis())),keys=list(map(inds,P)),grids=list(charts().get(m) for m in range(16)),racks=racksData,counts=[counts(*a)for a in product([0,1],repeat=2)])
out=json.dumps(data,separators=(',',':'))+'\n'
if '--check' in sys.argv:assert (D/'tables.json').read_text()==out
else:(D/'tables.json').write_text(out)
print('Tables verified',hashlib.sha256(out.encode()).hexdigest(),'lag 3 starts',sum(map(bool,lag)),'remnants',[sum(not any(c[:j])for c in checks)for j in range(8)])
