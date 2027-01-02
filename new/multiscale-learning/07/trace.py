"""Check one measured write scope CSV. No interpolation or inferred mechanical state."""
import numpy as np
import sys,json
header='time_s,j1_V,active_V,other_V,shunt_mA'
def check(a,dv,di,dt):
    def require(ok,label):
        if not ok:raise ValueError(label)
    require(0<dv<=.02 and 0<di<=1 and 0<dt<=.00001,'uncertainties')
    require(a.ndim==2 and a.shape[1]==5 and len(a)>1000 and np.isfinite(a).all(),'data')
    t,j,v,b,i=a.T
    require(np.diff(t).min()>0 and np.diff(t).max()<.000011,'sampling')
    hi=np.flatnonzero(v>=2.5)
    require(hi.size>0 and hi[-1]-hi[0]+1==hi.size,'pulse count')
    l,r=hi[0],hi[-1]
    width=t[r]-t[l]
    require(t[l]-t[0]>.001 and t[-1]-t[r]>.100,'pre/post samples')
    require(.019<width-2*dt and width+2*dt<.021,'duration')
    m=(t>=t[l]+.0002)&(t<=t[r]-.0002)
    require(5.16<=j[m].min()-dv and j[m].max()+dv<=5.20,'J1 envelope')
    require(5<=v[m].min()-dv and v[m].max()+dv<=5.25,'coil envelope')
    require(max(v.max(),j.max())+dv<=5.25,'positive overshoot')
    require(np.abs(b[m & (t>t[r]-.003)]).max()+dv<1,'other driven')
    require(np.abs(i).max()+di<=53,'shunt')
    require(max(np.abs(x).max() for x in (v,j,b))+dv<=18,'transient')
    off=(t<t[l]-.0002)|(t>t[r]+.010)
    require(max(np.abs(x[off]).max() for x in (v,b))+dv<=.1,'off voltage')
    return dict(samples=len(t),width_ms=1000*width,plateau_min_V=v[m].min()-dv,
                other_abs_peak_V=np.abs(b).max()+dv,shunt_abs_peak_mA=np.abs(i).max()+di,
                shunt_charge_uC=1000*np.trapezoid(i,t))
def test():
    t=np.arange(13000)*1e-5
    q=((t>.002)&(t<=.022)).astype(float)
    a=np.stack([t,q*0+5.18,q*5.08,0*q,q*47],axis=1)
    for col,row,val in [(2,1000,5.0),(2,600,0),(1,600,4.9),(3,201,19),(3,2050,.999),(4,400,53),(3,12200,.11),(0,3200,.2)]:
        b=a.copy()
        b[row,col]=val
        try:check(b,.01,.8,1e-6)
        except ValueError:continue
        raise AssertionError(col)
    check(a,.01,.8,1e-6)
    print('Software fixtures only. Nominal accepted and eight mutations rejected.')
if __name__=='__main__':
    if sys.argv[1:]==['test']:test()
    elif len(sys.argv)==5:
        with open(sys.argv[1]) as f:
            if f.readline().strip()!=header:raise ValueError(header)
            print(json.dumps(check(np.loadtxt(f,delimiter=','),*map(float,sys.argv[2:])),indent=2))
    else:raise SystemExit('trace.py file.csv abs_volts abs_mA abs_seconds')
