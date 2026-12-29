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
for entry in (here/'sources/inputs.sha256').read_text().splitlines():
    digest,path=entry.split('  ',1)
    source=here/'sources'/Path(path).name
    data=source.read_bytes()
    require(sha(data)==digest,path)
    results[source.stem]=build(source.stem,data)
    print(source.stem,results[source.stem],flush=True)
for f in sorted(old.glob('*.obl')):
    raw=run(binary,'run',f).stdout
    require(json.loads(raw)==json.loads((old/'evidence'/(f.stem+'.json')).read_bytes()),f)
    results[f.stem]=dict(rechecked=len(json.loads(raw)['payload']['result']['judgments']),sha256=sha(f.read_bytes()))
for name in ['Still','Hold','Triangle','Fork']:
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

for name in ['Continuations','Ports','Readings']:
    results[name]=build(name,(here/(name+'.lean')).read_bytes())
    print(name,results[name],flush=True)

# Regression test for partial transforms. Rejection is expected and separate
# from the positive and negative judgment tests above.
partial=(here/'Fork.obl').read_text().split('prove reuse',1)[0]+(
    'prove compile(paths,atQ,[compose(qc),compose(qd),compose(cq),compose(de),compose(ea)],8)\n')
bad=ev/'Partial.rejected.obl'
bad.write_text(partial)
res=run(binary,'run',bad,codes=(2,),save='Partial.rejected.log')
require('compile requires total enabled endogenous transforms' in res.stderr,'partial compile')

# Independent calculation directly from the endpoint names. No interpreter
# fallback on a missing case. Words with refused prefixes are outside the domain.
from itertools import product
states='AQ AC AD AE BQ BC BD BE BA'.split()
ops='QC QD CQ DE EA'.split()
def step(s,op):
    if s[1]!=op[0] or s[0]==op[1]:return None
    t=s[0]+op[1]
    require(t in states,'missing case '+t)
    return t
def observe(s,w):
    for op in w:
        s=step(s,op)
        if s is None: return None
    return int('Q' in s)
def pack(keys):
    ids={}
    return {k:ids.setdefault(v,len(ids)) for k,v in keys.items()}
groups=pack({s:observe(s,[]) for s in states})
path=[list(groups.values())]
while True:
    refined=pack({s:(groups[s],*(groups.get(step(s,op)) for op in ops)) for s in states})
    if groups==refined:break
    path.append(list(refined.values()))
    groups=refined
require(path[-1]==[0,1,2,3,4,5,6,7,3],path)
separators=[]
count=0
for n in range(9):
    for w in product(ops,repeat=n):
        count+=1
        if observe('AQ',w)!=observe('BQ',w):
            separators.append(w)
require(separators==[('QC','CQ')*k+('QD','DE','EA') for k in range(3)],separators)
# Ordered positive pairs, fresh derivation of the action table.
def B(a,b):return int(bool(a&1) and bool(b&2))^int(bool(a&2) and bool(b&1))
def T(a,b):return b^a if B(a,b) else b
def moves(x,y):
    return [(T(y,x),y),(x,T(x,y)),(T(x,y),x)]
def bits(s):return tuple(B(1,i) for i in s)
pairs=[(1,2),(3,1),(2,3),(2,1),(3,2),(1,3)]
require(set(pairs)=={p for p in product(range(4),repeat=2) if B(*p)},'pairs')
classes=json.loads((ev/'Hold.json').read_text())['payload']['result']['judgments'][0]['evidence']['class_of']
require(list(pack({s:bits(s) for s in pairs}).values())==classes,'crossing classes')
fixed={}
for s in pairs:
    u,v=bits(s)
    keep=[a for a,t in zip('LRC',moves(*s)) if bits(t)==(u,v)]
    require(keep==(['L'] if not v else ['R'] if not u else []),'hold')
    fixed[str(u)+str(v)]=keep
audit=dict(states=states,ops=ops,steps={s:{a:step(s,a) for a in ops} for s in states},
           refinement=path,words_through_eight=count,distinguishing=separators,identity_preserving=fixed)
(ev/'audit.json').write_text(json.dumps(audit,indent=2)+'\n')
results['independent']=dict(words=count,classes=len(set(groups.values())),identity_preserving=fixed)
(ev/'results.json').write_text(json.dumps(results,indent=2)+'\n')
print('PASS',results['independent'],flush=True)
