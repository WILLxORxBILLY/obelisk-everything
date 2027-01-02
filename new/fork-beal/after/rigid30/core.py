"""Ask original finite and apply to price the repair on all actual assignments."""
from pathlib import Path
from itertools import product
import sys,os,json,subprocess,tempfile,hashlib
here=Path.cwd()
prior=here.parent/'dynamic23'/'finite'
os.chdir(prior);sys.path.insert(0,str(prior))
from original import build
os.chdir(here)
sys.path.insert(0,str(here))
from forms import G,pack,add
blocks=json.loads(Path('records.json').read_text())
cases=[];seg=[]
for b in blocks:
    X=[pack(t)for t in product(G,repeat=b['sites'])]
    read=[add(w for i,w in enumerate(b['pins'])if x>>i&1)for x in X]
    truth={i:y for i,y,*_ in b['words']}
    assert sorted(set(read))==sorted(truth)
    # The remaining tap is offered beside a redundant comparison.
    # Core accepts 512 records. Partition whole coarse fibres, never a split.
    bins=[[] for _ in range(3 if len(X)>512 else 1)]
    groups={}
    for j,t in enumerate(read):groups.setdefault(t>>1,[]).append(j)
    for ix in sorted(groups.values(),key=len,reverse=True):min(bins,key=len).extend(ix)
    assert sorted(j for group in bins for j in group)==list(range(len(X)))
    for ix in bins:
        assert len(ix)<=512
        w=[read[j]for j in sorted(ix)]
        seg.append((b['name'],len(set(w)),sorted(ix)))
        cases.append(dict(records=[u>>1 for u in w],targets=[truth[u]for u in w],
                          probes=[[u>>1&1 for u in w],[u&1 for u in w]]))
def send(c,*args):
    s=''.join(json.dumps(w,separators=(',',':'))+'\n'for w in c).encode()
    r=subprocess.check_output([tool,*args],input=s)
    assert r==subprocess.check_output([tool,*args],input=s)
    return [json.loads(t)for t in r.splitlines()],hashlib.sha256(r).hexdigest()
with tempfile.TemporaryDirectory()as tmp:
    tool=build(Path(tmp))
    res,h=send(cases)
    jobs=[];answers=[]
    for (name,size,idx),c,r in zip(seg,cases,res,strict=True):
        i,j=r['current']['collision'];m=r['repair']
        assert c['records'][i]==c['records'][j]and c['targets'][i]!=c['targets'][j]
        assert (m['minimum'],m['optimal_count'],m['probes'])==(1,1,[1])
        assert len(set(m['record_ids']))==size
        print(name,'collision',idx[i],idx[j],'one repair',m['probes'],'words',size)
        jobs.append(dict(program=m['decoder'],ids=m['record_ids']))
        answers.append(dict(outputs=r['target_ids']))
    result,hh=send(jobs,'apply')
    assert result==answers
    print('PASS',len(jobs),'graphs twice',sum(len(c['records'])for c in cases),'addresses',h,hh)
    p=Path('core.json')
    data=json.dumps(dict(order=seg,requests=cases,answers=res),sort_keys=True,separators=(',',':'))+'\n'
    if '--write'in sys.argv:p.write_text(data)
    assert p.read_text()==data
