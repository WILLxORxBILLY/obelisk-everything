"""Independent sensitivity screen. Timing from the AVR run, electrical values from the stated stress grid."""
import itertools,json,subprocess,tempfile
import numpy as np
from pathlib import Path
def deck(L,k,R,V,path,width):
    return f"""VII DC bench, low side sink, differential winding probes and 2R shunt
Vrail raw 0 {V}
Rfeed raw p {path/2}
Rwire a ret {path/2}
Rgate ctrl g 380
Rdown g src 100k
Cgate g src 3n
Cgd g ret 100p
Cds ret src 500p
Mgate ret g src src logic W=1m L=1m
.model logic NMOS(level=1 Vto=2 Kp=10 Rd=.01 Rs=.01)
Rshunt src 0 2
Rf src isense 1k
Cf isense 0 10n
Vkey ctrl 0 pulse(0 5 1m .5u .5u {width}u 1)
Rcoil p w {R}
L1 w a {L}
Ridle p u {R}
L2 b u {L}
Kcouple L1 L2 {k}
D1 a ca tv
D2 p ca tv
D3 b cb tv
D4 p cb tv
.model tv D(Bv=11.5 Ibv=1m Rs=1 Is=1n N=1.5 Cjo=1n)
Cidle b 0 500p
Rleak b 0 10Meg
.control
set wr_vecnames
set wr_singlescale
set noaskquit
tran 2u 32m
wrdata run.dat v(isense) v(ret) v(p,a) v(p,b) i(L1) i(L2)
quit
.endc
.end
"""
def main():
    width=json.loads(Path('exercise.json').read_text())['pulse_cycles'][0]
    rows=[]
    with tempfile.TemporaryDirectory() as tmp:
        p=Path(tmp)
        for solver,L,k,R,(V,path) in itertools.product(['trap','gear'],[.005,.05,.25],[.25,.95],[112.5,137.5],[(5.16,.9),(5.2,.55),(5.16,5)]):
            src=deck(L,k,R,V,path,width).replace(".control",".options method="+solver+" reltol=1e-5\n.control")
            if solver=="gear" and (L,k,R,path)==(.05,.95,112.5,.9):Path('Load.cir').write_text(src)
            (p/'model.cir').write_text(src)
            log=subprocess.run(['ngspice','-n','-b','model.cir'],cwd=p,capture_output=True,text=True,check=True)
            assert 'aborted' not in log.stderr.lower(),log.stderr
            t,s,d,a,b,i,o=np.loadtxt(p/'run.dat',skiprows=1).T
            assert t[-1]>=.03199
            m=(t>.0012)&(t<.0208)
            # Conservative time envelope for the 12 software samples, not ADC calibration.
            counts=np.floor(s[(t>.007)&(t<.016)]*1024/2.5)
            rows.append(dict(mH=1000*L,k=k,R=R,V=V,external_R=path,
               gear=solver=='gear',early=a[m].min(),coil_floor=a[(t>.006)&(t<.016)].min(),flyback=a.min(),max_drain=d.max(),idle_abs_mA=1000*abs(o).max(),
               min_code=counts.min(),max_code=counts.max(),sensor_pass=bool(counts.min()>=26 and counts.max()<=43)))
    assert all(r['coil_floor']>=5 for r in rows if r['external_R']<1)
    assert any(r['sensor_pass'] and r['coil_floor']<5 for r in rows)
    print(json.dumps([{k:round(float(v),5) if type(v)!=bool else v for k,v in r.items()} for r in rows],indent=2))
if __name__=='__main__':main()
