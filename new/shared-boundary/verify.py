"""Replay the proofs and native .obl controls in a fresh directory. No checkout edits."""
import hashlib, json, os, re, shlex, subprocess, sys
from pathlib import Path

here = Path(__file__).resolve().parent
base = '5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d'
found = Path('1-obl-language/20261222-repo-obelisk-obl-foundations')
fund = found / 'fundamental-9d56c052'
stub = Path('obl-20261223/obl/obelisk-core-stand-in')
work = Path(sys.argv[1]).resolve()
work.mkdir(parents=True, exist_ok=False)
src, obj, evidence = work/'source', work/'olean', work/'evidence'
for d in [src, obj, evidence]:
    d.mkdir()
env = dict(os.environ, LEAN_PATH=str(obj), CARGO_TARGET_DIR=str(work/'target'))
log = (evidence/'commands.log').open('w')
sha = lambda b: hashlib.sha256(b).hexdigest()

def require(ok, msg):
    if not ok:
        raise RuntimeError(msg)

def run(*cmd, cwd=src, codes=(0,), name=None):
    args = list(map(str,cmd))
    r = subprocess.run(args,cwd=cwd,env=env,capture_output=True,text=True)
    print(f'[{cwd}] {shlex.join(args)} -> {r.returncode}', file=log, flush=True)
    if name:
        (evidence/name).write_text(r.stdout + r.stderr)
    require(r.returncode in codes, r.stdout[-1500:]+r.stderr[-1500:])
    return r

print('Source '+base, file=log)
print('LEAN_PATH='+str(obj)+' CARGO_TARGET_DIR='+env['CARGO_TARGET_DIR'],file=log)
for cmd in ['lean','rustc','cargo']:
    v = run(cmd,'--version').stdout.strip()
    print(v, file=log)
    if cmd == 'lean':
        require('version 4.36.0,' in v, v)
    print(v, flush=True)
print(sys.version, file=log)
for line in (here/'inputs.sha256').read_text().splitlines():
    digest, path = line.split('  ',1)
    p = Path(path)
    require('..' not in p.parts and not p.is_absolute(),path)
    if (here/'inputs').is_dir():
        data = (here/'inputs'/p).read_bytes()
    else:
        data = subprocess.check_output(['git','show',base+':'+path],cwd=here)
    require(sha(data)==digest,path)
    t = work/'inputs'/p
    t.parent.mkdir(parents=True,exist_ok=True)
    t.write_bytes(data)
    if p.is_relative_to(fund/'rust'):
        dest = work/'build/w/fundamental'/p.relative_to(fund)
    elif p.is_relative_to(stub):
        dest = work/'build/obelisk-v8/rust/crates/obelisk-core'/p.relative_to(stub)
    else:
        continue
    dest.parent.mkdir(parents=True,exist_ok=True)
    dest.write_bytes(data)

inp = work/'inputs'
run('cargo','build','--locked',cwd=work/'build/w/fundamental/rust',name='cargo.log')
binary = work/'target/debug/obelisk-lang'
require(run(binary,'dict').stdout==(inp/fund/'certs/dictionary.receipt.json').read_text(),'dictionary')
examples = sorted((inp/fund/'examples').glob('*.obl'))
require(len(examples)==5,'examples missing')
for e in examples:
    a=json.loads(run(binary,'run',e).stdout)['payload']
    b=json.loads((inp/fund/'certs'/(e.stem+'.receipt.json')).read_text())['payload']
    b['result'].pop('lean_kernel',None)
    require(a==b,e)
print('Dictionary and all five reference payloads matched.',flush=True)
flags = ['-DwarningAsError=true','-DmaxRecDepth=100000','-DmaxHeartbeats=4000000']
def build(module, data, strict=True):
    p=Path(module.replace('.','/'))
    f=src/p.with_suffix('.lean')
    out=obj/p.with_suffix('.olean')
    f.parent.mkdir(exist_ok=True,parents=True)
    out.parent.mkdir(exist_ok=True,parents=True)
    f.write_bytes(data)
    result=run('lean',*(flags if strict else []),'-o',out,f.relative_to(src),name=module+'.log')
    txt=result.stdout+result.stderr
    require('sorryAx' not in txt and 'declaration uses' not in txt, module)
    for axioms in re.findall(r'depends on axioms: \[([^\]]*)\]',txt):
        require(set(axioms.split(', ')) <= {'propext','Quot.sound','Classical.choice'}, axioms)
    return txt

for line in (here/'modules.txt').read_text().splitlines():
    module, path, digest=line.split()
    data=(inp/path).read_bytes()
    require(sha(data)==digest,path)
    build(module,data,False)
# Existing bilinearity proofs, ported from 4.15 + Mathlib to 4.36 + core.
raw=(inp/'framework-20261223/checks/OblBridge.lean').read_text().splitlines(keepends=True)
bridge='import ForceDictionary\n'+re.sub('^lemma ','theorem ',''.join(raw[4:108]),flags=re.M)+'end ObeliskBridge\n'
(evidence/'PairBridge.lean').write_text(bridge)
build('PairBridge',bridge.encode())
orig=(inp/'obl-20261223/checks/Obl.lean').read_bytes().splitlines(keepends=True)
local=(here/'PortSource.lean').read_bytes()
require(local==b''.join(orig[343:404]),'Expr snapshot')
build('PortSource',local)
print('Lean dependencies rebuilt, original Expr source matched.',flush=True)

def audit(module,data):
    require(not re.search(rb'\b(sorry|admit|native_decide|axiom)\b',data),module)
    t=build(module,data)
    n=data.count(b'#print axioms ')
    require(n>0 and n==t.count('depends on axioms:')+t.count('does not depend on any axioms'),module)
    return n

counts={}
for mod in ['OnePort','Scores','Window','Stuck','Star']:
    f=here/(mod+'.obl')
    r=run(binary,'run',f)
    (evidence/(mod+'.json')).write_text(r.stdout)
    j=json.loads(r.stdout)['payload']['result']['judgments']
    require(json.loads(r.stdout)['payload']['input']['source_sha256']==sha(f.read_bytes()),mod)
    if mod=='OnePort':
        scores=[int(h['evidence']['sq']) for h in j[:4]]
        signed=[int(h['evidence']['omega']) for h in j[:4]]
        verdicts=[int(h['evidence']['on_shared_port']) for h in j[:4]]
        require(signed==[-16,-16,-16,-48] and [x*x for x in signed]==scores,mod)
        require(verdicts==[0,0,0,0],mod)
    if mod=='Scores':
        for name,values in [('scoreA',scores[:2]),('scoreE',scores[2:]),
                            ('flagA',verdicts[:2]),('flagE',verdicts[2:]),('need',[1,0])]:
            require(('read '+name+' = '+json.dumps(values,separators=(',',':'))) in f.read_text().splitlines(),name)
        print('Numerical audit matches OnePort receipt.',flush=True)
    lines=f.read_text().splitlines(keepends=True)
    tests=[i for i,x in enumerate(lines) if x.startswith(('prove ','refute '))]
    require(len(j)==len(tests)>0 and all(h['satisfied'] for h in j),mod)
    for k,i in enumerate(tests):
        changed=lines.copy()
        changed[i]=('refute ' if lines[i].startswith('prove ') else 'prove ')+lines[i].split(' ',1)[1]
        q=work/f'{mod}-flipped-{k}.obl'
        q.write_text(''.join(changed))
        fail=run(binary,'run',q,codes=(2,))
        bad=json.loads(fail.stdout)['payload']['result']['judgments']
        require(len(bad)==len(j) and [h['index'] for h in bad if not h['satisfied']]==[k],(mod,k))
    # check.py's procedure. Allow only the expected missing optional import.
    cert=work/(mod+'.raw.lean')
    r=run(binary,'certify',f,cert,codes=(0,2),name=mod+'.certify.log')
    if r.returncode:
        require("unknown module prefix 'StandardComplexity'" in r.stderr,r.stderr)
    raw=cert.read_text()
    require(raw.count('StandardComplexity')==1 and 'import StandardComplexity\n' in raw,mod)
    data=raw.replace('import StandardComplexity\n','').encode()
    (evidence/(mod+'.lean')).write_bytes(data)
    require(data.count(b'theorem j_')==len(j),mod)
    counts[mod]=dict(judgments=len(j),reversed_refused=len(tests),printed=audit(mod,data),
                     raw_certificate_sha256=sha(raw.encode()),checked_certificate_sha256=sha(data))
    print(mod,counts[mod],flush=True)
for mod in ['Principles','Ends','Interface','Sight','Routing','Recall','SingleStar','Bank','Channels']:
    data=(here/(mod+'.lean')).read_bytes()
    counts[mod]=dict(printed=audit(mod,data))
    print(mod,counts[mod],flush=True)
(evidence/'results.json').write_text(json.dumps(counts,indent=2)+'\n')
print('PASS',flush=True)
