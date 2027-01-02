"""Sensitivity examples only. Dynamic winding parameters are hypothetical."""
import itertools,json,subprocess,tempfile
import numpy as np
from pathlib import Path
def deck(L,k,C,R,V):
    # Negative mutual orientation by reversing the second winding's dots.
    return f"""VI floating reservoir, low-side switch, pessimistic path and two parallel indicator loads
Cbank cap 0 {C} ic={V}
Rfeed cap j 0.20
Rbleed j ret 10000
Rgate ctrl g 270
Rdown g src 100k
Cgate g src 3n
Cgd g ret 100p
Cds ret src 500p
Mgate ret g src src logic W=1m L=1m
.model logic NMOS(level=1 Vto=2 Kp=10 Rd=.01 Rs=.01)
Vsense src sh 0
Rshunt sh 0 .22
Vkey ctrl 0 pulse(0 5 1m 50u 50u 20m 1)
Rroute j a 2
Rcoil a w {R}
L1 w ret {L} ic=0
Rother b u {R}
L2 ret u {L} ic=0
Kcouple L1 L2 {k}
D1 a ca tv
D2 ret ca tv
D3 b cb tv
D4 ret cb tv
.model tv D(Bv=11.5 Ibv=1m Rs=1 Is=1n N=1.5 Cjo=1n)
Rlamps a h 891
Dred h ret led
Dguard ret h guard
.model led D(Is=1e-17 N=2 Rs=15)
.model guard D(Is=1n N=1.8 Rs=2)
Cwire j ret 100p
.control
set wr_vecnames
set wr_singlescale
set noaskquit
tran 5u 35m uic
wrdata run.dat v(cap) v(j,ret) v(a,ret) v(b,ret) i(L1) i(L2) i(Vsense)
quit
.endc
.end
"""
def run():
    rows=[]
    with tempfile.TemporaryDirectory() as tmp:
        p=Path(tmp)
        for L,k,R,(C,V) in itertools.product([.005,.05,.25],[.25,.95],[112.5,137.5],[(.0376,5.19),(.0564,5.20),(.0022,5.19)]):
            src=deck(L,k,C,R,V)
            if (L,k,R,C)==(.05,.95,112.5,.0376):Path('Pulse.cir').write_text(src)
            (p/'test.cir').write_text(src)
            log=subprocess.run(['ngspice','-b','test.cir'],cwd=p,capture_output=True,text=True,check=True)
            assert 'aborted' not in log.stderr.lower(),log.stderr
            t,c,j,a,b,i,o,feed=np.loadtxt(p/'run.dat',skiprows=1).T
            assert t[-1]>=.03499
            plateau=(t>=.0012)&(t<.021)
            floor=a[plateau].min()
            assert (floor>=5)==(C>.01)
            rows.append(dict(mH=1000*L,k=k,R=R,mF=1000*C,V0=V,
             plateau_min_V=floor,peak_i_mA=1000*i.max(),plateau_feed_mA=1000*feed[plateau].max(),flyback_min_V=a.min(),
             idle_peak_abs_V=abs(b).max(),idle_peak_abs_mA=abs(o).max()*1000,
             delta_E_mJ=500*C*(V**2-c[-1]**2)))
    print(json.dumps([{k:round(float(v),5) for k,v in r.items()} for r in rows],indent=2))
if __name__=='__main__':run()
