"""Screen 55 indexed poses. Records include whole turns and signed angular uncertainties."""
from pathlib import Path
from audit import track,read,ref
from machine import encode,decode
import hashlib,json,csv,sys,math
header=['stroke','crank_deg','drum_deg']+['wheel'+str(j) for j in range(24)]
def require(x,reason):
    if not x:raise ValueError(reason)
def poses(g):
    ps,hits=track(g,read())
    require(ps==ref(g),'wiring')
    s=[(encode[v]>>i)&1 for v in g for i in range(8)]
    yield s[:]
    for active in hits:
        for i in active:s[i]+=1
        yield s[:]
def inspect(g,rows,u,phase_u):
    require(len(g)==3 and all(0<=x<256 for x in g),'seed')
    require(len(rows)==55,'55 poses')
    require(0<u<=.5 and 0<phase_u<=.03,'calibrated wheel and phase uncertainties')
    err=0;off=0
    for i,(values,w) in enumerate(zip(rows,poses(g))):
        require(len(values)==27 and int(values[0])==i,'bad index or columns')
        d,p,*angles=map(float,values[1:])
        require(all(math.isfinite(x) for x in [d,p,*angles]),'nonfinite')
        require(abs(d-360*i)+phase_u<=1,'drive off port')
        off=max(off,abs(p-d/54)+phase_u*55/54)
        require(off<=.012*360/54,'drum phase outside budget')
        err=max(err,max(abs(a-90*b) for a,b in zip(angles,w)))
        require(err+u<=2.9,'wheel orientation or travel')
    return dict(seed=g,worst_wheel_deg=round(err+u,6),worst_phase_deg=round(off,6),poses=55)
def test():
    for g,_,_ in json.load(open('audit.json'))['challenges']:
        rows=[[i,i*360,i*360/54,*[90*x for x in w]] for i,w in enumerate(poses(g))]
        inspect(g,rows,.25,.02)
        for j,v in [(0,0),(1,100),(2,50),(3,180),(6,90),(17,float('nan'))]:
            bad=[r[:] for r in rows]
            bad[19][j]+=v if j else 1
            try:inspect(g,bad,.25,.02)
            except ValueError:continue
            raise AssertionError
    print('Synthetic poses passed, mutations detected')
if __name__=='__main__':
    if sys.argv[1:]==['--test']:test()
    else:
        _,file,a,b,c,u,phase=sys.argv
        data=Path(file).read_bytes()
        it=csv.reader(data.decode().splitlines())
        require(next(it)==header,'header')
        print(json.dumps(dict(**inspect(list(map(int,(a,b,c))),list(it),float(u),float(phase)),
                              sha256=hashlib.sha256(data).hexdigest())))
