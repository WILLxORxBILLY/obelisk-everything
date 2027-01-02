"""Charge actual probes to repair a sign, then recompute full continuation on the loop."""
import os,sys,subprocess,tempfile,json
from pathlib import Path
from itertools import product,combinations
here=Path.cwd()
src=here.parent/'dynamic23'/'finite'
os.chdir(src);sys.path.insert(0,str(src))
rewrite='--write'in sys.argv
if rewrite:sys.argv.remove('--write')
from original import build
if rewrite:sys.argv.append('--write')
os.chdir(here)
D=json.loads(Path('witness.json').read_text())
cell=json.loads(Path('../bank24/core/cell.json').read_text())
Q=cell['signs']
def par(x):return x.bit_count()%2
def loop(z):
    a,d=(sum((x>>b&1)<<j for j,x in enumerate(z))for b in [0,3])
    q=sum(Q[x]for x in z)%2
    P=[par(u&a)&par(v&d)for u,v in D['rows'][-1]['pairs']]
    return (q^par(a&d),*P,q)
table={}
for z in product(range(16),repeat=3):
    key=loop(z)
    row=table.setdefault(key,[z,0])
    row[1]+=1
assert sum(n for z,n in table.values())==4096
T=list(table)
assert len(T)==len({x[:-1]for x in T})
def reduces(S):
    return len({(x[0],*(x[i+1]for i in S),x[-1])for x in T})==len({(x[0],*(x[i+1]for i in S))for x in T})
for k in range(11):
    good=[s for s in combinations(range(10),k)if reduces(s)]
    if good:break
assert k==3 and all(6 in s for s in good)
reqs=[dict(records=[0]*44,targets=[Q[z]for z in cell['labels']],probes=cell['probes']),
      dict(records=[x[0]for x in T],targets=[x[-1]for x in T],probes=list(zip(*[x[1:-1]for x in T]))),
      dict(records=Q,targets=list(range(16)),actions=cell['actions'],probes=[[i>>j&1 for i in range(16)]for j in range(4)])]
with tempfile.TemporaryDirectory()as tmp:
    tool=build(Path(tmp))
    def batch(jobs,*args):
        b=''.join(json.dumps(x,separators=(',',':'))+'\n'for x in jobs).encode()
        v=subprocess.check_output([tool,*args],input=b)
        assert v==subprocess.check_output([tool,*args],input=b)
        return [json.loads(x)for x in v.splitlines()]
    out=batch(reqs)
    jobs=[];wanted=[]
    def test(program,ids,target):
        jobs.append(dict(program=program,ids=ids))
        wanted.append(dict(outputs=target))
    for i,row in enumerate(out):
        r=row['repair']
        print('records',len(reqs[i]['records']),'collision',row['current']['collision'],'minimum',r['minimum'],'covers',r['optimal_count'],'probes',r['probes'])
        test(r['decoder'],r['record_ids'],reqs[i]['targets'])
    assert out[0]['repair']['probes']==[1,3,5,6]
    r=out[1]['repair']
    assert (r['minimum'],r['optimal_count'])==(k,len(good))and tuple(r['probes'])in good
    mem=out[2]['memory'];u=mem['ids']
    assert u==list(range(16))
    for prog,d in zip(mem['actions'],cell['actions'],strict=True):test(prog,u,d)
    test(mem['target']['decoder'],u,u)
    assert batch(jobs,'apply')==wanted
    print('verified on 4096 actual loop records. Slot minima',good,'closure',mem['states'],'graphs twice',len(jobs))
    s=json.dumps(dict(requests=reqs,results=out,table=list(table.values()),minima=good),separators=(',',':'),sort_keys=True)+'\n'
    if rewrite:Path('core.json').write_text(s)
    assert Path('core.json').read_text()==s
