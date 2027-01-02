"""Quasistatic dry-hold interval following. Angles in degrees. No commanded wheel states."""
import json,itertools
from math import sqrt,hypot,cos,sin,radians,acos,asin,degrees
from pathlib import Path
import numpy as np
import shapely as sp
import ezdxf
A=100/sqrt(2)
def clearance():
    lip=2.75+.55*(63*cos(radians(3.4))-55)-2.6*hypot(1,.55)
    miss=lip-66.6*sin(radians(3.4))
    beta=lambda r:45-degrees(acos((5000+r*r)/(200*r)))
    lag=beta(55)+degrees(asin(.45/55))
    idle=sqrt(15000-200*A*cos(radians(42.1)))-66.6
    assert beta(63)<.4 and miss>.17 and lag+.58<2.9 and idle>.53
    return dict(approach_margin_mm=round(miss,5),idle_margin_mm=round(idle,5),
                throat_error_deg=round(lag,5),remaining_deg=round(2.9-lag,5))
def limits(angle,p,w):
    # Use the nearest sector in the actual advancing direction of the crank.
    cycles=np.floor((angle+180)/360)
    t=np.deg2rad(angle-360*cycles)
    x=100-A*np.cos(t);y=A*np.sin(t)
    r=np.hypot(x,y)
    active=r<=63
    base=90*cycles+45+np.rad2deg(np.arctan2(y,x))
    v=r[active]
    lo=np.zeros_like(v);hi=lo+.18
    m=.55
    for _ in range(38):
        q=(lo+hi)/2
        u=v*np.cos(q)-55
        # Offset of the strip, rounded corner and inclined flank by the pin radius.
        h=np.where(u<=0,w-p,np.where(u<=p*m/hypot(1,m),
            w-np.sqrt(np.maximum(0,p*p-u*u)),w+m*u-p*hypot(1,m)))
        ok=v*np.sin(q)<=h
        lo=np.where(ok,q,lo);hi=np.where(ok,hi,q)
    delta=np.full_like(r,np.inf)
    delta[active]=np.rad2deg(lo)
    return base-delta,base+delta
def follow(angle,start,p,w):
    low,high=limits(angle,p,w)
    z=start;out=[]
    for x,y in zip(low,high):
        z=min(max(z,x),y)
        out.append(z)
    return np.asarray(out)
def dxf():
    def get(name):
        d=ezdxf.readfile('mechanism/'+name+'.dxf')
        assert d.units==4
        return d.modelspace()
    geom=[]
    for e in get('Cross'):
        if e.dxftype()=='LINE':geom.append([e.dxf.start,e.dxf.end])
        elif e.dxftype()=='ARC':geom.append(list(e.flattening(.0002)))
        else:assert e.dxftype()=='CIRCLE' and abs(e.dxf.radius-4)<1e-7
    segments=[sp.LineString([(round(v.x,6),round(v.y,6)) for v in line]) for line in geom]
    faces=list(sp.get_parts(sp.polygonize(segments)))
    assert len(faces)==1 and sp.is_valid(faces[0])
    pins=[]
    for name in ['Driver','Carry']:
        pins.append([complex(*tuple(e.dxf.center)[:2]) for e in get(name)
                     if e.dxftype()=='CIRCLE' and abs(e.dxf.radius-2.5)<1e-6])
    assert len(pins[0])==3 and len(pins[1])==1
    return faces[0],pins
def collision(turn,l,h):
    face,(pins,carry)=dxf()
    rot=lambda a:np.exp(1j*np.deg2rad(a))
    traces=[(pin*rot(turn+60)-100)*rot(l) for pin in pins]+[(carry[0]*rot(-l)-100)*rot(-h)]
    mins=[]
    for path in traces:
        d=sp.distance(face,sp.points(path.real,path.imag))
        assert d.min()>2.4997,d.min()
        assert d.min()<2.501
        mins.append(round(float(d.min()),5))
    return dict(samples_per_pin=len(turn),min_center_to_solid_mm=mins)
def trial(n,offset,p,w,err,mode):
    t=np.linspace(-60,120*n-60,n*240+1)
    lo=offset%4;hi=offset//4
    # Each of three pins has the same contact path, offset by 120 degrees.
    u=(t+60)%120-60
    a=u+360*np.floor((t+60)/120)
    l=follow(a,err,p,w)+90*lo
    # Zero phase carries from 3 to 0. Advance the pin by one quarter for the fault.
    h=follow(l-315+90*(mode=='early'),err,p,w)+90*hi if mode!='absent' else t*0+90*hi+err
    q=np.rint(l[::240]/90).astype(int)%4
    b=np.rint(h[::240]/90).astype(int)%4
    values=q+4*b
    e=max(np.max(abs(v[::240]-90*np.rint(v[::240]/90))) for v in (l,h))
    assert e<=2.900001
    for i,j in zip(values,values[1:]):
        assert j==(i+1)%4+4*((i//4+(mode!='absent' and i%4==(2 if mode=='early' else 3)))%4)
    return t,l,h,values.tolist(),float(e)
def run():
    result=clearance()
    matrix=[]
    for p,w,err in itertools.product([2.4,2.6],[2.75,2.85],[-2.9,2.9]):
        for i in range(16):
            matrix.append(trial(48,i,p,w,err,'normal')[-1])
    result.update(corner_runs=len(matrix),corner_events=48*len(matrix))
    rec={}
    for mode in ('normal','early','absent'):
        t,l,h,v,e=trial(48,0,2.5,2.8,0,mode)
        result[mode]=dict(laps=v[::3],max_error_deg=round(e,6))
        rec[mode]=np.round(np.array([l,h]).T[::4],5).tolist()
        if mode=='normal':
            result['dxf']=collision(t,l,h)
            assert all((11*x)%16==k%16 for k,x in enumerate(v[::3]))
    Path('trace.json').write_text(json.dumps(rec,separators=(',',':'))+'\n')
    return result
if __name__=='__main__':print(json.dumps(run(),indent=1))
