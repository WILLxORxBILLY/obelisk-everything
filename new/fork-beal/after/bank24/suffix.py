"""Discover the complete late-overwrite classes before pricing, using the actual tap table."""
from pathlib import Path
import os,sys,subprocess,tempfile,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from bank import *
def acquire(path):
    m=parse(path)[0]
    def xs(x):return [x>>(2*i)&3 for i in range(m)]
    def view(x,y):
        return pack(exchange(path,[effective(a+4*b) for a,b in zip(xs(x),xs(y))],xor))
    s=4**m
    T=[[view(x,y)for y in range(s)] for x in range(s)]
    req=dict(records=[v for row in T for v in row],actions=[[x*s+j for x in range(s)for y in range(s)]for j in range(s)])
    target=labels0((tuple(T[x]),T[x][y])for x in range(s)for y in range(s))
    req.update(targets=target,probes=list(dict.fromkeys(tuple(t[j]^T[0][j] for t in T for y in range(s))for j in range(s))))
    return req,T
def labels0(vals):
    D={}
    return [D.setdefault(x,len(D))for x in vals]
def solve():
    root=Path.cwd()
    exe=Path(sys.argv[3]).resolve()
    examples={k:v for k,v in json.loads(Path('data.json').read_text())['cases'].items() if k in ['loop','chain','double']}
    req,T=zip(*(acquire(v['path'])for v in examples.values()))
    prior=root.parent/'dynamic23'/'finite'
    os.chdir(prior)
    sys.path.insert(0,str(prior))
    old=sys.argv[:]
    sys.argv=sys.argv[:3]
    from original import build
    sys.argv=old
    os.chdir(root)
    with tempfile.TemporaryDirectory()as tmp:
        tool=build(Path(tmp))
        def batch(xs,*args):
            b=''.join(json.dumps(v,separators=(',',':'))+'\n'for v in xs).encode()
            result=subprocess.check_output([tool,*args],input=b)
            assert result==subprocess.check_output([tool,*args],input=b)
            return [json.loads(v)for v in result.splitlines()]
        jobs=[];ans=[]
        def app(dec,ids,out):
            jobs.append(dict(program=dec,ids=ids));ans.append(dict(outputs=out))
        rec={}
        for k,q,t,r in zip(examples,req,T,batch(req),strict=True):
            a=r['memory'];u=a['ids'];p=r['repair']
            assert u==q['targets'] and 'collision' not in a['target']
            assert len(t[0])==len(t)
            app(a['target']['decoder'],u,u)
            app(a['observe'],u,labels0(q['records']))
            for g,y in zip(a['actions'],q['actions'],strict=True):app(g,u,[u[i] for i in y])
            app(p['decoder'],p['record_ids'],u)
            early=labels0(map(tuple,t))
            assert labels0(u[::len(t)])==early
            print(k,'collision',r['current']['collision'],'states',a['states'],'early',len(set(early)),'fewest extra joint suffix readings',p['minimum'],p['probes'],'optima',p['optimal_count'])
            rec[k]=dict(collision=r['current']['collision'],states=a['states'],early=early,probes=p['probes'],optima=p['optimal_count'],table=t)
        assert batch(jobs,'apply')==ans
        print(len(jobs),'Swift decision programs on',sum(len(v['outputs']) for v in ans),'rows twice')
        save('suffix.json',rec)
    # Use one output bit of each acquired response on the 16 early pairs.
    d=rec['double'];t=d['table']
    assert all(y in [0,7] for v in t for y in v)
    L=['model Late { case 16 }','read blank = '+array([0]*16)]
    for j in range(16):L+=['read q%d = '%j+array(v[j]&1 for v in t)]
    for j in range(4):L+=['read x%d = '%j+array(i>>j&1 for i in range(16))]
    L+=['refute covers(q0,q1)','refute derive([q0],q1)','prove derive([x0,x1,x2,x3],q1)',
        'prove force(q0,0,q1,"free")','prove force(blank,1,q1,"infeasible")']
    L+=['prove covers('+array('q%d'%j for j in range(16))+',x1)',
        'refute covers('+array('q%d'%j for j in range(16))+',x0)']
    vals,receipt=run(exe,'Late','\n'.join(L)+'\n')
    save('suffix_native.json',receipt)
    for j in range(16):assert vals['q%d'%j]==[v[j]&1 for v in t]
if __name__=='__main__':solve()
