"""Read-only source pins, exact fixture checks and the signed transport series."""
from collections import Counter,defaultdict
from fractions import Fraction as F
from itertools import product
from pathlib import Path
from math import prod,lcm
import argparse,csv,hashlib,json,subprocess,io

if not __debug__: raise RuntimeError("Assertions required")
here=Path(__file__).resolve().parent
bank=here/'synced'
sources=[
 ('65d657a7bc8a9b8d0fe5a093a2ea88cd8d0d67e3','new/hidden-return/02/data/receipts.csv',
  'ebcb5df6828918e500264e270d00d52443c9f0636d25b2bb69fd19ff2b8a8e0f'),
 ('afdf646838a887b51d47c240601bdad01da5d24e','new/blueprint-memory/graph/records.json',
  '3a607e73163969396aa2d8f330dccc47d2f610534ebc839c084a3cc77c3b060e'),
 ('801e1d9b895eecebf33db5cee5fd781fbf7804db','new/open-exploration-20261228/beal/certificates.log',
  '48dc1aebc794e0125eb1170a8add2d798aac0f029f0c8186a05a69947cfe50e3')]
def pinned(check):
    def refs(name):
        return dict(line.split()[::-1] for line in (here/name).read_text().splitlines())
    first=refs("heads.txt")
    later=refs("rechecked.txt")
    for pin,path,h in sources:
        b=(bank/Path(path).name).read_bytes()
        assert hashlib.sha256(b).hexdigest()==h and pin in (here/'heads.txt').read_text()
        if check:assert b==subprocess.check_output(['git','show',pin+':'+path],cwd=here)
        branch,=[r for r in first if first[r]==pin]
        again=later[branch]
        if check:assert b==subprocess.check_output(['git','show',again+':'+path],cwd=here)
        print(pin,again,path,h)

def receipt():
    rows=list(csv.DictReader((bank/'receipts.csv').read_text().splitlines()))
    assert len(rows)==35
    assert {(F(row['p']),int(row['t'])) for row in rows}==set(product((F(0),F(1,294),F(1,4),F(1,2),F(1)),range(7)))
    for row in rows:
        p=F(row['p'])
        t=int(row['t'])
        byflags=defaultdict(F)
        bymove=defaultdict(F)
        total=defaultdict(F)
        # 0 misses, 1 agrees, 2 moves. Sum all category histories independently.
        for hist in product(range(3),repeat=t):
            l=hist.count(2)%2
            mass=prod((1-p,p/2,p/2)[h] for h in hist)
            obs=tuple(h!=0 for h in hist)
            total[obs]+=mass
            byflags[obs]+=(-1)**l*mass
            bymove[l]+=mass
        assert sum(bymove.values())==1
        assert sum(map(abs,byflags.values()))==F(row['all_flags'])==F(row['erased'])==abs(bymove[0]-bymove[1])
        w=abs(bymove[0]-bymove[1])
        U_flags=1-sum(byflags[r]**2/m for r,m in total.items() if m)
        U_erased=1-sum(byflags.values())**2
        assert U_flags==1-w and U_erased==1-w*w
        assert F(row['parity'])==1 and F(row['parity_one'])==bymove[1]
    print('Hidden-return: 35 category-history and defect checks passed')

def blueprint():
    d=json.loads((bank/'records.json').read_text())
    for t,r in enumerate(d['K22']['diagonal_condition']):
        assert r['mass']==[[t,4-t],[4-t,t]]
        assert r['yes']==r['no']==t and r['ratio']==('1/2' if t else None)
    for t,r in enumerate(d['K22']['zero_weight']):
        assert r['count']==[[t,2-t],[2-t,t]]
        assert r['mass']==[[0,0],[0,0]]
        assert r['force']==['Isnt','Both','Is'][t]
    z=d['K42']
    assert set(map(tuple,z['stop_one']))=={a for a in product(range(1,4),repeat=4) if sum(a)==8}
    a,b=z['collision']
    assert all(sum(row[i] for i in mask)==4 for row in (a,b) for mask in [(0,1),(2,3),(0,2),(1,3)])
    assert sum(a[i] for i in (0,3))==6 and sum(b[i] for i in (0,3))==2
    # For each support point check its complete stationary 2x2 circulation.
    for t in range(5):
        flow=[[F(x,8) for x in r] for r in d['K22']['diagonal_condition'][t]['mass']]
        assert all(sum(r)==F(1,2) for r in flow)
        assert all(sum(c)==F(1,2) for c in zip(*flow))
        clock=[sum(v*([2,1] if i==0 else [1,1])[j] for j,v in enumerate(r)) for i,r in enumerate(flow)]
        assert clock[0]/sum(clock)==F(4+t,8+t)
    print('Blueprint: 5 stationary flows, 3 Force cases, 19 K42 tables, separate-gate twins passed')

def beal():
    # Generate all 16 actors on W=span(1,2) and all reachable silent planes.
    R=(0,1,2,3)
    def turn(v,x):
        h=((v>>2)^(v<<2))&15
        return x^(v if (h&x).bit_count()%2 else 0)
    laws=[]
    states=Counter({R:1})
    for t in range(4):
        ct=Counter()
        nxt=Counter()
        for w,n in states.items():
            ct[len(set(w)&set(R)).bit_length()-1]+=n
            for v in range(16):
                assert all(turn(v,turn(v,x))==x for x in w)
                nxt[tuple(sorted(turn(v,x) for x in w))]+=n
        assert sum(ct.values())==16**t
        laws.append([F(ct[x],16**t) for x in range(3)])
        states=nxt
    T=(0,2,3)
    target=[F(3,7),F(3,7),F(1,7)]
    A=[[laws[t][j] for t in T]+[target[j]] for j in range(3)]
    for j in range(3):
        k=next(i for i in range(j,3) if A[i][j])
        A[j],A[k]=A[k],A[j]
        A[j]=[v/A[j][j] for v in A[j]]
        for i in range(3):
            if i!=j:A[i]=[u-A[i][j]*v for u,v in zip(A[i],A[j])]
    w=[a[-1] for a in A]
    assert all(x>0 for x in w) and sum(w)==1
    assert [sum(v*laws[t][j] for v,t in zip(w,T)) for j in range(3)]==target
    bits=lcm(*(x.denominator for x in w)).bit_length()
    assert (bank/'certificates.log').read_text().splitlines()[1]==f'2 max {max(T)} support {len(T)} denominator bits {bits}'
    mean=sum(t*x for t,x in zip(T,w))
    age=[sum(x for t,x in zip(T,w) if t>=k)/(1+mean) for k in range(4)]
    assert sum(age)==1
    arrivals=[t*x/mean for t,x in zip(T,w)]
    post=[sum(x*sum(laws[k][j] for k in range(1,t+1)) for t,x in zip(T,w))/mean for j in range(3)]
    assert sum(post)==1 and post!=target
    print('Beal m=2: counts',T,'weights',*w,'E T',mean)
    print('age incl delimiter',*age,'length seen at a turn',*arrivals,'post-turn J',*post,'terminal J',*target)

def transport():
    out=io.StringIO()
    save=csv.writer(out,lineterminator='\n')
    save.writerow(['p','t','erased','flags','parity','iid_partial','phase','slow0','slow1'])
    for p in [F(1,294),F(1,2),F(1)]:
        series=[]
        for h,k in [(F(1),F(1)),(F(1,2),F(1)),(F(1),F(1,2))]:
            a,b=p*h/2,p*k/4
            pi=[b/(a+b),a/(a+b)]
            P=[[1-a,a],[b,1-b]]
            assert pi[0]*a==pi[1]*b
            D=[1,-1]
            q=list(pi)
            samples=[]
            for t in range(31):
                x=(pi[0]-pi[1])**2+4*pi[0]*pi[1]*(1-a-b)**t
                assert sum(q)==x
                samples.append(x)
                q=[sum(q[i]*D[i]*D[j]*P[i][j] for i in range(2)) for j in range(2)]
            series.append(samples)
        for t in range(31):
            save.writerow([p,t,(1-p)**t,(1-p)**t,1,(1-2*p/3)**t,*[s[t] for s in series]])
        assert series[0][1]==1-2*p/3 and series[0][2]>(1-2*p/3)**2
        assert series[1][30]==(1-p/2)**30
    print('Signed transport: 279 phase propagations and two-step separations passed')
    return out.getvalue().encode()

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--git',action='store_true',help='verify bytes by reading exact git objects')
    ap.add_argument('--build',action='store_true',help='write derived transport.csv')
    a=ap.parse_args()
    pinned(a.git)
    receipt()
    blueprint()
    beal()
    path=bank/'transport.csv'
    b=transport()
    if a.build:path.write_bytes(b)
    assert path.read_bytes()==b
    print('transport.csv',hashlib.sha256(b).hexdigest())
    print('PASS')
