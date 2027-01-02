"""Port-level intake for one indexed lap. No generated records are marked as measured."""
import csv,json,hashlib,sys,math,itertools
from pathlib import Path
from factor import recover
header='arm,sector,port,local_deg,N_mm,R_mm,B_mm,D1,D2'.split(',')
def require(q,msg):
    if not q:raise ValueError(msg)
def inspect(rows,mm,deg):
    require(0<mm<=.30 and 0<deg<=.25,'state calibrated absolute uncertainties')
    require(len(rows)==24,'one complete indexed lap required')
    answers={};seen=set()
    for i,row in enumerate(rows):
        arm,j,k,angle,n,r,b,d1,d2=row
        j=int(j)
        require(arm in ['A','B'] and 1<=j<=4 and k in ['E','P','F'],'bad index')
        require((arm,j,k) not in seen,'duplicate')
        seen.add((arm,j,k))
        angle,n,r,b=map(float,[angle,n,r,b])
        require(all(map(math.isfinite,[angle,n,r,b])),'nonfinite value')
        require(abs(angle-{'E':21,'P':51,'F':82}[k])+deg<=.4,'off port')
        y=(j-1)//2;t=(j-1)%2
        x=int(arm=='B')
        N,R,B={'E':(0,0,0),'P':(x*y,1,0),'F':(x*y,t,1)}[k]
        for v,q in zip([n,r,b],[N,R,B]):
            require(abs(v-8*q)+mm<=1.5,'registration error')
        for u,v in itertools.combinations([0,n,r,b],2):
            require(abs(abs(u-v)-4)>2*mm,'ambiguous reading')
        require(d1==d2==str(N^R),'flag window disagreement')
        if k=='F':answers[arm,j]=(int(n>4),int(d1))
    obs=[answers[a,j] for a in 'AB' for j in range(1,5)]
    z=recover(tuple(obs))
    require(z==((0,1),(0,0,1,1),(0,1,0,1)),'loading mismatch')
    return dict(scope='port samples only, indexed independently of time',loading=z)
def test():
    rows=[]
    for arm,j,k in itertools.product('AB',range(1,5),'EPF'):
        n=int(arm=='B' and j>2 and k!='E');r=int(k=='P' or k=='F' and j%2==0)
        rows.append([arm,j,k,dict(E=21,P=51,F=82)[k],8*n,8*r,8*int(k=='F'),str(n^r),str(n^r)])
    inspect(rows,.25,.1)
    for i in range(24):
        for j in [3,4,5,6,7,8]:
            corrupt=[r.copy() for r in rows];corrupt[i][j]='5.5'
            try:inspect(corrupt,.25,.1)
            except ValueError:continue
            raise AssertionError((i,j))
    print('Synthetic lap and 144 deliberate corruptions passed')
if __name__=='__main__':
    if sys.argv[1:]==['--test']:test()
    elif len(sys.argv)==4:
        p=Path(sys.argv[1])
        with p.open() as f:
            rows=csv.reader(f)
            require(next(rows)==header,'header mismatch')
            print(json.dumps(dict(**inspect(list(rows),*map(float,sys.argv[2:])),sha256=hashlib.sha256(p.read_bytes()).hexdigest()),indent=2))
    else:raise SystemExit('python receipt.py lap.csv uncertainty_mm uncertainty_deg')
