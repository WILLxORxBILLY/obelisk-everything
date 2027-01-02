from pathlib import Path
from collections import Counter,defaultdict
from itertools import combinations,permutations,product
from functools import reduce,lru_cache
from operator import xor
import json,subprocess as sp,os,hashlib,re,tempfile
if not __debug__:raise ValueError("Use Python assertions")
root=Path(__file__).resolve().parents[1]
out=Path(os.getenv("DEST",root)).resolve()
for d in ["native","evidence","generated"]:(out/d).mkdir(parents=True,exist_ok=True)
cfg=json.loads((root/'contract.json').read_text())
abc='ABCDE'
def compact(x):return json.dumps(x,separators=(',',':'),sort_keys=True)
def save(path,x):
    (out/path).write_text((x if isinstance(x,str) else compact(x)).rstrip()+'\n')
def digest(b):return hashlib.sha256(b).hexdigest()
def core(name,op='finite',**kw):
    req=compact(dict(op=op,input=kw))+'\n'
    result=sp.check_output([os.environ["FINITE"]],input=req.encode())
    obj=json.loads(result)
    corelog[name]=[json.loads(req),obj]
    return obj
corelog={}
native={}
def lang(name,body,reject=None):
    b=(body.rstrip()+'\n').encode()
    p=out/f'native/{name}.obl'
    p.write_bytes(b)
    def run(b,fail):
        with tempfile.TemporaryDirectory() as w:
            f=Path(w)/(name+'.obl')
            f.write_bytes(b)
            t=sp.run([os.environ['OBL'],'run',f],capture_output=True)
        if reject:
            assert t.returncode and reject in str(t.stderr+t.stdout),(t.stdout[:200],t.stderr[:300])
            return {'reject':reject}
        assert t.returncode==(2 if fail else 0),(name,t.returncode,t.stderr[:300],t.stdout[-800:])
        obj=json.loads(t.stdout)['payload']
        assert obj['input']['source_sha256']==digest(b)
        r=obj['result']
        assert [j['index'] for j in r['judgments'] if not j['satisfied']]==fail,(name,[j for j in r['judgments'] if not j['satisfied']][:1])
        return r
    r=run(b,[])
    flips=[]
    if not reject:
        for i,m in enumerate(re.finditer(rb'^(prove|refute)\b',b,re.M)):
            inv=b[:m.start()]+(b'prove' if m[0]==b'refute' else b'refute')+b[m.end():]
            assert run(inv,[i])['values']==r['values']
            flips.append(digest(inv))
        assert len(flips)==len(r['judgments'])>0
    native[name]=dict(sha=digest(b),flips=flips,values=digest(compact(r.get('values',{})).encode()),judgments=r.get('judgments',[]),reject=reject)
    return r.get('values')
def classes(xs):
    index={}
    return [index.setdefault(k,len(index)) for k in xs]
def bits(x,n):return [(x>>k)&1 for k in range(n)]
def arr(xs):return '['+','.join(map(str,xs))+']'
def X(xs):return reduce(xor,xs,0)
@lru_cache(None)
def B(x,y):return X((r&y).bit_count()&1 for i,r in enumerate(cfg['form']) if x>>i&1)
def model(tag):
    v=cfg['roots'][tag]
    return ['model Generate {',' port [p0,p1,p2,p3,p4,p5,p6,p7]',' compare = '+arr(sum(B(x,y)<<j for j,y in enumerate(v)) for x in v),'}']
def expr(tag,x):
    return reduce(lambda a,b:f'other({a},{b})',[f'p{j}' for j in bases[tag][x]]) if x else 'other(p0,p0)'
bases={tag:{X(v[j] for j in c):c for n in range(9) for c in combinations(range(8),n)} for tag,v in cfg['roots'].items()}
def evalprog(p,key):
    nodes=[0,1]
    for k,yes,no in p['nodes']:nodes.append(nodes[yes if key>>k&1 else no])
    return sum(nodes[r]<<i for i,r in enumerate(p['roots']))
def runprog(name,program,ids):
    reply=core(name,'applyDecision',program=program,ids=ids)['outputs']
    assert reply==[evalprog(program,k) for k in ids]
    return reply
def lifted(observed,actions):
    seq=[classes(observed)]
    while True:
        v=seq[-1]
        u=classes(tuple([q]+[v[a[i]] for a in actions]) for i,q in enumerate(v))
        if u==v:return seq
        seq.append(u)

