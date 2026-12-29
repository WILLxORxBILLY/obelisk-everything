"""Audit the supplement with the earlier shared-boundary replay. Fresh output only."""
import hashlib, json, os, re, shlex, subprocess, sys
from pathlib import Path
import pairs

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
print('Star source commit a633699f71fa0ee615bd8b0d62ae6daad56552aa',file=logs)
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
require(pairs.build()==(here/'Pairs.obl').read_text(),'pairs generation')
for name in ['Crossings','Pairs']:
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

for name in ['Remote','Receiver']:
    results[name]=build(name,(here/(name+'.lean')).read_bytes())
    print(name,results[name],flush=True)

# Independent check. State zero is the common start, without loss of generality.
# A joint row names all 16 source states AND their 16 receiver states.
def B(s,v):
    return (s.bit_count()*v.bit_count()+(s&v).bit_count())%2
def turn(s,v):
    return v^(s if B(s,v) else 0)
def recover(rows):
    return all((k^B(6,i))==rows[0][1] for i,(_,k) in enumerate(rows))
orbits=[]
for s in range(0,16,2):
    for t in range(0,16,2):
        for d in range(16):
            seen={}
            rows=tuple((v,0) for v in range(16))
            while rows not in seen:
                require(not recover(rows),(s,t,d,len(seen)))
                seen[rows]=len(seen)
                rows=tuple((turn((s,t)[k],v), (d>>(2*k+B(1,v)))&1) for v,k in rows)
            orbits.append([s,t,d,seen[rows],len(seen)-seen[rows]])
(ev/'orbits.json').write_text(json.dumps(dict(columns=['first','second','take','preperiod','period'],orbits=orbits),separators=(',',':'))+'\n')
results['independent']=dict(peers=len(orbits),max_distinct_joint_rows=max(p+q for *_,p,q in orbits),successful=0)
(ev/'results.json').write_text(json.dumps(results,indent=2)+'\n')
print('PASS',results['independent'],flush=True)
