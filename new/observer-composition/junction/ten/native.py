"""Build controlled native fixtures. Actual rank-six operands are separately supplied."""
from route import *
from tempfile import TemporaryDirectory
import subprocess,os,sys
def head(name,places):
    labels=list(places)
    m=[[hit(places[u],places[v]) for v in labels] for u in labels]
    return ['model '+name+' {',' port ['+','.join(labels)+']',' compare = '+json.dumps(m,separators=(',',':')),'}']
def readout(names,prefix,state):
    return ['case '+prefix+' = ['+','.join(state)+']']+['read b'+str(j)+' = compare('+a+','+prefix+')' for j,a in enumerate(names)]
def route(n,t,undo=False):
    word=json.loads(Path('route.json').read_text())['word']
    if not 0<=n<64:raise ValueError('six actor bits required')
    if undo:word.reverse()
    p={'k'+str(x):x for x in F}
    # Testbench alternatives are input fixtures. The program addresses the six
    # installed slots and one installed target only, after binding once below.
    p.update({'wire'+str(j)+'v'+str(b):1+b for j in range(6) for b in (0,1)})
    p.update({'raw8':8,'raw12':12})
    # Probe ports are inspection equipment outside the implementation.
    p.update({'e'+str(j):x for j,x in enumerate(E)})
    lines=head('Act',p)
    lines+=['i'+str(j)+' = wire'+str(j)+'v'+str((n>>j)&1) for j in range(6)]
    if t not in (8,12):raise ValueError('native fixture supplies physical targets 8 or 12')
    lines.append('target = raw'+str(t))
    x='target'
    for j,a in enumerate(word):
        y='v'+str(j)
        z='k'+str(a) if a>0 else 'i'+str(-a-1)
        lines.append(f'{y} = turn({z},{x})')
        x=y
    lines+=readout(['e'+str(i) for i in range(6)],'outcome',[x])
    return '\n'.join(lines)+'\n'
def run(src):
    with TemporaryDirectory(dir='.') as d:
        p=Path(d)/'Act.obl';p.write_text(src)
        v=subprocess.run([os.environ['B'],'run',str(p)],capture_output=True,text=True)
        if v.returncode:raise RuntimeError((v.returncode,v.stderr[:700],v.stdout[:700]))
        j=json.loads(v.stdout)['payload']['result']['values']
        return sum(j['b'+str(i)][0]<<(i^1) for i in range(6))
if __name__=='__main__':
    if len(sys.argv)>1:
        print(route(int(sys.argv[1]),int(sys.argv[2]),len(sys.argv)>3),end='')
    else:
        z=run(route(4,8))
        assert z==12
        q=run(route(4,z,True))
        assert q==8
        print('Physical T4. Live rails 001000 in low-first notation. Native 8 ->',z,'->',q)
