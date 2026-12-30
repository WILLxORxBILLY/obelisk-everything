"""Rebuild pinned dependencies and check new native programs and Lean receipts."""
import os, subprocess, sys
from pathlib import Path
from replay import HERE, ROOT, PIN, run, sha

work = Path(sys.argv[1]).resolve()
binary = work/'target/debug/obelisk-lang'  # replay.py destination
obj = work/'olean'
obj.mkdir()
os.environ['LEAN_PATH'] = str(obj)
flags = ['-DwarningAsError=true','-DmaxRecDepth=100000','-DmaxHeartbeats=4000000']
def check(a,b):
    if a!=b:
        raise ValueError(f"mismatch: {str(a)[:200]} vs {str(b)[:200]}")

for line in (HERE.parent/'shared-boundary/modules.txt').read_text().splitlines():
    module, path, digest = line.split()
    p = ROOT/path
    data = p.read_bytes() if p.is_file() else subprocess.check_output(['git','show',PIN+':'+path],cwd=ROOT)
    check(sha(data),digest)
    rel = Path(*module.split('.'))
    dest = obj/rel.with_suffix('.lean')
    dest.parent.mkdir(parents=True,exist_ok=True)
    dest.write_bytes(data)
    subprocess.run(['lean','-o',dest.with_suffix('.olean'),dest.relative_to(obj)],
                   cwd=obj,check=True,stdout=subprocess.DEVNULL)

# Two processes, no in-memory handoff. Compare both records and generated .obl.
subprocess.run(['cargo','build','--locked','--release','--example','bridge'],
               cwd=HERE,env=dict(os.environ,CARGO_TARGET_DIR=str(work/'target')),check=True)
bridge=work/'target/release/examples/bridge'
kept=subprocess.check_output([bridge,'prepare'])
check(kept,(HERE/'evidence/kept.json').read_bytes())
branches=subprocess.check_output([bridge,'resume'],input=kept)
check(branches,(HERE/'evidence/branches.json').read_bytes())
source=subprocess.check_output([sys.executable,HERE/'native/consumer.py'],input=branches)
check(source,(HERE/'native/Bridge.obl').read_bytes())
certs=HERE/'evidence/certificates'

subprocess.run([sys.executable,HERE/'native/decoder.py','--check',binary],check=True)
for f in sorted((HERE/'native').glob('*.obl')):
    n,digest=run(binary,f)
    print(f.name,n,digest,flush=True)
    raw=work/(f.stem+'.raw.lean')
    result=subprocess.run([binary,'certify',f,raw],cwd=work,capture_output=True)
    check(result.returncode,2)
    if b"unknown module prefix 'StandardComplexity'" not in result.stderr:
        raise ValueError(result.stderr)
    data=raw.read_bytes()
    check(data,(certs/raw.name).read_bytes())
    check(data.count(b'StandardComplexity'),1)
    checked=certs/f.with_suffix('.lean').name
    check(data.replace(b'import StandardComplexity\n',b''),checked.read_bytes())
    check(data.count(b'theorem j_'),n)
    log=subprocess.check_output(['lean',*flags,checked],cwd=work)
    check(log,(certs/(f.stem+'.log')).read_bytes())
    if b'sorryAx' in log: raise ValueError(f)
print('PASS')
