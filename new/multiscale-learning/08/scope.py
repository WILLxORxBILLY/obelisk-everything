"""Reject incomplete samples. One synchronized CSV per card, P0 to P0. See BUILD.md."""
import json,sys,hashlib
from pathlib import Path
import numpy as np
from closure import step
header='ms,fireA,fireB,testA,testB,mask,w,z,a,b,alarm,va,vb,ia,ib'
def ok(q,why):
    if not np.all(q):raise ValueError(why)
def inspect(d,k,dv,di):
    ok(d.ndim==2 and d.shape[1]==15 and len(d)>1000,'shape')
    ok(np.isfinite(d),'nonfinite')
    t=d[:,0];dt=np.diff(t)
    ok((dt>0)&(dt<=.01001),'sample gap')
    ok((d[:,1:11]==0)|(d[:,1:11]==1),'logic')
    ok(d[:,10]==0,'alarm')
    ok(abs(d[:,13:])+di<=55,'current excursion')
    ok(abs(d[:,11:13])+dv<=6.3,'transient')
    ok((0<dv<=.02 and 0<di<=1),'declare bounded uncertainty')
    def runs(v):
        ok(v[0]==v[-1]==0,'partial pulse')
        a,b=np.flatnonzero(np.diff(v)==1)+1,np.flatnonzero(np.diff(v)==-1)+1
        ok(len(a)==len(b)==4,'wave count')
        return list(zip(a,b))
    waves=[runs(d[:,j]) for j in range(1,5)]
    orientation=None
    pulses=0
    word=54
    intervals=[]
    end=t[0]-20
    for i in range(4):
        goal=step(word)
        value=word>>k&1
        target=goal>>k&1
        for ch in range(2):
            l,r=waves[ch][i]
            p,q=waves[2+ch][i]
            ok(t[l]-end>=21 and t[-1]-t[r]>=21,'missing guard')
            ok(t[p]-t[l]>.5 and t[r]-t[q]>.1 and t[q-1]-t[p]>=10,'test span')
            ok(10<t[r]-t[l]<120,'drive duration')
            before=(t>=t[l]-1)&(t<t[l])
            after=(t>=t[r]+20)&(t<=t[r]+21)
            def poles(region,expected):
                ok(np.any(region),'empty contact window')
                ok((d[region,6]==expected)&(d[region,7]==1-expected),'contact')
            poles(before,value)
            mask=value^target
            ok(d[l:r,5]==mask,'mask')
            ok(d[p:q,8+ch]==mask,'monitor')
            for j in range(2):
                v=d[p:q,11+j];a=d[p:q,13+j]
                if j==ch and mask:
                    ok((v-dv>=5)&(v+dv<=5.25),'plateau voltage')
                    # Require loaded current on the final five ms of each test.
                    z=a[t[p:q]>=t[q-1]-5]
                    ok((z-di>=32)&(z+di<=50),'plateau current')
                    intervals.append([i+1,'AB'[ch],round(float(v.min()),5),round(float(v.max()),5)])
                    pulses+=1
                else:
                    ok((abs(v)+dv<1.5)&(abs(a)+di<12),'idle plateau')
            new=int(d[np.flatnonzero(after)[0],6])
            poles(after,new)
            if mask:
                a_bit=new^ch
                if orientation is None:orientation=a_bit
                ok(orientation==a_bit,'nonrepeatable direction')
            else:ok(value==new,'unselected movement')
            value=new
            end=t[r]
        ok(value==target,'failed transition')
        word=goal
    ok(orientation is not None,'unexercised')
    return dict(cell=k+1,A_sets=orientation,selected=pulses,windows=intervals)

def fixture(k):
    t=np.arange(0,685,.01)
    d=np.zeros((len(t),15));d[:,0]=t
    w=54
    a=85>>k&1
    v=w>>k&1
    d[:,6]=v;d[:,7]=1-v
    for i in range(4):
        w=step(w)
        for j in range(2):
            start=10+80*(2*i+j)
            fire=(t>=start)&(t<start+24)
            d[fire,1+j]=1
            d[(t>=start+3)&(t<start+21),3+j]=1
            if v!=(w>>k&1):
                d[fire,5]=1;d[fire,8+j]=1
                d[fire,11+j]=5.16;d[fire,13+j]=41
                v=a^j;d[t>=start+4,6]=v;d[t>=start+4,7]=1-v
    return d
if __name__=='__main__':
    if sys.argv[1:]==['--test']:
        assert sum(inspect(fixture(k),k,.01,.5)['selected'] for k in range(7))==24
        for col in (0,5,6,8,10,11,13):
            d=fixture(0)
            idx=np.flatnonzero((d[:,3]==1)&(d[:,5]==1))[-1]
            if col==6:idx=0+np.flatnonzero(d[:,1]==1)[0]-5
            d[idx,col]=1-d[idx,col]
            try:inspect(d,0,.01,.5)
            except ValueError:continue
            raise AssertionError(col)
        print("Synthetic signal, dropout and contact tests passed")
    else:
        if len(sys.argv)!=10:sys.exit("python scope.py uncertainty_V uncertainty_mA K1.csv ... K7.csv")
        report=[]
        for k,file in enumerate(sys.argv[3:]):
            path=Path(file)
            with path.open() as f:ok(f.readline().strip()==header,'header')
            r=inspect(np.loadtxt(path,delimiter=',',skiprows=1),k,*map(float,sys.argv[1:3]))
            r['sha256']=hashlib.sha256(path.read_bytes()).hexdigest()
            report.append(r)
        ok(sum(r['selected'] for r in report)==24,'pulse count')
        print(json.dumps(dict(scope='sample screen only',records=report),indent=2))
