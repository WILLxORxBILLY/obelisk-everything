"""Winding voltage observability, finite driver and two coupled coils. Simulations only."""
import itertools,json,subprocess,tempfile
import numpy as np
from pathlib import Path
def deck(L,k,R,V,path,width,clamp):
    src=f"""VIII cell, probe P and drains, shared shunt reference approximation
Vrail raw 0 {V}
Rfeed raw p .30
Vref v 0 2.5
Rtop p plus 30.5k
Rbot plus 0 10k
Raa a sa 10k
Rab v sa 5k
Rac sa 0 10k
Rba b sb 10k
Rbb v sb 5k
Rbc sb 0 10k
Vkey ctrl 0 pulse(0 5 1m .5u .5u {width}m 1)
Rgate ctrl ga 380
Rdown ga 0 100k
Rlow gb 0 380
Rwire a ret {path-.30}
Rback b oth .30
Cga ga 0 3n
Cgb gb 0 3n
Cma ga ret 100p
Cmb gb oth 100p
Cda ret 0 500p
Cdb oth 0 500p
Ma ret ga 0 0 logic W=1m L=1m
Mb oth gb 0 0 logic W=1m L=1m
.model logic NMOS(level=1 Vto=2 Kp=10 Rd=.01 Rs=.01)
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
.options reltol=1e-5
.control
set wr_vecnames
set wr_singlescale
set noaskquit
tran 3u {width+12}m
wrdata run.dat v(plus,sa) v(plus,sb) v(p,a) v(p,b) i(L1) i(L2) v(sa) v(sb)
quit
.endc
.end
"""
    if clamp=='TVS':return src
    chain=[]
    for a in 'ab':
        nodes=[a]+[a+str(i) for i in range(1,clamp)]+['p']
        for i,(f,t) in enumerate(zip(nodes,nodes[1:])):
            chain.append(f'D{a}{i} {f} {t} small')
    chain.append('.model small D(Bv=100 Ibv=1m Rs=.65 Is=2.52n N=1.75 Cjo=4p)')
    return src[:src.index('D1 a')].replace('380','4750')+'\n'.join(chain)+'\n'+src[src.index('.options'):]
def bounds():
    # Drain at equality. Include total input-referred comparator and bias error.
    values=[]
    for s in itertools.product([-1,1],repeat=8):
        a,b,c,d,e=[r*(1+.0005*f) for f,r in zip(s,[30.5,10,10,5,10])]
        p=5.15+.1*s[5]
        ref=2.5+.0025*s[6]
        trip=p-c*((b*p/(a+b)+s[7]*.007)*(1/c+1/d+1/e)-ref/d)
        values.append(trip)
    return [min(values),max(values)]
def main():
    t0,w0=[(s,w) for k,s,w in json.loads(Path('circuit.json').read_text())['cold']['windows'] if k=='FIREA'][0]
    t1,w1=next((s,w) for k,s,w in json.loads(Path('circuit.json').read_text())['cold']['windows'] if k=='TESTA')
    rows=[]
    low,high=bounds()
    assert low-.01>5 and high<5.15
    collision=[5.20*r/120 for r in (119,113)]
    assert collision[0]>high+.01>low-.01>collision[1]
    with tempfile.TemporaryDirectory() as tmp:
        p=Path(tmp)
        for clamp,solver,L,k,R,(V,path) in itertools.product(['TVS',4],['trap','gear'],[.005,.05,.25],[.25,.95],[112.5,137.5],[(5.18,.7),(5.22,.55),(5.18,7)]):
            src=deck(L,k,R,V,path,w0,clamp).replace('.options ','.options method='+solver+' ')
            if clamp==4 and solver=='gear' and (L,k,R,path)==(.05,.95,112.5,.7):Path('Load.cir').write_text(src)
            (p/'model.cir').write_text(src)
            log=subprocess.run(['ngspice','-n','-b','model.cir'],cwd=p,capture_output=True,text=True,check=True)
            assert 'aborted' not in log.stderr.lower(),log.stderr
            t,sa,sb,a,b,i,o,va,vb=np.loadtxt(p/'run.dat',skiprows=1).T
            assert t[-1]*1000>=w0+11.99
            m=(t*1000>1+t1-t0)&(t*1000<1+t1-t0+w1)
            rows.append(dict(string=clamp==4,mH=1000*L,k=k,R=R,V=V,path=path,gear=solver=='gear',
               coil_floor=a[m].min(),coil_max=a[m].max(),flyback=a.min(),idle_vmin=b.min(),idle_vmax=b.max(),
               max_CM=max(va.max(),vb.max()),idle_abs_mA=1000*abs(o).max(),on_margin_mV=sa[m].min()*1000,
               idle_margin_mV=-sb[m].max()*1000))
    assert all((r['coil_floor']>high and r['on_margin_mV']>7) if r['path']<1 else r['coil_max']<low for r in rows)
    assert max(r["idle_abs_mA"] for r in rows if r["string"])<12
    print(json.dumps(dict(trip_volts=bounds(),same_current_V=collision,
            runs=[{k:round(float(v),6) if type(v)!=bool else v for k,v in r.items()} for r in rows]),indent=1))
if __name__=='__main__':main()
