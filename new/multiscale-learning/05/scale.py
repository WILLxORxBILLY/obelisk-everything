"""Match six public terminals, seed support and operating time on both transistor graphs."""
import json,subprocess
from pathlib import Path
from tempfile import TemporaryDirectory
from collections import Counter
from closure import V,H,assignments,circuit,answers
import numpy as np
def graph(K):
    rules={(i,b):[] for i in K for b in range(2)}
    gates={}
    for n,(head,src) in enumerate(assignments(circuit(K))):
        name=f'a{n}'
        gates[name]=['c'+str(head[0])]+[f'b{i}x{b}' for i,b in src]
        rules[head].append(name)
    for (i,b),sources in rules.items():
        f=f'{i}x{b}'
        gates['b'+f]=['v'+f,*sources]
        gates['v'+f]=['b'+f,'c'+str(i)]
    return gates
def build(K,x):
    g=graph(K)
    word=answers(x,K)
    initial={'tank','rail'}
    for i in K:
        for b in range(2):
            hot=i in [1,2,4,8] and b==word[i]
            initial.add(('v' if hot else 'b')+f'{i}x{b}')
    lines=['Six visible comparisons - physical closure',
           '.options method=gear maxord=2 reltol=1e-5 abstol=1e-12 vntol=1e-7',
           'Ctank tank 0 4700u','Rseries tank rail 4.7','Crail rail 0 470n',
           '.model pull nmos(level=1 vto=1.1 kp=1.5m lambda=.012 gamma=0)']
    for n in sorted(initial):lines.append(f'.ic v({n})=3.35')
    for i in K:lines.extend([f'Rcl{i} c{i} 0 1k',f'Ccl{i} c{i} 0 110p'])
    m=0
    for name,ins in g.items():
        lines.extend([f'R{name} rail {name} 47k',f'C{name} {name} 0 110p'])
        if name.startswith('v'):lines.append(f'Rtap{name} {name} 0 2.2meg')
        for j in ins:
            lines.extend([f'M{m} {name} {j} 0 0 pull W=10u L=10u',f'Cx{m} {j} {name} .05p'])
            m+=1
    lines+=['.control','set noaskquit','set numdgt=13','set wr_singlescale','tran .25u 300u 0 1u uic',
            'wrdata wave.dat v(tank) v(rail) '+' '.join(f'v(v{i}x{b})' for i in K for b in [0,1]),
            'quit','.endc','.end']
    return '\n'.join(lines)+'\n'
def measure(K,x):
    src=build(K,x)
    with TemporaryDirectory() as d:
        Path(d,'test.cir').write_text(src)
        p=subprocess.run(['ngspice','-n','-b','test.cir'],cwd=d,capture_output=True,text=True)
        if p.returncode or not Path(d,'wave.dat').exists():raise RuntimeError((p.stdout+p.stderr)[-1000:])
        a=np.loadtxt(Path(d,'wave.dat'))
    assert a[-1,0]>=.00029999 and min(a[:,2])>=3
    w=answers(x,K)
    correct=[w[i]==j for i in K for j in [0,1]]
    good=np.all(np.where(correct,a[:,3:]>2.4,a[:,3:]<.45),axis=1)
    assert np.all(good[a[:,0]>=.000125])
    settle=a[1+np.where(~good)[0][-1],0]*1e6
    return [x,float(settle),float(2350*(3.35**2-a[-1,1]**2))]
def run(K,name):
    g=graph(K)
    Path(name+'.cir').write_text(build(K,13))
    results=[measure(K,x) for x in range(16)]
    return dict(name=name,m=sum(len(ins) for ins in g.values()),nodes=len(g),
                maxDegree=max(Counter(v for k,l in g.items() for j in l for v in [k,j]).values()),
                runs=results,means=np.mean(results,axis=0)[1:].tolist())
if __name__=='__main__':
    a,b=run(V,'Wide'),run((*V,H),'Hub')
    assert (a['m'],b['m'])==(516,186)
    print(json.dumps([a,b],indent=2))
