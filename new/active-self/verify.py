"""Audit the supplement with the earlier shared-boundary replay. Fresh output only."""
import hashlib, json, os, re, shlex, subprocess, sys
from pathlib import Path

here=Path(__file__).resolve().parent
old=here.parent/'shared-boundary'
replay=Path(sys.argv[1]).resolve()
work=Path(sys.argv[2]).resolve()
work.mkdir(parents=True, exist_ok=False)
ev=work/'evidence'
ev.mkdir()
binary=replay/'target/debug/obelisk-lang'
env=dict(os.environ, LEAN_PATH=os.pathsep.join([str(work),str(replay/'olean')]))
def require(b,msg):
    if not b: raise RuntimeError(msg)
def sha(data):
    return hashlib.sha256(data).hexdigest()
logs=(ev/'commands.log').open('w')
print('Shared-boundary source commit a633699f71fa0ee615bd8b0d62ae6daad56552aa',file=logs)
print('cwd',work,'LEAN_PATH',env['LEAN_PATH'],file=logs)
print('Python',sys.version,'binary SHA-256',sha(binary.read_bytes()),file=logs)

def run(*cmd,codes=(0,),save=None):
    args=list(map(str,cmd))
    r=subprocess.run(args,env=env,cwd=work,capture_output=True,text=True)
    print(shlex.join(args),'->',r.returncode,file=logs,flush=True)
    if save: (ev/save).write_text(r.stdout+r.stderr)
    require(r.returncode in codes,r.stdout[-1500:]+r.stderr[-1500:])
    return r

version=run('lean','--version').stdout.strip()
require('version 4.36.0,' in version,version)
print(version,file=logs)
flags=['-DwarningAsError=true','-DmaxRecDepth=100000','-DmaxHeartbeats=4000000']
def build(name,data):
    require(not re.search(rb'\b(sorry|admit|native_decide|axiom)\b',data),name)
    f=work/(name+'.lean')
    f.write_bytes(data)
    r=run('lean',*flags,'-o',name+'.olean',f.name,save=name+'.log')
    out=r.stdout+r.stderr
    count=data.count(b'#print axioms ')
    require(count>0 and count==out.count('depends on axioms:')+out.count('does not depend on any axioms'),name)
    require('sorryAx' not in out and 'declaration uses' not in out,name)
    for ax in re.findall(r'depends on axioms: \[([^\]]*)\]',out):
        require(set(ax.split(', '))<= {'propext','Quot.sound','Classical.choice'},ax)
    return dict(sha256=sha(data),printed=count)

results={}
for f in sorted(old.glob('*.obl')):
    raw=run(binary,'run',f).stdout
    require(json.loads(raw)==json.loads((old/'evidence'/(f.stem+'.json')).read_bytes()),f)
    results[f.stem]=dict(rechecked=len(json.loads(raw)['payload']['result']['judgments']),sha256=sha(f.read_bytes()))
for name in ['Own','Direction']:
    f=here/(name+'.obl')
    data=run(binary,'run',f).stdout
    (ev/(name+'.json')).write_text(data)
    payload=json.loads(data)['payload']
    require(payload['input']['source_sha256']==sha(f.read_bytes()),name)
    j=payload['result']['judgments']
    lines=f.read_text().splitlines(keepends=True)
    tests=[i for i,s in enumerate(lines) if s.startswith(('prove ','refute '))]
    require(len(j)==len(tests)>0 and all(x['satisfied'] for x in j),name)
    for k,i in enumerate(tests):
        changed=lines.copy()
        changed[i]=('refute ' if lines[i].startswith('prove ') else 'prove ')+lines[i].split(' ',1)[1]
        alt=work/f'{name}-{k}.obl'
        alt.write_text(''.join(changed))
        bad=json.loads(run(binary,'run',alt,codes=(2,)).stdout)['payload']['result']['judgments']
        require(len(j)==len(bad) and [x['index'] for x in bad if not x['satisfied']]==[k],(name,k))
    cert=ev/(name+'.raw.lean')
    r=run(binary,'certify',f,cert,codes=(0,2),save=name+'.certify.log')
    if r.returncode:
        require("unknown module prefix 'StandardComplexity'" in r.stderr,r.stderr)
    raw=cert.read_bytes()
    require(raw.count(b'StandardComplexity')==1 and b'import StandardComplexity\n' in raw,name)
    checked=raw.replace(b'import StandardComplexity\n',b'')
    require(checked.count(b'theorem j_')==len(j),name)
    (ev/(name+'.lean')).write_bytes(checked)
    results[name]=dict(source_sha256=sha(f.read_bytes()),native=len(j),flipped=len(tests),
                       raw_sha256=sha(raw),checked=build(name,checked))
    print(name,results[name],flush=True)

for name in ['Effect','Futures','SelfRead','Persistence']:
    results[name]=build(name,(here/(name+'.lean')).read_bytes())
    print(name,results[name],flush=True)

# Independent audit using two-bit masks 1 = a, 2 = b, 3 = p.
# T is computed directly on masks. No hardcoded transition tables.
from itertools import product
def B(x,y):
    return int(bool(x&1) and bool(y&2))^int(bool(x&2) and bool(y&1))
def T(a,x):
    return x^(a if B(a,x) else 0)
def u(pair): return B(1,pair[0])
def v(pair): return B(1,pair[1])
def move(pair,label):
    a,b=pair
    return {'L':(T(b,a),b),'R':(a,T(a,b)),'C':(T(a,b),a)}[label]
def effect(a,b):
    return tuple(T(a,T(b,z)) for z in range(4))
def covers(records,q):
    return all(x!=y or a==b for x,a in zip(records,q) for y,b in zip(records,q))
origins=[(1,2),(3,1),(2,3),(2,1),(3,2),(1,3)]
require(set(origins)=={p for p in product(range(4),repeat=2) if B(*p)},'origins')
for x,y in origins:
    require({p for p in origins if effect(*p)==effect(x,y)}=={(x,y),(x^y,x),(y,x^y)},'factors')
    require(all(B(*move((x,y),t)) for t in 'LRC'),'positive')
classes=json.loads((ev/'Own.json').read_text())['payload']['result']['judgments'][16]['evidence']['class_of']
q=[u(x) for x in origins]
rows=[(u(x),v(x)) for x in origins]
require(covers(classes,rows) and covers(rows,classes),'future classes')
peers={}
for f,g in product('RLC',repeat=2):
    def apply(x): return move(x,(f,g)[u(x)])
    current=tuple(origins)
    tape=[str(u(x)) for x in origins]
    later=['']*6
    visited={}
    post=tuple(apply(x) for x in current)
    while current not in visited:
        visited[current]=len(visited)
        current=tuple(apply(x) for x in current)
        for i,x in enumerate(current):
            tape[i]+=str(u(x))
            later[i]+=str(u(x))
    require(covers(later,q)==(f==g),f+g)
    require(covers(tape,classes)==(g!='R'),f+g)
    require(covers([(u(x),v(x)) for x in post],q)==(f==g),f+g)
    peers[f+g]=dict(first_repeat=visited[current],period=len(visited)-visited[current],
      tape_through_repeat=tape,prior_from_tail=covers(later,q),future_from_tape=covers(tape,classes),
      changes_public_bit=any(u(x)!=u(y) for x,y in zip(origins,post)))
(ev/'policies.json').write_text(json.dumps(dict(origins=origins,peers=peers),indent=2)+'\n')
results['independent']=dict(policies=len(peers),origins=len(origins),classes=classes)
(ev/'results.json').write_text(json.dumps(results,indent=2)+'\n')
print('PASS',results['independent'],flush=True)
