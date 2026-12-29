"""Audit the supplement with the earlier shared-boundary replay. Fresh output only."""
import hashlib, json, os, re, shlex, subprocess, sys
from pathlib import Path

here=Path(__file__).resolve().parent
old=here.parent/'orientation'
ori=Path(sys.argv[8]).resolve()
turn=Path(sys.argv[7]).resolve()
acc=Path(sys.argv[3]).resolve()
dep=Path(sys.argv[4]).resolve()
prev=Path(sys.argv[5]).resolve()
legacy=Path(sys.argv[6]).resolve()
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
def build(name,data,early=False):
    require(not re.search(rb'\b(sorry|admit|native_decide|axiom)\b',data),name)
    root=oldlean if early else work
    f=root/(name+'.lean')
    f.write_bytes(data)
    r=run(legacy if early else 'lean',*flags,'-o',name+'.olean',f.name,
          save=('legacy-' if early else '')+name+'.log',cwd=root,
          environment=dict(env,LEAN_PATH=str(root)) if early else env)
    out=r.stdout+r.stderr
    count=data.count(b'#print axioms ')
    require(count>0 and count==out.count('depends on axioms:')+out.count('does not depend on any axioms'),name)
    require('sorryAx' not in out and 'declaration uses' not in out,name)
    for ax in re.findall(r'depends on axioms: \[([^\]]*)\]',out):
        require(set(ax.split(', '))<= {'propext','Quot.sound','Classical.choice'},ax)
    return dict(sha256=sha(data),printed=count)

results={}
oldlean=work/'prior'
oldlean.mkdir()
legacy_version=run(legacy,'--version').stdout.strip()
require('version 4.15.0,' in legacy_version,legacy_version)
print(legacy_version,file=logs)
print('Legacy proofs cwd and LEAN_PATH',oldlean,file=logs)
for rec in json.loads((here/'sources/receipts.json').read_bytes()):
    data=(here/'sources'/rec['name']).read_bytes()
    require(rec['sha256']==sha(data),rec)
    blob=b'blob '+str(len(data)).encode()+bytes([0])+data
    require(hashlib.sha1(blob).hexdigest()==rec['blob'],rec)
    if rec['name'] in ['OrderIsTheSign.lean']:
        name=rec['name'][:-5]
        results['legacy-'+name]=build(name,data,True)
for folder,root in [('active-existence',prev),('formation',dep),('access',acc),('turn',turn),('orientation',ori)]:
    for f in sorted((here.parent/folder).glob('*.lean')):
        require((root/f.name).read_bytes()==f.read_bytes(),f)
print('Earlier proof sources match. Prior order proof passed.',flush=True)
for f in sorted(old.glob('*.obl')):
    raw=run(binary,'run',f).stdout
    require(json.loads(raw)==json.loads((old/'evidence'/(f.stem+'.json')).read_bytes()),f)
    results[f.stem]=dict(rechecked=len(json.loads(raw)['payload']['result']['judgments']),sha256=sha(f.read_bytes()))
from make_lifts import render
from make_collision import render as collision
for fn,raw in {**render(), 'Collision.obl':collision()}.items():
    require((here/fn).read_text()==raw,fn)
for name in ['Lift','ChainOrder','TriangleOrder','OrbitProbe','Collision']:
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


modules=['Residual','Determine','Growth','OneTurn','Complete','Pivot','Chronology','Precedence',
         'OrbitRead','OrbitMarks','OrbitFixed','OrbitBridge','LinksOrbit','LinksTriangle','LinksLifts','LinksCollision','Nine']
for name in modules:
    results[name]=build(name,(here/(name+'.lean')).read_bytes())
    print(name,results[name],flush=True)
for key in ('native','flipped','rechecked'):
    print(key,sum(x.get(key,0) for x in results.values()))
print('legacy reports',sum(v['printed'] for k,v in results.items() if k.startswith('legacy-')))
print('certificate reports',sum(x['checked']['printed'] for x in results.values() if 'checked' in x))
print('supplement reports',sum(results[key]['printed'] for key in modules))
(ev/'results.json').write_text(json.dumps(results,indent=2)+'\n')
print('PASS',flush=True)
