"""A transistor implementation of asynchronous even-parity completion.
No controlled sources, abstract switches, behavioral gates or detector calls.
"""
from itertools import product
from pathlib import Path
from tempfile import TemporaryDirectory
import numpy as np
import json, subprocess

bits=list(product(range(2),repeat=2))
words=list(product(range(2),repeat=3))
leads=[a+str(i) for a in 'xyt' for i in range(2)]+['cn','cd','cr']
flags=[a+str(i) for a in 'ndr' for i in range(2)]
traces=flags+['b'+f for f in flags]+leads+['supply']
period=1320
def topology(broken=False):
    gates={}
    rules={f:[] for f in flags}
    for name in leads[:6]:
        gates['b'+name]=[name]
    for dest,l,r in [('n','x','y'),('d','n','t'),('r','n','d'),('n','d','r'),('d','r','n')]:
        for i,j in bits:
            key=dest+l+r+str(i)+str(j)
            b=i*j if l=='x' else i^j
            gates[key]=['b'+l+str(i),'b'+r+str(j),'c'+dest]
            if not (broken and dest=='r' and i==j==1):
                rules[dest+str(b)].append(key)
    for f in flags:
        gates['b'+f]=[f,*rules[f]]
        gates[f]=['b'+f,'c'+f[0]]
    assert all(v in gates or v in leads for g in gates.values() for v in g)
    return gates

def pulses(name,idx,double):
    x,y,t=words[idx]
    if name[0] in 'xyt':
        if name[1]!=str(dict(x=x,y=y,t=t)[name[0]]):return []
        return {'x':[(120,290)],'y':[(150,270)],'t':[(390,520)]}[name[0]]
    # Global erase, delayed opening of return, then independent erasures.
    if name=='cn':return [(0,90),(730,810)]
    if name=='cd':return [(0,90)]+([(730,810)] if double else [])+[(910,990)]
    return [(0,610),(1090,1170)]

def components(lines,gates,choose,threshold,K,R,C,cross):
    m=0
    for k,(dest,inputs) in enumerate(gates.items()):
        lines.extend([f'Rload{k} supply {dest} {choose(42,52,R):.7f}k',
                      f'Cload{k} {dest} 0 {choose(100,123,C):.7f}p'])
        for inp in inputs:
            # Each channel has finite transconductance. Explicit reciprocal gate-drain feedthrough.
            lines.extend([f'.model q{m} nmos(level=1 vto={choose(.72,1.3,threshold):.7f} kp={choose(1,2.1,K):.7f}m lambda=.012 gamma=0)',
                f'M{m} {dest} {inp} 0 0 q{m} W=10u L=10u',
                f'Cx{m} {inp} {dest} {cross}p'])
            m+=1
    for j,name in enumerate(flags):
        lines.append(f'Rread{j} {name} 0 2.2meg')

def make(corner='typ',broken=False,double=False,count=8):
    # All times in microseconds, explicit slew, wire resistance and capacitance.
    V,threshold,K,R,C,Rs,rise,cross={
        'typ':(3.3,1,1.6,47,110,4.7,1,.12),
        'weak':(3.1,1.3,1,52,123,10,3,.15),
        'fast':(3.49,.72,2.1,42,100,6,.25,.1),
        'skew':(3.2,1.,1.6,47,110,8,2,.14),
    }[corner]
    lines=['Obelisk V - dual rail comparison memory, times in us',
           '.options method=gear maxord=2 reltol=1e-5 abstol=1e-12 vntol=1e-7',
           f'Vbat src 0 {V}',f'Rsrc src supply {Rs}','Csrc supply 0 470n']
    rng=np.random.default_rng(3201)
    def choose(lo,hi,typ):
        return rng.uniform(lo,hi) if corner=='skew' else typ
    for j,name in enumerate(leads):
        pts=[(0,0)]
        for i in range(count):
            for a,b in pulses(name,i,double):
                a+=i*period+10
                b+=i*period+10
                pts.extend([(a,0),(a+rise,V),(b,V),(b+rise,0)])
        lines.extend(['V'+name+' pin'+name+' 0 PWL('+' '.join(f'{t:g}u {x}' for t,x in pts)+')',
                      f'Rin{j} pin{name} {name} 2.2k',f'Cin{j} {name} 0 120p'])
    gates=topology(broken)
    components(lines,gates,choose,threshold,K,R,C,cross)
    lines+=['.control','set noaskquit','set numdgt=11','set wr_singlescale',
            f'tran 0.4u {count*period+10}u 0 .5u',
            'wrdata waves.dat '+' '.join('v('+v+')' for v in traces)+' i(Vbat) '+' '.join('i(V'+s+')' for s in leads),
            'quit','.endc','.end']
    return '\n'.join(lines)+'\n'

def simulate(**kw):
    with TemporaryDirectory() as wd:
        Path(wd,'test.cir').write_text(make(**kw))
        p=subprocess.run(['ngspice','-n','-b','test.cir'],cwd=wd,capture_output=True,text=True)
        if p.returncode or not Path(wd,'waves.dat').exists():raise RuntimeError((p.stdout+p.stderr)[-1000:])
        a=np.loadtxt(Path(wd,'waves.dat'))
    last=kw.get('count',8)*period+10
    assert a[-1,0]*1e6>=last-.01 and np.isfinite(a).all()
    return a

def audit(corner):
    a=simulate(corner=corner)
    u=a[:,0]*1e6-10
    v=a[:,1:1+len(traces)]
    assert min(v[:,-1])>=3 and max(v[:,-1])<=3.5
    valid=[]
    for idx,(x,y,t) in enumerate(words):
        n=x*y
        desired=[n,n^t,t]
        for l,h,code in [(75,88,[None]*3),(245,382,[n,None,None]),(485,600,[n,n^t,None]),
                         (690,728,desired),(800,808,[None,n^t,t]),(890,908,desired),
                         (980,988,[n,None,t]),(1070,1088,desired),
                         (1160,1168,[n,n^t,None]),(1250,1318,desired)]:
            w=v[(u>=idx*period+l)&(u<=idx*period+h)]
            assert len(w)>5
            if l>=690:assert np.max(w[:,12:18])<.45
            truth=[b==j for b in code for j in range(2)]
            for i,on in enumerate(truth):
                for j,s in [(i,on),(i+6,not on)]:
                    low,high=min(w[:,j]),max(w[:,j])
                    assert (low>2.4 if s else high<.45),(corner,idx,l,h,traces[j],s,low,high)
                    valid.append(low-2.4 if s else .45-high)
    bat=float(make(corner).splitlines()[2].split()[-1])
    eb=-bat*np.trapezoid(a[:,len(traces)+1],a[:,0])
    # Upper bound on absolute input source work from supply voltage and terminal current.
    ep=bat*np.trapezoid(abs(a[:,len(traces)+2:]).sum(axis=1),a[:,0])
    info=dict(corner=corner,margin=min(valid),rail=[float(min(v[:,-1])),float(max(v[:,-1]))],
              bat_uJ=eb*1e6,pin_bound_uJ=ep*1e6)
    if corner=='typ':
        grid=np.arange(0,period*8,2)
        samples=np.array([np.interp(grid,u,w) for w in v[:,:6].T]).T
        info['trace']=samples.reshape(8,-1,6).round(5).tolist()
    return info

if __name__=='__main__':
    Path('Return.cir').write_text(make())
    tests=[audit(c) for c in ('typ','weak','fast','skew')]
    # With both n and d erased, r alone cannot reconstruct them.
    missing=simulate(double=True,count=1)
    missing=missing[np.searchsorted(missing[:,0],.000905)]
    assert np.max(missing[1:5])<.45 and missing[5]>2.4
    # Delete just the (1,1) branch of the inverse. Input 110 needs exactly that branch.
    broken=simulate(broken=True,count=7)
    broken=broken[np.searchsorted(broken[:,0],(6*period+720)*1e-6)]
    assert np.max(broken[5:7])<.45 and min(broken[2],broken[4])>2.4
    print(json.dumps(dict(cases=tests,rows=words,missing=missing[1:7].tolist(),
            broken=broken[1:7].tolist()),separators=(',',':')))
