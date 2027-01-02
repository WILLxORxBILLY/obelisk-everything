"""Wheel uses twice-size coordinates for the inherited return bound. Exported dimensions in mm."""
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
def edges(name):
    doc=ezdxf.readfile('mechanism/'+name+'.dxf')
    assert doc.units==4
    for e in doc.modelspace():
        if e.dxftype()=='LINE':yield [e.dxf.start,e.dxf.end]
        elif e.dxftype()=='ARC':yield list(e.flattening(.0001))
        else:assert e.dxftype()=='CIRCLE'
def outline(name):
    segments=[sp.LineString([(round(v.x,6),round(v.y,6)) for v in line]) for line in edges(name)]
    return max(sp.get_parts(sp.polygonize(segments)),key=lambda p:p.area)
def support(name,angles,half,R):
    # Support over the width of a flat translating shoe including both strip boundaries.
    z=np.asarray(outline(name).exterior.coords)
    t=z[:,0]+1j*z[:,1]
    ans=[]
    for a in angles:
        u=t*np.exp(1j*np.deg2rad(a))
        x,y=u.real,u.imag
        mn=np.min(y[np.abs(x)<=half],initial=1e3)
        for h in (half,-half):
            idx=np.where((x[1:]>h)!=(x[:-1]>h))[0]
            if len(idx):
                s=(h-x[idx])/(x[idx+1]-x[idx])
                mn=min(mn,min(y[idx]+s*(y[idx+1]-y[idx])))
        ans.append(mn+R)
    return np.array(ans)
def run():
    ref=clearance()
    ref.update(approach_margin_mm=round(ref['approach_margin_mm']/2,4),
               idle_margin_mm=round(ref['idle_margin_mm']/2,4))
    angle=np.linspace(-180,180,1441)
    prog=support('Program',angle/54,2,360)
    read=support('Read',angle,1,21)
    assert np.min(prog[abs(angle)<=54])>7.499
    assert np.max(prog[abs(angle)>156])<.001
    assert np.max(read[abs(angle)<=10])<.001
    assert np.min(read[abs(abs(angle)-90)<=10])>7.499
    # Check direct moving pin at full travel, and axial exclusion in the other three cases.
    face=outline('Cross')
    doc=ezdxf.readfile('mechanism/Driver.dxf')
    pin,=[complex(*tuple(e.dxf.center)[:2]) for e in doc.modelspace()
          if e.dxftype()=='CIRCLE' and abs(e.dxf.radius-1.25)<1e-6]
    # DXF top-face coordinates are translated. Recover the axis from the square drive bore.
    corners=[complex(v.x,v.y) for e in doc.modelspace() if e.dxftype()=='LINE'
             and abs(e.dxf.start.distance(e.dxf.end)-6.1)<1e-5 for v in [e.dxf.start,e.dxf.end]]
    assert len(corners)==8
    pin-=sum(corners)/8
    assert abs(pin+50/sqrt(2))<1e-6
    def rot(a):return np.exp(1j*np.deg2rad(a))
    path=pin*rot(angle+180)-50
    errors=[];low=1e3
    for start in [-2.9,0,2.9]:
        theta=follow(angle,start,2.5,2.8)
        local=path*rot(theta)
        dist=sp.distance(face,sp.points(local.real,local.imag))
        low=min(low,float(dist.min()))
        assert 1.2498<dist.min()<1.251
        errors.append(round(90-float(theta[-1]),5))
    arcs=[]
    for a,b in itertools.product((0,1),repeat=2):
        start=(read[angle==90*a][0],read[angle==90*b][0])
        rod=np.minimum(prog,.35+min(start))
        stroke=np.maximum(0,rod-.8)
        overlap=stroke+10.5-13
        assert np.all((overlap[abs(path)<=33.3]>3)==bool(a*b))
        arcs.append(round(float(stroke.max()),3))
    corners=[]
    for p,w,start in itertools.product((2.4,2.6),(2.75,2.85),(-2.9,2.9)):
        v=follow(np.linspace(-180,360*64-180,360*64+1),start,p,w)
        residual=v[360::360]-90*np.arange(1,65)
        assert abs(residual).max()<2.318
        corners.append(round(float(abs(residual).max()),6))
    out=np.array([angle,prog,read,follow(angle,0,2.5,2.8)]).T[::4]
    Path('curves.json').write_text(json.dumps(out.round(5).tolist(),separators=(',',':'))+'\n')
    return dict(**ref,angular_samples=len(angle),min_distance_mm=round(low,6),terminal_lags_deg=errors,
                peak_lift_mm=arcs,corner_max_lags_deg=corners)
if __name__=='__main__':print(json.dumps(run(),indent=1))
