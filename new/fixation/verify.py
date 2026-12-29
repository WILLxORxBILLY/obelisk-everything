"""Audit the supplement with the earlier shared-boundary replay. Fresh output only."""
import hashlib, json, os, re, shlex, subprocess, sys
from pathlib import Path

here=Path(__file__).resolve().parent
order=Path(sys.argv[6]).resolve()
ori=Path(sys.argv[8]).resolve()
turn=Path(sys.argv[7]).resolve()
acc=Path(sys.argv[3]).resolve()
dep=Path(sys.argv[4]).resolve()
prev=Path(sys.argv[5]).resolve()
replay=Path(sys.argv[1]).resolve()
work=Path(sys.argv[2]).resolve()
work.mkdir(parents=True, exist_ok=False)
ev=work/'evidence'
ev.mkdir()
binary=replay/'target/debug/obelisk-lang'
env=dict(os.environ, LEAN_PATH=os.pathsep.join([str(work),str(ori),str(turn),str(acc),str(dep),str(prev),str(replay/'olean')]))
def require(b,msg):
    if not b: raise RuntimeError(msg)
def sha(data):
    return hashlib.sha256(data).hexdigest()
logs=(ev/'commands.log').open('w')
print('Shared-boundary source commit a633699f71fa0ee615bd8b0d62ae6daad56552aa',file=logs)
print('cwd',work,'LEAN_PATH',env['LEAN_PATH'],file=logs)
print('Python',sys.version,'binary SHA-256',sha(binary.read_bytes()),file=logs)

def run(*cmd,codes=(0,),save=None,cwd=work,environment=env):
    args=list(map(str,cmd))
    r=subprocess.run(args,env=environment,cwd=cwd,capture_output=True,text=True)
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
    root=work
    f=root/(name+'.lean')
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
for folder,root in [('active-existence',prev),('formation',dep),('access',acc),('turn',turn),('orientation',ori),('order',order)]:
    for f in sorted((here.parent/folder).glob('*.lean')):
        require((root/f.name).read_bytes()==f.read_bytes(),f)
print('Earlier proof sources match.',flush=True)
# The active-existence native certificate and the order proof have the
# same module name Residual. Keep the native module on the dependency
# path, and use a distinct filename for the later proof in this build.
identity=here.parent/'identity'
require((prev/'Residual.lean').read_bytes()==(here.parent/'active-existence/evidence/Residual.lean').read_bytes(),'Residual')
prior={'LedgerOrder':(order/'Residual.lean').read_bytes(),
       'OwnIdentity':(identity/'evidence/OwnIdentity.lean').read_bytes()}
for name in ('Self','Criterion','Limit','Exchange','LinksSelf'):
    content=(identity/(name+'.lean')).read_bytes()
    if name=='Self':
        require(content.startswith(b'import Residual\n'),'Self import')
        content=content.replace(b'import Residual\n',b'import LedgerOrder\n',1)
    prior[name]=content
for name,data in prior.items():
    results['prior-'+name]=build(name,data)
    print('rebuilt',name,results['prior-'+name],flush=True)
for name in ['RetainOrUse','RequiredActor','Relative']:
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


modules=['Block','Moving','Words','Branches','Depth','Four','RelativePath']
for name in modules:
    results[name]=build(name,(here/(name+'.lean')).read_bytes())
    print(name,results[name],flush=True)
for key in ('native','flipped'):
    print(key,sum(x.get(key,0) for x in results.values()))
print('certificate reports',sum(x['checked']['printed'] for x in results.values() if 'checked' in x))
print('rebuilt prior reports',sum(results['prior-'+key]['printed'] for key in prior))
print('supplement reports',sum(results[key]['printed'] for key in modules))
(ev/'results.json').write_text(json.dumps(results,indent=2)+'\n')
print('PASS',flush=True)
