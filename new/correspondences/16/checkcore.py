"""Use the real Swift finite engine when CORE is set. Otherwise replay the saved frames."""
import os,sys,subprocess,hashlib
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from audit import *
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
def main():
 tasks=[];ns=[]
 def task(name,n,**p):ns.append((name,n));tasks.append(p)
 for w,(d,ds),m in zip(W,rows,ms):
    vals=[0]+list(ds[0].values())
    task('local',3,records=[0]*len(vals),targets=[0 if not v else 1 if v==d else 2 for v in vals],probes=[[(v&r).bit_count()%2 for v in vals]for r in m+M])
 allb=sorted({sig(v,M):v for v in sorted(set.union(*map(bans,rows)))}.values())
 task('fixed',4,records=[0]*(len(allb)+1),targets=[0]+[1]*len(allb),probes=[[0]+[(v&r).bit_count()%2 for v in allb]for r in M])
 for w,p in words():
    u=label(w)
    for k in [2,3]:
        # A bad interval needs a strictly internal sample. Minimum hitting set.
        bad=[(i,j) for i in range(8)for j in range(i+2,9) if j-i>k or len(set(w[i:j]))<j-i]
        task('cut'+str(k),len(solve(u,k))-1,records=[0]*(1+len(bad)),targets=[0]+[1]*len(bad),probes=[[0]+[int(i<h<j) for i,j in bad]for h in range(1,8)])
 task('compose',None,records=[0,1,0],targets=[0,1,0],table=[[min(2,i+j)for j in range(3)]for i in range(3)])
 from triangle import trial,repairs,anchored
 for q in [0,1]:
    rr=anchored(next(w for w in W if mul(w["x"],w["x"])>>8==q),[221,181][q])
    for h,ks in enumerate([[6,7,8],[2,1,3,4,5],[2,1,9,10,11]]):
        for start in range(1,1<<len(ks),10):
            mm=list(range(start,min(start+10,1<<len(ks))))
            ok=set(repairs(rr,ks)).intersection(mm)
            task("triple"+str((q,h)),1 if ok else None,records=[[b,v[0]]for b,e,t,v in rr],targets=[t for b,e,t,v in rr],probes=[[mask(m,[v[j]for j in ks])for b,e,t,v in rr]for m in mm])
 for label0 in ('two hidden hits','stranger','late write','refusal'):
    task(label0,None,records=[0,0],targets=[0,1],probes=[[0,0]])
 out=batch([('finite',p)for p in tasks]);applied=[];exp=[];stats=Counter();schedule=[]
 for (name,n),p,o in zip(ns,tasks,out):
    check(p,o,applied,exp)
    if n!=None:
        r=o['repair'];assert n==r['minimum'];stats[name,n]+=1
        if name.startswith('cut'):schedule.append([name,label(words()[len(schedule)//2][0]),[x+1 for x in r['probes']],r['optimal_count']])
    elif name=='compose':assert o['memory']['states']==3
    elif name.startswith("triple"):
        assert o["repair"].get("minimum",99)>1
    else:assert not o['repair']['sufficient']
 res=batch(applied)
 assert [r['outputs'] for r in res]==exp
 print('minima',sorted(stats.items()))
 print('PASS finite',len(tasks),'compiled graphs',len(applied),'answers',sum(map(len,exp)))
 s=json.dumps(schedule,separators=(',',':'))+'\n'
 if '--write'in sys.argv:Path('schedules.json').write_text(s)
 assert Path('schedules.json').read_text()==s
if __name__=='__main__':
    if '--write'not in sys.argv:stored=json.load(open('swift.json'))
    main()
    output=json.dumps(results,separators=(',',':'),sort_keys=True)+'\n'
    if '--write'in sys.argv:open('swift.json','w').write(output)
    assert open('swift.json').read()==output
