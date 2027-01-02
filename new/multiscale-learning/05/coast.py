"""Autonomous initial-value experiment. Every independent source is removed."""
from net import topology,components,words,flags
import numpy as np
import json, subprocess
from pathlib import Path
from tempfile import TemporaryDirectory
def coast_gates():
    g=topology()
    for j in '01':
        g['bq'+j]=['q'+j]
        g['t'+j]=['wait','bq'+j]
    return g
pins=['x0','x1','y0','y1','q0','q1','wait','cn','cd','cr']
tau=[1,1,1,1,15,15,4,.18,.18,55]
signals=flags+['b'+s for s in flags]+pins+['t0','t1','supply','tank']
def deck(x,y,t,case='nominal',bulk=4700):
    level,th,k,r,c,spread={'nominal':(3.35,1.1,1.5,47,110,1),
        'slow':(3.32,1.2,1.0,52,123,1.02),'quick':(3.38,1,2.1,42,100,.98)}[case]
    lines=['Obelisk V - initial charges only, zero independent or controlled sources',
           '.options method=gear maxord=2 reltol=1e-5 abstol=1e-12 vntol=1e-7',
           f'Ctank tank 0 {bulk}u ic={level}', 'Rseries tank supply 4.7',f'Crail supply 0 470n ic={level}']
    for name,delay in zip(pins,tau):
        hot=name in ['x'+str(x),'y'+str(y),'q'+str(t),'wait','cn','cd','cr']
        lines.extend([f'Cinit{name} {name} 0 1u ic={level*hot}',f'R{name} {name} 0 {delay*spread:g}k'])
    components(lines,coast_gates(),lambda a,b,c:c,th,k,r,c,.13)
    assert all(s[0] in 'MCR.' for s in lines[1:])
    lines+=['.control','set noaskquit','set numdgt=12','set wr_singlescale',
            'tran 20u 100m 0 40u uic','wrdata test.dat '+' '.join('v('+v+')' for v in signals),
            'quit','.endc','.end']
    return '\n'.join(lines)+'\n'
def simulate(*args,**kwargs):
    with TemporaryDirectory() as wd:
        Path(wd,'test.cir').write_text(deck(*args,**kwargs))
        p=subprocess.run(['ngspice','-n','-b','test.cir'],cwd=wd,capture_output=True,text=True)
        if p.returncode or not Path(wd,'test.dat').exists():raise RuntimeError((p.stdout+p.stderr)[-1200:])
        a=np.loadtxt(Path(wd,'test.dat'))
    assert a[-1,0]>.09999 and np.isfinite(a).all()
    return a
def check(x,y,t,case):
    a=simulate(x,y,t,case)
    ms=a[:,0]*1000
    v=a[:,1:]
    n=x*y
    answers=[]
    for l,h,code in [(.6,1.85,[n,None,None]),(7.4,26,[n,n^t,None]),(89,100,[n,n^t,t])]:
        w=v[(ms>=l)&(ms<=h)]
        assert len(w)>8 and min(w[:,-2])>3
        for i,b in enumerate(code):
            for j in range(2):
                s=2*i+j
                assert (min(w[:,s])>2.4 if j==b else max(w[:,s])<.45),(x,y,t,case,l,i,j)
                assert (max(w[:,s+6])<.45 if j==b else min(w[:,s+6])>2.4)
        answers.append([int(np.argmax(w[-1,2*i:2*i+2])) if b is not None else None for i,b in enumerate(code)])
    assert max(abs(v[ms>=1.8,12:16]).flat)<.75
    assert max(abs(v[ms>=26,16:19]).flat)<.75
    assert max(abs(v[ms>=26,22:24]).flat)<.45
    assert max(abs(v[ms>=89,12:24]).flat)<.75
    assert min(v[:,-2])>3 and max(v[:,-2])<3.5
    tank0={'nominal':3.35,'quick':3.38,'slow':3.32}[case]
    result=dict(inp=[x,y,t],case=case,answers=answers,railMin=min(v[:,-2]),
                tank_mJ=2.35*(tank0**2-v[-1,-1]**2))
    if case=='nominal':
        grid=np.geomspace(.05,100,321)
        cols=list(range(6))+[12+x,14+y,16+t,18,21,22+t,24]
        result['trace']=np.column_stack([grid]+[np.interp(grid,ms,v[:,i]) for i in cols]).round(6).tolist()
    return result
if __name__=='__main__':
    Path('Coast.cir').write_text(deck(1,1,0))
    runs=[check(*w,c) for c in ['nominal','quick','slow'] for w in words]
    spent=simulate(1,1,0,bulk=10)
    assert max(spent[-1,1:7])<2.4
    print(json.dumps(dict(runs=runs,smallTankEnd=spent[-1,-2]),separators=(',',':')))
