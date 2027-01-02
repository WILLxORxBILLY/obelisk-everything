from bank import *
from pathlib import Path
from contextlib import chdir
import sys,json,os,subprocess,tempfile,hashlib
from tour import record
sys.path.insert(0,str(Path('../attachment').resolve()))
with chdir('../attachment'):
    from native import Native
def run(label,g,word):
    c=Native(g);v=list(c.orig);c.note('plant')
    n=0
    for q in word:
        i,j=map(int,q);n+=B(g[i],g[j]);g=step(g,i,j)
        v[j]=c.turn(v[i],v[j])
        assert c.v[v[j]]==g[j]
    c.readout(v,g)
    u=c.execute(label,v)
    print(label,len(word),'offers',n,'hits',u['gradeAlphabet'],'grades',u['peak'],'peak',u['negative'],'reversals',g)
    stats[label]=dict(**u,hits=n,final=g)
def deletion(z):
    # Omit one incidence row. A two-dimensional F18 system obeys every other row.
    # Each of 35 gauges is tested by restoring its own missing equation.
    s=['model Plane {',' port [a,b,c]',' compare = [[0,1,1],[1,0,1],[1,1,0]]','}','read one = [1]']
    checks=[];codes={}
    for i,f in enumerate(z['rivals']):
        name={a:'abc'[x] for a,x in zip(z['values'],f)}
        for j,(x,y,w) in enumerate(z['lines']):
            u,v,t=[name[a]for a in (x,y,w)]
            e=(u,v,t)
            if e not in codes:
                p='p'+str(len(codes))
                s.extend([f'{p}x = turn({u},{v})',f'{p}d = other({p}x,{t})'])
                # Pick a separating probe for nonzero d. Otherwise any probe suffices.
                r='abc'[-('abc'.index(u)+'abc'.index(v))%3]
                probe='a' if r==t else t
                s.extend([f'{p}z = compare([{p}d],[{probe}])',f'read {p} = [{p}z]'])
                codes[e]=p
            checks.append(('prove' if i==j else 'refute')+f' force(one,1,{codes[e]},1)')
    label='Planes'+z['bank']
    s+=[*checks]
    src='\n'.join(s)+'\n'
    record('controls/'+label+'.obl',src)
    with tempfile.TemporaryDirectory()as d:
        path=Path(d)/'control.obl'
        for reverse in (False,True):
            a=src if not reverse else src.replace('prove force','refute force')
            path.write_text(a)
            p=subprocess.run([os.environ['B'],'run',str(path)],capture_output=True)
            assert p.returncode==2*reverse,(p.returncode,p.stdout[:350],p.stderr[:150])
            obj=json.loads(p.stdout)['payload']
            assert obj['input']['source_sha256']==hashlib.sha256(a.encode()).hexdigest()
            r=obj['result']
            assert r['space']['rank']==2 and len(r['judgments'])==1225
            assert [j['index'] for j in r['judgments'] if not j['satisfied']]==([36*k for k in range(35)] if reverse else [])
    print(label,'35 different ternary assignments, 1225 verdicts, 35 diagonal reversals in one file')
    stats[label]=dict(verdicts=1225,negative=35,bytes=len(src),source=hashlib.sha256(src.encode()).hexdigest())
stats={}
for z in json.loads(Path('evidence/rigid.json').read_text()):
    name=z['bank']+('Active' if z['active'] else 'Mixed')
    for undo in [False,True]:
        run(name+('Undo' if undo else ''),tuple(z['initial']),z['word']+(z['word'][::-1] if undo else []))
    if z['active']:deletion(z)
prefix='07 01 10 31 63 46 26 52'.split()
for k,w in enumerate(['61 21 51 31 41 51 10 20 70 01 40 60 10','25 54 64 41 31 15 05 75 51 14 24 45']):
    run('Install'+str(k+2),U,prefix+w.split())
for ix,w in enumerate(['10 01','15 04','40 51']):
    run('Reverse'+str(ix),E,w.split()[::-1]+w.split())
run('NoPrefix',E,[])
run('Cancelled',E,['01','01'])
w=Path('positive.txt').read_text().split()
run('AllPositive',E,w)
for l in reversed(Path('silence.txt').read_text().splitlines()):
    k,i,j=l.split();w.insert(int(k),i+j)
run('WithSilence',E,w)
from relay import cases,installed
for name,seq in cases():
    if name.endswith(("Minimum","Loop","Palindrome")) or name in ("Exchange","Hidden"):
        run(name,installed(name),seq)
print(len(stats),'native programs',sum(i['verdicts']for i in stats.values()),'verdicts',sum(i['negative'] for i in stats.values()),'reversed')
record('evidence/native.json',json.dumps(stats,sort_keys=True,separators=(',',':'))+'\n')
