"""Check the formation prefix separately and contrast the explicit action controls."""
from collections import Counter
from pathlib import Path
import hashlib,json,subprocess,sys
assert __debug__
here=Path(__file__).resolve().parent
plain,traced,folder=map(lambda name:Path(name).resolve(), sys.argv[1:])
folder.mkdir(parents=True,exist_ok=False)
def sha(b):return hashlib.sha256(b).hexdigest()
reference=(here.parent/'formation/diagnostics/evidence/commands.log').read_text()
normal=sha(plain.read_bytes())
instrumented=sha(traced.read_bytes())
assert 'Original binary SHA256 '+normal in reference
# Rebuilt binaries can have different byte hashes. Inspect the recorded patch
# before replaying with a new build.
data=(here/'SameBit.obl').read_bytes()
prefix=data.split(b'# Independent controls')[0]
assert prefix.rstrip().endswith(b'z = other(x,q)')
(folder/'Prefix.obl').write_bytes(prefix)
report=dict(plain_sha256=normal,traced_sha256=instrumented,matching_prior_trace_binary=('Instrumented binary SHA256 '+instrumented in reference))
def execute(f,source):
    output=[]
    for exe in [plain,traced]:
        p=subprocess.run([exe,'run',f],capture_output=True,check=True)
        output.append(p.stdout)
    assert output[0]==output[1]
    assert json.loads(output[0])['payload']['input']['source_sha256']==sha(source)
    (folder/(f.stem+'.stdout.json')).write_bytes(output[0])
    (folder/(f.stem+'.trace.log')).write_bytes(p.stderr)
    a,b,c=p.stderr.decode().split('PASS\n')
    assert a=='setup\n' and b==c
    events={}
    for line in b.strip().splitlines():
        if line.startswith('decl '):
            name=line.split()[1]
            events[name]=[]
        else:events[name].append(line)
    report[f.stem]=dict(input=sha(source),stdout=sha(output[0]),trace=sha(p.stderr),exit_code=0)
    return events
prefixEvents=execute(folder/'Prefix.obl',prefix)
full=execute(here/'SameBit.obl',data)
assert prefixEvents=={k:full[k] for k in ('p','t','x','mid','q','z')}
assert prefixEvents['z']==['other','profile 4','basis_row 2']
assert not any('turn' in ev for ev in prefixEvents.values())
summary={}
for k in ('z','one','halfway','two','reverse','m','n'):
    counts=Counter(line.split()[0] for line in full[k])
    summary[k]={t:counts[t] for t in ('other','turn','b','produce','profile')}
assert [summary[k]['turn'] for k in summary]==[0,1,1,1,2,0,0]
assert [summary[k]['produce'] for k in ('m','n')]==[2,2]
(folder/'Prefix.obl').rename(folder/'Prefix.obl.txt')
print(json.dumps(dict(status='PASS',evaluator_passes_per_program=2,per_declaration=summary,**report),indent=2))
