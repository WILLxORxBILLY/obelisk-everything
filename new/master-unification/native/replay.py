"""Python 3.10+, standard library. Two native engines, exact current records and controls."""
from pathlib import Path
from hashlib import sha256
from tempfile import TemporaryDirectory
from subprocess import run, check_output
from itertools import combinations, product
import json, sys, re
from shifts import census, emit, ROWS, OTHER

assert __debug__, "Run without -O"
pin = 'd92abba426b55635cc47e15e88d22c280556e9bf'
here = Path(__file__).resolve().parent
repo,binpath,out = map(lambda x: Path(x).resolve(), sys.argv[1:4])
out.mkdir(parents=True,exist_ok=True)
obl = binpath / 'obelisk-lang'
swift = binpath / 'finite'
def stored(path):
    return check_output(['git','-C',repo,'show',f'{pin}:{path}'])
def keep(k,v):
    (out/k).write_text(json.dumps(v,ensure_ascii=False,sort_keys=True,separators=(',',':'))+'\n')

def repeat(args, rc=0, payload=None):
    first = run(args,capture_output=True,input=payload)
    second = run(args,capture_output=True,input=payload)
    assert first.returncode==second.returncode==rc,(args,first.returncode,first.stderr)
    assert first.stdout==second.stdout and first.stderr==second.stderr, args
    return first.stdout

def invert(source):
    return re.sub(rb'(?m)^(\s*)(prove|refute)\b',
                  lambda m:m[1]+(b'prove' if m[2]==b'refute' else b'refute'),source)
ledger={}
def native(label,source,broken=False):
    # Each successful source gets the inverse polarities, with no data change.
    # The historical reject.obl has exactly one deliberately false assertion.
    a = []
    with TemporaryDirectory() as tmp:
        for flip in range(1 if broken else 2):
            body = invert(source) if flip else source
            path = Path(tmp)/'case.obl'
            path.write_bytes(body)
            code = 2 if broken or flip else 0
            raw = repeat([obl,'run',path],code)
            doc = json.loads(raw)
            payload = doc['payload']
            assert payload['input']['source_sha256']==sha256(body).hexdigest()
            r = payload['result']
            js = r['judgments']
            assert len(js)==len(re.findall(rb'(?m)^\s*(?:prove|refute)\b',body))>0
            assert r['all_satisfied']==(code==0)
            if broken:
                assert [j['index'] for j in js if not j['satisfied']]==[0]
                assert js[0]['evidence']['collision']==[0,3]
            else: assert all(j['satisfied']==(not flip) for j in js)
            if not flip:
                baseline = r
                for j in js: assert j['mode'] in ('prove','refute')
                (out/(Path(label).name+'.json')).write_bytes(raw)
            else:
                assert all(j['verdict']==k['verdict'] and j['evidence']==k['evidence']
                           and j['mode']!=k['mode'] for j,k in zip(js,baseline['judgments']))
            a.append(dict(exit=code,source=sha256(body).hexdigest(),
                          response=sha256(raw).hexdigest(),judgments=len(js),
                          satisfied=sum(j['satisfied'] for j in js)))
    ledger[label] = a
    print(Path(label).name,len(js),'judgments',[(x['exit'],x['satisfied']) for x in a])
    return baseline

def core(kind,**data):
    request = {'op':kind,'input':data}
    result = json.loads(repeat([swift],payload=json.dumps(request).encode()+b'\n'))
    stream.append(dict(request=request,result=result))
    return result
def apply(program,ids):
    return core('apply',program=program,ids=ids)['outputs']

dictionary=json.loads(repeat([obl,'dict']))['payload']['result']
words=[e['token'] for e in dictionary['entries']]
assert len(set(words))==dictionary['word_count']==32
print('Native dictionary',*words)
print('Source pin',pin)
root='1-obl-language/20261222-repo-obelisk-obl-foundations/'
specs=[f'{root}sources/spec/{row}{i+1}/text.md' for row,n in (('D',7),('F',22)) for i in range(n)]
specs += [root+'obl-complete-edition/Complete.md','algorithm-20261223/ALGORITHM.md']
keep('source-digests.json',{path:sha256(stored(path)).hexdigest() for path in specs})
example=root+'fundamental-9d56c052/examples/'
samples=check_output(['git','-C',repo,'ls-tree','-r','--name-only',pin,example]).decode().splitlines()
assert len(samples)==5
for fixture in samples+[root+'obl-complete-edition/Adder.obl']:
    native(fixture,stored(fixture))
negative='3-studies/outside-problems/c76-fusion-2cat/obelisk-gauging-reduction/obl-composition/reject.obl'
native(negative,stored(negative),True)
compass='3-studies/exchange-and-witnesses/gamma-growth-01a2913b/physics/compass_matched.obl'
historical=native(compass,stored(compass))['values']
source=(here/'Futures.obl').read_bytes()
fut=native('Futures.obl',source)
v=fut['values']
abc=[historical[f'q{k}'] for k in range(17,20)]
bits=list(product((0,1),repeat=3))
assert list(zip(*abc))==bits
assert [v[k] for k in 'abt']==abc
assert v['f']==[t^(a&b) for a,b,t in bits]
assert [fut['judgments'][i]['evidence']['supplement_labels'] for i in (32,33)]==[2,4]

# Feed the computed .obl classes to Core as the target. Core's independent
# closure starts with the unrefined view and knows nothing of the derived words.
stream=[]
append=[]
I=range(8)
for key,view,masks in [('closedA','f',[4]),('closedAB','f',[4,2]),('closedHit','hit',[4])]:
    base=v[view]
    tgt=v[key]['class_of']
    actions=[[i^m for i in I] for m in masks]
    result=core('finite',records=base,targets=tgt,actions=actions,probes=abc)
    repair=result['repair']
    memory=result['memory']
    assert memory['ids']==tgt
    assert apply(memory['observe'],tgt)==base
    assert apply(memory['target']['decoder'],tgt)==tgt
    assert apply(repair['decoder'],repair['record_ids'])==tgt
    for k,(cmd,perm) in enumerate(zip(memory['actions'],actions)):
        successors = apply(cmd,tgt)
        assert successors==[tgt[j] for j in perm]
        assert successors==[v[key]['transitions'][k][x] for x in tgt]
        assert apply(cmd,successors)==tgt
    # Independent all-subset test against all reachable continuations.
    # A and B are commuting involutions, so at most four masks are reachable.
    moves=sorted({sum(c) for l in range(len(masks)+1) for c in combinations(masks,l)})
    answers=[tuple(base[i^m] for m in moves) for i in I]
    for i,j in product(I,repeat=2):
        assert (tgt[i]==tgt[j])==(answers[i]==answers[j])
    bad=[(i,j) for i,j in combinations(I,2) if base[i]==base[j] and answers[i]!=answers[j]]
    good=[c for size in range(4) for c in combinations(range(3),size)
          if all(any(abc[x][i]!=abc[x][j] for x in c) for i,j in bad)]
    best=[list(c) for c in good if len(c)==len(good[0])]
    assert len(best)==repair['optimal_count']==1 and best[0]==repair['probes']
    assert len(best[0])==repair['minimum']
    panels=[view]+['abt'[p] for p in repair['probes']]
    print(key,'least conflict',bad[0],'states',memory['states'],'unique cheapest panel',panels)
    menu='[turn(A)]' if len(masks)==1 else '[turn(A),turn(B)]'
    append.append(f'prove reversible(bank,[{",".join(panels)}],{view},{menu})')
    for r in range(len(panels)):
        smaller=','.join(panels[:r]+panels[r+1:])
        append.append(f'refute covers([{smaller}],{key})')
    # Publish the joint supports with first witnesses for every attained tuple.
    print('  support',[(x,{''.join(map(str,row)):min(i for i in I if answers[i]==row)
                          for row in sorted(set(answers)) if row[0]==x}) for x in (0,1)])
derived = source+b'\n# Re-test the Core-selected minimum panels and their punctures.\n'+('\n'.join(append)+'\n').encode()
(out/'Selected.obl').write_bytes(derived)
native('Selected.obl',derived)
keep('core.json',stream)
print(len(stream),'Swift Core requests and replays')

for case in census(ROWS,'observed'):
    key=case[0]
    generated,expected=emit(*case)
    filename=key+'.obl'
    assert generated.encode()==(here/filename).read_bytes()
    result=native(filename,generated.encode())['values']
    assert [result[x] for x in 'abt']==abc
    assert result['answer']==v['f']
    assert all(result[name]['coord']==grade for name,grade in expected.items())
list(census(OTHER,'direct-sum'))
list(census((2,5,10,20,40,16),'path'))
for p in map(Path,sys.argv[4:]):
    native(p.name,p.read_bytes())
keep('ledger.json',ledger)
print('PASS',len(ledger),'sources, all native requests issued twice')
