"""Use the real Swift finite engine when CORE is set. Otherwise replay the saved frames."""
import os,sys,subprocess,hashlib
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from physical import *
requests=[];results=[]
def batch(packets):
    frames=''.join(json.dumps(dict(op=op,input=i),separators=(',',':'))+'\n'for op,i in packets)
    digest=hashlib.sha256(frames.encode()).hexdigest()
    if os.getenv('CORE'):
        outs=[subprocess.check_output([os.environ['CORE']],input=frames.encode()) for i in range(2)]
        assert outs[0]==outs[1]
        rep=list(map(json.loads,outs[0].splitlines()))
    else:
        h,rep=stored[len(results)]
        assert digest==h
    assert len(rep)==len(packets)
    results.append([digest,rep])
    return rep
def canonical(xs):
    m={}
    return [m.setdefault(str(x),len(m)) for x in xs]
def check(inp,o,applied,exp):
    n=len(inp['records']);ids=canonical(inp['records']);ans=canonical(inp['targets'])
    assert o['record_ids']==ids and o['target_ids']==ans
    if 'decoder' in o['current']:assert len(set(zip(ids,ans)))==len(set(ids))
    else:
        i,j=o['current']['collision'];assert ids[i]==ids[j] and ans[i]!=ans[j]
    def add(p,ks,vals):
        applied.append(('apply',dict(program=p,ids=ks)));exp.append(vals)
    if 'repair'in o:
        p=o['repair'];cols=inp['probes'];m=len(cols)
        def good(s):
            r=[tuple([ids[j]]+[c[j]for k,c in enumerate(cols)if s>>k&1]) for j in range(n)]
            return len(set(zip(r,ans)))==len(set(r))
        if p['sufficient']:
            opts=next(xx for k in range(m+1) if (xx:=[u for u in combinations(range(m),k) if good(sum(1<<i for i in u))]))
            assert tuple(p['probes'])in opts and p['minimum']==len(opts[0])and p['optimal_count']==len(opts)
            add(p['decoder'],p['record_ids'],ans)
        else:assert not good((1<<m)-1)
    if 'memory'not in o:return
    mem=o['memory'];I=mem['ids'];reps=mem['representatives']
    A=inp.get('actions',[]);T=inp.get('table',[])
    old=ids
    while True:
        new=canonical([[old[i]]+[old[col[i]]for col in A+T+list(zip(*T))]for i in range(n)])
        if old==new:break
        old=new
    assert I==old
    add(mem['observe'],I,ids)
    for p,f in zip(mem.get('actions',[]),A):add(p,I,[I[i] for i in f])
    if T:
        applied.append(('apply',dict(program=mem['compose'],ids=[i for i in I for j in I],right=I*n)))
        exp.append([I[i]for i in sum(T,[])])
    if 'decoder'in mem['target']:add(mem['target']['decoder'],I,ans)
def triple(held):
    # Labels AX,AJ,XA,XJ,JA,JX. Start fresh. Observe all directed grade changes only via Gram.
    init=((1,2,2),0,0);Q=[init];seen={init:0}
    edges=[(i,j)for i in range(3) for j in range(3) if i!=j];A=[[]for i in edges]
    for V,k,f in Q:
        for h,(i,j)in enumerate(edges):
            W=list(V);n=k;first=f
            if j not in held and V[i]!=V[j]:
                W[j]^=V[i]
                if (i,j)==(0,1):n=min(2,k+1)
                if not f and j in (0,1):first=1 if (i,j)==(0,1) else 2
            dst=(tuple(W),n,first)
            if dst not in seen:seen[dst]=len(Q);Q.append(dst)
            A[h].append(seen[dst])
    obs=[[int(v[0]!=v[1]),int(v[0]!=v[2]),int(v[1]!=v[2])]for v,k,f in Q]
    goal=[[k,f]for v,k,f in Q]
    fields=[[int(k>0)for v,k,f in Q],[int(k==2)for v,k,f in Q],[int(f==1)for v,k,f in Q],[int(f>0)for v,k,f in Q]]
    return [dict(records=obs,targets=goal,actions=A,probes=fields),dict(records=[x+[y[0],y[1]]for x,y in zip(obs,goal)],targets=goal,actions=A)]
def groups():
    # trace fragments of a single armed request: 0 = empty, G = exactly one joint, D = bad.
    # Refine with actual ordered demand, actor, target, commit footprints using up to two events.
    paths=[()]+[(i,)for i in range(1,16)]+[(i,j) for i in range(1,16)for j in range(1,16)]
    def bit(w,i):return sum((x>>i)&1 for x in w)
    def answer(w):return 0 if not w else 1 if w==(15,) else 2
    yield dict(records=[[bit(w,i)for i in range(4)]for w in paths],targets=list(map(answer,paths)),
               probes=[[int(any((x>>i&1)and(x>>j&1)for x in w))for w in paths]for i,j in combinations(range(4),2)])
    # empty, joint, bad. Direct output only "joint now".
    yield dict(records=[0,1,0],targets=[0,1,2],table=[[0,1,2],[1,2,2],[2,2,2]])
    # refusal, omission, repetition. Saturated count also priced without any payload change
    yield dict(records=[0,0,0],targets=[0,1,0],actions=[[1,2,2]],probes=[[0,1,1],[0,0,1]])
    # two opposing choices of birth implementation, then rival wire and late cut
    yield dict(records=[0]*8,targets=list(range(8)),probes=[[0]*8]*3)
def main():
    tasks=[];names=[]
    for entry in json.load(open('windows.json')):
        a=entry['a'];V=entry['start'];p=entry['cold']
        inc=proposals(V,a,p);move(V,a,7);dec=proposals(V,a,p)
        rows=inc+dec
        target=[r[-1]for r in rows]
        rec=[0]*len(inc)+[1]*len(dec)
        raw=[[(x>>i)&1 for _,x,y,z in rows]for i in range(9) if i!=7]
        pair=[[(y>>i)&1 for _,x,y,z in rows]for i in range(2)]
        tasks.append(dict(records=rec,targets=target,probes=raw+pair));names.append('gate')
    for held in [(),(0,),(2,),(0,2)]:
        for j,x in enumerate(triple(held)):
            tasks.append(x);names.append('hold'+str(held)+'/'+str(j))
    # Restrict to positive actors of one X in the fully occupied rank family.
    for d in (4,6,8):
        N=1<<(d-1)
        tasks.append(dict(records=[0]*N,targets=[int(i==N-1)for i in range(N)],probes=[[(i>>j)&1 for i in range(N)]for j in range(d-1)]))
        names.append("rank"+str(d))
    tasks.extend(groups());names+=['footprints','compose','refusal','detached']
    out=batch([('finite',p)for p in tasks]);applied=[];exp=[];count=Counter()
    for name,p,o in zip(names,tasks,out):
        check(p,o,applied,exp)
        r=o.get('repair',{});m=o.get('memory',{})
        if name=='gate':
            assert r['minimum']==2
            count[r['optimal_count']]+=1
        else:
            print(name,len(p['records']),o['current'].get('collision'),r.get('minimum'),r.get('optimal_count'),m.get('states'),m.get('target',{}).get('collision'))
        if name=='footprints':assert (r['minimum'],r['optimal_count'])==(3,16)
        if name=='compose':assert m['states']==3
    res=batch(applied)
    assert [r['outputs'] for r in res]==exp
    print('minimum two, number of optimal choices per gate histogram',sorted(count.items()))
    print('PASS finite',len(tasks),'compiled graphs',len(applied),'answers',sum(map(len,exp)))
if __name__=='__main__':
    if '--write'not in sys.argv:stored=json.load(open('swift.json'))
    main()
    output=json.dumps(results,separators=(',',':'),sort_keys=True)+'\n'
    if '--write'in sys.argv:open('swift.json','w').write(output)
    assert open('swift.json').read()==output
