"""Screen 28 indexed poses. Records include whole turns and signed angular uncertainties."""
from pathlib import Path
from audit import ref
from machine import encode,decode
import hashlib,json,csv,sys,math
header=['stroke','crank_deg','drum_deg']+['wheel'+str(j) for j in range(24)]
def require(x,reason):
    if not x:raise ValueError(reason)
def poses(g):
    with open('pair-readback.csv') as f: pins=list(csv.reader(f))[1:]
    s=[(encode[v]>>i)&1 for v in g for i in range(8)]
    yield s[:]
    ports=ref(g)
    for j in range(3):
        target=8*((j+1)%3)
        for k in range(9):
            a=[x%2 for x in s[8*j:8*j+8]]
            q=[1-x for x in a]+a+[x%2 for x in s[target:target+8]]
            active=set()
            for r,ks,cs,t in pins:
                if str(k) in ks.split() and all(q[int(i)] for i in cs.split()):
                    active.add(target+int(t))
            for i in active:s[i]+=1
            yield s[:]
        require(ports[j]==[decode[sum((s[i+h]%2)<<h for h in range(8))] for i in (0,8,16)],'wiring')
def inspect(g,rows,u,phase_u):
    require(len(g)==3 and all(0<=x<256 for x in g),'seed')
    require(len(rows)==28,'28 poses')
    require(0<u<=.5 and 0<phase_u<=.03,'calibrated wheel and phase uncertainties')
    err=0;off=0
    for i,(values,w) in enumerate(zip(rows,poses(g))):
        require(len(values)==27 and int(values[0])==i,'bad index or columns')
        d,p,*angles=map(float,values[1:])
        require(all(math.isfinite(x) for x in [d,p,*angles]),'nonfinite')
        require(abs(d-360*i)+phase_u<=1,'drive off port')
        off=max(off,abs(p-d/27)+phase_u*28/27)
        require(off<=.012*360/27,'drum phase outside budget')
        err=max(err,max(abs(a-90*b) for a,b in zip(angles,w)))
        require(err+u<=2.9,'wheel orientation or travel')
    return dict(seed=g,worst_wheel_deg=round(err+u,6),worst_phase_deg=round(off,6),poses=28)
def test():
    for g,_,_ in json.load(open('audit.json'))['challenges']:
        rows=[[i,i*360,i*360/27,*[90*x for x in w]] for i,w in enumerate(poses(g))]
        inspect(g,rows,.25,.02)
        for j,v in [(0,0),(1,100),(2,50),(3,180),(6,90),(17,float('nan'))]:
            bad=[r[:] for r in rows]
            bad[19][j]+=v if j else 1
            try:inspect(g,bad,.25,.02)
            except ValueError:continue
            raise AssertionError
    print('Synthetic pair-only poses passed, mutations detected')
if __name__=='__main__':
    if sys.argv[1:]==['--test']:test()
    else:
        _,file,a,b,c,u,phase=sys.argv
        data=Path(file).read_bytes()
        it=csv.reader(data.decode().splitlines())
        require(next(it)==header,'header')
        print(json.dumps(dict(**inspect(list(map(int,(a,b,c))),list(it),float(u),float(phase)),
                              sha256=hashlib.sha256(data).hexdigest())))
