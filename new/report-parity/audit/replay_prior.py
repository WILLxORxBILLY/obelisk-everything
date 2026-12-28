#!/usr/bin/env python3
"""Replay five Obelisk studies from a633699, using only Python's standard library.

Arguments: first-session checkout, directory of compiled Lean modules with
corresponding .lean sources, path to the built obelisk-lang executable.
Lean 4.36 must be on PATH or in ../lean-4.36.0-linux/bin beside the kernel.
No repository writes, no archive scripts, and no network calls. A successful
replay requires the archived ZeroBudget export to fail for the recorded reason.
"""
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
from tempfile import TemporaryDirectory
from zipfile import ZipFile
import argparse, hashlib, json, os, re, subprocess, sys

REV = 'a633699f71fa0ee615bd8b0d62ae6daad56552aa'
MANIFEST_HASH = 'd7a0855f8bb2fc6f680d37138b48aeb32b54758a501f222866f27d0cbc543aef'
FLAGS = ['-j1','-DwarningAsError=true','-DmaxRecDepth=100000','-DmaxHeartbeats=4000000']
ALLOWED = {'propext','Classical.choice','Quot.sound'}
ORDER = {
    'first-principles': ['ZeroBudget'],
    'execution-selection': ['PairBridge','Boundary','Rigidity','Execution','Pair','Witness'],
    'preservation': ['PairBridge','Principles','Plane','Checks'],
    'two-ends': ['Paths','Ends','Lines','Policies'],
    'shared-boundary': ['PairBridge','PortSource','Principles','Ends','Interface','Sight',
                        'Routing','Recall','SingleStar','Bank','Channels']
}
def check(ok, message):
    if not ok:
        raise RuntimeError(message)

def sha(data):
    return hashlib.sha256(data).hexdigest()

def same(data, ref):
    expected = ref.read_bytes()
    check(data == expected, f'mismatch {ref}: {sha(data)} vs {sha(expected)}')

def logged(program, cwd, env, status=0):
    p = subprocess.run(program, cwd=cwd, env=env, capture_output=True, timeout=300)
    check(p.returncode == status, f'{program} exit {p.returncode}: {(p.stdout+p.stderr)[-1800:]!r}')
    return p.stdout, p.stderr

def read_inputs(name, root, kernel, rec):
    study = root/rec['path']
    archive = root/rec['package']
    check(sha(archive.read_bytes()) == rec['package_sha256'], archive)
    inputs = {}
    with ZipFile(archive) as z:
        for row in (study/'modules.txt').read_text().splitlines():
            module, relpath, digest = row.split()
            source = Path(module.replace('.', '/')+'.lean')
            check(sha((kernel/source).read_bytes()) == digest, str(source))
            check((kernel/source.with_suffix('.olean')).is_file(), module)
            if name == 'first-principles':
                inputs[relpath] = z.read('sources/'+source.as_posix())
                check(sha(inputs[relpath]) == digest, module)
        if name != 'first-principles':
            for row in (study/'inputs.sha256').read_text().splitlines():
                digest, relpath = row.split('  ',1)
                inputs[relpath] = z.read(name+'/inputs/'+relpath)
                check(sha(inputs[relpath]) == digest, relpath)
    if (study/'evidence/PairBridge.lean').exists():
        lines = inputs['framework-20261223/checks/OblBridge.lean'].decode().splitlines(True)
        bridge = 'import ForceDictionary\n'+re.sub('^lemma ', 'theorem ', ''.join(lines[4:108]),flags=re.M)+'end ObeliskBridge\n'
        same(bridge.encode(), study/'evidence/PairBridge.lean')
    if name == 'shared-boundary':
        lines = inputs['obl-20261223/checks/Obl.lean'].splitlines(True)
        same(b''.join(lines[343:404]),study/'PortSource.lean')
        for src, module in [('preservation','Principles'),('two-ends','Ends')]:
            same((study/(module+'.lean')).read_bytes(), root/'new'/src/(module+'.lean'))
    return inputs

def check_reference(inputs, binary, env):
    with TemporaryDirectory() as tmp:
        certs = {Path(k).name:v for k,v in inputs.items() if '/certs/' in k}
        rows = [(Path(k).name,v) for k,v in inputs.items() if '/examples/' in k and k.endswith('.obl')]
        check(len(rows)==5, 'reference programs missing')
        check(logged([binary,'dict'],tmp,env)[0] == certs['dictionary.receipt.json'], 'dictionary mismatch')
        for name, src in rows:
            (Path(tmp)/name).write_bytes(src)
            got = json.loads(logged([binary,'run',name], tmp, env)[0])['payload']
            ref = json.loads(certs[Path(name).stem+'.receipt.json'])['payload']
            ref['result'].pop('lean_kernel', None)
            check(got==ref, name)

def replay(name, root, binary, kernel, inputs, base_env, work):
    study = root/'new'/name
    first = name=='first-principles'
    evidence = study if first else study/'evidence'
    receipts = root/'new/receipts'/name
    archived = {} if first else json.loads((evidence/'results.json').read_bytes())
    env = dict(base_env, LEAN_PATH=os.pathsep.join((str(work),str(kernel))))
    def run(*args, status=0):
        return logged(args, work, env, status)

    def proof(mod, data):
        check(not re.search(rb'\b(sorry|admit|native_decide|axiom|unsafe|run_cmd)\b',data),mod)
        src = mod+'.lean'
        (work/src).write_bytes(data)
        out, err = run('lean',*FLAGS,'-o',mod+'.olean',src)
        log = out+err
        same(log, receipts/(mod+'.check') if first else evidence/(mod+'.log'))
        check(b'sorryAx' not in log and b'declaration uses' not in log, mod)
        deps = re.findall(r'depends on axioms: \[([^]]*)\]',log.decode())
        for row in deps:
            check(set(row.split(', ')) <= ALLOWED, (mod,row))
        n = len(deps)+log.count(b'does not depend on any axioms')
        check(n == data.count(b'#print axioms '),mod)
        if mod in archived:
            check(archived[mod]['printed']==n,mod)
        return n

    counts = [0,0,0,0,0,0]
    names = []
    details = []
    for src in sorted(study.glob('*.obl')):
        mod = src.stem
        names.append(mod)
        data = src.read_bytes()
        (work/src.name).write_bytes(data)
        out, _ = run(binary,'run',src.name)
        same(out, evidence/(mod+'.json'))
        payload = json.loads(out)['payload']
        check(payload['input']['source_sha256']==sha(data),mod)
        verdicts = payload['result']['judgments']
        lines = data.decode().splitlines(True)
        tests = [i for i,row in enumerate(lines) if row.startswith(('prove ','refute '))]
        check(len(tests)==len(verdicts)>0 and all(j['satisfied'] for j in verdicts),mod)
        if mod=='OnePort':
            signed = [int(j['evidence']['omega']) for j in verdicts[:4]]
            squares = [int(j['evidence']['sq']) for j in verdicts[:4]]
            flags = [int(j['evidence']['on_shared_port']) for j in verdicts[:4]]
            check(signed==[-16,-16,-16,-48] and [x*x for x in signed]==squares and flags==[0]*4,mod)
            literals=(study/'Scores.obl').read_text().splitlines()
            for key, val in [('scoreA',squares[:2]),('scoreE',squares[2:]),
                             ('flagA',flags[:2]),('flagE',flags[2:]),('need',[1,0])]:
                check('read '+key+' = '+json.dumps(val,separators=(',',':')) in literals,key)
        for k,i in enumerate(tests):
            changed = list(lines)
            changed[i] = ('refute ' if lines[i].startswith('prove ') else 'prove ')+lines[i].split(' ',1)[1]
            (work/'control.obl').write_text(''.join(changed))
            output,_ = run(binary,'run','control.obl',status=2)
            j = json.loads(output)['payload']['result']['judgments']
            check(len(j)==len(tests) and [v['index'] for v in j if not v['satisfied']]==[k],(mod,k))
        rawname = mod+'.raw.lean'
        _,error = run(binary,'certify',src.name,rawname,status=2)
        check(b"unknown module prefix 'StandardComplexity'" in error,error[:400])
        raw = (work/rawname).read_bytes()
        same(raw, receipts/rawname)
        check(raw.count(b'StandardComplexity')==1, mod)
        cert = raw.replace(b'import StandardComplexity\n',b'')
        same(cert, receipts/(mod+'.emitted.lean') if first else evidence/(mod+'.lean'))
        if not first:
            for key,value in [('raw_certificate_sha256',sha(raw)),('checked_certificate_sha256',sha(cert)),
                              ('judgments',len(tests)),('reversed_refused',len(tests))]:
                check(archived[mod][key]==value,(mod,key))
        counts[0]+=1
        counts[1]+=len(tests)
        details.append(f'{mod} {len(tests)}')
        if mod=='ZeroBudget':
            (work/'Rejected.lean').write_bytes(cert)
            out,err = run('lean',*FLAGS,'Rejected.lean',status=1)
            check(b'og_one_gate_feasible_0 = false\nis false' in out+err, out+err)
        else:
            if first:
                same(cert, study/(mod+'.lean'))
            counts[2]+=1
            counts[3]+=proof(mod,cert)
    other = set(p.stem for p in study.glob('*.lean')) | set(p.stem for p in evidence.glob('*.lean'))
    check(other <= set(names+ORDER[name]), f'unchecked source in {name}')
    for mod in ORDER[name]:
        if mod in {'Boundary','Rigidity'}:
            data=next(v for k,v in inputs.items() if k.endswith('/'+mod+'.lean'))
        else:
            src = (evidence if mod=='PairBridge' else study)/(mod+'.lean')
            data=src.read_bytes()
        passed=proof(mod,data)
        counts[4]+=1
        counts[5]+=passed
    print(f'{name} PASS | {len(inputs)} package inputs | '+', '.join(details)+
          f' | {counts[1]} judgments and controls | {counts[2]} certificates ({counts[3]} reports)'
          f' | {counts[4]} companion modules ({counts[5]} reports)',flush=True)
    return counts

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('first_session_root',type=Path)
    p.add_argument('kernel_path',type=Path)
    p.add_argument('obelisk_lang',type=Path)
    p.add_argument('--jobs',type=int,default=3)
    args=p.parse_args()
    root,kernel,binary=(path.resolve() for path in (args.first_session_root,args.kernel_path,args.obelisk_lang))
    env = dict(os.environ)
    local = kernel.parent/'lean-4.36.0-linux/bin'
    if (local/'lean').exists():
        env['PATH']=str(local)+os.pathsep+env['PATH']
    version=logged(['lean','--version'],kernel,env)[0].decode().strip()
    check('version 4.36.0,' in version,version)
    print(version)
    print('Python',sys.version.split()[0], '| obelisk-lang SHA256',sha(binary.read_bytes()))
    print('Lean flags',' '.join(FLAGS))
    receipts=root/'new/receipts'
    manifest=(receipts/'SHA256SUMS').read_bytes()
    check(sha(manifest)==MANIFEST_HASH, 'manifest differs from pinned revision')
    for row in manifest.decode().splitlines():
        digest,path=row.split('  ',1)
        check(sha((root/path).read_bytes())==digest,path)
    print(f'{REV} | {len(manifest.splitlines())} manifest matches | SHA256 {MANIFEST_HASH}')
    recs=json.loads((receipts/'STUDIES.json').read_bytes())['studies']
    ins={name:read_inputs(name,root,kernel,rec) for name,rec in recs.items()}
    check_reference(ins['execution-selection'],binary,env)
    print('Five archive digests and package input lists match. Reused 20 prebuilt modules with matching source hashes.')
    print('Dictionary matches. Five original example payloads match after excluding archived lean_kernel metadata.')
    def task(name):
        with TemporaryDirectory(prefix=name+'-') as tmp:
            return replay(name,root,binary,kernel,ins[name],env,Path(tmp))
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        totals=[sum(col) for col in zip(*pool.map(task,ORDER))]
    n,j,c,q,m,r=totals
    print(f'{n} exact receipts. {j} passing judgments. {j} single reversals refused at exactly the changed index.')
    print(f'{n} exact raw exports. Raw certify exited 2 on missing StandardComplexity. Removed just that unused import.')
    print('ZeroBudget export rejected as expected by Lean (exit 1). It claims one gate impossible. Handwritten ZeroBudget.lean accepted.')
    print(f'{c} certificates and {m} companion modules passed Lean with exact log matches ({q}+{r}={q+r} axiom reports).')
    print('Counts include repeated and inherited declarations, including 5 Boundary and Rigidity reports.')
    print('Accepted reports use only propext, Classical.choice, Quot.sound or no axioms. PASS')

if __name__=='__main__':
    main()
