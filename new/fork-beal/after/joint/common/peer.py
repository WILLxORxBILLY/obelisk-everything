"""Read-only pin audit. Historical Turok common examples are replayed in temporary storage."""
from pathlib import Path
from hashlib import sha256
import json,csv,sys,subprocess,tempfile

repo = Path(sys.argv[1]).resolve()
cli = Path(sys.argv[2]).resolve()
folder = Path(__file__).resolve().parent
F='90f2afa34cfa109d911e81cc3acccf91fa9f3b0a'
L='993009ad516667030a48cc6d269b89c801e884bd'
T='f1a0e818ce59a7622b00670573acfe8befa80163'
E='2b2d9ef66a8a87ebc51878d7e3932691e4f7b202'
B='e847cb5957ee26e426e0e5ac0ec94edfcda7a272'
O='4c59eeca77d84e0f1a6e1f3b55a60127e6a66467'
marked='new/entropy-geometric-frontier-20261228/marked/'
turok='framework-20261223/checks/turok/obl/'
spec='1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/'

def sha(b):
    return sha256(b).hexdigest()

def source(pin,f,trace=True):
    data=subprocess.check_output(['git','-C',repo,'show',pin+':'+f])
    if trace:
        print(pin,sha(data),f)
    return data

assert sha(cli.read_bytes())=='b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606'
print('CLI',sha(cli.read_bytes()))
for s in ('D4','D5','D7','F14','F18','F21'):
    text=source(F,spec+s+'/text.md')
    assert text==source(L,spec+s+'/text.md',False)
source(F,'framework-20261223/SHARED.md')
source(L,'obl-20261223/checks/ManyQuestions.lean')
source(B,'new/blueprint-transport/REPORT-19.md')
for i in range(54,58):
    source(O,'new/relational-origin/REPORT-'+str(i)+'.md')
for s in ['Bridge','Geometry','Descent','Service']:
    source(E,marked+s+'.md')
rows=list(csv.DictReader(source(E,marked+'packet.csv').decode().splitlines()))
X=[]
for i in range(286,294):
    active=sorted([r for r in rows if r['name']==str(i)],key=lambda r:int(r['phase']))
    assert len(active)==512
    taps=[int(r['X6']) for r in active]
    for j,r in enumerate(active):
        assert int(r['phase'])==j and int(r['weight'])==1
        x=sum((taps[(j+h)%512]&1)<<d for d,h in enumerate([0,4,2,8,6,10]))
        assert taps[j]==x and int(r['four_slide'])==(-1)**(x&51).bit_count()
    assert not X or X==taps
    X=taps
doc=json.loads(source(E,marked+'descent.json'))
parts=[x['labels'] for x in doc['records'] if len(x['action'])>1]
assert len(parts)==17 and len(doc['records'])==18 and len(doc['records'][-1]['action'])==1
s=json.dumps(dict(X=X,labels=parts),separators=(',',':'))+'\n'
if '--write' in sys.argv:
    (folder/'inputs.json').write_text(s)
assert (folder/'inputs.json').read_text()==s
print('identical 512-phase series on eight names, 17 nonconstant records')
for pin in [T,F]:
    names=subprocess.check_output(['git','-C',repo,'ls-tree','--name-only',pin+':'+turok.rstrip('/')]).decode().splitlines()
    assert len([f for f in names if f.startswith('Common_')])==5

def check(w,name,src,expected):
    (w/name).write_bytes(src)
    run=subprocess.run([cli,'run',name],cwd=w,capture_output=True)
    assert run.returncode==expected
    a=json.loads(run.stdout)['payload']
    assert a['input']['source_sha256']==sha(src)
    return a['result']['judgments']

total=0
for name in ['Common_1_Source','Common_2_Dim4','Common_3_Both','Common_4_Repair','Common_5_Next']:
    src=source(T,turok+name+'.obl')
    assert src==source(F,turok+name+'.obl',False)
    lines=src.splitlines(keepends=True)
    tests=[i for i,l in enumerate(lines) if l.startswith((b'prove ',b'refute '))]
    with tempfile.TemporaryDirectory() as w:
        w=Path(w)
        ok=check(w,name+'.obl',src,0)
        assert len(ok)==len(tests) and all(d['satisfied'] for d in ok)
        for j,i in enumerate(tests):
            changed=lines.copy()
            word,tail=lines[i].split(b' ',1)
            changed[i]=(b'prove ' if word==b'refute' else b'refute ')+tail
            rev=check(w,'Control.obl',b''.join(changed),2)
            assert len(rev)==len(tests) and [z['index'] for z in rev if not z['satisfied']]==[j]
    print('PASS',name,len(ok),'judgments and reversals on both identical pins')
    total+=len(ok)
print('PASS historical common judgments',total,'Common_6 absent at both pins')

# Direct state-pair audit of Turok's Common_4. Read original columns, not the generator.
from itertools import combinations,product

def compare(x,y):
    return (((((x&5)<<1)^((x&10)>>1))&y).bit_count())%2

columns={r.split()[1]:json.loads(r.split(' = ')[1])
         for r in source(T,turok+'Common_4_Repair.obl',False).decode().splitlines() if r.startswith('read ')}
pairs=list(combinations(range(6),2))
tails=[]
for j,ch in enumerate(product([0,1],repeat=5)):
    states=[10]
    flags=[]
    for i,(a,k) in enumerate(zip([1,4,2,8,3],['a1','a2','b1','b2','c1'])):
        x=states[-1]
        cross=compare(x,a)
        m=cross*ch[i]
        assert (ch[i],cross,m)==(columns[['p1','p2','q1','q2','r'][i]][j],
                                columns['cross_'+k][j],columns['moved_'+k][j])
        states.append(x^(m*a))
        assert m==compare(x,states[-1])
        flags.append(m)
    table={q:compare(states[q[0]],states[q[1]]) for q in pairs}
    assert (table[0,5],table[2,5])==(columns['cmp0'][j],columns['cmp'][j])
    assert table[0,5]^table[2,4]==columns['bill_par'][j]==sum(flags)%2
    tails.append((table,sum(flags)%2,sum(flags),tuple(flags)))

def sufficient(indices,demand):
    used={}
    for row in tails:
        k=tuple(row[0][i]for i in indices)
        if used.setdefault(k,row[demand])!=row[demand]:
            return False
    return True

assert not sufficient([(0,5),(2,5)],1)
for demand,least,n in [(1,2,1),(2,4,13),(3,5,685)]:
    assert not any(sufficient(ix,demand) for ix in combinations(pairs,least-1))
    valid=[ix for ix in combinations(pairs,least) if sufficient(ix,demand)]
    assert len(valid)==n
    print('state comparisons for',('','parity','count','moved trace')[demand],
          'minimum',least,'panels',n,'example',valid[0])
