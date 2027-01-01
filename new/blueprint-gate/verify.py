"""Replay and audit all closed requests. Every native judgment is inverted separately."""
import json, re, sys, io, tempfile, argparse, zipfile, subprocess as sp
from concurrent.futures import ThreadPoolExecutor
from collections import Counter,defaultdict
from gate import PROBES,BASE,PINS,Gate,digest,plans,rows,B,bits
if not __debug__:raise RuntimeError('Assertions must be enabled')
def dump(x):
    return json.dumps(x,sort_keys=True,separators=(',',':')).encode()
def record(path,data,write):
    if write:(BASE/path).write_bytes(data)
    assert (BASE/path).read_bytes()==data,path
def run(exe,path,src,bad=()):
    path.write_bytes(src)
    proc=sp.run([exe,'run',path],capture_output=True)
    assert proc.returncode==(2 if bad else 0),(path,proc.returncode,proc.stderr[:300],proc.stdout[:200])
    data=json.loads(proc.stdout)['payload']
    assert data['input']['source_sha256']==digest(src)
    result=data['result']
    assert tuple(j['index'] for j in result['judgments'] if not j['satisfied'])==tuple(bad),(path,bad)
    return result
def trial(exe,src,label,fail=()):
    with tempfile.TemporaryDirectory() as tmp:
        path=BASE.__class__(tmp)/(label+'.obl')
        res=run(exe,path,src,fail)
        flips=[]
        js=list(re.finditer(rb'^(prove|refute)\b',src,re.M))
        assert len(js)==len(res['judgments'])>0
        for i,m in enumerate(js):
            inv=src[:m.start()]+(b'prove' if m[0]==b'refute' else b'refute')+src[m.end():]
            bad=sorted(set(fail)^{i})
            other=run(exe,path,inv,bad)
            assert other['values']==res['values']
            flips.append(digest(inv))
        return res,dict(label=label,bytes=len(src),src=digest(src),values=digest(dump(res['values'])),
                        failed=list(fail),flips=flips)
def rank(v):
    basis={}
    for x in v:
        while x:
            i=x.bit_length()-1
            if i not in basis:
                basis[i]=x
                break
            x^=basis[i]
    return len(basis)
def word(v,s):
    x,z=bits(v)
    return dict(kind='word',phase=2*s,x=x,z=z,sign=s)
def cross(u,v):
    return sum(int(i)*int(j) for i,j in zip(bits(u)[1],bits(v)[0]))%2
def bill(g):
    cost=defaultdict(Counter)
    for phase,n,e in g.decl:
        c=cost[phase]
        c['declarations']+=1
        for op in re.findall(r'(\w+)\(',e):
            if op=='turn':op='graph' if n.startswith('G') else 'profile'
            if op=='enact':
                op='inverse' if '"inv"' in e else 'sign' if '"sign"' in e else 'multiply'
            c[op]+=1
        # Count comparisons of vectors and Boolean XOR lanes, not just syntax.
        if e.startswith('covers('):
            lanes=len(e.split(']',1)[0].split(','))
            c['checkLanes']+=lanes
            c['extraXor']+=lanes-1
    return dict(cost)
def verify(p,r,a,receipt):
    assert all(p[k]==a[k] for k in ('kind','tag','seed','mode','target','prep','order','slots','initial'))
    assert r['space']==dict(generated_profiles=256,ports=9,rank=8)
    V=r['values']
    bank=p['initial'][:]
    live=[f'w{i}' for i in range(9)]
    sign=[0]*9
    for i in range(9):assert V[live[i]]==word(bank[i],0)
    cut=p['cut']
    assert len(a['events'])==len(p['schedule'])==2*cut+9
    original=rows(bank)
    pre=original
    delta=[]
    hist=[]
    grades=[]
    z=0
    for n,((i,j),ev) in enumerate(zip(p['schedule'],a['events']),1):
        hit=V[f'h{n}']
        assert hit==B(bank[i],bank[j])==(pre[i]>>j&1)==int(n!=cut+5)
        assert V[f'static{n}']==(original[i]>>j&1)
        if hit!=V[f'static{n}']:delta.append(n)
        if n==cut+1:
            snap=bank[:],sign[:]
            grades.append(bank[j])
            assert V['entry']==sign[j]
        prev=bank[j]
        if n>cut+9:
            assert V[f'undo{n}']==word(bank[i],sign[i]^cross(bank[i],bank[i]))
        if hit:
            sign[j]^=sign[i]^cross(bank[j],bank[i])^(cross(bank[i],bank[i]) if n>cut+9 else 0)
            bank[j]^=bank[i]
        g=V[f'G{n}']['adjacency']
        assert rank(g)==rank(bank)==8 and g==rows(bank) and len(set(bank))==9
        assert ev==[i,j,hit,prev,bank[j],8]
        assert V[f'p{j}v{n}']['answers']==[B(bank[j],r) for r in p['initial']]
        live[j]=f'w{j}v{n}'
        assert V[live[j]]==word(bank[j],sign[j])
        assert sign[j]==a['target_signs'][n-1]
        if not hit:assert pre==g
        pre=g
        if n==p['depth']:assert bank==p['installed']
        if cut<n<=cut+9:
            grades.append(bank[j])
            if hit:hist.append(p['seq'][n-cut-1])
            l=p['seq'][n-cut-1]
            if l in PROBES:
                probe=B(prev,p['order'][0]^p['order'][PROBES[l]])
                assert V[f'r{n}']==probe
                z^=probe & hit
                assert V[f'z{n}']==z
        if n==cut+9:
            assert z==sum(x>y for k,x in enumerate(hist) for y in hist[k+1:])%2
            assert bank==snap[0] and V['exitSign']==sign[j]
            sign[j]^=V['observed']
            assert sign==snap[1]
            live[j]='corrected'
            assert V['corrected']==word(bank[j],sign[j])
    assert delta==[i+1 for i in a['stale_events']]
    assert g==original and bank==a['final']==p['initial'] and not any(sign)
    assert all(V[live[i]]==V[f'w{i}'] for i in range(9))
    assert V['packet']==[1]*4+[a['sign']]*2+[1]*3
    assert V['tally']==[0,1]*4+[0,0] and [hist.count(k) for k in range(5)]==a['counts']==[2,2,2,2,0]
    if p['kind']=='ten':
        assert grades==receipt['grades'] and p['slots']==receipt['slots'] and a['counts']==receipt['counts']
        assert receipt['success']==len(p['schedule'])-1
    else:
        assert receipt['initial']==p['installed'][p['target']]
        assert all(receipt[k]==p[k] for k in ('prep','order','target'))
        assert receipt['writes']==len(p['schedule'])-1
    assert receipt['refusals']==1 and receipt['ok'] and receipt['sign']==a['sign']==1-p['mode']
    return dict(target=p['target'],prep=p['prep'],cut=cut,order=p['order'],slots=p['slots'],
        graphSteps=len(p['schedule']),writeCount=len(p['schedule'])-1,staticWrong=delta,
        targetGrades=grades,packet=V['packet'],inputSign=V['entry'],tally=V['tally'],
        leafOccurrences=r['occurrences']['total_leaf_occurrences'])

def main(exe,write,workers):
    raw=json.loads((PINS/'nine-role-gate-results-20270101.json').read_bytes())
    receipts={('all',t['tag'],t['seed'],m):t[k] for t in raw['all']['results'] for m,k in enumerate(['negative','positive'])}
    receipts.update({('ten',t['tag'],t['h'],1-t['sign']):t for t in raw['ten']['runs']})
    rust={}
    for line in (BASE/'audit/traces.jsonl').read_text().splitlines():
        x=json.loads(line)
        rust[x['kind'],x['tag'],x['seed'],x['mode']]=x
    assert len(rust)==len(receipts)==560
    def go(p):
        key=p['kind'],p['tag'],p['seed'],p['mode']
        compiler=Gate(p)
        src=compiler.run()
        result,entry=trial(exe,src,p['label'])
        entry.update(verify(p,result,rust[key],receipts[key]))
        entry['cost']=bill(compiler)
        return entry,src
    packed=io.BytesIO()
    jobs=[]
    with zipfile.ZipFile(packed,'w') as z, ThreadPoolExecutor(workers) as pool:
        for entry,src in pool.map(go,plans()):
            name=entry['label']+'.obl'
            obj=zipfile.ZipInfo(name,(2027,1,1,0,0,0))
            obj.external_attr=0o100644<<16
            z.writestr(obj,src,compress_type=zipfile.ZIP_DEFLATED,compresslevel=9)
            if name.startswith(('tenE096','tenU096','allE191','allE248','allE255','allU231','allU240','allU156')):
                record('native/'+name,src,write)
            jobs.append(entry)
    assert len(jobs)==560
    for x,y in zip(jobs[::2],jobs[1::2]):
        assert all(x[k]==y[k] for k in ('target','prep','cut','slots','order','writeCount','tally','inputSign'))
        assert x['targetGrades'][:7]==y['targetGrades'][:7] and x['targetGrades']!=y['targetGrades']
        assert x['packet'][5]==1 and y['packet'][5]==0
    record('evidence/jobs.jsonl',b''.join(dump(j)+b'\n' for j in jobs),write)
    # Compare sources individually so a change of deflater cannot change the replay verdict.
    if write:record('native/routes.zip',packed.getvalue(),True)
    with zipfile.ZipFile(BASE/'native/routes.zip') as a,zipfile.ZipFile(packed) as b:
        assert a.namelist()==b.namelist() and all(a.read(n)==b.read(n) for n in a.namelist())
    for kind in ['all','ten']:
        batch=[j for j in jobs if j['label'].startswith(kind)]
        print(kind,len(batch),'routes,',sum(bool(j['prep']) for j in batch),'prepared,',
              sum(j['graphSteps'] for j in batch),'attempts,',sum(j['writeCount'] for j in batch),'writes,',
              len(batch),'refusals,',sum(len(j['flips']) for j in batch),'single flips')
        print('static disagreements',sum(len(j['staticWrong']) for j in batch),'at E',
              sum(j['cut']+5 in j['staticWrong'] for j in batch))
        print('branch-pair census',sorted(Counter(j['writeCount'] for j in batch[::2]).items()))
    print('All 280 pairs agree on counts, installed chart, target and restoration with opposite observed signs.')
    print('Native Graph rank, adjacency, profiles, versioned signed words and inverse checked against Rust and both pinned replays.')
if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('exe')
    ap.add_argument('--write',action='store_true')
    ap.add_argument('--workers',type=int,default=3)
    opt=ap.parse_args()
    main(opt.exe,opt.write,opt.workers)
