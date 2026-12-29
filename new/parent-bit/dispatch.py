"""Check the common formation and both complete target paths against native dispatch."""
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
data=(here/'OneChain.obl').read_bytes()
prefix=data.split(b'# Select the hitting')[0]
body=data.split(b'case parents =')[0]
assert prefix.rstrip().endswith(b'zz = other(u,v)')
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
def bit(x,y):
    return sum(((x>>i)&1)*((y>>(i^1))&1) for i in range(4))%2

def run(title,source):
    path=folder/(title+'.obl')
    path.write_bytes(source)
    events=execute(path,source)
    path.rename(folder/(title+'.obl.txt'))
    result=json.loads((folder/(title+'.stdout.json')).read_text())['payload']['result']
    values={k:v['coord'] for k,v in result['values'].items() if isinstance(v,dict) and 'coord' in v}
    return events,values

head,old=run('Prefix',prefix)
full,values=run('Paths',body)
assert list(full.items())[:len(head)]==list(head.items())
assert old=={k:values[k] for k in old}
assert not any('turn' in events for events in head.values())
def hits(labels,operation):
    readings=[]
    for name in labels:
        assert full[name].count(operation)==1
        calls=[line for line in full[name] if line.startswith('b ')]
        assert len(calls)==1
        _,i,j=calls[0].split()
        readings.append(bit(int(i),int(j)))
    return readings
birth=hits(['x','k','q','l','u','m','v','n'],'produce')
gate=hits(['gate','gateTwo'],'produce')
assert birth==[1]*8 and gate==[0,1]
paths=[]
for keys in [['sx','sy','sz'],['px','py','pz']]:
    points=[8]+[values[name] for name in keys]
    assert len(set(points))==4
    assert hits(keys,'turn')==[1,1,1]
    assert [bit(i,j) for i,j in zip(points,points[1:])]==[1,1,1]
    paths.append(points)
assert paths==[[8,13,9,12],[8,14,10,12]]
assert values['s']==values['x'] and values['ss']==values['u']
assert sum(v.count('turn') for v in full.values())==6
print(json.dumps(dict(status='PASS',passes=2,coordinates='a,b,c,d with weights 1,2,4,8',
                      birth_hits=birth,gate_hits=gate,targets=paths,**report),indent=2))
