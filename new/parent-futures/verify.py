"""Audit the supplement with the earlier shared-boundary replay. Fresh output only."""
import hashlib, json, os, re, shlex, subprocess, sys
from pathlib import Path

here=Path(__file__).resolve().parent
parent=Path(sys.argv[17]).resolve()
deriv=Path(sys.argv[16]).resolve()
enacted=Path(sys.argv[15]).resolve()
wit=Path(sys.argv[14]).resolve()
enc=Path(sys.argv[13]).resolve()
ident=Path(sys.argv[12]).resolve()
vis=Path(sys.argv[11]).resolve()
access=Path(sys.argv[10]).resolve()
five=Path(sys.argv[9]).resolve()
fix=Path(sys.argv[6]).resolve()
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
env=dict(os.environ, LEAN_PATH=os.pathsep.join([str(work),str(parent),str(deriv),str(enacted),str(wit),str(enc),str(ident),str(vis),str(access),str(five),str(fix),str(ori),str(turn),str(acc),str(dep),str(prev),str(replay/'olean')]))
def require(b,msg):
    if not b: raise RuntimeError(msg)
def sha(data):
    return hashlib.sha256(data).hexdigest()
logs=(ev/'commands.log').open('w')
print('Publication base eaa84345cda53d71ba8e89f6c3f16c330749d528',file=logs)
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
for folder,root in [('active-existence',prev),('formation',dep),('access',acc),('turn',turn),('orientation',ori),('fixation',fix),('five',five),('accessibility',access),('visibility',vis),('self-identification',ident),('encounter',enc),('witness',wit),('enactment',enacted),('derivation',deriv),('parent-bit',parent)]:
    for f in sorted((here.parent/folder).glob('*.lean')):
        require((root/f.name).read_bytes()==f.read_bytes(),f)
print('Earlier proof sources match.',flush=True)
# Check all inputs to the isolated fixation build, including the import
# disambiguation, before loading the local proof modules.
prior=json.loads((here.parent/'fixation/evidence/results.json').read_bytes())
for rec in ('LedgerOrder','Self','Criterion','Limit','Exchange','LinksSelf','OwnIdentity'):
    entry=prior['prior-'+rec]
    require(sha((fix/(rec+'.lean')).read_bytes())==entry['sha256'],rec)
for rec in ('Block','Moving','Branches','Depth'):
    require(sha((fix/(rec+'.lean')).read_bytes())==prior[rec]['sha256'],rec)
# Validate all the extra prior inputs from the five-assumption study.
old=json.loads((here.parent/'five/evidence/results.json').read_bytes())
for rec,info in old.items():
    require(sha((five/(rec+'.lean')).read_bytes())==info.get('checked',info)['sha256'],rec)
old=json.loads((here.parent/'accessibility/evidence/results.json').read_bytes())
for rec,info in old.items():
    require(sha((access/(rec+'.lean')).read_bytes())==info.get('checked',info)['sha256'],rec)
old=json.loads((here.parent/'visibility/evidence/results.json').read_bytes())
for rec,info in old.items():
    require(sha((vis/(rec+'.lean')).read_bytes())==info.get('checked',info)['sha256'],rec)
old=json.loads((here.parent/'self-identification/evidence/results.json').read_bytes())
for rec,info in old.items():
    require(sha((ident/(rec+'.lean')).read_bytes())==info.get('checked',info)['sha256'],rec)
old=json.loads((here.parent/'encounter/evidence/results.json').read_bytes())
for rec,info in old.items():
    require(sha((enc/(rec+'.lean')).read_bytes())==info.get('checked',info)['sha256'],rec)
old=json.loads((here.parent/'witness/evidence/results.json').read_bytes())
for rec,info in old.items():
    require(sha((wit/(rec+'.lean')).read_bytes())==info.get('checked',info)['sha256'],rec)
old=json.loads((here.parent/'enactment/evidence/results.json').read_bytes())
for rec,info in old.items():
    require(sha((enacted/(rec+'.lean')).read_bytes())==info.get('checked',info)['sha256'],rec)
old=json.loads((here.parent/'derivation/evidence/results.json').read_bytes())
for rec,info in old.items():
    require(sha((deriv/(rec+'.lean')).read_bytes())==info.get('checked',info)['sha256'],rec)
old=json.loads((here.parent/'parent-bit/evidence/results.json').read_bytes())
for rec,info in old.items():
    require(sha((parent/(rec+'.lean')).read_bytes())==info.get('checked',info)['sha256'],rec)
for name in ['Paired','ThinView']:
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


modules=['PairFutures','Remembers','Narrow','NativePairs']
for name in modules:
    results[name]=build(name,(here/(name+'.lean')).read_bytes())
    print(name,results[name],flush=True)
for key in ('native','flipped'):
    print(key,sum(x.get(key,0) for x in results.values()))
print('certificate reports',sum(x['checked']['printed'] for x in results.values() if 'checked' in x))
print('supplement reports',sum(results[key]['printed'] for key in modules))
(ev/'results.json').write_text(json.dumps(results,indent=2)+'\n')
print('PASS',flush=True)
