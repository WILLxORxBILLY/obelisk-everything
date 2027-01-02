"""Zero-seed port screen. Input angles in degrees, unwrapped. Never authenticates provenance."""
import csv,json,sys,math,hashlib
from pathlib import Path
header=['event','D_ccw','L_cw','H_ccw']
def require(ok,msg):
    if not ok:raise ValueError(msg)
def inspect(rows,mode,u):
    require(mode in ['normal','early','absent'],'configuration')
    require(math.isfinite(u) and 0<u<=.5,'uncertainty')
    require(len(rows)==49,'expected initial plus 48 ports')
    err=0;h=0
    for k,row in enumerate(rows):
        i,d,l,r=row
        require(int(i)==k,'event number')
        d,l,r=map(float,[d,l,r])
        require(all(map(math.isfinite,(d,l,r))),'nonfinite')
        require(abs(d-120*k)+u<=1,'off port')
        err=max(err,abs(l-90*k),abs(r-90*h))
        require(err+u<=2.9,'wrong transition or excessive error')
        h+=mode!='absent' and k%4==(2 if mode=='early' else 3)
    return dict(ports=49,mode=mode,worst_including_uncertainty=round(err+u,6))
def test():
    for mode,v in json.load(open('trace.json')).items():
        rows=[[k,120*k,*pair] for k,pair in enumerate(v[::60])]
        inspect(rows,mode,.2)
        def reject(data,label,unc):
            try:inspect(data,label,unc)
            except ValueError:return
            raise AssertionError
        for label in ['normal','early','absent']:
            if label!=mode:reject(rows,label,.2)
        reject(rows[:-1],mode,.2)
        reject(rows,mode,0)
        for i,x in enumerate([2,99,360,float('nan')]):
            r=[v.copy() for v in rows];r[12][i]=x
            reject(r,mode,.2)
    print('Port intake passed synthetic positive and rejection cases')
if __name__=='__main__':
    if sys.argv[1:]==['--test']:test()
    else:
        _,path,mode,u=sys.argv
        data=Path(path).read_bytes()
        it=csv.reader(data.decode().splitlines())
        require(next(it)==header,'header')
        print(json.dumps(dict(**inspect(list(it),mode,float(u)),sha256=hashlib.sha256(data).hexdigest())))
