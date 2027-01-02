"""All competing link arms on a pinned T to O0 bus. No host choice inside the native comparison."""
from pathlib import Path
import sys,os,json,subprocess,hashlib,tempfile
sys.path.insert(0,str(Path(__file__).resolve().parent))
from switches import *
def source():
    net=Net();i=net.node();j=net.node();net.paths=[(i,(0,j,0))]
    net.wires({j:{0:[(0,None),(1,None)]}});net.start(i)
    roles=(0,2,4,5)
    arms=[(r,*a)for r in roles for a in net.rules[r]if a[2]in (None,*roles)]
    X=list(net.state.values());states=[]
    for step in range(15):
        states.append(X.copy())
        if step<14:
            (v,y),=net.scan();net.state[v]=X[v]=y
    used=sorted({x for _,u,v,w,g in arms for x in (u,v)})
    Y=[int(t,16)for t in json.loads(Path('switches.json').read_text())['physical']]
    d=bank()[-1]
    forms=[row(x,d)for x in Y]
    _,dec=span([mask(j for j,f in enumerate(forms)if f>>i&1)for i in range(2*d+3)])
    ports={'p'+str(i):Y[i]for i in used}
    to=lambda i:'p'+str(i)
    code=[];fires=[];wanted=[];outputs=[];refs=[]
    for n,(r,u,v,w,g)in enumerate(arms):
        code.append(f'a{n} = other({to(u)},{to(v)})')
        if w!=None:
            col=labels[X[w]][0]
            desired=unit(u)^mask(i for i,l in enumerate(labels)if l[0]==col)
            rem,ports[f'c{n}']=dec(desired);assert not rem
    for step,X in enumerate(states):
        for n,(r,u,v,w,g)in enumerate(arms):
            z='n'+str(len(fires));x=to(X[r]);a=f'a{n}'
            if w!=None:
                code.append(f'{z}p = other(turn({to(X[w])},{x}),{x})')
                code.append(f'{z}q = other(turn(c{n},{z}p),{z}p)')
            else:code.append(f'{z}q = other(turn({to(v)},{x}),{x})')
            code.append(f'{z}b = other(turn({a},{z}q),{z}q)')
            sel=z+'b'if g else f'other({a},{z}b)'
            code.append(f'{z}y = turn({sel},{x})')
            fires.append(f'compare({z}y,{x})')
            expected=int(step<14 and X[r]==u and states[step+1][r]==v)
            wanted.append(expected)
            outputs.append(f'compare({z}y,{to(v)})')
            refs.append(int((v if expected else X[r])!=v))
    assert sum(wanted)==14
    mat=[[par(row(x,d)&y)for y in ports.values()]for x in ports.values()]
    code.insert(0,'model Handoff { port ['+','.join(ports)+'] compare = '+str(mat)+' }')
    code+=['read fires = ['+','.join(fires)+']','read targets = ['+','.join(outputs)+']','read want = '+str(wanted),
        'read blind = '+str([0]*len(wanted)),'prove covers(fires,want)','refute covers(blind,want)']
    print('snapshot rows',len(states),'arms',len(arms),'tests',len(wanted),'ports',len(ports))
    return ('\n'.join(code)+'\n').encode(),wanted,refs
def run(code,wanted,refs,neg):
    if neg:code=code.replace(b'refute covers',b'prove covers')
    with tempfile.TemporaryDirectory()as t:
        f=Path(t)/'Handoff.obl';f.write_bytes(code)
        p=subprocess.run([os.environ['OBELISK'],'run',str(f)],capture_output=True)
        assert p.stdout,p.stderr[:700]
        data=json.loads(p.stdout)['payload']
        assert data['input']['source_sha256']==hashlib.sha256(code).hexdigest()
        r=data['result'];v=r['values']
        assert v['fires']==wanted and v['targets']==refs
        assert p.returncode==2*neg and r['all_satisfied']!=neg and sum(not a['satisfied']for a in r['judgments'])==neg
        print('Rust exit',p.returncode,'leaves',r['occurrences']['total_leaf_occurrences'],'productive',sum(v['fires']))
if __name__=='__main__':
    s,w,r=source()
    if '--write'in sys.argv:Path('Handoff.obl').write_bytes(s)
    assert s==Path('Handoff.obl').read_bytes()
    if '--run'in sys.argv:
        for neg in [False,True]:run(s,w,r,neg)
