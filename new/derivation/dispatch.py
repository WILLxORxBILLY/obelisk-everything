"""Check the formation prefix separately and contrast the explicit action controls."""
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
data=(here/'Retain.obl').read_bytes()
prefix=data.split(b'# Independent suffixes')[0]
assert prefix.rstrip().endswith(b'z = other(x,q)')
assert prefix==(here.parent/'enactment/evidence/dispatch/Prefix.obl.txt').read_bytes()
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
cases={
    'Prefix':(b'',0),
    'Single':(b'one = turn(z,d)\n',1),
    'Parents':(b'halfway = turn(x,d)\ntwo = turn(q,halfway)\n',2),
    'Reverse':(b'reverse = turn(x,turn(q,d))\n',2),
    'UseBracket':(b'recovered = other(z,x)\nhalfway = turn(x,d)\nrebuilt = turn(recovered,halfway)\n',2),
    'SameAction':(b'm = other(d,produce(d,produce(d,x)))\nn = other(m,produce(m,produce(m,q)))\n',0)
}
for name,(suffix,turns) in cases.items():
    path=folder/(name+'.obl')
    path.write_bytes(prefix+suffix)
    events=execute(path,prefix+suffix)
    if name=='Prefix':
        initial=events
        assert list(initial)==['p','t','x','mid','q','z']
        assert initial['z']==['other','profile 4','basis_row 2']
        assert sum(v.count('produce') for v in initial.values())==4
    assert list(events.items())[:len(initial)]==list(initial.items())
    assert sum(v.count('turn') for v in events.values())==turns
    report[name]['turn_calls_per_pass']=turns
    path.rename(folder/(name+'.obl.txt'))
print(json.dumps(dict(status='PASS',evaluator_passes_per_program=2,**report),indent=2))
